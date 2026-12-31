import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';
import '../../../models/question_layout_plan.dart';
import 'matching_table_cell.dart';
import 'matching_table_surface.dart';

typedef MatchingCellBuilder = Widget Function(
  String id,
  Widget child,
  TextStyle style,
);

/// The single drawing of the matching table, used by both the exam board and
/// the matching editor.
class MatchingQuestionView extends StatelessWidget {
  const MatchingQuestionView({
    super.key,
    required this.matching,
    required this.matchingPlan,
    required this.constraints,
    required this.textStyle,
    required this.borderColor,
    required this.headerColor,
    required this.textDirection,
    this.cellBuilder,
  });

  final MatchingQuestionData matching;
  final MatchingLayoutPlan matchingPlan;
  final PageContentConstraints constraints;
  final TextStyle textStyle;
  final Color borderColor;
  final Color headerColor;
  final TextDirection textDirection;

  /// Lets the editor make a cell or paragraph editable without redrawing the
  /// table. Ids: `header-a`, `item-b-2`, `paragraph-0`.
  final MatchingCellBuilder? cellBuilder;

  Widget _content(String id, String text, TextStyle style) {
    final child = Text(
      text,
      textDirection: textDirection,
      textAlign: TextAlign.start,
      style: style,
    );
    return cellBuilder?.call(id, child, style) ?? child;
  }

  Widget _cell(
    String id,
    String text, {
    required double minHeight,
    required MatchingCellSpacing spacing,
    bool header = false,
    int? backgroundColor,
  }) {
    return MatchingTableCell(
      spacing: spacing,
      minHeight: (minHeight -
              spacing.top -
              spacing.bottom -
              constraints.borderWidth)
          .clamp(0.0, double.infinity),
      contentPadding: EdgeInsets.all(constraints.cellPadding),
      backgroundColor:
          backgroundColor == null ? null : Color(backgroundColor),
      child: _content(
        id,
        text,
        textStyle.copyWith(
          fontWeight: header ? FontWeight.w700 : FontWeight.normal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rows = <TableRow>[
      TableRow(
        decoration: BoxDecoration(color: headerColor),
        children: [
          _cell(
            'header-a',
            matching.headerA,
            minHeight: matchingPlan.headerHeight,
            spacing: matching.headerSpacingA,
            header: true,
            backgroundColor: matching.headerColorA,
          ),
          _cell(
            'header-b',
            matching.headerB,
            minHeight: matchingPlan.headerHeight,
            spacing: matching.headerSpacingB,
            header: true,
            backgroundColor: matching.headerColorB,
          ),
        ],
      ),
      for (var i = 0; i < matchingPlan.rowHeights.length; i++)
        TableRow(
          children: [
            _cell(
              'item-a-$i',
              i < matching.itemsA.length
                  ? '${matching.labelForIndex(i, columnA: true)}. ${matching.itemsA[i]}'
                  : '',
              minHeight: matchingPlan.rowHeights[i],
              spacing: i < matching.cellSpacingA.length
                  ? matching.cellSpacingA[i]
                  : const MatchingCellSpacing(),
            ),
            _cell(
              'item-b-$i',
              i < matching.itemsB.length
                  ? '${matching.labelForIndex(i, columnA: false)}. ${matching.itemsB[i]}'
                  : '',
              minHeight: matchingPlan.rowHeights[i],
              spacing: i < matching.cellSpacingB.length
                  ? matching.cellSpacingB[i]
                  : const MatchingCellSpacing(),
            ),
          ],
        ),
    ];
    return SizedBox(
      width: matchingPlan.totalWidth,
      child: Directionality(
        textDirection: textDirection,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            MatchingTableSurface(
              textDirection: textDirection,
              columnWidths: {
                0: FixedColumnWidth(matchingPlan.colAWidth + constraints.cellPadding * 2),
                1: FixedColumnWidth(matchingPlan.colBWidth + constraints.cellPadding * 2),
              },
              border: TableBorder.all(color: borderColor, width: constraints.borderWidth),
              children: rows,
            ),
            if (matching.paragraphsBelow.isNotEmpty) ...[
              SizedBox(height: constraints.verticalGap),
              for (var i = 0; i < matching.paragraphsBelow.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: _content(
                    'paragraph-$i',
                    matching.paragraphsBelow[i],
                    textStyle.copyWith(fontWeight: FontWeight.normal),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
