import 'dart:io';

import 'package:material_ui/material_ui.dart';
import '../models/exam_document.dart';
import 'exam_grade_grid.dart';

/// A4 exam sheet using the supplied artwork as a fixed background.
/// Text and question content are rendered as independent foreground layers.
class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({
    super.key,
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
    this.page = const ExamPage(),
    this.isEnglish = false,
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;
  final bool isEnglish;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/official_exam_template_v2.png',
            fit: BoxFit.fill,
            errorBuilder: (_, __, ___) => const SizedBox.expand(),
          ),
        ),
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
            'مدير المدرسة: ${settings.managerName}',
            'معلم المادة: ${settings.teacherName}',
            pageNumber < totalPages
                ? 'للأسئلة بقية في الورقة التالية'
                : 'مع تمنياتنا لكم بالتوفيق والنجاح',
            subject,
            'صفحة $pageNumber من $totalPages',
            ...page.elements
                .where((element) => element.type == 'question')
                .expand((element) => [
                      element.content,
                      element.sideLabelRight,
                      element.sideLabelLeft,
                    ]),
          ].where((value) => value.trim().isNotEmpty).join('، '),
          child: CustomPaint(
            painter: _TemplateTextLayer(
              settings: settings,
              subject: subject,
              pageNumber: pageNumber,
              totalPages: totalPages,
              page: page,
              isEnglish: isEnglish,
            ),
          ),
        ),
        Positioned(
          left: constraints.maxWidth * 237.5 / 595,
          top: constraints.maxHeight * 7 / 842,
          width: constraints.maxWidth * 120 / 595,
          height: constraints.maxHeight * 84 / 842,
          child: _buildLogo(),
        ),
      ],
    ),
  );

  Widget _buildLogo() {
    final path = settings.logoPath;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      return Image.file(
        File(path),
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => _buildDefaultLogo(),
      );
    }
    return _buildDefaultLogo();
  }

  Widget _buildDefaultLogo() => Image.asset(
    'assets/images/school_logoV2.jpg',
    fit: BoxFit.contain,
    errorBuilder: (_, __, ___) => const SizedBox.shrink(),
  );
}

/// A single text slot in the original artwork's A4 coordinate system.
class _TemplateTextSlot {
  const _TemplateTextSlot({
    required this.rect,
    required this.text,
    this.fontSize = 9.5,
    this.color = const Color(0xFF21152A),
    this.alignment = TextAlign.right,
    this.weight = FontWeight.w600,
    this.maxLines = 1,
    this.minimumFontSize = 7.2,
    this.textDirection = TextDirection.rtl,
  });

  final Rect rect;
  final String text;
  final double fontSize;
  final Color color;
  final TextAlign alignment;
  final FontWeight weight;
  final int maxLines;
  final double minimumFontSize;
  final TextDirection textDirection;
}

class _TemplateTextLayer extends CustomPainter {
  const _TemplateTextLayer({
    required this.settings,
    required this.subject,
    required this.pageNumber,
    required this.totalPages,
    required this.page,
    required this.isEnglish,
  });

  final ExamSheetSettings settings;
  final String subject;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;
  final bool isEnglish;

  static const _ink = Color(0xFF30245E);

  String get _footerMessage => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  List<_TemplateTextSlot> _buildSlots() {
    final subjectValue = subject.trim();
    final subjectLabel = settings.subjectLabel.trim();
    final bareSubjectLabel = subjectLabel
        .replaceAll(':', '')
        .replaceAll('：', '')
        .trim();
    final normalizedSubject = subjectValue == subjectLabel ||
            subjectValue == bareSubjectLabel
        ? ''
        : subjectLabel.isNotEmpty && subjectValue.startsWith(subjectLabel)
            ? subjectValue.substring(subjectLabel.length).trim()
            : subjectValue;
    final leftSubject = normalizedSubject.isEmpty
        ? settings.subjectLabel
        : '${settings.subjectLabel} $normalizedSubject';
    final examTitle = settings.examTitle.trim().contains('2027/2026')
        ? settings.examTitle.trim()
        : '${settings.examTitle.trim()} 2027/2026 م';
    final titlePainter = TextPainter(
      text: TextSpan(
        text: examTitle,
        style: const TextStyle(
          fontSize: 9.4,
          fontFamily: 'NotoKufiArabic',
          height: 1.12,
        ),
      ),
      textDirection: TextDirection.rtl,
      maxLines: 2,
    )..layout(maxWidth: 179); 
    final examTitleNeedsTwoLines = titlePainter.computeLineMetrics().length > 1;

    final headers = settings.headerLines.isEmpty
        ? const [
            'الجمهورية اليمنية',
            'وزارة التربية والتعليم',
            'مكتب التربية والتعليم محافظة شبوة',
            'إدارة التربية والتعليم مديرية الروضة',
            'مدرسة الحذل للتعليم الأساسي',
          ]
        : settings.headerLines;
    final gradeGridLabels = ExamGradeGridLayout.labelsForPage(
      pageNumber,
      isEnglish: isEnglish,
    );

    return [
      // Right institutional panel: keep all five official lines inside the
      // measured right header rectangle. The background artwork owns the box.
      for (var i = 0; i < 5; i++)
        _TemplateTextSlot(
          rect: Rect.fromLTWH(367, 39 + i * 19, 182, 17),
          text: i < headers.length ? headers[i] : '',
          fontSize: i == 4 ? 9.0 : 9.4,
          color: _ink,
          alignment: TextAlign.center,
          weight: FontWeight.w700,
          minimumFontSize: 7.4,
        ),

      // Left header panel: exam type, grade, subject, date, and duration.
      // All five fields stay within the measured left header rectangle.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 39, 183, 25),
        text: examTitle,
        fontSize: 9.4,
        color: _ink,
        maxLines: 2,
        minimumFontSize: 7.6,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 65, 183, 16),
        text: settings.gradeLabel,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 82, 183, 16),
        text: leftSubject,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 99, 183, 16),
        text: settings.dateLabel,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        if (!examTitleNeedsTwoLines)
        _TemplateTextSlot(
          rect: const Rect.fromLTWH(45, 116, 183, 16),
          text: settings.examTime.isEmpty
              ? 'الزمن:'
              : 'الزمن: ${settings.examTime}',
          fontSize: 9.2,
          color: _ink,
        ),

      // The first band below the header is reserved for the student's name.
      // Show its label on the appropriate side, only on page one; the writing
      // area itself remains blank for the student to fill by hand.
      if (pageNumber == 1)
        _TemplateTextSlot(
          rect: const Rect.fromLTWH(43.710, 144.171, 507.580, 23.023),
          text: isEnglish ? 'Student Name:' : settings.studentNameLabel,
          fontSize: 9.5,
          alignment: isEnglish ? TextAlign.left : TextAlign.right,
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          weight: FontWeight.w800,
        ),

      // The second rectangle below the score grid is the three-part
      // instruction strip. Only its center carries text; both side fields
      // remain completely blank for handwritten question/grade notes.
      _TemplateTextSlot(
        rect: const Rect.fromLTRB(104.904, 238.457, 490.096, 262.577),
        text: settings.instruction,
        fontSize: 9.5,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
        maxLines: 2,
        minimumFontSize: 8.0,
      ),

      // The 9 x 3 score grid. Logical cell order is RTL, row by row.
      for (var index = 0; index < 27; index++)
        if (gradeGridLabels[index].isNotEmpty)
          _TemplateTextSlot(
            rect: ExamGradeGridLayout.cellRect(index),
            text: gradeGridLabels[index],
            fontSize: 8.2,
            color: _ink,
            alignment: TextAlign.center,
            weight: FontWeight.w800,
            minimumFontSize: 6.0,
            textDirection: TextDirection.rtl,
          ),

      // Footer cells.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 779, 166, 29),
        text: 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
        fontSize: 10.2,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(205, 779, 190, 29),
        text: _footerMessage,
        fontSize: 8.0,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(397, 779, 162, 29),
        text: 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
        fontSize: 8.0,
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
          fontFamily: 'NotoKufiArabic',
          height: 1.12,
        ),
      ),
      textDirection: slot.textDirection,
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
        : slot.alignment == TextAlign.right
            ? slot.rect.width - painter.width - 2.0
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

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 595, size.height / 842);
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
    // Match the prominent outer frame weight while keeping all separator
    // coordinates and the fixed template artwork unchanged.
    final paint = Paint()
      ..color = const Color(0xFF9B1DBE)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.square;
    for (var index = 0; index < questions.length - 1; index++) {
      final current = questions[index];
      final next = questions[index + 1];
      final bottom = current.y + current.height;
      final gap = next.y - bottom;
      final y = gap > 8 ? bottom + gap / 2 : next.y - 3;
      if (y > current.y && y < next.y + next.height) {
        // Join the horizontal question separator to the fixed outer frame.
        // The side rules are drawn by QuestionSidePanelsPainter and meet this
        // line at x=70 and x=522. Capsule geometry remains untouched.
        // Match the measured inner edges of the template's outer frame.
        // Shared calibrated bounds keep separators flush with the frame,
        // student-name band, and score-grid outer edges.
        const frameLeft = 43.710;
        const frameRight = 551.290;
        canvas.drawLine(
          Offset(frameLeft, y),
          Offset(frameRight, y),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TemplateTextLayer oldDelegate) =>
      oldDelegate.settings != settings ||
      oldDelegate.subject != subject ||
      oldDelegate.pageNumber != pageNumber ||
      oldDelegate.totalPages != totalPages ||
      oldDelegate.page != page ||
      oldDelegate.isEnglish != isEnglish;
}
), '').trim();
    final normalizedSubject = subjectLabel.isEmpty ||
            subjectValue == bareSubjectLabel
        ? ''
        : subjectValue.replaceFirst(
            RegExp('^${RegExp.escape(subjectLabel)}\\s*'),
          ).trim();
    final leftSubject = normalizedSubject.isEmpty
        ? settings.subjectLabel
        : '${settings.subjectLabel} $normalizedSubject';
    final examTitle = settings.examTitle.trim().contains('2027/2026')
        ? settings.examTitle.trim()
        : '${settings.examTitle.trim()} 2027/2026 م';
    final titlePainter = TextPainter(
      text: TextSpan(
        text: examTitle,
        style: const TextStyle(
          fontSize: 9.4,
          fontFamily: 'NotoKufiArabic',
          height: 1.12,
        ),
      ),
      textDirection: TextDirection.rtl,
      maxLines: 2,
    )..layout(maxWidth: 179); 
    final examTitleNeedsTwoLines = titlePainter.computeLineMetrics().length > 1;

    final headers = settings.headerLines.isEmpty
        ? const [
            'الجمهورية اليمنية',
            'وزارة التربية والتعليم',
            'مكتب التربية والتعليم محافظة شبوة',
            'إدارة التربية والتعليم مديرية الروضة',
            'مدرسة الحذل للتعليم الأساسي',
          ]
        : settings.headerLines;
    final gradeGridLabels = ExamGradeGridLayout.labelsForPage(
      pageNumber,
      isEnglish: isEnglish,
    );

    return [
      // Right institutional panel: keep all five official lines inside the
      // measured right header rectangle. The background artwork owns the box.
      for (var i = 0; i < 5; i++)
        _TemplateTextSlot(
          rect: Rect.fromLTWH(367, 39 + i * 19, 182, 17),
          text: i < headers.length ? headers[i] : '',
          fontSize: i == 4 ? 9.0 : 9.4,
          color: _ink,
          alignment: TextAlign.center,
          weight: FontWeight.w700,
          minimumFontSize: 7.4,
        ),

      // Left header panel: exam type, grade, subject, date, and duration.
      // All five fields stay within the measured left header rectangle.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 39, 183, 25),
        text: examTitle,
        fontSize: 9.4,
        color: _ink,
        maxLines: 2,
        minimumFontSize: 7.6,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 65, 183, 16),
        text: settings.gradeLabel,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 82, 183, 16),
        text: leftSubject,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(45, 99, 183, 16),
        text: settings.dateLabel,
        fontSize: 9.2,
        color: _ink,
      ),
      _TemplateTextSlot(
        if (!examTitleNeedsTwoLines)
        _TemplateTextSlot(
          rect: const Rect.fromLTWH(45, 116, 183, 16),
          text: settings.examTime.isEmpty
              ? 'الزمن:'
              : 'الزمن: ${settings.examTime}',
          fontSize: 9.2,
          color: _ink,
        ),

      // The first band below the header is reserved for the student's name.
      // Show its label on the appropriate side, only on page one; the writing
      // area itself remains blank for the student to fill by hand.
      if (pageNumber == 1)
        _TemplateTextSlot(
          rect: const Rect.fromLTWH(43.710, 144.171, 507.580, 23.023),
          text: isEnglish ? 'Student Name:' : settings.studentNameLabel,
          fontSize: 9.5,
          alignment: isEnglish ? TextAlign.left : TextAlign.right,
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          weight: FontWeight.w800,
        ),

      // The second rectangle below the score grid is the three-part
      // instruction strip. Only its center carries text; both side fields
      // remain completely blank for handwritten question/grade notes.
      _TemplateTextSlot(
        rect: const Rect.fromLTRB(104.904, 238.457, 490.096, 262.577),
        text: settings.instruction,
        fontSize: 9.5,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
        maxLines: 2,
        minimumFontSize: 8.0,
      ),

      // The 9 x 3 score grid. Logical cell order is RTL, row by row.
      for (var index = 0; index < 27; index++)
        if (gradeGridLabels[index].isNotEmpty)
          _TemplateTextSlot(
            rect: ExamGradeGridLayout.cellRect(index),
            text: gradeGridLabels[index],
            fontSize: 8.2,
            color: _ink,
            alignment: TextAlign.center,
            weight: FontWeight.w800,
            minimumFontSize: 6.0,
            textDirection: TextDirection.rtl,
          ),

      // Footer cells.
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(36, 779, 166, 29),
        text: 'مدير المدرسة: ${settings.managerName.isEmpty ? '................' : settings.managerName}',
        fontSize: 10.2,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(205, 779, 190, 29),
        text: _footerMessage,
        fontSize: 8.0,
        alignment: TextAlign.center,
      ),
      _TemplateTextSlot(
        rect: const Rect.fromLTWH(397, 779, 162, 29),
        text: 'معلم المادة: ${settings.teacherName.isEmpty ? '................' : settings.teacherName}',
        fontSize: 8.0,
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
          fontFamily: 'NotoKufiArabic',
          height: 1.12,
        ),
      ),
      textDirection: slot.textDirection,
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
        : slot.alignment == TextAlign.right
            ? slot.rect.width - painter.width - 2.0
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

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 595, size.height / 842);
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
    // Match the prominent outer frame weight while keeping all separator
    // coordinates and the fixed template artwork unchanged.
    final paint = Paint()
      ..color = const Color(0xFF9B1DBE)
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.square;
    for (var index = 0; index < questions.length - 1; index++) {
      final current = questions[index];
      final next = questions[index + 1];
      final bottom = current.y + current.height;
      final gap = next.y - bottom;
      final y = gap > 8 ? bottom + gap / 2 : next.y - 3;
      if (y > current.y && y < next.y + next.height) {
        // Join the horizontal question separator to the fixed outer frame.
        // The side rules are drawn by QuestionSidePanelsPainter and meet this
        // line at x=70 and x=522. Capsule geometry remains untouched.
        // Match the measured inner edges of the template's outer frame.
        // Shared calibrated bounds keep separators flush with the frame,
        // student-name band, and score-grid outer edges.
        const frameLeft = 43.710;
        const frameRight = 551.290;
        canvas.drawLine(
          Offset(frameLeft, y),
          Offset(frameRight, y),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _TemplateTextLayer oldDelegate) =>
      oldDelegate.settings != settings ||
      oldDelegate.subject != subject ||
      oldDelegate.pageNumber != pageNumber ||
      oldDelegate.totalPages != totalPages ||
      oldDelegate.page != page ||
      oldDelegate.isEnglish != isEnglish;
}
