import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_page_flow.dart';

void main() {
  const startY = 265.5;
  const bottomY = 770.737;
  const gap = 18.0;

  test('a page that fits five questions leaves remaining grid slots empty', () {
    final placements = QuestionPageFlow.layout(
      questionHeights: List<double>.filled(6, 80),
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );

    expect(placements.take(5).map((item) => item.pageIndex), [0, 0, 0, 0, 0]);
    expect(placements.skip(5).map((item) => item.pageIndex), [1]);
    expect(placements[5].y, startY);
  });

  test('question count per page is determined by measured heights, not a fixed five', () {
    final shortQuestions = QuestionPageFlow.layout(
      questionHeights: List<double>.filled(7, 35),
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );
    final tallQuestions = QuestionPageFlow.layout(
      questionHeights: List<double>.filled(7, 90),
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );

    expect(shortQuestions.map((item) => item.pageIndex).toSet(), {0});
    expect(tallQuestions.map((item) => item.pageIndex).toSet(), {0, 1});
  });

  test('a question that exactly fills the remaining page is kept on that page', () {
    final available = bottomY - startY;
    final placements = QuestionPageFlow.layout(
      questionHeights: [available, 20],
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );

    expect(placements[0].pageIndex, 0);
    expect(placements[1].pageIndex, 1);
    expect(placements[1].y, startY);
  });

  test('the seven-question score-grid capacity moves question eight to next page', () {
    final placements = QuestionPageFlow.layout(
      questionHeights: List<double>.filled(8, 30),
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );

    expect(placements.take(7).every((item) => item.pageIndex == 0), isTrue);
    expect(placements[7].pageIndex, 1);
    expect(placements[7].y, startY);
  });

  test('each logical question receives one indivisible page placement', () {
    final heights = [120.0, 300.0, 100.0, 450.0];
    final placements = QuestionPageFlow.layout(
      questionHeights: heights,
      startY: startY,
      bottomY: bottomY,
      gap: gap,
    );

    expect(placements, hasLength(heights.length));
    for (var i = 0; i < placements.length; i++) {
      expect(placements[i].y + heights[i], lessThanOrEqualTo(bottomY));
    }
    expect(placements[1].pageIndex, 0);
    expect(placements[2].pageIndex, 1);
    expect(placements[3].pageIndex, 2);
  });

  test('a question taller than one full page is rejected without splitting', () {
    expect(
      () => QuestionPageFlow.layout(
        questionHeights: [bottomY - startY + 0.1],
        startY: startY,
        bottomY: bottomY,
        gap: gap,
      ),
      throwsStateError,
    );
  });

  test('overflow beyond three pages is rejected', () {
    expect(
      () => QuestionPageFlow.layout(
        questionHeights: List<double>.filled(22, 100),
        startY: startY,
        bottomY: bottomY,
        gap: gap,
      ),
      throwsStateError,
    );
  });
}
