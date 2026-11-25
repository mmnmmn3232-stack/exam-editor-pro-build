import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_page_flow.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/widgets/exam_grade_grid.dart';

const _startY = 100.0;
const _bottomY = 600.0;
const _gap = 10.0;

class _QuestionCase {
  const _QuestionCase(this.id, this.height, this.grade);
  final String id;
  final double height;
  final int? grade;
}

class _ComposedExam {
  const _ComposedExam(this.document, this.idsByPage);
  final ExamDocument document;
  final List<List<String>> idsByPage;
}

_ComposedExam _compose(List<_QuestionCase> questions) {
  final placements = QuestionPageFlow.layout(
    questionHeights: questions.map((question) => question.height).toList(),
    startY: _startY,
    bottomY: _bottomY,
    gap: _gap,
    maxPages: 3,
    maxQuestionsPerPage: 7,
  );
  final pageElements = <List<ExamElement>>[[]];
  final idsByPage = <List<String>>[[]];

  for (var index = 0; index < questions.length; index++) {
    final question = questions[index];
    final placement = placements[index];
    while (pageElements.length <= placement.pageIndex) {
      pageElements.add(<ExamElement>[]);
      idsByPage.add(<String>[]);
    }
    pageElements[placement.pageIndex].add(ExamElement(
      id: 'element-${question.id}',
      type: 'question',
      x: 58,
      y: placement.y,
      width: 475,
      height: question.height,
      content: 'Question ${question.id}',
      sideLabelLeft: question.grade?.toString() ?? '',
      questionGroupId: question.id,
      segmentIndex: 0,
      segmentCount: 1,
    ));
    idsByPage[placement.pageIndex].add(question.id);
  }

  final document = ExamDocument(
    id: 'question-flow-integration',
    title: 'Question flow integration',
    subject: 'Mathematics',
    createdAt: DateTime.utc(2026, 11, 26),
    pages: pageElements.map((elements) => ExamPage(elements: elements)).toList(),
  );
  return _ComposedExam(document, idsByPage);
}

Map<String, int?> _gradesFrom(ExamDocument document) => {
  for (final page in document.pages)
    for (final element in page.elements.where((item) => item.type == 'question'))
      element.questionGroupId!: int.tryParse(element.sideLabelLeft),
};

void main() {
  group('question pagination and grade-grid integration', () {
    test('adding questions fills only real slots and starts page two at the next ordinal', () {
      final exam = _compose(List.generate(
        6,
        (index) => _QuestionCase('q${index + 1}', 80, index + 1),
      ));

      expect(exam.document.pages, hasLength(2));
      expect(exam.idsByPage[0], ['q1', 'q2', 'q3', 'q4', 'q5']);
      expect(exam.idsByPage[1], ['q6']);

      final firstLabels = ExamGradeGridLayout.labelsForPage(
        1,
        totalPages: 2,
        questionOrdinals: [1, 2, 3, 4, 5],
      );
      final secondLabels = ExamGradeGridLayout.labelsForPage(
        2,
        totalPages: 2,
        questionOrdinals: [6],
      );
      expect(firstLabels.skip(1).take(5),
          ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس']);
      expect(firstLabels[6], isEmpty);
      expect(firstLabels[7], isEmpty);
      expect(secondLabels[1], 'السادس');
    });

    test('the seven-question ceiling moves question eight even when space remains', () {
      final exam = _compose(List.generate(
        8,
        (index) => _QuestionCase('q${index + 1}', 20, index + 1),
      ));

      expect(exam.idsByPage[0], ['q1', 'q2', 'q3', 'q4', 'q5', 'q6', 'q7']);
      expect(exam.idsByPage[1], ['q8']);
      expect(exam.document.pages.first.elements, hasLength(7));
    });

    test('early overflow moves the complete next question before the seven-slot limit', () {
      final exam = _compose([
        const _QuestionCase('q1', 100, 2),
        const _QuestionCase('q2', 100, 3),
        const _QuestionCase('q3', 100, 4),
        const _QuestionCase('q4', 100, 5),
        const _QuestionCase('q5', 100, 6),
        const _QuestionCase('q6', 101, 7),
      ]);

      expect(exam.idsByPage[0], ['q1', 'q2', 'q3', 'q4', 'q5']);
      expect(exam.idsByPage[1], ['q6']);
      final moved = exam.document.pages[1].elements.single;
      expect(moved.y, _startY);
      expect(moved.height, 101);
      expect(moved.questionGroupId, 'q6');
    });

    test('reordering questions preserves grades by stable ID, not old position', () {
      const originalGrades = <String, int?>{'qa': 3, 'qb': 7, 'qc': 5};
      final reordered = _compose([
        const _QuestionCase('qb', 40, 7),
        const _QuestionCase('qa', 40, 3),
        const _QuestionCase('qc', 40, 5),
      ]);
      final restored = ExamDocument.fromMap(reordered.document.toMap());
      final values = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 1,
        questionIds: const ['qb', 'qa', 'qc'],
        allQuestionIds: const ['qb', 'qa', 'qc'],
        questionGradesById: {...originalGrades, ..._gradesFrom(restored)},
      );

      expect(restored.pages.single.elements.map((item) => item.questionGroupId),
          ['qb', 'qa', 'qc']);
      expect(values.skip(10).take(3), ['7', '3', '5']);
      expect(values[17], '15 درجة');
    });

    test('deleting a question leaves other IDs and marks intact and excludes stale marks from totals', () {
      const grades = <String, int?>{'qa': 4, 'deleted': 99, 'qc': 6};
      final remaining = _compose([
        const _QuestionCase('qa', 40, 4),
        const _QuestionCase('qc', 40, 6),
      ]);
      final values = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 1,
        questionIds: const ['qa', 'qc'],
        allQuestionIds: const ['qa', 'qc'],
        questionGradesById: grades,
      );

      expect(remaining.document.pages.single.elements
          .map((item) => item.questionGroupId), ['qa', 'qc']);
      expect(values.skip(10).take(2), ['4', '6']);
      expect(values[17], '10 درجات');
    });

    test('multi-segment logical question is planned as one indivisible height', () {
      const firstSegmentHeight = 240.0;
      const secondSegmentHeight = 270.0;
      const internalGap = 10.0;
      const logicalHeight =
          firstSegmentHeight + secondSegmentHeight + internalGap;
      final placements = QuestionPageFlow.layout(
        questionHeights: [300, logicalHeight],
        startY: _startY,
        bottomY: _bottomY,
        gap: _gap,
      );

      expect(placements[0].pageIndex, 0);
      expect(placements[1].pageIndex, 1);
      expect(placements[1].y, _startY);
      expect(placements, hasLength(2));
    });

    test('one, two and three page totals remain local and exam-wide separately', () {
      const questions = [
        _QuestionCase('q1', 40, 2),
        _QuestionCase('q2', 40, 3),
        _QuestionCase('q3', 40, 4),
        _QuestionCase('q4', 40, 5),
        _QuestionCase('q5', 40, 6),
        _QuestionCase('q6', 40, 7),
      ];
      const grades = <String, int?>{
        'q1': 2, 'q2': 3, 'q3': 4, 'q4': 5, 'q5': 6, 'q6': 7,
      };

      final onePage = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 1,
        questionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      expect(onePage[17], '27 درجة');

      final twoPageFirst = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 2,
        questionIds: const ['q1', 'q2'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      final twoPageLast = ExamGradeGridLayout.valuesForPage(
        2,
        totalPages: 2,
        questionIds: const ['q3', 'q4', 'q5', 'q6'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      expect(twoPageFirst[17], '5 درجات');
      expect(twoPageLast[14], '22 درجة');
      expect(twoPageLast[17], '27 درجة');

      final threePageFirst = ExamGradeGridLayout.valuesForPage(
        1,
        totalPages: 3,
        questionIds: const ['q1'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      final threePageMiddle = ExamGradeGridLayout.valuesForPage(
        2,
        totalPages: 3,
        questionIds: const ['q2', 'q3'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      final threePageLast = ExamGradeGridLayout.valuesForPage(
        3,
        totalPages: 3,
        questionIds: const ['q4', 'q5', 'q6'],
        allQuestionIds: const ['q1', 'q2', 'q3', 'q4', 'q5', 'q6'],
        questionGradesById: grades,
      );
      expect(threePageFirst[17], '2 درجتان');
      expect(threePageMiddle[17], '7 درجات');
      expect(threePageLast[13], '18 درجة');
      expect(threePageLast[17], '27 درجة');
      expect(questions, hasLength(6));
    });
  });
}
