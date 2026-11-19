import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_layout.dart';
import 'package:professional_exam_editor/features/editor/question_side_panels.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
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

    expect(left.left, closeTo(42.5, 0.001));
    expect(left.width, closeTo(25.6, 0.001));
    expect(right.left, closeTo(525.0, 0.001));
    expect(right.width, closeTo(27.3, 0.001));
    expect(left.center.dy, closeTo(right.center.dy, 0.001));
    expect(left.height, closeTo(right.height, 0.001));
  });
}
