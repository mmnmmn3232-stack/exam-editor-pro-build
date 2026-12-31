// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

/// Reusable grid surface for table and matching content.
///
/// Data models stay outside this widget. Callers adapt their own model into
/// rows of widgets, preserving the distinct Table and Matching contracts.
class SharedTableGrid extends StatelessWidget {
  const SharedTableGrid({
    super.key,
    required this.rows,
    this.rowMinHeights = const [],
    this.columnWidths,
    this.columnGap = 0,
    this.rowGap = 0,
    this.cellBackgrounds,
    this.borderColor = const Color(0xFF475569),
    this.borderWidth = 1,
    this.width,
  });

  final List<List<Widget>> rows;
  final List<double> rowMinHeights;
  final List<double>? columnWidths;
  final double columnGap;
  final double rowGap;
  final List<List<Color?>>? cellBackgrounds;
  final Color borderColor;
  final double borderWidth;
  final double? width;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty || rows.first.isEmpty) return const SizedBox.shrink();
    final columnCount = rows.first.length;
    final direction = Directionality.of(context);
    final side = borderWidth > 0
        ? BorderSide(color: borderColor, width: borderWidth)
        : BorderSide.none;

    final gridRows = <Widget>[];
    for (var r = 0; r < rows.length; r++) {
      if (r > 0 && rowGap > 0) gridRows.add(SizedBox(height: rowGap));
      final cells = <Widget>[];
      for (var c = 0; c < columnCount; c++) {
        if (c > 0 && columnGap > 0) cells.add(SizedBox(width: columnGap));
        final background = cellBackgrounds != null &&
                r < cellBackgrounds!.length &&
                c < cellBackgrounds![r].length
            ? cellBackgrounds![r][c]
            : null;
        final cell = Container(
          constraints: BoxConstraints(
            minHeight: r < rowMinHeights.length ? rowMinHeights[r] : 0,
          ),
          decoration: BoxDecoration(
            color: background,
            border: Border(
              left: c == 0 ? side : BorderSide.none,
              top: r == 0 ? side : BorderSide.none,
              right: side,
              bottom: side,
            ),
          ),
          child: rows[r][c],
        );
        final fixedWidth = columnWidths != null &&
                c < columnWidths!.length
            ? columnWidths![c]
            : null;
        cells.add(
          fixedWidth == null
              ? Expanded(child: cell)
              : SizedBox(width: fixedWidth, child: cell),
        );
      }
      gridRows.add(
        Row(
          textDirection: direction,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: cells,
        ),
      );
    }

    final grid = Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: gridRows,
    );
    return width == null ? grid : SizedBox(width: width, child: grid);
  }
}
