import 'dart:io';

import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';

/// Programmatically constructed A4 exam sheet.
/// All geometry is measured in a single 595 x 842 logical coordinate space,
/// shared by the on-screen preview and the PDF page capture.
class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({
    super.key,
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
    this.page = const ExamPage(),
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Stack(
      fit: StackFit.expand,
      children: [
        Semantics(
          container: true,
          label: [
            ...settings.headerLines,
            settings.gradeLabel,
            settings.subjectLabel,
            settings.dateLabel,
            settings.examTitle,
            settings.semester,
            settings.academicYear,
            settings.instruction,
            settings.examTime,
            'اسم الطالب',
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
          ].where((value) => value.trim().isNotEmpty).join('، '),
          child: CustomPaint(
            painter: _TemplateTextLayer(
              settings: settings,
              subject: subject,
              pageNumber: pageNumber,
              totalPages: totalPages,
              page: page,
            ),
          ),
        ),
        Positioned(
          left: constraints.maxWidth * 270 / 595,
          top: constraints.maxHeight * 20 / 842,
          width: constraints.maxWidth * 55 / 595,
          height: constraints.maxHeight * 55 / 842,
          child: _buildLogo(),
        ),
      ],
    ),
  );

  Widget _buildLogo() {
    final path = settings.logoPath;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      return Image.file(File(path), fit: BoxFit.contain);
    }
    return const SizedBox.shrink();
  }
}

/// A single text slot in the original artwork's A4 coordinate system.
class _TemplateTextSlot {
  const _TemplateTextSlot({
    required this.rect,
    required this.text,
    this.fontSize = 7.2,
    this.color = const Color(0xFF21152A),
    this.alignment = TextAlign.right,
    this.weight = FontWeight.w600,
    this.maxLines = 1,
    this.minimumFontSize = 5.2,
  });

  final Rect rect;
  final String text;
  final double fontSize;
  final Color color;
  final TextAlign alignment;
  final FontWeight weight;
  final int maxLines;
  final double minimumFontSize;
}

class _TemplateTextLayer extends CustomPainter {
  const _TemplateTextLayer({
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
    required this.page,
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;

  static const _ink = Color(0xFF30245E);
  static const _titleInk = Color(0xFF39804A);

  String get _footerMessage => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  List<_TemplateTextSlot> _buildSlots() {
    final leftSubject = subject.trim().isEmpty
        ? settings.subjectLabel
        : '${settings.subjectLabel} ${subject.trim()}';

    final headers = settings.headerLines.isEmpty
        ? const [
            'الجمهورية اليمنية',
            'وزارة التربية والتعليم',
            'مكتب التربية والتعليم محافظة شبوة',
            'إدارة التربية والتعليم مديرية الروضة',
            'مدرسة الحذل للتعليم الأساسي',
          ]
        : settings.headerLines;

    return [
      // Right institutional panel. The Republic name is rendered as text too.
      for (var i = 0; i < 5; i++)
        _TemplateTextSlot(
          rect: Rect.fromLTWH(390, 27 + i * 16, 168, 15),
          text: i < headers.length ? headers[i] : '',
          fontSize: i == 4 ? 7.4 : 7.8,
          color: _ink,
          alignment: TextAlign.center,
          weight: FontWeight.w700,
        ),

      // Left information panel, aligned inside the printed top-left box.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 25, 169, 16),
        text: settings.gradeLabel,
        fontSize: 8.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 43, 169, 16),
        text: leftSubject,
        fontSize: 8.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 61, 169, 16),
        text: settings.semester.isEmpty
            ? 'الفصل الدراسي:'
            : 'الفصل الدراسي: ${settings.semester}',
        fontSize: 8.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 79, 169, 16),
        text: settings.dateLabel,
        fontSize: 8.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 97, 169, 16),
        text: settings.examTime.isEmpty
            ? 'الزمن:'
            : 'الزمن: ${settings.examTime}',
        fontSize: 8.2,
        color: _ink,
      ),

      // Center panel.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(198, 75, 184, 19),
        text: settings.examTitle.isEmpty
            ? 'امتحان نهاية الفصل الدراسي'
            : settings.examTitle,
        fontSize: 10.2,
        color: _titleInk,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(198, 94, 184, 14),
        text: settings.academicYear.isEmpty
            ? ''
            : 'العام الدراسي: ${settings.academicYear}',
        fontSize: 7,
        color: _ink,
        alignment: TextAlign.center,
      ),

      // Student-name field, above the grading grid.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(430, 119, 128, 15),
        text: settings.studentNameLabel.replaceAll(':', '').trim().isEmpty
            ? 'اسم الطالب'
            : settings.studentNameLabel.replaceAll(':', '').trim(),
        fontSize: 7.2,
        alignment: TextAlign.center,
      ),

      // Fixed printed grid: never recalculate its columns from question count.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(97, 145, 56, 22),
        text: 'المجموع',
        fontSize: 6.2,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(269, 145, 57, 22),
        text: 'الأول',
        fontSize: 6.2,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(498, 145, 61, 22),
        text: 'السؤال',
        fontSize: 6.2,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(498, 168, 61, 22),
        text: 'درجة السؤال',
        fontSize: 5.8,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(498, 191, 61, 21),
        text: 'الدرجة المستحقة',
        fontSize: 5.6,
        alignment: TextAlign.center,
      ),

      // Instruction strip.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(35, 215, 62, 25),
        text: 'الدرجة',
        fontSize: 7.2,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(98, 215, 400, 25),
        text: settings.instruction,
        fontSize: 8,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
        maxLines: 2,
        minimumFontSize: 6.2,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(499, 215, 60, 25),
        text: 'السؤال',
        fontSize: 7.2,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
      ),

      // Footer cells.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 779, 166, 29),
        text: 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
        fontSize: 6.4,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(205, 779, 190, 29),
        text: _footerMessage,
        fontSize: 6.4,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(397, 779, 162, 29),
        text: 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
        fontSize: 6.4,
        alignment: TextAlign.center,
      ),
    ];
  }

  void _paintSlot(Canvas canvas, _TemplateTextSlot slot) {
    if (slot.text.trim().isEmpty || slot.rect.isEmpty) return;

    var fontSize = slot.fontSize;
    TextPainter makePainter() => TextPainter(
      text: TextSpan(
        text: slot.text,
        style: TextStyle(
          color: slot.color,
          fontSize: fontSize,
          fontWeight: slot.weight,
          height: 1.12,
        ),
      ),
      textDirection: TextDirection.rtl,
      textAlign: slot.alignment,
      maxLines: slot.maxLines,
      ellipsis: null,
    )..layout(maxWidth: slot.rect.width - 4);

    var painter = makePainter();
    while ((painter.didExceedMaxLines || painter.height > slot.rect.height) &&
        fontSize > slot.minimumFontSize) {
      fontSize = (fontSize - 0.25).clamp(slot.minimumFontSize, slot.fontSize).toDouble();
      painter = makePainter();
    }

    canvas.save();
    canvas.clipRect(slot.rect);
    final dx = slot.alignment == TextAlign.center
        ? (slot.rect.width - painter.width) / 2
        : 2.0;
    painter.paint(
      canvas,
      Offset(
        slot.rect.left + dx,
        slot.rect.top + (slot.rect.height - painter.height) / 2,
      ),
    );
    canvas.restore();
  }

  void _drawLine(Canvas canvas, Offset a, Offset b, Paint paint) {
    canvas.drawLine(a, b, paint);
  }

  void _drawRect(Canvas canvas, Rect rect, Paint paint) {
    canvas.drawRect(rect, paint);
  }

  /// Rebuilds the printed paper structure with vector geometry; no full-page
  /// raster artwork is used as a background.
  void _paintPaperStructure(Canvas canvas) {
    final border = Paint()
      ..color = const Color(0xFF171717)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.15;
    final thin = Paint()
      ..color = const Color(0xFF292929)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.75;
    final headerFill = Paint()..color = const Color(0xFFF8F8F8);

    // Page outline and institutional/header panels.
    _drawRect(canvas, const Rect.fromLTWH(18, 16, 559, 810), border);
    _drawRect(canvas, const Rect.fromLTWH(27, 20, 184, 96), thin);
    _drawRect(canvas, const Rect.fromLTWH(384, 20, 176, 96), thin);
    _drawRect(canvas, const Rect.fromLTWH(217, 20, 157, 96), thin);
    _drawRect(canvas, const Rect.fromLTWH(27, 20, 184, 18), headerFill);
    _drawRect(canvas, const Rect.fromLTWH(384, 20, 176, 18), headerFill);
    _drawRect(canvas, const Rect.fromLTWH(217, 20, 157, 18), headerFill);
    _drawLine(canvas, const Offset(27, 38), const Offset(211, 38), thin);
    _drawLine(canvas, const Offset(384, 38), const Offset(560, 38), thin);
    _drawLine(canvas, const Offset(217, 38), const Offset(374, 38), thin);

    // Student identification and grading grid.
    _drawRect(canvas, const Rect.fromLTWH(27, 121, 533, 91), border);
    _drawLine(canvas, const Offset(27, 143), const Offset(560, 143), thin);
    _drawLine(canvas, const Offset(27, 166), const Offset(560, 166), thin);
    _drawLine(canvas, const Offset(27, 189), const Offset(560, 189), thin);
    for (final x in [97.0, 153.0, 211.0, 269.0, 326.0, 384.0, 441.0, 498.0]) {
      _drawLine(canvas, Offset(x, 143), Offset(x, 212), thin);
    }

    // Instruction row and question/marks columns.
    _drawRect(canvas, const Rect.fromLTWH(27, 215, 533, 27), border);
    _drawLine(canvas, const Offset(97, 215), const Offset(97, 242), thin);
    _drawLine(canvas, const Offset(498, 215), const Offset(498, 242), thin);

    // Main question area, kept independent of the number of questions.
    _drawRect(canvas, const Rect.fromLTWH(27, 246, 533, 520), border);
    _drawLine(canvas, const Offset(35, 246), const Offset(35, 766), thin);
    _drawLine(canvas, const Offset(552, 246), const Offset(552, 766), thin);

    // Footer is split into three independently aligned cells.
    _drawRect(canvas, const Rect.fromLTWH(27, 773, 533, 42), border);
    _drawLine(canvas, const Offset(202, 773), const Offset(202, 815), thin);
    _drawLine(canvas, const Offset(397, 773), const Offset(397, 815), thin);
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 595, size.height / 842);
    _paintPaperStructure(canvas);
    for (final slot in _buildSlots()) {
      _paintSlot(canvas, slot);
    }
    _paintQuestionSeparators(canvas);
    canvas.restore();
  }

  void _paintQuestionSeparators(Canvas canvas) {
    final questions = page.elements
        .where((element) => element.type == 'question')
        .toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    final paint = Paint()
      ..color = const Color(0xFF21152A)
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.square;
    for (var index = 0; index < questions.length - 1; index++) {
      final current = questions[index];
      final next = questions[index + 1];
      final bottom = current.y + current.height;
      final gap = next.y - bottom;
      final y = gap > 8 ? bottom + gap / 2 : next.y - 3;
      if (y > current.y && y < next.y + next.height) {
        canvas.drawLine(Offset(49, y), Offset(546, y), paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TemplateTextLayer oldDelegate) =>
      oldDelegate.settings != settings ||
      oldDelegate.subject != subject ||
      oldDelegate.pageNumber != pageNumber ||
      oldDelegate.totalPages != totalPages ||
      oldDelegate.page != page;
}
