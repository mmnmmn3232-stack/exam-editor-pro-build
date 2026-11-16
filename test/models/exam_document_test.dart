import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('exam document survives map serialization round trip', () {
    final original = ExamDocument(
      id: 'test-id', title: 'اختبار الرياضيات', subject: 'رياضيات',
      createdAt: DateTime.utc(2026, 1, 2),
      sheetSettings: const ExamSheetSettings(
        headerLines: [
          'الجمهورية اليمنية',
          'وزارة التربية والتعليم',
          'مكتب التربية والتعليم محافظة شبوة',
          'مديرية الروضة – مدرسة الحذل للتعليم الأساسي',
        ],
      ),
      pages: const [ExamPage(elements: [
        ExamElement(id: 'e1', type: 'text', x: 10, y: 20,
          width: 200, height: 40, content: 'السؤال الأول'),
      ]), ExamPage(elements: [
        ExamElement(id: 'e2', type: 'question', x: 15, y: 80,
          width: 300, height: 50, content: 'السؤال الثاني'),
      ])],
    );
    final restored = ExamDocument.fromMap(original.toMap());
    expect(restored.title, original.title);
    expect(restored.pages, hasLength(2));
    expect(restored.pages[0].elements.single.content, 'السؤال الأول');
    expect(restored.pages[1].elements.single.content, 'السؤال الثاني');
    expect(restored.sheetSettings.headerLines[0], 'الجمهورية اليمنية');
    expect(restored.sheetSettings.examTitle,
        'اختبار شهر نوفمبر للعام الدراسي 2027/2026م');
    expect(restored.sheetSettings.showWatermark, isTrue);
    expect(restored.schemaVersion, 1);
  });

  test('old documents receive default exam sheet settings', () {
    final legacy = ExamDocument(
      id: 'legacy', title: 'قديم', subject: 'عربي',
      createdAt: DateTime.utc(2026, 1, 2),
    ).toMap();
    final raw = legacy['document_json'] as String;
    legacy['document_json'] = raw.replaceFirst(
      ', "sheet_settings": {"header_lines": ["الجمهورية اليمنية"], "grade_label": "الصف:", "subject_label": "المادة:", "date_label": "التاريخ:", "exam_title": "اختبار شهر نوفمبر للعام الدراسي 2027/2026م", "instruction": "أجب مستعيناً بالله عن جميع الأسئلة الآتية:", "show_watermark": true, "watermark_opacity": 0.08, "watermark_scale": 0.55}',
      '',
    );
    final restored = ExamDocument.fromMap(legacy);
    expect(restored.sheetSettings.headerLines.first, 'الجمهورية اليمنية');
    expect(restored.sheetSettings.watermarkOpacity, 0.08);
  });
}
