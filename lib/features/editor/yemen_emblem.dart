// ignore: deprecated_member_use
// Flutter 3.50 deprecates the umbrella import; retain it for compatibility
// with the project's currently supported Flutter SDK range.
import 'package:flutter/material.dart';

/// A lightweight vector rendering of the Republic of Yemen's golden eagle
/// emblem. Drawing it in Flutter keeps the editor fully offline.
class YemenEmblem extends StatelessWidget {
  const YemenEmblem({super.key, this.size = 76, this.opacity = 1});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) => Opacity(
    opacity: opacity.clamp(0.0, 1.0).toDouble(),
    child: CustomPaint(
      size: Size.square(size),
      painter: const YemenEaglePainter(),
    ),
  );
}

class YemenEaglePainter extends CustomPainter {
  const YemenEaglePainter({this.opacity = 1});
  final double opacity;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 200;
    canvas.save();
    canvas.scale(scale);
    final gold = Color(0xFFB28A35).withValues(alpha: opacity);
    final darkGold = Color(0xFF80601F).withValues(alpha: opacity);
    final red = Color(0xFFCE2929).withValues(alpha: opacity);
    final black = Color(0xFF222222).withValues(alpha: opacity);
    final white = Color(0xFFF9F7EF).withValues(alpha: opacity);
    final fill = Paint()..style = PaintingStyle.fill;
    final stroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..color = darkGold;

    // Symmetric spread wings and tail feathers.
    final wings = Path()
      ..moveTo(94, 63)
      ..cubicTo(74, 43, 38, 35, 8, 49)
      ..cubicTo(24, 57, 34, 67, 45, 73)
      ..cubicTo(29, 72, 18, 78, 8, 91)
      ..cubicTo(32, 88, 47, 94, 60, 103)
      ..cubicTo(42, 105, 31, 114, 24, 128)
      ..cubicTo(51, 119, 72, 120, 91, 132)
      ..lineTo(100, 112)
      ..lineTo(109, 132)
      ..cubicTo(128, 120, 149, 119, 176, 128)
      ..cubicTo(169, 114, 158, 105, 140, 103)
      ..cubicTo(153, 94, 168, 88, 192, 91)
      ..cubicTo(182, 78, 171, 72, 155, 73)
      ..cubicTo(166, 67, 176, 57, 192, 49)
      ..cubicTo(162, 35, 126, 43, 106, 63)
      ..close();
    fill.color = gold;
    canvas.drawPath(wings, fill);
    canvas.drawPath(wings, stroke);

    // Feather separations.
    final feather = Paint()
      ..color = darkGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    for (var i = 0; i < 5; i++) {
      final offset = i * 9.0;
      canvas.drawLine(Offset(17 + offset, 57 + offset * .22),
          Offset(63 + offset * .8, 91 + offset * .15), feather);
      canvas.drawLine(Offset(183 - offset, 57 + offset * .22),
          Offset(137 - offset * .8, 91 + offset * .15), feather);
    }

    // Head, neck and body.
    final body = Path()
      ..moveTo(91, 65)
      ..cubicTo(82, 50, 86, 37, 101, 31)
      ..cubicTo(113, 36, 119, 47, 109, 64)
      ..cubicTo(119, 84, 119, 105, 109, 126)
      ..lineTo(91, 126)
      ..cubicTo(81, 105, 81, 84, 91, 65)
      ..close();
    fill.color = gold;
    canvas.drawPath(body, fill);
    canvas.drawPath(body, stroke);

    // Eagle head and hooked beak.
    final head = Path()
      ..moveTo(95, 39)
      ..cubicTo(86, 24, 96, 12, 111, 18)
      ..lineTo(124, 27)
      ..lineTo(111, 33)
      ..lineTo(107, 46)
      ..close();
    canvas.drawPath(head, fill);
    canvas.drawPath(head, stroke);
    final beak = Path()
      ..moveTo(119, 25)
      ..lineTo(139, 31)
      ..lineTo(121, 36)
      ..close();
    fill.color = darkGold;
    canvas.drawPath(beak, fill);
    canvas.drawCircle(const Offset(108, 25), 2.2,
        Paint()..color = const Color(0xFF29231A).withValues(alpha: opacity));

    // Shield with the national flag colors.
    final shield = Path()
      ..moveTo(75, 91)
      ..lineTo(125, 91)
      ..lineTo(120, 139)
      ..quadraticBezierTo(100, 157, 80, 139)
      ..close();
    fill.color = gold;
    canvas.drawPath(shield, fill);
    canvas.save();
    canvas.clipPath(shield);
    fill.color = red;
    canvas.drawRect(const Rect.fromLTWH(72, 90, 56, 17), fill);
    fill.color = white;
    canvas.drawRect(const Rect.fromLTWH(72, 107, 56, 17), fill);
    fill.color = black;
    canvas.drawRect(const Rect.fromLTWH(72, 124, 56, 20), fill);
    canvas.restore();
    canvas.drawPath(shield, stroke);

    // A small ribbon beneath the shield, as in the national emblem.
    final ribbon = Path()
      ..moveTo(55, 151)
      ..quadraticBezierTo(100, 169, 145, 151)
      ..lineTo(137, 166)
      ..quadraticBezierTo(100, 180, 63, 166)
      ..close();
    fill.color = gold;
    canvas.drawPath(ribbon, fill);
    canvas.drawPath(ribbon, stroke);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant YemenEaglePainter oldDelegate) =>
      oldDelegate.opacity != opacity;
}
