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
      builder: (dialogContext) => AlertDialog(
        title: const Text('نوع الامتحان / Exam language'),
        content: const Text('اختر لغة واتجاه منطقة الأسئلة.\nChoose the question language and direction.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, 'ar'),
            child: const Text('امتحان عربي'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, 'en'),
            child: const Text('English exam'),
          ),
        ],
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

  @override
  Widget build(BuildContext context) {
    final english = AppLocale.languageCode.value == 'en';
    return Directionality(
      textDirection: english ? TextDirection.ltr : TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          title: Text(
            AppLocale.text('محرر الامتحانات', 'Exam Editor'),
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'استيراد بيانات التطبيق القديم',
              icon: const Icon(Icons.settings_backup_restore),
              onPressed: _importLegacy,
            ),
            IconButton(
              tooltip: AppLocale.text('الإعدادات', 'Settings'),
              icon: const Icon(Icons.settings_outlined),
              onPressed: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                );
                await _reload();
              },
            ),
            const SizedBox(width: 8),
          ],
        ),
        floatingActionButton: Wrap(
          spacing: 10,
          alignment: WrapAlignment.end,
          children: [
            FloatingActionButton.extended(
              heroTag: 'create-new-exam',
              onPressed: _create,
              icon: const Icon(Icons.add),
              label: Text(AppLocale.text('إنشاء جديد', 'Create new')),
            ),
            FloatingActionButton.extended(
              heroTag: 'upload-exam-file',
              onPressed: _uploadFile,
              icon: const Icon(Icons.upload_file),
              label: Text(AppLocale.text('رفع ملف', 'Upload file')),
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
