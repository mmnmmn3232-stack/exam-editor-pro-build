/// Pure pagination planner for logical exam questions.
///
/// Each question is placed as one indivisible unit. The planner reserves its
/// full measured height before assigning a page, observes the seven-question
/// grid capacity, and never splits a question across pages.
class QuestionPagePlacement {
  const QuestionPagePlacement({
    required this.pageIndex,
    required this.y,
  });

  final int pageIndex;
  final double y;
}

class QuestionPageFlow {
  const QuestionPageFlow._();

  static List<QuestionPagePlacement> layout({
    required List<double> questionHeights,
    required double startY,
    required double bottomY,
    required double gap,
    int maxQuestionsPerPage = 7,
    int maxPages = 3,
  }) {
    if (startY < 0 || bottomY <= startY || gap < 0 ||
        maxQuestionsPerPage < 1 || maxPages < 1) {
      throw ArgumentError('Invalid question page layout constraints.');
    }

    final availableHeight = bottomY - startY;
    if (questionHeights.any((height) =>
        !height.isFinite || height <= 0 || height > availableHeight)) {
      throw StateError('A question is taller than one complete page.');
    }

    final placements = <QuestionPagePlacement>[];
    var pageIndex = 0;
    var cursorY = startY;
    var questionsOnPage = 0;

    for (final height in questionHeights) {
      final doesNotFit = cursorY + height > bottomY;
      final pageIsFull = questionsOnPage >= maxQuestionsPerPage;
      if ((doesNotFit || pageIsFull) && questionsOnPage > 0) {
        pageIndex++;
        if (pageIndex >= maxPages) {
          throw StateError('Questions exceed the available page count.');
        }
        cursorY = startY;
        questionsOnPage = 0;
      }

      placements.add(QuestionPagePlacement(pageIndex: pageIndex, y: cursorY));
      cursorY += height + gap;
      questionsOnPage++;
    }

    return placements;
  }
}
