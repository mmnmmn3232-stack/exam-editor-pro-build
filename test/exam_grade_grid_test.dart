import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

void main() {
  test('page one keeps the approved first seven question headings', () {
    final labels = ExamGradeGridLayout.labelsForPage(1);

    expect(labels.take(9), [
      'السؤال', 'الأول', 'الثاني', 'الثالث', 'الرابع',
      'الخامس', 'السادس', 'السابع', 'المجموع',
    ]);
    expect(labels[9], 'درجة السؤال');
    expect(labels[18], 'الدرجة المستحقة');
    expect(labels.skip(10).take(8), everyElement(isEmpty));
    expect(labels.skip(19), everyElement(isEmpty));
  });

  test('page two continues with questions eight through fourteen', () {
    final labels = ExamGradeGridLayout.labelsForPage(2);
    expect(labels.take(9), [
      'السؤال', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر',
      'الثاني عشر', 'الثالث عشر', 'الرابع عشر', 'المجموع',
    ]);
  });

  test('page three continues with questions fifteen through twenty-one', () {
    final labels = ExamGradeGridLayout.labelsForPage(3);
    expect(labels.take(9), [
      'السؤال', 'الخامس عشر', 'السادس عشر', 'السابع عشر',
      'الثامن عشر', 'التاسع عشر', 'العشرون', 'الحادي والعشرون',
      'المجموع',
    ]);
  });

  test('score grid labels remain Arabic even in English exams', () {
    for (var page = 1; page <= 3; page++) {
      expect(
        ExamGradeGridLayout.labelsForPage(page, isEnglish: true),
        ExamGradeGridLayout.labelsForPage(page),
      );
    }
    expect(ExamGradeGridLayout.labelsForPage(1, isEnglish: true).take(9), [
      'السؤال', 'الأول', 'الثاني', 'الثالث', 'الرابع',
      'الخامس', 'السادس', 'السابع', 'المجموع',
    ]);
  });

  test('logical grid cells are ordered right-to-left in each row', () {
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
