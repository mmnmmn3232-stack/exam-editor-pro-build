part of 'document_core_admission.dart';

class AdmissionReceipt {
  AdmissionReceipt._({
    required this.documentId,
    required this.baseRevision,
    required this.operationId,
    required this.candidateDigest,
    required this.verdict,
    required List<EngineValidationRef> perEngineValidationRefs,
  }) : perEngineValidationRefs =
            List<EngineValidationRef>.unmodifiable(perEngineValidationRefs);

  final DocumentId documentId;
  final Revision baseRevision;
  final OperationId operationId;
  final CandidateDigest candidateDigest;
  final AdmissionVerdict verdict;
  final List<EngineValidationRef> perEngineValidationRefs;
}
