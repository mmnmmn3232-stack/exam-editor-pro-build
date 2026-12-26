import 'engine_validation.dart';
import 'value_objects.dart';

class AdmissionCandidate {
  AdmissionCandidate({
    required this.documentId,
    required this.baseRevision,
    required this.operationId,
    required this.candidateDigest,
    required List<EngineValidationResult> engineValidations,
  }) : engineValidations =
            List<EngineValidationResult>.unmodifiable(engineValidations);

  final DocumentId documentId;
  final Revision baseRevision;
  final OperationId operationId;
  final CandidateDigest candidateDigest;
  final List<EngineValidationResult> engineValidations;
}
