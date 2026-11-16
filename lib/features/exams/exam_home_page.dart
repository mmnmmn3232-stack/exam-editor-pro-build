// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../../data/exam_database.dart';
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
    setState(() { _documents = docs; _loading = false; });
  }

  Future<void> _create() async {
    final now = DateTime.now();
    final doc = ExamDocument(
      id: const Uuid().v4(), title: 'امتحان جديد', subject: 'المادة',
      createdAt: now,
    );
    await ExamDatabase.instance.save(doc);
    if (!mounted) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamEditorPage(document: doc),
    ));
    await _reload();
  }

  Future<void> _open(ExamDocument doc) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ExamEditorPage(document: doc),
    ));
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('محرر الامتحانات الاحترافي',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            tooltip: 'الإعدادات',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const SettingsPage(),
                ),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _create, icon: const Icon(Icons.add),
        label: const Text('إنشاء امتحان'),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: _loading
          ? const Center(child: CircularProgressIndicator())
          : _documents.isEmpty
            ? Center(child: Column(mainAxisSize: MainAxisSize.min, children: [
                const Icon(Icons.description_outlined, size: 64, color: Colors.blueGrey),
                const SizedBox(height: 12),
                const Text('لا توجد امتحانات بعد'),
                const SizedBox(height: 6),
                Text('أنشئ امتحانك الأول للبدء',
                    style: Theme.of(context).textTheme.bodySmall),
              ]))
            : ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: _documents.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final doc = _documents[index];
                  return Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.article_outlined)),
                      title: Text(doc.title),
                      subtitle: Text(doc.subject),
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
