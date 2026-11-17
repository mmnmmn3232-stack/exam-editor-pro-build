import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/services/exam_pdf_exporter.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('vector PDF preserves every page, searchable text, and editable project assets', () async {
    final temp = await Directory.systemTemp.createTemp('exam-pdf-roundtrip-');
    try {
      final imageBytes = base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mP8/x8AAwMCAO+j3ioAAAAASUVORK5CYII=',
      );
      final image = File('\${temp.path}/question.png');
      await image.writeAsBytes(imageBytes, flush: true);
      final fontBytes = base64Decode(
        File('assets/fonts/Almarai-Regular.ttf.base64').readAsStringSync(),
      );
      final logoBytes = File('assets/images/school_logo.jpg').readAsBytesSync();

      final document = ExamDocument(
        id: 'vector-pdf-roundtrip',
        title: 'اختبار تصدير متجهي',
        subject: 'الرياضيات',
        createdAt: DateTime.utc(2026, 11, 17),
        sheetSettings: ExamSheetSettings(
          logoPath: image.path,
          managerName: 'محسن هيثم العمري',
          teacherName: '',
        ),
        pages: [
          ExamPage(elements: [
            ExamElement(
              id: 'searchable-text',
              type: 'question',
              x: 60, y: 260, width: 460, height: 40,
              content: 'SEARCHABLE-QUESTION-123 السؤال الأول',
              fontSize: 14,
            ),
            ExamElement(
              id: 'question-image',
              type: 'image',
              x: 60, y: 320, width: 120, height: 90,
              content: image.path,
            ),
            ExamElement(
              id: 'geometry',
              type: 'geometry',
              x: 200, y: 320, width: 120, height: 90,
              content: '{"canvas_width":100,"canvas_height":100,"shapes":[{"kind":"triangle","left":5,"top":5,"width":80,"height":80}]}',
            ),
          ]),
          const ExamPage(elements: [
            ExamElement(
              id: 'second-page-text',
              type: 'text',
              x: 50, y: 100, width: 450, height: 35,
              content: 'SECOND-PAGE-RETAINED',
            ),
          ]),
        ],
      );

      final exporter = ExamPdfExporter(
        arabicFontBytes: Uint8List.fromList(fontBytes),
        defaultLogoBytes: Uint8List.fromList(logoBytes),
      );
      final bytes = await exporter.export(document);
      final pdf = sfpdf.PdfDocument(inputBytes: bytes);
      try {
        expect(pdf.pages.count, 2);
        expect(pdf.attachments.count, 1);
        expect(pdf.attachments[0].fileName, 'exam_editor_project.json');
        final extracted = sfpdf.PdfTextExtractor(pdf).extractText();
        expect(extracted, contains('SEARCHABLE-QUESTION-123'));
        expect(extracted, contains('SECOND-PAGE-RETAINED'));
      } finally {
        pdf.dispose();
      }

      final restored = await ExamPdfExporter.restoreProjectAttachment(
        bytes,
        Directory('\${temp.path}/restored-assets'),
      );
      expect(restored, isNotNull);
      expect(restored!.pages, hasLength(2));
      expect(restored.pages.first.elements, hasLength(3));
      expect(restored.pages.first.elements.first.content,
          contains('SEARCHABLE-QUESTION-123'));
      final restoredImagePath = restored.pages.first.elements[1].content;
      expect(await File(restoredImagePath).exists(), isTrue);
      expect(restored.sheetSettings.logoPath, isNotNull);
      expect(await File(restored.sheetSettings.logoPath!).exists(), isTrue);
    } finally {
      await temp.delete(recursive: true);
    }
  });
}
