/// Pure pagination planner for logical exam questions.
///
/// A question is an indivisible unit. Its complete measured height is checked
/// against the remaining page space; if it does not fit, or the page already
/// has seven questions, it starts at the top of the next page.
class QuestionPagePlacement {
  const QuestionPagePlacement({required this.pageIndex, required this.y});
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
    int maxPages = 3,
    int maxQuestionsPerPage = 7,
  }) {
    if (startY < 0 || bottomY <= startY || gap < 0 || maxPages < 1 || maxQuestionsPerPage < 1) {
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
      // Reserve the complete question before placement. Never split it.
      if (questionsOnPage > 0 &&
          (questionsOnPage >= maxQuestionsPerPage || cursorY + height > bottomY)) {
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
