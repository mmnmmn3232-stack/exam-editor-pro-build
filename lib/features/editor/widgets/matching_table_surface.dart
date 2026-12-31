import 'package:material_ui/material_ui.dart';

/// Shared two-column table surface used by both the matching editor and the
/// saved-question renderer. Cell contents remain owned by their existing
/// callers, so editing and persistence behavior are unchanged.
class MatchingTableSurface extends StatelessWidget {
  const MatchingTableSurface({
    super.key,
    required this.textDirection,
    required this.columnWidths,
    required this.border,
    required this.children,
    this.defaultVerticalAlignment = TableCellVerticalAlignment.middle,
  });

  final TextDirection textDirection;
  final Map<int, TableColumnWidth> columnWidths;
  final TableBorder border;
  final List<TableRow> children;
  final TableCellVerticalAlignment defaultVerticalAlignment;

  @override
  Widget build(BuildContext context) => Directionality(
        textDirection: textDirection,
        child: Table(
          columnWidths: columnWidths,
          defaultVerticalAlignment: defaultVerticalAlignment,
          border: border,
          children: children,
        ),
      );
}
