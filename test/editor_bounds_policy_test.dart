import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/features/editor/editor_bounds_policy.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  test('selection preview keeps Positioned directly under a Stack', () {
    final source = File('lib/features/editor/exam_editor_page.dart').readAsStringSync();
    final selection = source.indexOf(
      'if (_selectedElement?.pageId == _page.id)',
    );
    final positionedFill = source.indexOf('Positioned.fill(', selection);
    final builder = source.indexOf('child: Builder(builder: (context) {', positionedFill);
    final previewStack = source.indexOf(
      'return Stack(\n                    clipBehavior: Clip.none,',
      builder,
    );
    final boundedPositioned = source.indexOf('Positioned(', previewStack);
    final clippedBody = source.indexOf('child: ClipRect(', boundedPositioned);

    expect(selection, greaterThanOrEqualTo(0));
    expect(positionedFill, greaterThan(selection));
    expect(builder, greaterThan(positionedFill));
    expect(previewStack, greaterThan(builder));
    expect(boundedPositioned, greaterThan(previewStack));
    expect(clippedBody, greaterThan(boundedPositioned));
    expect(
      source.substring(selection, positionedFill),
      isNot(contains('Builder(builder:')),
    );
    expect(
      source.substring(positionedFill, previewStack),
      isNot(contains('return Positioned(')),
    );
  });

  group('isFreelyEditableElementType', () {
    test('allows independent visual objects and drawings', () {
      for (final type in ['image', 'matrix', 'geometry', 'math', 'chemistry']) {
        expect(isFreelyEditableElementType(type), isTrue, reason: type);
      }
    });
    test('rejects text, questions, template text and unknown kinds', () {
      for (final type in ['text', 'header', 'question', 'pdf_background', 'table', 'unknown']) {
        expect(isFreelyEditableElementType(type), isFalse, reason: type);
      }
    });
  });

  group('editableBodyBoundsForPage', () {
    test('uses measured question-panel interior for normal pages', () {
      final bounds = editableBodyBoundsForPage(const ExamPage(), const ExamSheetSettings());
      expect(bounds.left, closeTo(45.05, 0.001));
      expect(bounds.top, closeTo(265.42, 0.001));
      expect(bounds.right, closeTo(549.95, 0.001));
      expect(bounds.bottom, closeTo(772.46, 0.001));
    });
    test('uses the complete page for imported PDF pages', () {
      const page = ExamPage(width: 612, height: 792, isImportedPdf: true);
      expect(editableBodyBoundsForPage(page, const ExamSheetSettings()),
        (left: 0.0, top: 0.0, right: 612.0, bottom: 792.0));
    });
  });

  test('clamps position and dimensions so the full object stays inside bounds', () {
    const bounds = (left: 10.0, top: 20.0, right: 110.0, bottom: 120.0);
    final result = clampEditableElementBounds(x: 95, y: -30, width: 80, height: 140, bounds: bounds);
    expect(result, (x: 30.0, y: 20.0, width: 80.0, height: 100.0));
  });

  group('overlapsAnyElement', () {
    const image = ExamElement(id: 'image-1', type: 'image', x: 40, y: 40, width: 40, height: 30);
    const text = ExamElement(id: 'text-1', type: 'text', x: 90, y: 40, width: 40, height: 30);
    test('accepts a candidate with no overlap', () {
      expect(overlapsAnyElement(page: const ExamPage(elements: [image]),
        candidate: (x: 150, y: 150, width: 20, height: 20), ignoredElementId: 'image-1'), isFalse);
    });
    test('rejects overlap with a text element', () {
      expect(overlapsAnyElement(page: const ExamPage(elements: [text]),
        candidate: (x: 92, y: 42, width: 20, height: 20), ignoredElementId: 'image-1'), isTrue);
    });
    test('rejects overlap with a non-text element', () {
      expect(overlapsAnyElement(page: const ExamPage(elements: [image]),
        candidate: (x: 42, y: 42, width: 20, height: 20), ignoredElementId: 'other'), isTrue);
    });
    test('does not treat the selected element as overlapping itself', () {
      expect(overlapsAnyElement(page: const ExamPage(elements: [image]),
        candidate: (x: 42, y: 42, width: 20, height: 20), ignoredElementId: 'image-1'), isFalse);
    });
  });
}
