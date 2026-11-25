import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';
void main() {
  test('single-page exam keeps seven editable marks and calculates the total', () {
    final labels = ExamGradeGridLayout.labelsForPage(1, totalPages: 1, questionCount: 7);
    expect(labels.take(9), ['السؤال','الأول','الثاني','الثالث','الرابع','الخامس','السادس','السابع','المجموع']);
    final values = ExamGradeGridLayout.valuesForPage(1, totalPages: 1, questionGrades: [1,2,3,4,5,6,7]);
    expect(values.skip(10).take(7), ['1','2','3','4','5','6','7']);
    expect(values[17], '28 درجة');
  });
  test('two-page exam reserves Q14 and shows the overall total on the final page', () {
    final labels = ExamGradeGridLayout.labelsForPage(2, totalPages: 2, questionCount: 13);
    expect(labels.take(9), ['السؤال','الثامن','التاسع','العاشر','الحادي عشر','الثاني عشر','الثالث عشر','','المجموع']);
    final grades = List<int?>.generate(13, (i) => i + 1);
    final p1 = ExamGradeGridLayout.valuesForPage(1, totalPages: 2, questionGrades: grades);
    final p2 = ExamGradeGridLayout.valuesForPage(2, totalPages: 2, questionGrades: grades);
    expect(p1.skip(10).take(7), ['1','2','3','4','5','6','7']);
    expect(p1[17], isEmpty);
    expect(p2.skip(10).take(6), ['8','9','10','11','12','13']);
    expect(p2[16], 'المجموع');
    expect(p2[17], '91 درجة');
  });
  test('three-page exam preserves Q8-Q14 and reserves Q21 on final page', () {
    final p2 = ExamGradeGridLayout.labelsForPage(2, totalPages: 3, questionCount: 20);
    expect(p2.take(9), ['السؤال','الثامن','التاسع','العاشر','الحادي عشر','الثاني عشر','الثالث عشر','الرابع عشر','المجموع']);
    final p3 = ExamGradeGridLayout.labelsForPage(3, totalPages: 3, questionCount: 20);
    expect(p3.take(9), ['السؤال','الخامس عشر','السادس عشر','السابع عشر','الثامن عشر','التاسع عشر','العشرون','','المجموع']);
    final values = ExamGradeGridLayout.valuesForPage(3, totalPages: 3, questionGrades: List<int?>.generate(20,(i)=>i+1));
    expect(values.skip(10).take(6), ['15','16','17','18','19','20']);
    expect(values[16], 'المجموع');
    expect(values[17], '210 درجات');
  });
  test('grade field count respects page capacity', () {
    expect(ExamGradeGridLayout.effectiveGradeCount(7,1),7);
    expect(ExamGradeGridLayout.effectiveGradeCount(14,2),13);
    expect(ExamGradeGridLayout.effectiveGradeCount(21,3),20);
    expect(ExamGradeGridLayout.effectiveGradeCount(9,2),9);
    expect(ExamGradeGridLayout.effectiveGradeCount(0,1),0);
  });
  test('Arabic wording handles singular, dual and plural totals', () {
    expect(ExamGradeGridLayout.formatTotal(1),'1 درجة واحدة');
    expect(ExamGradeGridLayout.formatTotal(2),'2 درجتان');
    expect(ExamGradeGridLayout.formatTotal(3),'3 درجات');
    expect(ExamGradeGridLayout.formatTotal(11),'11 درجة');
  });
  test('grades persist through settings serialization and reload', () {
    const settings = ExamSheetSettings(questionGrades: [3,null,4,0]);
    final restored = ExamSheetSettings.fromMap(Map<String,dynamic>.from(settings.toMap()));
    expect(restored.questionGrades,[3,null,4,0]);
  });
  test('approved score-grid geometry is unchanged and RTL ordered', () {
    final first=ExamGradeGridLayout.cellRect(0), ninth=ExamGradeGridLayout.cellRect(8), tenth=ExamGradeGridLayout.cellRect(9);
    expect(first.left,greaterThan(ninth.left));
    expect(first.top,closeTo(ninth.top,0.001));
    expect(tenth.top,greaterThan(first.top));
    expect(first.left,closeTo(497.746,0.001));
    expect(ninth.left,closeTo(43.710,0.001));
  });
}
