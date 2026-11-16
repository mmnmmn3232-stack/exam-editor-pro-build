import 'dart:io';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:uuid/uuid.dart';
import '../../data/exam_database.dart';
import '../../models/exam_document.dart';

class ExamEditorPage extends StatefulWidget {
  const ExamEditorPage({super.key, required this.document});
  final ExamDocument document;
  @override
  State<ExamEditorPage> createState() => _ExamEditorPageState();
}

class _ExamEditorPageState extends State<ExamEditorPage> {
  static const _uuid = Uuid();
  late final TextEditingController _title;
  late final TextEditingController _subject;
  late final FocusNode _titleFocus;
  late final FocusNode _subjectFocus;
  late List<ExamPage> _pages;
  String? _selectedId;
  int _pageIndex = 0;
  ExamPage get _page => _pages[_pageIndex];
  bool _saving = false;
  bool _saveQueued = false;
  bool _dirty = false;

  @override
  void initState() {
    super.initState();
    _title = TextEditingController(text: widget.document.title)..addListener(_changed);
    _subject = TextEditingController(text: widget.document.subject)..addListener(_changed);
    _titleFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _subjectFocus = FocusNode()..addListener(_saveMetadataOnBlur);
    _pages = List<ExamPage>.of(widget.document.pages);
  }

  void _changed() {
    if (mounted) setState(() => _dirty = true);
  }

  void _saveMetadataOnBlur() {
    if (!_titleFocus.hasFocus && !_subjectFocus.hasFocus && _dirty) {
      _save(quiet: true);
    }
  }

  @override
  void dispose() {
    _title.dispose();
    _subject.dispose();
    _titleFocus.dispose();
    _subjectFocus.dispose();
    super.dispose();
  }

  ExamDocument _document() => ExamDocument(
    id: widget.document.id,
    title: _title.text.trim().isEmpty ? 'امتحان بدون عنوان' : _title.text.trim(),
    subject: _subject.text.trim(),
    createdAt: widget.document.createdAt,
    schemaVersion: widget.document.schemaVersion,
    pages: _pages,
    sheetSettings: widget.document.sheetSettings,
  );

  Future<void> _save({bool quiet = false}) async {
    if (_saving) {
      _saveQueued = true;
      return;
    }
    _saveQueued = false;
    setState(() => _saving = true);
    try {
      await ExamDatabase.instance.save(_document());
      if (!mounted) return;
      setState(() { _saving = false; _dirty = _saveQueued; });
      if (!quiet && !_saveQueued) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم حفظ الامتحان على الجهاز')),
        );
      }
    } catch (error) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر الحفظ: $error')),
      );
    }
    if (mounted && _saveQueued) {
      _saveQueued = false;
      await _save(quiet: true);
    }
  }

  void _setElements(List<ExamElement> elements) {
    setState(() {
      final page = _page;
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, elements: elements);
      _dirty = true;
    });
    _save(quiet: true);
  }

  Future<void> _add(String type) async {
    final question = type == 'question';
    final count = _page.elements.where((e) => e.type == 'question').length + 1;
    final element = ExamElement(
      id: _uuid.v4(), type: type, x: 42,
      y: 150 + _page.elements.length * 62.0,
      width: 500, height: question ? 54 : 42,
      content: question ? 'السؤال $count: اكتب نص السؤال هنا' : 'اكتب النص هنا',
    );
    _setElements([..._page.elements, element]);
    setState(() => _selectedId = element.id);
    await _edit(element);
  }

  Future<void> _addImage() async {
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 92,
      );
      if (picked == null || !mounted) return;
      final documents = await getApplicationDocumentsDirectory();
      final assets = Directory(p.join(documents.path, 'exam_assets'));
      await assets.create(recursive: true);
      final extension = p.extension(picked.path).isEmpty ? '.jpg' : p.extension(picked.path);
      final stored = await File(picked.path).copy(
        p.join(assets.path, '${_uuid.v4()}$extension'),
      );
      final image = ExamElement(
        id: _uuid.v4(),
        type: 'image',
        x: 42,
        y: 150 + _page.elements.length * 62.0,
        width: 230,
        height: 150,
        content: stored.path,
      );
      _setElements([..._page.elements, image]);
      setState(() => _selectedId = image.id);
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر إدراج الصورة: $error')),
      );
    }
  }

  Future<void> _edit(ExamElement element) async {
    final controller = TextEditingController(text: element.content);
    final value = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(element.type == 'question' ? 'تحرير السؤال' : 'تحرير النص'),
        content: TextField(
          controller: controller, autofocus: true, minLines: 2, maxLines: 6,
          textDirection: TextDirection.rtl,
          decoration: const InputDecoration(border: OutlineInputBorder()),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('تطبيق')),
        ],
      ),
    );
    controller.dispose();
    if (value == null) return;
    _setElements(_page.elements.map((e) => e.id == element.id
      ? ExamElement(id: e.id, type: e.type, x: e.x, y: e.y, width: e.width, height: e.height, content: value)
      : e).toList());
  }

  void _move(ExamElement element, Offset delta, double scale) {
    final page = _page;
    final x = (element.x + delta.dx / scale).clamp(0.0, page.width - element.width);
    final y = (element.y + delta.dy / scale).clamp(0.0, page.height - element.height);
    setState(() {
      _pages[_pageIndex] = ExamPage(width: page.width, height: page.height, elements: page.elements.map((e) => e.id == element.id
        ? ExamElement(id: e.id, type: e.type, x: x, y: y, width: e.width, height: e.height, content: e.content)
        : e).toList());
      _dirty = true;
    });
  }

  void _addPage() {
    setState(() {
      _pages.add(const ExamPage());
      _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _deletePage() {
    if (_pages.length <= 1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يجب أن يحتوي الامتحان على صفحة واحدة على الأقل')),
      );
      return;
    }
    setState(() {
      _pages.removeAt(_pageIndex);
      if (_pageIndex >= _pages.length) _pageIndex = _pages.length - 1;
      _selectedId = null;
      _dirty = true;
    });
    _save(quiet: true);
  }

  void _selectPage(int index) {
    if (index < 0 || index >= _pages.length) return;
    setState(() { _pageIndex = index; _selectedId = null; });
  }

  void _delete() {
    final id = _selectedId;
    if (id == null) return;
    _setElements(_page.elements.where((e) => e.id != id).toList());
    setState(() => _selectedId = null);
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('محرر الامتحان'),
        actions: [
          if (_dirty) const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Center(child: Text('غير محفوظ', style: TextStyle(fontSize: 11))),
          ),
          IconButton(
            tooltip: 'حفظ', onPressed: _saving ? null : () => _save(),
            icon: _saving
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : const Icon(Icons.save_outlined),
          ),
        ],
      ),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: Row(children: [
            Expanded(child: TextField(focusNode: _titleFocus, controller: _title, decoration: const InputDecoration(
              labelText: 'عنوان الامتحان', isDense: true, border: OutlineInputBorder()))),
            const SizedBox(width: 8),
            Expanded(child: TextField(focusNode: _subjectFocus, controller: _subject, decoration: const InputDecoration(
              labelText: 'المادة', isDense: true, border: OutlineInputBorder()))),
          ]),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          child: Row(children: [
            _tool(Icons.help_outline, 'إضافة سؤال', () => _add('question')),
            const SizedBox(width: 8),
            _tool(Icons.text_fields, 'إضافة نص', () => _add('text')),
            const SizedBox(width: 8),
            _tool(Icons.image_outlined, 'إدراج صورة', _addImage),
            const SizedBox(width: 8),
            _tool(Icons.edit, 'تحرير المحدد', () {
              final found = _page.elements.where((e) => e.id == _selectedId);
              if (found.isNotEmpty) _edit(found.first);
            }),
            const SizedBox(width: 8),
            _tool(Icons.delete_outline, 'حذف المحدد', _delete),
            const SizedBox(width: 8),
            _tool(Icons.add_box_outlined, 'صفحة جديدة', _addPage),
            const SizedBox(width: 8),
            _tool(Icons.remove_circle_outline, 'حذف الصفحة', _deletePage),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            IconButton(
              tooltip: 'الصفحة السابقة',
              onPressed: _pageIndex > 0 ? () => _selectPage(_pageIndex - 1) : null,
              icon: const Icon(Icons.chevron_right),
            ),
            Text('صفحة ${_pageIndex + 1} من ${_pages.length}'),
            IconButton(
              tooltip: 'الصفحة التالية',
              onPressed: _pageIndex < _pages.length - 1 ? () => _selectPage(_pageIndex + 1) : null,
              icon: const Icon(Icons.chevron_left),
            ),
          ]),
        ),
        Expanded(child: LayoutBuilder(builder: (context, constraints) {
          final scale = (constraints.maxWidth - 24) / 595;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Center(child: SizedBox(
              width: 595 * scale, height: 842 * scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.white, border: Border.all(color: const Color(0xFFD5DCE2)),
                  boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 10, offset: Offset(0, 3))],
                ),
                child: Stack(children: [
                  Positioned(
                    top: 24 * scale, left: 28 * scale, right: 28 * scale,
                    child: Column(children: [
                      Text(_title.text.isEmpty ? 'عنوان الامتحان' : _title.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 18 * scale, fontWeight: FontWeight.bold, color: Colors.black)),
                      SizedBox(height: 5 * scale),
                      Text(_subject.text, style: TextStyle(fontSize: 12 * scale, color: Colors.black)),
                      Divider(height: 20 * scale, color: Colors.black54),
                      Text('اسم الطالب: ........................................    الصف: ................',
                        style: TextStyle(fontSize: 10 * scale, color: Colors.black)),
                    ]),
                  ),
                  for (final element in _page.elements)
                    Positioned(
                      left: element.x * scale, top: element.y * scale,
                      width: element.width * scale, height: element.height * scale,
                      child: GestureDetector(
                        onTap: () => setState(() => _selectedId = element.id),
                        onDoubleTap: element.type == 'image' ? null : () => _edit(element),
                        onPanUpdate: (details) => _move(element, details.delta, scale),
                        onPanEnd: (_) => _save(quiet: true),
                        child: Container(
                          alignment: Alignment.centerRight, padding: EdgeInsets.all(5 * scale),
                          decoration: BoxDecoration(
                            color: _selectedId == element.id ? const Color(0xFFEAF4FA) : Colors.transparent,
                            border: Border.all(
                              color: _selectedId == element.id ? const Color(0xFF24749A) : Colors.transparent),
                          ),
                          child: element.type == 'image'
                            ? Image.file(
                                File(element.content),
                                fit: BoxFit.contain,
                                errorBuilder: (_, __, ___) => const Center(
                                  child: Icon(Icons.broken_image_outlined, color: Colors.red),
                                ),
                              )
                            : Text(element.content, textDirection: TextDirection.rtl,
                                style: TextStyle(color: Colors.black,
                                  fontSize: (element.type == 'question' ? 13 : 12) * scale)),
                        ),
                      ),
                    ),
                ]),
              ),
            )),
          );
        })),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          child: Row(children: [
            Expanded(child: Text(
              _selectedId == null
                ? 'حدد العنصر ثم اسحبه • اضغط مرتين لتحرير النص'
                : 'عنصر محدد — اسحبه للتحريك أو اختر تحرير',
              style: Theme.of(context).textTheme.bodySmall)),
            FilledButton.icon(
              onPressed: _saving ? null : () => _save(),
              icon: const Icon(Icons.save, size: 18), label: Text(_saving ? 'حفظ...' : 'حفظ')),
          ]),
        ),
      ]),
    ),
  );

  Widget _tool(IconData icon, String label, VoidCallback action) =>
    OutlinedButton.icon(onPressed: action, icon: Icon(icon, size: 18), label: Text(label));
}
