import 'package:flutter/painting.dart';

/// Shared measurement rules for question input and the A4 paper preview.
class QuestionLayout {
  static const int maxLines = 2;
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
      maxLines: maxLines,
    )..layout(maxWidth: maxWidth);

    if (painter.didExceedMaxLines) {
      throw StateError('يجب ألا يتجاوز السؤال سطرين؛ اختصر النص أو قلّل حجم الخط.');
    }

    return painter.height + verticalPadding;
  }
}
