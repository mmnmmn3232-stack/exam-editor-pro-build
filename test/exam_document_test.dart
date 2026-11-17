import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('document round-trip preserves imported pages, editable text, and sheet settings', () {
    final original = ExamDocument(
      id: 'portable-project-test',
      title: 'اختبار الاستعادة',
      subject: 'الرياضيات',
      createdAt: DateTime.utc(2026, 11, 17),
      pages: [
        const ExamPage(
          isImportedPdf: true,
          elements: [
            ExamElement(
              id: 'background-1',
              type: 'pdf_background',
              x: 0,
              y: 0,
              width: 595,
              height: 842,
              content: '/temporary/page-1.png',
            ),
            ExamElement(
              id: 'text-1',
              type: 'text',
              x: 40,
              y: 120,
              width: 300,
              height: 28,
              content: 'السؤال الأول',
              fontSize: 16,
            ),
          ],
        ),
        const ExamPage(
          isImportedPdf: true,
          elements: [
            ExamElement(
              id: 'background-2',
              type: 'pdf_background',
              x: 0,
              y: 0,
              width: 595,
              height: 842,
              content: '/temporary/page-2.png',
            ),
          ],
        ),
      ],
      sheetSettings: const ExamSheetSettings(
        headerLines: ['الجمهورية اليمنية', 'مدرسة الاختبار'],
        logoPath: '/temporary/school-logo.png',
        managerName: 'مدير تجريبي',
        teacherName: 'معلم تجريبي',
        showWatermark: false,
      ),
    );

    final restored = ExamDocument.fromMap(original.toMap());

    expect(restored.id, original.id);
    expect(restored.title, original.title);
    expect(restored.subject, original.subject);
    expect(restored.pages, hasLength(2));
    expect(restored.pages.every((page) => page.isImportedPdf), isTrue);
    expect(restored.pages.first.elements[1].content, 'السؤال الأول');
    expect(restored.pages.first.elements[1].fontSize, 16);
    expect(restored.pages.last.elements.single.content, '/temporary/page-2.png');
    expect(restored.sheetSettings.headerLines, original.sheetSettings.headerLines);
    expect(restored.sheetSettings.logoPath, original.sheetSettings.logoPath);
    expect(restored.sheetSettings.managerName, 'مدير تجريبي');
    expect(restored.sheetSettings.teacherName, 'معلم تجريبي');
    expect(restored.sheetSettings.showWatermark, isFalse);
  });
}
