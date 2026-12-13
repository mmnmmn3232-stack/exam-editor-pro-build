import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

void main() {
  group('legacy question-grade resolution', () {
    test('accepts a complete positional list only when identity grades are absent', () {
      expect(ExamGradeGridLayout.canResolveLegacyQuestionGrades(
        logicalQuestionCount: 3,
        legacyGrades: [2, null, 5],
        identityGradeLabels: ['', '', ''],
      ), isTrue);
    });

    test('rejects mismatched counts and mixed identity-bound grades', () {
      expect(ExamGradeGridLayout.canResolveLegacyQuestionGrades(
        logicalQuestionCount: 3,
        legacyGrades: [2, 5],
        identityGradeLabels: ['', '', ''],
      ), isFalse);
      expect(ExamGradeGridLayout.canResolveLegacyQuestionGrades(
        logicalQuestionCount: 3,
        legacyGrades: [2, 3, 5],
        identityGradeLabels: ['', '3', ''],
      ), isFalse);
      expect(ExamGradeGridLayout.canResolveLegacyQuestionGrades(
        logicalQuestionCount: 0,
        legacyGrades: [],
        identityGradeLabels: [],
      ), isFalse);
    });

    test('renders a safely resolved legacy list in visible question order', () {
      final grades = <int?>[2, null, 5];
      final values = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 1,
        questionGrades: grades,
        questionGradeLabels: ['2', '', '5'],
        pageQuestionIndexes: [0, 1, 2],
      );
      expect(values.sublist(10, 13), ['درجتان', '', '5 درجات']);
      expect(values[17], '7 درجات');
    });
  });

  test('physical grade capacity never exceeds six questions per page', () {
    expect(ExamGradeGridLayout.effectiveGradeCount(9, 1), 6);
    expect(ExamGradeGridLayout.effectiveGradeCount(13, 2), 12);
    expect(ExamGradeGridLayout.effectiveGradeCount(21, 3), 18);
    expect(ExamGradeGridLayout.effectiveGradeCount(4, 3), 4);
  });

  test('adjacent score-grid rows share one horizontal boundary', () {
    final firstRow = ExamGradeGridLayout.cellRect(0);
    final secondRow = ExamGradeGridLayout.cellRect(9);
    final thirdRow = ExamGradeGridLayout.cellRect(18);

    expect(firstRow.top, 169.387);
    expect(firstRow.bottom, secondRow.top);
    expect(secondRow.bottom, thirdRow.top);
    expect(thirdRow.bottom, 234.620);
  });

  group('six-slot score grid', () {
    test('single page displays at most six questions and the overall total', () {
      final labels = ExamGradeGridLayout.labelsForPage(
        1, totalPages: 1, questionCount: 6,
        questionOrdinals: [1, 2, 3, 4, 5, 6],
      );
      expect(labels.sublist(1, 7), [
        'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس',
      ]);
      expect(labels[7], '');
      expect(labels[8], 'الدرجة الكلية');
      final values = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 1, questionGrades: [1, 2, 3, 4, 5, 6],
        pageQuestionIndexes: [0, 1, 2, 3, 4, 5],
      );
      expect(values.sublist(10, 16), [
        'درجة واحدة', 'درجتان', '3 درجات', '4 درجات', '5 درجات', '6 درجات',
      ]);
      expect(values[17], '21 درجة');
    });

    test('second page uses actual global question indexes and computes both totals', () {
      final grades = List<int?>.generate(12, (index) => index + 1);
      final labels = ExamGradeGridLayout.labelsForPage(
        2, totalPages: 2, questionCount: 12,
        questionOrdinals: [7, 8, 9, 10, 11, 12],
      );
      expect(labels.sublist(1, 7), [
        'السابع', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر', 'الثاني عشر',
      ]);
      expect(labels[7], 'المجموع');
      expect(labels[8], 'الدرجة الكلية');
      final values = ExamGradeGridLayout.valuesForPage(
        2, totalPages: 2, questionGrades: grades,
        pageQuestionIndexes: [6, 7, 8, 9, 10, 11],
      );
      expect(values.sublist(10, 16), [
        '7 درجات', '8 درجات', '9 درجات', '10 درجات', '11 درجة', '12 درجة',
      ]);
      expect(values[16], '57 درجة');
      expect(values[17], '78 درجة');
    });

    test('non-contiguous page membership maps grades by question identity index', () {
      final grades = <int?>[2, 3, 5, 7, 11, 13];
      final values = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 2, questionGrades: grades,
        pageQuestionIndexes: [0, 2, 5],
      );
      expect(values.sublist(10, 16), [
        'درجتان', '5 درجات', '13 درجة', '', '', '',
      ]);
      expect(values[17], '20 درجة');
    });

    test('page subtotal and overall total respond to grade changes', () {
      final before = <int?>[1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
      final after = List<int?>.of(before)..[0] = 10;
      final indexes = [0, 1, 2, 3, 4, 5];
      final beforeValues = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 2, questionGrades: before, pageQuestionIndexes: indexes,
      );
      final afterValues = ExamGradeGridLayout.valuesForPage(
        1, totalPages: 2, questionGrades: after, pageQuestionIndexes: indexes,
      );
      final finalPage = ExamGradeGridLayout.valuesForPage(
        2, totalPages: 2, questionGrades: after,
        pageQuestionIndexes: [6, 7, 8, 9, 10, 11],
      );
      expect(beforeValues[17], '21 درجة');
      expect(afterValues[17], '30 درجة');
      expect(finalPage[16], '57 درجة');
      expect(finalPage[17], '87 درجة');
    });
  });
}
