import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('grade capsule wording follows the interface language', () {
    expect(QuestionSidePanelsPainter.formatGradeCapsule('5'), '5 درجات');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('11'), '11 درجة');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('1'), 'درجة واحدة');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('2'), 'درجتان');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('5', isEnglish: true), '5 marks');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('11', isEnglish: true), '11 marks');
    expect(QuestionSidePanelsPainter.formatGradeCapsule('1', isEnglish: true), '1 mark');
    expect(QuestionSidePanelsPainter.formatGradeCapsule(''), '');
  });

  test('right capsule question number is generated from reading order', () {
    expect(QuestionSidePanelsPainter.questionNumberLabel(1), 'السؤال الأول');
    expect(QuestionSidePanelsPainter.questionNumberLabel(2), 'السؤال الثاني');
    expect(QuestionSidePanelsPainter.questionNumberLabel(11), 'السؤال الحادي عشر');
    expect(QuestionSidePanelsPainter.questionNumberLabel(21), 'السؤال رقم ٢١');
  });

  test('numbering continues across pages and hides labels on continued questions', () {
    const firstPage = ExamPage(elements: [
      ExamElement(
        id: 'q1', type: 'question', x: 58, y: 185, width: 475,
        height: 54, content: 'الأول',
      ),
      ExamElement(
        id: 'q2-p1', type: 'question', x: 58, y: 253, width: 475,
        height: 54, content: 'بداية الثاني',
        questionGroupId: 'q2', segmentIndex: 0, segmentCount: 2,
      ),
    ]);
    const secondPage = ExamPage(elements: [
      ExamElement(
        id: 'q2-p2', type: 'question', x: 58, y: 185, width: 475,
        height: 54, content: 'تكملة الثاني',
        questionGroupId: 'q2', segmentIndex: 1, segmentCount: 2,
      ),
      ExamElement(
        id: 'q3', type: 'question', x: 58, y: 253, width: 475,
        height: 54, content: 'الثالث',
      ),
    ]);

    final labels = QuestionSidePanelsPainter.questionLabelsForPage(
      const [firstPage, secondPage],
      1,
    );

    expect(labels['q2'], isEmpty);
    expect(labels['q3'], 'السؤال الثالث');
  });

  test('vertical dividers stop at the upper question border', () {
    expect(QuestionSidePanelsPainter.questionAreaTop, 264.32);
    expect(QuestionSidePanelsPainter.questionAreaBottom, 773.56);
  });

  test('vertical dividers stay in the gutters between capsules and question text', () {
    expect(QuestionSidePanelsPainter.leftDividerX, closeTo(70.0, 0.001));
    expect(QuestionSidePanelsPainter.leftDividerX, lessThan(525.0));
    expect(QuestionSidePanelsPainter.rightDividerX, greaterThan(68.1));
    expect(QuestionSidePanelsPainter.rightDividerX, closeTo(522.0, 0.001));
    expect(QuestionSidePanelsPainter.dividerStrokeWidth, 2.2);
  });

  test('vertical label measurement uses its full rotated text width', () {
    final shortLabel =
        QuestionLayout.measureVerticalLabelHeight('درجتان');
    final longLabel =
        QuestionLayout.measureVerticalLabelHeight('السؤال الأول');

    expect(shortLabel, greaterThan(12));
    expect(longLabel, greaterThan(shortLabel));
  });

  test('capsule height follows the question and enforces a text-safe minimum', () {
    const compact = ExamElement(
      id: 'compact',
      type: 'question',
      x: 58,
      y: 220,
      width: 475,
      height: 18,
      content: 'سؤال',
      sideLabelRight: 'السؤال الأول',
      sideLabelLeft: 'درجتان',
    );

    final compactPanel = QuestionSidePanelsPainter.panelRectFor(
      compact,
      right: true,
    );
    final requiredLabelHeight =
        QuestionLayout.measureVerticalLabelHeight('السؤال الأول');

    expect(compactPanel.height, greaterThanOrEqualTo(requiredLabelHeight + 5.5));
    expect(compactPanel.center.dy, closeTo(compact.y + compact.height / 2, 0.001));

    final expanded = ExamElement(
      id: 'expanded',
      type: 'question',
      x: 58,
      y: 300,
      width: 475,
      height: 180,
      content: 'سؤال طويل يلتف على أسطر متعددة',
      sideLabelRight: 'السؤال الأول',
      sideLabelLeft: 'درجتان',
    );
    final expandedPanel = QuestionSidePanelsPainter.panelRectFor(
      expanded,
      right: true,
    );

    expect(expandedPanel.height, closeTo(expanded.height + 5.5, 0.001));
    expect(expandedPanel.height, greaterThan(compactPanel.height));
    expect(expandedPanel.top, closeTo(expanded.y - 2.75, 0.001));
  });

  test('first question capsules are slightly compressed to clear the upper edge', () {
    const question = ExamElement(
      id: 'first',
      type: 'question',
      x: 58,
      y: 265.5,
      width: 475,
      height: 180,
      content: 'السؤال الأول',
      sideLabelRight: 'السؤال الأول',
      sideLabelLeft: 'درجتان',
    );

    final regular = QuestionSidePanelsPainter.panelRectFor(
      question,
      right: true,
    );
    final first = QuestionSidePanelsPainter.panelRectFor(
      question,
      right: true,
      isFirstQuestion: true,
    );

    expect(first.height, closeTo(regular.height - 3.5, 0.001));
    expect(first.top, greaterThan(QuestionSidePanelsPainter.questionAreaTop));
    expect(first.top, greaterThan(regular.top));
    expect(first.bottom, lessThan(regular.bottom));
  });

  test('both panels retain the calibrated independent page coordinates', () {
    const question = ExamElement(
      id: 'group',
      type: 'question',
      x: 58,
      y: 250,
      width: 475,
      height: 90,
      content: 'محتوى السؤال',
      sideLabelRight: 'السؤال الثاني',
      sideLabelLeft: 'درجتان',
    );

    final left = QuestionSidePanelsPainter.panelRectFor(
      question,
      right: false,
    );
    final right = QuestionSidePanelsPainter.panelRectFor(
      question,
      right: true,
    );

    expect(left.left, closeTo(46.225, 0.001));
    expect(left.width, closeTo(23.0, 0.001));
    expect(right.left, closeTo(525.8, 0.001));
    expect(right.width, closeTo(23.0, 0.001));
    expect(left.center.dy, closeTo(right.center.dy, 0.001));
    expect(left.height, closeTo(right.height, 0.001));
  });

  test('multiple fragments of one logical question produce one capsule pair', () {
    const first = ExamElement(
      id: 'fragment-1', type: 'question', x: 58, y: 100, width: 475,
      height: 110, content: 'بداية السؤال', questionGroupId: 'logical-1',
      segmentIndex: 0, segmentCount: 2,
    );
    const second = ExamElement(
      id: 'fragment-2', type: 'question', x: 58, y: 220, width: 475,
      height: 140, content: 'تكملة السؤال',
      sideLabelRight: 'السؤال الأول', sideLabelLeft: 'درجتان',
      questionGroupId: 'logical-1', segmentIndex: 1, segmentCount: 2,
    );

    final groups = QuestionSidePanelsPainter.logicalGroupsOnPage(
      const [first, second],
    );

    expect(groups, hasLength(1));
    expect(groups.single.y, 100);
    expect(groups.single.height, 260);
    expect(groups.single.sideLabelRight, 'السؤال الأول');
    expect(groups.single.sideLabelLeft, 'درجتان');
    expect(
      QuestionSidePanelsPainter.panelRectFor(groups.single, right: true).height,
      closeTo(265.5, 0.001),
    );
  });

  test('logical question list preserves each question side-panel pair', () {
    const first = ExamElement(
      id: 'question-1', type: 'question', x: 58, y: 185, width: 475,
      height: 54, content: 'السؤال الأول',
      sideLabelRight: 'السؤال الأول', sideLabelLeft: 'درجتان',
    );
    const second = ExamElement(
      id: 'question-2', type: 'question', x: 58, y: 253, width: 475,
      height: 54, content: 'السؤال الثاني',
      sideLabelRight: 'السؤال الثاني', sideLabelLeft: 'خمس درجات',
    );

    final logical = QuestionSidePanelsPainter.logicalQuestions(
      const [first, second],
    );

    expect(logical, hasLength(2));
    expect(logical[0].sideLabelRight, 'السؤال الأول');
    expect(logical[0].sideLabelLeft, 'درجتان');
    expect(logical[1].sideLabelRight, 'السؤال الثاني');
    expect(logical[1].sideLabelLeft, 'خمس درجات');
  });

  test('a group crossing pages gets page-local capsules on both pages', () {
    const firstPage = ExamElement(
      id: 'page-1', type: 'question', x: 58, y: 700, width: 475,
      height: 100, content: 'الجزء الأول',
      sideLabelRight: 'السؤال الممتد', sideLabelLeft: 'ثلاث درجات',
      questionGroupId: 'logical-spanning', segmentIndex: 0, segmentCount: 2,
    );
    const secondPage = ExamElement(
      id: 'page-2', type: 'question', x: 58, y: 185, width: 475,
      height: 90, content: 'الجزء الثاني',
      questionGroupId: 'logical-spanning', segmentIndex: 1, segmentCount: 2,
    );

    final pageOne = QuestionSidePanelsPainter.logicalGroupsOnPage(
      const [firstPage],
    );
    final pageTwo = QuestionSidePanelsPainter.logicalGroupsOnPage(
      const [secondPage],
    );

    expect(pageOne, hasLength(1));
    expect(pageTwo, hasLength(1));
    expect(pageOne.single.y, 700);
    expect(pageOne.single.height, 100);
    expect(pageTwo.single.y, 185);
    expect(pageTwo.single.height, 90);
    expect(pageTwo.single.sideLabelRight, isEmpty);
  });

}