import 'package:flutter/painting.dart';

/// Measures the complete question text using the same width and typography
/// as the question widget in the A4 preview. No line-count limit is applied.
class QuestionLayout {
  static const double lineHeight = 1.45;
  static const double verticalPadding = 12;

  static double measureHeight(
    String value,
    double fontSize, {
    required double maxWidth,
    required bool isBold,
    required bool isItalic,
  }) {
    if (value.trim().isEmpty) return 54;

    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          fontSize: fontSize,
          height: lineHeight,
          fontWeight: isBold ? FontWeight.w800 : FontWeight.normal,
          fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
        ),
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
    )..layout(maxWidth: maxWidth);

    return painter.height + verticalPadding;
  }
}
