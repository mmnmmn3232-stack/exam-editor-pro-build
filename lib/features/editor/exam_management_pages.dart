// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../../models/exam_document.dart';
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
  DateTime? _selectedExamDate;

  @override
  void initState() {
    super.initState();
    final s = widget.initial;
    fields = {
      'header': TextEditingController(text: s.headerLines.join('\n')),
      'date': TextEditingController(text: s.dateLabel),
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
    _selectedExamDate = _parseStoredDate(s.dateLabel);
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
                    trailing: selected                        ? const Icon(Icons.check_circle, color: Color(0xFF51418B))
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

  DateTime? _parseStoredDate(String raw) {
    const western = '0123456789';
    const eastern = '٠١٢٣٤٥٦٧٨٩';
    final normalized = raw.split('').map((character) {
      final index = eastern.indexOf(character);
      return index < 0 ? character : western[index];
    }).join();
    final match = RegExp(r'(\d{1,2})/(\d{1,2})/(\d{4})').firstMatch(normalized);
    if (match == null) return null;
    return DateTime.tryParse(
      '${match.group(3)}-${match.group(2)!.padLeft(2, '0')}-${match.group(1)!.padLeft(2, '0')}',
    );
  }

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
      final day = arabicIndicDigits(picked.day.toString().padLeft(2, '0'));
      final month = arabicIndicDigits(picked.month.toString().padLeft(2, '0'));
      final year = arabicIndicDigits(picked.year.toString());
      fields['date']!.text = 'التاريخ: $day/$month/$year';
    });
  }

  Widget _datePickerTile() {
    final date = _selectedExamDate;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: _chooseExamDate,
          child: InputDecorator(
            decoration: const InputDecoration(
              labelText: 'تاريخ الامتحان',
              border: OutlineInputBorder(),
              suffixIcon: Icon(Icons.calendar_month_outlined),
            ),
            child: Text(
              date == null ? 'لم يُحدد بعد' : formatArabicExamDate(date),
              textAlign: TextAlign.right,
              style: TextStyle(
                color: date == null
                    ? Theme.of(context).colorScheme.onSurfaceVariant
                    : Theme.of(context).colorScheme.onSurface,
              ),
            ),
          ),
        ),
      ),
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

  void save() {
    final s = widget.initial;
    Navigator.pop(context, ExamSheetSettings(
      headerLines: fields['header']!.text.split('\n').map((v) => v.trim()).where((v) => v.isNotEmpty).toList(),
      gradeLabel: s.gradeLabel,
      subjectLabel: s.subjectLabel,
      dateLabel: fields['date']!.text,
      examTitle: s.examTitle,
      semester: s.semester,
      academicYear: s.academicYear,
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
        _datePickerTile(),
        const Divider(height: 28),
        const Text('تعليمات الامتحان', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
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
  void initState() {    super.initState();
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