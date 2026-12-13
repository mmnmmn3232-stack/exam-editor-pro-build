import 'dart:math' as math;
import 'package:flutter/painting.dart';

/// Logical score-grid layout in 595 x 842 A4 points.
/// Logical cell order is right-to-left, then top-to-bottom.
class ExamGradeGridLayout {
  ExamGradeGridLayout._();

  static const List<List<double>> _physicalColumns = [
    [40.000, 93.064], [96.823, 149.887], [153.645, 206.710],
    [210.468, 262.986], [267.291, 320.355], [323.567, 376.632],
    [380.390, 433.455], [437.213, 490.277], [494.036, 547.100],
  ];
  // Identical shared Y coordinates keep adjacent row borders to one line.
  static const List<double> _rowTops = [169.387, 190.4915, 212.6925];
  static const List<double> _rowBottoms = [190.4915, 212.6925, 234.620];

  static Rect cellRect(int logicalCellIndex) {
    if (logicalCellIndex < 0 || logicalCellIndex >= 27) {
      throw RangeError.range(logicalCellIndex, 0, 26, 'logicalCellIndex');
    }
    final row = logicalCellIndex ~/ 9;
    final bounds = _physicalColumns[8 - (logicalCellIndex % 9)];
    return Rect.fromLTRB(bounds[0] + 3.95, _rowTops[row], bounds[1] + 3.95, _rowBottoms[row]);
  }

  /// Legacy grades are keyed by visible question order. Resolve them only when
  /// the list is a complete positional snapshot and no question has an
  /// identity-bound grade already; partial/mixed data is ambiguous.
  static bool canResolveLegacyQuestionGrades({
    required int logicalQuestionCount,
    required List<int?> legacyGrades,
    required List<String> identityGradeLabels,
  }) =>
      logicalQuestionCount > 0 &&
      legacyGrades.length == logicalQuestionCount &&
      identityGradeLabels.length == logicalQuestionCount &&
      identityGradeLabels.every((label) => label.trim().isEmpty);

  static int effectiveGradeCount(int questionCount, int pageCount) {
    if (questionCount <= 0 || pageCount <= 0) return 0;
    final capacity = math.min(18, pageCount * 6).toInt();
    return math.min(questionCount, capacity).toInt();
  }

  /// Row one is always Arabic, regardless of the surrounding UI language.
  /// It contains question ordinals, page subtotal, and (on the final page)
  /// the whole-exam total. The five supported layouts are handled explicitly
  /// by the same page/finality rules.
  static List<String> labelsForPage(int pageNumber, {
    int totalPages = 1,
    int questionCount = 6,
    List<int>? questionOrdinals,
    bool isEnglish = false,
    String questionTitle = 'السؤال',
    String totalTitle = 'المجموع',
    String overallTitle = 'الدرجة الكلية',
    String questionMarkTitle = 'درجة السؤال',
    String obtainedMarkTitle = 'الدرجة المستحقة',
  }) {
    if (pageNumber < 1) throw ArgumentError.value(pageNumber, 'pageNumber');
    if (totalPages < pageNumber) throw ArgumentError.value(totalPages, 'totalPages');

    final firstOrdinal = (pageNumber - 1) * 6 + 1;
    final isSinglePage = totalPages == 1;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final questionSlots = 6;
    final labels = List<String>.filled(27, '');

    labels[0] = questionTitle;
    for (var slot = 0; slot < questionSlots; slot++) {
      final ordinal = questionOrdinals != null && slot < questionOrdinals.length
          ? questionOrdinals[slot]
          : firstOrdinal + slot;
      if (questionOrdinals != null ? slot < questionOrdinals.length : ordinal <= questionCount) {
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

  /// Formats a grade exactly as it is shown in the question capsule.
  static String formatGradeLabel(String rawGrade, {bool isEnglish = false}) {
    final grade = numericGradeFromLabel(rawGrade);
    if (grade == null) return '';
    if (isEnglish) return '$grade ${grade == 1 ? 'mark' : 'marks'}';
    return formatTotal(grade);
  }

  /// Normalizes newly entered or legacy grade values to an integer string.
  /// Invalid free-form text is rejected instead of being displayed as a grade.
  static String normalizeGradeInput(String rawGrade) =>
      numericGradeFromLabel(rawGrade)?.toString() ?? '';

  /// Accepts an empty editing value or a complete integer in Latin, Arabic,
  /// or Persian digits. Invalid pasted values (including decimals) are rejected.
  static bool isValidIntegerGradeInput(String value) =>
      RegExp(r'^[0-9٠-٩۰-۹]*$').hasMatch(value);

  /// Extracts a leading integer for totals while retaining the original
  /// free-form label for display. Supports Arabic and Persian digits.
  static int? numericGradeFromLabel(String label) {
    final value = label
        .trim()
        .replaceAll(RegExp(r'[\u0640\s]+'), '')
        .replaceAll('ة', 'ه');

    // Word-only Arabic grade labels are valid numeric grades too.
    switch (value) {
      case 'درجه':
      case 'درجهواحده':
        return 1;
      case 'درجتان':
      case 'درجتين':
        return 2;
    }

    // Preserve support for labels that begin with Arabic, Persian, or Latin digits.
    final match = RegExp(r'^\s*([0-9٠-٩۰-۹]+)(?:\s|$)')
        .firstMatch(label);
    if (match == null) return null;
    final normalized = match.group(1)!.runes.map((rune) {
      if (rune >= 0x0660 && rune <= 0x0669) {
        return String.fromCharCode(rune - 0x0660 + 0x30);
      }
      if (rune >= 0x06F0 && rune <= 0x06F9) {
        return String.fromCharCode(rune - 0x06F0 + 0x30);
      }
      return String.fromCharCode(rune);
    }).join();
    return int.tryParse(normalized);
  }

  /// Row two mirrors capsule labels; the legacy integer list is used only
  /// when no capsule labels are supplied by older callers.
  static List<String> valuesForPage(int pageNumber, {
    required int totalPages,
    required List<int?> questionGrades,
    List<String>? questionGradeLabels,
    List<int>? pageQuestionIndexes,
    String totalTitle = 'المجموع',
  }) {
    if (pageNumber < 1 || pageNumber > totalPages) {
      throw ArgumentError.value(pageNumber, 'pageNumber');
    }

    final values = List<String>.filled(27, '');
    final firstGradeIndex = (pageNumber - 1) * 6;
    final isFinalMultiPage = totalPages > 1 && pageNumber == totalPages;
    final questionSlots = 6;
    final pageGrades = <int>[];
    // Arithmetic always uses integer values. Display labels are presentation-only.
    final allNumericGrades = questionGrades.whereType<int>().toList();

    for (var slot = 0; slot < questionSlots; slot++) {
      final gradeIndex = pageQuestionIndexes != null
          ? (slot < pageQuestionIndexes.length ? pageQuestionIndexes[slot] : -1)
          : firstGradeIndex + slot;
      final grade = gradeIndex >= 0 && gradeIndex < questionGrades.length
          ? questionGrades[gradeIndex]
          : null;
      if (questionGradeLabels != null) {
        if (gradeIndex >= 0 && gradeIndex < questionGradeLabels.length) {
          values[10 + slot] = formatGradeLabel(questionGradeLabels[gradeIndex]);
        }
      } else if (grade != null) {
        values[10 + slot] = formatGradeLabel(grade.toString());
      }
      if (grade != null) pageGrades.add(grade);
    }

    final hasPageGrade = pageGrades.isNotEmpty;
    final pageSubtotal = pageGrades.fold<int>(0, (sum, grade) => sum + grade);
    final hasAnyGrade = allNumericGrades.isNotEmpty;
    final overallTotal = allNumericGrades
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

  static String formatTotal(int total) {
    if (total == 1) return 'درجة واحدة';
    if (total == 2) return 'درجتان';
    return '$total ${gradeUnit(total)}';
  }

  static String gradeUnit(int value) {
    final absolute = value.abs();
    if (absolute == 1) return 'درجة واحدة';
    if (absolute == 2) return 'درجتان';
    if (absolute >= 3 && absolute <= 10) return 'درجات';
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
