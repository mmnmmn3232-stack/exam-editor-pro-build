import 'dart:convert';
import 'dart:io';
import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:pdf/pdf.dart' as pdf;
import 'package:pdf/widgets.dart' as pw;
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart' as sfpdf;

Map<String, Object?> loadFixture(String name) {
  final file = File('test/fixtures/legacy_documents/$name');
  return jsonDecode(file.readAsStringSync()) as Map<String, Object?>;
}

ExamDocument restoreFixture(String name) => ExamDocument.fromMap(loadFixture(name));

void main() {
  group('legacy schema v1 document fixtures', () {
    test('default-size legacy page preserves implicit 595 × 842 dimensions', () {
      final document = restoreFixture('legacy-defaults.json');
      expect(document.schemaVersion, 1);
      expect(document.pages, hasLength(1));
      expect(document.pages.single.width, 595.0);
      expect(document.pages.single.height, 842.0);
      expect(document.pages.single.isImportedPdf, isFalse);
      expect(document.pages.single.elements.single.content, 'احسب مساحة المستطيل');

      final reopened = ExamDocument.fromMap(document.toMap());
      expect(reopened.pages.single.width, 595.0);
      expect(reopened.pages.single.height, 842.0);
      expect(reopened.pages.single.elements.single.x, 58.0);
    });

    test('custom page and fractional element geometry survive repeated JSON round trips', () {
      final document = restoreFixture('legacy-custom-decimals.json');
      final page = document.pages.single;
      final element = page.elements.single;

      expect(page.width, 612.375);
      expect(page.height, 792.625);
      expect(element.x, 12.125);
      expect(element.y, 23.875);
      expect(element.width, 301.625);
      expect(element.height, 42.0625);
      expect(element.fontSize, 15.75);

      final once = ExamDocument.fromMap(document.toMap());
      final twice = ExamDocument.fromMap(once.toMap());
      final restored = twice.pages.single.elements.single;
      expect(twice.pages.single.width, 612.375);
      expect(twice.pages.single.height, 792.625);
      expect(restored.x, 12.125);
      expect(restored.y, 23.875);
      expect(restored.width, 301.625);
      expect(restored.height, 42.0625);
      expect(restored.fontSize, 15.75);
    });

    test('single imported-PDF page retains legacy normalized page frame and extracted text', () {
      final document = restoreFixture('legacy-imported-pdf.json');
      final page = document.pages.single;
      expect(page.isImportedPdf, isTrue);
      expect(page.width, 595.0);
      expect(page.height, 842.0);
      expect(page.elements.first.type, 'pdf_background');
      expect(page.elements.last.content, 'النص المستخرج من الصفحة');
      expect(page.elements.last.x, 31.375);
      expect(page.elements.last.y, 96.625);

      final reopened = ExamDocument.fromMap(document.toMap());
      expect(reopened.pages.single.isImportedPdf, isTrue);
      expect(reopened.pages.single.elements.first.content,
          '/legacy/ImportedPdf/PageImages/page-1.png');
    });

    test('multi-page imported-PDF fixture preserves page order and per-page elements', () {
      final document = restoreFixture('legacy-imported-multipage.pdf-pages.json');
      expect(document.pages, hasLength(2));
      expect(document.pages.every((page) => page.isImportedPdf), isTrue);
      expect(document.pages.map((page) => page.width), [595.0, 595.0]);
      expect(document.pages.map((page) => page.height), [842.0, 842.0]);
      expect(document.pages.first.elements.single.content,
          '/legacy/ImportedPdf/PageImages/multi-1.png');
      expect(document.pages.last.elements.last.content, 'صفحة ثانية');

      final reopened = ExamDocument.fromMap(document.toMap());
      expect(reopened.pages, hasLength(2));
      expect(reopened.pages[1].elements.last.y, 112.75);
      expect(reopened.pages[1].elements.last.height, 31.125);
    });

    test('legacy document row survives SQLite-shaped map save/reopen without unit conversion', () {
      final fixture = loadFixture('legacy-custom-decimals.json');
      final firstRestore = ExamDocument.fromMap(fixture);
      final persistedRow = firstRestore.toMap();
      final reopened = ExamDocument.fromMap(persistedRow);

      expect(reopened.schemaVersion, 1);
      expect(reopened.pages.single.width, 612.375);
      expect(reopened.pages.single.height, 792.625);
      expect(reopened.pages.single.elements.single.x, 12.125);
      expect(reopened.pages.single.elements.single.width, 301.625);
    });
  });

  group('PDF page-size baseline', () {
    test('A4 PDF generated with the current fixed export page format has A4 page bounds', () async {
      final document = pw.Document();
      document.addPage(pw.Page(
        pageFormat: pdf.PdfPageFormat.a4,
        margin: pw.EdgeInsets.zero,
        build: (_) => pw.Center(child: pw.Text('A4 regression fixture')),
      ));
      final bytes = await document.save();

      final reopened = sfpdf.PdfDocument(inputBytes: bytes);
      try {
        expect(reopened.pages.count, 1);
        final size = reopened.pages[0].size;
        expect(size.width, closeTo(595.28, 0.02));
        expect(size.height, closeTo(841.89, 0.02));
      } finally {
        reopened.dispose();
      }
    });

    test('custom imported PDF page dimensions survive PDF save/reopen', () async {
      final source = sfpdf.PdfDocument();
      source.pageSettings.size = const Size(612.375, 792.625);
      source.pages.add();
      final bytes = await source.save();
      source.dispose();

      final reopened = sfpdf.PdfDocument(inputBytes: bytes);
      try {
        expect(reopened.pages.count, 1);
        expect(reopened.pages[0].size.width, closeTo(612.375, 0.001));
        expect(reopened.pages[0].size.height, closeTo(792.625, 0.001));
      } finally {
        reopened.dispose();
      }
    });
  });
}
