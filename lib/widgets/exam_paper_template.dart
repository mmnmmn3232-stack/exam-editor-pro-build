import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';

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
            settings.studentNameLabel,
            settings.examTitle,
            settings.semester,
            settings.academicYear,
            settings.instruction,
            settings.examTime,
            'مدير المدرسة: ${settings.managerName}',
            'معلم المادة: ${settings.teacherName}',
            pageNumber < totalPages
                ? 'للأسئلة بقية في الورقة التالية'
                : 'مع تمنياتنا لكم بالتوفيق والنجاح',
            subject,
            ...page.elements.where((e) => e.type == 'question').map((e) => e.content),
            'صفحة $pageNumber من $totalPages',
            if (settings.logoPath != null) 'شعار مخصص',
          ].whereType<String>().where((value) => value.trim().isNotEmpty).join('، '),
          child: CustomPaint(
            painter: _ExamPaperPainter(settings, subject, page, pageNumber, totalPages),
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

class _ExamPaperPainter extends CustomPainter {
  const _ExamPaperPainter(this.settings, this.subject, this.page, this.pageNumber, this.totalPages);

  final ExamSheetSettings settings;
  final String subject;
  final ExamPage page;
  final int pageNumber;
  final int totalPages;

  static const purple = Color(0xFF71358A);
  static const lilac = Color(0xFFB58BC2);
  static const paleBlue = Color(0xFFE8F6FC);
  static const blue = Color(0xFF64B6DC);
  static const ink = Color(0xFF21152A);

  String get _footerMessage => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  void box(Canvas c, Rect r, {Color fill = Colors.white, Color stroke = purple, double sw = 1, double radius = 2}) {
    final rr = RRect.fromRectAndRadius(r, Radius.circular(radius));
    c.drawRRect(rr, Paint()..color = fill);
    c.drawRRect(rr, Paint()..color = stroke..style = PaintingStyle.stroke..strokeWidth = sw);
  }

  void label(Canvas c, String value, Rect r, {double size = 8, Color color = ink, TextAlign align = TextAlign.right, FontWeight weight = FontWeight.w600, int maxLines = 2, bool vertical = false}) {
    if (value.trim().isEmpty || r.width <= 0 || r.height <= 0) return;
    final painter = TextPainter(
      text: TextSpan(text: value, style: TextStyle(color: color, fontSize: size, fontWeight: weight, height: 1.12)),
      textDirection: TextDirection.rtl,
      textAlign: align,
      maxLines: vertical ? 1 : maxLines,
      ellipsis: '…',
    )..layout(maxWidth: vertical ? r.height : r.width);
    c.save();
    c.clipRect(r);
    if (vertical) {
      c.translate(r.left, r.bottom);
      c.rotate(-math.pi / 2);
      painter.paint(c, Offset((r.height - painter.width) / 2, (r.width - painter.height) / 2));
    } else {
      final dx = align == TextAlign.center ? (r.width - painter.width) / 2 : 3.0;
      painter.paint(c, Offset(r.left + dx, r.top + (r.height - painter.height) / 2));
    }
    c.restore();
  }

  String _questionOrdinal(int value) {
    const names = ['الأول', 'الثاني', 'الثالث', 'الرابع', 'الخامس', 'السادس', 'السابع', 'الثامن', 'التاسع', 'العاشر'];
    return value > 0 && value <= names.length ? names[value - 1] : value.toString();
  }

  @override
  void paint(Canvas c, Size size) {
    c.save();
    c.scale(size.width / 595, size.height / 842);

    // Double-line A4 frame.
    c.drawRect(const Rect.fromLTWH(5, 5, 585, 832), Paint()..color = purple..style = PaintingStyle.stroke..strokeWidth = 2.2);
    c.drawRect(const Rect.fromLTWH(10, 10, 575, 822), Paint()..color = purple..style = PaintingStyle.stroke..strokeWidth = 0.9);

    // Three-column institutional, title/logo, and academic header.
    const rightHeader = Rect.fromLTWH(397, 16, 181, 103);
    const centerHeader = Rect.fromLTWH(205, 16, 187, 103);
    const leftHeader = Rect.fromLTWH(17, 16, 181, 103);
    for (final rect in [rightHeader, centerHeader, leftHeader]) {
      box(c, rect, fill: const Color(0xFFFCFBFD), stroke: purple, sw: 1.15, radius: 2);
    }

    final headerLines = settings.headerLines.isEmpty
        ? const ['الجمهورية اليمنية', 'وزارة التربية والتعليم', 'مكتب التربية والتعليم محافظة / ........', 'إدارة التربية والتعليم مديرية / ........', 'مدارس / مدرسة: ........']
        : settings.headerLines;
    for (var i = 0; i < 5; i++) {
      final value = i < headerLines.length ? headerLines[i] : '';
      label(c, value, Rect.fromLTWH(402, 20 + i * 18, 171, 17), size: i == 0 ? 9.2 : 7.2, color: i == 0 ? Colors.black : const Color(0xFF30245E), maxLines: 1);
    }

    label(c, settings.examTitle.isEmpty ? 'امتحان نهاية الفصل الدراسي' : settings.examTitle,
      const Rect.fromLTWH(211, 77, 175, 21), size: 8.8, color: const Color(0xFF39804A), align: TextAlign.center, weight: FontWeight.w800, maxLines: 2);
    label(c, 'العام الدراسي: ${settings.academicYear}', const Rect.fromLTWH(211, 99, 175, 14),
      size: 7.2, color: const Color(0xFF30245E), align: TextAlign.center, maxLines: 1);

    label(c, '${settings.gradeLabel} ................', const Rect.fromLTWH(22, 22, 169, 16), size: 7.5, color: const Color(0xFF30245E), maxLines: 1);
    label(c, '${settings.subjectLabel} $subject', const Rect.fromLTWH(22, 40, 169, 16), size: 7.5, color: const Color(0xFF30245E), maxLines: 1);
    label(c, 'الفصل الدراسي: ${settings.semester}', const Rect.fromLTWH(22, 58, 169, 16), size: 7.5, color: const Color(0xFF30245E), maxLines: 1);
    label(c, '${settings.dateLabel} ................', const Rect.fromLTWH(22, 76, 169, 16), size: 7.5, color: const Color(0xFF30245E), maxLines: 1);
    label(c, 'الزمن: ${settings.examTime}', const Rect.fromLTWH(22, 94, 169, 16), size: 7.5, color: const Color(0xFF30245E), maxLines: 1);

    // Handwriting field: only the label is printed; the remaining rectangle is blank.
    const studentField = Rect.fromLTWH(16, 121, 563, 16);
    box(c, studentField, fill: Colors.white, stroke: lilac, sw: 0.8, radius: 2);
    label(c, settings.studentNameLabel, const Rect.fromLTWH(468, 121, 105, 16),
      size: 7.2, color: ink, align: TextAlign.right, maxLines: 1);

    // Three-row grading grid; question columns follow the actual question count.
    final questions = page.elements.where((element) => element.type == 'question').toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    final questionCount = questions.isEmpty ? 3 : questions.length;
    const grading = Rect.fromLTWH(16, 140, 563, 57);
    box(c, grading, stroke: purple, sw: 1.1);
    final columnCount = questionCount + 2;
    final columnWidth = grading.width / columnCount;
    final rowHeight = grading.height / 3;
    for (var column = 0; column < columnCount; column++) {
      final x = grading.right - (column + 1) * columnWidth;
      for (var row = 0; row < 3; row++) {
        final cell = Rect.fromLTWH(x, grading.top + row * rowHeight, columnWidth, rowHeight);
        box(c, cell, fill: row == 0 ? const Color(0xFFF5EFF8) : Colors.white, stroke: lilac, sw: 0.65, radius: 0);
        String value = '';
        if (column == 0) {
          value = const ['السؤال', 'درجة السؤال', 'الدرجة المستحقة'][row];
        } else if (column == columnCount - 1) {
          value = row == 0 ? 'المجموع' : '';
        } else if (row == 0) {
          value = _questionOrdinal(column);
        }
        label(c, value, cell.deflate(1), size: columnWidth < 48 ? 5.8 : 6.5, align: TextAlign.center, weight: row == 0 ? FontWeight.w800 : FontWeight.w600, maxLines: 2);
      }
    }

    // Three-cell instructions strip.
    const instructions = Rect.fromLTWH(16, 204, 563, 27);
    box(c, instructions, fill: const Color(0xFFF8F4FA), stroke: purple, sw: 1);
    final instructionRight = Rect.fromLTWH(16, 204, 78, 27);
    final instructionLeft = Rect.fromLTWH(501, 204, 78, 27);
    c.drawLine(const Offset(94, 204), const Offset(94, 231), Paint()..color = purple..strokeWidth = 0.8);
    c.drawLine(const Offset(501, 204), const Offset(501, 231), Paint()..color = purple..strokeWidth = 0.8);
    label(c, 'الدرجة', instructionRight, size: 7.5, align: TextAlign.center, weight: FontWeight.w800);
    // Keep the central instruction cell empty in the blank paper layout.
    // Its dimensions and borders remain ready for later editing.
    label(c, 'السؤال', instructionLeft, size: 7.5, align: TextAlign.center, weight: FontWeight.w800);

    // Blank question regions follow the reference sheet proportions:
    // one tall first-question block, two shorter blocks, then a reserved
    // writing area above the footer. Side rails remain empty.
    void blankQuestionBlock(double top, double height) {
      final area = Rect.fromLTWH(16, top, 563, height);
      box(c, area, stroke: purple, sw: 1.2, radius: 5);
      box(c, Rect.fromLTWH(18, top + 1, 24, height - 2),
          fill: paleBlue, stroke: blue, sw: 0.8, radius: 7);
      box(c, Rect.fromLTWH(553, top + 1, 24, height - 2),
          fill: paleBlue, stroke: blue, sw: 0.8, radius: 7);
      // Wide central answer space intentionally contains no printed content.
      box(c, Rect.fromLTWH(43, top + 2, 509, height - 4),
          fill: Colors.white, stroke: lilac, sw: 0.65, radius: 2);
    }

    // First section: ten empty question rows, preserving the narrow
    // number and mark columns visible in the supplied reference.
    box(c, const Rect.fromLTWH(16, 238, 563, 340),
        fill: Colors.white, stroke: purple, sw: 1.2, radius: 5);
    box(c, const Rect.fromLTWH(18, 239, 24, 338),
        fill: paleBlue, stroke: blue, sw: 0.8, radius: 7);
    box(c, const Rect.fromLTWH(553, 239, 24, 338),
        fill: paleBlue, stroke: blue, sw: 0.8, radius: 7);
    const firstTop = 238.0;
    const firstHeights = <double>[22, 22, 22, 22, 47, 47, 22, 47, 47, 22];
    var rowTop = firstTop;
    for (final rowHeight in firstHeights) {
      final row = Rect.fromLTWH(43, rowTop, 509, rowHeight);
      box(c, row, fill: Colors.white, stroke: lilac, sw: 0.65, radius: 2);
      c.drawLine(Offset(495, rowTop), Offset(495, rowTop + rowHeight),
          Paint()..color = purple..strokeWidth = 0.7);
      c.drawLine(Offset(535, rowTop), Offset(535, rowTop + rowHeight),
          Paint()..color = purple..strokeWidth = 0.7);
      rowTop += rowHeight;
    }

    // Second question: one blank panel with two separated work areas.
    blankQuestionBlock(581, 79);
    c.drawLine(const Offset(297.5, 583), const Offset(297.5, 658),
        Paint()..color = lilac..strokeWidth = 0.7);

    // Third question: one blank panel with three separated work areas.
    blankQuestionBlock(666, 75);
    c.drawLine(const Offset(203, 668), const Offset(203, 739),
        Paint()..color = lilac..strokeWidth = 0.7);
    c.drawLine(const Offset(392, 668), const Offset(392, 739),
        Paint()..color = lilac..strokeWidth = 0.7);

    // Empty continuation/writing area shown between the question blocks and footer.
    box(c, const Rect.fromLTWH(16, 746, 563, 32),
        fill: Colors.white, stroke: purple, sw: 0.9, radius: 2);

    // Footer: fixed role labels, editable names, and page-aware center message.
    c.drawLine(const Offset(16, 780), const Offset(579, 780), Paint()..color = purple..strokeWidth = 1.0);
    const footer = Rect.fromLTWH(16, 782, 563, 38);
    box(c, footer, fill: const Color(0xFFFCFBFD), stroke: purple, sw: 0.9, radius: 2);
    const managerCell = Rect.fromLTWH(16, 782, 188, 38);
    const messageCell = Rect.fromLTWH(204, 782, 203, 38);
    const teacherCell = Rect.fromLTWH(407, 782, 172, 38);
    c.drawLine(const Offset(204, 782), const Offset(204, 820), Paint()..color = purple..strokeWidth = 0.8);
    c.drawLine(const Offset(407, 782), const Offset(407, 820), Paint()..color = purple..strokeWidth = 0.8);
    label(c, 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
      managerCell.deflate(3), size: 6.7, align: TextAlign.center, color: ink, maxLines: 2);
    label(c, _footerMessage, messageCell.deflate(3),
      size: 6.8, align: TextAlign.center, color: ink, maxLines: 2);
    label(c, 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
      teacherCell.deflate(3), size: 6.7, align: TextAlign.center, color: ink, maxLines: 2);

    c.restore();
  }

  @override
  bool shouldRepaint(covariant _ExamPaperPainter old) =>
      old.settings != settings || old.subject != subject || old.page != page ||
      old.pageNumber != pageNumber || old.totalPages != totalPages;
}
