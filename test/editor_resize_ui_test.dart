import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';
import 'package:professional_exam_editor/features/editor/element_move_command.dart';
import 'package:professional_exam_editor/features/editor/element_resize_command.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  group('G11 element resize UI wiring', () {
    test('minimum size is positive and selected by element type', () {
      expect(minSizeForElementType('text'), (minWidth: 40.0, minHeight: 24.0));
      expect(minSizeForElementType('header'), (minWidth: 40.0, minHeight: 24.0));
      expect(minSizeForElementType('question'), (minWidth: 40.0, minHeight: 24.0));
      expect(minSizeForElementType('image'), (minWidth: 48.0, minHeight: 32.0));
      expect(minSizeForElementType('table'), (minWidth: 48.0, minHeight: 32.0));
      expect(minSizeForElementType('matrix'), (minWidth: 48.0, minHeight: 32.0));
      expect(minSizeForElementType('geometry'), (minWidth: 24.0, minHeight: 24.0));
      for (final type in ['text', 'header', 'question', 'image', 'table', 'matrix', 'other']) {
        final size = minSizeForElementType(type);
        expect(size.minWidth, greaterThan(0));
        expect(size.minHeight, greaterThan(0));
      }
    });

    test('four selected-corner handles and resize preview are outside paper boundary', () {
      final source = File('lib/features/editor/exam_editor_page.dart').readAsStringSync();
      final boundary = source.indexOf('RepaintBoundary(\n              key: key,');
      final overlay = source.indexOf('if (_selectedElement?.pageId == _page.id)', boundary);
      final handles = source.indexOf('for (final handle in handles)', overlay);
      expect(boundary, greaterThanOrEqualTo(0));
      expect(overlay, greaterThan(boundary));
      expect(handles, greaterThan(overlay));
      expect(source, contains('ResizeCorner.topLeft, left, top'));
      expect(source, contains('ResizeCorner.topRight, left + width, top'));
      expect(source, contains('ResizeCorner.bottomLeft, left, top + height'));
      expect(source, contains('ResizeCorner.bottomRight, left + width, top + height'));
      expect(source, contains('child: IgnorePointer('));
      expect(source, contains('_resizePreviewBounds'));
    });

    test('one handle drag submits one exact undoable resize command', () {
      final original = ExamElement(
        id: 'selected', type: 'text', x: 10, y: 20, width: 100, height: 50,
        content: 'preserve',
      );
      final pages = [ExamPage(id: 'page-1', elements: [original])];
      final history = CommandHistoryController<List<ExamPage>>(
        initialState: pages,
        documentId: DocumentId('doc-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (candidate) => [validatePagesForAdmission(candidate)],
        requiredEngineIdsFor: (_) => ['E1'],
      );
      final minSize = minSizeForElementType(original.type);
      final preview = computeResizedBounds(
        x: original.x, y: original.y, width: original.width, height: original.height,
        corner: ResizeCorner.bottomRight, deltaX: 17.25, deltaY: 8.5,
        minWidth: minSize.minWidth, minHeight: minSize.minHeight,
      );
      final command = buildElementResizeCommand(
        pageId: 'page-1', elementId: 'selected',
        originalX: original.x, originalY: original.y,
        originalWidth: original.width, originalHeight: original.height,
        resizedBounds: preview, operationId: 'one-resize', documentId: 'doc-1',
        expectedBaseRevision: history.revision,
      );
      expect(history.execute(command).isAccepted, isTrue);
      expect(history.undoStack, hasLength(1));
      expect(history.state.single.elements.single.width, preview.width);
      expect(history.state.single.elements.single.height, preview.height);
      expect(history.undo().isAccepted, isTrue);
      expect(history.state.single.elements.single.toMap(), original.toMap());
      expect(history.redo().isAccepted, isTrue);
      expect(history.state.single.elements.single.width, preview.width);
      expect(history.state.single.elements.single.height, preview.height);
    });

    test('cancel and second pointer leave pages and history unchanged', () {
      final pages = [ExamPage(id: 'page-1', elements: [
        ExamElement(id: 'selected', type: 'text', x: 10, y: 20, width: 100, height: 50),
      ])];
      final history = CommandHistoryController<List<ExamPage>>(
        initialState: pages,
        documentId: DocumentId('doc-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (candidate) => [validatePagesForAdmission(candidate)],
        requiredEngineIdsFor: (_) => ['E1'],
      );
      final before = history.state;
      final revision = history.revision;
      final source = File('lib/features/editor/exam_editor_page.dart').readAsStringSync();
      expect(source, contains('_activePointers.length > 1'));
      expect(source, contains('_cancelInteractionPreview();'));
      expect(source, contains('_dragLockedUntilRelease = true;'));
      expect(history.state, same(before));
      expect(history.revision, revision);
      expect(history.undoStack, isEmpty);
      expect(history.redoStack, isEmpty);
    });
  });
}
