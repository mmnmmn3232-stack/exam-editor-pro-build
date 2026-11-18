import 'package:flutter/painting.dart';

/// Measures the complete question text using the same width and typography
/// as the question widget in the A4 preview. No line-count limit is applied.
class QuestionLayout {
  static const double lineHeight = 1.45;
  static const double verticalPadding = 12;

  /// Splits long content at rendered line boundaries without dropping or
  /// rewriting whitespace. Every returned fragment fits within maxHeight.
  static List<String> splitToFit(
    String value,
    double fontSize, {
    required double maxWidth,
    required double maxHeight,
    required bool isBold,
    required bool isItalic,
  }) {
    if (value.isEmpty) return [''];
    if (measureHeight(value, fontSize, maxWidth: maxWidth,
        isBold: isBold, isItalic: isItalic) <= maxHeight) {
      return [value];
    }

    final chunks = <String>[];
    var remaining = value;
    while (remaining.isNotEmpty) {
      final painter = TextPainter(
        text: TextSpan(
          text: remaining,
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

      var consumedHeight = 0.0;
      var end = 0;
      for (final line in painter.computeLineMetrics()) {
        if (consumedHeight + line.height > maxHeight - verticalPadding) break;
        consumedHeight += line.height;
        end = line.endIndex;
      }
      if (end <= 0) {
        throw StateError('تعذر تقسيم السؤال ضمن مساحة الصفحة وحجم الخط المحددين.');
      }

      // Prefer a word boundary on the final fitting line. Keep the separator
      // in the preceding fragment so concatenating fragments restores the
      // original text byte-for-byte (including spaces and newlines).
      final fittingText = remaining.substring(0, end);
      final boundary = fittingText.lastIndexOf(RegExp(r'\\s'));
      if (boundary > 0) end = boundary + 1;

      chunks.add(remaining.substring(0, end));
      remaining = remaining.substring(end);
    }
    return chunks;
  }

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
