import 'dart:async';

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

    test(
      'accepted execute increments revision and undo/redo restore states',
      () {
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
      },
    );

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

  group('S2 staged commit and save', () {
    NoonDocumentCommand<int> addCommand({
      required int amount,
      required int baseRevision,
      required String operation,
      String docId = 'doc-1',
    }) {
      return NoonDocumentCommand<int>(
        operationId: OperationId(operation),
        documentId: DocumentId(docId),
        expectedBaseRevision: Revision(baseRevision),
        candidateDigest: (candidate) => CandidateDigest('state-$candidate'),
        apply: (current) => current + amount,
        invert: (current) => current - amount,
      );
    }

    CommandHistoryController<int> createController({
      required bool Function(int candidate) enginePasses,
      PersistStateCallback<int>? persistState,
      int initialState = 10,
    }) {
      return CommandHistoryController<int>(
        initialState: initialState,
        documentId: DocumentId('doc-1'),
        initialRevision: Revision(0),
        admission: DocumentCoreAdmission(),
        engineValidationsFor: (candidate) => [
          EngineValidationResult(
            engineId: 'E1',
            passed: enginePasses(candidate),
          ),
        ],
        requiredEngineIdsFor: (_) => ['E1'],
        persistState: persistState,
      );
    }

    test(
      'keeps commit lock until commitStaged future completes without persistence',
      () async {
        final history = createController(enginePasses: (_) => true);
        history.stage(
          addCommand(amount: 5, baseRevision: 0, operation: 'op-1'),
        );

        final commit = history.commitStaged();

        // With no persistence callback, _runSingleBatch can finish before
        // _commitLoop resumes from await and completes the public future.
        expect(history.isCommitting, isTrue);
        final duringCommit = history.execute(
          addCommand(amount: 1, baseRevision: 0, operation: 'exec-in-gap'),
        );
        expect(duringCommit.isAccepted, isFalse);
        expect(history.state, 15);
        expect(history.revision, Revision(1));

        final result = await commit;
        expect(result.isCommitted, isTrue);
        expect(result.state, 15);
        expect(result.revision, Revision(1));
        expect(history.isCommitting, isFalse);
        expect(history.state, 15);
        expect(history.revision, Revision(1));
      },
    );

    test(
      'stages changes separately and commits batch with a single save',
      () async {
        final saves = <(int, int)>[];
        final history = createController(
          enginePasses: (_) => true,
          persistState: (state, revision) async {
            saves.add((state, revision.value));
          },
        );

        final s1 = history.stage(
          addCommand(amount: 5, baseRevision: 0, operation: 'op-1'),
        );
        final s2 = history.stage(
          addCommand(amount: 7, baseRevision: 1, operation: 'op-2'),
        );

        expect(s1.isAccepted, isTrue);
        expect(s2.isAccepted, isTrue);
        // Committed state stays isolated from staged changes.
        expect(history.state, 10);
        expect(history.revision, Revision(0));
        expect(history.undoStack, isEmpty);
        expect(history.hasStagedChanges, isTrue);
        expect(history.stagedState, 22);
        expect(history.stagedRevision, Revision(2));
        expect(history.stagedCommands, hasLength(2));
        expect(saves, isEmpty);

        final result = await history.commitStaged();

        expect(result.isCommitted, isTrue);
        expect(result.status, StagedCommitStatus.committed);
        expect(result.state, 22);
        expect(result.revision, Revision(2));
        expect(result.committedCount, 2);
        expect(result.receipts, hasLength(2));
        expect(saves, [(22, 2)]);
        expect(history.state, 22);
        expect(history.revision, Revision(2));
        expect(history.hasStagedChanges, isFalse);
        expect(history.stagedCommands, isEmpty);
        expect(history.undoStack, hasLength(2));
        expect(history.redoStack, isEmpty);

        // Undo/redo remain consistent after staged commit.
        expect(history.undo().isAccepted, isTrue);
        expect(history.state, 15);
        expect(history.undo().isAccepted, isTrue);
        expect(history.state, 10);
        expect(history.redo().isAccepted, isTrue);
        expect(history.state, 15);
      },
    );

    test(
      'commitStaged returns noChanges without saving when buffer is empty',
      () async {
        var saveCalls = 0;
        final history = createController(
          enginePasses: (_) => true,
          persistState: (_, __) async {
            saveCalls++;
          },
        );

        final result = await history.commitStaged();

        expect(result.status, StagedCommitStatus.noChanges);
        expect(result.isCommitted, isFalse);
        expect(result.state, 10);
        expect(result.revision, Revision(0));
        expect(saveCalls, 0);
      },
    );

    test(
      'preserves all staged changes and committed state when save fails',
      () async {
        var shouldFail = true;
        final saves = <(int, int)>[];
        final history = createController(
          enginePasses: (_) => true,
          persistState: (state, revision) async {
            saves.add((state, revision.value));
            if (shouldFail) {
              throw StateError('disk full');
            }
          },
        );

        expect(
          history
              .stage(addCommand(amount: 4, baseRevision: 0, operation: 'op-1'))
              .isAccepted,
          isTrue,
        );
        expect(
          history
              .stage(addCommand(amount: 6, baseRevision: 1, operation: 'op-2'))
              .isAccepted,
          isTrue,
        );

        final failed = await history.commitStaged();

        expect(failed.status, StagedCommitStatus.failed);
        expect(failed.isCommitted, isFalse);
        expect(failed.error, isA<StateError>());
        expect(history.state, 10);
        expect(history.revision, Revision(0));
        expect(history.undoStack, isEmpty);
        expect(history.hasStagedChanges, isTrue);
        expect(history.stagedState, 20);
        expect(history.stagedRevision, Revision(2));
        expect(
          history.stagedCommands.map((c) => c.operationId.value).toList(),
          ['op-1', 'op-2'],
        );

        // Retry succeeds with the full intact batch.
        shouldFail = false;
        final retried = await history.commitStaged();

        expect(retried.isCommitted, isTrue);
        expect(retried.state, 20);
        expect(retried.revision, Revision(2));
        expect(retried.committedCount, 2);
        expect(saves, [(20, 2), (20, 2)]);
        expect(history.state, 20);
        expect(history.revision, Revision(2));
        expect(history.hasStagedChanges, isFalse);
        expect(history.undoStack, hasLength(2));
      },
    );

    test('never commits partial batch when validation fails on a later command', () async {
      var allowSecond = true;
      var saveCalls = 0;
      final history = createController(
        enginePasses: (candidate) => allowSecond || candidate < 20,
        persistState: (_, __) async {
          saveCalls++;
        },
      );

      expect(
        history
            .stage(addCommand(amount: 5, baseRevision: 0, operation: 'op-1'))
            .isAccepted,
        isTrue,
      );
      expect(
        history
            .stage(addCommand(amount: 5, baseRevision: 1, operation: 'op-2'))
            .isAccepted,
        isTrue,
      );

      // Invalidate the second command before commitStaged runs.
      allowSecond = false;
      final rejected = await history.commitStaged();

      expect(rejected.status, StagedCommitStatus.rejected);
      expect(rejected.isCommitted, isFalse);
      expect(saveCalls, 0);
      expect(history.state, 10);
      expect(history.revision, Revision(0));
      expect(history.undoStack, isEmpty);
      expect(history.stagedCommands.map((c) => c.operationId.value).toList(), [
        'op-1',
        'op-2',
      ]);

      // Once validation passes again, retry commits the whole batch atomically.
      allowSecond = true;
      final committed = await history.commitStaged();
      expect(committed.isCommitted, isTrue);
      expect(committed.state, 20);
      expect(committed.revision, Revision(2));
      expect(saveCalls, 1);
    });

    test(
      'rejects invalid stage commands without losing prior staged items',
      () {
        final history = createController(
          enginePasses: (candidate) => candidate < 100,
        );

        expect(
          history
              .stage(addCommand(amount: 5, baseRevision: 0, operation: 'op-1'))
              .isAccepted,
          isTrue,
        );

        final wrongDoc = history.stage(
          addCommand(
            amount: 1,
            baseRevision: 1,
            operation: 'wrong-doc',
            docId: 'other-doc',
          ),
        );
        final stale = history.stage(
          addCommand(amount: 1, baseRevision: 0, operation: 'stale'),
        );
        final rejected = history.stage(
          addCommand(amount: 200, baseRevision: 1, operation: 'too-large'),
        );

        expect(wrongDoc.isAccepted, isFalse);
        expect(stale.isAccepted, isFalse);
        expect(rejected.isAccepted, isFalse);
        expect(history.state, 10);
        expect(history.revision, Revision(0));
        expect(history.stagedState, 15);
        expect(history.stagedRevision, Revision(1));
        expect(
          history.stagedCommands.map((c) => c.operationId.value).toList(),
          ['op-1'],
        );
      },
    );

    test('blocks execute, undo, and redo while staged changes exist', () {
      final history = createController(enginePasses: (_) => true);
      expect(
        history
            .execute(addCommand(amount: 3, baseRevision: 0, operation: 'init'))
            .isAccepted,
        isTrue,
      );
      expect(history.undo().isAccepted, isTrue);
      expect(
        history
            .stage(addCommand(amount: 5, baseRevision: 2, operation: 'staged'))
            .isAccepted,
        isTrue,
      );

      expect(
        history
            .execute(addCommand(amount: 1, baseRevision: 2, operation: 'exec'))
            .isAccepted,
        isFalse,
      );
      expect(history.undo().isAccepted, isFalse);
      expect(history.redo().isAccepted, isFalse);
      expect(history.state, 10);
      expect(history.revision, Revision(2));
      expect(history.stagedState, 15);
    });

    test(
      'deduplicates repeated commitStaged calls with no new staged changes',
      () async {
        final persistCompleter = Completer<void>();
        var saveCalls = 0;
        var activeSaves = 0;
        var maxActiveSaves = 0;
        final history = createController(
          enginePasses: (_) => true,
          persistState: (state, revision) async {
            saveCalls++;
            activeSaves++;
            if (activeSaves > maxActiveSaves) maxActiveSaves = activeSaves;
            try {
              await persistCompleter.future;
            } finally {
              activeSaves--;
            }
          },
        );

        history.stage(
          addCommand(amount: 5, baseRevision: 0, operation: 'op-1'),
        );

        final first = history.commitStaged();
        final duplicate = history.commitStaged();

        expect(history.isCommitting, isTrue);
        expect(history.state, 10);
        expect(history.stagedState, 15);
        expect(history.stagedCommands.map((c) => c.operationId.value), [
          'op-1',
        ]);
        expect(saveCalls, 1);

        persistCompleter.complete();
        final results = await Future.wait([first, duplicate]);

        expect(results[0].isCommitted, isTrue);
        expect(results[1].isCommitted, isTrue);
        expect(results[0].revision, Revision(1));
        expect(results[1].revision, Revision(1));
        expect(saveCalls, 1);
        expect(maxActiveSaves, 1);
        expect(history.isCommitting, isFalse);
        expect(history.state, 15);
        expect(history.revision, Revision(1));
      },
    );

    test('serializes concurrent commitStaged when new changes arrive during save', () async {
      final firstSave = Completer<void>();
      final secondSave = Completer<void>();
      final saveLog = <(int, int)>[];
      var activeSaves = 0;
      var maxActiveSaves = 0;
      var saveCount = 0;

      final history = createController(
        enginePasses: (_) => true,
        persistState: (state, revision) async {
          saveCount++;
          activeSaves++;
          if (activeSaves > maxActiveSaves) maxActiveSaves = activeSaves;
          saveLog.add((state, revision.value));
          try {
            if (saveCount == 1) {
              await firstSave.future;
            } else {
              await secondSave.future;
            }
          } finally {
            activeSaves--;
          }
        },
      );

      history.stage(addCommand(amount: 5, baseRevision: 0, operation: 'op-1'));
      final firstCommit = history.commitStaged();

      // New change arrives while first save is still in flight.
      final stagedDuringSave = history.stage(
        addCommand(amount: 8, baseRevision: 1, operation: 'op-2'),
      );
      expect(stagedDuringSave.isAccepted, isTrue);
      expect(history.state, 10);
      expect(history.stagedState, 23);
      expect(history.stagedRevision, Revision(2));
      expect(history.stagedCommands.map((c) => c.operationId.value).toList(), [
        'op-1',
        'op-2',
      ]);
      expect(
        history
            .execute(addCommand(amount: 1, baseRevision: 0, operation: 'nope'))
            .isAccepted,
        isFalse,
      );

      // Second commit request must queue behind the active save, never overlap.
      final secondCommit = history.commitStaged();
      expect(saveCount, 1);
      expect(maxActiveSaves, 1);

      firstSave.complete();
      final firstResult = await firstCommit;

      expect(firstResult.isCommitted, isTrue);
      expect(firstResult.state, 15);
      expect(firstResult.revision, Revision(1));
      expect(saveCount, 2);
      expect(maxActiveSaves, 1);

      secondSave.complete();
      final secondResult = await secondCommit;

      expect(secondResult.isCommitted, isTrue);
      expect(secondResult.state, 23);
      expect(secondResult.revision, Revision(2));
      expect(saveLog, [(15, 1), (23, 2)]);
      expect(maxActiveSaves, 1);
      expect(history.state, 23);
      expect(history.revision, Revision(2));
      expect(history.hasStagedChanges, isFalse);
      expect(history.undoStack, hasLength(2));
    });

    test('preserves newly staged change when in-flight save fails and allows retry', () async {
      final firstSave = Completer<void>();
      var saveAttempt = 0;
      final saveLog = <(int, int)>[];

      final history = createController(
        enginePasses: (_) => true,
        persistState: (state, revision) async {
          saveAttempt++;
          saveLog.add((state, revision.value));
          if (saveAttempt == 1) {
            await firstSave.future;
            throw StateError('transient write error');
          }
        },
      );

      history.stage(addCommand(amount: 5, baseRevision: 0, operation: 'op-1'));
      final firstCommit = history.commitStaged();

      // Stage op-2 while op-1 save is in flight and request another commit.
      expect(
        history
            .stage(addCommand(amount: 6, baseRevision: 1, operation: 'op-2'))
            .isAccepted,
        isTrue,
      );
      final secondCommit = history.commitStaged();

      firstSave.complete();
      final firstResult = await firstCommit;
      final secondResult = await secondCommit;

      // Neither commit reports success and op-2 does not run without op-1.
      expect(firstResult.status, StagedCommitStatus.failed);
      expect(secondResult.status, StagedCommitStatus.failed);
      expect(saveAttempt, 1);
      expect(history.state, 10);
      expect(history.revision, Revision(0));
      expect(history.undoStack, isEmpty);
      expect(history.hasStagedChanges, isTrue);
      expect(history.stagedState, 21);
      expect(history.stagedRevision, Revision(2));
      expect(history.stagedCommands.map((c) => c.operationId.value).toList(), [
        'op-1',
        'op-2',
      ]);

      // Retry commits both changes in order.
      final retryResult = await history.commitStaged();
      expect(retryResult.isCommitted, isTrue);
      expect(retryResult.state, 21);
      expect(retryResult.revision, Revision(2));
      expect(retryResult.committedCount, 2);
      expect(saveLog, [(15, 1), (21, 2)]);
      expect(history.state, 21);
      expect(history.revision, Revision(2));
      expect(history.undoStack, hasLength(2));
    });

    test('keeps change staged re-entrantly during save without losing it on success', () async {
      final saves = <(int, int)>[];
      late CommandHistoryController<int> history;
      var injected = false;
      history = createController(
        enginePasses: (_) => true,
        persistState: (state, revision) async {
          saves.add((state, revision.value));
          if (!injected) {
            injected = true;
            expect(
              history
                  .stage(
                    addCommand(amount: 9, baseRevision: 1, operation: 'op-2'),
                  )
                  .isAccepted,
              isTrue,
            );
          }
        },
      );

      history.stage(addCommand(amount: 5, baseRevision: 0, operation: 'op-1'));
      final first = await history.commitStaged();

      expect(first.isCommitted, isTrue);
      expect(history.state, 15);
      expect(history.revision, Revision(1));
      expect(history.hasStagedChanges, isTrue);
      expect(history.stagedState, 24);
      expect(history.stagedRevision, Revision(2));
      expect(history.stagedCommands.map((c) => c.operationId.value).toList(), [
        'op-2',
      ]);

      final second = await history.commitStaged();
      expect(second.isCommitted, isTrue);
      expect(history.state, 24);
      expect(history.revision, Revision(2));
      expect(saves, [(15, 1), (24, 2)]);
    });

    test(
      'discardStaged clears uncommitted entries without touching committed',
      () async {
        final firstSave = Completer<void>();
        final history = createController(
          enginePasses: (_) => true,
          persistState: (_, __) => firstSave.future,
        );

        history.stage(
          addCommand(amount: 5, baseRevision: 0, operation: 'op-1'),
        );
        final inFlight = history.commitStaged();
        history.stage(
          addCommand(amount: 7, baseRevision: 1, operation: 'op-2'),
        );

        // Discards op-2 only; op-1 stays in flight and commits cleanly.
        history.discardStaged();
        expect(
          history.stagedCommands.map((c) => c.operationId.value).toList(),
          ['op-1'],
        );

        firstSave.complete();
        final result = await inFlight;
        expect(result.isCommitted, isTrue);
        expect(history.state, 15);
        expect(history.revision, Revision(1));
        expect(history.hasStagedChanges, isFalse);
      },
    );
  });
}
