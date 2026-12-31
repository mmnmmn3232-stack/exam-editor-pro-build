import 'dart:async';

import '../admission/admission_candidate.dart';
import '../admission/admission_verdict.dart';
import '../admission/document_core_admission.dart';
import '../admission/engine_validation.dart';
import '../admission/value_objects.dart';

typedef CandidateDigestFor<TState> = CandidateDigest Function(TState candidate);
typedef PersistStateCallback<TState> = Future<void> Function(
  TState state,
  Revision revision,
);

class NoonDocumentCommand<TState> {
  const NoonDocumentCommand({
    required this.operationId,
    required this.documentId,
    required this.expectedBaseRevision,
    required this.candidateDigest,
    required this.apply,
    required this.invert,
  });

  final OperationId operationId;
  final DocumentId documentId;
  final Revision expectedBaseRevision;
  final CandidateDigestFor<TState> candidateDigest;

  /// Produces a candidate only. It must not mutate [current].
  final TState Function(TState current) apply;

  /// Produces the inverse candidate only. It must not mutate [current].
  final TState Function(TState current) invert;
}

enum CommandExecutionStatus { accepted, rejected }

class CommandExecutionResult<TState> {
  const CommandExecutionResult.accepted({
    required this.state,
    required this.receipt,
    required this.revision,
  }) : status = CommandExecutionStatus.accepted,
       reason = null;

  const CommandExecutionResult.rejected({required this.reason, this.receipt})
    : status = CommandExecutionStatus.rejected,
      state = null,
      revision = null;

  final CommandExecutionStatus status;
  final TState? state;
  final AdmissionReceipt? receipt;
  final Revision? revision;
  final String? reason;

  bool get isAccepted => status == CommandExecutionStatus.accepted;
}

enum StagedCommitStatus { committed, noChanges, rejected, failed }

class StagedCommitResult<TState> {
  StagedCommitResult.committed({
    required this.state,
    required this.revision,
    required List<AdmissionReceipt> receipts,
    required this.committedCount,
  }) : status = StagedCommitStatus.committed,
       receipts = List<AdmissionReceipt>.unmodifiable(receipts),
       reason = null,
       error = null;

  const StagedCommitResult.noChanges({
    required this.state,
    required this.revision,
  }) : status = StagedCommitStatus.noChanges,
       receipts = const [],
       committedCount = 0,
       reason = null,
       error = null;

  StagedCommitResult.rejected({
    required this.reason,
    List<AdmissionReceipt> receipts = const [],
  }) : status = StagedCommitStatus.rejected,
       state = null,
       revision = null,
       receipts = List<AdmissionReceipt>.unmodifiable(receipts),
       committedCount = 0,
       error = null;

  const StagedCommitResult.failed({required this.reason, required this.error})
    : status = StagedCommitStatus.failed,
      state = null,
      revision = null,
      receipts = const [],
      committedCount = 0;

  final StagedCommitStatus status;
  final TState? state;
  final Revision? revision;
  final List<AdmissionReceipt> receipts;
  final int committedCount;
  final String? reason;
  final Object? error;

  bool get isCommitted => status == StagedCommitStatus.committed;
}

class _StagedCommandEntry<TState> {
  const _StagedCommandEntry({
    required this.command,
    required this.state,
    required this.receipt,
    required this.revision,
  });

  final NoonDocumentCommand<TState> command;
  final TState state;
  final AdmissionReceipt receipt;
  final Revision revision;
}

class CommandHistoryController<TState> {
  CommandHistoryController({
    required TState initialState,
    required this.documentId,
    required Revision initialRevision,
    required this._admission,
    required this._engineValidationsFor,
    required this._requiredEngineIdsFor,
    this._persistState,
  }) : _state = initialState,
       _revision = initialRevision;

  final DocumentId documentId;
  final DocumentCoreAdmission _admission;
  final List<EngineValidationResult> Function(TState candidate)
  _engineValidationsFor;
  final List<String> Function(TState candidate) _requiredEngineIdsFor;
  final PersistStateCallback<TState>? _persistState;

  TState _state;
  Revision _revision;
  final List<NoonDocumentCommand<TState>> _undoStack = [];
  final List<NoonDocumentCommand<TState>> _redoStack = [];
  final List<_StagedCommandEntry<TState>> _stagedEntries = [];
  List<_StagedCommandEntry<TState>>? _inFlightEntries;
  Future<StagedCommitResult<TState>>? _activeCommitFuture;
  Completer<StagedCommitResult<TState>>? _queuedCommitCompleter;

  TState get state => _state;
  Revision get revision => _revision;
  List<NoonDocumentCommand<TState>> get undoStack =>
      List<NoonDocumentCommand<TState>>.unmodifiable(_undoStack);
  List<NoonDocumentCommand<TState>> get redoStack =>
      List<NoonDocumentCommand<TState>>.unmodifiable(_redoStack);

  /// Latest uncommitted candidate state (including any in-flight batch).
  /// Falls back to committed [state] when nothing is staged or in flight.
  TState get stagedState {
    if (_stagedEntries.isNotEmpty) return _stagedEntries.last.state;
    final inFlight = _inFlightEntries;
    if (inFlight != null && inFlight.isNotEmpty) return inFlight.last.state;
    return _state;
  }

  /// Projected revision after all currently in-flight and staged commands.
  Revision get stagedRevision => Revision(
    _revision.value + (_inFlightEntries?.length ?? 0) + _stagedEntries.length,
  );

  /// Uncommitted staged commands (in-flight batch followed by pending entries).
  List<NoonDocumentCommand<TState>> get stagedCommands {
    final inFlight = _inFlightEntries;
    return List<NoonDocumentCommand<TState>>.unmodifiable([
      if (inFlight != null) ...inFlight.map((entry) => entry.command),
      ..._stagedEntries.map((entry) => entry.command),
    ]);
  }

  bool get hasStagedChanges =>
      _stagedEntries.isNotEmpty || (_inFlightEntries?.isNotEmpty ?? false);

  // Keep the mutation lock held until the public commit future completes.
  // _runSingleBatch may clear _inFlightEntries before _commitLoop resumes
  // from its await, so the active future is also part of the lock state.
  bool get isCommitting =>
      _activeCommitFuture != null || _inFlightEntries != null;

  CommandExecutionResult<TState> execute(NoonDocumentCommand<TState> command) {
    if (isCommitting) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot execute while a staged commit is in progress.',
      );
    }
    if (_stagedEntries.isNotEmpty) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot execute while uncommitted staged changes exist.',
      );
    }
    if (command.documentId != documentId) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Command documentId does not match the history document.',
      );
    }
    if (command.expectedBaseRevision != _revision) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Command base revision is stale.',
      );
    }

    final result = _admitCandidate(
      command: command,
      candidateBuilder: command.apply,
    );
    if (!result.isAccepted) return result;

    _state = result.state as TState;
    _revision = result.revision!;
    _undoStack.add(command);
    _redoStack.clear();
    return result;
  }

  /// Validates and appends [command] to the uncommitted staging buffer without
  /// mutating committed [state], [revision], or undo/redo history.
  CommandExecutionResult<TState> stage(NoonDocumentCommand<TState> command) {
    if (command.documentId != documentId) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Command documentId does not match the history document.',
      );
    }
    final expectedBase = stagedRevision;
    if (command.expectedBaseRevision != expectedBase) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Command base revision is stale for staged changes.',
      );
    }

    final result = _admitCandidateWithBase(
      command: command,
      candidateBuilder: command.apply,
      baseState: stagedState,
      baseRevision: expectedBase,
    );
    if (!result.isAccepted) return result;

    _stagedEntries.add(
      _StagedCommandEntry<TState>(
        command: command,
        state: result.state as TState,
        receipt: result.receipt!,
        revision: result.revision!,
      ),
    );
    return result;
  }

  /// Discards uncommitted staged commands without altering committed state or
  /// any commit batch currently in flight.
  void discardStaged() {
    _stagedEntries.clear();
  }

  /// Re-validates, persists (if a persistence callback is configured), and
  /// atomically commits staged changes using single-flight serialization.
  ///
  /// Concurrent calls with no newly staged commands await the active commit
  /// without issuing a duplicate save. Calls that arrive after new commands are
  /// staged during an active commit are queued behind the active save and never
  /// overlap persistence calls.
  Future<StagedCommitResult<TState>> commitStaged() {
    final activeFuture = _activeCommitFuture;
    if (activeFuture != null) {
      if (_stagedEntries.isEmpty) {
        return activeFuture;
      }
      _queuedCommitCompleter ??= Completer<StagedCommitResult<TState>>();
      return _queuedCommitCompleter!.future;
    }

    if (_stagedEntries.isEmpty) {
      return Future<StagedCommitResult<TState>>.value(
        StagedCommitResult<TState>.noChanges(
          state: _state,
          revision: _revision,
        ),
      );
    }

    final initialBatch = List<_StagedCommandEntry<TState>>.of(_stagedEntries);
    _stagedEntries.clear();
    final completer = Completer<StagedCommitResult<TState>>();
    _activeCommitFuture = completer.future;
    unawaited(_commitLoop(initialBatch, completer));
    return completer.future;
  }

  Future<void> _commitLoop(
    List<_StagedCommandEntry<TState>> initialBatch,
    Completer<StagedCommitResult<TState>> initialCompleter,
  ) async {
    var batch = initialBatch;
    var completer = initialCompleter;

    while (true) {
      final result = await _runSingleBatch(batch);
      final nextCompleter = _queuedCommitCompleter;
      _queuedCommitCompleter = null;

      if (nextCompleter == null) {
        _activeCommitFuture = null;
        completer.complete(result);
        return;
      }

      if (!result.isCommitted) {
        _activeCommitFuture = null;
        completer.complete(result);
        nextCompleter.complete(result);
        return;
      }

      if (_stagedEntries.isEmpty) {
        _activeCommitFuture = null;
        completer.complete(result);
        nextCompleter.complete(
          StagedCommitResult<TState>.noChanges(
            state: _state,
            revision: _revision,
          ),
        );
        return;
      }

      final nextBatch = List<_StagedCommandEntry<TState>>.of(_stagedEntries);
      _stagedEntries.clear();
      // Transfer the single-flight lock synchronously before releasing the
      // finished batch's future so callers never observe an unlocked gap.
      _inFlightEntries = nextBatch;
      _activeCommitFuture = nextCompleter.future;
      completer.complete(result);

      batch = nextBatch;
      completer = nextCompleter;
    }
  }

  Future<StagedCommitResult<TState>> _runSingleBatch(
    List<_StagedCommandEntry<TState>> batch,
  ) async {
    _inFlightEntries = batch;
    try {
      var candidateState = _state;
      var candidateRevision = _revision;
      final verified = <_StagedCommandEntry<TState>>[];

      for (final entry in batch) {
        final command = entry.command;
        if (command.documentId != documentId) {
          _restoreInFlight(batch);
          return StagedCommitResult<TState>.rejected(
            reason: 'Command documentId does not match the history document.',
          );
        }
        if (command.expectedBaseRevision != candidateRevision) {
          _restoreInFlight(batch);
          return StagedCommitResult<TState>.rejected(
            reason: 'Command base revision is stale.',
          );
        }

        final result = _admitCandidateWithBase(
          command: command,
          candidateBuilder: command.apply,
          baseState: candidateState,
          baseRevision: candidateRevision,
        );
        if (!result.isAccepted) {
          _restoreInFlight(batch);
          return StagedCommitResult<TState>.rejected(
            reason: result.reason ?? 'Staged command admission failed.',
            receipts: result.receipt == null ? const [] : [result.receipt!],
          );
        }

        candidateState = result.state as TState;
        candidateRevision = result.revision!;
        verified.add(
          _StagedCommandEntry<TState>(
            command: command,
            state: candidateState,
            receipt: result.receipt!,
            revision: candidateRevision,
          ),
        );
      }

      final persist = _persistState;
      if (persist != null) {
        try {
          await persist(candidateState, candidateRevision);
        } on Object catch (error) {
          _restoreInFlight(batch);
          return StagedCommitResult<TState>.failed(
            reason: 'Failed to persist staged commit: $error',
            error: error,
          );
        }
      }

      _state = candidateState;
      _revision = candidateRevision;
      _undoStack.addAll(verified.map((entry) => entry.command));
      _redoStack.clear();

      return StagedCommitResult<TState>.committed(
        state: candidateState,
        revision: candidateRevision,
        receipts: verified
            .map((entry) => entry.receipt)
            .toList(growable: false),
        committedCount: verified.length,
      );
    } finally {
      _inFlightEntries = null;
    }
  }

  void _restoreInFlight(List<_StagedCommandEntry<TState>> batch) {
    _stagedEntries.insertAll(0, batch);
  }

  CommandExecutionResult<TState> undo() {
    if (isCommitting) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot undo while a staged commit is in progress.',
      );
    }
    if (_stagedEntries.isNotEmpty) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot undo while uncommitted staged changes exist.',
      );
    }
    if (_undoStack.isEmpty) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Undo history is empty.',
      );
    }

    final command = _undoStack.last;
    final result = _admitCandidate(
      command: command,
      candidateBuilder: command.invert,
    );
    if (!result.isAccepted) return result;

    _state = result.state as TState;
    _revision = result.revision!;
    _undoStack.removeLast();
    _redoStack.add(command);
    return result;
  }

  CommandExecutionResult<TState> redo() {
    if (isCommitting) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot redo while a staged commit is in progress.',
      );
    }
    if (_stagedEntries.isNotEmpty) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Cannot redo while uncommitted staged changes exist.',
      );
    }
    if (_redoStack.isEmpty) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Redo history is empty.',
      );
    }

    final command = _redoStack.last;
    final result = _admitCandidate(
      command: command,
      candidateBuilder: command.apply,
    );
    if (!result.isAccepted) return result;

    _state = result.state as TState;
    _revision = result.revision!;
    _redoStack.removeLast();
    _undoStack.add(command);
    return result;
  }

  CommandExecutionResult<TState> _admitCandidate({
    required NoonDocumentCommand<TState> command,
    required TState Function(TState current) candidateBuilder,
  }) => _admitCandidateWithBase(
    command: command,
    candidateBuilder: candidateBuilder,
    baseState: _state,
    baseRevision: _revision,
  );

  CommandExecutionResult<TState> _admitCandidateWithBase({
    required NoonDocumentCommand<TState> command,
    required TState Function(TState current) candidateBuilder,
    required TState baseState,
    required Revision baseRevision,
  }) {
    try {
      final candidateState = candidateBuilder(baseState);
      final digest = command.candidateDigest(candidateState);
      final receipt = _admission.admit(
        AdmissionCandidate(
          documentId: documentId,
          baseRevision: baseRevision,
          operationId: command.operationId,
          candidateDigest: digest,
          requiredEngineIds: _requiredEngineIdsFor(candidateState),
          engineValidations: _engineValidationsFor(candidateState),
        ),
      );
      if (receipt.verdict != AdmissionVerdict.accepted) {
        return CommandExecutionResult<TState>.rejected(
          reason: 'DocumentCoreAdmission rejected the candidate.',
          receipt: receipt,
        );
      }

      final verification = _admission.verifyForCommit(
        receipt: receipt,
        documentId: documentId,
        expectedBaseRevision: baseRevision,
        operationId: command.operationId,
        candidateDigest: digest,
      );
      if (!verification.accepted) {
        return CommandExecutionResult<TState>.rejected(
          reason: verification.reason ?? 'Admission verification failed.',
          receipt: receipt,
        );
      }

      return CommandExecutionResult<TState>.accepted(
        state: candidateState,
        receipt: receipt,
        revision: Revision(baseRevision.value + 1),
      );
    } on Object catch (error) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Candidate preparation failed: $error',
      );
    }
  }
}
