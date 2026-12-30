import 'engine_validation.dart';
import 'value_objects.dart';

class AdmissionCandidate {
  AdmissionCandidate({
    required this.documentId,
    required this.baseRevision,
    required this.operationId,
    required this.candidateDigest,
    required List<String> requiredEngineIds,
    required List<EngineValidationResult> engineValidations,
  })  : requiredEngineIds = List<String>.unmodifiable(
          requiredEngineIds.map(normalizeEngineId),
        ),
        engineValidations =
            List<EngineValidationResult>.unmodifiable(engineValidations) {
    if (this.requiredEngineIds.isEmpty) {
      throw ArgumentError.value(
        requiredEngineIds,
        'requiredEngineIds',
        'At least one engine is required for admission.',
      );
    }
  }

  final DocumentId documentId;
  final Revision baseRevision;
  final OperationId operationId;
  final CandidateDigest candidateDigest;

  /// The operation-specific engine contribution set supplied by its context.
  final List<String> requiredEngineIds;

  final List<EngineValidationResult> engineValidations;
}
