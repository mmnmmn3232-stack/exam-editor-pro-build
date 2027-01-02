import 'dart:convert';

class ExamTableData {
  ExamTableData({
    this.version = 1,
    required this.columns,
    required this.rows,
    required this.hasHeaderRow,
    required List<List<String>> cells,
    this.textDirection = 'rtl',
    List<List<int?>>? cellBackgrounds,
  })  : cells = List.unmodifiable(
          cells.map((row) => List<String>.unmodifiable(row)),
        ),
        cellBackgrounds = _freezeBackgrounds(
          cellBackgrounds,
          rows,
          columns,
        ) {
    _validate();
  }

  static const currentVersion = 1;
  final int version;
  final int columns;
  final int rows;
  final bool hasHeaderRow;
  final List<List<String>> cells;
  final String textDirection;

  /// Optional per-cell ARGB background colors. Null means no custom color.
  final List<List<int?>> cellBackgrounds;

  static List<List<int?>> _freezeBackgrounds(
    List<List<int?>>? source,
    int rows,
    int columns,
  ) {
    final matrix = source ??
        List.generate(rows, (_) => List<int?>.filled(columns, null));
    return List.unmodifiable(
      matrix.map((row) => List<int?>.unmodifiable(row)),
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
    if (cellBackgrounds.length != rows ||
        cellBackgrounds.any((r) => r.length != columns)) {
      throw ArgumentError('cellBackgrounds must match rows × columns');
    }
    for (final row in cellBackgrounds) {
      for (final color in row) {
        if (color != null && (color < 0 || color > 0xFFFFFFFF)) {
          throw ArgumentError.value(color, 'cellBackgrounds');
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
        'cell_backgrounds':
            cellBackgrounds.map((r) => List<int?>.from(r)).toList(),
      };

  factory ExamTableData.fromMap(Map<String, Object?> map) {
    final c = map['cells'];
    final v = map['version'];
    final co = map['columns'];
    final r = map['rows'];
    final h = map['has_header_row'];
    final d = map['text_direction'];
    final rawBackgrounds = map['cell_backgrounds'];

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

    List<List<int?>>? backgrounds;
    if (rawBackgrounds != null) {
      if (rawBackgrounds is! List) {
        throw const FormatException('Invalid cell_backgrounds');
      }
      backgrounds = <List<int?>>[];
      for (final row in rawBackgrounds) {
        if (row is! List ||
            row.any((value) => value != null && value is! int)) {
          throw const FormatException('Invalid cell_backgrounds row');
        }
        backgrounds.add(row.cast<int?>());
      }
    }

    return ExamTableData(
      version: v,
      columns: co,
      rows: r,
      hasHeaderRow: h,
      cells: cells,
      textDirection: d as String? ?? 'rtl',
      cellBackgrounds: backgrounds,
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
  }) =>
      ExamTableData(
        version: version ?? this.version,
        columns: columns ?? this.columns,
        rows: rows ?? this.rows,
        hasHeaderRow: hasHeaderRow ?? this.hasHeaderRow,
        cells: cells ?? this.cells,
        textDirection: textDirection ?? this.textDirection,
        cellBackgrounds: cellBackgrounds ?? this.cellBackgrounds,
      );
}
