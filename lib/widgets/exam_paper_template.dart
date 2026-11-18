import 'dart:io';
import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';

/// A4 exam sheet with the approved artwork behind the existing editable layers.
class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({super.key, required this.settings, required this.subject,
    required this.pageNumber, required this.totalPages, this.page = const ExamPage()});
  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;

  String get _footerMessage => pageNumber < totalPages
    ? 'للأسئلة بقية في الورقة التالية' : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (context, constraints) => Stack(
    fit: StackFit.expand,
    children: [
      Positioned.fill(child: Image.asset('assets/images/official_exam_template_v3.png', fit: BoxFit.fill)),
      Semantics(container: true, label: [
        ...settings.headerLines, settings.gradeLabel, settings.subjectLabel,
        settings.dateLabel, settings.examTitle, settings.semester, settings.academicYear,
        settings.instruction, settings.examTime, subject,
        'صفحة $pageNumber من $totalPages',
        _footerMessage,
        'مدير المدرسة: ${settings.managerName}',
        'معلم المادة: ${settings.teacherName}',
        ...page.elements.where((e) => e.type == 'question').map((e) => e.content),
      ].where((v) => v.trim().isNotEmpty).join('، '),
      child: CustomPaint(painter: _TemplateTextLayer(settings: settings, subject: subject,
        pageNumber: pageNumber, totalPages: totalPages, page: page))),
      Positioned(left: constraints.maxWidth * 231 / 595, top: constraints.maxHeight * 35 / 842,
        width: constraints.maxWidth * 133 / 595, height: constraints.maxHeight * 105 / 842,
        child: _buildLogo()),
    ],
  ));

  Widget _buildLogo() {
    final path = settings.logoPath;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      return Image.file(File(path), fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _buildDefaultLogo());
    }
    return _buildDefaultLogo();
  }
  Widget _buildDefaultLogo() => Image.asset('assets/images/school_logo.jpg',
    fit: BoxFit.contain, errorBuilder: (_, __, ___) => const SizedBox.shrink());
}

class _TemplateTextSlot {
  const _TemplateTextSlot({required this.rect, required this.text, this.fontSize = 7.2,
    this.color = const Color(0xFF30245E), this.alignment = TextAlign.right,
    this.weight = FontWeight.w600});
  final Rect rect;
  final String text;
  final double fontSize;
  final Color color;
  final TextAlign alignment;
  final FontWeight weight;
  final int maxLines = 1;
  final double minimumFontSize = 5.2;
}

class _TemplateTextLayer extends CustomPainter {
  const _TemplateTextLayer({required this.settings, required this.subject,
    required this.pageNumber, required this.totalPages, required this.page});
  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;

  static const _deepPurple = Color(0xFF641080);
  static const _cyan = Color(0xFFDDF4FF);

  String get _footerMessage => pageNumber < totalPages
    ? 'للأسئلة بقية في الورقة التالية' : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  List<_TemplateTextSlot> _buildSlots() {
    final headers = settings.headerLines;
    final left = ['${settings.gradeLabel} ', '${settings.subjectLabel} ${subject.trim()}',
      'الفصل الدراسي: ${settings.semester}', settings.dateLabel, 'الزمن: ${settings.examTime}'];
    return [
      for (var i = 0; i < 5; i++)
        _TemplateTextSlot(rect: Rect.fromLTWH(43, 48 + i * 17, 164, 15),
          text: left[i], fontSize: 7.7, alignment: TextAlign.center, weight: FontWeight.w700),
      for (var i = 0; i < 5; i++)
        _TemplateTextSlot(rect: Rect.fromLTWH(389, 48 + i * 17, 164, 15),
          text: i < headers.length ? headers[i] : '', fontSize: i == 0 ? 9 : 7.4,
          alignment: TextAlign.center, weight: FontWeight.w700),
      _TemplateTextSlot(rect: const Rect.fromLTWH(40, 150, 515, 23),
        text: settings.examTitle, fontSize: 9.2, color: _deepPurple,
        alignment: TextAlign.center, weight: FontWeight.w800),
      _TemplateTextSlot(rect: const Rect.fromLTWH(113, 246, 369, 24),
        text: settings.instruction, fontSize: 8.4, alignment: TextAlign.center, weight: FontWeight.w800),
      _TemplateTextSlot(rect: const Rect.fromLTWH(40, 246, 58, 24), text: 'الدرجة',
        fontSize: 8, alignment: TextAlign.center, weight: FontWeight.w800),
      _TemplateTextSlot(rect: const Rect.fromLTWH(490, 246, 65, 24), text: 'السؤال',
        fontSize: 8, alignment: TextAlign.center, weight: FontWeight.w800),
      _TemplateTextSlot(rect: const Rect.fromLTWH(43, 795, 160, 20),
        text: 'مدير المدرسة: ${settings.managerName}', fontSize: 6.6,
        alignment: TextAlign.center, weight: FontWeight.w700),
      _TemplateTextSlot(rect: const Rect.fromLTWH(205, 795, 190, 20),
        text: _footerMessage, fontSize: 6.6,
        alignment: TextAlign.center, weight: FontWeight.w700),
      _TemplateTextSlot(rect: const Rect.fromLTWH(397, 795, 156, 20),
        text: 'معلم المادة: ${settings.teacherName}', fontSize: 6.6,
        alignment: TextAlign.center, weight: FontWeight.w700),
    ];
  }

  void _paintSlot(Canvas canvas, _TemplateTextSlot slot) {
    if (slot.text.trim().isEmpty || slot.rect.isEmpty) return;
    var fontSize = slot.fontSize;
    TextPainter makePainter() => TextPainter(
      text: TextSpan(text: slot.text, style: TextStyle(color: slot.color,
        fontSize: fontSize, fontWeight: slot.weight, height: 1.12)),
      textDirection: TextDirection.rtl, textAlign: slot.alignment, maxLines: slot.maxLines,
    )..layout(maxWidth: slot.rect.width - 4);
    var painter = makePainter();
    while ((painter.didExceedMaxLines || painter.height > slot.rect.height) &&
        fontSize > slot.minimumFontSize) {
      fontSize = (fontSize - .25).clamp(slot.minimumFontSize, slot.fontSize).toDouble();
      painter = makePainter();
    }
    canvas.save();
    canvas.clipRect(slot.rect);
    painter.paint(canvas, Offset(slot.rect.left +
      (slot.alignment == TextAlign.center ? (slot.rect.width - painter.width) / 2 : 2),
      slot.rect.top + (slot.rect.height - painter.height) / 2));
    canvas.restore();
  }

  void _roundRect(Canvas canvas, Rect rect, Paint paint, {double radius = 7}) =>
    canvas.drawRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)), paint);


  void _paintQuestionDecorations(Canvas canvas) {
    final questions = page.elements.where((e) => e.type == 'question').toList()
      ..sort((a, b) => a.y.compareTo(b.y));
    final separator = Paint()..color = _deepPurple..strokeWidth = 1.1;
    final railFill = Paint()..color = _cyan;
    final railStroke = Paint()..color = const Color(0xFF4D9DC5)
      ..style = PaintingStyle.stroke..strokeWidth = 1.1;
    for (var i = 0; i < questions.length; i++) {
      final q = questions[i];
      final top = q.y.clamp(274.0, 783.0).toDouble();
      final bottom = (q.y + q.height).clamp(top, 783.0).toDouble();
      if (bottom - top < 8) continue;
      if (q.sideLabelRight.isNotEmpty) {
        final rect = Rect.fromLTRB(44, top, 64, bottom);
        _roundRect(canvas, rect, railFill, radius: 9);
        _roundRect(canvas, rect, railStroke, radius: 9);
      }
      if (q.sideLabelLeft.isNotEmpty) {
        final rect = Rect.fromLTRB(531, top, 551, bottom);
        _roundRect(canvas, rect, railFill, radius: 9);
        _roundRect(canvas, rect, railStroke, radius: 9);
      }
      if (i < questions.length - 1) {
        final nextTop = questions[i + 1].y.clamp(274.0, 783.0).toDouble();
        final y = (bottom + nextTop) / 2;
        if (y > top && y < nextTop) canvas.drawLine(Offset(65, y), Offset(530, y), separator);
      }
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 595, size.height / 842);
    _paintQuestionDecorations(canvas);
    for (final slot in _buildSlots()) { _paintSlot(canvas, slot); }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _TemplateTextLayer oldDelegate) =>
    oldDelegate.settings != settings || oldDelegate.subject != subject ||
    oldDelegate.pageNumber != pageNumber || oldDelegate.totalPages != totalPages ||
    oldDelegate.page != page;
}
