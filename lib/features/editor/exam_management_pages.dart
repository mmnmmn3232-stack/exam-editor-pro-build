// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';
import '../../models/exam_document.dart';
import '../../models/question_payload.dart';
import '../../widgets/samsung_style_date_picker.dart';

// Shared fixed geometry for all confirmation dialogs in the initial release.
// The reference dialog occupies about 73% of screen width and keeps a compact
// 1.45:1 aspect ratio instead of expanding to fill the available screen.
Widget buildExamConfirmationDialog({
  required BuildContext context,
  required String title,
  required String message,
  required List<Widget> actions,
}) {
  final media = MediaQuery.of(context);
  final screenWidth = media.size.width;
  final dialogWidth = screenWidth * 0.73;
  final dialogHeight = dialogWidth * (357 / 518);

  return Directionality(
    textDirection: TextDirection.rtl,
    child: Dialog(
      insetPadding: EdgeInsets.symmetric(
        horizontal: screenWidth * 0.135,
        vertical: 24,
      ),
      child: SizedBox(
        width: dialogWidth,
        height: dialogHeight,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  title,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Divider(
                height: 1,
                thickness: 1.6,
                color: Theme.of(context).colorScheme.outline,
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: Text(message, textAlign: TextAlign.right),
              ),
              const Spacer(),
              ...actions,
            ],
          ),
        ),
      ),
    ),
  );
}

class ExamSheetSettingsPage extends StatefulWidget {
  const ExamSheetSettingsPage({super.key, required this.initial, this.isEnglish = false, this.documentType = 'exam', required this.onPickLogo, required this.onRemoveLogo, required this.questionCount, required this.pageCount});
  final ExamSheetSettings initial;
  final bool isEnglish;
  final String documentType;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;
  final int questionCount;
  final int pageCount;

  @override
  State<ExamSheetSettingsPage> createState() => _ExamSheetSettingsPageState();
}

class _ExamSheetSettingsPageState extends State<ExamSheetSettingsPage> {
  late final Map<String, TextEditingController> fields;
  late bool showDefaultLogo;
  late bool showWatermark;
  late double opacity;
  late double scale;
  DateTime? _selectedExamDate;
  late String _selectedExamTime;

  String get _documentTerm => widget.documentType == 'test' ? 'الاختبار' : 'الامتحان';

  @override
  void initState() {
    super.initState();
    final s = widget.initial;
    fields = {
      'header': TextEditingController(text: s.headerLines.join('\n')),
      'date': TextEditingController(text: s.dateLabel),
      'lowerStripQuestion': TextEditingController(
        text: widget.isEnglish
            ? (s.lowerStripQuestionLabel == 'السؤال' ? '' : s.lowerStripQuestionLabel)
            : (s.lowerStripQuestionLabel.isEmpty ? 'السؤال' : s.lowerStripQuestionLabel),
      ),
      'lowerStripGrade': TextEditingController(
        text: widget.isEnglish
            ? (s.lowerStripGradeLabel == 'الدرجة' ? '' : s.lowerStripGradeLabel)
            : (s.lowerStripGradeLabel.isEmpty ? 'الدرجة' : s.lowerStripGradeLabel),
      ),
      'manager': TextEditingController(text: s.managerName),
      'teacher': TextEditingController(text: s.teacherName),
    };
    showDefaultLogo = s.showDefaultLogo;
    showWatermark = s.showWatermark;
    opacity = s.watermarkOpacity;
    scale = s.watermarkScale;
    _selectedExamDate = s.examDate ?? _parseStoredDate(s.dateLabel);
    _selectedExamTime = s.examTime;
  }

  @override
  void dispose() {
    for (final controller in fields.values) { controller.dispose(); }
    super.dispose();
  }

  InputDecoration _modernInputDecoration({
    String? label,
    Widget? suffixIcon,
  }) {
    final colors = Theme.of(context).colorScheme;
    return InputDecoration(
      labelText: label,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: colors.surface,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: colors.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: colors.primary, width: 1.5),
      ),
    );
  }

  Widget field(String key, String label, {int lines = 1}) => Padding(
    padding: const EdgeInsets.only(bottom: 4),
    child: TextField(
      controller: fields[key],
      minLines: lines,
      maxLines: lines == 1 ? 1 : lines,
      // The sheet-format interface remains RTL for both Arabic and English exams.
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      decoration: _modernInputDecoration(label: label),
    ),
  );

  Widget _sectionCard({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            textDirection: TextDirection.rtl,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: colors.secondaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: colors.onSecondaryContainer, size: 20),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }


  Future<String?> _chooseFromOptions({
    required String title,
    required List<String> options,
    String? currentValue,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: Dialog(
          backgroundColor: colors.surface,
          surfaceTintColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 48, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 420,
              maxHeight: MediaQuery.of(dialogContext).size.height * 0.68,
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.list_alt_rounded, color: colors.primary, size: 25),
                      const SizedBox(width: 10),
                      Flexible(
                        child: Text(
                          title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colors.onSurface,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: 92,
                    height: 4,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: options.length,
                      separatorBuilder: (_, __) => Divider(
                        height: 1,
                        color: colors.outlineVariant,
                      ),
                      itemBuilder: (context, index) {
                        final option = options[index];
                        final selected = option == currentValue;
                        return Material(
                          color: selected
                              ? colors.secondaryContainer
                              : Colors.transparent,
                          child: InkWell(
                            onTap: () => Navigator.pop(dialogContext, option),
                            child: SizedBox(
                              height: 48,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        option,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: colors.onSurface,
                                          fontSize: 16,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w400,
                                        ),
                                      ),
                                    ),
                                    Icon(
                                      selected
                                          ? Icons.check_circle
                                          : Icons.chevron_left_rounded,
                                      color: selected
                                          ? colors.primary
                                          : colors.onSurfaceVariant,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  DateTime? _parseStoredDate(String raw) => parseStoredExamDate(raw);

  Future<void> _chooseExamDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    const lastAllowedYear = 2030;
    final stored = _selectedExamDate;
    final initialDate = stored == null || stored.isBefore(today) ? today : stored;
    final picked = await showSamsungStyleDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: DateTime(lastAllowedYear, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _selectedExamDate = picked;
      fields['date']!.text = 'التاريخ: ${formatExamDate(picked)}';
    });
  }

  Widget _selectionTile({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) => Material(
    color: Theme.of(context).colorScheme.surface,
    borderRadius: BorderRadius.circular(15),
    child: InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: onTap,
      child: InputDecorator(
        decoration: _modernInputDecoration(
          label: label,
          suffixIcon: Icon(icon, size: 20),
        ),
        child: Text(
          value,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onSurface,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );

  Widget _dateAndTimeRow() {
    final date = _selectedExamDate;
    return Row(
      textDirection: TextDirection.rtl,
      children: [
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _selectionTile(
                label: 'تاريخ $_documentTerm',
                value: date == null
                    ? 'لم يُحدد بعد'
                    : formatExamDate(date),
                icon: Icons.calendar_month_outlined,
                onTap: _chooseExamDate,
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _selectionTile(
            label: 'زمن $_documentTerm',
            value: _selectedExamTime.isEmpty ? 'لم يُحدد بعد' : _selectedExamTime,
            icon: Icons.schedule_rounded,
            onTap: _chooseExamTime,
          ),
        ),
      ],
    );
  }

  bool _isRtlCodePoint(int codePoint) =>
      (codePoint >= 0x0620 && codePoint <= 0x064A) ||
      (codePoint >= 0x066E && codePoint <= 0x06D3) ||
      (codePoint >= 0x06FA && codePoint <= 0x06FC) ||
      (codePoint >= 0x0750 && codePoint <= 0x077F) ||
      (codePoint >= 0x08A0 && codePoint <= 0x08C9) ||
      (codePoint >= 0xFB50 && codePoint <= 0xFDFF) ||
      (codePoint >= 0xFE70 && codePoint <= 0xFEFF) ||
      (codePoint >= 0x1EE00 && codePoint <= 0x1EEFF);

  bool _isLtrCodePoint(int codePoint) =>
      (codePoint >= 0x0041 && codePoint <= 0x005A) ||
      (codePoint >= 0x0061 && codePoint <= 0x007A) ||
      (codePoint >= 0x00C0 && codePoint <= 0x02AF) ||
      (codePoint >= 0x0370 && codePoint <= 0x052F);

  TextDirection _contentDirection(String value) {
    for (final rune in value.runes) {
      if (_isRtlCodePoint(rune)) return TextDirection.rtl;
      if (_isLtrCodePoint(rune)) return TextDirection.ltr;
    }
    return widget.isEnglish ? TextDirection.ltr : TextDirection.rtl;
  }

  Widget _questionAndGradeRow() {
    Widget editableValue(String key, String label) => Expanded(
      child: TextField(
        controller: fields[key],
        textDirection: _contentDirection(fields[key]!.text),
        textAlign: TextAlign.center,
        onChanged: (_) => setState(() {}),
        decoration: _modernInputDecoration(label: label),
      ),
    );

    // Keep the row itself RTL. For English exams, reverse only the two
    // field positions: question on the left and grade on the right.
    return Row(
      textDirection: TextDirection.rtl,
      children: widget.isEnglish
          ? [
              editableValue('lowerStripGrade', 'عنوان الدرجة'),
              const SizedBox(width: 10),
              editableValue('lowerStripQuestion', 'عنوان السؤال'),
            ]
          : [
              editableValue('lowerStripQuestion', 'عنوان السؤال'),
              const SizedBox(width: 10),
              editableValue('lowerStripGrade', 'عنوان الدرجة'),
            ],
    );
  }

  Widget _logoAndWatermarkSection() {
    const minimumScale = 120 / 595;
    const maximumScale = 507.58 / 595;
    final colors = Theme.of(context).colorScheme;
    return _sectionCard(
      icon: Icons.branding_watermark_outlined,
      title: 'الشعار والعلامة المائية',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Material(
            color: Colors.transparent,
            child: SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('استخدام الشعار الافتراضي'),
              value: showDefaultLogo,
              onChanged: (value) => setState(() => showDefaultLogo = value),
            ),
          ),
          const SizedBox(height: 4),
          OutlinedButton.icon(
            onPressed: showDefaultLogo ? null : widget.onPickLogo,
            icon: const Icon(Icons.add_photo_alternate_outlined),
            label: const Text('اختيار شعار من المعرض'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Divider(height: 1),
          ),
          Material(
            color: Colors.transparent,
            child: SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              title: const Text('إظهار العلامة المائية'),
              value: showWatermark,
              onChanged: (value) => setState(() => showWatermark = value),
            ),
          ),
          const SizedBox(height: 8),
          Opacity(
            opacity: showWatermark ? 1 : 0.48,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Expanded(child: Text('الشفافية')),
                    Text(
                      '${(opacity * 100).round()}%',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: opacity.clamp(0.01, 0.30).toDouble(),
                  min: 0.01,
                  max: 0.30,
                  divisions: 29,
                  onChanged: showWatermark
                      ? (value) => setState(() => opacity = value)
                      : null,
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Expanded(child: Text('حجم العلامة المائية')),
                    Text(
                      '${(scale * 100).round()}%',
                      style: TextStyle(
                        color: colors.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: scale.clamp(minimumScale, maximumScale).toDouble(),
                  min: minimumScale,
                  max: maximumScale,
                  divisions: 26,
                  onChanged: showWatermark
                      ? (value) => setState(() => scale = value)
                      : null,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerNamesRow() {
    Widget namedField(String key, String label) => Expanded(
      child: TextField(
        controller: fields[key],
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.center,
        decoration: _modernInputDecoration(label: label),
      ),
    );

    return Row(
      textDirection: TextDirection.rtl,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        namedField('teacher', 'معلم المادة'),
        const SizedBox(width: 10),
        namedField('manager', 'مدير المدرسة'),
      ],
    );
  }

  Future<void> _chooseExamTime() async {
    const durations = [
      '30 دقيقة', '45 دقيقة', 'ساعة واحدة',
      'ساعة و15 دقيقة', 'ساعة ونصف',
      'ساعة و45 دقيقة', 'ساعتان',
      'ساعتان ونصف', 'ثلاث ساعات',
    ];
    final selected = await _chooseFromOptions(
      title: 'اختيار زمن $_documentTerm',
      options: durations,
      currentValue: _selectedExamTime,
    );
    if (selected == null || !mounted) return;
    setState(() => _selectedExamTime = selected);
  }

  String get _dateLabelForTemplate {
    final date = _selectedExamDate;
    if (date == null) return fields['date']!.text;
    return 'التاريخ: ${formatExamDate(date)}';
  }

  void save() {
    final s = widget.initial;
    Navigator.pop(context, ExamSheetSettings(
      headerLines: fields['header']!.text.split('\n').map((v) => v.trim()).where((v) => v.isNotEmpty).toList(),
      gradeLabel: s.gradeLabel,
      subjectLabel: s.subjectLabel,
      dateLabel: _dateLabelForTemplate,
      examDate: _selectedExamDate,
      examTitle: s.examTitle,
      semester: s.semester,
      academicYear: s.academicYear,
      instruction: s.instruction,
      examTime: _selectedExamTime,
      lowerStripQuestionLabel: fields['lowerStripQuestion']!.text,
      lowerStripGradeLabel: fields['lowerStripGrade']!.text,
      gradeQuestionTitle: 'السؤال',
      gradeTotalTitle: 'المجموع',
      gradeQuestionMarkTitle: 'درجة السؤال',
      gradeObtainedMarkTitle: 'الدرجة المستحقة',
      questionGrades: s.questionGrades, // Legacy data retained; capsule labels are authoritative.
      studentNameLabel: 'اسم الطالب:',
      managerName: fields['manager']!.text,
      teacherName: fields['teacher']!.text,
      logoPath: s.logoPath,
      showDefaultLogo: showDefaultLogo,
      showWatermark: showWatermark,
      watermarkOpacity: opacity,
      watermarkScale: scale,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'تنسيق ورقة $_documentTerm',
            style: const TextStyle(fontWeight: FontWeight.w800),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              onPressed: save,
              tooltip: 'حفظ',
              icon: const Icon(Icons.check_rounded),
            ),
          ],
        ),
        body: SafeArea(
          top: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            children: [
              _sectionCard(
                icon: Icons.article_outlined,
                title: 'بيانات الترويسة',
                child: field('header', 'نصوص الترويسة', lines: 5),
              ),
              _sectionCard(
                icon: Icons.calendar_month_outlined,
                title: 'موعد $_documentTerm',
                child: _dateAndTimeRow(),
              ),
              _sectionCard(
                icon: Icons.view_agenda_outlined,
                title: 'السؤال والدرجة',
                child: _questionAndGradeRow(),
              ),
              _logoAndWatermarkSection(),
              _sectionCard(
                icon: Icons.draw_outlined,
                title: 'التوقيعات والتذييل',
                child: _footerNamesRow(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ExamQuestionsPage extends StatefulWidget {
  const ExamQuestionsPage({
    super.key, required this.questions, required this.onEdit,
    required this.onDelete, required this.onReorder, required this.onAdd,
    this.documentType = 'exam',
  });
  final List<ExamElement> questions;
  /// Canonical document kind from ExamDocument ('exam' or 'test').
  final String documentType;
  final ValueChanged<ExamElement> onEdit;
  final Future<bool> Function(ExamElement) onDelete;
  final Future<bool> Function(List<ExamElement>) onReorder;
  final VoidCallback onAdd;

  @override
  State<ExamQuestionsPage> createState() => _ExamQuestionsPageState();
}

class _ExamQuestionsPageState extends State<ExamQuestionsPage> {
  late List<ExamElement> _questions;

  @override
  void initState() {
    super.initState();
    _questions = List<ExamElement>.of(widget.questions);
  }

  @override
  void didUpdateWidget(covariant ExamQuestionsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.questions, widget.questions)) {
      _questions = List<ExamElement>.of(widget.questions);
    }
  }

  String _questionSummary(String rawContent) {
    return switch (parseQuestionContent(rawContent)) {
      PlainQuestionText(:final text) =>
        text.trim().isEmpty ? 'سؤال فارغ' : text,
      OpaqueQuestionPayload() => 'محتوى سؤال محفوظ — لا يمكن عرضه',
      StructuredQuestionPayload(:final payload) => () {
          final attachments = payload.slots.values.expand((items) => items);
          final hasTable = attachments.any(
            (item) => item.kind == QuestionAttachmentKind.table,
          );
          final hasMatching = attachments.any(
            (item) => item.kind == QuestionAttachmentKind.matching,
          );
          final labels = <String>[
            if (hasTable) 'جدول',
            if (hasMatching) 'صل',
          ];
          final text = payload.text.trim();
          if (labels.isEmpty) return text.isEmpty ? 'سؤال فارغ' : text;
          final suffix = 'يتضمن ${labels.join(' و')}';
          return text.isEmpty ? suffix : '$text — $suffix';
        }(),
    };
  }

  Future<void> _confirmDelete(ExamElement question) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => buildExamConfirmationDialog(
        context: dialogContext, title: 'تأكيد حذف السؤال',
        message: 'هل تريد حذف هذا السؤال؟',
        actions: [
          Row(mainAxisSize: MainAxisSize.max, textDirection: TextDirection.rtl, children: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('رجوع')),
            const Spacer(),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف السؤال'),
            ),
          ]),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final id = question.questionGroupId ?? question.id;
    final accepted = await widget.onDelete(question);
    if (!mounted || !accepted) return;
    setState(() => _questions.removeWhere(
      (item) => (item.questionGroupId ?? item.id) == id));
  }

  Future<void> _reorder(int oldIndex, int newIndex) async {
    // onReorderItem already supplies the insertion index after accounting
    // for removal of the item at oldIndex.
    final previous = List<ExamElement>.of(_questions);
    final reordered = List<ExamElement>.of(_questions);
    final moved = reordered.removeAt(oldIndex);
    reordered.insert(newIndex, moved);
    setState(() => _questions = reordered);
    final accepted = await widget.onReorder(List<ExamElement>.unmodifiable(reordered));
    if (!mounted || accepted) return;
    setState(() => _questions = previous);
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(
        title: Text(
          widget.documentType == 'test'
              ? 'إدارة أسئلة الاختبار'
              : 'إدارة أسئلة الامتحان',
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        tooltip: 'إضافة سؤال',
        onPressed: () { Navigator.pop(context); widget.onAdd(); },
        child: const Icon(Icons.add),
      ),
      body: _questions.isEmpty
        ? const Center(child: Text('لا توجد أسئلة حتى الآن'))
        : ReorderableListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _questions.length,
            onReorderItem: _reorder,
            // ReorderableListView paints the dragged proxy in an Overlay.
            // Re-establish RTL at the proxy root while it is detached from
            // this page's inherited Directionality.
            proxyDecorator: (child, index, animation) => AnimatedBuilder(
              animation: animation,
              child: child,
              builder: (context, child) => Material(
                elevation: 6 * animation.value,
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: child!,
                ),
              ),
            ),
            buildDefaultDragHandles: false,
            itemBuilder: (context, index) {
              final question = _questions[index];
              final id = question.questionGroupId ?? question.id;
              return Card(
                key: ValueKey(id),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Row(children: [
                      ReorderableDragStartListener(
                        index: index,
                        child: const Padding(
                          padding: EdgeInsetsDirectional.only(end: 8),
                          child: Icon(Icons.drag_handle, color: Colors.blueGrey),
                        ),
                      ),
                      CircleAvatar(child: Text('${index + 1}')),
                      const SizedBox(width: 10),
                      const Expanded(child: Text('السؤال',
                        style: TextStyle(fontWeight: FontWeight.bold))),
                      IconButton(tooltip: 'حذف السؤال',
                        onPressed: () => _confirmDelete(question),
                        icon: const Icon(Icons.delete_outline, color: Colors.red)),
                    ]),
                    Text(_questionSummary(question.content),
                      maxLines: 4, overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right, textDirection: TextDirection.rtl),
                    const SizedBox(height: 8),
                    FilledButton.tonalIcon(
                      onPressed: () { Navigator.pop(context); widget.onEdit(question); },
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('تعديل السؤال'),
                    ),
                  ]),
                ),
              );
            },
          ),
    ),
  );
}
