import 'dart:io';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';

/// The official A4 artwork is the fixed background. Only variable text and
/// the optional school logo are painted above it.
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
        Image.asset('assets/images/official_exam_template.jpg', fit: BoxFit.fill),
        Semantics(
          container: true,
          label: [
            ...settings.headerLines,
            settings.gradeLabel, settings.subjectLabel, settings.dateLabel,
            'اسم الطالب', settings.examTitle, settings.semester,
            settings.academicYear, settings.instruction, settings.examTime,
            'مدير المدرسة: ${settings.managerName}',
            'معلم المادة: ${settings.teacherName}',
            pageNumber < totalPages
                ? 'للأسئلة بقية في الورقة التالية'
                : 'مع تمنياتنا لكم بالتوفيق والنجاح',
            subject,
            ...page.elements.where((e) => e.type == 'question').map((e) => e.content),
            'صفحة $pageNumber من $totalPages',
            if (settings.logoPath != null) 'شعار مخصص',
          ].whereType<String>().where((v) => v.trim().isNotEmpty).join('، '),
          child: CustomPaint(
            painter: _ExamPaperTextPainter(settings, subject, page, pageNumber, totalPages),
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

class _ExamPaperTextPainter extends CustomPainter {
  const _ExamPaperTextPainter(this.settings, this.subject, this.page, this.pageNumber, this.totalPages);

  final ExamSheetSettings settings;
  final String subject;
  final ExamPage page;
  final int pageNumber;
  final int totalPages;

  static const ink = Color(0xFF21152A);
  static const headerInk = Color(0xFF30245E);
  static const titleGreen = Color(0xFF39804A);

  String get _footerMessage => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  void label(Canvas c, String value, Rect r, {
    double size = 8,
    Color color = ink,
    TextAlign align = TextAlign.right,
    FontWeight weight = FontWeight.w600,
    int maxLines = 2,
    bool vertical = false,
    bool fitToBounds = false,
  }) {
    if (value.trim().isEmpty || r.width <= 0 || r.height <= 0) return;
    var effectiveSize = size;
    TextPainter createPainter() => TextPainter(
      text: TextSpan(text: value, style: TextStyle(
        color: color, fontSize: effectiveSize, fontWeight: weight, height: 1.12,
      )),
      textDirection: TextDirection.rtl,
      textAlign: align,
      maxLines: vertical ? 1 : maxLines,
      ellipsis: fitToBounds ? null : '…',
    )..layout(maxWidth: vertical ? r.height : r.width);
    var tp = createPainter();
    while (fitToBounds && effectiveSize > 5.2 &&
        (tp.didExceedMaxLines || tp.height > r.height)) {
      effectiveSize -= 0.3;
      tp = createPainter();
    }
    c.save();
    c.clipRect(r);
    if (vertical) {
      c.translate(r.left, r.bottom);
      c.rotate(-math.pi / 2);
      tp.paint(c, Offset((r.height - tp.width) / 2, (r.width - tp.height) / 2));
    } else {
      final dx = align == TextAlign.center ? (r.width - tp.width) / 2 : 3.0;
      tp.paint(c, Offset(r.left + dx, r.top + (r.height - tp.height) / 2));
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

    final headers = settings.headerLines.isEmpty
        ? const ['الجمهورية اليمنية', 'وزارة التربية والتعليم',
            'مكتب التربية والتعليم محافظة شبوة',
            'إدارة التربية والتعليم مديرية الروضة',
            'مدرسة الحذل للتعليم الأساسي']
        : settings.headerLines;
    // The Yemen Republic calligraphy is already printed in the background artwork.
    // Paint only the four editable institutional lines beneath it to avoid duplication.
    for (var i = 1; i < 5; i++) {
      label(c, i < headers.length ? headers[i] : '',
        Rect.fromLTWH(402, 48 + (i - 1) * 14, 171, 13),
        size: i == 4 ? 7.8 : 7.2,
        color: headerInk,
        maxLines: 1,
        fitToBounds: true);
    }

    label(c, settings.examTitle.isEmpty ? 'امتحان نهاية الفصل الدراسي' : settings.examTitle,
      const Rect.fromLTWH(211, 77, 175, 21),
      size: 8.8, color: titleGreen, align: TextAlign.center, weight: FontWeight.w800);
    label(c, settings.academicYear.trim().isEmpty ? '' : 'العام الدراسي: ${settings.academicYear}',
      const Rect.fromLTWH(211, 99, 175, 14),
      size: 7.2, color: headerInk, align: TextAlign.center, maxLines: 1);
    label(c, settings.gradeLabel,
      const Rect.fromLTWH(22, 22, 169, 16), size: 7.5, color: headerInk, maxLines: 1);
    label(c, subject.trim().isEmpty ? settings.subjectLabel : '${settings.subjectLabel} $subject',
      const Rect.fromLTWH(22, 40, 169, 16), size: 7.5, color: headerInk, maxLines: 1);
    label(c, settings.semester.trim().isEmpty ? 'الفصل الدراسي:' : 'الفصل الدراسي: ${settings.semester}',
      const Rect.fromLTWH(22, 58, 169, 16), size: 7.5, color: headerInk, maxLines: 1);
    label(c, settings.dateLabel,
      const Rect.fromLTWH(22, 76, 169, 16), size: 7.5, color: headerInk, maxLines: 1);
    label(c, settings.examTime.trim().isEmpty ? 'الزمن:' : 'الزمن: ${settings.examTime}',
      const Rect.fromLTWH(22, 94, 169, 16), size: 7.5, color: headerInk, maxLines: 1);
    // This label is part of the fixed official template, not an optional setting.
    label(c, settings.studentNameLabel.trim().isEmpty
        ? 'اسم الطالب'
        : settings.studentNameLabel.replaceAll(':', '').trim(),
      const Rect.fromLTWH(468, 121, 105, 16), size: 7.4, maxLines: 1, fitToBounds: true);

    // Dynamic grading labels are painted over the blank cells in the artwork.
    final questions = page.elements.where((e) => e.type == 'question').toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    final logicalQuestionCount = questions
        .map((question) => question.questionGroupId ?? question.id)
        .toSet().length;
    final count = logicalQuestionCount == 0 ? 3 : logicalQuestionCount;
    const grid = Rect.fromLTWH(16, 140, 563, 57);
    final columns = count + 2;
    final cw = grid.width / columns;
    final rh = grid.height / 3;
    for (var col = 0; col < columns; col++) {
      final x = grid.right - (col + 1) * cw;
      for (var row = 0; row < 3; row++) {
        var value = '';
        if (col == 0) {
          value = const ['السؤال', 'درجة السؤال', 'الدرجة المستحقة'][row];
        } else if (col == columns - 1) {
          value = row == 0 ? 'المجموع' : '';
        } else if (row == 0) {
          value = _questionOrdinal(col);
        }
        label(c, value, Rect.fromLTWH(x, grid.top + row * rh, cw, rh).deflate(1),
          size: cw < 48 ? 5.8 : 6.5,
          align: TextAlign.center,
          weight: row == 0 ? FontWeight.w800 : FontWeight.w600);
      }
    }

    label(c, 'الدرجة', const Rect.fromLTWH(16, 204, 78, 27),
      size: 7.5, align: TextAlign.center, weight: FontWeight.w800);
    label(c, 'السؤال', const Rect.fromLTWH(501, 204, 78, 27),
      size: 7.5, align: TextAlign.center, weight: FontWeight.w800);
    label(c, settings.instruction,
      const Rect.fromLTWH(96, 204, 403, 27),
      size: 8.2, align: TextAlign.center, weight: FontWeight.w800);

    // Thick horizontal separators visually divide consecutive question blocks.
    final separatorPaint = Paint()
      ..color = const Color(0xFF21152A)
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.square;
    for (var index = 0; index < questions.length - 1; index++) {
      final current = questions[index];
      final next = questions[index + 1];
      final currentBottom = current.y + current.height;
      final gap = next.y - currentBottom;
      final separatorY = gap > 8
          ? currentBottom + gap / 2
          : next.y - 3;
      if (separatorY > current.y && separatorY < next.y + next.height) {
        c.drawLine(Offset(49, separatorY), Offset(546, separatorY), separatorPaint);
      }
    }

    // Side rails follow each question element's actual vertical extent.
    // Their width remains fixed while their height expands or contracts with the question.
    final railFill = Paint()..color = const Color(0xFF91C3D8);
    final railStroke = Paint()..color = const Color(0xFF356F89)
      ..style = PaintingStyle.stroke..strokeWidth = 1.4;
    for (var index = 0; index < questions.length; index++) {
      final question = questions[index];
      final top = question.y.clamp(232.0, 758.0).toDouble();
      final bottom = (question.y + question.height).clamp(top, 758.0).toDouble();
      final railHeight = bottom - top;
      if (railHeight < 12) continue;
      final leftRail = RRect.fromRectAndRadius(
        Rect.fromLTWH(34, top, 20, railHeight), const Radius.circular(7));
      final rightRail = RRect.fromRectAndRadius(
        Rect.fromLTWH(541, top, 20, railHeight), const Radius.circular(7));
      c.drawRRect(leftRail, railFill);
      c.drawRRect(leftRail, railStroke);
      c.drawRRect(rightRail, railFill);
      c.drawRRect(rightRail, railStroke);
      label(c, 'الدرجة', leftRail.outerRect.deflate(2), size: 6.2,
        color: headerInk, align: TextAlign.center, vertical: true);
      label(c, 'السؤال ${_questionOrdinal(index + 1)}',
        rightRail.outerRect.deflate(2), size: 6.2,
        color: headerInk, align: TextAlign.center, vertical: true);
    }

    label(c, 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
      const Rect.fromLTWH(19, 785, 182, 32),
      size: 6.7, align: TextAlign.center);
    label(c, _footerMessage, const Rect.fromLTWH(207, 785, 197, 32),
      size: 6.8, align: TextAlign.center);
    label(c, 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
      const Rect.fromLTWH(410, 785, 166, 32),
      size: 6.7, align: TextAlign.center);

    c.restore();
  }

  @override
  bool shouldRepaint(covariant _ExamPaperTextPainter old) =>
      old.settings != settings || old.subject != subject || old.page != page ||
      old.pageNumber != pageNumber || old.totalPages != totalPages;
}
