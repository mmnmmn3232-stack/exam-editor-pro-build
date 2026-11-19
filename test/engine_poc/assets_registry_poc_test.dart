import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';

/// Research-only portable asset record. It is not the production asset schema.
class PoCAssetRecord {
  const PoCAssetRecord({
    required this.id,
    required this.fileName,
    required this.mimeType,
    required this.bytes,
  });

  final String id;
  final String fileName;
  final String mimeType;
  final Uint8List bytes;

  Map<String, Object?> toMap() => {
        'id': id,
        'file_name': fileName,
        'mime_type': mimeType,
        'bytes_base64': base64Encode(bytes),
      };

  factory PoCAssetRecord.fromMap(Map<String, Object?> map) => PoCAssetRecord(
        id: map['id'] as String,
        fileName: map['file_name'] as String,
        mimeType: map['mime_type'] as String,
        bytes: Uint8List.fromList(base64Decode(map['bytes_base64'] as String)),
      );
}

class PoCAssetRegistry {
  PoCAssetRegistry(Iterable<PoCAssetRecord> records) {
    for (final record in records) {
      if (_records.containsKey(record.id)) {
        throw ArgumentError('Duplicate asset ID: ${record.id}');
      }
      _records[record.id] = record;
    }
  }

  final Map<String, PoCAssetRecord> _records = {};

  PoCAssetRecord? resolve(String id) => _records[id];

  Map<String, Object?> exportMap() => {
        'assets': _records.values.map((record) => record.toMap()).toList(),
      };

  factory PoCAssetRegistry.fromExport(Map<String, Object?> payload) {
    final raw = payload['assets'] as List<dynamic>? ?? const [];
    return PoCAssetRegistry(
      raw.map((entry) => PoCAssetRecord.fromMap(entry as Map<String, Object?>)),
    );
  }
}

void main() {
  test('Assets PoC: export/import preserves asset IDs and bytes', () {
    final record = PoCAssetRecord(
      id: 'asset-01',
      fileName: 'diagram.png',
      mimeType: 'image/png',
      bytes: Uint8List.fromList([0, 1, 2, 127, 255]),
    );
    final registry = PoCAssetRegistry([record]);
    final restored = PoCAssetRegistry.fromExport(registry.exportMap());
    expect(restored.resolve('asset-01')?.fileName, 'diagram.png');
    expect(restored.resolve('asset-01')?.mimeType, 'image/png');
    expect(restored.resolve('asset-01')?.bytes, orderedEquals(record.bytes));
  });

  test('Assets PoC: duplicate stable IDs are rejected', () {
    final a = PoCAssetRecord(
      id: 'same', fileName: 'a.png', mimeType: 'image/png',
      bytes: Uint8List.fromList([1]),
    );
    final b = PoCAssetRecord(
      id: 'same', fileName: 'b.png', mimeType: 'image/png',
      bytes: Uint8List.fromList([2]),
    );
    expect(() => PoCAssetRegistry([a, b]), throwsArgumentError);
  });

  test('Assets PoC: unknown reference resolves as missing, not fabricated', () {
    final registry = PoCAssetRegistry(const []);
    expect(registry.resolve('not-found'), isNull);
  });
}
