import 'package:material_ui/material_ui.dart';

/// Builds the content of one table cell using the surface's resolved style.
typedef ExamTableCellBuilder = Widget Function(
  int row,
  int column,
  TextStyle style,
  TextDirection direction,
  TextAlign align,
);

/// The single visual surface of the generic table attachment, shared by the
/// question renderer and the table editor. Callers own the cell content only.
class ExamTableSurface extends StatelessWidget {
  const ExamTableSurface({
    super.key,
    required this.rows,
    required this.columns,
    required this.hasHeaderRow,
    required this.tableTextDirection,
    required this.cellBackgrounds,
    required this.cellBold,
    required this.cellItalic,
    this.cellAlignments,
    required this.columnWidths,
    required this.rowHeights,
    required this.totalWidth,
    required this.cellPadding,
    required this.borderWidth,
    required this.borderColor,
    required this.headerColor,
    required this.textStyle,
    required this.cellBuilder,
    this.isSelected,
    this.selectionColor,
    this.onCellTap,
  });

  final int rows, columns;
  final bool hasHeaderRow;
  final String tableTextDirection;
  final List<List<int?>> cellBackgrounds;
  final List<List<bool>> cellBold, cellItalic;
  final List<List<String?>>? cellAlignments;
  final List<double> columnWidths, rowHeights;
  final double totalWidth, cellPadding, borderWidth;
  final Color borderColor, headerColor;
  final TextStyle textStyle;
  final ExamTableCellBuilder cellBuilder;

  /// Editing only. The highlight is painted over the cell and takes no space.
  final bool Function(int row, int column)? isSelected;
  final Color? selectionColor;
  final void Function(int row, int column)? onCellTap;

  @override
  Widget build(BuildContext context) {
    final direction =
        tableTextDirection == 'ltr' ? TextDirection.ltr : TextDirection.rtl;
    final align =
        tableTextDirection == 'ltr' ? TextAlign.left : TextAlign.right;
    return SizedBox(
      width: totalWidth,
      child: Directionality(
        textDirection: direction,
        child: Table(
          columnWidths: <int, TableColumnWidth>{
            for (var c = 0; c < columns; c++)
              c: FixedColumnWidth(
                (c < columnWidths.length ? columnWidths[c] : 24.0) +
                    cellPadding * 2,
              ),
          },
          defaultVerticalAlignment: TableCellVerticalAlignment.middle,
          border: TableBorder.all(color: borderColor, width: borderWidth),
          children: [
            for (var r = 0; r < rows; r++)
              TableRow(
                decoration: hasHeaderRow && r == 0
                    ? BoxDecoration(color: headerColor)
                    : null,
                children: [
                  for (var c = 0; c < columns; c++)
                    _buildCell(r, c, direction, align),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCell(int r, int c, TextDirection direction, TextAlign align) {
    final isHeader = hasHeaderRow && r == 0;
    final background = cellBackgrounds[r][c];
    final selected = isSelected?.call(r, c) ?? false;
    final cellAlign = switch (cellAlignments?[r][c]) {
      'right' => TextAlign.right,
      'center' => TextAlign.center,
      'left' => TextAlign.left,
      _ => align,
    };
    Widget cell = ConstrainedBox(
      constraints: BoxConstraints(
        minHeight: r < rowHeights.length
            ? (rowHeights[r] - borderWidth).clamp(0.0, double.infinity)
            : 0.0,
      ),
      child: Container(
        color: background == null
            ? (isHeader ? headerColor : null)
            : Color(background),
        foregroundDecoration: selected
            ? BoxDecoration(
                border: Border.all(
                  color: selectionColor ?? borderColor,
                  width: 2,
                ),
              )
            : null,
        padding: EdgeInsets.all(cellPadding),
        child: cellBuilder(
          r,
          c,
          textStyle.copyWith(
            fontWeight: cellBold[r][c] || isHeader
                ? FontWeight.w700
                : FontWeight.normal,
            fontStyle:
                cellItalic[r][c] ? FontStyle.italic : FontStyle.normal,
          ),
          direction,
          cellAlign,
        ),
      ),
    );
    if (onCellTap != null) {
      cell = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onCellTap!(r, c),
        child: cell,
      );
    }
    return cell;
  }
}
