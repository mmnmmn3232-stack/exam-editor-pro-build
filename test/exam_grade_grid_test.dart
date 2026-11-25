import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';

void main() {
  test('page labels follow the actual number of questions on each page', () {
    final firstPage = ExamGradeGridLayout.labelsForPage(
      1,
      totalPages: 2,
      questionOrdinals: [1, 2, 3, 4, 5],
    );
    expect(firstPage.skip(1).take(5), [
      'الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس',
    ]);
    expect(firstPage[6], isEmpty);
    expect(firstPage[7], isEmpty);
    expect(firstPage[8], 'المجموع');

    final secondPage = ExamGradeGridLayout.labelsForPage(
      2,
      totalPages: 2,
      questionOrdinals: [6, 7, 8],
    );
    expect(secondPage.skip(1).take(3), ['السادس', 'السابع', 'الثامن']);
    expect(secondPage[4], 'المجموع');
    expect(secondPage[7], isEmpty);
    expect(secondPage[8], 'الدرجة الكلية');
  });

  test('no questions means no question ordinals or entered grade placeholders', () {
    final labels = ExamGradeGridLayout.labelsForPage(
      1,
      totalPages: 1,
      questionOrdinals: const [],
    );
    expect(labels.skip(1).take(7), everyElement(isEmpty));
    expect(labels[8], 'الدرجة الكلية');

    final values = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionIds: const [],
      questionGradesById: const {},
    );
    expect(values.skip(10).take(8), everyElement(isEmpty));
  });

  test('grades are rendered by stable question ID and null stays blank', () {
    final grades = <String, int?>{
      'q1': 2,
      'q2': null,
      'q3': 0,
      'q4': 5,
      'q5': 1,
      'q6': 8,
    };
    final firstPage = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 2,
      questionIds: ['q1', 'q2', 'q3', 'q4', 'q5'],
      questionGradesById: grades,
    );
    expect(firstPage.skip(10).take(7), ['2', '', '0', '5', '1', '', '']);
    expect(firstPage[17], '8 درجات');

    final finalPage = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q6'],
      questionGradesById: grades,
    );
    expect(finalPage[10], '8');
    expect(finalPage[11], '8 درجات');
    expect(finalPage[17], '16 درجة');
  });

  test('reordering and deleting questions never moves a grade to another ID', () {
    const grades = <String, int?>{
      'question-a': 3,
      'question-b': 7,
      'question-c': 5,
    };
    final reordered = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionIds: ['question-b', 'question-a', 'question-c'],
      questionGradesById: grades,
    );
    expect(reordered.skip(10).take(3), ['7', '3', '5']);

    final afterDelete = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionIds: ['question-a', 'question-c'],
      questionGradesById: grades,
    );
    expect(afterDelete.skip(10).take(2), ['3', '5']);
    expect(afterDelete[12], isEmpty);
  });

  test('multi-segment question is represented once by its logical group ID', () {
    final first = ExamElement(
      id: 'segment-1',
      type: 'question',
      x: 58,
      y: 300,
      width: 480,
      height: 60,
      sideLabelLeft: '4',
      questionGroupId: 'group-q1',
      segmentIndex: 0,
      segmentCount: 2,
    );
    final second = ExamElement(
      id: 'segment-2',
      type: 'question',
      x: 58,
      y: 370,
      width: 480,
      height: 60,
      sideLabelLeft: '',
      questionGroupId: 'group-q1',
      segmentIndex: 1,
      segmentCount: 2,
    );

    final logical = QuestionSidePanelsPainter.logicalGroupsOnPage([first, second]);
    expect(logical, hasLength(1));
    expect(logical.single.questionGroupId, 'group-q1');
    expect(logical.single.sideLabelLeft, '4');
  });

  test('overall total appears only on the single page or final page', () {
    const grades = <String, int?>{
      'q1': 4,
      'q2': 6,
    };
    final firstOfTwo = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 2,
      questionIds: ['q1'],
      questionGradesById: grades,
    );
    final lastOfTwo = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q2'],
      questionGradesById: grades,
    );
    final single = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionIds: ['q1', 'q2'],
      questionGradesById: grades,
    );
    expect(firstOfTwo[17], '4 درجات');
    expect(lastOfTwo[11], '6 درجات');
    expect(lastOfTwo[17], '10 درجات');
    expect(single[17], '10 درجات');
  });

  test('three-page numbering remains continuous and includes questions 14 and 21', () {
    final pageTwo = ExamGradeGridLayout.labelsForPage(
      2,
      totalPages: 3,
      questionOrdinals: [8, 9, 10, 11, 12, 13, 14],
    );
    final finalPage = ExamGradeGridLayout.labelsForPage(
      3,
      totalPages: 3,
      questionOrdinals: [15, 16, 17, 18, 19, 20],
          );
    expect(pageTwo.skip(1).take(7), [
      'الثامن', 'التاسع', 'العاشر', 'الحادي عشر', 'الثاني عشر',
      'الثالث عشر', 'الرابع عشر',
    ]);
    expect(pageTwo[8], 'المجموع');
    expect(finalPage[7], 'المجموع');
    expect(finalPage[8], 'الدرجة الكلية');
  });

  test('a moved question keeps its mark and a newly added ID has no inherited mark', () {
    const grades = <String, int?>{
      'existing-question': 8,
      'new-question': null,
    };
    final moved = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['existing-question', 'new-question'],
      questionGradesById: grades,
    );
    expect(moved[10], '8');
    expect(moved[11], isEmpty);
    expect(moved[17], '8 درجات');
  });

  test('legacy positional grades accept integers and can be retired after migration', () {
    final legacy = ExamSheetSettings.fromMap({
      'question_grades': [4, 2.5, '7', null],
    });
    expect(legacy.questionGrades, [4, null, 7, null]);
    expect(legacy.copyWithQuestionGrades(const []).questionGrades, isEmpty);
  });

  test('question ID and its grade survive document save and reload', () {
    final document = ExamDocument(
      id: 'exam-identity-test',
      title: 'اختبار الهوية',
      subject: 'الرياضيات',
      createdAt: DateTime(2026, 11, 25),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'segment-q1',
            type: 'question',
            x: 58,
            y: 185,
            width: 475,
            height: 54,
            content: 'السؤال الأول',
            sideLabelLeft: '6',
            questionGroupId: 'logical-question-1',
          ),
        ]),
      ],
    );

    final restored = ExamDocument.fromMap(document.toMap());
    final question = restored.pages.single.elements.single;
    expect(question.questionGroupId, 'logical-question-1');
    expect(question.sideLabelLeft, '6');
  });

  test('Arabic degree wording handles singular, dual, plural and compound totals', () {
    expect(ExamGradeGridLayout.formatTotal(1), '1 درجة واحدة');
    expect(ExamGradeGridLayout.formatTotal(2), '2 درجتان');
    expect(ExamGradeGridLayout.formatTotal(3), '3 درجات');
    expect(ExamGradeGridLayout.formatTotal(11), '11 درجة');
  });

  test('the approved score grid has seven physical question cells', () {
    expect(ExamGradeGridLayout.maxQuestionSlotsPerPage, 7);
    expect(ExamGradeGridLayout.effectiveGradeCount(12, 1), 7);
    expect(ExamGradeGridLayout.effectiveGradeCount(12, 2), 12);
    expect(ExamGradeGridLayout.effectiveGradeCount(12, 1), 12);
    final labels = ExamGradeGridLayout.labelsForPage(
      1,
      totalPages: 2,
      questionOrdinals: [1, 2, 3, 4, 5],
    );
    expect(labels[5], 'الخامس');
    expect(labels[6], isEmpty);
    expect(labels[7], isEmpty);
    expect(labels[8], 'المجموع');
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
