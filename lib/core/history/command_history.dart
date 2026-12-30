import '../admission/admission_candidate.dart';
import '../admission/admission_verdict.dart';
import '../admission/document_core_admission.dart';
import '../admission/engine_validation.dart';
import '../admission/value_objects.dart';

typedef CandidateDigestFor<TState> = CandidateDigest Function(TState candidate);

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
  })  : status = CommandExecutionStatus.accepted,
        reason = null;

  const CommandExecutionResult.rejected({
    required this.reason,
    this.receipt,
  })  : status = CommandExecutionStatus.rejected,
        state = null,
        revision = null;

  final CommandExecutionStatus status;
  final TState? state;
  final AdmissionReceipt? receipt;
  final Revision? revision;
  final String? reason;

  bool get isAccepted => status == CommandExecutionStatus.accepted;
}

class CommandHistoryController<TState> {
  CommandHistoryController({
    required TState initialState,
    required DocumentId documentId,
    required Revision initialRevision,
    required DocumentCoreAdmission admission,
    required List<EngineValidationResult> Function(TState candidate)
        engineValidationsFor,
    required List<String> Function(TState candidate) requiredEngineIdsFor,
  })  : _state = initialState,
        documentId = documentId,
        _revision = initialRevision,
        _admission = admission,
        _engineValidationsFor = engineValidationsFor,
        _requiredEngineIdsFor = requiredEngineIdsFor;

  final DocumentId documentId;
  final DocumentCoreAdmission _admission;
  final List<EngineValidationResult> Function(TState candidate)
      _engineValidationsFor;
  final List<String> Function(TState candidate) _requiredEngineIdsFor;

  TState _state;
  Revision _revision;
  final List<NoonDocumentCommand<TState>> _undoStack = [];
  final List<NoonDocumentCommand<TState>> _redoStack = [];

  TState get state => _state;
  Revision get revision => _revision;
  List<NoonDocumentCommand<TState>> get undoStack =>
      List<NoonDocumentCommand<TState>>.unmodifiable(_undoStack);
  List<NoonDocumentCommand<TState>> get redoStack =>
      List<NoonDocumentCommand<TState>>.unmodifiable(_redoStack);

  CommandExecutionResult<TState> execute(
    NoonDocumentCommand<TState> command,
  ) {
    if (command.documentId != documentId) {
      return const CommandExecutionResult<TState>.rejected(
        reason: 'Command documentId does not match the history document.',
      );
    }
    if (command.expectedBaseRevision != _revision) {
      return const CommandExecutionResult<TState>.rejected(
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

  CommandExecutionResult<TState> undo() {
    if (_undoStack.isEmpty) {
      return const CommandExecutionResult<TState>.rejected(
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
    if (_redoStack.isEmpty) {
      return const CommandExecutionResult<TState>.rejected(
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
  }) {
    try {
      final candidateState = candidateBuilder(_state);
      final digest = command.candidateDigest(candidateState);
      final receipt = _admission.admit(
        AdmissionCandidate(
          documentId: documentId,
          baseRevision: _revision,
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
        expectedBaseRevision: _revision,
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
        revision: Revision(_revision.value + 1),
      );
    } on Object catch (error) {
      return CommandExecutionResult<TState>.rejected(
        reason: 'Candidate preparation failed: $error',
      );
    }
  }
}
