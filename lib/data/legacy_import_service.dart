import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:xml/xml.dart';

import '../models/exam_document.dart';
import 'exam_database.dart';

class LegacyImportResult {
  const LegacyImportResult({
    required this.importedDocuments,
    required this.importedQuestions,
    required this.skippedDocuments,
  });

  final int importedDocuments;
  final int importedQuestions;
  final int skippedDocuments;
}

/// Imports the old Android application's SQLite index and SharedPreferences.
/// The old application stored question bodies in saveX.xml, not in SQLite.
class LegacyImportService {
  LegacyImportService._();

  static Future<LegacyImportResult?> pickAndImport() async {
    final selection = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['db', 'xml'],
      allowMultiple: true,
      withData: true,
    );
    if (selection == null) return null;

    Uint8List? databaseBytes;
    final preferences = <String, Map<String, String>>{};

    for (final file in selection.files) {
      final bytes = file.bytes;
      if (bytes == null) {
        throw FormatException('تعذر قراءة الملف: ${file.name}');
      }
      final lower = file.name.toLowerCase();
      if (lower.endsWith('.db')) {
        if (databaseBytes != null) {
          throw const FormatException('اختر ملف قاعدة بيانات واحدًا فقط.');
        }
        databaseBytes = bytes;
      } else if (lower.endsWith('.xml')) {
        final name = p.basenameWithoutExtension(lower);
        if (name != 'save' && name != 'savex') {
          throw FormatException('ملف XML غير معروف: ${file.name}. المطلوب save.xml وsaveX.xml.');
        }
        preferences[name] = _readPreferences(utf8.decode(bytes));
      }
    }

    if (databaseBytes == null || !preferences.containsKey('savex')) {
      throw const FormatException(
        'يلزم اختيار Nasasoft.db وsaveX.xml على الأقل. أضف save.xml لاستعادة أسماء المواد والصفوف بدقة.',
      );
    }

    final temp = await getTemporaryDirectory();
    final dbFile = File(p.join(temp.path, 'legacy_import_${DateTime.now().microsecondsSinceEpoch}.db'));
    await dbFile.writeAsBytes(databaseBytes, flush: true);
    Database? oldDb;
    try {
      oldDb = await openDatabase(dbFile.path, readOnly: true);
      final tables = await oldDb.rawQuery(
        "SELECT name FROM sqlite_master WHERE type='table' AND name='Tuall'",
      );
      if (tables.isEmpty) {
        throw const FormatException('لم يُعثر على جدول Tuall داخل قاعدة البيانات المختارة.');
      }
      final rows = await oldDb.rawQuery('SELECT ID, N1, N2, N3 FROM Tuall ORDER BY rowid');
      final save = preferences['save'] ?? const <String, String>{};
      final saveX = preferences['savex']!;
      var importedDocuments = 0;
      var importedQuestions = 0;
      var skippedDocuments = 0;

      for (final row in rows) {
        final legacyId = (row['ID'] ?? '').toString().trim();
        if (legacyId.isEmpty) {
          skippedDocuments++;
          continue;
        }
        final title = _firstNonEmpty([
          row['N1']?.toString(),
          save['${legacyId}_name'],
        ]);
        if (title.isEmpty) {
          skippedDocuments++;
          continue;
        }
        final subject = _firstNonEmpty([
          row['N2']?.toString(),
          save['${legacyId}_madah'],
        ]);
        final pageKeys = saveX.keys
            .where((key) => key.startsWith('${legacyId}_all'))
            .where((key) => RegExp(r'^' + RegExp.escape('${legacyId}_all') + r'\d*).hasMatch(key))
            .toList()
          ..sort((a, b) => _pageNumber(a, legacyId).compareTo(_pageNumber(b, legacyId)));

        final pages = <ExamPage>[];
        var questionIndex = 0;
        for (final key in pageKeys) {
          final raw = saveX[key];
          if (raw == null || raw.trim().isEmpty) continue;
          final decoded = jsonDecode(raw);
          if (decoded is! List) {
            throw FormatException('بيانات الأسئلة تالفة في المفتاح $key للمستند $legacyId.');
          }
          final elements = <ExamElement>[];
          var y = 275.0;
          for (final item in decoded) {
            if (item is! Map) continue;
            final question = (item['1'] ?? '').toString();
            final right = (item['2'] ?? '').toString();
            final left = (item['3'] ?? '').toString();
            if (question.trim().isEmpty && right.trim().isEmpty && left.trim().isEmpty) continue;
            final size = _number(item['4'], 15).clamp(9, 48).toDouble();
            final lineCount = _estimatedLines(question, 58);
            final height = (lineCount * size * 1.65 + 12).clamp(34, 420).toDouble();
            if (y + height > 805 && elements.isNotEmpty) {
              pages.add(ExamPage(elements: List<ExamElement>.from(elements)));
              elements.clear();
              y = 275;
            }
            elements.add(ExamElement(
              id: 'legacy-${legacyId}-q-${questionIndex++}',
              type: 'question',
              x: 58,
              y: y,
              width: 475,
              height: height,
              content: question,
              fontSize: size,
              sideLabelRight: right,
              sideLabelLeft: left,
            ));
            y += height + 10;
            importedQuestions++;
          }
          if (elements.isNotEmpty) {
            pages.add(ExamPage(elements: List<ExamElement>.from(elements)));
          } else if (pages.isEmpty) {
            pages.add(const ExamPage());
          }
        }
        if (pages.isEmpty) pages.add(const ExamPage());

        final document = ExamDocument(
          // Stable IDs make repeated imports update the same imported record.
          id: 'legacy-${legacyId}',
          title: title,
          subject: subject,
          createdAt: DateTime.now(),
          pages: pages,
          // Keep the current official sheet template; do not import legacy
          // header, logo, font paths, password, or Tarwesah screen fields.
        );
        await ExamDatabase.instance.save(document);
        importedDocuments++;
      }

      return LegacyImportResult(
        importedDocuments: importedDocuments,
        importedQuestions: importedQuestions,
        skippedDocuments: skippedDocuments,
      );
    } finally {
      await oldDb?.close();
      if (await dbFile.exists()) await dbFile.delete();
    }
  }

  static Map<String, String> _readPreferences(String source) {
    final document = XmlDocument.parse(source);
    final result = <String, String>{};
    for (final node in document.rootElement.children.whereType<XmlElement>()) {
      final key = node.getAttribute('name');
      if (key == null) continue;
      if (node.name.local == 'string') {
        result[key] = node.innerText;
      } else if (node.name.local == 'int' || node.name.local == 'long' ||
          node.name.local == 'float' || node.name.local == 'boolean') {
        result[key] = node.getAttribute('value') ?? node.innerText;
      }
    }
    return result;
  }

  static int _pageNumber(String key, String id) {
    final suffix = key.substring('${id}_all'.length);
    return suffix.isEmpty ? 1 : int.tryParse(suffix) ?? 1 << 30;
  }

  static String _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    return '';
  }

  static double _number(Object? value, double fallback) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static int _estimatedLines(String text, int charsPerLine) {
    if (text.isEmpty) return 1;
    return text.split('\\n').fold<int>(
      0,
      (sum, line) => sum + (line.length / charsPerLine).ceil().clamp(1, 20),
    ).clamp(1, 30);
  }
}
).hasMatch(key))
            .toList()
          ..sort((a, b) => _pageNumber(a, legacyId).compareTo(_pageNumber(b, legacyId)));

        final pages = <ExamPage>[];
        var questionIndex = 0;
        for (final key in pageKeys) {
          final raw = saveX[key];
          if (raw == null || raw.trim().isEmpty) continue;
          final decoded = jsonDecode(raw);
          if (decoded is! List) {
            throw FormatException('بيانات الأسئلة تالفة في المفتاح $key للمستند $legacyId.');
          }
          final elements = <ExamElement>[];
          var y = 275.0;
          for (final item in decoded) {
            if (item is! Map) continue;
            final question = (item['1'] ?? '').toString();
            final right = (item['2'] ?? '').toString();
            final left = (item['3'] ?? '').toString();
            if (question.trim().isEmpty && right.trim().isEmpty && left.trim().isEmpty) continue;
            final size = _number(item['4'], 15).clamp(9, 48).toDouble();
            final lineCount = _estimatedLines(question, 58);
            final height = (lineCount * size * 1.65 + 12).clamp(34, 420).toDouble();
            if (y + height > 805 && elements.isNotEmpty) {
              pages.add(ExamPage(elements: List<ExamElement>.from(elements)));
              elements.clear();
              y = 275;
            }
            elements.add(ExamElement(
              id: 'legacy-${legacyId}-q-${questionIndex++}',
              type: 'question',
              x: 58,
              y: y,
              width: 475,
              height: height,
              content: question,
              fontSize: size,
              sideLabelRight: right,
              sideLabelLeft: left,
            ));
            y += height + 10;
            importedQuestions++;
          }
          if (elements.isNotEmpty) {
            pages.add(ExamPage(elements: List<ExamElement>.from(elements)));
          } else if (pages.isEmpty) {
            pages.add(const ExamPage());
          }
        }
        if (pages.isEmpty) pages.add(const ExamPage());

        final document = ExamDocument(
          // Stable IDs make repeated imports update the same imported record.
          id: 'legacy-${legacyId}',
          title: title,
          subject: subject,
          createdAt: DateTime.now(),
          pages: pages,
          // Keep the current official sheet template; do not import legacy
          // header, logo, font paths, password, or Tarwesah screen fields.
        );
        await ExamDatabase.instance.save(document);
        importedDocuments++;
      }

      return LegacyImportResult(
        importedDocuments: importedDocuments,
        importedQuestions: importedQuestions,
        skippedDocuments: skippedDocuments,
      );
    } finally {
      await oldDb?.close();
      if (await dbFile.exists()) await dbFile.delete();
    }
  }

  static Map<String, String> _readPreferences(String source) {
    final document = XmlDocument.parse(source);
    final result = <String, String>{};
    for (final node in document.rootElement.children.whereType<XmlElement>()) {
      final key = node.getAttribute('name');
      if (key == null) continue;
      if (node.name.local == 'string') {
        result[key] = node.innerText;
      } else if (node.name.local == 'int' || node.name.local == 'long' ||
          node.name.local == 'float' || node.name.local == 'boolean') {
        result[key] = node.getAttribute('value') ?? node.innerText;
      }
    }
    return result;
  }

  static int _pageNumber(String key, String id) {
    final suffix = key.substring('${id}_all'.length);
    return suffix.isEmpty ? 1 : int.tryParse(suffix) ?? 1 << 30;
  }

  static String _firstNonEmpty(List<String?> values) {
    for (final value in values) {
      if (value != null && value.trim().isNotEmpty) return value.trim();
    }
    return '';
  }

  static double _number(Object? value, double fallback) {
    if (value is num) return value.toDouble();
    return double.tryParse(value?.toString() ?? '') ?? fallback;
  }

  static int _estimatedLines(String text, int charsPerLine) {
    if (text.isEmpty) return 1;
    return text.split('\\n').fold<int>(
      0,
      (sum, line) => sum + (line.length / charsPerLine).ceil().clamp(1, 20),
    ).clamp(1, 30);
  }
}
