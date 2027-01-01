import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';
import '../../../models/question_layout_plan.dart';
import 'matching_table_border.dart';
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
    this.numberBlankItems = false,
  });

  final MatchingQuestionData matching;
  final MatchingLayoutPlan matchingPlan;
  final PageContentConstraints constraints;
  final TextStyle textStyle;
  final Color borderColor;
  final Color headerColor;
  final TextDirection textDirection;

  /// Lets the editor make a cell or paragraph editable without redrawing the
  /// table. Ids: `header-a`, `item-b-2`, `paragraph-0`, and the numbering
  /// cells `box-a` (above the numbers) and `num-b-2`.
  final MatchingCellBuilder? cellBuilder;

  /// The editor numbers every cell; the exam board leaves blank ones bare.
  final bool numberBlankItems;

  Widget _content(String id, String text, TextStyle style) {
    final child = Text(
      text,
      textDirection: textDirection,
      textAlign: TextAlign.center,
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

  Widget _itemCell(bool columnA, int i) {
    final items = columnA ? matching.itemsA : matching.itemsB;
    final spacing = columnA ? matching.cellSpacingA : matching.cellSpacingB;
    return _cell(
      'item-${columnA ? 'a' : 'b'}-$i',
      i < items.length ? items[i] : '',
      minHeight: matchingPlan.rowHeights[i],
      spacing: i < spacing.length ? spacing[i] : const MatchingCellSpacing(),
    );
  }

  Widget _numberCell(bool columnA, int i) {
    final items = columnA ? matching.itemsA : matching.itemsB;
    final label = numberBlankItems && i < items.length
        ? matching.labelForIndex(i, columnA: columnA)
        : matching.visibleLabelForIndex(i, columnA: columnA);
    return _cell(
      'num-${columnA ? 'a' : 'b'}-$i',
      label == null ? '' : '$label.',
      minHeight: matchingPlan.rowHeights[i],
      spacing: const MatchingCellSpacing(),
    );
  }

  Widget _headerCell(bool columnA, {required bool box}) {
    final suffix = columnA ? 'a' : 'b';
    final color = columnA ? matching.headerColorA : matching.headerColorB;
    return _cell(
      '${box ? 'box' : 'header'}-$suffix',
      box ? '' : (columnA ? matching.headerA : matching.headerB),
      minHeight: matchingPlan.headerHeight,
      spacing: box
          ? const MatchingCellSpacing()
          : (columnA ? matching.headerSpacingA : matching.headerSpacingB),
      header: true,
      // Coloured per cell so that the gap between the columns stays white.
      backgroundColor: color ?? headerColor.toARGB32(),
    );
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox.shrink();
    final rows = <TableRow>[
      TableRow(
        children: [
          _headerCell(true, box: true),
          _headerCell(true, box: false),
          gap,
          _headerCell(false, box: true),
          _headerCell(false, box: false),
        ],
      ),
      for (var i = 0; i < matchingPlan.rowHeights.length; i++)
        TableRow(
          children: [
            _numberCell(true, i),
            _itemCell(true, i),
            gap,
            _numberCell(false, i),
            _itemCell(false, i),
          ],
        ),
    ];
    final number = FixedColumnWidth(matchingPlan.numberWidth);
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
                0: number,
                1: FixedColumnWidth(matchingPlan.colAWidth + constraints.cellPadding * 2),
                2: FixedColumnWidth(matchingPlan.columnGap),
                3: number,
                4: FixedColumnWidth(matchingPlan.colBWidth + constraints.cellPadding * 2),
              },
              border: MatchingTableBorder(
                color: borderColor,
                lineWidth: constraints.borderWidth,
                numberWidth: matchingPlan.numberWidth,
                textWidth:
                    matchingPlan.colAWidth + constraints.cellPadding * 2,
                gap: matchingPlan.columnGap,
                textDirection: textDirection,
              ),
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
