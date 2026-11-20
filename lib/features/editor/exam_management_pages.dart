// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../../models/exam_document.dart';

class ExamSheetSettingsPage extends StatefulWidget {
  const ExamSheetSettingsPage({super.key, required this.initial, required this.onPickLogo, required this.onRemoveLogo});
  final ExamSheetSettings initial;
  final VoidCallback onPickLogo;
  final VoidCallback onRemoveLogo;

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
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      decoration: InputDecoration(labelText: label, border: const OutlineInputBorder()),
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
                                        'امتحان الفصل الدراسي\\n${semester == 'الأول' ? 'الأول' : 'الثاني'} ${startYear + 1}/$startYear م',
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
                                          'اختبار شهر ${months[monthIndex]}\\n$year م',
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
        field('grade', 'حقل الصف'),
        field('subject', 'حقل المادة'),
        field('date', 'حقل التاريخ'),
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
        field('student', 'تسمية حقل الطالب'),
        const Divider(height: 28),
        const Text('الدرجات والتذييل', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Text('خانات الدرجات في القالب تبقى فارغة ليملأها المعلم.'),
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

class ExamQuestionsPage extends StatelessWidget {
  const ExamQuestionsPage({super.key, required this.questions, required this.onEdit, required this.onDelete, required this.onAdd});
  final List<ExamElement> questions;
  final ValueChanged<ExamElement> onEdit;
  final ValueChanged<ExamElement> onDelete;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('إدارة أسئلة الامتحان')),
      floatingActionButton: FloatingActionButton.extended(onPressed: () { Navigator.pop(context); onAdd(); }, icon: const Icon(Icons.add), label: const Text('إضافة سؤال')),
      body: questions.isEmpty
        ? const Center(child: Text('لا توجد أسئلة حتى الآن'))
        : ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: questions.length,
          separatorBuilder: (_, __) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            final q = questions[index];
            return Card(child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  CircleAvatar(child: Text('${index + 1}')),
                  const SizedBox(width: 10),
                  const Expanded(child: Text('السؤال', style: TextStyle(fontWeight: FontWeight.bold))),
                  IconButton(tooltip: 'حذف السؤال', onPressed: () => onDelete(q), icon: const Icon(Icons.delete_outline, color: Colors.red)),
                ]),
                Text(q.content.trim().isEmpty ? 'سؤال فارغ' : q.content, maxLines: 4, overflow: TextOverflow.ellipsis, textAlign: TextAlign.right, textDirection: TextDirection.rtl),
                const SizedBox(height: 8),
                FilledButton.tonalIcon(onPressed: () { Navigator.pop(context); onEdit(q); }, icon: const Icon(Icons.edit_outlined), label: const Text('تعديل السؤال')),
              ]),
            ));
          },
        ),
    ),
  );
}
