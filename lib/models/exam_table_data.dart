import 'dart:convert';

/// Persistent table attachment data. Optional cell formatting fields are
/// backward-compatible: older payloads decode to unformatted cells.
class ExamTableData {
  ExamTableData({
    this.version = 1,
    required this.columns,
    required this.rows,
    required this.hasHeaderRow,
    required List<List<String>> cells,
    this.textDirection = 'rtl',
    List<List<int?>>? cellBackgrounds,
    List<List<bool>>? cellBold,
    List<List<bool>>? cellItalic,
    List<List<String?>>? cellAlignments,
  })  : cells = List.unmodifiable(
          cells.map((row) => List<String>.unmodifiable(row)),
        ),
        cellBackgrounds = _freezeMatrix<int?>(
          cellBackgrounds,
          rows,
          columns,
          null,
        ),
        cellBold = _freezeMatrix<bool>(
          cellBold,
          rows,
          columns,
          false,
        ),
        cellItalic = _freezeMatrix<bool>(
          cellItalic,
          rows,
          columns,
          false,
        ),
        cellAlignments = _freezeMatrix<String?>(
          cellAlignments,
          rows,
          columns,
          null,
        ) {
    _validate();
  }

  static const currentVersion = 1;
  static const allowedAlignments = {'right', 'center', 'left'};
  final int version;
  final int columns;
  final int rows;
  final bool hasHeaderRow;
  final List<List<String>> cells;
  final String textDirection;
  final List<List<int?>> cellBackgrounds;
  final List<List<bool>> cellBold;
  final List<List<bool>> cellItalic;
  final List<List<String?>> cellAlignments;

  static List<List<T>> _freezeMatrix<T>(
    List<List<T>>? source,
    int rows,
    int columns,
    T fallback,
  ) {
    final matrix = source ??
        List.generate(rows, (_) => List<T>.filled(columns, fallback));
    return List.unmodifiable(
      matrix.map((row) => List<T>.unmodifiable(row)),
    );
  }

  void _validate() {
    if (version != currentVersion) {
      throw ArgumentError.value(version, 'version');
    }
    if (columns < 2 || columns > 5) {
      throw ArgumentError.value(columns, 'columns');
    }
    if (rows < 1) throw ArgumentError.value(rows, 'rows');
    if (cells.length != rows || cells.any((r) => r.length != columns)) {
      throw ArgumentError('cells must match rows × columns');
    }
    if (textDirection != 'rtl' && textDirection != 'ltr') {
      throw ArgumentError.value(textDirection, 'textDirection');
    }
    for (final matrix in [
      cellBackgrounds,
      cellBold,
      cellItalic,
      cellAlignments,
    ]) {
      if (matrix.length != rows || matrix.any((r) => r.length != columns)) {
        throw ArgumentError('cell formatting must match rows × columns');
      }
    }
    for (final row in cellBackgrounds) {
      for (final color in row) {
        if (color != null && (color < 0 || color > 0xFFFFFFFF)) {
          throw ArgumentError.value(color, 'cellBackgrounds');
        }
      }
    }
    for (final row in cellAlignments) {
      for (final alignment in row) {
        if (alignment != null && !allowedAlignments.contains(alignment)) {
          throw ArgumentError.value(alignment, 'cellAlignments');
        }
      }
    }
  }

  Map<String, Object?> toMap() => {
        'version': version,
        'columns': columns,
        'rows': rows,
        'has_header_row': hasHeaderRow,
        'cells': cells.map((r) => List<String>.from(r)).toList(),
        'text_direction': textDirection,
        'cell_backgrounds': cellBackgrounds
            .map((r) => List<int?>.from(r))
            .toList(),
        'cell_bold': cellBold.map((r) => List<bool>.from(r)).toList(),
        'cell_italic': cellItalic.map((r) => List<bool>.from(r)).toList(),
        'cell_alignments': cellAlignments
            .map((r) => List<String?>.from(r))
            .toList(),
      };

  factory ExamTableData.fromMap(Map<String, Object?> map) {
    final c = map['cells'];
    final v = map['version'];
    final co = map['columns'];
    final r = map['rows'];
    final h = map['has_header_row'];
    final d = map['text_direction'];
    if (c is! List ||
        v is! int ||
        co is! int ||
        r is! int ||
        h is! bool ||
        (d != null && d is! String)) {
      throw const FormatException('Invalid table fields');
    }
    final cells = <List<String>>[];
    for (final row in c) {
      if (row is! List || row.any((x) => x is! String)) {
        throw const FormatException('Invalid table row');
      }
      cells.add(row.cast<String>());
    }

    List<List<T>>? readMatrix<T>(
      Object? raw,
      bool Function(Object?) accepts,
      String field,
    ) {
      if (raw == null) return null;
      if (raw is! List) throw FormatException('Invalid $field');
      final result = <List<T>>[];
      for (final row in raw) {
        if (row is! List || row.any((value) => !accepts(value))) {
          throw FormatException('Invalid $field row');
        }
        result.add(row.cast<T>());
      }
      return result;
    }

    final backgrounds = readMatrix<int?>(
      map['cell_backgrounds'],
      (value) => value == null || value is int,
      'cell_backgrounds',
    );
    final bold = readMatrix<bool>(
      map['cell_bold'],
      (value) => value is bool,
      'cell_bold',
    );
    final italic = readMatrix<bool>(
      map['cell_italic'],
      (value) => value is bool,
      'cell_italic',
    );
    final alignments = readMatrix<String?>(
      map['cell_alignments'],
      (value) => value == null || value is String,
      'cell_alignments',
    );

    return ExamTableData(
      version: v,
      columns: co,
      rows: r,
      hasHeaderRow: h,
      cells: cells,
      textDirection: d as String? ?? 'rtl',
      cellBackgrounds: backgrounds,
      cellBold: bold,
      cellItalic: italic,
      cellAlignments: alignments,
    );
  }

  String encode() => jsonEncode(toMap());

  static ExamTableData? tryDecode(String raw) {
    try {
      final value = jsonDecode(raw);
      return value is Map
          ? ExamTableData.fromMap(Map<String, Object?>.from(value))
          : null;
    } catch (_) {
      return null;
    }
  }

  ExamTableData copyWith({
    int? version,
    int? columns,
    int? rows,
    bool? hasHeaderRow,
    List<List<String>>? cells,
    String? textDirection,
    List<List<int?>>? cellBackgrounds,
    List<List<bool>>? cellBold,
    List<List<bool>>? cellItalic,
    List<List<String?>>? cellAlignments,
  }) =>
      ExamTableData(
        version: version ?? this.version,
        columns: columns ?? this.columns,
        rows: rows ?? this.rows,
        hasHeaderRow: hasHeaderRow ?? this.hasHeaderRow,
        cells: cells ?? this.cells,
        textDirection: textDirection ?? this.textDirection,
        cellBackgrounds: cellBackgrounds ?? this.cellBackgrounds,
        cellBold: cellBold ?? this.cellBold,
        cellItalic: cellItalic ?? this.cellItalic,
        cellAlignments: cellAlignments ?? this.cellAlignments,
      );
}
