import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart' as flutter;
import '../models/exam_document.dart';
import '../features/editor/question_side_panels.dart';
import 'exam_grade_grid.dart';
import '../diagnostics/image_lifecycle_probe.dart';

/// Build verification: duplicated trailing source removed.
/// A4 exam sheet using the supplied artwork as a fixed background.
/// Text and question content are rendered as independent foreground layers.
class ExamPaperTemplate extends StatelessWidget {
  const ExamPaperTemplate({
    super.key,
    required this.settings,
    required this.subject,
    this.grade = '',
    required this.pageNumber,
    required this.totalPages,
    this.page = const ExamPage(),
    this.allPages = const [],
    this.isEnglish = false,
    this.questionCount = 21,
  });

  final ExamSheetSettings settings;
  final String subject;
  final String grade;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;
  final List<ExamPage> allPages;
  final bool isEnglish;
  final int questionCount;

  @override
  Widget build(BuildContext context) {
    final lowerStripQuestionLabel = settings.lowerStripQuestionLabel;
    final lowerStripGradeLabel = settings.lowerStripGradeLabel;
    ImageLifecycleDiagnostics.event(
      'exam-template-build',
      'build page=$pageNumber importedPdf=${page.isImportedPdf} watermark=${settings.showWatermark} defaultLogo=${settings.showDefaultLogo} customLogo=${settings.logoPath != null} elements=${page.elements.length}',
    );
    return LayoutBuilder(
    builder: (context, constraints) => Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: ImageLifecycleProbe(
            label: 'exam-template:official_exam_template_v2.png:page=$pageNumber',
            child: flutter.Image.asset(
              'assets/images/official_exam_template_v2.png',
              fit: BoxFit.fill,
              frameBuilder: ImageLifecycleDiagnostics.frameBuilder(
                'exam-template:official_exam_template_v2.png:page=$pageNumber',
              ),
              errorBuilder: (context, error, stackTrace) {
                ImageLifecycleDiagnostics.imageError(
                  'exam-template:official_exam_template_v2.png:page=$pageNumber',
                  error,
                );
                return const SizedBox.expand();
              },
            ),
          ),
        ),
        if (settings.showWatermark)
          Positioned.fill(
            child: IgnorePointer(
              child: Center(
                child: Opacity(
                  opacity: settings.watermarkOpacity.clamp(0.0, 1.0).toDouble(),
                  child: SizedBox(
                    width: constraints.maxWidth *
                        settings.watermarkScale.clamp(120 / 595, 507.58 / 595).toDouble(),
                    height: constraints.maxHeight *
                        settings.watermarkScale.clamp(120 / 595, 507.58 / 595).toDouble(),
                    child: _buildLogoImage(label: 'exam-template:watermark-logo:page=$pageNumber'),
                  ),
                ),
              ),
            ),
          ),
        Semantics(
          container: true,
          label: [
            ...settings.headerLines,
            settings.gradeLabel,
            settings.subjectLabel,
            settings.effectiveDateLabel,
            settings.examTitle,
            settings.semester,
            settings.academicYear,
            settings.instruction.trim().isEmpty
                ? 'أجب مستعينًا بالله على جميع الأسئلة الآتية:'
                : settings.instruction,
            lowerStripQuestionLabel,
            lowerStripGradeLabel,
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
              grade: grade,
              pageNumber: pageNumber,
              totalPages: totalPages,
              page: page,
              allPages: allPages,
              isEnglish: isEnglish,
              questionCount: questionCount,
            ),
          ),
        ),
        // The watermark is a separate foreground image layer, sourced from
        // the exact same school-logo selection as the header logo. Keeping it
        // between the artwork and document content makes it visible without
        // baking it into the fixed template image.
        Positioned(
          left: constraints.maxWidth * 237.5 / 595,
          top: constraints.maxHeight * 42.5 / 842,
          width: constraints.maxWidth * 120 / 595,
          height: constraints.maxHeight * 84 / 842,
          child: _buildLogo(),
        ),
      ],
    ),
  );
  }

  /// Resolves the selected school logo once for both the header and watermark.
  /// A replacement/removal therefore affects both layers together.
  Widget _buildLogoImage({required String label}) {
    if (settings.showDefaultLogo) {
      return ImageLifecycleProbe(
        label: '$label:default-asset',
        child: flutter.Image.asset(
          'assets/images/school_logoV2.jpg',
          fit: BoxFit.contain,
          frameBuilder: ImageLifecycleDiagnostics.frameBuilder('$label:default-asset'),
          errorBuilder: (_, error, stackTrace) {
            ImageLifecycleDiagnostics.imageError('$label:default-asset', error);
            return const SizedBox.shrink();
          },
        ),
      );
    }
    final path = settings.logoPath;
    if (path != null && path.isNotEmpty && File(path).existsSync()) {
      return ImageLifecycleProbe(
        label: '$label:custom-file',
        child: flutter.Image.file(
          File(path),
          fit: BoxFit.contain,
          frameBuilder: ImageLifecycleDiagnostics.frameBuilder('$label:custom-file'),
          errorBuilder: (_, error, stackTrace) {
            ImageLifecycleDiagnostics.imageError('$label:custom-file', error);
            return const SizedBox.shrink();
          },
        ),
      );
    }
    ImageLifecycleDiagnostics.event('$label', 'no-logo-image pathExists=false');
    return const SizedBox.shrink();
  }

  Widget _buildLogo() =>
      _buildLogoImage(label: 'exam-template:header-logo:page=$pageNumber');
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
    this.textDirection,
  });

  final Rect rect;
  final String text;
  final double fontSize;
  final Color color;
  final TextAlign alignment;
  final FontWeight weight;
  final int maxLines;
  final double minimumFontSize;
  final TextDirection? textDirection;
}

class _TemplateTextLayer extends CustomPainter {
  const _TemplateTextLayer({
    required this.settings,
    required this.subject,
    required this.grade,
    required this.pageNumber,
    required this.totalPages,
    required this.page,
    required this.allPages,
    required this.isEnglish,
    required this.questionCount,
  });

  final ExamSheetSettings settings;
  final String subject;
  final String grade;
  final int pageNumber;
  final int totalPages;
  final ExamPage page;
  final List<ExamPage> allPages;
  final bool isEnglish;
  final int questionCount;

  static const _ink = Color(0xFF30245E);

  String get _footerMessage => pageNumber < totalPages
      ? 'للأسئلة بقية في الورقة التالية'
      : 'مع تمنياتنا لكم بالتوفيق والنجاح';

  /// Adds restrained Arabic kashida at valid joining boundaries.
  /// This expands the word horizontally without scaling or distorting glyphs.
  String _withKashida(String value, {int interval = 2}) {
    if (value.isEmpty) return value;
    const rightJoiningOnly = <int>{
      0x0621, 0x0622, 0x0623, 0x0624, 0x0625, 0x0627, 0x0629,
      0x062F, 0x0630, 0x0631, 0x0632, 0x0648, 0x0671,
      0x0672, 0x0673, 0x0675, 0x0676, 0x0677, 0x0688,
      0x0691, 0x0698, 0x06C0, 0x06C3, 0x06C4, 0x06C5,
      0x06C6, 0x06C7, 0x06C8, 0x06C9, 0x06CA, 0x06CB,
      0x06CD, 0x06CF, 0x06D2, 0x06D3,
    };
    bool isArabicLetter(int rune) =>
        (rune >= 0x0621 && rune <= 0x064A) ||
        (rune >= 0x066E && rune <= 0x06D3);
    final runes = value.runes.toList(growable: false);
    final result = StringBuffer();
    var eligibleCount = 0;
    for (var i = 0; i < runes.length; i++) {
      result.writeCharCode(runes[i]);
      if (i == runes.length - 1) continue;
      final current = runes[i];
      final next = runes[i + 1];
      if (isArabicLetter(current) &&
          isArabicLetter(next) &&
          !(current == 0x0621 && next == 0x0629) &&
          !rightJoiningOnly.contains(current)) {
        eligibleCount++;
        if (eligibleCount % interval == 0) result.write('\u0640');
      } else if (current == 0x0020) {
        eligibleCount = 0;
      }
    }
    return result.toString();
  }

  /// Adds kashida at valid Arabic joining boundaries until the text occupies
  /// the requested width. Glyph size and panel geometry remain unchanged.
  String _stretchArabicToWidth(
    String value, {
    required double targetWidth,
    required double fontSize,
  }) {
    if (value.trim().isEmpty) return value;
    const rightJoiningOnly = <int>{
      0x0621, 0x0622, 0x0623, 0x0624, 0x0625, 0x0627, 0x0629,
      0x062F, 0x0630, 0x0631, 0x0632, 0x0648, 0x0671,
      0x0672, 0x0673, 0x0675, 0x0676, 0x0677, 0x0688,
      0x0691, 0x0698, 0x06C0, 0x06C3, 0x06C4, 0x06C5,
      0x06C6, 0x06C7, 0x06C8, 0x06C9, 0x06CA, 0x06CB,
      0x06CD, 0x06CF, 0x06D2, 0x06D3,
    };
    bool isArabicLetter(int rune) =>
        (rune >= 0x0621 && rune <= 0x064A) ||
        (rune >= 0x066E && rune <= 0x06D3);
    final runes = value.runes.toList(growable: false);
    final joinPositions = <int>[
      for (var i = 0; i < runes.length - 1; i++)
        if (isArabicLetter(runes[i]) &&
            isArabicLetter(runes[i + 1]) &&
            !(runes[i] == 0x0621 && runes[i + 1] == 0x0629) &&
            !rightJoiningOnly.contains(runes[i]))
          i,
    ];
    if (joinPositions.isEmpty) return value;

    final additions = List<int>.filled(runes.length, 0);
    String compose() {
      final result = StringBuffer();
      for (var i = 0; i < runes.length; i++) {
        result.writeCharCode(runes[i]);
        for (var j = 0; j < additions[i]; j++) {
          result.write('\u0640');
        }
      }
      return result.toString();
    }

    double measure(String text) {
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w800,
            fontFamily: 'NotoKufiArabic',
          ),
        ),
        textDirection: TextDirection.rtl,
        maxLines: 1,
      )..layout(maxWidth: targetWidth * 2);
      return painter.width;
    }

    var result = value;
    var cursor = 0;
    // A hard cap prevents over-stretching very short labels.
    for (var attempt = 0; attempt < 48; attempt++) {
      if (measure(result) >= targetWidth * 0.88) break;
      additions[joinPositions[cursor % joinPositions.length]]++;
      cursor++;
      result = compose();
    }
    return result;
  }

  List<_TemplateTextSlot> _headerFieldSlots({
    required double top,
    required String rawText,
    required String defaultLabel,
    String fallbackValue = '',
    String? valueOverride,
  }) {
    final colonIndex = rawText.contains(':')
        ? rawText.indexOf(':')
        : rawText.indexOf('：');
    final label = colonIndex >= 0
        ? rawText.substring(0, colonIndex + 1).trim()
        : defaultLabel;
    final value = valueOverride ?? (colonIndex >= 0
        ? rawText.substring(colonIndex + 1).trim()
        : fallbackValue.trim());
    const panelLeft = 45.0;
    const halfWidth = 91.5;
    const rowHeight = 16.0;
    return [
      _TemplateTextSlot(
        rect: Rect.fromLTWH(panelLeft + halfWidth, top, halfWidth, rowHeight),
        text: _stretchArabicToWidth(label, targetWidth: halfWidth - 8, fontSize: 9.2),
        fontSize: 9.2,
        minimumFontSize: 7.2,
        alignment: TextAlign.right,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        rect: Rect.fromLTWH(panelLeft, top, halfWidth, rowHeight),
        text: _stretchArabicToWidth(value, targetWidth: halfWidth - 8, fontSize: 9.2),
        fontSize: 9.2,
        minimumFontSize: 7.2,
        alignment: TextAlign.right,
        weight: FontWeight.w700,
      ),
    ];
  }

  /// Builds the date row from independent visual elements.
  ///
  /// The numeric date is painted as one LTR run, while the Arabic Gregorian
  /// marker is painted in its own fixed RTL slot. This avoids asking the
  /// Unicode bidi algorithm to reorder slashes and Arabic text in one string.
  List<_TemplateTextSlot> _headerDateFieldSlots({
    required double top,
    required String rawText,
  }) {
    final colonIndex = rawText.contains(':')
        ? rawText.indexOf(':')
        : rawText.indexOf('：');
    final label = colonIndex >= 0
        ? rawText.substring(0, colonIndex + 1).trim()
        : 'التاريخ:';
    final value = colonIndex >= 0
        ? rawText.substring(colonIndex + 1).trim()
        : rawText.trim();
    final dateMatch = RegExp(r'\d{4}/\d{2}/\d{2}').firstMatch(value);

    if (dateMatch == null) {
      return _headerFieldSlots(
        top: top,
        rawText: rawText,
        defaultLabel: 'التاريخ:',
      );
    }

    const panelLeft = 45.0;
    const halfWidth = 91.5;
    const rowHeight = 16.0;
    final date = dateMatch.group(0)!;
    final hasGregorianMarker = value.substring(dateMatch.end).contains('م');

    return [
      _TemplateTextSlot(
        rect: Rect.fromLTWH(panelLeft + halfWidth, top, halfWidth, rowHeight),
        text: _stretchArabicToWidth(
          label,
          targetWidth: halfWidth - 8,
          fontSize: 9.2,
        ),
        fontSize: 9.2,
        minimumFontSize: 7.2,
        alignment: TextAlign.right,
        weight: FontWeight.w800,
      ),
      _TemplateTextSlot(
        // The numeric date is a single, uninterrupted LTR visual run.
        rect: Rect.fromLTWH(
          panelLeft + halfWidth - 72,
          top,
          72,
          rowHeight,
        ),
        text: date,
        fontSize: 9.2,
        minimumFontSize: 7.2,
        alignment: TextAlign.center,
        weight: FontWeight.w700,
        textDirection: TextDirection.ltr,
      ),
      if (hasGregorianMarker)
        _TemplateTextSlot(
          // The marker has its own fixed position left of the numeric date.
          rect: Rect.fromLTWH(
            panelLeft + halfWidth - 82,
            top,
            10,
            rowHeight,
          ),
          text: 'م',
          fontSize: 9.2,
          minimumFontSize: 7.2,
          alignment: TextAlign.center,
          weight: FontWeight.w700,
          textDirection: TextDirection.rtl,
        ),
    ];
  }

  List<_TemplateTextSlot> _buildSlots() {
    final lowerStripQuestionLabel = settings.lowerStripQuestionLabel;
    final lowerStripGradeLabel = settings.lowerStripGradeLabel;
    final subjectValue = paperSubjectForGrade(subject.trim(), grade);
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
    final explicitSubject = subjectLabel.contains(':')
        ? subjectLabel.substring(subjectLabel.indexOf(':') + 1).trim()
        : '';
    final leftSubject = explicitSubject.isNotEmpty
        ? subjectLabel
        : normalizedSubject.isEmpty
            ? settings.subjectLabel
            : '${settings.subjectLabel} $normalizedSubject';
    final examTitle = settings.examTitle.trim();

    final headers = settings.headerLines.isEmpty
        ? const [
            'الجمهورية اليمنية',
            'وزارة التربية والتعليم',
            'مكتب التربية والتعليم محافظة شبوة',
            'إدارة التربية والتعليم مديرية الروضة',
            'مدرسة الحذل للتعليم الأساسي',
          ]
        : settings.headerLines;
    final sourcePages = allPages.isEmpty ? [page] : allPages;
    final logicalQuestions = <ExamElement>[];
    final seenQuestionIds = <String>{};
    final pageQuestionIndexes = <int>[];
    for (var pageIndex = 0;
        pageIndex < pageNumber && pageIndex < sourcePages.length;
        pageIndex++) {
      final pageGroups = QuestionSidePanelsPainter.logicalGroupsOnPage(
        sourcePages[pageIndex].elements
            .where((element) => element.type == 'question').toList(),
      );
      for (final question in pageGroups) {
        final id = question.questionGroupId ?? question.id;
        if (!seenQuestionIds.add(id)) continue;
        final globalIndex = logicalQuestions.length;
        logicalQuestions.add(question);
        if (pageIndex == pageNumber - 1) {
          pageQuestionIndexes.add(globalIndex);
        }
      }
    }
    final questionOrdinals = pageQuestionIndexes
        .map((index) => index + 1).toList(growable: false);
    final gradeGridLabels = ExamGradeGridLayout.labelsForPage(
      pageNumber,
      totalPages: totalPages,
      questionCount: questionCount,
      questionOrdinals: logicalQuestions.isEmpty ? null : questionOrdinals,
      isEnglish: false,
      questionTitle: 'السؤال',
      totalTitle: 'المجموع',
      overallTitle: 'الدرجة الكلية',
      questionMarkTitle: 'درجة السؤال',
      obtainedMarkTitle: 'الدرجة المستحقة',
    );
    final capsuleGradeValues = logicalQuestions
        .map((question) => ExamGradeGridLayout.numericGradeFromLabel(
              question.sideLabelLeft,
            ))
        .toList(growable: false);
    final capsuleGradeLabels = logicalQuestions
        .map((question) => ExamGradeGridLayout.formatGradeLabel(
              question.sideLabelLeft, isEnglish: isEnglish,
            ))
        .toList(growable: false);
    final usesLegacyQuestionGrades =
        ExamGradeGridLayout.canResolveLegacyQuestionGrades(
      logicalQuestionCount: logicalQuestions.length,
      legacyGrades: settings.questionGrades,
      identityGradeLabels: logicalQuestions
          .map((question) => question.sideLabelLeft)
          .toList(growable: false),
    );
    final gradeValues = logicalQuestions.isEmpty || usesLegacyQuestionGrades
        ? settings.questionGrades : capsuleGradeValues;
    final gradeLabels = usesLegacyQuestionGrades
        ? settings.questionGrades
            .map((grade) => grade?.toString() ?? '')
            .toList(growable: false)
        : capsuleGradeLabels;
    final gradeGridValues = ExamGradeGridLayout.valuesForPage(
      pageNumber,
      totalPages: totalPages,
      questionGrades: gradeValues,
      questionGradeLabels: logicalQuestions.isEmpty ? null : gradeLabels,
      pageQuestionIndexes: logicalQuestions.isEmpty ? null : pageQuestionIndexes,
      totalTitle: 'المجموع',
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
        text: _withKashida(examTitle, interval: 5),
        fontSize: 9.4,
        color: _ink,
        alignment: TextAlign.center,
        weight: FontWeight.w800,
        maxLines: 2,
        minimumFontSize: 8.2,
      ),
      ..._headerFieldSlots(
        top: 65,
        rawText: settings.gradeLabel,
        defaultLabel: 'الصف:',
        valueOverride: grade,
      ),
      ..._headerFieldSlots(
        top: 82,
        rawText: leftSubject,
        defaultLabel: 'المادة:',
        fallbackValue: normalizedSubject,
      ),
      ..._headerDateFieldSlots(
        top: 99,
        rawText: settings.effectiveDateLabel,
      ),
      ..._headerFieldSlots(
        top: 116,
        rawText: settings.examTime.isEmpty
            ? 'الزمن:'
            : 'الزمن: ${settings.examTime}',
        defaultLabel: 'الزمن:',
      ),

      // The first band below the header is reserved for the student's name.
      // Show its label on the appropriate side, only on page one; the writing
      // area itself remains blank for the student to fill by hand.
      if (pageNumber == 1)
        _TemplateTextSlot(
          rect: const Rect.fromLTWH(43.710, 144.171, 507.580, 23.023),
          text: isEnglish ? 'Student Name:' : 'اسم الطالب:',
          fontSize: 9.5,
          alignment: isEnglish ? TextAlign.left : TextAlign.right,
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          weight: FontWeight.w800,
        ),

      // Editable lower-strip labels render for both languages.
      ...[
        _TemplateTextSlot(
          // Mirror the Arabic arrangement for English: Question on the
          // left and Grade on the right in the left-to-right reading order.
          rect: isEnglish
              ? const Rect.fromLTRB(42.617, 237.909, 101.625, 262.577)
              : const Rect.fromLTRB(492.828, 238.457, 551.837, 262.577),
          text: lowerStripQuestionLabel,
          fontSize: 8.2,
          color: _ink,
          alignment: TextAlign.center,
          weight: FontWeight.w800,
          minimumFontSize: 6.0,
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
        ),
        _TemplateTextSlot(
          rect: isEnglish
              ? const Rect.fromLTRB(492.828, 238.457, 551.837, 262.577)
              : const Rect.fromLTRB(42.617, 237.909, 101.625, 262.577),
          text: lowerStripGradeLabel,
          fontSize: 8.2,
          color: _ink,
          alignment: TextAlign.center,
          weight: FontWeight.w800,
          minimumFontSize: 6.0,
          textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
        ),
      ],

      // Keep the official instruction phrase in the center box unchanged.
      _TemplateTextSlot(
        rect: const Rect.fromLTRB(104.904, 238.457, 490.096, 262.577),
        text: 'أجب مستعينًا بالله على جميع الأسئلة الآتية:',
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
            textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
          ),

      // Entered marks and computed total occupy row two; row three stays blank.
      for (var index = 10; index < 18; index++)
        if (gradeGridValues[index].isNotEmpty)
          _TemplateTextSlot(
            rect: ExamGradeGridLayout.cellRect(index),
            text: gradeGridValues[index],
            fontSize: 7.8,
            color: _ink,
            alignment: TextAlign.center,
            weight: FontWeight.w800,
            minimumFontSize: 5.8,
            textDirection: isEnglish ? TextDirection.ltr : TextDirection.rtl,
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
        text: (slot.textDirection ??
                (isEnglish ? TextDirection.ltr : TextDirection.rtl)) ==
            TextDirection.rtl
            ? slot.text.replaceAllMapped(
                RegExp(r'[0-9٠-٩۰-۹]+'),
                (match) => '\u2066${match.group(0)}\u2069',
              )
            : slot.text,
        style: TextStyle(
          color: slot.color,
          fontSize: fontSize,
          fontWeight: slot.weight,
          fontFamily: 'NotoKufiArabic',
          height: 1.12,
        ),
      ),
      textDirection: slot.textDirection ??
          (isEnglish ? TextDirection.ltr : TextDirection.rtl),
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
      oldDelegate.isEnglish != isEnglish ||
      oldDelegate.questionCount != questionCount;
}
