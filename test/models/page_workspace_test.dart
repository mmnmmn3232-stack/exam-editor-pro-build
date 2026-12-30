import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/models/exam_document.dart';
import 'package:professional_exam_editor/models/page_geometry.dart';
import 'package:professional_exam_editor/models/page_transform.dart';
import 'package:professional_exam_editor/models/page_workspace.dart';

void main() {
  group('Schema v1 page identity compatibility', () {
    test('legacy page receives deterministic ID and round-trips unchanged', () {
      final legacyPage = <String, Object?>{
        'width': 595.275590551,
        'height': 842.125,
        'is_imported_pdf': true,
        'elements': [
          {
            'id': 'legacy-element',
            'type': 'text',
            'x': -12.375,
            'y': 24.625,
            'width': 301.875,
            'height': 45.125,
            'content': 'unchanged',
          },
        ],
      };
      final legacyMap = <String, Object?>{
        'id': 'legacy-document-42',
        'title': 'Legacy',
        'subject': 'Test',
        'created_at': '2026-12-30T00:00:00.000Z',
        'schema_version': 1,
        'document_json': jsonEncode({'pages': [legacyPage]}),
      };

      final firstRead = ExamDocument.fromMap(legacyMap);
      final secondRead = ExamDocument.fromMap(legacyMap);
      final page = firstRead.pages.single;
      final persisted = firstRead.toMap();
      final restored = ExamDocument.fromMap(persisted);
      final restoredPage = restored.pages.single;

      expect(page.id, isNotNull);
      expect(page.id, secondRead.pages.single.id);
      expect(restoredPage.id, page.id);
      expect(persisted['schema_version'], 1);
      expect(restoredPage.width, legacyPage['width']);
      expect(restoredPage.height, legacyPage['height']);
      expect(restoredPage.isImportedPdf, isTrue);
      final restoredElement = restoredPage.elements.single;
      expect(
        restoredElement.toMap(),
        <String, Object?>{
          'id': 'legacy-element',
          'type': 'text',
          'x': -12.375,
          'y': 24.625,
          'width': 301.875,
          'height': 45.125,
          'content': 'unchanged',
          'font_size': null,
          'is_bold': false,
          'is_italic': false,
          'text_alignment': 'right',
          'side_label_right': '',
          'side_label_left': '',
          'question_group_id': null,
          'segment_index': 0,
          'segment_count': 1,
        },
      );
      expect(restoredPage.toMap()['id'], page.id);
      expect(restored.toMap(), persisted);
    });
  });

  group('Page-qualified coordinates', () {
    test('same local coordinates on different pages are distinct', () {
      final first = PageQualifiedPoint(PageId('page-a'), PagePoint(12, 34));
      final second = PageQualifiedPoint(PageId('page-b'), PagePoint(12, 34));

      expect(first, isNot(second));
      expect(<PageQualifiedPoint>{first, second}, hasLength(2));
    });

    test('workspace bounds are scoped to the active page', () {
      final bounds = WorkspaceBounds(
        pageId: PageId('page-a'),
        pageSize: PageSize(100, 200),
      );

      expect(
        bounds.contains(
          PageQualifiedPoint(PageId('page-a'), PagePoint(100, 200)),
        ),
        isTrue,
      );
      expect(
        bounds.contains(
          PageQualifiedPoint(PageId('page-b'), PagePoint(10, 20)),
        ),
        isFalse,
      );
    });
  });

  group('G16 page geometry validation', () {
    test('rejects invalid page dimensions', () {
      for (final value in <double>[
        0,
        -1,
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        expect(
          () => validateExamPageGeometry(
            ExamPage(width: value, height: 100),
          ),
          throwsArgumentError,
        );
        expect(
          () => validateExamPageGeometry(
            ExamPage(width: 100, height: value),
          ),
          throwsArgumentError,
        );
      }
    });

    test('rejects non-finite and non-positive element geometry', () {
      for (final value in <double>[
        0,
        -1,
        double.nan,
        double.infinity,
        double.negativeInfinity,
      ]) {
        expect(
          () => validateExamPageGeometry(
            ExamPage(
              elements: [
                ExamElement(
                  id: 'invalid',
                  type: 'text',
                  x: 0,
                  y: 0,
                  width: value,
                  height: 10,
                ),
              ],
            ),
          ),
          throwsArgumentError,
        );
        expect(
          () => validateExamPageGeometry(
            ExamPage(
              elements: [
                ExamElement(
                  id: 'invalid',
                  type: 'text',
                  x: 0,
                  y: 0,
                  width: 10,
                  height: value,
                ),
              ],
            ),
          ),
          throwsArgumentError,
        );
      }
    });

    test('preserves valid off-page element origins without clipping', () {
      const page = ExamPage(
        elements: [
          ExamElement(
            id: 'legacy-off-page',
            type: 'text',
            x: -12,
            y: 900,
            width: 20,
            height: 10,
          ),
        ],
      );

      expect(() => validateExamPageGeometry(page), returnsNormally);
      expect(page.elements.single.x, -12);
      expect(page.elements.single.y, 900);
    });
  });

  group('viewport point qualification', () {
    test('round-trips without intermediate rounding at multiple zoom levels',
        () {
      final original = PagePoint(123.4567890123, 456.7890123456);
      final pageId = PageId('active-page');

      for (final zoom in <double>[1, 1.5, 2, 3.25, 4]) {
        final camera = CameraState(
          fitScale: 0.73,
          zoomFactor: zoom,
          tx: 17.125,
          ty: -23.875,
        );
        final viewport = pageToViewport(original, camera);
        final qualified =
            viewportPointToPageQualified(viewport, camera, pageId);

        expect(qualified.pageId, pageId);
        expect(qualified.point.xNpp, closeTo(original.xNpp, 1e-10));
        expect(qualified.point.yNpp, closeTo(original.yNpp, 1e-10));
      }
    });
  });
}
