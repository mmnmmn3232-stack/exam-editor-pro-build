import 'dart:math' as math;

import 'package:flutter/painting.dart';

/// Logical score-grid layout in 595 x 842 A4 points.
/// Logical cell order is right-to-left, then top-to-bottom.
/// Geometry is the approved template geometry and must not be altered.
class ExamGradeGridLayout {
  ExamGradeGridLayout._();

  static const int maxQuestionSlotsPerPage = 7;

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
    return math.min(questionCount, pageCount * maxQuestionSlotsPerPage).toInt();
  }

  /// Labels only the logical questions that actually begin on this page.
  /// The caller supplies ordinals derived from the real page composition.
  static List<String> labelsForPage(
    int pageNumber, {
    required int totalPages,
    required List<int> questionOrdinals,
    bool isEnglish = false,
    String questionTitle = 'السؤال',
    String totalTitle = 'الدرجة الكلية',
    String pageTotalTitle = 'المجموع',
    String questionMarkTitle = 'درجة السؤال',
    String obtainedMarkTitle = 'الدرجة المستحقة',
  }) {
    if (pageNumber < 1) throw ArgumentError.value(pageNumber, 'pageNumber');
    final labels = List<String>.filled(27, '');
    labels[0] = questionTitle;
    for (var slot = 0; slot < math.min(maxQuestionSlotsPerPage, questionOrdinals.length); slot++) {
      labels[slot + 1] = ordinalWord(questionOrdinals[slot], isEnglish: isEnglish);
    }
    if (totalPages == 1) {
      labels[8] = totalTitle;
    } else if (pageNumber == totalPages) {
      if (questionOrdinals.length < maxQuestionSlotsPerPage) {
        labels[questionOrdinals.length + 1] = pageTotalTitle;
      }
      labels[8] = totalTitle;
    } else {
      labels[8] = pageTotalTitle;
    }
    labels[9] = questionMarkTitle;
    labels[18] = obtainedMarkTitle;
    return labels;
  }

  /// Resolves marks by stable logical-question ID, never by list position.
  static List<String> valuesForPage(
    int pageNumber, {
    required int totalPages,
    required List<String> questionIds,
    List<String>? allQuestionIds,
    required Map<String, int?> questionGradesById,
  }) {
    if (pageNumber < 1 || pageNumber > totalPages) {
      throw ArgumentError.value(pageNumber, 'pageNumber');
    }
    final values = List<String>.filled(27, '');
    for (var slot = 0; slot < math.min(maxQuestionSlotsPerPage, questionIds.length); slot++) {
      final mark = questionGradesById[questionIds[slot]];
      if (mark != null) values[10 + slot] = mark.toString();
    }

    // Keep the two aggregates deliberately separate:
    // - pageTotal uses only IDs belonging to the page being rendered.
    // - overallTotal uses only IDs belonging to the current exam, across pages.
    // Explicit exam IDs also exclude stale/deleted grade-map entries.
    final pageTotal = _sumGrades(questionIds, questionGradesById);
    final examIds = allQuestionIds ?? questionGradesById.keys.toList();
    final overallTotal = _sumGrades(examIds, questionGradesById);

    final hasPageGrade = questionIds.any(
      (id) => questionGradesById[id] != null,
    );
    if (hasPageGrade) {
      if (totalPages > 1 && pageNumber == totalPages &&
          questionIds.length < maxQuestionSlotsPerPage) {
        // On the final multi-page sheet, "المجموع" occupies the next
        // available question slot; the last column is reserved for the
        // overall "الدرجة الكلية".
        values[10 + questionIds.length] = formatTotal(pageTotal);
      } else {
        // Single-page exams show the overall total here; earlier pages
        // show their own page subtotal.
        values[17] = formatTotal(pageTotal);
      }
    }

    final hasExamGrade = examIds.any(
      (id) => questionGradesById[id] != null,
    );
    if (totalPages > 1 && pageNumber == totalPages && hasExamGrade) {
      values[17] = formatTotal(overallTotal);
    }
    return values;
  }

  static int _sumGrades(
    Iterable<String> questionIds,
    Map<String, int?> questionGradesById,
  ) => questionIds
      .map((id) => questionGradesById[id])
      .whereType<int>()
      .fold<int>(0, (sum, value) => sum + value);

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
