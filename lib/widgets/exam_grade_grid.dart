import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// Logical score-grid layout in 595 x 842 A4 points.
/// Logical cell order is right-to-left, then top-to-bottom.
/// Geometry is the approved template geometry and must not be altered.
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
    return Rect.fromLTRB(bounds[0], _rowTops[row], bounds[1], _rowBottoms[row]);
  }

  static int effectiveGradeCount(int questionCount, int pageCount) {
    if (questionCount <= 0 || pageCount <= 0) return 0;
    final capacity = pageCount == 1 ? 7 : math.min(21, pageCount * 7 - 1).toInt();
    return math.min(questionCount, capacity).toInt();
  }

  static List<String> labelsForPage(
    int pageNumber, {
    int totalPages = 1,
    int questionCount = 7,
    bool isEnglish = false,
    String questionTitle = 'السؤال',
    String totalTitle = 'المجموع',
    String questionMarkTitle = 'درجة السؤال',
    String obtainedMarkTitle = 'الدرجة المستحقة',
  }) {
    if (pageNumber < 1) throw ArgumentError.value(pageNumber, 'pageNumber');
    if (totalPages < pageNumber) throw ArgumentError.value(totalPages, 'totalPages');
    final firstOrdinal = (pageNumber - 1) * 7 + 1;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final questionSlots = isFinalMultiPage ? 6 : 7;
    final labels = List<String>.filled(27, '');
    labels[0] = questionTitle;
    for (var slot = 0; slot < questionSlots; slot++) {
      final ordinal = firstOrdinal + slot;
      if (ordinal <= questionCount) labels[slot + 1] = ordinalWord(ordinal);
    }
    labels[8] = totalTitle;
    labels[9] = questionMarkTitle;
    labels[18] = obtainedMarkTitle;
    return labels;
  }

  static List<String> valuesForPage(
    int pageNumber, {
    required int totalPages,
    required List<int?> questionGrades,
    String totalTitle = 'المجموع',
  }) {
    if (pageNumber < 1 || pageNumber > totalPages) {
      throw ArgumentError.value(pageNumber, 'pageNumber');
    }
    final values = List<String>.filled(27, '');
    final firstGradeIndex = (pageNumber - 1) * 7;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final visibleQuestionSlots = isFinalMultiPage ? 6 : 7;
    for (var slot = 0; slot < visibleQuestionSlots; slot++) {
      final gradeIndex = firstGradeIndex + slot;
      if (gradeIndex < questionGrades.length) {
        final value = questionGrades[gradeIndex];
        if (value != null) values[10 + slot] = value.toString();
      }
    }
    if (totalPages == 1 || isFinalMultiPage) {
      final total = questionGrades.whereType<int>().fold<int>(0, (sum, value) => sum + value);
      final hasAnyGrade = questionGrades.any((value) => value != null);
      if (isFinalMultiPage) values[16] = totalTitle;
      if (hasAnyGrade) values[17] = formatTotal(total);
    }
    return values;
  }

  static String formatTotal(int total) => '$total ${gradeUnit(total)}';

  static String gradeUnit(int value) {
    final lastTwo = value.abs() % 100;
    if (lastTwo == 1) return 'درجة واحدة';
    if (lastTwo == 2) return 'درجتان';
    if (lastTwo >= 3 && lastTwo <= 10) return 'درجات';
    return 'درجة';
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
