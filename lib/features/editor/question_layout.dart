import 'package:flutter/painting.dart';

/// Measures the complete question text using the same width and typography
/// as the question widget in the A4 preview. No line-count limit is applied.
class QuestionLayout {
  static const double lineHeight = 1.45;
  static const double verticalPadding = 12;
  static const double sideLabelFontSize = 9.5;
  static const double sideLabelVerticalPadding = 12;
  static const double sidePanelVerticalBleed = 2.75;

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

  /// A side label is rotated as one line. Its unrotated text width therefore
  /// becomes the minimum vertical space required by the capsule.
  static double measureVerticalLabelHeight(String value) {
    if (value.trim().isEmpty) return 0;

    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: const TextStyle(
          fontSize: sideLabelFontSize,
          height: 1.05,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.rtl,
      maxLines: 1,
    )..layout();

    return painter.width + sideLabelVerticalPadding;
  }
}
