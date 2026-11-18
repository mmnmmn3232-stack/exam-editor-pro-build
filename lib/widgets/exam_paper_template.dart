import 'dart:io';

import 'package:flutter/material.dart';

import '../models/exam_document.dart';

/// A fully vector-drawn A4 exam sheet.
///
/// The page is authored in PDF points (595 x 842). The same widget is used
/// for the on-screen preview and captured for PDF export, so page geometry
/// does not depend on device density or screen dimensions.
class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({
    super.key,
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
    this.page = const ExamPage(),
  });

  static const double pageWidth = 595;
  static const double pageHeight = 842;

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;

  @override
  Widget build(BuildContext context) {
    final semanticText = <String>[
      ...settings.headerLines,
      settings.gradeLabel,
      settings.subjectLabel,
      settings.dateLabel,
      settings.examTitle,
      settings.semester,
      settings.academicYear,
      settings.instruction,
      settings.examTime,
      settings.studentNameLabel,
      settings.managerName,
      'مدير المدرسة: ${settings.managerName}',
      'معلم المادة: ${settings.teacherName}',
      pageNumber < totalPages
          ? 'للأسئلة بقية في الورقة التالية'
          : 'مع تمنياتنا لكم بالتوفيق والنجاح',
      subject,
      'صفحة $pageNumber من $totalPages',
      ...page.elements
          .where((element) => element.type == 'question')
          .map((element) => element.content),
    ].where((value) => value.trim().isNotEmpty).join('، ');

    return Semantics(
      container: true,
      label: semanticText,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : pageWidth;
          final height = width * pageHeight / pageWidth;
          return SizedBox(
            width: width,
            height: height,
            child: Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter: A4ExamPaperPainter(
                    settings: settings,
                    subject: subject,
                    pageNumber: pageNumber,
                    totalPages: totalPages,
                  ),
                ),
                if (_hasLogo && settings.showWatermark)
                  Positioned(
                    left: width * (pageWidth - 250 * settings.watermarkScale) / 2 / pageWidth,
                    top: height * 360 / pageHeight,
                    width: width * 250 * settings.watermarkScale / pageWidth,
                    height: height * 250 * settings.watermarkScale / pageHeight,
                    child: Opacity(
                      opacity: settings.watermarkOpacity.clamp(0.0, 0.22),
                      child: Image.file(
                        File(settings.logoPath!),
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                      ),
                    ),
                  ),
                if (_hasLogo)
                  Positioned(
                    left: width * 263 / pageWidth,
                    top: height * 25 / pageHeight,
                    width: width * 69 / pageWidth,
                    height: height * 69 / pageHeight,
                    child: Image.file(
                      File(settings.logoPath!),
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const SizedBox.shrink(),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  bool get _hasLogo {
    final path = settings.logoPath;
    return path != null && path.isNotEmpty && File(path).existsSync();
  }
}

/// Shared vector page renderer. It contains no bitmap background and draws
/// the paper, institutional header, information panels, grading table,
/// question area and footer from A4 point coordinates.
class A4ExamPaperPainter extends CustomPainter {
  const A4ExamPaperPainter({
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;

  static const _ink = Color(0xFF202A35);
  static const _mutedInk = Color(0xFF46515D);
  static const _rule = Color(0xFF28323D);
  static const _accent = Color(0xFF183B56);
  static const _paper = Color(0xFFFFFFFF);
  static const _pageRect = Rect.fromLTWH(12, 12, 571, 818);

  String get _footerText => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    canvas.scale(size.width / ExamPaperTemplate.pageWidth,
        size.height / ExamPaperTemplate.pageHeight);

    _drawPaper(canvas);
    _drawHeader(canvas);
    _drawIdentityFields(canvas);
    _drawGradingTable(canvas);
    _drawQuestionArea(canvas);
    _drawFooter(canvas);

    canvas.restore();
  }

  void _drawPaper(Canvas canvas) {
    final fill = Paint()..color = _paper;
    final border = Paint()
      ..color = _rule
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.15;
    canvas.drawRect(_pageRect, fill);
    canvas.drawRect(_pageRect, border);
    canvas.drawRect(
      const Rect.fromLTWH(17, 17, 561, 808),
      Paint()
        ..color = const Color(0xFFB9C0C7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = .35,
    );
  }

  void _drawHeader(Canvas canvas) {
    const leftPanel = Rect.fromLTWH(29, 25, 190, 111);
    const rightPanel = Rect.fromLTWH(376, 25, 190, 111);
    final panelPaint = Paint()
      ..color = _rule
      ..style = PaintingStyle.stroke
      ..strokeWidth = .85;
    canvas.drawRRect(
        RRect.fromRectAndRadius(leftPanel, const Radius.circular(3)),
        panelPaint);
    canvas.drawRRect(
        RRect.fromRectAndRadius(rightPanel, const Radius.circular(3)),
        panelPaint);

    final header = settings.headerLines;
    final institutionalLines = <String>[
      header.isNotEmpty ? header[0] : 'الجمهورية اليمنية',
      header.length > 1 ? header[1] : 'وزارة التربية والتعليم',
      header.length > 4 ? header[4] : (header.length > 2 ? header.last : 'مدرسة: ................'),
    ];
    for (var i = 0; i < institutionalLines.length; i++) {
      _drawText(
        canvas,
        institutionalLines[i],
        Rect.fromLTWH(382, 42 + i * 25, 178, 20),
        fontSize: i == 0 ? 10 : 8.4,
        weight: FontWeight.w700,
        alignment: TextAlign.center,
      );
    }

    final leftLines = <String>[
      settings.gradeLabel,
      settings.examTime.isEmpty ? 'الزمن: ساعتان' : 'الزمن: ${settings.examTime}',
      settings.studentNameLabel.isEmpty
          ? 'اسم الطالب: ................'
          : settings.studentNameLabel,
    ];
    for (var i = 0; i < leftLines.length; i++) {
      _drawText(
        canvas,
        leftLines[i],
        Rect.fromLTWH(37, 42 + i * 25, 174, 20),
        fontSize: 9,
        weight: FontWeight.w700,
      );
    }

    _drawText(
      canvas,
      settings.examTitle,
      const Rect.fromLTWH(222, 104, 151, 35),
      fontSize: 13.5,
      minFontSize: 9.5,
      weight: FontWeight.w800,
      alignment: TextAlign.center,
      color: _accent,
      maxLines: 2,
    );
    _drawText(
      canvas,
      subject.trim().isEmpty ? '' : 'مادة: ${subject.trim()}',
      const Rect.fromLTWH(222, 140, 151, 17),
      fontSize: 8.2,
      alignment: TextAlign.center,
      color: _mutedInk,
    );
    _drawText(
      canvas,
      settings.academicYear.isEmpty
          ? ''
          : 'العام الدراسي: ${settings.academicYear}',
      const Rect.fromLTWH(190, 169, 215, 16),
      fontSize: 8,
      alignment: TextAlign.center,
      color: _mutedInk,
    );
  }

  String _joinLabel(String label, String value) {
    final clean = value.trim();
    return clean.isEmpty ? label : '$label $clean';
  }

  void _drawIdentityFields(Canvas canvas) {
    const rect = Rect.fromLTWH(29, 190, 537, 28);
    _drawBox(canvas, rect, strokeWidth: .8);
    _drawText(
      canvas,
      settings.studentNameLabel.replaceAll(':', '').trim().isEmpty
          ? 'اسم الطالب:'
          : settings.studentNameLabel,
      const Rect.fromLTWH(398, 194, 158, 19),
      fontSize: 8.5,
      weight: FontWeight.w700,
      alignment: TextAlign.right,
    );
    _drawText(
      canvas,
      'الشعبة: ................................',
      const Rect.fromLTWH(150, 194, 225, 19),
      fontSize: 8,
      alignment: TextAlign.center,
    );
  }

  void _drawGradingTable(Canvas canvas) {
    const table = Rect.fromLTWH(29, 226, 537, 53);
    _drawBox(canvas, table, strokeWidth: .9);
    const scoreDivider = 93.0;
    const questionDivider = 500.0;
    _drawLine(canvas, const Offset(scoreDivider, 226),
        const Offset(scoreDivider, 279));
    _drawLine(canvas, const Offset(questionDivider, 226),
        const Offset(questionDivider, 279));
    _drawLine(canvas, const Offset(29, 252), const Offset(566, 252));
    _drawText(canvas, 'المجموع', const Rect.fromLTWH(31, 230, 60, 17),
        fontSize: 8, weight: FontWeight.w800, alignment: TextAlign.center);
    _drawText(canvas, 'الدرجة المستحقة', const Rect.fromLTWH(31, 253, 60, 19),
        fontSize: 6.8, alignment: TextAlign.center);
    _drawText(canvas, 'الأسئلة', const Rect.fromLTWH(502, 230, 61, 17),
        fontSize: 8, weight: FontWeight.w800, alignment: TextAlign.center);
    _drawText(canvas, 'الدرجة', const Rect.fromLTWH(502, 253, 61, 19),
        fontSize: 7.2, alignment: TextAlign.center);

    final availableWidth = questionDivider - scoreDivider;
    final cellWidth = availableWidth / 6;
    for (var i = 1; i < 6; i++) {
      final x = scoreDivider + cellWidth * i;
      _drawLine(canvas, Offset(x, 226), Offset(x, 279));
    }
    for (var i = 0; i < 6; i++) {
      final x = scoreDivider + cellWidth * i;
      _drawText(
        canvas,
        _arabicNumber(i + 1),
        Rect.fromLTWH(x + 1, 230, cellWidth - 2, 17),
        fontSize: 8,
        weight: FontWeight.w700,
        alignment: TextAlign.center,
      );
    }
  }

  void _drawQuestionArea(Canvas canvas) {
    _drawText(
      canvas,
      settings.instruction,
      const Rect.fromLTWH(35, 285, 525, 24),
      fontSize: 9.5,
      minFontSize: 7,
      weight: FontWeight.w700,
      alignment: TextAlign.center,
      maxLines: 2,
    );

    const content = Rect.fromLTWH(48, 314, 499, 442);
    _drawBox(canvas, content, strokeWidth: .7);
    _drawLine(canvas, const Offset(58, 314), const Offset(58, 756),
        width: .45, color: const Color(0xFFB7BEC5));
    _drawLine(canvas, const Offset(537, 314), const Offset(537, 756),
        width: .45, color: const Color(0xFFB7BEC5));
  }

  void _drawFooter(Canvas canvas) {
    _drawLine(canvas, const Offset(29, 773), const Offset(566, 773),
        width: .85);
    _drawBox(canvas, const Rect.fromLTWH(29, 778, 537, 39),
        strokeWidth: .75);
    _drawLine(canvas, const Offset(207, 778), const Offset(207, 817));
    _drawLine(canvas, const Offset(388, 778), const Offset(388, 817));
    _drawText(
      canvas,
      'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
      const Rect.fromLTWH(33, 784, 170, 27),
      fontSize: 7.1,
      alignment: TextAlign.center,
    );
    _drawText(
      canvas,
      _footerText,
      const Rect.fromLTWH(211, 784, 173, 27),
      fontSize: 7.1,
      alignment: TextAlign.center,
      weight: FontWeight.w700,
    );
    _drawText(
      canvas,
      'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
      const Rect.fromLTWH(392, 784, 170, 27),
      fontSize: 7.1,
      alignment: TextAlign.center,
    );
    _drawText(
      canvas,
      'صفحة $pageNumber من $totalPages',
      const Rect.fromLTWH(210, 819, 175, 9),
      fontSize: 6.3,
      alignment: TextAlign.center,
      color: _mutedInk,
    );
  }

  void _drawBox(Canvas canvas, Rect rect,
      {double strokeWidth = .8, Color color = _rule}) {
    canvas.drawRect(
      rect,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );
  }

  void _drawLine(Canvas canvas, Offset a, Offset b,
      {double width = .8, Color color = _rule}) {
    canvas.drawLine(
      a,
      b,
      Paint()
        ..color = color
        ..strokeWidth = width,
    );
  }

  void _drawText(
    Canvas canvas,
    String text,
    Rect rect, {
    double fontSize = 8,
    double minFontSize = 5.5,
    FontWeight weight = FontWeight.w500,
    Color color = _ink,
    TextAlign alignment = TextAlign.right,
    int maxLines = 1,
  }) {
    if (text.trim().isEmpty || rect.isEmpty) return;
    var size = fontSize;
    TextPainter create() => TextPainter(
          text: TextSpan(
            text: text,
            style: TextStyle(
              color: color,
              fontSize: size,
              fontWeight: weight,
              height: 1.1,
            ),
          ),
          textDirection: TextDirection.rtl,
          textAlign: alignment,
          maxLines: maxLines,
        )..layout(maxWidth: rect.width - 6);

    var painter = create();
    while ((painter.didExceedMaxLines || painter.height > rect.height) &&
        size > minFontSize) {
      size = (size - .25).clamp(minFontSize, fontSize).toDouble();
      painter = create();
    }

    canvas.save();
    canvas.clipRect(rect);
    final dx = switch (alignment) {
      TextAlign.center => (rect.width - painter.width) / 2,
      TextAlign.left => 3.0,
      _ => rect.width - painter.width - 3.0,
    };
    painter.paint(
      canvas,
      Offset(rect.left + dx, rect.top + (rect.height - painter.height) / 2),
    );
    canvas.restore();
  }

  String _arabicNumber(int value) =>
      const ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس'][value - 1];

  @override
  bool shouldRepaint(covariant A4ExamPaperPainter oldDelegate) =>
      oldDelegate.settings != settings ||
      oldDelegate.subject != subject ||
      oldDelegate.pageNumber != pageNumber ||
      oldDelegate.totalPages != totalPages;
}
