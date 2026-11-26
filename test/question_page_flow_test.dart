import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/question_page_flow.dart';

void main() {
  const startY = 265.5;
  const bottomY = 770.737;
  const gap = 18.0;
  const available = bottomY - startY;

  group('Acceptance 05/06/09 — space-based pagination and continuous order', () {
    test('five is only an example: next question moves when its full height does not fit', () {
      final placements = QuestionPageFlow.layout(
        questionHeights: List<double>.filled(6, 80),
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(placements.take(5).map((item) => item.pageIndex), everyElement(0));
      expect(placements[5].pageIndex, 1);
      expect(placements[5].y, startY);
    });

    test('question count varies with measured heights, with a maximum of seven per page', () {
      final shortQuestions = QuestionPageFlow.layout(
        questionHeights: List<double>.filled(12, 20),
        startY: startY, bottomY: bottomY, gap: gap,
      );
      final tallQuestions = QuestionPageFlow.layout(
        questionHeights: List<double>.filled(7, 90),
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(shortQuestions, hasLength(12));
      expect(shortQuestions.take(7).map((item) => item.pageIndex), everyElement(0));
      expect(shortQuestions.skip(7).map((item) => item.pageIndex), everyElement(1));
      expect(tallQuestions.map((item) => item.pageIndex).toSet(), {0, 1});
    });

    test('the eighth question starts a new page even when space remains', () {
      final placements = QuestionPageFlow.layout(
        questionHeights: List<double>.filled(8, 20),
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(placements.take(7).map((item) => item.pageIndex), everyElement(0));
      expect(placements[7].pageIndex, 1);
      expect(placements[7].y, startY);
    });

    test('question exactly fitting the remaining page stays on the current page', () {
      final placements = QuestionPageFlow.layout(
        questionHeights: [available, 20],
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(placements[0].pageIndex, 0);
      expect(placements[1].pageIndex, 1);
      expect(placements[1].y, startY);
    });

    test('question slightly larger than remaining space moves whole to next page', () {
      const firstHeight = 300.0;
      final remaining = available - firstHeight - gap;
      final secondHeight = remaining + 0.01;
      final placements = QuestionPageFlow.layout(
        questionHeights: [firstHeight, secondHeight],
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(placements[0].pageIndex, 0);
      expect(placements[1].pageIndex, 1);
      expect(placements[1].y, startY);
      expect(placements[1].y + secondHeight, lessThanOrEqualTo(bottomY));
    });

    test('each logical question gets one indivisible page placement', () {
      final heights = [120.0, 300.0, 100.0, 450.0];
      final placements = QuestionPageFlow.layout(
        questionHeights: heights,
        startY: startY, bottomY: bottomY, gap: gap,
      );
      expect(placements, hasLength(heights.length));
      for (var i = 0; i < placements.length; i++) {
        expect(placements[i].y + heights[i], lessThanOrEqualTo(bottomY));
      }
      expect(placements[1].pageIndex, 0);
      expect(placements[2].pageIndex, 1);
      expect(placements[3].pageIndex, 2);
    });

    test('question taller than one complete page is rejected, never fragmented', () {
      expect(
        () => QuestionPageFlow.layout(
          questionHeights: [available + 0.1],
          startY: startY, bottomY: bottomY, gap: gap,
        ),
        throwsStateError,
      );
    });

    test('overflow beyond the approved three-page document limit is rejected', () {
      expect(
        () => QuestionPageFlow.layout(
          questionHeights: List<double>.filled(22, 100),
          startY: startY, bottomY: bottomY, gap: gap,
        ),
        throwsStateError,
      );
    });
  });
}
