import 'dart:math' as math;
import 'package:flutter/painting.dart';

/// Logical score-grid layout in 595 x 842 A4 points.
/// Logical cell order is right-to-left, then top-to-bottom.
class ExamGradeGridLayout {
  ExamGradeGridLayout._();

  static const List<List<double>> _physicalColumns = [
    [43.710, 97.254], [100.533, 154.077], [157.355, 210.900],
    [214.178, 267.176], [271.001, 324.545], [327.277, 380.822],
    [384.100, 437.645], [440.923, 494.467], [497.746, 551.290],
  ];
  static const List<double> _rowTops = [169.387, 191.314, 213.789];
  static const List<double> _rowBottoms = [189.669, 211.596, 234.620];

  static Rect cellRect(int logicalCellIndex) {
    if (logicalCellIndex < 0 || logicalCellIndex >= 27) {
      throw RangeError.range(logicalCellIndex, 0, 26, 'logicalCellIndex');
    }
    final row = logicalCellIndex ~/ 9;
    final bounds = _physicalColumns[8 - (logicalCellIndex % 9)];
    return Rect.fromLTRB(bounds[0], _rowTops[row], bounds[1], _rowBottoms[row]);
  }

  static int effectiveGradeCount(int questionCount, int pageCount) {
    if (questionCount <= 0 || pageCount <= 0) return 0;
    final capacity = pageCount == 1 ? 7 : math.min(21, pageCount * 7 - 1).toInt();
    return math.min(questionCount, capacity).toInt();
  }

  /// Row one is always Arabic, regardless of the surrounding UI language.
  /// It contains question ordinals, page subtotal, and (on the final page)
  /// the whole-exam total. The five supported layouts are handled explicitly
  /// by the same page/finality rules.
  static List<String> labelsForPage(int pageNumber, {
    int totalPages = 1,
    int questionCount = 7,
    bool isEnglish = false,
    String questionTitle = 'السؤال',
    String totalTitle = 'المجموع',
    String overallTitle = 'الدرجة الكلية',
    String questionMarkTitle = 'درجة السؤال',
    String obtainedMarkTitle = 'الدرجة المستحقة',
  }) {
    if (pageNumber < 1) throw ArgumentError.value(pageNumber, 'pageNumber');
    if (totalPages < pageNumber) throw ArgumentError.value(totalPages, 'totalPages');

    final firstOrdinal = (pageNumber - 1) * 7 + 1;
    final isSinglePage = totalPages == 1;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final questionSlots = isFinalMultiPage ? 6 : 7;
    final labels = List<String>.filled(27, '');

    labels[0] = questionTitle;
    for (var slot = 0; slot < questionSlots; slot++) {
      final ordinal = firstOrdinal + slot;
      if (ordinal <= questionCount) {
        labels[slot + 1] = ordinalWord(ordinal, isEnglish: false);
      }
    }

    if (isFinalMultiPage) {
      // The 7th question position becomes the page subtotal; the last
      // position becomes the whole-exam total.
      labels[7] = totalTitle;
      labels[8] = overallTitle;
    } else {
      // Single page: the final cell is the whole-exam total.
      // Non-final pages: the final cell is this page's subtotal.
      labels[8] = isSinglePage ? overallTitle : totalTitle;
    }

    labels[9] = questionMarkTitle;
    labels[18] = obtainedMarkTitle;
    return labels;
  }

  /// Row two: editable question marks, followed by this page's subtotal and,
  /// on a final multi-page sheet, the whole-exam total in the last cell.
  static List<String> valuesForPage(int pageNumber, {
    required int totalPages,
    required List<int?> questionGrades,
    String totalTitle = 'المجموع',
  }) {
    if (pageNumber < 1 || pageNumber > totalPages) {
      throw ArgumentError.value(pageNumber, 'pageNumber');
    }

    final values = List<String>.filled(27, '');
    final firstGradeIndex = (pageNumber - 1) * 7;
    final isSinglePage = totalPages == 1;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final questionSlots = isFinalMultiPage ? 6 : 7;
    final pageGrades = <int>[];

    for (var slot = 0; slot < questionSlots; slot++) {
      final gradeIndex = firstGradeIndex + slot;
      if (gradeIndex < questionGrades.length) {
        final grade = questionGrades[gradeIndex];
        if (grade != null) {
          values[10 + slot] = grade.toString();
          pageGrades.add(grade);
        }
      }
    }

    final hasPageGrade = pageGrades.isNotEmpty;
    final pageSubtotal = pageGrades.fold<int>(0, (sum, grade) => sum + grade);
    final hasAnyGrade = questionGrades.any((grade) => grade != null);
    final overallTotal = questionGrades
        .whereType<int>()
        .fold<int>(0, (sum, grade) => sum + grade);

    if (isFinalMultiPage) {
      if (hasPageGrade) values[16] = formatTotal(pageSubtotal);
      if (hasAnyGrade) values[17] = formatTotal(overallTotal);
    } else {
      // On a single page this value is simultaneously the page subtotal and
      // whole-exam total, but its heading is "الدرجة الكلية".
      if (hasPageGrade) values[17] = formatTotal(pageSubtotal);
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
      const words = ['One','Two','Three','Four','Five','Six','Seven','Eight','Nine','Ten','Eleven','Twelve','Thirteen','Fourteen','Fifteen','Sixteen','Seventeen','Eighteen','Nineteen','Twenty','Twenty-one'];
      return number <= words.length ? words[number - 1] : number.toString();
    }
    const words = ['الأول','الثاني','الثالث','الرابع','الخامس','السادس','السابع','الثامن','التاسع','العاشر','الحادي عشر','الثاني عشر','الثالث عشر','الرابع عشر','الخامس عشر','السادس عشر','السابع عشر','الثامن عشر','التاسع عشر','العشرون','الحادي والعشرون'];
    if (number <= words.length) return words[number - 1];
    const digits = '٠١٢٣٤٥٦٧٨٩';
    return 'رقم ${number.toString().split('').map((d) => digits[int.parse(d)]).join()}';
  }
}
