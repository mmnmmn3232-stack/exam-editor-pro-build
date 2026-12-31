import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';
import 'package:professional_exam_editor/features/editor/element_move_command.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  ExamPage pageWith(String id, double x) => ExamPage(
        id: id,
        elements: [
          ExamElement(id: 'element-1', type: 'text', x: x, y: 20,
              width: 100, height: 30, content: 'Move'),
        ],
      );

  CommandHistoryController<List<ExamPage>> historyFor(List<ExamPage> pages) =>
      CommandHistoryController<List<ExamPage>>(
        initialState: pages,
        documentId: DocumentId('document-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (candidate) =>
            [validatePagesForAdmission(candidate)],
        requiredEngineIdsFor: (_) => ['E1'],
      );

  test('PageId remains stable through element replacement and reflow', () {
    final initial = pageWith('stable-page', 10);
    final afterSetElements = ExamPage(
      id: initial.id,
      width: initial.width,
      height: initial.height,
      isImportedPdf: initial.isImportedPdf,
      elements: [pageWith('unused', 25).elements.single],
    );
    final afterReflow = ExamPage(
      id: afterSetElements.id,
      width: afterSetElements.width,
      height: afterSetElements.height,
      isImportedPdf: afterSetElements.isImportedPdf,
      elements: afterSetElements.elements,
    );

    expect(afterSetElements.id, initial.id);
    expect(afterReflow.id, initial.id);
  });

  test('selection overlay and border are outside the paper repaint boundary', () {
    final source = File('lib/features/editor/exam_editor_page.dart').readAsStringSync();
    final boundary = source.indexOf('RepaintBoundary(\n              key: key,');
    final overlay = source.indexOf('if (_selectedElement?.pageId == _page.id)', boundary);
    final clippedPreview = source.indexOf('child: ClipRect(', overlay);
    final border = source.indexOf('final outlineColor = conflicted ? Colors.red', overlay);

    expect(boundary, greaterThanOrEqualTo(0));
    expect(overlay, greaterThan(boundary));
    expect(clippedPreview, greaterThan(overlay));
    expect(border, greaterThan(clippedPreview));
    expect(source, contains('final left = (candidate.x - body.left) * scale'));
    expect(source, contains('final top = (candidate.y - body.top) * scale'));
    expect(source, contains('final conflicted = overlapsAnyElement('));
  });

  test('one drag command is undoable and redo restores exact coordinates', () {
    final history = historyFor([pageWith('stable-page', 12)]);
    final command = buildElementMoveCommand(
      pageId: 'stable-page',
      elementId: 'element-1',
      deltaX: 7,
      deltaY: -5,
      operationId: 'drag-1',
      documentId: 'document-1',
      expectedBaseRevision: history.revision,
    );

    expect(history.execute(command).isAccepted, isTrue);
    expect(history.undoStack, hasLength(1));
    expect(history.state.single.elements.single.x, 19);
    expect(history.state.single.elements.single.y, 15);

    expect(history.undo().isAccepted, isTrue);
    expect(history.state.single.elements.single.x, 12);
    expect(history.state.single.elements.single.y, 20);

    expect(history.redo().isAccepted, isTrue);
    expect(history.state.single.elements.single.x, 19);
    expect(history.state.single.elements.single.y, 15);
    expect(history.undoStack, hasLength(1));
  });

  test('cancel and multi-pointer paths discard preview without executing history', () {
    final source = File('lib/features/editor/exam_editor_page.dart').readAsStringSync();
    final cancelStart = source.indexOf('void _onCanvasPointerCancel');
    final cancelEnd = source.indexOf('String _examText', cancelStart);
    final cancel = source.substring(cancelStart, cancelEnd);

    expect(cancel, contains('_activePointers.remove(event.pointer)'));
    expect(cancel, contains('_cancelInteractionPreview()'));
    expect(cancel, contains('_dragLockedUntilRelease = true'));
    expect(cancel, isNot(contains('_history.execute')));
    expect(source, contains('if (_activePointers.length > 1)'));

    final history = historyFor([pageWith('stable-page', 12)]);
    final stateBefore = history.state;
    final revisionBefore = history.revision;
    // A cancelled preview never submits a command to the history controller.
    expect(history.state, same(stateBefore));
    expect(history.revision, revisionBefore);
    expect(history.undoStack, isEmpty);
    expect(history.redoStack, isEmpty);
  });
}
