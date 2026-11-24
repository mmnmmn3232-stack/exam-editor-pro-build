import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

void main() {
  test('single-page exam preserves all seven question slots and shows its total', () {
    final labels = ExamGradeGridLayout.labelsForPage(1, totalPages: 1, questionCount: 7);
    expect(labels.take(9), [
      'السؤال', 'الأول', 'الثاني', 'الثالث', 'الرابع',
      'الخامس', 'السادس', 'السابع', 'المجموع',
    ]);
    expect(labels[9], 'درجة السؤال');
    expect(labels[18], 'الدرجة المستحقة');
    final values = ExamGradeGridLayout.valuesForPage(
      1, totalPages: 1, questionGrades: [1, 2, 3, 4, 5, 6, 7],
    );
    expect(values.skip(10).take(7), ['1', '2', '3', '4', '5', '6', '7']);
    expect(values[17], '28 درجة');
    expect(values.skip(19), everyElement(isEmpty));
  });

  test('two-page exam omits Q14 and reserves final two value cells for total', () {
    final labels = ExamGradeGridLayout.labelsForPage(2, totalPages: 2, questionCount: 13);
    expect(labels.take(9), [
      'السؤال', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
      'الثاني عشر', 'الثالث عشر', '', 'المجموع',
    ]);
    final grades = List<int?>.generate(13, (index) => index + 1);
    final pageOne = ExamGradeGridLayout.valuesForPage(1, totalPages: 2, questionGrades: grades);
    final lastPage = ExamGradeGridLayout.valuesForPage(2, totalPages: 2, questionGrades: grades);
    expect(pageOne.skip(10).take(7), ['1', '2', '3', '4', '5', '6', '7']);
    expect(pageOne[17], isEmpty);
    expect(lastPage.skip(10).take(6), ['8', '9', '10', '11', '12', '13']);
    expect(lastPage[16], 'المجموع');
    expect(lastPage[17], '91 درجة');
    expect(lastPage.skip(19), everyElement(isEmpty));
  });

  test('three-page exam keeps Q8-Q14 on page two and omits Q21 on final page', () {
    final pageTwo = ExamGradeGridLayout.labelsForPage(2, totalPages: 3, questionCount: 20);
    expect(pageTwo.take(9), [
      'السؤال', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
      'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'المجموع',
    ]);
    final finalPage = ExamGradeGridLayout.labelsForPage(3, totalPages: 3, questionCount: 20);
    expect(finalPage.take(9), [
      'السؤال', 'الخامس عشر', 'السادس عشر', 'السابع عشر',
      'الثامن عشر', 'التاسع عشر', 'العشرون', '', 'المجموع',
    ]);
    final grades = List<int?>.generate(20, (index) => index + 1);
    final values = ExamGradeGridLayout.valuesForPage(3, totalPages: 3, questionGrades: grades);
    expect(values.skip(10).take(6), ['15', '16', '17', '18', '19', '20']);
    expect(values[16], 'المجموع');
    expect(values[17], '210 درجات');
  });

  test('field count follows actual questions and excludes only the final total slot', () {
    expect(ExamGradeGridLayout.effectiveGradeCount(7, 1), 7);
    expect(ExamGradeGridLayout.effectiveGradeCount(14, 2), 13);
    expect(ExamGradeGridLayout.effectiveGradeCount(21, 3), 20);
    expect(ExamGradeGridLayout.effectiveGradeCount(9, 2), 9);
    expect(ExamGradeGridLayout.effectiveGradeCount(0, 1), 0);
  });

  test('Arabic degree wording handles singular, dual, plural and compound totals', () {
    expect(ExamGradeGridLayout.formatTotal(1), '1 درجة واحدة');
    expect(ExamGradeGridLayout.formatTotal(2), '2 درجتان');
    expect(ExamGradeGridLayout.formatTotal(3), '3 درجات');
    expect(ExamGradeGridLayout.formatTotal(11), '11 درجة');
  });

  test('approved grid geometry remains unchanged and RTL ordered', () {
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
