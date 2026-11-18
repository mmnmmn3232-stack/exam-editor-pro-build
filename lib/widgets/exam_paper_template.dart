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
            settings.studentNameLabel, settings.examTitle, settings.semester,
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
          // The old editor placed its logo in the middle header cell.
          left: constraints.maxWidth * 270 / 595,
          top: constraints.maxHeight * 27 / 842,
          width: constraints.maxWidth * 55 / 595,
          height: constraints.maxHeight * 48 / 842,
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
  }) {
    if (value.trim().isEmpty || r.width <= 0 || r.height <= 0) return;
    final tp = TextPainter(
      text: TextSpan(text: value, style: TextStyle(
        color: color, fontSize: size, fontWeight: weight, height: 1.12,
      )),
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
            'مكتب التربية والتعليم محافظة / ........',
            'إدارة التربية والتعليم مديرية / ........',
            'مدارس / مدرسة: ........']
        : settings.headerLines;
    // "الجمهورية اليمنية" is already printed in the artwork's right header.
    final rightHeader = headers.isNotEmpty &&
            headers.first.trim() == 'الجمهورية اليمنية'
        ? headers.skip(1).toList()
        : headers;
    for (var i = 0; i < 4; i++) {
      label(c, i < rightHeader.length ? rightHeader[i] : '',
        Rect.fromLTWH(390, 30 + i * 19, 169, 17),
        size: 7.2, color: headerInk, maxLines: 1);
    }

    label(c, settings.examTitle.isEmpty ? 'امتحان نهاية الفصل الدراسي' : settings.examTitle,
      const Rect.fromLTWH(211, 77, 175, 21),
      size: 8.8, color: titleGreen, align: TextAlign.center, weight: FontWeight.w800);
    label(c, 'العام الدراسي: ${settings.academicYear}',
      const Rect.fromLTWH(211, 99, 175, 14),
      size: 7.2, color: headerInk, align: TextAlign.center, maxLines: 1);
    // Left header fields are fitted to the printed left-hand header cell.
    label(c, '${settings.gradeLabel} ................',
      const Rect.fromLTWH(36, 28, 163, 15), size: 7.2, color: headerInk, maxLines: 1);
    label(c, '${settings.subjectLabel} $subject',
      const Rect.fromLTWH(36, 45, 163, 15), size: 7.2, color: headerInk, maxLines: 1);
    label(c, 'الفصل الدراسي: ${settings.semester}',
      const Rect.fromLTWH(36, 62, 163, 15), size: 7.2, color: headerInk, maxLines: 1);
    label(c, '${settings.dateLabel} ................',
      const Rect.fromLTWH(36, 79, 163, 15), size: 7.2, color: headerInk, maxLines: 1);
    label(c, 'الزمن: ${settings.examTime}',
      const Rect.fromLTWH(36, 96, 163, 15), size: 7.2, color: headerInk, maxLines: 1);
    // The long horizontal box directly below the header is the student field.
    label(c, settings.studentNameLabel,
      const Rect.fromLTWH(466, 119, 92, 16), size: 7.2, maxLines: 1);

    // Dynamic grading labels are painted over the blank cells in the artwork.
    final questions = page.elements.where((e) => e.type == 'question').toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    // The artwork has a fixed 9-column, 3-row grading table.
    const grid = Rect.fromLTWH(35, 139, 525, 70);
    const columns = 9; // label + seven question columns + total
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
          size: 5.8, align: TextAlign.center,
          weight: row == 0 ? FontWeight.w800 : FontWeight.w600);
      }
    }

    // Legacy footer row: score on the left, instruction in the center,
    // and question label on the right.
    label(c, settings.scoreHeading, const Rect.fromLTWH(35, 210, 63, 23),
      size: 7.2, align: TextAlign.center, weight: FontWeight.w800);
    label(c, settings.instruction,
      const Rect.fromLTWH(99, 210, 397, 23),
      size: 7.0, align: TextAlign.center, maxLines: 1);
    label(c, settings.questionHeading, const Rect.fromLTWH(497, 210, 63, 23),
      size: 7.2, align: TextAlign.center, weight: FontWeight.w800);

    // Footer text is contained within the artwork's narrow bottom band.
    label(c, 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
      const Rect.fromLTWH(35, 752, 150, 24),
      size: 6.5, align: TextAlign.center, maxLines: 1);
    label(c, settings.closingText.trim().isEmpty ? _footerMessage : settings.closingText,
      const Rect.fromLTWH(188, 752, 218, 24),
      size: 6.5, align: TextAlign.center, maxLines: 1);
    label(c, 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
      const Rect.fromLTWH(409, 752, 151, 24),
      size: 6.5, align: TextAlign.center, maxLines: 1);

    c.restore();
  }

  @override
  bool shouldRepaint(covariant _ExamPaperTextPainter old) =>
      old.settings != settings || old.subject != subject || old.page != page ||
      old.pageNumber != pageNumber || old.totalPages != totalPages;
}
