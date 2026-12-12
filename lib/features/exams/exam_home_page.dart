import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';
import '../../data/exam_database.dart';
import '../../diagnostics/database_diagnostics.dart';
import '../../diagnostics/purple_template_diagnostics.dart';
import '../../data/legacy_import_service.dart';
import '../../models/exam_document.dart';
import '../editor/exam_editor_page.dart';

class ExamHomePage extends StatefulWidget {
  const ExamHomePage({super.key, this.autoStartCreate = false, this.autoStartUpload = false, this.documentTypeFilter, this.flowOnly = false});

  final bool autoStartCreate;
  final bool autoStartUpload;
  final String? documentTypeFilter;
  final bool flowOnly;
  @override
  ExamHomePageState createState() => ExamHomePageState();
}

class ExamHomePageState extends State<ExamHomePage> {
  List<ExamDocument> _documents = [];
  bool _loading = true;
  bool _creationInProgress = false;
  final Stopwatch _contentClock = Stopwatch();
  bool _contentTimingRecorded = false;

  List<ExamDocument> get _visibleDocuments => widget.documentTypeFilter == null
      ? _documents
      : _documents.where((doc) => doc.documentType == widget.documentTypeFilter).toList();

  @override
  void initState() {
    super.initState();
    _contentClock.start();
    if (!widget.flowOnly) {
      final cached = ExamDatabase.instance.cachedDocuments;
      if (cached != null) {
        _documents = List<ExamDocument>.of(cached);
        _loading = false;
      } else {
        _reload();
      }
    }
    if (widget.autoStartCreate || widget.autoStartUpload) {
      WidgetsBinding.instance.addPostFrameCallback((_) async {
        if (!mounted) return;
        if (widget.autoStartUpload) {
          await _uploadFile();
        } else {
          await _create();
        }
        if (mounted) Navigator.of(context).pop();
      });
    }
  }

  Future<void> startCreate() async {
    if (_creationInProgress || !mounted) return;
    _creationInProgress = true;
    try {
      await _create();
    } finally {
      _creationInProgress = false;
    }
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

  String _generatedTitle({required String documentType, required String grade, required String subject, required String period, required String year, int? sequence}) {
    final kind = documentType == 'test' ? 'اختبار' : 'امتحان';
    final gradeName = grade.replaceAll(' الأساسي', '').trim().replaceFirst(RegExp(r'^ال'), '');
    final periodLabel = documentType == 'test' ? 'اختبار شهر $period' : 'الفصل الدراسي $period';
    final base = '$kind $subject $gradeName $periodLabel $year';
    return sequence == null ? base : '$base ($sequence)';
  }

  Future<String?> _chooseExistingDocumentAction(ExamDocument previous) {
    final kind = previous.documentType == 'test' ? 'الاختبار' : 'الامتحان';
    return showDialog<String>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text('يوجد $kind سابق للمادة نفسها', textAlign: TextAlign.center),
          content: const Text('اختر طريقة التعامل مع المستند السابق قبل المتابعة.', textAlign: TextAlign.right),
          actions: [
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              FilledButton.tonal(onPressed: () => Navigator.pop(dialogContext, 'rename'), child: const Text('تعديل تسمية المستند السابق وترقيمه')),
              const SizedBox(height: 8),
              FilledButton(onPressed: () => Navigator.pop(dialogContext, 'new'), child: const Text('إنشاء مستند جديد مستقل')),
              const SizedBox(height: 8),
              OutlinedButton(
                style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                onPressed: () => Navigator.pop(dialogContext, 'overwrite'),
                child: const Text('الكتابة فوق المستند السابق'),
              ),
              TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
            ]),
          ],
        ),
      ),
    );
  }

  Future<bool> _confirmOverwrite(ExamDocument previous) async {
    final kind = previous.documentType == 'test' ? 'الاختبار' : 'الامتحان';
    return await showDialog<bool>(
      context: context,
      builder: (dialogContext) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          title: Text('تأكيد الكتابة فوق $kind', textAlign: TextAlign.center),
          content: Text('سيتم استبدال محتوى «${previous.title}» بالمستند الجديد. لا يمكن التراجع عن هذا الاستبدال.', textAlign: TextAlign.right),
          actions: [
            TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('رجوع')),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('تأكيد الاستبدال'),
            ),
          ],
        ),
      ),
    ) ?? false;
  }

  ExamDocument _withMetadata(ExamDocument original, {
    required String title, required String grade, required String subject,
    required String documentType, required String language,
    required String period, required String year, required String month,
    bool clearPages = false,
  }) => ExamDocument(
    id: original.id, title: title, subject: subject, grade: grade,
    createdAt: original.createdAt, schemaVersion: original.schemaVersion,
    pages: clearPages ? const [ExamPage()] : original.pages,
    examLanguage: language, documentType: documentType,
    testMonth: documentType == 'test' ? month : null,
    sheetSettings: original.sheetSettings.copyWith(
      examTitle: title,
      semester: documentType == 'exam' ? period : '',
      academicYear: year,
    ),
  );

  Future<void> _editMetadata(ExamDocument document) async {
    String grade = document.grade, subject = document.subject;
    String period = document.documentType == 'test' ? (document.testMonth ?? '') : document.sheetSettings.semester;
    final year = TextEditingController(text: document.sheetSettings.academicYear);
    String? error;
    final updated = await showDialog<ExamDocument>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(builder: (dialogContext, setDialog) {
        final preview = _generatedTitle(
          documentType: document.documentType, grade: grade.isEmpty ? 'الصف' : grade,
          subject: subject.isEmpty ? 'المادة' : subject,
          period: period.isEmpty ? 'الفترة' : period, year: year.text.trim(),
        );
        return Directionality(
          textDirection: TextDirection.rtl,
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
            title: Column(children: [
              Text(document.documentType == 'test' ? 'بيانات الاختبار' : 'بيانات الامتحان',
                  textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 21)),
              const SizedBox(height: 8),
              Container(width: 54, height: 4, decoration: BoxDecoration(
                color: Theme.of(dialogContext).colorScheme.primary, borderRadius: BorderRadius.circular(8))),
            ]),
            content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
              DropdownButtonFormField<String>(
                initialValue: grade.isEmpty ? null : grade, isExpanded: true,
                alignment: Alignment.center, menuMaxHeight: 320,
                decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('الصف', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                items: _subjectsByGrade.keys.map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                onChanged: (v) => setDialog(() { grade = v ?? grade; subject = ''; }),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: subject.isEmpty ? null : subject, isExpanded: true,
                alignment: Alignment.center, menuMaxHeight: 320,
                decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('المادة', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                items: (grade.isEmpty ? const <String>[] : _subjectsByGrade[grade] ?? const <String>[])
                    .map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                onChanged: grade.isEmpty ? null : (v) => setDialog(() => subject = v ?? subject),
              ),
              const SizedBox(height: 12),
              if (document.documentType == 'exam')
                DropdownButtonFormField<String>(
                  initialValue: period.isEmpty ? null : period, isExpanded: true,
                  alignment: Alignment.center, menuMaxHeight: 320,
                  decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('الفترة الدراسية', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                  items: const [DropdownMenuItem(value: 'الأول', child: SizedBox(width: double.infinity, child: Text('الفصل الأول', textDirection: TextDirection.rtl, textAlign: TextAlign.center))), DropdownMenuItem(value: 'الثاني', child: SizedBox(width: double.infinity, child: Text('الفصل الثاني', textDirection: TextDirection.rtl, textAlign: TextAlign.center)))],
                  onChanged: (v) => setDialog(() => period = v ?? period),
                )
              else
                DropdownButtonFormField<String>(
                  initialValue: period.isEmpty ? null : period, isExpanded: true,
                  alignment: Alignment.center, menuMaxHeight: 320,
                  decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('شهر الاختبار', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                  items: const ['يناير','فبراير','مارس','أبريل','مايو','يونيو','يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر']
                      .map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                  onChanged: (v) => setDialog(() => period = v ?? period),
                ),
              const SizedBox(height: 12),
              TextField(controller: year, textDirection: TextDirection.rtl, textAlign: TextAlign.center, textAlignVertical: TextAlignVertical.center,
                decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('العام الدراسي / السنة', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center), onChanged: (_) => setDialog(() {})),
              const SizedBox(height: 14),
              Container(width: double.infinity, padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: Theme.of(dialogContext).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(14)),
                child: Text(preview, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
              if (error != null) Padding(padding: const EdgeInsets.only(top: 8),
                child: Text(error!, textAlign: TextAlign.center, style: TextStyle(color: Theme.of(dialogContext).colorScheme.error))),
            ])),
            actions: [
              TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('إلغاء')),
              FilledButton(onPressed: () {
                if (grade.isEmpty || subject.isEmpty || period.isEmpty || year.text.trim().isEmpty) {
                  setDialog(() => error = 'أكمل جميع البيانات المطلوبة.'); return;
                }
                Navigator.pop(dialogContext, _withMetadata(
                  document, title: _generatedTitle(documentType: document.documentType, grade: grade,
                    subject: subject, period: period, year: year.text.trim()),
                  grade: grade, subject: subject, documentType: document.documentType,
                  language: document.examLanguage, period: period, year: year.text.trim(),
                  month: document.documentType == 'test' ? period : '',
                ));
              }, child: const Text('حفظ التعديلات')),
            ],
          ),
        );
      }),
    );
    year.dispose();
    if (updated == null || !mounted) return;
    await ExamDatabase.instance.save(updated);
    await _reload();
  }

  Future<void> _create() async {
    final documentType = await showDialog<String>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent, insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          decoration: BoxDecoration(color: Theme.of(dialogContext).colorScheme.surface, borderRadius: BorderRadius.circular(28),
            boxShadow: const [BoxShadow(color: Color(0x26000000), blurRadius: 28, offset: Offset(0, 12))]),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 58, height: 58, decoration: BoxDecoration(
              color: Theme.of(dialogContext).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(19)),
              child: Icon(Icons.description_rounded, size: 30, color: Theme.of(dialogContext).colorScheme.primary)),
            const SizedBox(height: 16),
            const Text('اختر نوع المستند', textAlign: TextAlign.center, style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('حدد نوع المستند الذي تريد إنشاءه', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Theme.of(dialogContext).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 22),
            Row(textDirection: TextDirection.rtl, children: [
              Expanded(child: _DocumentTypeChoice(title: 'امتحان', onTap: () => Navigator.pop(dialogContext, 'exam'))),
              const SizedBox(width: 12),
              Expanded(child: _DocumentTypeChoice(title: 'اختبار', onTap: () => Navigator.pop(dialogContext, 'test'))),
            ]),
          ]),
        ),
      ),
    );
    if (documentType == null || !mounted) return;

    final language = await showDialog<String>(
      context: context, barrierDismissible: true,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent, insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          decoration: BoxDecoration(color: Theme.of(dialogContext).colorScheme.surface, borderRadius: BorderRadius.circular(28),
            boxShadow: const [BoxShadow(color: Color(0x26000000), blurRadius: 28, offset: Offset(0, 12))]),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 58, height: 58, decoration: BoxDecoration(
              color: Theme.of(dialogContext).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(19)),
              child: Icon(Icons.translate_rounded, size: 30, color: Theme.of(dialogContext).colorScheme.primary)),
            const SizedBox(height: 16),
            Text(documentType == 'test' ? 'اختر لغة الاختبار' : 'اختر لغة الامتحان',
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('حدد لغة واتجاه مساحة الأسئلة', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Theme.of(dialogContext).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 22),
            Row(textDirection: TextDirection.rtl, children: [
              Expanded(child: _ExamLanguageChoice(
                title: documentType == 'test' ? 'اختبار عربي' : 'امتحان عربي',
                subtitle: 'من اليمين إلى اليسار', icon: Icons.format_textdirection_r_to_l_rounded,
                onTap: () => Navigator.pop(dialogContext, 'ar'))),
              const SizedBox(width: 12),
              Expanded(child: _ExamLanguageChoice(
                title: documentType == 'test' ? 'English test' : 'English exam',
                subtitle: 'Left to right', icon: Icons.format_textdirection_l_to_r_rounded,
                onTap: () => Navigator.pop(dialogContext, 'en'))),
            ]),
          ]),
        ),
      ),
    );
    if (language == null || !mounted) return;

    final year = TextEditingController(text: documentType == 'exam' ? '2026/2027' : '2026');
    String? grade, subject, semester, month, error;
    const months = <String>['يناير','فبراير','مارس','أبريل','مايو','يونيو','يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'];
    final details = await showDialog<Map<String, String>>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => StatefulBuilder(builder: (dialogContext, setDialog) => Directionality(
        textDirection: TextDirection.rtl,
        child: AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          title: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(documentType == 'test' ? 'بيانات الاختبار الجديد' : 'بيانات الامتحان الجديد',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            const SizedBox(height: 9),
            Container(width: 58, height: 4, decoration: BoxDecoration(
              color: Theme.of(dialogContext).colorScheme.primary,
              borderRadius: BorderRadius.circular(8))),
          ]),
          content: SizedBox(
            width: double.maxFinite,
            child: Builder(builder: (contentContext) {
              return SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
                DropdownButtonFormField<String>(initialValue: grade, isExpanded: true, alignment: Alignment.center, menuMaxHeight: 320,
                  decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('الصف', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                  items: _subjectsByGrade.keys.map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                  onChanged: (v) => setDialog(() { grade = v; subject = null; error = null; })),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(initialValue: subject, isExpanded: true, alignment: Alignment.center, menuMaxHeight: 320,
                  decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('المادة', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                  items: (grade == null ? const <String>[] : _subjectsByGrade[grade]!)
                    .map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                  onChanged: grade == null ? null : (v) => setDialog(() { subject = v; error = null; })),
                const SizedBox(height: 12),
                if (documentType == 'test')
                  DropdownButtonFormField<String>(initialValue: month, isExpanded: true, alignment: Alignment.center, menuMaxHeight: 320,
                    decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('شهر الاختبار', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                    items: months.map((v) => DropdownMenuItem(value: v, child: SizedBox(width: double.infinity, child: Text(v, textDirection: TextDirection.rtl, textAlign: TextAlign.center)))).toList(),
                    onChanged: (v) => setDialog(() { month = v; error = null; }))
                else
                  DropdownButtonFormField<String>(initialValue: semester, isExpanded: true, alignment: Alignment.center, menuMaxHeight: 320,
                    decoration: const InputDecoration(label: SizedBox(width: double.infinity, child: Text('الفترة الدراسية', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                    items: const [DropdownMenuItem(value: 'الأول', child: SizedBox(width: double.infinity, child: Text('الفصل الأول', textDirection: TextDirection.rtl, textAlign: TextAlign.center))),
                      DropdownMenuItem(value: 'الثاني', child: SizedBox(width: double.infinity, child: Text('الفصل الثاني', textDirection: TextDirection.rtl, textAlign: TextAlign.center)))],
                    onChanged: (v) => setDialog(() { semester = v; error = null; })),
                const SizedBox(height: 12),
                TextField(controller: year, textDirection: TextDirection.rtl, textAlign: TextAlign.center, textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(label: SizedBox(width: double.infinity, child: Text(documentType == 'test' ? 'السنة' : 'العام الدراسي', textAlign: TextAlign.center)), floatingLabelAlignment: FloatingLabelAlignment.center),
                  onChanged: (_) => setDialog(() {})),
                const SizedBox(height: 8),
                if (error != null) Padding(padding: const EdgeInsets.only(top: 8),
                  child: Text(error!, style: TextStyle(color: Theme.of(dialogContext).colorScheme.error))),
              ]));
            }),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('إلغاء')),
            FilledButton(
              onPressed: () {
                final period = documentType == 'test' ? month : semester;
                if (grade == null || subject == null || period == null || year.text.trim().isEmpty) {
                  setDialog(() => error = 'أكمل جميع البيانات المطلوبة.');
                  return;
                }
                Navigator.of(dialogContext).pop({
                  'grade': grade!,
                  'subject': subject!,
                  'period': period,
                  'year': year.text.trim(),
                  'month': documentType == 'test' ? (month ?? '') : '',
                });
              },
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  documentType == 'test' ? 'متابعة إنشاء الاختبار' : 'متابعة إنشاء الامتحان',
                  maxLines: 1,
                  softWrap: false,
                  style: const TextStyle(fontSize: 13),
                ),
              )),
          ],
        ),
      )),
    );
    year.dispose();
    if (details == null || !mounted) return;

    final allDocuments = await ExamDatabase.instance.all();
    final matches = allDocuments.where((doc) =>
      doc.documentType == documentType && doc.grade == details['grade'] &&
      doc.subject.trim().toLowerCase() == details['subject']!.trim().toLowerCase()
    ).toList();
    final previous = matches.isEmpty ? null : matches.first;
    var action = 'new';
    if (previous != null) {
      final selectedAction = await _chooseExistingDocumentAction(previous);
      if (selectedAction == null || !mounted) return;
      action = selectedAction;
      if (action == 'overwrite' && !await _confirmOverwrite(previous)) return;
      if (action == 'rename') {
        final renamed = _withMetadata(previous,
          title: _generatedTitle(documentType: documentType, grade: details['grade']!,
            subject: details['subject']!, period: details['period']!, year: details['year']!),
          grade: details['grade']!, subject: details['subject']!, documentType: documentType,
          language: language, period: details['period']!, year: details['year']!, month: details['month']!);
        await ExamDatabase.instance.save(renamed);
        await _reload();
        return;
      }
    }

    final sequence = matches.length;
    final title = _generatedTitle(documentType: documentType, grade: details['grade']!,
      subject: details['subject']!, period: details['period']!, year: details['year']!,
      sequence: previous == null || action == 'overwrite' ? null : sequence);
    final doc = ExamDocument(
      id: action == 'overwrite' && previous != null ? previous.id : const Uuid().v4(),
      title: title, subject: details['subject']!, grade: details['grade']!,
      createdAt: action == 'overwrite' && previous != null ? previous.createdAt : DateTime.now(),
      examLanguage: language, documentType: documentType,
      testMonth: details['month']!.isEmpty ? null : details['month'],
      sheetSettings: action == 'overwrite' && previous != null
          ? previous.sheetSettings.copyWith(
              examTitle: title,
              semester: documentType == 'exam' ? details['period']! : '',
              academicYear: details['year']!,
            )
          : ExamSheetSettings(
              examTitle: title,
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
      settings: const RouteSettings(name: 'ExamEditorPage'),
      builder: (_) => ExamEditorPage(document: doc),
    ));
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.flowOnly) return const SizedBox.shrink();
    if (!_loading && !_contentTimingRecorded) {
      _contentTimingRecorded = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        DatabaseDiagnostics.recordContentVisible(_contentClock.elapsed);
      });
    }
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: widget.autoStartCreate
            ? null
            : PreferredSize(
          preferredSize: const Size.fromHeight(56),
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
                toolbarHeight: 56,
                backgroundColor: const Color(0xFF303B49),
                foregroundColor: Colors.white,
                elevation: 0,
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                title: Text(
                  widget.documentTypeFilter == 'test' ? 'اختباراتي' : 'امتحاناتي',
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
        backgroundColor: widget.autoStartCreate
            ? const Color(0xFFFFF7EC)
            : null,
        body: Stack(
          fit: StackFit.expand,
          children: [
            if (widget.autoStartCreate)
              const SizedBox.expand()
            else if (_loading)
              const Center(child: CircularProgressIndicator())
            else
              Column(
                children: [
                  Expanded(
                    child: _visibleDocuments.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.description_outlined,
                                    size: 64, color: Colors.blueGrey),
                                const SizedBox(height: 12),
                                Text(widget.documentTypeFilter == 'test' ? 'لا توجد اختبارات بعد' : 'لا توجد امتحانات بعد'),
                                const SizedBox(height: 6),
                                Text(
                                  widget.documentTypeFilter == 'test' ? 'ستظهر اختباراتك هنا' : 'ستظهر امتحاناتك هنا',
                                  style: Theme.of(context).textTheme.bodySmall,
                                ),
                              ],
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: _visibleDocuments.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final doc = _visibleDocuments[index];
                              return Card(
                                child: ListTile(
                                  leading: const CircleAvatar(
                                      child: Icon(Icons.article_outlined)),
                                  title: Text(doc.title),
                                  trailing: IconButton(tooltip: 'تعديل البيانات', icon: const Icon(Icons.edit_outlined), onPressed: () => _editMetadata(doc)),
                                  onTap: () => _open(doc),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            if (PurpleTemplateDiagnostics.enabled && !widget.autoStartCreate)
              const Positioned(
                top: 8,
                left: 16,
                right: 16,
                child: _DatabaseTimingPanel(),
              ),
          ],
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
    required this.onTap,
  });

  final String title;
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
        child: SizedBox(
          height: 112,
          child: Center(
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 18,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


class _DatabaseTimingPanel extends StatelessWidget {
  const _DatabaseTimingPanel();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: DatabaseDiagnostics.revision,
      builder: (context, revision, child) {
        final scheme = Theme.of(context).colorScheme;
        Widget metric(String label, String value) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 2),
          child: Text(
            '$label: $value',
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: TextStyle(color: scheme.onSurface, fontSize: 14),
          ),
        );
        return Card(
          color: scheme.surfaceContainerHighest.withValues(alpha: 0.96),
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                metric('فتح قاعدة البيانات',
                    '${DatabaseDiagnostics.databaseOpenMs} ms${DatabaseDiagnostics.databaseWasCached ? ' (مفتوحة مسبقًا)' : ''}'),
                metric('الاستعلام', '${DatabaseDiagnostics.queryMs} ms'),
                metric('تحويل البيانات', '${DatabaseDiagnostics.conversionMs} ms'),
                metric('إجمالي قاعدة البيانات', '${DatabaseDiagnostics.totalMs} ms'),
                metric('عدد السجلات', '${DatabaseDiagnostics.recordCount}'),
                metric('حتى ظهور المحتوى', '${DatabaseDiagnostics.contentVisibleMs} ms'),
              ],
            ),
          ),
        );
      },
    );
  }
}
