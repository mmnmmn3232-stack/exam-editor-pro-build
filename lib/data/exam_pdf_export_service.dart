import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:path/path.dart' as p;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;

import '../models/exam_document.dart';

/// Builds the exact portable PDF artifact used by the editor's export action.
/// Page images are captured by the editor's RepaintBoundary; this service adds
/// the editable project payload and persists the resulting PDF.
class ExamPdfExportService {
  const ExamPdfExportService._();

  static Future<File> export({
    required ExamDocument document,
    required List<Uint8List> pageImages,
    required Directory outputDirectory,
  }) async {
    if (pageImages.isEmpty) {
      throw ArgumentError.value(pageImages, 'pageImages', 'At least one page is required.');
    }

    final visualPdf = pw.Document();
    for (final png in pageImages) {
      visualPdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          margin: pw.EdgeInsets.zero,
          build: (_) => pw.Center(
            child: pw.Image(pw.MemoryImage(png), fit: pw.BoxFit.contain),
          ),
        ),
      );
    }

    final visualBytes = await visualPdf.save();
    final projectPayload = await _buildEmbeddedProjectPayload(document);
    final portablePdf = sfpdf.PdfDocument(inputBytes: visualBytes);
    late final List<int> bytes;
    try {
      portablePdf.attachments.add(sfpdf.PdfAttachment(
        'exam_editor_project.json',
        utf8.encode(projectPayload),
        description: 'Editable exam project data for Exam Editor',
        mimeType: 'application/json',
      ));
      bytes = await portablePdf.save();
    } finally {
      portablePdf.dispose();
    }

    await outputDirectory.create(recursive: true);
    final file = File(p.join(
      outputDirectory.path,
      'exam_${DateTime.now().microsecondsSinceEpoch}.pdf',
    ));
    await file.writeAsBytes(bytes, flush: true);
    return file;
  }

  static Future<String> _buildEmbeddedProjectPayload(
    ExamDocument document,
  ) async {
    final documentMap = document.toMap();
    final documentJson = jsonDecode(
      documentMap['document_json']! as String,
    ) as Map<String, dynamic>;
    final assets = <String, String>{};

    final pages = documentJson['pages'] as List<dynamic>? ?? const [];
    for (final rawPage in pages) {
      final page = rawPage as Map<String, dynamic>;
      final elements = page['elements'] as List<dynamic>? ?? const [];
      for (final rawElement in elements) {
        final element = rawElement as Map<String, dynamic>;
        final type = element['type']?.toString();
        final path = element['content']?.toString() ?? '';
        if ((type == 'image' || type == 'pdf_background') &&
            path.isNotEmpty && !assets.containsKey(path)) {
          final file = File(path);
          if (await file.exists()) {
            assets[path] = base64Encode(await file.readAsBytes());
          }
        }
      }
    }

    final logoPath = document.sheetSettings.logoPath;
    if (logoPath != null && logoPath.isNotEmpty && !assets.containsKey(logoPath)) {
      final logoFile = File(logoPath);
      if (await logoFile.exists()) {
        assets[logoPath] = base64Encode(await logoFile.readAsBytes());
      }
    }

    return jsonEncode({
      'format': 'exam-editor-project',
      'version': 1,
      'document': documentMap,
      'assets': assets,
    });
  }
}
