import 'package:flutter/painting.dart';

/// Logical score-grid layout in 595 x 842 A4 points.
/// Logical cell order is right-to-left, then top-to-bottom.
class ExamGradeGridLayout {
  ExamGradeGridLayout._();

  static const List<List<double>> _physicalColumns = [
    [43.710, 97.254],
    [100.533, 154.077],
    [157.355, 210.900],
    [214.178, 267.176],
    [271.001, 324.545],
    [327.277, 380.822],
    [384.100, 437.645],
    [440.923, 494.467],
    [497.746, 551.290],
  ];

  static const List<double> _rowTops = [169.387, 191.314, 213.789];
  static const List<double> _rowBottoms = [189.669, 211.596, 234.620];

  static Rect cellRect(int logicalCellIndex) {
    if (logicalCellIndex < 0 || logicalCellIndex >= 27) {
      throw RangeError.range(logicalCellIndex, 0, 26, 'logicalCellIndex');
    }
    final row = logicalCellIndex ~/ 9;
    final columnFromRight = logicalCellIndex % 9;
    final physicalColumn = 8 - columnFromRight;
    final bounds = _physicalColumns[physicalColumn];
    return Rect.fromLTRB(
      bounds[0],
      _rowTops[row],
      bounds[1],
      _rowBottoms[row],
    );
  }

  static List<String> labelsForPage(
    int pageNumber, {
    bool isEnglish = false,
  }) {
    if (pageNumber < 1) {
      throw ArgumentError.value(pageNumber, 'pageNumber');
    }
    final firstOrdinal = (pageNumber - 1) * 7 + 1;
    final questionWord = isEnglish ? 'Question' : 'السؤال';
    final totalWord = isEnglish ? 'Total' : 'المجموع';
    final questionMarkWord = isEnglish ? 'Mark' : 'درجة السؤال';
    final obtainedMarkWord = isEnglish ? 'Obtained Mark' : 'الدرجة المستحقة';

    return [
      questionWord,
      for (var ordinal = firstOrdinal; ordinal < firstOrdinal + 7; ordinal++)
        ordinalWord(ordinal, isEnglish: isEnglish),
      totalWord,
      questionMarkWord,
      '', '', '', '', '', '', '', '',
      obtainedMarkWord,
      '', '', '', '', '', '', '', '',
    ];
  }

  static String ordinalWord(int number, {bool isEnglish = false}) {
    if (number < 1) throw ArgumentError.value(number, 'number');
    if (isEnglish) {
      const words = [
        'One', 'Two', 'Three', 'Four', 'Five', 'Six', 'Seven',
        'Eight', 'Nine', 'Ten', 'Eleven', 'Twelve', 'Thirteen',
        'Fourteen', 'Fifteen', 'Sixteen', 'Seventeen', 'Eighteen',
        'Nineteen', 'Twenty', 'Twenty-one',
      ];
      return number <= words.length ? words[number - 1] : number.toString();
    }
    const words = [
      'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس',
      'السابع', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
      'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'الخامس عشر',
      'السادس عشر', 'السابع عشر', 'الثامن عشر', 'التاسع عشر',
      'العشرون', 'الحادي والعشرون',
    ];
    if (number <= words.length) return words[number - 1];
    final digits = number.toString().split('').map((digit) {
      const arabicDigits = '٠١٢٣٤٥٦٧٨٩';
      return arabicDigits[int.parse(digit)];
    }).join();
    return 'رقم $digits';
  }
}
