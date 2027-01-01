import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

/// Border of the five-column matching table (number, text, gap, text, number):
/// two boxes with their numbering divider, and inside the gap only the joining
/// dots. The numbering cells of both boxes face the gap.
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
    this.dotsA = const [],
    this.dotsB = const [],
    this.unitScale = 1,
  });

  final Color color;
  final double lineWidth, numberWidth, textWidth, gap;
  final TextDirection textDirection;

  /// Per item row: whether that column's cell is numbered and gets a dot.
  final List<bool> dotsA, dotsB;
  final double unitScale;

  static const Color dotColor = Color(0xFF111827);

  double get dotRadius => 3 * unitScale;

  /// Dot centres; [rows] are the inner horizontal lines of the table.
  List<Offset> dotCenters(Rect rect, List<double> rows) {
    final side = numberWidth + textWidth;
    final inset = 7 * unitScale;
    final leftX = rect.left + side + inset;
    final rightX = rect.left + side + gap - inset;
    final rtl = textDirection == TextDirection.rtl;
    final left = rtl ? dotsB : dotsA;
    final right = rtl ? dotsA : dotsB;
    return [
      for (var i = 0; i < rows.length; i++) ...[
        if (i < left.length && left[i])
          Offset(leftX, _middle(rect, rows, i)),
        if (i < right.length && right[i])
          Offset(rightX, _middle(rect, rows, i)),
      ],
    ];
  }

  double _middle(Rect rect, List<double> rows, int i) =>
      rect.top +
      (rows[i] + (i + 1 < rows.length ? rows[i + 1] : rect.height)) / 2;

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
      // In both reading directions the numbers are on the side of the gap.
      final divider =
          left == rect.left ? right - numberWidth : left + numberWidth;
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
    final fill = Paint()..color = dotColor;
    for (final center in dotCenters(rect, rows.toList())) {
      canvas.drawCircle(center, dotRadius, fill);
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
      other.textDirection == textDirection &&
      other.unitScale == unitScale &&
      listEquals(other.dotsA, dotsA) &&
      listEquals(other.dotsB, dotsB);

  @override
  int get hashCode => Object.hash(
        color,
        lineWidth,
        numberWidth,
        textWidth,
        gap,
        textDirection,
        unitScale,
        Object.hashAll(dotsA),
        Object.hashAll(dotsB),
      );
}
