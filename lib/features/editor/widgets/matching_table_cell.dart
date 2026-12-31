import 'package:material_ui/material_ui.dart';

import '../../../models/matching_question_data.dart';

/// Shared visual cell frame for the matching-table preview and editor.
/// The child remains caller-owned so controllers and editing callbacks do not change.
class MatchingTableCell extends StatelessWidget {
  const MatchingTableCell({
    super.key,
    required this.child,
    this.spacing = const MatchingCellSpacing(),
    this.minHeight = 0,
    this.contentPadding = EdgeInsets.zero,
    this.backgroundColor,
    this.alignment,
  });

  final Widget child;
  final MatchingCellSpacing spacing;
  final double minHeight;
  final EdgeInsetsGeometry contentPadding;
  final Color? backgroundColor;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.left,
          spacing.top,
          spacing.right,
          spacing.bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: minHeight),
          child: Container(
            alignment: alignment,
            color: backgroundColor,
            padding: contentPadding,
            child: child,
          ),
        ),
      );
}
