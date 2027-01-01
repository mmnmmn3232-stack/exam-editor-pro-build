import 'dart:convert';

enum MatchingNumbering { digit, arabicLetter, latinLetter }

/// Additional external spacing around one matching-table cell, in Flutter
/// logical pixels. Zero means no additional spacing on that side.
class MatchingCellSpacing {
  const MatchingCellSpacing({
    this.top = 0,
    this.right = 0,
    this.bottom = 0,
    this.left = 0,
  }) : assert(top >= 0 && right >= 0 && bottom >= 0 && left >= 0);

  final double top;
  final double right;
  final double bottom;
  final double left;

  bool get isZero => top == 0 && right == 0 && bottom == 0 && left == 0;

  Map<String, Object?> toMap() => {
        'top': top,
        'right': right,
        'bottom': bottom,
        'left': left,
      };

  factory MatchingCellSpacing.fromMap(Object? value) {
    if (value == null) return const MatchingCellSpacing();
    if (value is! Map) throw const FormatException('Invalid matching cell spacing');
    double read(String key) {
      final raw = value[key] ?? 0;
      if (raw is! num || !raw.isFinite || raw < 0) {
        throw FormatException('Invalid matching cell spacing: $key');
      }
      return raw.toDouble();
    }
    return MatchingCellSpacing(
      top: read('top'),
      right: read('right'),
      bottom: read('bottom'),
      left: read('left'),
    );
  }

  MatchingCellSpacing copyWith({
    double? top,
    double? right,
    double? bottom,
    double? left,
  }) => MatchingCellSpacing(
        top: top ?? this.top,
        right: right ?? this.right,
        bottom: bottom ?? this.bottom,
        left: left ?? this.left,
      );
}

class MatchingQuestionData {
  MatchingQuestionData({
    this.version = 1,
    required this.headerA,
    required this.headerB,
    required List<String> itemsA,
    required List<String> itemsB,
    this.numberingA = MatchingNumbering.digit,
    this.numberingB = MatchingNumbering.arabicLetter,
    this.headerColorA,
    this.headerColorB,
    this.headerSpacingA = const MatchingCellSpacing(),
    this.headerSpacingB = const MatchingCellSpacing(),
    List<MatchingCellSpacing>? cellSpacingA,
    List<MatchingCellSpacing>? cellSpacingB,
    List<String> paragraphsBelow = const [],
    this.columnGapMm,
  })  : itemsA = List.unmodifiable(itemsA),
        itemsB = List.unmodifiable(itemsB),
        cellSpacingA = List.unmodifiable(
          cellSpacingA ?? List.filled(itemsA.length, const MatchingCellSpacing()),
        ),
        cellSpacingB = List.unmodifiable(
          cellSpacingB ?? List.filled(itemsB.length, const MatchingCellSpacing()),
        ),
        paragraphsBelow = List.unmodifiable(paragraphsBelow) {
    _validate();
  }

  static const currentVersion = 1;
  final int version;
  final String headerA;
  final String headerB;
  final List<String> itemsA;
  final List<String> itemsB;
  final MatchingNumbering numberingA;
  final MatchingNumbering numberingB;

  /// Nullable ARGB values; null preserves the renderer's existing header style.
  final int? headerColorA;
  final int? headerColorB;
  final MatchingCellSpacing headerSpacingA;
  final MatchingCellSpacing headerSpacingB;
  final List<MatchingCellSpacing> cellSpacingA;
  final List<MatchingCellSpacing> cellSpacingB;
  final List<String> paragraphsBelow;

  /// White space between the two columns, in millimetres of the printed page.
  /// Null (older questions) keeps the columns adjacent.
  final double? columnGapMm;

  /// An item left empty on purpose: it is printed without a label.
  static bool isBlank(String item) => item.trim().isEmpty;

  /// Printed label of an item. Blank items have none and do not take a number.
  String? visibleLabelForIndex(int index, {required bool columnA}) {
    final items = columnA ? itemsA : itemsB;
    if (index < 0 || index >= items.length || isBlank(items[index])) return null;
    final before = items.take(index).where((item) => !isBlank(item)).length;
    return labelForIndex(before, columnA: columnA);
  }

  void _validate() {
    if (version != currentVersion) throw ArgumentError.value(version, 'version');
    // An empty string is a deliberate blank cell; stray whitespace is not.
    if (itemsA.any((x) => x.isNotEmpty && isBlank(x)) ||
        itemsB.any((x) => x.isNotEmpty && isBlank(x))) {
      throw ArgumentError('Matching items cannot be whitespace only');
    }
    final gap = columnGapMm;
    if (gap != null && (!gap.isFinite || gap < 0)) {
      throw ArgumentError.value(gap, 'columnGapMm');
    }
    if (cellSpacingA.length != itemsA.length ||
        cellSpacingB.length != itemsB.length) {
      throw ArgumentError('Matching cell spacing must match the item count');
    }
    if (paragraphsBelow.any((x) => x.trim().isEmpty)) {
      throw ArgumentError('Matching paragraphs cannot be blank');
    }
  }

  String labelForIndex(int index, {required bool columnA}) {
    if (index < 0) throw RangeError.index(index, columnA ? itemsA : itemsB);
    switch (columnA ? numberingA : numberingB) {
      case MatchingNumbering.digit:
        return '${index + 1}';
      case MatchingNumbering.arabicLetter:
        const letters = [
          'أ','ب','ج','د','هـ','و','ز','ح','ط','ي','ك','ل','م','ن',
          'س','ع','ف','ص','ق','ر','ش','ت','ث','خ','ذ','ض','ظ','غ'
        ];
        return index < letters.length
            ? letters[index]
            : '${letters[index % letters.length]}${index ~/ letters.length + 1}';
      case MatchingNumbering.latinLetter:
        var n = index + 1;
        var out = '';
        while (n > 0) {
          n--;
          out = String.fromCharCode(97 + n % 26) + out;
          n ~/= 26;
        }
        return out;
    }
  }

  Map<String, Object?> toMap() => {
        'version': version,
        'header_a': headerA,
        'header_b': headerB,
        'items_a': itemsA,
        'items_b': itemsB,
        'numbering_a': numberingA.name,
        'numbering_b': numberingB.name,
        'header_color_a': headerColorA,
        'header_color_b': headerColorB,
        'header_spacing_a': headerSpacingA.toMap(),
        'header_spacing_b': headerSpacingB.toMap(),
        'cell_spacing_a': cellSpacingA.map((x) => x.toMap()).toList(),
        'cell_spacing_b': cellSpacingB.map((x) => x.toMap()).toList(),
        'paragraphs_below': paragraphsBelow,
        if (columnGapMm != null) 'column_gap_mm': columnGapMm,
      };

  factory MatchingQuestionData.fromMap(Map<String, Object?> map) {
    final v = map['version'];
    final a = map['header_a'];
    final b = map['header_b'];
    final ia = map['items_a'];
    final ib = map['items_b'];
    final na = map['numbering_a'];
    final nb = map['numbering_b'];
    if (v is! int ||
        a is! String ||
        b is! String ||
        ia is! List ||
        ib is! List ||
        ia.any((x) => x is! String) ||
        ib.any((x) => x is! String) ||
        na is! String ||
        nb is! String) {
      throw const FormatException('Invalid matching data');
    }
    int? readColor(String key) {
      final raw = map[key];
      if (raw == null) return null;
      if (raw is! int) throw FormatException('Invalid $key');
      return raw;
    }
    List<MatchingCellSpacing> readSpacing(String key, int count) {
      final raw = map[key];
      if (raw == null) return List.filled(count, const MatchingCellSpacing());
      if (raw is! List) throw FormatException('Invalid $key');
      return raw.map(MatchingCellSpacing.fromMap).toList();
    }
    final paragraphs = map['paragraphs_below'] ?? const [];
    if (paragraphs is! List || paragraphs.any((x) => x is! String)) {
      throw const FormatException('Invalid matching paragraphs');
    }
    MatchingNumbering parse(String name) => MatchingNumbering.values.firstWhere(
          (x) => x.name == name,
          orElse: () => throw FormatException('Unknown numbering $name'),
        );
    final gap = map['column_gap_mm'];
    if (gap != null && (gap is! num || !gap.isFinite || gap < 0)) {
      throw const FormatException('Invalid matching column gap');
    }
    return MatchingQuestionData(
      version: v,
      headerA: a,
      headerB: b,
      itemsA: ia.cast<String>(),
      itemsB: ib.cast<String>(),
      numberingA: parse(na),
      numberingB: parse(nb),
      headerColorA: readColor('header_color_a'),
      headerColorB: readColor('header_color_b'),
      headerSpacingA: MatchingCellSpacing.fromMap(map['header_spacing_a']),
      headerSpacingB: MatchingCellSpacing.fromMap(map['header_spacing_b']),
      cellSpacingA: readSpacing('cell_spacing_a', ia.length),
      cellSpacingB: readSpacing('cell_spacing_b', ib.length),
      paragraphsBelow: paragraphs.cast<String>(),
      columnGapMm: (gap as num?)?.toDouble(),
    );
  }

  String encode() => jsonEncode(toMap());

  static MatchingQuestionData? tryDecode(String raw) {
    try {
      final x = jsonDecode(raw);
      return x is Map
          ? MatchingQuestionData.fromMap(Map<String, Object?>.from(x))
          : null;
    } catch (_) {
      return null;
    }
  }

  MatchingQuestionData copyWith({
    String? headerA,
    String? headerB,
    List<String>? itemsA,
    List<String>? itemsB,
    MatchingNumbering? numberingA,
    MatchingNumbering? numberingB,
    int? headerColorA,
    int? headerColorB,
    bool clearHeaderColorA = false,
    bool clearHeaderColorB = false,
    MatchingCellSpacing? headerSpacingA,
    MatchingCellSpacing? headerSpacingB,
    List<MatchingCellSpacing>? cellSpacingA,
    List<MatchingCellSpacing>? cellSpacingB,
    List<String>? paragraphsBelow,
    double? columnGapMm,
  }) {
    List<MatchingCellSpacing> resized(
      List<MatchingCellSpacing> source,
      int count,
    ) => List.generate(
          count,
          (index) => index < source.length
              ? source[index]
              : const MatchingCellSpacing(),
        );
    final nextItemsA = itemsA ?? this.itemsA;
    final nextItemsB = itemsB ?? this.itemsB;
    return MatchingQuestionData(
        version: version,
        headerA: headerA ?? this.headerA,
        headerB: headerB ?? this.headerB,
        itemsA: itemsA ?? this.itemsA,
        itemsB: itemsB ?? this.itemsB,
        numberingA: numberingA ?? this.numberingA,
        numberingB: numberingB ?? this.numberingB,
        headerColorA: clearHeaderColorA ? null : (headerColorA ?? this.headerColorA),
        headerColorB: clearHeaderColorB ? null : (headerColorB ?? this.headerColorB),
        headerSpacingA: headerSpacingA ?? this.headerSpacingA,
        headerSpacingB: headerSpacingB ?? this.headerSpacingB,
        cellSpacingA: cellSpacingA ?? resized(this.cellSpacingA, nextItemsA.length),
        cellSpacingB: cellSpacingB ?? resized(this.cellSpacingB, nextItemsB.length),
        paragraphsBelow: paragraphsBelow ?? this.paragraphsBelow,
        columnGapMm: columnGapMm ?? this.columnGapMm,
      );
  }
}
