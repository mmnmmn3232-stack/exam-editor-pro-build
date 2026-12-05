// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../../models/exam_document.dart';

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
  const ExamSheetSettingsPage({super.key, required this.initial, this.isEnglish = false, required this.onPickLogo, required this.onRemoveLogo, required this.questionCount, required this.pageCount});
  final ExamSheetSettings initial;
  final bool isEnglish;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;
  final int questionCount;
  final int pageCount;

  @override
  State<ExamSheetSettingsPage> createState() => _ExamSheetSettingsPageState();
}

class _ExamSheetSettingsPageState extends State<ExamSheetSettingsPage> {
  late final Map<String, TextEditingController> fields;
  late bool showWatermark;
  late double opacity;
  late double scale;

  @override
  void initState() {
    super.initState();
    final s = widget.initial;
    fields = {
      'header': TextEditingController(text: s.headerLines.join('\n')),
      'grade': TextEditingController(text: s.gradeLabel),
      'subject': TextEditingController(text: s.subjectLabel),
      'date': TextEditingController(text: s.dateLabel),
      'title': TextEditingController(text: s.examTitle),
      'semester': TextEditingController(text: s.semester),
      'year': TextEditingController(text: s.academicYear),
      'instruction': TextEditingController(text: s.instruction),
      'time': TextEditingController(text: s.examTime),
      'lowerStripQuestion': TextEditingController(text: s.lowerStripQuestionLabel),
      'lowerStripGrade': TextEditingController(text: s.lowerStripGradeLabel),
      'scoreQuestion': TextEditingController(text: s.gradeQuestionTitle),
      'scoreTotal': TextEditingController(text: s.gradeTotalTitle),
      'scorePerQuestion': TextEditingController(text: s.gradeQuestionMarkTitle),
      'scoreObtained': TextEditingController(text: s.gradeObtainedMarkTitle),
      'student': TextEditingController(text: s.studentNameLabel),
      'manager': TextEditingController(text: s.managerName),
      'teacher': TextEditingController(text: s.teacherName),
    };
    showWatermark = s.showWatermark;
    opacity = s.watermarkOpacity;
    scale = s.watermarkScale;
  }

  @override
  void dispose() {
    for (final controller in fields.values) { controller.dispose(); }
    super.dispose();
  }

  Widget field(String key, String label, {int lines = 1}) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: fields[key],
      minLines: lines,
      maxLines: lines == 1 ? 1 : lines,
      textDirection: widget.isEnglish ? TextDirection.ltr : TextDirection.rtl,
      textAlign: widget.isEnglish ? TextAlign.left : TextAlign.right,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
    ),
  );


  Future<String?> _chooseFromOptions({
    required String title,
    required List<String> options,
    String? currentValue,
  }) => showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (sheetContext) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.72,
      minChildSize: 0.42,
      maxChildSize: 0.92,
      builder: (context, scrollController) => Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 42, height: 5,
              decoration: BoxDecoration(
                color: const Color(0xFFD5D9E2),
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
              child: Row(
                children: [
                  const Icon(Icons.list_alt_rounded, color: Color(0xFF51418B)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(title, style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w800,
                  ))),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                controller: scrollController,
                padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                itemCount: options.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final option = options[index];
                  final selected = option == currentValue;
                  return ListTile(
                    dense: true,
                    title: Text(option, textAlign: TextAlign.right),
                    trailing: selected
                        ? const Icon(Icons.check_circle, color: Color(0xFF51418B))
                        : const Icon(Icons.chevron_left_rounded),
                    onTap: () => Navigator.pop(sheetContext, option),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Future<void> _chooseGrade() async {
    const grades = [
      'الصف: الأول الأساسي', 'الصف: الثاني الأساسي',
      'الصف: الثالث الأساسي', 'الصف: الرابع الأساسي',
      'الصف: الخامس الأساسي', 'الصف: السادس الأساسي',
      'الصف: السابع الأساسي', 'الصف: الثامن الأساسي',
      'الصف: التاسع الأساسي', 'الصف: الأول الثانوي',
      'الصف: الثاني الثانوي', 'الصف: الثالث الثانوي',
    ];
    final selected = await _chooseFromOptions(
      title: 'اختيار الصف الدراسي',
      options: grades,
      currentValue: fields['grade']!.text,
    );
    if (selected == null || !mounted) return;
    fields['grade']!.text = selected;
    setState(() {});
  }

  Future<void> _chooseSubject() async {
    const subjects = [
      'القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية',
      'اللغة الإنجليزية', 'الرياضيات', 'العلوم',
      'الفيزياء', 'الكيمياء', 'الأحياء',
      'الاجتماعيات', 'التاريخ', 'الجغرافيا',
      'التربية الوطنية', 'الفلسفة والمنطق', 'علم الاجتماع',
      'علم النفس', 'الحاسوب', 'التربية الفنية',
      'التربية البدنية', 'المهارات الحياتية والأسرية',
      'التربية المهنية', 'اللغة الفرنسية',
    ];
    final current = fields['subject']!.text;
    final selected = await _chooseFromOptions(
      title: 'اختيار المادة الدراسية',
      options: subjects,
      currentValue: current.contains(':')
          ? current.substring(current.indexOf(':') + 1).trim()
          : current.trim(),
    );
    if (selected == null || !mounted) return;
    fields['subject']!.text = 'المادة: $selected';
    setState(() {});
  }

  Future<void> _chooseExamDate() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    const lastAllowedYear = 2030;
    DateTime initialDate = today;
    final raw = fields['date']!.text;
    final match = RegExp(r'(\d{1,2})/(\d{1,2})/(\d{4})').firstMatch(raw);
    if (match != null) {
      final parsed = DateTime.tryParse(
        '${match.group(3)}-${match.group(2)!.padLeft(2, '0')}-${match.group(1)!.padLeft(2, '0')}',
      );
      if (parsed != null && !parsed.isBefore(today) &&
          !parsed.isAfter(DateTime(lastAllowedYear, 12, 31))) {
        initialDate = parsed;
      }
    }
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: DateTime(lastAllowedYear, 12, 31),
      helpText: 'اختر تاريخ الامتحان',
      cancelText: 'إلغاء',
      confirmText: 'اعتماد',
    );
    if (picked == null || !mounted) return;
    final day = picked.day.toString().padLeft(2, '0');
    final month = picked.month.toString().padLeft(2, '0');
    fields['date']!.text = 'التاريخ: $day/$month/${picked.year}';
    setState(() {});
  }

  Future<void> _chooseExamTime() async {
    const durations = [
      '30 دقيقة', '45 دقيقة', 'ساعة واحدة',
      'ساعة و15 دقيقة', 'ساعة ونصف',
      'ساعة و45 دقيقة', 'ساعتان',
      'ساعتان ونصف', 'ثلاث ساعات',
    ];
    final selected = await _chooseFromOptions(
      title: 'اختيار زمن الاختبار',
      options: durations,
      currentValue: fields['time']!.text,
    );
    if (selected == null || !mounted) return;
    fields['time']!.text = selected;
    setState(() {});
  }

  Widget _pickerButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(44),
        alignment: Alignment.centerRight,
      ),
    ),
  );

  Future<void> _chooseExamTitle() async {
    const months = [
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.48,
        maxChildSize: 0.94,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 42, height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFD5D9E2),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              const Padding(
                padding: EdgeInsets.fromLTRB(18, 16, 18, 6),
                child: Row(
                  children: [
                    Icon(Icons.event_note_rounded, color: Color(0xFF51418B)),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'اختيار عبارة الاختبار',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 18),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'اختر نوع الاختبار أو الشهر والسنة، وستُدرج العبارة تلقائيًا في الترويسة.',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView(
                  controller: scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  children: [
                    const _ExamTitleSectionHeading('امتحانات الفصل الدراسي'),
                    for (var startYear = 2026; startYear <= 2029; startYear++)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        elevation: 0,
                        color: const Color(0xFFF6F5FA),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'العام الدراسي ${startYear + 1}/$startYear م',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final semester in ['الأول', 'الثاني'])
                                    ActionChip(
                                      avatar: const Icon(Icons.school_outlined, size: 17),
                                      label: Text('الفصل $semester'),
                                      onPressed: () => Navigator.pop(
                                        sheetContext,
                                        'امتحان الفصل الدراسي\n${semester == 'الأول' ? 'الأول' : 'الثاني'} ${startYear + 1}/$startYear م',
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    const SizedBox(height: 10),
                    const _ExamTitleSectionHeading('الاختبارات الشهرية'),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        'من ديسمبر 2026 م حتى ديسمبر 2030 م',
                        style: TextStyle(fontSize: 12, color: Colors.black54),
                      ),
                    ),
                    for (var year = 2026; year <= 2030; year++)
                      Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        elevation: 0,
                        color: const Color(0xFFF6F5FA),
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                'السنة $year م',
                                style: const TextStyle(fontWeight: FontWeight.w700),
                              ),
                              const SizedBox(height: 8),
                              Wrap(
                                spacing: 7,
                                runSpacing: 7,
                                children: [
                                  for (var monthIndex = 0; monthIndex < 12; monthIndex++)
                                    if ((year != 2026 || monthIndex == 11))
                                      ActionChip(
                                        label: Text(months[monthIndex]),
                                        onPressed: () => Navigator.pop(
                                          sheetContext,
                                          'اختبار شهر ${months[monthIndex]}\n$year م',
                                        ),
                                      ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (selected == null || !mounted) return;
    fields['title']!.text = selected;
    setState(() {});
  }

  void save() {
    final s = widget.initial;
    Navigator.pop(context, ExamSheetSettings(
      headerLines: fields['header']!.text.split('\n').map((v) => v.trim()).where((v) => v.isNotEmpty).toList(),
      gradeLabel: fields['grade']!.text,
      subjectLabel: fields['subject']!.text,
      dateLabel: fields['date']!.text,
      examTitle: fields['title']!.text,
      semester: fields['semester']!.text,
      academicYear: fields['year']!.text,
      instruction: fields['instruction']!.text,
      examTime: fields['time']!.text,
      lowerStripQuestionLabel: fields['lowerStripQuestion']!.text,
      lowerStripGradeLabel: fields['lowerStripGrade']!.text,
      gradeQuestionTitle: fields['scoreQuestion']!.text,
      gradeTotalTitle: fields['scoreTotal']!.text,
      gradeQuestionMarkTitle: fields['scorePerQuestion']!.text,
      gradeObtainedMarkTitle: fields['scoreObtained']!.text,
      questionGrades: s.questionGrades, // Legacy data retained; capsule labels are authoritative.
      studentNameLabel: fields['student']!.text,
      managerName: fields['manager']!.text,
      teacherName: fields['teacher']!.text,
      logoPath: s.logoPath,
      showWatermark: showWatermark,
      watermarkOpacity: opacity,
      watermarkScale: scale,
    ));
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('تنسيق ورقة الامتحان'), actions: [
        IconButton(onPressed: save, tooltip: 'حفظ', icon: const Icon(Icons.check)),
      ]),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('بيانات الترويسة', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        field('header', 'أسطر الترويسة (كل سطر منفصل)', lines: 5),
        field('grade', 'الصف الدراسي'),
        _pickerButton(label: 'اختيار الصف من القائمة', icon: Icons.school_outlined, onPressed: _chooseGrade),
        field('subject', 'المادة الدراسية'),
        _pickerButton(label: 'اختيار المادة من القائمة', icon: Icons.menu_book_outlined, onPressed: _chooseSubject),
        field('date', 'تاريخ الامتحان'),
        _pickerButton(label: 'اختيار التاريخ من تقويم الهاتف', icon: Icons.calendar_month_outlined, onPressed: _chooseExamDate),
        const Divider(height: 28),
        const Text('عنوان وتعليمات الامتحان', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: _chooseExamTitle,
          icon: const Icon(Icons.expand_circle_down_outlined),
          label: const Text('اختيار عبارة الاختبار من القائمة'),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size.fromHeight(46),
            alignment: Alignment.centerRight,
          ),
        ),
        const SizedBox(height: 10),
        field('title', 'عنوان الاختبار (يمكن تعديله يدويًا)', lines: 2),
        field('semester', 'الفصل الدراسي'),
        field('year', 'العام الدراسي'),
        field('instruction', 'تعليمات الإجابة'),
        field('time', 'زمن الاختبار'),
        _pickerButton(label: 'اختيار زمن الاختبار المعتمد', icon: Icons.schedule_rounded, onPressed: _chooseExamTime),
        field('student', 'تسمية حقل الطالب'),
        const Divider(height: 28),
        const Text('الدرجات والتذييل', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Text('السؤال والدرجة', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        field('lowerStripQuestion', 'نص مربع السؤال'),
        field('lowerStripGrade', 'نص مربع الدرجة'),
        const SizedBox(height: 8),
        const Text('عناوين جدول الدرجات', style: TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        field('scoreQuestion', 'عنوان عمود الأسئلة'),
        field('scoreTotal', 'عنوان عمود المجموع'),
        field('scorePerQuestion', 'عنوان خانة درجة السؤال'),
        field('scoreObtained', 'عنوان خانة الدرجة المستحقة'),
        const Text(
          'تُعرض درجات الأسئلة في الشبكة تلقائيًا من كبسولات الدرجات بجانب الأسئلة.',
          style: TextStyle(color: Colors.black54),
        ),
        const Divider(height: 24),
        const Text('بيانات التذييل والشعار', style: TextStyle(fontWeight: FontWeight.w700)),
        field('manager', 'مدير المدرسة'),
        field('teacher', 'معلم المادة'),
        OutlinedButton.icon(onPressed: widget.onPickLogo, icon: const Icon(Icons.image_outlined), label: const Text('اختيار شعار المدرسة')),
        TextButton.icon(onPressed: widget.onRemoveLogo, icon: const Icon(Icons.delete_outline), label: const Text('إزالة الشعار')),
        SwitchListTile(contentPadding: EdgeInsets.zero, title: const Text('إظهار العلامة المائية'), value: showWatermark, onChanged: (v) => setState(() => showWatermark = v)),
        Text('شفافية العلامة المائية: ${(opacity * 100).round()}%'),
        Slider(value: opacity.clamp(0.01, 0.30), min: 0.01, max: 0.30, divisions: 29, onChanged: showWatermark ? (v) => setState(() => opacity = v) : null),
        Text('حجم العلامة المائية: ${(scale * 100).round()}%'),
        Slider(value: scale.clamp(0.4, 1.5), min: 0.4, max: 1.5, divisions: 22, onChanged: showWatermark ? (v) => setState(() => scale = v) : null),
        const SizedBox(height: 20),
        FilledButton.icon(onPressed: save, icon: const Icon(Icons.save_outlined), label: const Text('حفظ التعديلات')),
      ]),
    ),
  );
}

class _ExamTitleSectionHeading extends StatelessWidget {
  const _ExamTitleSectionHeading(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(2, 14, 2, 8),
    child: Text(
      title,
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w800,
        color: Color(0xFF40336F),
      ),
    ),
  );
}

class ExamQuestionsPage extends StatefulWidget {
  const ExamQuestionsPage({super.key, required this.questions, required this.onEdit, required this.onDelete, required this.onAdd});
  final List<ExamElement> questions;
  final ValueChanged<ExamElement> onEdit;
  final ValueChanged<ExamElement> onDelete;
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

  Future<void> _confirmDelete(ExamElement question) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => buildExamConfirmationDialog(
        context: dialogContext,
        title: 'تأكيد حذف السؤال',
        message: 'هل تريد حذف هذا السؤال؟',
        actions: [
          Row(
            mainAxisSize: MainAxisSize.max,
            textDirection: TextDirection.rtl,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('رجوع'),
              ),
              const Spacer(),
              FilledButton(
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                onPressed: () => Navigator.pop(dialogContext, true),
                child: const Text('حذف السؤال'),
              ),
            ],
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final groupId = question.questionGroupId ?? question.id;
    widget.onDelete(question);
    setState(() {
      _questions.removeWhere(
        (item) => (item.questionGroupId ?? item.id) == groupId,
      );
    });
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('إدارة أسئلة الامتحان')),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
      floatingActionButton: FloatingActionButton(
        tooltip: 'إضافة سؤال',
        onPressed: () { Navigator.pop(context); widget.onAdd(); },
        child: const Icon(Icons.add),
      ),
      body: _questions.isEmpty
        ? const Center(child: Text('لا توجد أسئلة حتى الآن'))
        : ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: _questions.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final q = _questions[index];
            return Card(child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  CircleAvatar(child: Text('${index + 1}')),
                  const SizedBox(width: 10),
                  const Expanded(child: Text('السؤال', style: TextStyle(fontWeight: FontWeight.bold))),
                  IconButton(
                    tooltip: 'حذف السؤال',
                    onPressed: () => _confirmDelete(q),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                  ),
                ]),
                Text(q.content.trim().isEmpty ? 'سؤال فارغ' : q.content, maxLines: 4, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right, textDirection: TextDirection.rtl),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(onPressed: () { Navigator.pop(context); widget.onEdit(q); }, icon: const Icon(Icons.edit_outlined), label: const Text('تعديل السؤال')),
              ]),
            ));
          },
        ),
    ),
  );
}
