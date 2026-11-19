import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;

import 'package:professional_exam_editor/data/exam_pdf_export_service.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('editor export creates a multi-page portable PDF with editable project data', () async {
    final directory = await Directory.systemTemp.createTemp('exam-export-test-');
    try {
      // Generate a checksum-valid PNG fixture instead of relying on a
      // hand-copied base64 sample that can be corrupted silently.
      final imageBytes = img.encodePng(img.Image(width: 2, height: 2));
      final imageFile = File('${directory.path}/question-image.png');
      await imageFile.writeAsBytes(imageBytes, flush: true);

      final document = ExamDocument(
        id: 'pdf-export-integration',
        title: 'امتحان التصدير',
        subject: 'العلوم',
        grade: 'الصف الثامن',
        createdAt: DateTime.utc(2026, 11, 19),
        pages: [
          ExamPage(elements: [
            ExamElement(
              id: 'image-1',
              type: 'image',
              x: 30,
              y: 100,
              width: 100,
              height: 100,
              content: imageFile.path,
            ),
          ]),
          const ExamPage(elements: [
            ExamElement(
              id: 'question-2',
              type: 'question',
              x: 40,
              y: 140,
              width: 450,
              height: 60,
              content: 'السؤال في الصفحة الثانية',
            ),
          ]),
        ],
        sheetSettings: ExamSheetSettings(logoPath: imageFile.path),
      );

      final exported = await ExamPdfExportService.export(
        document: document,
        pageImages: [imageBytes, imageBytes],
        outputDirectory: Directory('${directory.path}/Exports'),
      );

      expect(await exported.exists(), isTrue);
      final pdfBytes = await exported.readAsBytes();
      expect(utf8.decode(pdfBytes.take(5).toList()), '%PDF-');

      final reopened = sfpdf.PdfDocument(inputBytes: pdfBytes);
      try {
        expect(reopened.pages.count, 2);
        expect(reopened.attachments.count, 1);
        final attachment = reopened.attachments[0];
        expect(attachment.fileName, 'exam_editor_project.json');
        final payload = jsonDecode(utf8.decode(attachment.data))
            as Map<String, dynamic>;
        expect(payload['format'], 'exam-editor-project');
        expect(payload['version'], 1);

        final restoredDocument = ExamDocument.fromMap(
          Map<String, Object?>.from(payload['document'] as Map),
        );
        expect(restoredDocument.id, document.id);
        expect(restoredDocument.title, document.title);
        expect(restoredDocument.pages, hasLength(2));
        expect(
          restoredDocument.pages.last.elements.single.content,
          'السؤال في الصفحة الثانية',
        );

        final assets = payload['assets'] as Map<String, dynamic>;
        expect(assets[imageFile.path], base64Encode(imageBytes));
      } finally {
        reopened.dispose();
      }
    } finally {
      await directory.delete(recursive: true);
    }
  });
}
