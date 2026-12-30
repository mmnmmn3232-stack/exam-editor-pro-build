import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';
import 'package:professional_exam_editor/features/editor/element_resize_command.dart';
import 'package:professional_exam_editor/features/editor/element_move_command.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  group('element resize geometry', () {
    test('each corner keeps the opposite corner fixed', () {
      const x = 10.0, y = 20.0, width = 100.0, height = 80.0;
      final cases = <ResizeCorner, ResizedBounds>{
        ResizeCorner.topLeft: computeResizedBounds(x: x, y: y, width: width, height: height,
          corner: ResizeCorner.topLeft, deltaX: -10, deltaY: -5),
        ResizeCorner.topRight: computeResizedBounds(x: x, y: y, width: width, height: height,
          corner: ResizeCorner.topRight, deltaX: 10, deltaY: -5),
        ResizeCorner.bottomLeft: computeResizedBounds(x: x, y: y, width: width, height: height,
          corner: ResizeCorner.bottomLeft, deltaX: -10, deltaY: 5),
        ResizeCorner.bottomRight: computeResizedBounds(x: x, y: y, width: width, height: height,
          corner: ResizeCorner.bottomRight, deltaX: 10, deltaY: 5),
      };
      expect(cases[ResizeCorner.topLeft]!.x + cases[ResizeCorner.topLeft]!.width, x + width);
      expect(cases[ResizeCorner.topLeft]!.y + cases[ResizeCorner.topLeft]!.height, y + height);
      expect(cases[ResizeCorner.topRight]!.x, x);
      expect(cases[ResizeCorner.topRight]!.y + cases[ResizeCorner.topRight]!.height, y + height);
      expect(cases[ResizeCorner.bottomLeft]!.x + cases[ResizeCorner.bottomLeft]!.width, x + width);
      expect(cases[ResizeCorner.bottomLeft]!.y, y);
      expect(cases[ResizeCorner.bottomRight]!.x, x);
      expect(cases[ResizeCorner.bottomRight]!.y, y);
    });

    test('minimum dimensions are enforced for every corner', () {
      for (final corner in ResizeCorner.values) {
        final result = computeResizedBounds(x: 10, y: 20, width: 30, height: 35,
          corner: corner, deltaX: 1000, deltaY: 1000, minWidth: 24, minHeight: 26);
        expect(result.width, greaterThanOrEqualTo(24));
        expect(result.height, greaterThanOrEqualTo(26));
        expect(result.width, greaterThan(0));
        expect(result.height, greaterThan(0));
      }
    });

    test('rejects non-finite geometry and deltas', () {
      expect(() => computeResizedBounds(x: 0, y: 0, width: 20, height: 20,
        corner: ResizeCorner.bottomRight, deltaX: double.nan, deltaY: 1), throwsArgumentError);
      expect(() => computeResizedBounds(x: 0, y: 0, width: 20, height: 20,
        corner: ResizeCorner.bottomRight, deltaX: 1, deltaY: double.infinity), throwsArgumentError);
    });

    test('handle hit radius remains screen-sized at zoom-out', () {
      expect(hitTestResizeHandle(x: 0, y: 0, width: 100, height: 80,
        pointX: 0, pointY: 0, effectiveScale: 0.25, minLogicalScreenPx: 24),
        ResizeCorner.topLeft);
      expect(hitTestResizeHandle(x: 0, y: 0, width: 100, height: 80,
        pointX: 40, pointY: 40, effectiveScale: 0.25, minLogicalScreenPx: 24),
        ResizeCorner.topLeft);
      expect(hitTestResizeHandle(x: 0, y: 0, width: 100, height: 80,
        pointX: 200, pointY: 200, effectiveScale: 0.25, minLogicalScreenPx: 24), isNull);
      expect(hitTestResizeHandle(x: 0, y: 0, width: 100, height: 80,
        pointX: 40, pointY: 40, effectiveScale: 1.0, minLogicalScreenPx: 24), isNull);
    });
  });

  group('element resize command history', () {
    late ExamElement original;
    late List<ExamPage> initial;
    late CommandHistoryController<List<ExamPage>> history;

    setUp(() {
      original = ExamElement(
        id: 'target', type: 'text', x: 12, y: 24, width: 100, height: 40,
        content: 'Keep all fields', fontSize: 17, isBold: true, isItalic: true,
        textAlignment: 'center', sideLabelRight: 'R', sideLabelLeft: 'L',
        questionGroupId: 'group-a', segmentIndex: 2, segmentCount: 3,
      );
      initial = [ExamPage(id: 'page-a', width: 595, height: 842, elements: [original])];
      history = CommandHistoryController<List<ExamPage>>(
        initialState: initial,
        documentId: DocumentId('doc-a'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (pages) => [validatePagesForAdmission(pages)],
        requiredEngineIdsFor: (_) => ['E1'],
      );
    });

    test('execute, exact undo and redo pass Document Core admission', () {
      final resized = computeResizedBounds(x: 12, y: 24, width: 100, height: 40,
        corner: ResizeCorner.bottomRight, deltaX: 15, deltaY: 9);
      final command = buildElementResizeCommand(
        pageId: 'page-a', elementId: 'target',
        originalX: 12, originalY: 24, originalWidth: 100, originalHeight: 40,
        resizedBounds: resized, operationId: 'resize-1', documentId: 'doc-a',
        expectedBaseRevision: history.revision,
      );
      expect(history.execute(command).isAccepted, isTrue);
      expect(history.state.single.id, 'page-a');
      expect(history.state.single.elements.single.width, 115);
      expect(history.state.single.elements.single.height, 49);
      expect(history.undo().isAccepted, isTrue);
      final restored = history.state.single.elements.single;
      expect(restored.x, 12);
      expect(restored.y, 24);
      expect(restored.width, 100);
      expect(restored.height, 40);
      expect(history.redo().isAccepted, isTrue);
      expect(history.state.single.elements.single.x, resized.x);
      expect(history.state.single.elements.single.y, resized.y);
      expect(history.state.single.elements.single.width, resized.width);
      expect(history.state.single.elements.single.height, resized.height);
    });

    test('NaN and Infinity candidates are rejected without history mutation', () {
      for (final invalid in [double.nan, double.infinity]) {
        final badBounds = (x: invalid, y: 24.0, width: 100.0, height: 40.0);
        expect(
          () => buildElementResizeCommand(
            pageId: 'page-a', elementId: 'target',
            originalX: 12, originalY: 24, originalWidth: 100, originalHeight: 40,
            resizedBounds: badBounds, operationId: 'bad-${invalid.toString()}',
            documentId: 'doc-a', expectedBaseRevision: history.revision,
          ),
          throwsArgumentError,
        );
      }
      expect(history.undoStack, isEmpty);
      expect(history.redoStack, isEmpty);
    });

    test('resize preserves all sixteen element fields and page identity', () {
      final resized = (x: 12.0, y: 24.0, width: 130.0, height: 55.0);
      final command = buildElementResizeCommand(
        pageId: 'page-a', elementId: 'target',
        originalX: 12, originalY: 24, originalWidth: 100, originalHeight: 40,
        resizedBounds: resized, operationId: 'resize-fields', documentId: 'doc-a',
        expectedBaseRevision: history.revision,
      );
      expect(history.execute(command).isAccepted, isTrue);
      final value = history.state.single.elements.single;
      expect(value.toMap(), {
        ...original.toMap(),
        'x': 12.0, 'y': 24.0, 'width': 130.0, 'height': 55.0,
      });
      expect(history.state.single.id, 'page-a');
    });
  });
}
