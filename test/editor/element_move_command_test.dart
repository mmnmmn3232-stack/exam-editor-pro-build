import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';
import 'package:professional_exam_editor/features/editor/element_move_command.dart';
import 'package:professional_exam_editor/models/exam_document.dart';

void main() {
  group('element move command', () {
    late ExamPage originalPage;
    late ExamElement originalTarget;
    late ExamElement untouchedElement;
    late List<ExamPage> initialPages;
    late CommandHistoryController<List<ExamPage>> history;

    List<EngineValidationResult> validateCandidate(List<ExamPage> pages) =>
        [validatePagesForAdmission(pages)];

    setUp(() {
      originalTarget = const ExamElement(
        id: 'target',
        type: 'text',
        x: 12,
        y: 24,
        width: 100,
        height: 30,
        content: 'Move me',
        fontSize: 18,
        isBold: true,
        isItalic: true,
        textAlignment: 'center',
        sideLabelRight: 'R',
        sideLabelLeft: 'L',
        questionGroupId: 'group-1',
        segmentIndex: 1,
        segmentCount: 2,
      );
      untouchedElement = const ExamElement(
        id: 'untouched',
        type: 'image',
        x: 200,
        y: 300,
        width: 40,
        height: 50,
        content: 'image.png',
      );
      originalPage = ExamPage(
        id: 'page-stable',
        width: 595,
        height: 842,
        elements: [originalTarget, untouchedElement],
      );
      initialPages = [originalPage];
      history = CommandHistoryController<List<ExamPage>>(
        initialState: initialPages,
        documentId: DocumentId('document-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: validateCandidate,
        requiredEngineIdsFor: (_) => ['E1'],
      );
    });

    NoonDocumentCommand<List<ExamPage>> command({
      double deltaX = 7,
      double deltaY = -5,
    }) =>
        buildElementMoveCommand(
          pageId: 'page-stable',
          elementId: 'target',
          deltaX: deltaX,
          deltaY: deltaY,
          operationId: 'move-1',
          documentId: 'document-1',
          expectedBaseRevision: history.revision,
        );

    test('execute admits one target move and preserves page identity', () {
      final result = history.execute(command());

      expect(result.isAccepted, isTrue);
      expect(history.undoStack, hasLength(1));
      expect(history.redoStack, isEmpty);
      expect(history.state.single.id, 'page-stable');
      expect(history.state.single.elements[0].x, 19);
      expect(history.state.single.elements[0].y, 19);
      expect(history.state.single.elements[1], same(untouchedElement));
      expect(history.state.single.elements[0].id, originalTarget.id);
      expect(history.state.single.elements[0].type, originalTarget.type);
      expect(history.state.single.elements[0].width, originalTarget.width);
      expect(history.state.single.elements[0].height, originalTarget.height);
      expect(history.state.single.elements[0].content, originalTarget.content);
      expect(history.state.single.elements[0].fontSize, originalTarget.fontSize);
      expect(history.state.single.elements[0].isBold, originalTarget.isBold);
      expect(history.state.single.elements[0].isItalic, originalTarget.isItalic);
      expect(history.state.single.elements[0].textAlignment,
          originalTarget.textAlignment);
      expect(history.state.single.elements[0].sideLabelRight,
          originalTarget.sideLabelRight);
      expect(history.state.single.elements[0].sideLabelLeft,
          originalTarget.sideLabelLeft);
      expect(history.state.single.elements[0].questionGroupId,
          originalTarget.questionGroupId);
      expect(history.state.single.elements[0].segmentIndex,
          originalTarget.segmentIndex);
      expect(history.state.single.elements[0].segmentCount,
          originalTarget.segmentCount);
    });

    test('undo restores exact coordinates and redo reapplies the move', () {
      expect(history.execute(command()).isAccepted, isTrue);

      expect(history.undo().isAccepted, isTrue);
      expect(history.state.single.elements[0].x, 12);
      expect(history.state.single.elements[0].y, 24);
      expect(history.state.single.id, 'page-stable');
      expect(history.undoStack, isEmpty);
      expect(history.redoStack, hasLength(1));

      expect(history.redo().isAccepted, isTrue);
      expect(history.state.single.elements[0].x, 19);
      expect(history.state.single.elements[0].y, 19);
      expect(history.state.single.id, 'page-stable');
      expect(history.undoStack, hasLength(1));
      expect(history.redoStack, isEmpty);
    });

    for (final invalidDelta in [double.nan, double.infinity]) {
      test('rejects deltaX=$invalidDelta without changing state or history', () {
        final stateBefore = history.state;
        final revisionBefore = history.revision;
        final result = history.execute(command(deltaX: invalidDelta));

        expect(result.isAccepted, isFalse);
        expect(history.state, same(stateBefore));
        expect(history.revision, revisionBefore);
        expect(history.undoStack, isEmpty);
        expect(history.redoStack, isEmpty);
      });
    }

    test('move leaves the original list, page and elements untouched', () {
      final result = history.execute(command());

      expect(result.isAccepted, isTrue);
      expect(initialPages, hasLength(1));
      expect(initialPages.single, same(originalPage));
      expect(initialPages.single.id, 'page-stable');
      expect(initialPages.single.elements[0], same(originalTarget));
      expect(originalTarget.x, 12);
      expect(originalTarget.y, 24);
      expect(originalPage.elements[1], same(untouchedElement));
      expect(history.state, isNot(same(initialPages)));
      expect(history.state.single, isNot(same(originalPage)));
      expect(history.state.single.elements[0], isNot(same(originalTarget)));
      expect(
        () => history.state.add(originalPage),
        throwsUnsupportedError,
      );
    });

    test('E1 admission validation rejects non-finite and non-positive geometry',
        () {
      final nanPage = ExamPage(
        id: 'page-stable',
        elements: [
          const ExamElement(
            id: 'bad',
            type: 'text',
            x: double.nan,
            y: 0,
            width: 10,
            height: 10,
          ),
        ],
      );
      final infinitePage = ExamPage(
        id: 'page-stable',
        elements: [
          const ExamElement(
            id: 'bad',
            type: 'text',
            x: double.infinity,
            y: 0,
            width: 10,
            height: 10,
          ),
        ],
      );
      final zeroWidthPage = ExamPage(
        id: 'page-stable',
        elements: [
          const ExamElement(
            id: 'bad',
            type: 'text',
            x: 0,
            y: 0,
            width: 0,
            height: 10,
          ),
        ],
      );

      expect(validatePagesForAdmission([nanPage]).passed, isFalse);
      expect(validatePagesForAdmission([infinitePage]).passed, isFalse);
      expect(validatePagesForAdmission([zeroWidthPage]).passed, isFalse);
    });
  });
}
