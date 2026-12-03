import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

void main() {
  group('five approved score-grid layouts', () {
    test('1. single page: seven questions and overall total heading', () {
      final labels = ExamGradeGridLayout.labelsForPage(
        1, totalPages: 1, questionCount: 7,
      );
      expect(labels.take(9), [
        'السؤال', 'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس',
        'السادس', 'السابع', 'الدرجة الكلية',
      ]);
      final values = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 1, questionGrades: [1, 2, 3, 4, 5, 6, 7],
      );
      expect(values.skip(10).take(7), ['1 درجة واحدة', '2 درجتان', '3 درجات', '4 درجات', '5 درجات', '6 درجات', '7 درجات']);
      expect(values[17], '28 درجة');
      expect(values[16], '7 درجات');
      expect(labels[18], 'الدرجة المستحقة');
      expect(labels.skip(19).take(8), everyElement(''));
    });

    test('2. first page of a multi-page exam: seven questions and page subtotal', () {
      final labels = ExamGradeGridLayout.labelsForPage(
        1, totalPages: 2, questionCount: 13,
      );
      expect(labels.take(9), [
        'السؤال', 'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس',
        'السادس', 'السابع', 'المجموع',
      ]);
      final grades = List<int?>.generate(13, (i) => i + 1);
      final values = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 2, questionGrades: grades,
      );
      expect(values.skip(10).take(7), ['1 درجة واحدة', '2 درجتان', '3 درجات', '4 درجات', '5 درجات', '6 درجات', '7 درجات']);
      expect(values[17], '28 درجة');
      expect(values[16], '7 درجات');
    });

    test('3. second and final page of a two-page exam: Q14 replaced by subtotal', () {
      final grades = List<int?>.generate(13, (i) => i + 1);
      final labels = ExamGradeGridLayout.labelsForPage(
        2, totalPages: 2, questionCount: 13,
      );
      expect(labels.take(9), [
        'السؤال', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
        'الثاني عشر', 'الثالث عشر', 'المجموع', 'الدرجة الكلية',
      ]);
      final values = ExamGradeGridLayout.valuesForPage(
        2, totalPages: 2, questionGrades: grades,
      );
      expect(values.skip(10).take(6), ['8 درجات', '9 درجات', '10 درجات', '11 درجة', '12 درجة', '13 درجة']);
      expect(values[16], '63 درجة');
      expect(values[17], '91 درجة');
    });

    test('4. second page of a three-page exam: Q14 remains and last cell is subtotal', () {
      final grades = List<int?>.generate(20, (i) => i + 1);
      final labels = ExamGradeGridLayout.labelsForPage(
        2, totalPages: 3, questionCount: 20,
      );
      expect(labels.take(9), [
        'السؤال', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
        'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'المجموع',
      ]);
      final values = ExamGradeGridLayout.valuesForPage(
        2, totalPages: 3, questionGrades: grades,
      );
      expect(values.skip(10).take(7), ['8 درجات', '9 درجات', '10 درجات', '11 درجة', '12 درجة', '13 درجة', '14 درجة']);
      expect(values[17], '77 درجة');
    });

    test('5. third and final page: Q21 replaced by subtotal and overall total last', () {
      final grades = List<int?>.generate(20, (i) => i + 1);
      final labels = ExamGradeGridLayout.labelsForPage(
        3, totalPages: 3, questionCount: 20,
      );
      expect(labels.take(9), [
        'السؤال', 'الخامس عشر', 'السادس عشر', 'السابع عشر',
        'الثامن عشر', 'التاسع عشر', 'العشرون', 'المجموع', 'الدرجة الكلية',
      ]);
      final values = ExamGradeGridLayout.valuesForPage(
        3, totalPages: 3, questionGrades: grades,
      );
      expect(values.skip(10).take(6), ['15 درجة', '16 درجة', '17 درجة', '18 درجة', '19 درجة', '20 درجة']);
      expect(values[16], '105 درجة');
      expect(values[17], '210 درجة');
    });
  });

  test('page subtotal and overall total update when any question grade changes', () {
    final before = List<int?>.generate(13, (i) => i + 1);
    final after = List<int?>.from(before)..[0] = 10;
    final pageOneBefore = ExamGradeGridLayout.valuesForPage(
      1, totalPages: 2, questionGrades: before,
    );
    final pageOneAfter = ExamGradeGridLayout.valuesForPage(
      1, totalPages: 2, questionGrades: after,
    );
    final finalPageAfter = ExamGradeGridLayout.valuesForPage(
      2, totalPages: 2, questionGrades: after,
    );
    expect(pageOneBefore[17], '28 درجة');
    expect(pageOneAfter[17], '37 درجة');
    expect(finalPageAfter[16], '63 درجة');
    expect(finalPageAfter[17], '100 درجة');
  });

  test('third row only labels the first cell and leaves all other cells empty', () {
    for (var page = 1; page <= 3; page++) {
      final labels = ExamGradeGridLayout.labelsForPage(
        page, totalPages: 3, questionCount: 20,
      );
      expect(labels[18], 'الدرجة المستحقة');
      expect(labels.skip(19).take(8), everyElement(''));
    }
  });

  test('grade count respects the approved page capacities', () {
    expect(ExamGradeGridLayout.effectiveGradeCount(7, 1), 7);
    expect(ExamGradeGridLayout.effectiveGradeCount(13, 2), 13);
    expect(ExamGradeGridLayout.effectiveGradeCount(20, 3), 20);
    expect(ExamGradeGridLayout.effectiveGradeCount(9, 2), 9);
    expect(ExamGradeGridLayout.effectiveGradeCount(0, 1), 0);
  });

  test('Arabic wording handles singular, dual and plural totals', () {
    expect(ExamGradeGridLayout.formatTotal(1), '1 درجة واحدة');
    expect(ExamGradeGridLayout.formatTotal(2), '2 درجتان');
    expect(ExamGradeGridLayout.formatTotal(3), '3 درجات');
    expect(ExamGradeGridLayout.formatTotal(11), '11 درجة');
  });

  test('score-grid labels are presentation-only while totals use numeric grades', () {
    final values = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionGrades: const [5, null, 7, null, null, 2, null],
      questionGradeLabels: const [
        '5',
        'نصف درجة',
        '٧',
        'السؤال مؤجل',
        '',
        '2',
        'درجة كاملة',
      ],
    );

    expect(values.skip(10).take(7), [
      '5 درجات',
      '',
      '7 درجات',
      '',
      '',
      '2 درجتان',
      '',
    ]);
    expect(values[17], '14 درجة');
  });


  test('integer-only grade input normalization and Arabic display', () {
    expect(ExamGradeGridLayout.normalizeGradeInput('1'), '1');
    expect(ExamGradeGridLayout.normalizeGradeInput('٢'), '2');
    expect(ExamGradeGridLayout.normalizeGradeInput('۵'), '5');
    expect(ExamGradeGridLayout.normalizeGradeInput('5 درجات'), '5');
    expect(ExamGradeGridLayout.normalizeGradeInput('درجتان'), '2');
    expect(ExamGradeGridLayout.normalizeGradeInput('نصف درجة'), '');
    expect(ExamGradeGridLayout.isValidIntegerGradeInput(''), isTrue);
    expect(ExamGradeGridLayout.isValidIntegerGradeInput('20'), isTrue);
    expect(ExamGradeGridLayout.isValidIntegerGradeInput('٢٠'), isTrue);
    expect(ExamGradeGridLayout.isValidIntegerGradeInput('۲۰'), isTrue);
    expect(ExamGradeGridLayout.isValidIntegerGradeInput('1.5'), isFalse);
    expect(ExamGradeGridLayout.isValidIntegerGradeInput('درجة'), isFalse);
    expect(ExamGradeGridLayout.formatGradeLabel('1'), '1 درجة واحدة');
    expect(ExamGradeGridLayout.formatGradeLabel('2'), '2 درجتان');
    expect(ExamGradeGridLayout.formatGradeLabel('5'), '5 درجات');
    expect(ExamGradeGridLayout.formatTotal(11), '11 درجة');
  });

  test('four-question example displays Arabic marks and computes eleven', () {
    final values = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionGrades: const [1, 2, 5, 3],
      questionGradeLabels: const ['1', '2', '5', '3'],
    );
    expect(values.skip(10).take(4), [
      '1 درجة واحدة', '2 درجتان', '5 درجات', '3 درجات',
    ]);
    expect(values[17], '11 درجة');
  });

  test('grades persist through settings serialization and reload', () {
    const settings = ExamSheetSettings(questionGrades: [3, null, 4, 0]);
    final restored = ExamSheetSettings.fromMap(
      Map<String, dynamic>.from(settings.toMap()),
    );
    expect(restored.questionGrades, [3, null, 4, 0]);
  });

  test('score grid remains Arabic in English UI and final totals stay in fixed cells', () {
    for (final questionCount in [8, 9, 11, 13]) {
      final labels = ExamGradeGridLayout.labelsForPage(
        2,
        totalPages: 2,
        questionCount: questionCount,
        isEnglish: true,
      );
      expect(labels[1], 'الثامن');
      expect(labels[7], 'المجموع');
      expect(labels[8], 'الدرجة الكلية');
      expect(labels[9], 'درجة السؤال');
      expect(labels[18], 'الدرجة المستحقة');
      expect(
        ExamGradeGridLayout.cellRect(7).left,
        greaterThan(ExamGradeGridLayout.cellRect(8).left),
        reason: 'The subtotal cell must remain physically to the right of the overall-total cell.',
      );
      final grades = List<int?>.generate(questionCount, (index) => index + 1);
      final values = ExamGradeGridLayout.valuesForPage(
        2,
        totalPages: 2,
        questionGrades: grades,
      );
      expect(values[16], isNotEmpty, reason: 'Page subtotal remains in its fixed cell.');
      expect(values[17], isNotEmpty, reason: 'Whole-exam total remains in its fixed cell.');
    }
  });

  test('approved score-grid geometry is unchanged and RTL ordered', () {
    final first = ExamGradeGridLayout.cellRect(0);
    final ninth = ExamGradeGridLayout.cellRect(8);
    final tenth = ExamGradeGridLayout.cellRect(9);
    expect(first.left, greaterThan(ninth.left));
    expect(first.top, closeTo(ninth.top, 0.001));
    expect(tenth.top, greaterThan(first.top));
    expect(first.left, closeTo(497.746, 0.001));
    expect(ninth.left, closeTo(43.710, 0.001));
  });
}
