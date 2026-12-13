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

  static final Paint _outerFrameOutline = Paint()
    ..color = _purple
    ..style = PaintingStyle.stroke
    ..strokeWidth = 3.55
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
    canvas.drawRRect(outer, _outerFrameOutline);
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
        43.39, 143.00, 550.49, 169.387,
        const Radius.circular(6.0),
      ),
      _outline,
    );
    canvas.restore();
  }

  void _paintGradeGrid(Canvas canvas) {
    for (var index = 0; index < 27; index++) {
      final rect = ExamGradeGridLayout.cellRect(index);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(3.6)),
        _outline,
      );
    }
  }

  void _paintInstructionStrip(Canvas canvas) {
    const boxes = <Rect>[
      Rect.fromLTRB(43.680, 234.620, 101.625, 260.077),
      Rect.fromLTRB(104.904, 234.620, 490.096, 260.077),
      Rect.fromLTRB(492.828, 234.620, 550.780, 260.077),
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
    // The question/footer separator is drawn once by _paintFooter so its
    // two-stage corner curves remain a single shared boundary.
    canvas.save();
    canvas.translate(3.38, 0);
    const left = 40.57;
    const right = 547.67;
    const top = 264.32;
    const bottom = 773.56;
    const footerCornerBend = 10.0;
    const radius = 5.0;
    final path = Path()
      ..moveTo(left + footerCornerBend, top)
      ..lineTo(right - footerCornerBend, top)
      // Mirror the footer's paired bends at the upper ends of both rails.
      ..quadraticBezierTo(right - 4.0, top, right - 2.0, top + 4.0)
      ..quadraticBezierTo(right, top + 7.0, right, top + footerCornerBend)
      ..lineTo(right, bottom + footerCornerBend)
      ..moveTo(left, bottom + footerCornerBend)
      ..lineTo(left, top + footerCornerBend)
      ..quadraticBezierTo(left, top + 7.0, left + 2.0, top + 4.0)
      ..quadraticBezierTo(left + 4.0, top, left + footerCornerBend, top);
    canvas.drawPath(path, _outline);
    canvas.restore();
  }

  void _paintFooter(Canvas canvas) {
    // One continuous footer outline owns the shared question/footer separator.
    // Each upper corner uses two smooth bends rather than a single hook.
    canvas.save();
    canvas.translate(3.38, 0);
    const left = 40.57;
    const right = 547.67;
    const top = 773.56;
    const bottom = 806.93;
    const radius = 6.0;
    const bend = 10.0;
    final footerPath = Path()
      ..moveTo(left + bend, top)
      ..quadraticBezierTo(left + 4.0, top, left + 2.0, top + 4.0)
      ..quadraticBezierTo(left, top + 7.0, left, top + bend)
      ..lineTo(left, bottom - radius)
      ..quadraticBezierTo(left, bottom, left + radius, bottom)
      ..lineTo(right - radius, bottom)
      ..quadraticBezierTo(right, bottom, right, bottom - radius)
      ..lineTo(right, top + bend)
      ..quadraticBezierTo(right, top + 7.0, right - 2.0, top + 4.0)
      ..quadraticBezierTo(right - 4.0, top, right - bend, top)
      ..lineTo(left + bend, top);
    canvas.drawPath(footerPath, _outline);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant PurpleExamTemplatePainter oldDelegate) => false;
}
