// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../app/app_locale.dart';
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

  Future<void> _create() async {
    final examLanguage = await showDialog<String>(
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
            boxShadow: const [BoxShadow(color: Color(0x26000000), blurRadius: 28, offset: Offset(0, 12))],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 58, height: 58,
                decoration: BoxDecoration(
                  color: Theme.of(dialogContext).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(19),
                ),
                child: Icon(Icons.translate_rounded, size: 30,
                    color: Theme.of(dialogContext).colorScheme.primary),
              ),
              const SizedBox(height: 16),
              const Text('اختر لغة الامتحان', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text('حدد لغة واتجاه مساحة الأسئلة', textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12,
                      color: Theme.of(dialogContext).colorScheme.onSurfaceVariant)),
              const SizedBox(height: 22),
              Row(
                textDirection: TextDirection.rtl,
                children: [
                  Expanded(child: _ExamLanguageChoice(
                    title: 'امتحان عربي', subtitle: 'من اليمين إلى اليسار',
                    icon: Icons.format_textdirection_r_to_l_rounded,
                    onTap: () => Navigator.pop(dialogContext, 'ar'),
                  )),
                  const SizedBox(width: 12),
                  Expanded(child: _ExamLanguageChoice(
                    title: 'English exam', subtitle: 'Left to right',
                    icon: Icons.format_textdirection_l_to_r_rounded,
                    onTap: () => Navigator.pop(dialogContext, 'en'),
                  )),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (examLanguage == null || !mounted) return;
    final now = DateTime.now();
    final doc = ExamDocument(
      id: const Uuid().v4(),
      title: AppLocale.text('امتحان جديد', 'New exam'),
      subject: AppLocale.text('المادة', 'Subject'),
      createdAt: now,
      examLanguage: examLanguage,
    );
    await ExamDatabase.instance.save(doc);
    if (!mounted) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamEditorPage(document: doc),
    ));
    await _reload();
  }

  Future<void> _uploadFile() async {
    final doc = ExamDocument(
      id: const Uuid().v4(),
      title: AppLocale.text('ملف PDF مستورد', 'Imported PDF'),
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
    final english = AppLocale.languageCode.value == 'en';
    return Directionality(
      textDirection: english ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          centerTitle: true,
          toolbarHeight: 70,
          backgroundColor: const Color(0xFF303B49),
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: Colors.black38,
          surfaceTintColor: Colors.transparent,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              bottom: Radius.circular(18),
            ),
            side: BorderSide(
              color: Color(0xFF465568),
              width: 0.8,
            ),
          ),
          title: Text(
            AppLocale.text('إمتحاناتي', 'My Exams'),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.2,
              color: Colors.white,
            ),
          ),
          actions: const [SizedBox(width: 8)],
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
        floatingActionButton: Column(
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
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _menuOption(
                          icon: Icons.settings_outlined,
                          label: AppLocale.text('الإعدادات', 'Settings'),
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
                          label: AppLocale.text('رفع ملف', 'Upload file'),
                          onTap: () { setState(() => _actionsExpanded = false); _uploadFile(); },
                        ),
                        _menuOption(
                          icon: Icons.add_rounded,
                          label: AppLocale.text('إنشاء امتحان جديد', 'Create new exam'),
                          onTap: () { setState(() => _actionsExpanded = false); _create(); },
                        ),
                        const SizedBox(height: 12),
                      ],
                    )
                  : const SizedBox.shrink(),
            ),
            FloatingActionButton(
              heroTag: 'home-actions-menu',
              tooltip: AppLocale.text('فتح قائمة الإجراءات', 'Open actions'),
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
                        Text(AppLocale.text(
                            'لا توجد امتحانات بعد', 'No exams yet')),
                        const SizedBox(height: 6),
                        Text(
                          AppLocale.text(
                            'أنشئ امتحانك الأول للبدء',
                            'Create your first exam to get started',
                          ),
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
    required this.title, required this.subtitle, required this.icon, required this.onTap,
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
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 28, color: scheme.primary),
            const SizedBox(height: 10),
            Text(title, textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
            const SizedBox(height: 5),
            Text(subtitle, textAlign: TextAlign.center,
                style: TextStyle(fontSize: 10, color: scheme.onSurfaceVariant)),
          ]),
        ),
      ),
    );
  }
}
