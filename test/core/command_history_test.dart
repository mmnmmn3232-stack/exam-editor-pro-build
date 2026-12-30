import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/admission_verdict.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';
import 'package:professional_exam_editor/core/history/command_history.dart';

void main() {
  group('CommandHistoryController', () {
    var enginePasses = true;
    late CommandHistoryController<int> history;

    setUp(() {
      enginePasses = true;
      history = CommandHistoryController<int>(
        initialState: 10,
        documentId: DocumentId('doc-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (_) => [
          EngineValidationResult(engineId: 'E1', passed: enginePasses),
        ],
        requiredEngineIdsFor: (_) => ['E1'],
      );
    });

    NoonDocumentCommand<int> increment({
      int amount = 5,
      int baseRevision = 0,
      String operation = 'increment',
    }) {
      return NoonDocumentCommand<int>(
        operationId: OperationId(operation),
        documentId: DocumentId('doc-1'),
        expectedBaseRevision: Revision(baseRevision),
        candidateDigest: (candidate) => CandidateDigest('state-$candidate'),
        apply: (current) => current + amount,
        invert: (current) => current - amount,
      );
    }

    test('accepted execute increments revision and undo/redo restore states', () {
      final executed = history.execute(increment());

      expect(executed.status, CommandExecutionStatus.accepted);
      expect(executed.receipt?.verdict, AdmissionVerdict.accepted);
      expect(history.state, 15);
      expect(history.revision, Revision(1));
      expect(history.undoStack, hasLength(1));

      final undone = history.undo();
      expect(undone.isAccepted, isTrue);
      expect(history.state, 10);
      expect(history.revision, Revision(2));
      expect(history.undoStack, isEmpty);
      expect(history.redoStack, hasLength(1));

      final redone = history.redo();
      expect(redone.isAccepted, isTrue);
      expect(history.state, 15);
      expect(history.revision, Revision(3));
      expect(history.undoStack, hasLength(1));
      expect(history.redoStack, isEmpty);
    });

    test('rejected execute preserves state, revision, and redo history', () {
      expect(history.execute(increment()).isAccepted, isTrue);
      expect(history.undo().isAccepted, isTrue);
      final stateBefore = history.state;
      final revisionBefore = history.revision;
      final undoBefore = history.undoStack;
      final redoBefore = history.redoStack;

      enginePasses = false;
      final rejected = history.execute(
        increment(baseRevision: revisionBefore.value, operation: 'rejected'),
      );

      expect(rejected.status, CommandExecutionStatus.rejected);
      expect(rejected.receipt?.verdict, AdmissionVerdict.rejected);
      expect(history.state, stateBefore);
      expect(history.revision, revisionBefore);
      expect(history.undoStack, undoBefore);
      expect(history.redoStack, redoBefore);
    });

    test('rejected undo and redo are atomic', () {
      expect(history.execute(increment()).isAccepted, isTrue);
      final stateAfterExecute = history.state;
      final revisionAfterExecute = history.revision;
      final undoBefore = history.undoStack;

      enginePasses = false;
      final rejectedUndo = history.undo();
      expect(rejectedUndo.isAccepted, isFalse);
      expect(history.state, stateAfterExecute);
      expect(history.revision, revisionAfterExecute);
      expect(history.undoStack, undoBefore);
      expect(history.redoStack, isEmpty);

      enginePasses = true;
      expect(history.undo().isAccepted, isTrue);
      final stateAfterUndo = history.state;
      final revisionAfterUndo = history.revision;
      final redoBefore = history.redoStack;
      final undoAfterUndo = history.undoStack;

      enginePasses = false;
      final rejectedRedo = history.redo();
      expect(rejectedRedo.isAccepted, isFalse);
      expect(history.state, stateAfterUndo);
      expect(history.revision, revisionAfterUndo);
      expect(history.undoStack, undoAfterUndo);
      expect(history.redoStack, redoBefore);
    });

    test('execute after undo clears redo stack', () {
      expect(history.execute(increment()).isAccepted, isTrue);
      expect(history.undo().isAccepted, isTrue);
      expect(history.redoStack, hasLength(1));

      final second = NoonDocumentCommand<int>(
        operationId: OperationId('second'),
        documentId: DocumentId('doc-1'),
        expectedBaseRevision: history.revision,
        candidateDigest: (candidate) => CandidateDigest('state-$candidate'),
        apply: (current) => current * 2,
        invert: (current) => current ~/ 2,
      );

      expect(history.execute(second).isAccepted, isTrue);
      expect(history.state, 20);
      expect(history.undoStack, hasLength(1));
      expect(history.redoStack, isEmpty);
    });

    test('stale base revision is rejected without changing history', () {
      final result = history.execute(increment(baseRevision: 2));
      expect(result.isAccepted, isFalse);
      expect(history.state, 10);
      expect(history.revision, Revision(0));
      expect(history.undoStack, isEmpty);
      expect(history.redoStack, isEmpty);
    });
  });
}
