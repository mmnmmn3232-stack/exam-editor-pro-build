import 'dart:math' as math;

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../models/exam_document.dart';
import 'question_layout.dart';

/// Paints the two independent, rounded side panels for each logical question.
///
/// Coordinates are in the same 595 x 842 A4 point space used by ExamPage.
class QuestionSidePanels extends StatelessWidget {
  const QuestionSidePanels({super.key, required this.questions});

  final List<ExamElement> questions;

  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: QuestionSidePanelsPainter(questions),
      );
}

class QuestionSidePanelsPainter extends CustomPainter {
  const QuestionSidePanelsPainter(this.questions);

  final List<ExamElement> questions;

  static const double pageWidth = 595;
  static const double pageHeight = 842;

  // Calibrated from the supplied filled reference image (307974.jpg).
  static const double leftX = 42.5;
  static const double leftWidth = 25.6;
  static const double rightX = 525.0;
  static const double rightWidth = 27.3;
  static const double verticalBleed = 2.75;
  static const double strokeWidth = 2.2;
  static const double cornerRadius = 7.1;

  static const Color fillColor = Color(0xFFE4F2FD);
  static const Color outlineColor = Color(0xFF5B7397);
  static const Color labelColor = Color(0xFF31545E);

  int get visibleGroupCount => questions.where((question) =>
      question.type == 'question' &&
      (question.sideLabelRight.trim().isNotEmpty ||
          question.sideLabelLeft.trim().isNotEmpty)).length;

  /// Returns the measured page-space rectangle for one side of a question.
  /// Its height follows the question, but never falls below the label height.
  static Rect panelRectFor(
    ExamElement question, {
    required bool right,
  }) {
    final labelHeight = math.max(
      QuestionLayout.measureVerticalLabelHeight(question.sideLabelRight),
      QuestionLayout.measureVerticalLabelHeight(question.sideLabelLeft),
    ).toDouble();
    final contentHeight = question.height + verticalBleed * 2;
    final minimumHeight = labelHeight + verticalBleed * 2;
    final height = math.max(contentHeight, minimumHeight).toDouble();
    final centerY = question.y + question.height / 2;

    return Rect.fromLTWH(
      right ? rightX : leftX,
      centerY - height / 2,
      right ? rightWidth : leftWidth,
      height,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    canvas.save();
    canvas.scale(size.width / pageWidth, size.height / pageHeight);

    for (final question in questions) {
      if (question.type != 'question') continue;
      final leftLabel = question.sideLabelLeft.trim();
      final rightLabel = question.sideLabelRight.trim();
      if (leftLabel.isEmpty && rightLabel.isEmpty) continue;

      _paintPanel(
        canvas,
        panelRectFor(question, right: false),
        leftLabel,
      );
      _paintPanel(
        canvas,
        panelRectFor(question, right: true),
        rightLabel,
      );
    }

    canvas.restore();
  }

  void _paintPanel(Canvas canvas, Rect outerRect, String label) {
    final innerRect = outerRect.deflate(strokeWidth / 2);
    final radius = Radius.circular(
      math.min(cornerRadius, innerRect.width / 2).toDouble(),
    );
    final capsule = RRect.fromRectAndRadius(innerRect, radius);

    canvas.drawRRect(
      capsule,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawRRect(
      capsule,
      Paint()
        ..color = outlineColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    if (label.isEmpty) return;

    final textPainter = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          color: labelColor,
          fontSize: 9.5,
          height: 1.05,
          fontWeight: FontWeight.w700,
        ),
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.center,
      maxLines: 1,
    )..layout();

    // Rotate the complete Arabic label, rather than stacking its characters.
    canvas.save();
    canvas.translate(outerRect.center.dx, outerRect.center.dy);
    canvas.rotate(-math.pi / 2);
    textPainter.paint(
      canvas,
      Offset(-textPainter.width / 2, -textPainter.height / 2),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant QuestionSidePanelsPainter oldDelegate) =>
      oldDelegate.questions != questions;
}
