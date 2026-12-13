import 'package:flutter/rendering.dart';

import 'exam_grade_grid.dart';

/// First structural reconstruction of the fixed purple A4 paper artwork.
///
/// Coordinates are kept in the existing 595 x 842 logical page space.
/// Decorative hatching is intentionally deferred; this painter owns only
/// fixed geometry and never changes document content coordinates.
class PurpleExamTemplatePainter extends CustomPainter {
  const PurpleExamTemplatePainter();

  static const Color _purple = Color(0xFFA93DCA);
  static const double _pageWidth = 595;
  static const double _pageHeight = 842;

  static final Paint _outline = Paint()
    ..color = _purple
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.2
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round;

  static final Paint _innerOutline = Paint()
    ..color = _purple
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.35
    ..strokeJoin = StrokeJoin.round
    ..strokeCap = StrokeCap.round;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    canvas.save();
    canvas.scale(size.width / _pageWidth, size.height / _pageHeight);

    _paintOuterFrame(canvas);
    _paintHeader(canvas);
    _paintStudentBand(canvas);
    _paintGradeGrid(canvas);
    _paintInstructionStrip(canvas);
    _paintQuestionArea(canvas);
    _paintFooter(canvas);

    canvas.restore();
  }

  void _paintOuterFrame(Canvas canvas) {
    // The reference bounds describe the visible outside edge. Flutter centers
    // a stroke on its path, so inset the path by half the 2.2-point stroke.
    final outer = RRect.fromLTRBR(
      34.975, 29.605, 560.025, 812.943,
      const Radius.circular(8.5),
    );
    final inner = RRect.fromLTRBR(
      37.0, 32.0, 550.1, 800.9,
      const Radius.circular(7.0),
    );
    canvas.drawRRect(outer, _outline);
    canvas.drawRRect(inner, _innerOutline);
  }

  void _paintHeader(Canvas canvas) {
    const top = 35.06;
    const bottom = 138.54;
    final sections = <RRect>[
      RRect.fromLTRBR(40.57, top, 228.76, bottom,
          const Radius.circular(14.0)),
      RRect.fromLTRBR(228.76, top, 359.48, bottom,
          const Radius.circular(14.0)),
      RRect.fromLTRBR(359.48, top, 547.67, bottom,
          const Radius.circular(14.0)),
    ];
    canvas.save();
    canvas.translate(3.38, 0);
    for (final section in sections) {
      canvas.drawRRect(section, _outline);
    }
    canvas.restore();
  }

  void _paintStudentBand(Canvas canvas) {
    canvas.save();
    canvas.translate(0.56, 0);
    canvas.drawRRect(
      RRect.fromLTRBR(
        40.57, 140.80, 553.31, 166.81,
        const Radius.circular(6.0),
      ),
      _outline,
    );
    canvas.restore();
  }

  void _paintGradeGrid(Canvas canvas) {
    canvas.save();
    canvas.translate(3.95, 0);
    for (var index = 0; index < 27; index++) {
      final rect = ExamGradeGridLayout.cellRect(index);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(3.6)),
        _outline,
      );
    }
    canvas.restore();
  }

  void _paintInstructionStrip(Canvas canvas) {
    const boxes = <Rect>[
      Rect.fromLTRB(42.617, 237.909, 101.625, 262.577),
      Rect.fromLTRB(104.904, 238.457, 490.096, 262.577),
      Rect.fromLTRB(492.828, 238.457, 551.837, 262.577),
    ];
    canvas.save();
    canvas.translate(0.27, 0);
    for (final rect in boxes) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(6.0)),
        _outline,
      );
    }
    canvas.restore();
  }

  void _paintQuestionArea(Canvas canvas) {
    canvas.save();
    canvas.translate(3.38, 0);
    canvas.drawRRect(
      RRect.fromLTRBAndCorners(
        40.57, 261.82, 547.67, 773.56,
        topLeft: const Radius.circular(5.0),
        topRight: const Radius.circular(5.0),
        bottomLeft: const Radius.circular(5.0),
        bottomRight: const Radius.circular(5.0),
      ),
      _outline,
    );
    canvas.restore();
  }

  void _paintFooter(Canvas canvas) {
    // The question-area bottom edge at Y=773.56 is the single shared top edge.
    // Draw only the footer's two sides and bottom to avoid a doubled stroke.
    canvas.save();
    canvas.translate(3.38, 0);
    const left = 40.57;
    const right = 547.67;
    const top = 773.56;
    const bottom = 806.93;
    const radius = 6.0;
    final footerPath = Path()
      ..moveTo(left, top)
      ..lineTo(left, bottom - radius)
      ..quadraticBezierTo(left, bottom, left + radius, bottom)
      ..lineTo(right - radius, bottom)
      ..quadraticBezierTo(right, bottom, right, bottom - radius)
      ..lineTo(right, top);
    canvas.drawPath(footerPath, _outline);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant PurpleExamTemplatePainter oldDelegate) => false;
}
