import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('paper heading uses chronological academic year and metadata-only wording', () {
    expect(buildPaperExamTitle(
      documentType: 'exam', semester: 'الثاني', academicYear: '2027/2026',
      testMonth: '', fallbackTitle: 'ignored',
    ), 'امتحان نهاية الفصل الدراسي الثاني 2026/2027 م');
    expect(buildPaperExamTitle(
      documentType: 'test', semester: '', academicYear: '2026',
      testMonth: 'ديسمبر', fallbackTitle: 'ignored',
    ), 'اختبار شهر ديسمبر 2026 م');
    expect(buildPaperExamTitle(
      documentType: 'exam', semester: '', academicYear: '2027/2026',
      testMonth: '', fallbackTitle: 'امتحان اللغة العربية، ثاني الفصل الدراسي الأول',
    ), 'امتحان نهاية الفصل الدراسي الأول 2026/2027 م');
  });

  test('date documents persist canonical DateTime and migrate legacy labels', () {
    final original = ExamDocument(
      id: 'date-value', title: 'اختبار التاريخ', subject: '',
      createdAt: DateTime.utc(2026, 12, 5),
      sheetSettings: ExamSheetSettings(
        dateLabel: 'التاريخ: 05/12/2026 م',
        examDate: DateTime(2026, 12, 5),
      ),
    );
    final restored = ExamDocument.fromMap(original.toMap());
    expect(restored.sheetSettings.examDate, DateTime(2026, 12, 5));
    expect(restored.sheetSettings.effectiveDateLabel, 'التاريخ: 2026/12/05 م');
    expect(restored.sheetSettings.toMap()['date_value'], '2026-12-05T00:00:00.000');
    expect(restored.sheetSettings.toMap()['date_label'], 'التاريخ: 2026/12/05 م');
    expect(restored.sheetSettings.toMap().containsKey('use_western_date_digits'), isFalse);

    final legacy = ExamSheetSettings.fromMap({
      'date_label': 'التاريخ: ٠٥/١٢/٢٠٢٦ م',
      'use_western_date_digits': false,
    });
    expect(legacy.examDate, DateTime(2026, 12, 5));
    expect(legacy.effectiveDateLabel, 'التاريخ: 2026/12/05 م');
  });

  test('date formatter and parser enforce Western year-month-day output', () {
    expect(formatExamDate(DateTime(2026, 12, 24)), '2026/12/24 م');
    expect(parseStoredExamDate('التاريخ: 2026/12/24 م'), DateTime(2026, 12, 24));
    expect(parseStoredExamDate('24/12/2026 م'), DateTime(2026, 12, 24));
    expect(parseStoredExamDate('٢٤/١٢/٢٠٢٦ م'), DateTime(2026, 12, 24));
    expect(parseStoredExamDate('2026/13/24 م'), isNull);
  });

  test('early primary Arabic paper subject is shortened to reading and writing', () {
    expect(paperSubjectForGrade('اللغة العربية (القراءة والكتابة)', 'الأول الأساسي'), 'القراءة والكتابة');
    expect(paperSubjectForGrade('اللغة العربية', 'الثالث الأساسي'), 'القراءة والكتابة');
    expect(paperSubjectForGrade('اللغة العربية', 'الرابع الأساسي'), 'اللغة العربية');
    expect(paperSubjectForGrade('القراء\u0640ة والكتابة', 'الثاني الأساسي'), 'القراءة والكتابة');
    expect(paperSubjectForGrade('نـصٌّ مُطـوّل', 'الرابع الأساسي'), 'نـصٌّ مُطـوّل');
  });

  test('document round-trip preserves imported pages, editable text, and sheet settings', () {
    final original = ExamDocument(
      id: 'portable-project-test',
      title: 'اختبار الاستعادة',
      subject: 'الرياضيات',
      grade: 'الصف التاسع',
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
    expect(restored.grade, original.grade);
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

  test('question continuation fragments keep one logical identity after round-trip', () {
    final document = ExamDocument(
      id: 'long-question-test',
      title: 'اختبار السؤال الطويل',
      subject: '',
      createdAt: DateTime.utc(2026, 11, 18),
      pages: [
        const ExamPage(elements: [
          ExamElement(
            id: 'part-1', type: 'question', x: 58, y: 275,
            width: 475, height: 460, content: 'بداية السؤال ',
            fontSize: 16, questionGroupId: 'logical-question-1',
            segmentIndex: 0, segmentCount: 2,
          ),
        ]),
        const ExamPage(elements: [
          ExamElement(
            id: 'part-2', type: 'question', x: 58, y: 275,
            width: 475, height: 120, content: 'تكملة السؤال',
            fontSize: 16, questionGroupId: 'logical-question-1',
            segmentIndex: 1, segmentCount: 2,
          ),
        ]),
      ],
    );

    final restored = ExamDocument.fromMap(document.toMap());
    final parts = restored.pages
        .expand((page) => page.elements)
        .where((element) => element.type == 'question')
        .toList()
      ..sort((a, b) => a.segmentIndex.compareTo(b.segmentIndex));

    expect(parts, hasLength(2));
    expect(parts.map((part) => part.questionGroupId).toSet(),
        {'logical-question-1'});
    expect(parts.map((part) => part.segmentIndex), [0, 1]);
    expect(parts.map((part) => part.segmentCount), [2, 2]);
    expect(parts.map((part) => part.content).join(), 'بداية السؤال تكملة السؤال');
  });

  test('PDF embedded project attachment survives save and reopen', () async {
    const payload = '{"format":"exam-editor-project","version":1,"document":{"id":"round-trip"},"assets":{}}';
    final source = sfpdf.PdfDocument();
    source.pages.add();
    source.attachments.add(sfpdf.PdfAttachment(
      'exam_editor_project.json',
      utf8.encode(payload),
      description: 'Editable exam project data for Exam Editor',
      mimeType: 'application/json',
    ));

    final bytes = await source.save();
    source.dispose();

    final reopened = sfpdf.PdfDocument(inputBytes: bytes);
    try {
      expect(reopened.attachments.count, 1);
      final attachment = reopened.attachments[0];
      expect(attachment.fileName, 'exam_editor_project.json');
      expect(utf8.decode(attachment.data), payload);
    } finally {
      reopened.dispose();
    }
  });


  test('question side fields survive document round-trip', () {
    final original = ExamDocument(
      id: 'side-fields',
      title: 'اختبار الحقول',
      subject: 'اللغة العربية',
      createdAt: DateTime.utc(2026, 11, 18),
      pages: const [
        ExamPage(elements: [
          ExamElement(
            id: 'q1', type: 'question', x: 58, y: 275,
            width: 475, height: 40, content: 'نص السؤال',
            sideLabelRight: '٥', sideLabelLeft: 'درجة',
          ),
        ]),
      ],
    );
    final restored = ExamDocument.fromMap(original.toMap());
    final question = restored.pages.single.elements.single;
    expect(question.sideLabelRight, '٥');
    expect(question.sideLabelLeft, 'درجة');
  });
}
