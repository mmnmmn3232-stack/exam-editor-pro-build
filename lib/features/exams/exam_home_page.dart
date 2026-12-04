// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import '../../data/exam_database.dart';
import '../../data/legacy_import_service.dart';
import '../../models/exam_document.dart';
import '../editor/exam_editor_page.dart';
import '../settings/settings_page.dart';

class ExamHomePage extends StatefulWidget {
  const ExamHomePage({super.key});
  @override
  State<ExamHomePage> createState() => _ExamHomePageState();
}

class _ExamHomePageState extends State<ExamHomePage> {
  List<ExamDocument> _documents = [];
  bool _loading = true;
  bool _actionsExpanded = false;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final docs = await ExamDatabase.instance.all();
    if (!mounted) return;
    setState(() {
      _documents = docs;
      _loading = false;
    });
  }

  static const Map<String, List<String>> _subjectsByGrade = {
    'الأول الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية (القراءة والكتابة)', 'الرياضيات', 'العلوم'],
    'الثاني الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية (القراءة والكتابة)', 'الرياضيات', 'العلوم'],
    'الثالث الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية (القراءة والكتابة)', 'الرياضيات', 'العلوم'],
    'الرابع الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'الرياضيات', 'العلوم', 'التربية الاجتماعية'],
    'الخامس الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'الرياضيات', 'العلوم', 'التاريخ', 'الجغرافيا', 'التربية الوطنية'],
    'السادس الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'الرياضيات', 'العلوم', 'التاريخ', 'الجغرافيا', 'التربية الوطنية'],
    'السابع الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'اللغة الإنجليزية', 'الرياضيات', 'العلوم', 'التاريخ', 'الجغرافيا', 'التربية الوطنية'],
    'الثامن الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'اللغة الإنجليزية', 'الرياضيات', 'العلوم', 'التاريخ', 'الجغرافيا', 'التربية الوطنية'],
    'التاسع الأساسي': ['القرآن الكريم', 'التربية الإسلامية', 'اللغة العربية', 'اللغة الإنجليزية', 'الرياضيات', 'العلوم', 'التاريخ', 'الجغرافيا', 'التربية الوطنية'],
  };

  Future<void> _create() async {
    final documentType = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          decoration: BoxDecoration(
            color: Theme.of(dialogContext).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 28,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Theme.of(dialogContext).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(19),
                ),
                child: Icon(
                  Icons.description_rounded,
                  size: 30,
                  color: Theme.of(dialogContext).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'اختر نوع المستند',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'حدد نوع المستند الذي تريد إنشاءه',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(dialogContext).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Expanded(
                    child: _DocumentTypeChoice(
                      title: 'امتحان',
                      subtitle: 'امتحان دراسي',
                      icon: Icons.assignment_outlined,
                      onTap: () => Navigator.pop(dialogContext, 'exam'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _DocumentTypeChoice(
                      title: 'اختبار',
                      subtitle: 'اختبار قصير',
                      icon: Icons.quiz_outlined,
                      onTap: () => Navigator.pop(dialogContext, 'test'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (documentType == null || !mounted) return;

    final language = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          decoration: BoxDecoration(
            color: Theme.of(dialogContext).colorScheme.surface,
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 28,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: Theme.of(dialogContext).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(19),
                ),
                child: Icon(
                  Icons.translate_rounded,
                  size: 30,
                  color: Theme.of(dialogContext).colorScheme.primary,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'اختر لغة الامتحان',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 6),
              Text(
                'حدد لغة واتجاه مساحة الأسئلة',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(dialogContext).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Expanded(
                    child: _ExamLanguageChoice(
                      title: 'امتحان عربي',
                      subtitle: 'من اليمين إلى اليسار',
                      icon: Icons.format_textdirection_r_to_l_rounded,
                      onTap: () => Navigator.pop(dialogContext, 'ar'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ExamLanguageChoice(
                      title: 'English exam',
                      subtitle: 'Left to right',
                      icon: Icons.format_textdirection_l_to_r_rounded,
                      onTap: () => Navigator.pop(dialogContext, 'en'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (language == null || !mounted) return;

    final name = TextEditingController();
    final year = TextEditingController(text: documentType == 'exam' ? '2026/2027' : '2026');
    String? grade, subject, semester, month, error;
    const months = <String>[
      'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
      'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
    ];
    final details = await showDialog<Map<String, String>>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialog) => AlertDialog(
          title: Text(documentType == 'test' ? 'بيانات الاختبار الجديد' : 'بيانات الامتحان الجديد'),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              DropdownButtonFormField<String>(
                initialValue: grade,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'الصف'),
                items: _subjectsByGrade.keys.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: (v) => setDialog(() { grade = v; subject = null; error = null; }),
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: subject,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'المادة'),
                items: (grade == null ? const <String>[] : _subjectsByGrade[grade]!)
                    .map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                onChanged: grade == null ? null : (v) => setDialog(() { subject = v; error = null; }),
              ),
              const SizedBox(height: 10),
              if (documentType == 'test') ...[
                DropdownButtonFormField<String>(
                  initialValue: month,
                  isExpanded: true,
                  decoration: const InputDecoration(labelText: 'شهر الاختبار'),
                  items: months.map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
                  onChanged: (v) => setDialog(() { month = v; error = null; }),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: year,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'السنة'),
                ),
              ] else ...[
                DropdownButtonFormField<String>(
                  initialValue: semester,
                  decoration: const InputDecoration(labelText: 'الفترة الدراسية'),
                  items: const [
                    DropdownMenuItem(value: 'الأول', child: Text('الفصل الأول')),
                    DropdownMenuItem(value: 'الثاني', child: Text('الفصل الثاني')),
                  ],
                  onChanged: (v) => setDialog(() { semester = v; error = null; }),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: year,
                  decoration: const InputDecoration(labelText: 'العام الدراسي'),
                ),
              ],
              const SizedBox(height: 10),
              TextField(
                controller: name,
                decoration: InputDecoration(
                  labelText: documentType == 'test' ? 'اسم الاختبار / ملف PDF' : 'اسم الامتحان / ملف PDF',
                ),
              ),
              if (error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(error!, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
                ),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('إلغاء')),
            FilledButton(
              onPressed: () async {
                final documentName = name.text.trim();
                final periodYear = year.text.trim();
                final invalidFileName = RegExp(r'[\\/:*?"<>|]').hasMatch(documentName);
                if (grade == null ||
                    subject == null ||
                    documentName.isEmpty ||
                    periodYear.isEmpty ||
                    (documentType == 'test' ? month == null : semester == null)) {
                  setDialog(() => error = 'أكمل جميع البيانات المطلوبة.');
                  return;
                }
                if (invalidFileName) {
                  setDialog(() => error = 'استخدم اسماً صالحاً لملف PDF، دون / أو \\ أو رموز أسماء الملفات المحظورة.');
                  return;
                }
                if (await ExamDatabase.instance.titleExists(documentName)) {
                  if (ctx.mounted) setDialog(() => error = 'هذا الاسم مستخدم بالفعل بين الاختبارات والامتحانات المحفوظة.');
                  return;
                }
                if (ctx.mounted) {
                  Navigator.pop(ctx, {
                    'title': documentName,
                    'grade': grade!,
                    'subject': subject!,
                    'period': documentType == 'test' ? month! : semester!,
                    'year': periodYear,
                    'month': month ?? '',
                  });
                }
              },
              child: Text(documentType == 'test' ? 'إنشاء الاختبار' : 'إنشاء الامتحان'),
            ),
          ],
        ),
      ),
    );
    name.dispose();
    year.dispose();
    if (details == null || !mounted) return;

    final doc = ExamDocument(
      id: const Uuid().v4(),
      title: details['title']!,
      subject: details['subject']!,
      grade: details['grade']!,
      createdAt: DateTime.now(),
      examLanguage: language,
      documentType: documentType,
      testMonth: details['month']!.isEmpty ? null : details['month'],
      sheetSettings: ExamSheetSettings(
        semester: documentType == 'exam' ? details['period']! : '',
        academicYear: details['year']!,
      ),
    );
    await ExamDatabase.instance.save(doc);
    if (!mounted) return;
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExamEditorPage(document: doc)));
    await _reload();
  }

  Future<void> _uploadFile() async {
    final doc = ExamDocument(
      id: const Uuid().v4(),
      title: 'ملف PDF مستورد',
      subject: '',
      createdAt: DateTime.now(),
    );
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamEditorPage(document: doc, startWithPdfImport: true),
    ));
    await _reload();
  }

  // Kept for legacy-import compatibility; intentionally no longer exposed in the home menu.
  // ignore: unused_element
  Future<void> _importLegacy() async {
    try {
      final result = await LegacyImportService.pickAndImport();
      if (!mounted || result == null) return;
      await _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(
          'تم استيراد ${result.importedDocuments} امتحان و${result.importedQuestions} سؤال'
          '${result.skippedDocuments > 0 ? '، وتجاوز ${result.skippedDocuments} سجل غير مكتمل' : ''}.',
        )),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر الاستيراد: $error')),
      );
    }
  }

  Future<void> _open(ExamDocument doc) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamEditorPage(document: doc),
    ));
    await _reload();
  }

  Widget _menuOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Material(
      color: Theme.of(context).colorScheme.surface,
      elevation: 5,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, color: Theme.of(context).colorScheme.primary, size: 21),
            const SizedBox(width: 12),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
          ]),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(
            58 + MediaQuery.paddingOf(context).top,
          ),
          child: AnnotatedRegion<SystemUiOverlayStyle>(
            value: const SystemUiOverlayStyle(
              statusBarColor: Color(0xFF303B49),
              statusBarIconBrightness: Brightness.light,
              statusBarBrightness: Brightness.dark,
            ),
            child: Container(
              decoration: const BoxDecoration(
              color: Color(0xFF303B49),
              border: Border(
                bottom: BorderSide(color: Color(0xFF3B8294), width: 2),
              ),
            ),
            padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top),
            child: AppBar(
                primary: false,
                systemOverlayStyle: const SystemUiOverlayStyle(
                  statusBarColor: Color(0xFF303B49),
                  statusBarIconBrightness: Brightness.light,
                  statusBarBrightness: Brightness.dark,
                  systemNavigationBarColor: Color(0xFF30363E),
                  systemNavigationBarIconBrightness: Brightness.light,
                ),
                automaticallyImplyLeading: false,
                centerTitle: true,
                toolbarHeight: 58,
                backgroundColor: const Color(0xFF303B49),
                foregroundColor: Colors.white,
                elevation: 0,
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                title: Text(
                  'إمتحاناتي',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.2,
                    color: Colors.white,
                  ),
                ),
                actions: const [SizedBox(width: 8)],
              ),
            ),
            ),
          ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        floatingActionButton: Directionality(
          // Keep the action stack physically right-aligned in the Arabic-only app.
          textDirection: TextDirection.rtl,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutCubic,
              alignment: Alignment.bottomRight,
              child: _actionsExpanded
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _menuOption(
                          icon: Icons.settings_outlined,
                          label: 'الإعدادات',
                          onTap: () async {
                            setState(() => _actionsExpanded = false);
                            await Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const SettingsPage()),
                            );
                            await _reload();
                          },
                        ),
                        _menuOption(
                          icon: Icons.upload_file_rounded,
                          label: 'رفع ملف',
                          onTap: () { setState(() => _actionsExpanded = false); _uploadFile(); },
                        ),
                        _menuOption(
                          icon: Icons.add_rounded,
                          label: 'إنشاء جديد',
                          onTap: () { setState(() => _actionsExpanded = false); _create(); },
                        ),
                        const SizedBox(height: 12),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
            FloatingActionButton(
              heroTag: 'home-actions-menu',
              tooltip: 'فتح قائمة الإجراءات',
              onPressed: () => setState(() => _actionsExpanded = !_actionsExpanded),
              child: AnimatedRotation(
                turns: _actionsExpanded ? 0.125 : 0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                child: const Icon(Icons.add_rounded, size: 30),
              ),
            ),
            ],
          ),
        ),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : _documents.isEmpty
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.description_outlined,
                            size: 64, color: Colors.blueGrey),
                        const SizedBox(height: 12),
                        Text('لا توجد امتحانات بعد'),
                        const SizedBox(height: 6),
                        Text(
                          'أنشئ امتحانك الأول للبدء',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: _documents.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final doc = _documents[index];
                      return Card(
                        child: ListTile(
                          leading: const CircleAvatar(
                              child: Icon(Icons.article_outlined)),
                          title: Text(doc.title),
                          subtitle: Text([doc.subject, doc.grade].where((value) => value.isNotEmpty).join(' • ')),
                          trailing: const Icon(Icons.chevron_left),
                          onTap: () => _open(doc),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}

class _ExamLanguageChoice extends StatelessWidget {
  const _ExamLanguageChoice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 17),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 28, color: scheme.primary),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DocumentTypeChoice extends StatelessWidget {
  const _DocumentTypeChoice({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 17),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 28, color: scheme.primary),
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
