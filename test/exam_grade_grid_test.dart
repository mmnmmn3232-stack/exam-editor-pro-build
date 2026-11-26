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
      allQuestionIds: ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
      questionGradesById: grades,
    );
    expect(firstPage.skip(10).take(7), ['2', '', '0', '5', '1', '', '']);
    expect(firstPage[17], '8 درجات');

    final finalPage = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q6'],
      allQuestionIds: ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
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
      allQuestionIds: ['q1', 'q2'],
      questionGradesById: grades,
    );
    final lastOfTwo = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q2'],
      allQuestionIds: ['q1', 'q2'],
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

  test('three-page numbering remains continuous and includes questions 14 and 20', () {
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
      allQuestionIds: ['existing-question', 'new-question'],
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


  test('page subtotal and exam total use separate scopes across one, two, and three pages', () {
    const grades = <String, int?>{
      'q1': 4,
      'q2': 6,
      'q3': 3,
      'q4': 7,
      'q5': 2,
      'q6': 8,
      'deleted-q': 99,
    };
    const examIds = ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'];

    final singlePage = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 1,
      questionIds: examIds,
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    expect(singlePage[17], '30 درجة');

    final firstOfTwo = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 2,
      questionIds: ['q1', 'q2'],
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    final finalOfTwo = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q3', 'q4', 'q5', 'q6'],
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    expect(firstOfTwo[17], '10 درجات');
    expect(finalOfTwo[14], '20 درجة');
    expect(finalOfTwo[17], '30 درجة');

    final firstOfThree = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 3,
      questionIds: ['q1'],
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    final middleOfThree = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 3,
      questionIds: ['q2', 'q3'],
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    final finalOfThree = ExamGradeGridLayout.valuesForPage(
      3,
      totalPages: 3,
      questionIds: ['q4', 'q5', 'q6'],
      allQuestionIds: examIds,
      questionGradesById: grades,
    );
    expect(firstOfThree[17], '4 درجات');
    expect(middleOfThree[17], '9 درجات');
    expect(finalOfThree[13], '17 درجة');
    expect(finalOfThree[17], '30 درجة');
  });

  test('persisted question IDs and integer marks restore the same page and exam totals', () {
    final document = ExamDocument(
      id: 'totals-persistence',
      title: 'اختبار إجماليات الدرجات',
      subject: 'الرياضيات',
      createdAt: DateTime.utc(2026, 11, 26),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'q1', type: 'question', x: 10, y: 100,
            width: 300, height: 40, content: 'السؤال الأول',
            sideLabelLeft: '4', questionGroupId: 'q1',
          ),
          ExamElement(
            id: 'q2', type: 'question', x: 10, y: 150,
            width: 300, height: 40, content: 'السؤال الثاني',
            sideLabelLeft: '6', questionGroupId: 'q2',
          ),
        ]),
        ExamPage(elements: [
          ExamElement(
            id: 'q3', type: 'question', x: 10, y: 100,
            width: 300, height: 40, content: 'السؤال الثالث',
            sideLabelLeft: '3', questionGroupId: 'q3',
          ),
        ]),
      ],
    );
    final reopened = ExamDocument.fromMap(document.toMap());
    final restoredGrades = <String, int?>{
      for (final page in reopened.pages)
        for (final question in page.elements.where((e) => e.type == 'question'))
          question.questionGroupId!: int.tryParse(question.sideLabelLeft),
    };
    final pageOne = ExamGradeGridLayout.valuesForPage(
      1,
      totalPages: 2,
      questionIds: ['q1', 'q2'],
      allQuestionIds: ['q1', 'q2', 'q3'],
      questionGradesById: restoredGrades,
    );
    final pageTwo = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: ['q3'],
      allQuestionIds: ['q1', 'q2', 'q3'],
      questionGradesById: restoredGrades,
    );
    expect(pageOne[17], '10 درجات');
    expect(pageTwo[11], '3 درجات');
    expect(pageTwo[17], '13 درجة');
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

  test('final page with six physical questions keeps the grid subtotal separate from the exam total', () {
    const firstPageIds = ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'];
    const finalPageIds = ['q7', 'q8', 'q9', 'q10', 'q11', 'q12'];
    const allIds = [...firstPageIds, ...finalPageIds];
    const grades = <String, int?>{
      'q1': 1, 'q2': 1, 'q3': 1, 'q4': 1, 'q5': 1, 'q6': 1,
      'q7': 2, 'q8': 2, 'q9': 2, 'q10': 2, 'q11': 2, 'q12': 2,
    };

    // The paper's writing area has six physical question rows.
    // The score-grid subtotal and exam-wide total are separate grid cells.
    final labels = ExamGradeGridLayout.labelsForPage(
      2,
      totalPages: 2,
      questionOrdinals: [7, 8, 9, 10, 11, 12],
    );
    expect(labels.skip(1).take(6), [
      'السابع', 'الثامن', 'التاسع', 'العاشر', 'الحادي عشر', 'الثاني عشر',
    ]);
    expect(labels[7], 'المجموع');
    expect(labels[8], 'الدرجة الكلية');

    final values = ExamGradeGridLayout.valuesForPage(
      2,
      totalPages: 2,
      questionIds: finalPageIds,
      allQuestionIds: allIds,
      questionGradesById: grades,
    );
    expect(values.skip(10).take(6), everyElement('2'));
    expect(values[16], '12 درجة',
        reason: 'The page subtotal belongs in the separate subtotal cell.');
    expect(values[17], '18 درجة',
        reason: 'The overall exam total belongs in its own final cell.');
  });;

}
