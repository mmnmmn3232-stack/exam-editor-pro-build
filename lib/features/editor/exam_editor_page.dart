import 'package:flutter/material.dart';
import '../../data/exam_database.dart';
import '../../models/exam_document.dart';

class ExamEditorPage extends StatefulWidget {
  const ExamEditorPage({super.key, required this.document});
  final ExamDocument document;
  @override
  State<ExamEditorPage> createState() => _ExamEditorPageState();
}

class _ExamEditorPageState extends State<ExamEditorPage> {
  late final TextEditingController _title;
  late final TextEditingController _subject;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.document.title);
    _subject = TextEditingController(text: widget.document.subject);
  }

  @override
  void dispose() {
    _title.dispose();
    _subject.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final updated = ExamDocument(
      id: widget.document.id, title: _title.text.trim().isEmpty ? 'امتحان بدون عنوان' : _title.text.trim(),
      subject: _subject.text.trim(), createdAt: widget.document.createdAt,
      schemaVersion: widget.document.schemaVersion, pages: widget.document.pages,
    );
    await ExamDatabase.instance.save(updated);
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ بيانات الامتحان محلياً')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('تحرير الامتحان'),
          actions: [IconButton(
            tooltip: 'حفظ', onPressed: _saving ? null : _save,
            icon: const Icon(Icons.save_outlined),
          )],
        ),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          TextField(controller: _title, decoration: const InputDecoration(
            labelText: 'عنوان الامتحان', border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: _subject, decoration: const InputDecoration(
            labelText: 'المادة الدراسية', border: OutlineInputBorder())),
          const SizedBox(height: 20),
          const Text('معاينة صفحة A4', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          AspectRatio(
            aspectRatio: 595 / 842,
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFD5DCE2)),
                boxShadow: const [BoxShadow(
                  color: Color(0x14000000), blurRadius: 12, offset: Offset(0, 4))],
              ),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text(_title.text, textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Text(_subject.text, textAlign: TextAlign.center),
                const Divider(height: 28),
                const Text('اسم الطالب: ........................................'),
                const SizedBox(height: 12),
                const Text('الصف: ........................    الزمن: ........................'),
                const SizedBox(height: 24),
                const Text('السؤال الأول:'),
                const SizedBox(height: 10),
                const Text('........................................................................'),
              ]),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.save), label: Text(_saving ? 'جارٍ الحفظ...' : 'حفظ التغييرات'),
          ),
          const SizedBox(height: 8),
          const Text('هذه معاينة تأسيسية. أدوات تنسيق الصفحة وإضافة العناصر والتصدير ستضاف في المراحل التالية.',
            style: TextStyle(color: Colors.blueGrey)),
        ]),
      ),
    );
  }
}
