import 'admission_candidate.dart';
import 'admission_receipt.dart';
import 'admission_verdict.dart';
import 'engine_validation.dart';
import 'value_objects.dart';

class AdmissionVerificationResult {
  const AdmissionVerificationResult._({
    required this.accepted,
    this.reason,
  });

  const AdmissionVerificationResult.accepted()
      : this._(accepted: true);

  const AdmissionVerificationResult.rejected(String reason)
      : this._(accepted: false, reason: reason);

  final bool accepted;
  final String? reason;
}

class DocumentCoreAdmission {
  AdmissionReceipt admit(AdmissionCandidate candidate) {
    final refs = candidate.engineValidations
        .map(
          (validation) => EngineValidationRef(
            engineId: validation.engineId,
            passed: validation.passed,
            reason: validation.reason,
          ),
        )
        .toList(growable: false);

    final accepted = refs.isNotEmpty && refs.every((ref) => ref.passed);

    return AdmissionReceipt(
      documentId: candidate.documentId,
      baseRevision: candidate.baseRevision,
      operationId: candidate.operationId,
      candidateDigest: candidate.candidateDigest,
      verdict: accepted ? AdmissionVerdict.accepted : AdmissionVerdict.rejected,
      perEngineValidationRefs: refs,
    );
  }

  AdmissionVerificationResult verifyForCommit({
    required AdmissionReceipt receipt,
    required DocumentId documentId,
    required Revision expectedBaseRevision,
    required OperationId operationId,
    required CandidateDigest candidateDigest,
  }) {
    if (receipt.verdict != AdmissionVerdict.accepted) {
      return const AdmissionVerificationResult.rejected(
        'Admission receipt is rejected.',
      );
    }
    if (receipt.documentId != documentId) {
      return const AdmissionVerificationResult.rejected(
        'DocumentId does not match the receipt.',
      );
    }
    if (receipt.baseRevision != expectedBaseRevision) {
      return const AdmissionVerificationResult.rejected(
        'Base revision does not match the expected revision.',
      );
    }
    if (receipt.operationId != operationId) {
      return const AdmissionVerificationResult.rejected(
        'OperationId does not match the receipt.',
      );
    }
    if (receipt.candidateDigest != candidateDigest) {
      return const AdmissionVerificationResult.rejected(
        'Candidate digest does not match the receipt.',
      );
    }
    if (receipt.perEngineValidationRefs.isEmpty) {
      return const AdmissionVerificationResult.rejected(
        'Admission receipt has no engine validation references.',
      );
    }
    if (receipt.perEngineValidationRefs.any((ref) => !ref.passed)) {
      return const AdmissionVerificationResult.rejected(
        'At least one engine validation did not pass.',
      );
    }
    return const AdmissionVerificationResult.accepted();
  }
}
