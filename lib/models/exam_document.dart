import 'dart:convert';

String formatExamDate(DateTime date) =>
    '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')} م';

DateTime? parseStoredExamDate(String raw) {
  const western = '0123456789';
  const localized = '٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹';
  final normalized = raw.split('').map((character) {
    final index = localized.indexOf(character);
    if (index < 0) return character;
    return western[index < 10 ? index : index - 10];
  }).join();
  final match = RegExp(r'(\d{1,4})\s*/\s*(\d{1,2})\s*/\s*(\d{1,4})')
      .firstMatch(normalized);
  if (match == null) return null;
  final first = match.group(1)!;
  final middle = match.group(2)!;
  final last = match.group(3)!;
  final year = first.length == 4 ? int.tryParse(first) : int.tryParse(last);
  final month = int.tryParse(middle);
  final day = first.length == 4 ? int.tryParse(last) : int.tryParse(first);
  if (year == null || month == null || day == null) return null;
  final value = DateTime(year, month, day);
  return value.year == year && value.month == month && value.day == day ? value : null;
}

/// Produces the compact exam heading printed in the upper-left paper panel.
/// The editor title remains separate metadata used by the home list and PDF name.
String buildPaperExamTitle({
  required String documentType,
  required String semester,
  required String academicYear,
  required String testMonth,
  required String fallbackTitle,
}) {
  final rawYear = academicYear.trim();
  final academicMatch = RegExp(r'(\d{4})\s*/\s*(\d{4})').firstMatch(rawYear);
  String normalizedYear = rawYear;
  if (academicMatch != null) {
    final years = [int.parse(academicMatch.group(1)!), int.parse(academicMatch.group(2)!)]..sort();
    normalizedYear = '${years[0]}/${years[1]}';
  } else {
    normalizedYear = RegExp(r'\d{4}').firstMatch(rawYear)?.group(0) ?? rawYear;
  }

  if (documentType == 'test' && testMonth.trim().isNotEmpty) {
    return ['اختبار شهر ${testMonth.trim()}', normalizedYear, if (normalizedYear.isNotEmpty) 'م']
        .where((part) => part.isNotEmpty)
        .join(' ');
  }
  if (documentType != 'test') {
    final selectedSemester = semester.trim();
    final period = selectedSemester.contains('الثاني')
        ? 'الثاني'
        : selectedSemester.contains('الأول') || selectedSemester.contains('الاول')
            ? 'الأول'
            : fallbackTitle.contains('الفصل الدراسي الثاني')
                ? 'الثاني'
                : fallbackTitle.contains('الفصل الدراسي الأول') ||
                        fallbackTitle.contains('الفصل الدراسي الاول')
                    ? 'الأول'
                    : '';
    if (period.isNotEmpty) {
      return ['امتحان نهاية الفصل الدراسي $period', normalizedYear, if (normalizedYear.isNotEmpty) 'م']
          .where((part) => part.isNotEmpty)
          .join(' ');
    }
  }
  return fallbackTitle.trim();
}

/// Early-primary Arabic subject naming follows the curriculum label on paper.
String paperSubjectForGrade(String subject, String grade) {
  // Remove only the unwanted kashida immediately before taa marbuta.
  // Other intentional kashida characters in the supplied text are preserved.
  final cleanedSubject = subject.replaceAll('\u0640ة', 'ة');
  final normalizedGrade = grade.replaceAll('الصف', '').trim();
  final isEarlyPrimary = RegExp(r'^(?:الأول|الاول|الثاني|الثالث|1|2|3)(?:\s|$)')
      .hasMatch(normalizedGrade);
  if (isEarlyPrimary &&
      (cleanedSubject.contains('اللغة العربية') || cleanedSubject.contains('القراءة والكتابة'))) {
    return 'القراءة والكتابة';
  }
  return cleanedSubject;
}

/// Versioned, portable document model. Coordinates are logical A4 points.
class ExamDocument {
  ExamDocument({
    required this.id,
    required this.title,
    required this.subject,
    required this.createdAt,
    this.schemaVersion = 1,
    this.grade = '',
    List<ExamPage>? pages,
    this.sheetSettings = const ExamSheetSettings(),
    this.examLanguage = 'ar',
    this.documentType = 'exam',
    this.testMonth,
  }) : pages = _withStablePageIds(id, pages ?? const [ExamPage()]);

  final String id;
  final String title;
  final String subject;
  final DateTime createdAt;
  final int schemaVersion;
  /// Optional legacy class/grade label retained as document metadata.
  final String grade;
  final List<ExamPage> pages;
  final ExamSheetSettings sheetSettings;
  /// Language and reading direction of question content; independent of app UI locale.
  final String examLanguage;
  /// `test` for a monthly test, `exam` for a semester exam.
  final String documentType;
  /// Month label for monthly tests; null for semester exams and legacy documents.
  final String? testMonth;
  bool get isEnglish => examLanguage == 'en';

  Map<String, Object?> toMap() => {
    'id': id,
    'title': title,
    'subject': subject,
    'created_at': createdAt.toIso8601String(),
    'schema_version': schemaVersion,
    'grade': grade,
    'document_json': jsonEncode({
      'pages': pages.map((p) => p.toMap()).toList(),
      'sheet_settings': sheetSettings.toMap(),
      'exam_language': examLanguage,
      'document_type': documentType,
      'test_month': testMonth,
    }),
  };

  factory ExamDocument.fromMap(Map<String, Object?> map) {
    final raw = jsonDecode(map['document_json']! as String) as Map<String, dynamic>;
    final pageData = raw['pages'] as List<dynamic>? ?? const [];
    return ExamDocument(
      id: map['id']! as String,
      title: map['title']! as String,
      subject: map['subject']! as String,
      createdAt: DateTime.parse(map['created_at']! as String),
      schemaVersion: map['schema_version'] as int? ?? 1,
      grade: map['grade'] as String? ?? '',
      pages: pageData.map((e) => ExamPage.fromMap(e as Map<String, dynamic>)).toList(),
      sheetSettings: ExamSheetSettings.fromMap(
        raw['sheet_settings'] as Map<String, dynamic>?,
      ),
      examLanguage: (raw['exam_language'] as String?) == 'en' ? 'en' : 'ar',
      documentType: (raw['document_type'] as String?) == 'test' ? 'test' : 'exam',
      testMonth: raw['test_month'] as String?,
    );
  }
}

/// Editable school identity and exam heading. The bundled school logo is the
/// default; [logoPath] stores an optional user-selected replacement image.
class ExamSheetSettings {
  const ExamSheetSettings({
    this.headerLines = const [
      'الجمهورية اليمنية',
      'وزارة التربية والتعليم',
      'مكتب التربية والتعليم محافظة شبوة',
      'إدارة التربية والتعليم مديرية الروضة',
      'مدرسة الحذل للتعليم الأساسي',
    ],
    this.gradeLabel = 'الصف:',
    this.subjectLabel = 'المادة:',
    this.dateLabel = 'التاريخ:',
    this.examDate,
    this.examTitle = 'امتحان نهاية الفصل الدراسي الأول 2026/2027 م',
    this.semester = '',
    this.academicYear = '',
    this.instruction = 'أجب مستعينًا بالله على جميع الأسئلة الآتية:',
    this.examTime = '',
    this.lowerStripQuestionLabel = 'السؤال',
    this.lowerStripGradeLabel = 'الدرجة',
    this.gradeQuestionTitle = 'السؤال',
    this.gradeTotalTitle = 'المجموع',
    this.gradeQuestionMarkTitle = 'درجة السؤال',
    this.gradeObtainedMarkTitle = 'الدرجة المستحقة',
    this.questionGrades = const [],
    this.studentNameLabel = 'اسم الطالب:',
    this.managerName = 'محسن هيثم العمري',
    this.teacherName = '',
    this.logoPath,
    this.showDefaultLogo = true,
    this.showWatermark = false,
    this.watermarkOpacity = 0.08,
    this.watermarkScale = 0.55,
  });

  final List<String> headerLines;
  final String gradeLabel;
  final String subjectLabel;
  final String dateLabel;
  /// Canonical date value; [dateLabel] remains as a legacy display fallback.
  final DateTime? examDate;

  String get effectiveDateLabel => examDate == null
      ? dateLabel
      : 'التاريخ: ${formatExamDate(examDate!)}';
  final String examTitle;
  final String semester;
  final String academicYear;
  final String instruction;
  final String examTime;
  /// Editable labels for the two fixed side boxes beside the instruction.
  final String lowerStripQuestionLabel;
  final String lowerStripGradeLabel;
  final String gradeQuestionTitle;
  final String gradeTotalTitle;
  final String gradeQuestionMarkTitle;
  final String gradeObtainedMarkTitle;
  /// Integer-only marks keyed by visible question order; null means not entered.
  final List<int?> questionGrades;
  final String studentNameLabel;
  final String managerName;
  final String teacherName;
  final String? logoPath;
  final bool showDefaultLogo;
  final bool showWatermark;
  final double watermarkOpacity;
  final double watermarkScale;

  ExamSheetSettings copyWith({
    String? examTitle,
    String? semester,
    String? academicYear,
  }) => ExamSheetSettings(
    headerLines: headerLines,
    gradeLabel: gradeLabel,
    subjectLabel: subjectLabel,
    dateLabel: dateLabel,
    examDate: examDate,
    examTitle: examTitle ?? this.examTitle,
    semester: semester ?? this.semester,
    academicYear: academicYear ?? this.academicYear,
    instruction: instruction,
    examTime: examTime,
    lowerStripQuestionLabel: lowerStripQuestionLabel,
    lowerStripGradeLabel: lowerStripGradeLabel,
    gradeQuestionTitle: gradeQuestionTitle,
    gradeTotalTitle: gradeTotalTitle,
    gradeQuestionMarkTitle: gradeQuestionMarkTitle,
    gradeObtainedMarkTitle: gradeObtainedMarkTitle,
    questionGrades: questionGrades,
    studentNameLabel: studentNameLabel,
    managerName: managerName,
    teacherName: teacherName,
    logoPath: logoPath,
    showDefaultLogo: showDefaultLogo,
    showWatermark: showWatermark,
    watermarkOpacity: watermarkOpacity,
    watermarkScale: watermarkScale,
  );

  Map<String, Object?> toMap() => {
    'header_lines': headerLines,
    'grade_label': gradeLabel,
    'subject_label': subjectLabel,
    'date_label': effectiveDateLabel,
    if (examDate != null) 'date_value': DateTime(examDate!.year, examDate!.month, examDate!.day).toIso8601String(),
    'exam_title': examTitle,
    'semester': semester,
    'academic_year': academicYear,
    'instruction': instruction,
    'exam_time': examTime,
    'lower_strip_question_label': lowerStripQuestionLabel,
    'lower_strip_grade_label': lowerStripGradeLabel,
    'grade_question_title': gradeQuestionTitle,
    'grade_total_title': gradeTotalTitle,
    'grade_question_mark_title': gradeQuestionMarkTitle,
    'grade_obtained_mark_title': gradeObtainedMarkTitle,
    'question_grades': questionGrades,
    'student_name_label': studentNameLabel,
    'manager_name': managerName,
    'teacher_name': teacherName,
    'logo_path': logoPath,
    'show_default_logo': showDefaultLogo,
    'show_watermark': showWatermark,
    'watermark_opacity': watermarkOpacity,
    'watermark_scale': watermarkScale,
  };

  static DateTime? _readExamDate(Object? rawValue, String legacyLabel) {
    if (rawValue is String && rawValue.trim().isNotEmpty) {
      final parsed = DateTime.tryParse(rawValue.trim());
      if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
    }
    return parseStoredExamDate(legacyLabel);
  }

  factory ExamSheetSettings.fromMap(Map<String, dynamic>? map) {
    if (map == null) return const ExamSheetSettings();
    final lines = map['header_lines'] as List<dynamic>?;
    final savedLines = lines?.map((line) => line.toString()).toList();
    const defaultHeader = [
      'الجمهورية اليمنية',
      'وزارة التربية والتعليم',
      'مكتب التربية والتعليم محافظة شبوة',
      'إدارة التربية والتعليم مديرية الروضة',
      'مدرسة الحذل للتعليم الأساسي',
    ];
    const previousDefaultHeader = [
      'الجمهورية اليمنية',
      'وزارة التربية والتعليم',
      'مكتب التربية والتعليم محافظة شبوة',
      'مديرية الروضة – مدرسة الحذل للتعليم الأساسي',
    ];
    final matchesPreviousDefault = savedLines != null &&
        savedLines.length == previousDefaultHeader.length &&
        List.generate(savedLines.length,
          (index) => savedLines[index] == previousDefaultHeader[index])
          .every((same) => same);
    final usesLegacyPlaceholder = savedLines == null ||
        matchesPreviousDefault ||
        (savedLines.length == 4 &&
         savedLines.any((line) => line.contains('........')));
    return ExamSheetSettings(
      headerLines: usesLegacyPlaceholder ? defaultHeader : savedLines,
      gradeLabel: map['grade_label'] as String? ?? 'الصف:',
      subjectLabel: map['subject_label'] as String? ?? 'المادة:',
      dateLabel: map['date_label'] as String? ?? 'التاريخ:',
      examDate: _readExamDate(map['date_value'], map['date_label'] as String? ?? ''),
      examTitle: map['exam_title'] as String? ??
          'امتحان نهاية الفصل الدراسي الأول 2026/2027 م',
      semester: map['semester'] as String? ?? '',
      academicYear: (map['academic_year'] as String? ?? '') == '1448هـ' ? '' : map['academic_year'] as String? ?? '',
      instruction: map['instruction'] as String? ??
          'أجب مستعيناً بالله عن جميع الأسئلة الآتية:',
      examTime: (map['exam_time'] as String? ?? '') == 'ساعتان' ? '' : map['exam_time'] as String? ?? '',
      lowerStripQuestionLabel: map['lower_strip_question_label'] as String? ?? 'السؤال',
      lowerStripGradeLabel: map['lower_strip_grade_label'] as String? ?? 'الدرجة',
      gradeQuestionTitle: map['grade_question_title'] as String? ?? 'السؤال',
      gradeTotalTitle: map['grade_total_title'] as String? ?? 'المجموع',
      gradeQuestionMarkTitle: map['grade_question_mark_title'] as String? ?? 'درجة السؤال',
      gradeObtainedMarkTitle: map['grade_obtained_mark_title'] as String? ?? 'الدرجة المستحقة',
      questionGrades: (map['question_grades'] as List<dynamic>? ?? const [])
          .map((value) => value is int ? value : value is num && value == value.roundToDouble() ? value.toInt() : int.tryParse(value?.toString() ?? ''))
          .toList(),
      studentNameLabel: map['student_name_label'] as String? ?? 'اسم الطالب:',
      managerName: map['manager_name'] as String? ?? 'محسن هيثم العمري',
      teacherName: map['teacher_name'] as String? ?? '',
      logoPath: map['logo_path'] as String?,
      showDefaultLogo: map['show_default_logo'] as bool? ?? true,
      showWatermark: map['show_watermark'] as bool? ?? false,
      watermarkOpacity: (map['watermark_opacity'] as num?)?.toDouble() ?? 0.08,
      watermarkScale: (map['watermark_scale'] as num?)?.toDouble() ?? 0.55,
    );
  }
}

/// A page keeps its legacy geometry and content while gaining an optional
/// stable identity. [ExamDocument] assigns deterministic IDs to legacy pages.
class ExamPage {
  const ExamPage({
    this.id,
    this.width = 595.0,
    this.height = 842.0,
    this.isImportedPdf = false,
    this.elements = const [],
  });

  final String? id;
  final double width;
  final double height;
  final bool isImportedPdf;
  final List<ExamElement> elements;

  Map<String, Object?> toMap() => {
    if (id != null) 'id': id,
    'width': width,
    'height': height,
    'is_imported_pdf': isImportedPdf,
    'elements': elements.map((e) => e.toMap()).toList(),
  };

  factory ExamPage.fromMap(Map<String, dynamic> map) => ExamPage(
    id: map['id'] as String?,
    width: (map['width'] as num?)?.toDouble() ?? 595,
    height: (map['height'] as num?)?.toDouble() ?? 842,
    isImportedPdf: map['is_imported_pdf'] as bool? ?? false,
    elements: (map['elements'] as List<dynamic>? ?? const [])
        .map((e) => ExamElement.fromMap(e as Map<String, dynamic>))
        .toList(),
  );
}

/// IDs for pages that predate page identity are derived from the document ID
/// and page position. Re-reading an unsaved legacy document therefore yields
/// the same identity; the first serialization persists it.
List<ExamPage> _withStablePageIds(String documentId, List<ExamPage> pages) {
  // Reserve every explicit identity before deriving any legacy identity.
  final usedIds = <String>{
    for (final page in pages)
      if (page.id != null && page.id!.trim().isNotEmpty) page.id!,
  };
  final result = <ExamPage>[];
  for (var index = 0; index < pages.length; index++) {
    final page = pages[index];
    if (page.id != null && page.id!.trim().isNotEmpty) {
      // Preserve explicit IDs verbatim, including legacy duplicate IDs.
      result.add(page);
      continue;
    }
    final baseId = 'page-${documentId.length}-$documentId-$index';
    var candidate = baseId;
    var suffix = 1;
    while (usedIds.contains(candidate)) {
      candidate = '$baseId-legacy-$suffix';
      suffix++;
    }
    usedIds.add(candidate);
    result.add(ExamPage(
      id: candidate,
      width: page.width,
      height: page.height,
      isImportedPdf: page.isImportedPdf,
      elements: page.elements,
    ));
  }
  return result;
}

class ExamElement {
  const ExamElement({
    required this.id, required this.type, required this.x, required this.y,
    required this.width, required this.height, this.content = '', this.fontSize,
    this.isBold = false, this.isItalic = false, this.textAlignment = 'right',
    this.sideLabelRight = '', this.sideLabelLeft = '',
    this.questionGroupId, this.segmentIndex = 0, this.segmentCount = 1,
  });
  final String id;
  final String type;
  final double x, y, width, height;
  final String content;
  final double? fontSize;
  final bool isBold;
  final bool isItalic;
  final String textAlignment;
  /// Optional narrow side columns used by the legacy question editor.
  final String sideLabelRight;
  final String sideLabelLeft;
  /// Shared identity for visual fragments of one editable logical question.
  final String? questionGroupId;
  final int segmentIndex;
  final int segmentCount;

  Map<String, Object?> toMap() => {
    'id': id, 'type': type, 'x': x, 'y': y,
    'width': width, 'height': height, 'content': content, 'font_size': fontSize,
    'is_bold': isBold, 'is_italic': isItalic, 'text_alignment': textAlignment,
    'side_label_right': sideLabelRight, 'side_label_left': sideLabelLeft,
    'question_group_id': questionGroupId, 'segment_index': segmentIndex,
    'segment_count': segmentCount,
  };

  factory ExamElement.fromMap(Map<String, dynamic> map) => ExamElement(
    id: map['id'] as String, type: map['type'] as String,
    x: (map['x'] as num).toDouble(), y: (map['y'] as num).toDouble(),
    width: (map['width'] as num).toDouble(), height: (map['height'] as num).toDouble(),
    content: map['content'] as String? ?? '',
    fontSize: (map['font_size'] as num?)?.toDouble(),
    isBold: map['is_bold'] as bool? ?? false,
    isItalic: map['is_italic'] as bool? ?? false,
    textAlignment: map['text_alignment'] as String? ?? 'right',
    sideLabelRight: map['side_label_right'] as String? ?? '',
    sideLabelLeft: map['side_label_left'] as String? ?? '',
    questionGroupId: map['question_group_id'] as String?,
    segmentIndex: map['segment_index'] as int? ?? 0,
    segmentCount: map['segment_count'] as int? ?? 1,
  );
}
