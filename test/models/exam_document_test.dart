import 'dart:convert';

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
          'مدرسة: .........................',
        ],
        examTime: 'ساعتان',
        lowerStripQuestionLabel: 'بند السؤال',
        lowerStripGradeLabel: 'بند الدرجة',
        studentNameLabel: 'اسم الطالب:',
        logoPath: '/local/exam_logo.png',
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
    expect(restored.sheetSettings.examTime, '');
    expect(restored.sheetSettings.lowerStripQuestionLabel, 'بند السؤال');
    expect(restored.sheetSettings.lowerStripGradeLabel, 'بند الدرجة');
    expect(restored.sheetSettings.studentNameLabel, 'اسم الطالب:');
    expect(restored.sheetSettings.logoPath, '/local/exam_logo.png');
    expect(restored.sheetSettings.examTitle,
        'امتحان نهاية الفصل الدراسي الأول 2026/2027 م');
    expect(restored.sheetSettings.showWatermark, isFalse);
    expect(restored.schemaVersion, 1);
  });


  test('OCR question and choices remain editable after save and reopen', () {
    const ocrBlock =
        'السؤال ٢٣: من صور التكريم والنعيم المعنوي في الجنة؟\n'
        'أ- الفرش   ب- الآنيات   ج- الحور العين   د- السلام من الملائكة';
    final original = ExamDocument(
      id: 'ocr-test',
      title: 'امتحان مستورد',
      subject: 'التربية الإسلامية',
      createdAt: DateTime.utc(2026, 11, 17),
      pages: const [
        ExamPage(isImportedPdf: true, elements: [
          ExamElement(
            id: 'ocr-row-23',
            type: 'text',
            x: 28,
            y: 96,
            width: 539,
            height: 64,
            content: ocrBlock,
          ),
        ]),
      ],
    );

    final reopened = ExamDocument.fromMap(original.toMap());
    final page = reopened.pages.single;
    expect(page.isImportedPdf, isTrue);
    expect(page.elements, hasLength(1));
    expect(page.elements.single.type, 'text');
    expect(page.elements.single.content, ocrBlock);
    expect(page.elements.single.y, 96);
  });

  test('legacy documents receive default exam sheet settings', () {
    final legacy = <String, Object?>{
      'id': 'legacy',
      'title': 'قديم',
      'subject': 'عربي',
      'created_at': DateTime.utc(2026, 1, 2).toIso8601String(),
      'schema_version': 1,
      'document_json': jsonEncode({'pages': <Object>[]}),
    };
    final restored = ExamDocument.fromMap(legacy);
    expect(restored.sheetSettings.headerLines, [
      'الجمهورية اليمنية',
      'وزارة التربية والتعليم',
      'مكتب التربية والتعليم محافظة شبوة',
      'إدارة التربية والتعليم مديرية الروضة',
      'مدرسة الحذل للتعليم الأساسي',
    ]);
    expect(restored.sheetSettings.logoPath, isNull);
    expect(restored.sheetSettings.examTitle, 'امتحان نهاية الفصل الدراسي الأول 2026/2027 م');
    expect(restored.sheetSettings.watermarkOpacity, 0.08);
    expect(restored.sheetSettings.showWatermark, isFalse);
  });

  test('first semester metadata survives save and reopen', () {
    final original = ExamDocument(
      id: 'first-semester',
      title: 'امتحان اللغة العربية - الصف الثاني الأساسي',
      subject: 'القراءة والكتابة',
      grade: 'الثاني الأساسي',
      createdAt: DateTime.utc(2026, 12, 5),
      sheetSettings: const ExamSheetSettings(
        examTitle: 'امتحان نهاية الفصل الدراسي الأول 2026/2027 م',
        semester: 'الأول',
        academicYear: '2027/2026',
      ),
    );

    final restored = ExamDocument.fromMap(original.toMap());
    expect(restored.sheetSettings.semester, 'الأول');
    expect(
      buildPaperExamTitle(
        documentType: restored.documentType,
        semester: restored.sheetSettings.semester,
        academicYear: restored.sheetSettings.academicYear,
        testMonth: '',
        fallbackTitle: restored.title,
      ),
      'امتحان نهاية الفصل الدراسي الأول 2026/2027 م',
    );
  });

  test('both semester headings use the same chronological year format', () {
    for (final semester in ['الأول', 'الثاني']) {
      expect(
        buildPaperExamTitle(
          documentType: 'exam',
          semester: semester,
          academicYear: '2027/2026',
          testMonth: '',
          fallbackTitle: 'fallback',
        ),
        'امتحان نهاية الفصل الدراسي $semester 2026/2027 م',
      );
    }
  });
}
