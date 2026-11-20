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

  /// Coalesces visual fragments by logical question identity on this page.
  /// A group crossing pages is naturally clipped to the fragments present here.
  static List<ExamElement> logicalGroupsOnPage(
    List<ExamElement> pageQuestions,
  ) {
    final grouped = <String, List<ExamElement>>{};
    for (final question in pageQuestions) {
      if (question.type != 'question') continue;
      final key = question.questionGroupId ?? question.id;
      (grouped[key] ??= <ExamElement>[]).add(question);
    }

    return grouped.values.map((parts) {
      parts.sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
      final first = parts.first;
      final top = parts.map((part) => part.y).reduce((a, b) => a < b ? a : b);
      final bottom = parts
          .map((part) => part.y + part.height)
          .reduce((a, b) => a > b ? a : b);
      String firstLabel(bool right) {
        for (final part in parts) {
          final label = (right ? part.sideLabelRight : part.sideLabelLeft).trim();
          if (label.isNotEmpty) return label;
        }
        return '';
      }

      return ExamElement(
        id: first.questionGroupId ?? first.id,
        type: 'question',
        x: first.x,
        y: top,
        width: first.width,
        height: bottom - top,
        content: parts.map((part) => part.content).join(),
        fontSize: first.fontSize,
        isBold: first.isBold,
        isItalic: first.isItalic,
        textAlignment: first.textAlignment,
        sideLabelRight: firstLabel(true),
        sideLabelLeft: firstLabel(false),
        questionGroupId: first.questionGroupId,
      );
    }).toList()
      ..sort((a, b) => a.y.compareTo(b.y));
  }


  /// Rebuilds the editor's logical-question list without dropping per-question
  /// side-panel values when another question is added or edited.
  static List<ExamElement> logicalQuestions(Iterable<ExamElement> source) {
    final grouped = <String, List<ExamElement>>{};
    for (final question in source) {
      if (question.type != 'question') continue;
      final key = question.questionGroupId ?? question.id;
      (grouped[key] ??= <ExamElement>[]).add(question);
    }

    return grouped.entries.map((entry) {
      final parts = entry.value
        ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));
      final first = parts.first;
      String firstLabel(bool right) {
        for (final part in parts) {
          final label = (right ? part.sideLabelRight : part.sideLabelLeft).trim();
          if (label.isNotEmpty) return label;
        }
        return '';
      }

      return ExamElement(
        id: entry.key,
        type: 'question',
        x: first.x,
        y: first.y,
        width: first.width,
        height: parts.fold<double>(0, (sum, part) => sum + part.height),
        content: parts.map((part) => part.content).join(),
        fontSize: first.fontSize,
        isBold: first.isBold,
        isItalic: first.isItalic,
        textAlignment: first.textAlignment,
        sideLabelRight: firstLabel(true),
        sideLabelLeft: firstLabel(false),
        questionGroupId: entry.key,
      );
    }).toList();
  }

  int get visibleGroupCount => logicalGroupsOnPage(questions)
      .where((question) => question.sideLabelRight.trim().isNotEmpty ||
          question.sideLabelLeft.trim().isNotEmpty).length;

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

    for (final question in logicalGroupsOnPage(questions)) {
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
