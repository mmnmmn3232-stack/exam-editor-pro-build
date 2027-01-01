import 'package:material_ui/material_ui.dart';

/// Border of the five-column matching table (number, text, gap, text, number):
/// two boxes with their numbering divider, and nothing drawn inside the gap.
///
/// Vertical lines come from the known column widths rather than from the
/// offsets the table reports, so RTL and LTR behave the same.
class MatchingTableBorder extends TableBorder {
  const MatchingTableBorder({
    required this.color,
    required this.lineWidth,
    required this.numberWidth,
    required this.textWidth,
    required this.gap,
    required this.textDirection,
  });

  final Color color;
  final double lineWidth, numberWidth, textWidth, gap;
  final TextDirection textDirection;

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    required Iterable<double> rows,
    required Iterable<double> columns,
  }) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = lineWidth
      ..style = PaintingStyle.stroke;
    final side = numberWidth + textWidth;
    for (final left in [rect.left, rect.left + side + gap]) {
      final right = left + side;
      final divider = textDirection == TextDirection.rtl
          ? right - numberWidth
          : left + numberWidth;
      canvas.drawRect(Rect.fromLTRB(left, rect.top, right, rect.bottom), paint);
      canvas.drawLine(
        Offset(divider, rect.top),
        Offset(divider, rect.bottom),
        paint,
      );
      for (final row in rows) {
        canvas.drawLine(
          Offset(left, rect.top + row),
          Offset(right, rect.top + row),
          paint,
        );
      }
    }
  }

  @override
  bool operator ==(Object other) =>
      other is MatchingTableBorder &&
      other.color == color &&
      other.lineWidth == lineWidth &&
      other.numberWidth == numberWidth &&
      other.textWidth == textWidth &&
      other.gap == gap &&
      other.textDirection == textDirection;

  @override
  int get hashCode => Object.hash(
        color,
        lineWidth,
        numberWidth,
        textWidth,
        gap,
        textDirection,
      );
}
