import 'package:flutter_test/flutter_test.dart';
import 'package:professional_exam_editor/core/admission/admission_candidate.dart';
import 'package:professional_exam_editor/core/admission/admission_verdict.dart';
import 'package:professional_exam_editor/core/admission/document_core_admission.dart';
import 'package:professional_exam_editor/core/admission/engine_validation.dart';
import 'package:professional_exam_editor/core/admission/value_objects.dart';

void main() {
  group('DocumentCoreAdmission', () {
    final admission = DocumentCoreAdmission();
    final documentId = DocumentId('doc-1');
    final revision = Revision(4);
    final operationId = OperationId('op-1');
    final digest = CandidateDigest(' ABC123 ');

    AdmissionCandidate candidate({
      List<String> requiredEngineIds = const ['E1', 'E2'],
      List<EngineValidationResult>? validations,
      CandidateDigest? candidateDigest,
    }) {
      return AdmissionCandidate(
        documentId: documentId,
        baseRevision: revision,
        operationId: operationId,
        candidateDigest: candidateDigest ?? digest,
        requiredEngineIds: requiredEngineIds,
        engineValidations: validations ??
            [
              EngineValidationResult(engineId: 'E1', passed: true),
              EngineValidationResult(engineId: 'E2', passed: true),
            ],
      );
    }

    AdmissionVerificationResult verify(
      AdmissionReceipt receipt, {
      DocumentId? document,
      Revision? baseRevision,
      OperationId? operation,
      CandidateDigest? candidateHash,
    }) {
      return admission.verifyForCommit(
        receipt: receipt,
        documentId: document ?? documentId,
        expectedBaseRevision: baseRevision ?? revision,
        operationId: operation ?? operationId,
        candidateDigest: candidateHash ?? digest,
      );
    }

    test('accepts exact operation-specific engine contributions', () {
      final receipt = admission.admit(
        candidate(
          requiredEngineIds: [' e1 ', 'e2'],
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: 'E2', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.accepted);
      expect(receipt.perEngineValidationRefs.map((ref) => ref.engineId),
          ['E1', 'E2']);
      expect(verify(receipt).accepted, isTrue);
    });

    test('supports an operation requiring a different dynamic engine set', () {
      final receipt = admission.admit(
        candidate(
          requiredEngineIds: ['CustomEngine', 'E6'],
          validations: [
            EngineValidationResult(engineId: 'customengine', passed: true),
            EngineValidationResult(engineId: 'e6', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.accepted);
      expect(receipt.perEngineValidationRefs.map((ref) => ref.engineId),
          ['CUSTOMENGINE', 'E6']);
    });

    test('rejects a missing required engine validation', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(verify(receipt).accepted, isFalse);
    });

    test('rejects an extra engine validation', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: 'E2', passed: true),
            EngineValidationResult(engineId: 'E3', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
    });

    test('rejects duplicate required engine IDs after normalization', () {
      final receipt = admission.admit(
        candidate(
          requiredEngineIds: ['E1', ' e1 '],
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: 'E2', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
    });

    test('rejects duplicate validation engine IDs after normalization', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: ' e1 ', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(receipt.perEngineValidationRefs.map((ref) => ref.engineId),
          ['E1', 'E1']);
      expect(verify(receipt).accepted, isFalse);
    });

    test('rejects an empty required engine set', () {
      expect(
        () => candidate(requiredEngineIds: []),
        throwsArgumentError,
      );
    });

    test('rejects a composite candidate when one required engine rejects', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(
              engineId: 'E2',
              passed: false,
              reason: 'unsupported operation',
            ),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(verify(receipt).accepted, isFalse);
    });

    test('rejects changed digest, document, operation, and stale revision', () {
      final receipt = admission.admit(candidate());

      expect(verify(receipt, candidateHash: CandidateDigest('different')).accepted,
          isFalse);
      expect(verify(receipt, document: DocumentId('other-doc')).accepted, isFalse);
      expect(verify(receipt, operation: OperationId('other-op')).accepted, isFalse);
      expect(verify(receipt, baseRevision: Revision(3)).accepted, isFalse);
    });

    test('rejects a rejected receipt at commit verification', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(verify(receipt).accepted, isFalse);
    });

    test('candidate and receipt validation lists are unmodifiable', () {
      final source = [
        EngineValidationResult(engineId: 'E1', passed: true),
        EngineValidationResult(engineId: 'E2', passed: true),
      ];
      final candidateValue = candidate(validations: source);
      source.add(EngineValidationResult(engineId: 'E3', passed: true));

      expect(candidateValue.engineValidations, hasLength(2));
      expect(
        () => candidateValue.engineValidations.add(
          EngineValidationResult(engineId: 'E3', passed: true),
        ),
        throwsUnsupportedError,
      );

      final receipt = admission.admit(candidateValue);
      expect(
        () => receipt.perEngineValidationRefs.add(
          EngineValidationRef(engineId: 'E4', passed: true),
        ),
        throwsUnsupportedError,
      );
    });

    test('rejects empty identifiers and negative revisions', () {
      expect(() => DocumentId('  '), throwsArgumentError);
      expect(() => OperationId(''), throwsArgumentError);
      expect(() => CandidateDigest('  '), throwsArgumentError);
      expect(() => EngineValidationResult(engineId: '  ', passed: true),
          throwsArgumentError);
      expect(() => Revision(-1), throwsArgumentError);
    });

    test('normalizes opaque IDs and candidate digest as specified', () {
      expect(DocumentId('  Doc-A  ').value, 'Doc-A');
      expect(OperationId('  Op-A  ').value, 'Op-A');
      expect(DocumentId('Doc-A'), isNot(DocumentId('doc-a')));
      expect(OperationId('Op-A'), isNot(OperationId('op-a')));
      expect(CandidateDigest('  AbC123  ').value, 'abc123');
      expect(CandidateDigest('not-a-fixed-length-hash').value,
          'not-a-fixed-length-hash');
    });

    test('stores engine IDs in the same canonical form used for comparison', () {
      final result = EngineValidationResult(
        engineId: '  customEngine  ',
        passed: true,
      );
      final ref = EngineValidationRef(
        engineId: '  customEngine  ',
        passed: true,
      );

      expect(result.engineId, 'CUSTOMENGINE');
      expect(ref.engineId, 'CUSTOMENGINE');
    });

    test('receipt validation references preserve engine outcomes', () {
      final receipt = admission.admit(candidate());

      expect(receipt.perEngineValidationRefs.map((ref) => ref.engineId),
          ['E1', 'E2']);
      expect(receipt.perEngineValidationRefs.every((ref) => ref.passed), isTrue);
    });

    test('receipt is issued by DocumentCoreAdmission with immutable references',
        () {
      final source = <EngineValidationResult>[
        EngineValidationResult(engineId: 'E1', passed: true),
        EngineValidationResult(engineId: 'E2', passed: true),
      ];
      final receipt = admission.admit(candidate(validations: source));
      source.clear();

      expect(receipt.verdict, AdmissionVerdict.accepted);
      expect(receipt.perEngineValidationRefs, hasLength(2));
      expect(
        () => receipt.perEngineValidationRefs.add(
          EngineValidationRef(engineId: 'E3', passed: true),
        ),
        throwsUnsupportedError,
      );
    });
  });
}
