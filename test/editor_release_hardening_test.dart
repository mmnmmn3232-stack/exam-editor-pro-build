import 'dart:io';
import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/exam_editor_page.dart';

void main() {
  group('clampImportedPdfTextBounds', () {
    test('keeps a valid minimum width at and beyond the right page edge', () {
      for (final x in [587.0, 594.0, 595.0, 1000000.0]) {
        final bounds = clampImportedPdfTextBounds(x: x, y: 20, width: 900, height: 30);
        expect(bounds.x, 587.0);
        expect(bounds.width, 8.0);
        expect(bounds.x + bounds.width, lessThanOrEqualTo(595.0));
      }
    });

    test('clamps negative and oversized coordinates and dimensions safely', () {
      final bounds = clampImportedPdfTextBounds(
        x: -1000, y: 1000000, width: 1000000, height: 1000000,
      );
      expect(bounds.x, 0.0);
      expect(bounds.y, 840.0);
      expect(bounds.width, 595.0);
      expect(bounds.height, 100.0);
    });

    test('uses safe defaults for non-finite imported values', () {
      final bounds = clampImportedPdfTextBounds(
        x: double.nan, y: double.infinity,
        width: double.negativeInfinity, height: double.nan,
      );
      expect(bounds.x, 0.0);
      expect(bounds.y, 0.0);
      expect(bounds.width, 8.0);
      expect(bounds.height, 12.0);
    });

    test('never creates an inverted width clamp range for large values', () {
      for (var i = -1000; i <= 1000; i += 7) {
        final bounds = clampImportedPdfTextBounds(
          x: i * 1000.0, y: 0,
          width: math.pow(2, i.abs() % 20).toDouble(), height: 20,
        );
        expect(bounds.width, greaterThanOrEqualTo(8.0));
        expect(bounds.x + bounds.width, lessThanOrEqualTo(595.0));
      }
    });
  });

  test('PDF export waits for the switched page frame before capture', () async {
    final source = await File('lib/features/editor/exam_editor_page.dart').readAsString();
    final start = source.indexOf('Future<void> _exportPdf');
    final end = source.indexOf('Future<void> _importPdf', start);
    final export = source.substring(start, end);
    expect(export, contains('await WidgetsBinding.instance.endOfFrame;'));
    expect(export.indexOf('await WidgetsBinding.instance.endOfFrame;'),
        lessThan(export.indexOf('_paperKey.currentContext')));
  });

  test('custom logo availability is cached instead of checked synchronously', () async {
    final page = await File('lib/features/editor/exam_editor_page.dart').readAsString();
    final template = await File('lib/widgets/exam_paper_template.dart').readAsString();
    expect(page, contains('_refreshCustomLogoAvailability(_sheetSettings.logoPath)'));
    expect(page, isNot(contains('File(_sheetSettings.logoPath!).existsSync()')));
    expect(template, isNot(contains('existsSync()')));
    expect(template, contains('logoFileExists'));
  });
}
