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
      List<EngineValidationResult>? validations,
    }) {
      return AdmissionCandidate(
        documentId: documentId,
        baseRevision: revision,
        operationId: operationId,
        candidateDigest: digest,
        engineValidations: validations ??
            [
              EngineValidationResult(engineId: 'E1', passed: true),
              EngineValidationResult(engineId: 'E2', passed: true),
            ],
      );
    }

    test('accepts a valid candidate and verifies its receipt', () {
      final receipt = admission.admit(candidate());

      expect(receipt.verdict, AdmissionVerdict.accepted);
      expect(
        admission
            .verifyForCommit(
              receipt: receipt,
              documentId: documentId,
              expectedBaseRevision: revision,
              operationId: operationId,
              candidateDigest: CandidateDigest('abc123'),
            )
            .accepted,
        isTrue,
      );
    });

    test('rejects a composite candidate when one engine rejects', () {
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
      expect(
        admission
            .verifyForCommit(
              receipt: receipt,
              documentId: documentId,
              expectedBaseRevision: revision,
              operationId: operationId,
              candidateDigest: digest,
            )
            .accepted,
        isFalse,
      );
    });

    test('explicitly rejects an empty engine validation list', () {
      final receipt = admission.admit(candidate(validations: []));

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(receipt.perEngineValidationRefs, isEmpty);
    });

    test('rejects duplicate engine IDs without regard to case', () {
      final receipt = admission.admit(
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: 'e1', passed: true),
          ],
        ),
      );

      expect(receipt.verdict, AdmissionVerdict.rejected);
      expect(receipt.perEngineValidationRefs, hasLength(2));
      expect(
        admission
            .verifyForCommit(
              receipt: receipt,
              documentId: documentId,
              expectedBaseRevision: revision,
              operationId: operationId,
              candidateDigest: digest,
            )
            .accepted,
        isFalse,
      );
    });

    test('never issues an accepted receipt for inconsistent validations', () {
      final invalidCandidates = [
        candidate(validations: []),
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: false),
          ],
        ),
        candidate(
          validations: [
            EngineValidationResult(engineId: 'E1', passed: true),
            EngineValidationResult(engineId: ' e1 ', passed: true),
          ],
        ),
      ];

      for (final invalidCandidate in invalidCandidates) {
        expect(
          admission.admit(invalidCandidate).verdict,
          AdmissionVerdict.rejected,
        );
      }
    });

    test('rejects changed digest, document, operation, and stale revision', () {
      final receipt = admission.admit(candidate());

      AdmissionVerificationResult verify({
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

      expect(verify(candidateHash: CandidateDigest('different')).accepted, isFalse);
      expect(verify(document: DocumentId('other-doc')).accepted, isFalse);
      expect(verify(operation: OperationId('other-op')).accepted, isFalse);
      expect(verify(baseRevision: Revision(3)).accepted, isFalse);
    });

    test('candidate and receipt validation lists are unmodifiable', () {
      final source = [
        EngineValidationResult(engineId: 'E1', passed: true),
      ];
      final candidateValue = candidate(validations: source);
      source.add(EngineValidationResult(engineId: 'E2', passed: true));

      expect(candidateValue.engineValidations, hasLength(1));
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
      expect(() => Revision(-1), throwsArgumentError);
    });

    test('normalizes candidate digest', () {
      expect(CandidateDigest('  AbC123  ').value, 'abc123');
    });

    test('receipt validation references preserve engine outcomes', () {
      final receipt = admission.admit(candidate());
      expect(
        receipt.perEngineValidationRefs.map((ref) => ref.engineId),
        ['E1', 'E2'],
      );
      expect(receipt.perEngineValidationRefs.every((ref) => ref.passed), isTrue);
    });

    test('receipt is issued by DocumentCoreAdmission with immutable references', () {
      final source = <EngineValidationResult>[
        EngineValidationResult(engineId: 'E1', passed: true),
      ];
      final receipt = admission.admit(candidate(validations: source));
      source.clear();

      expect(receipt.verdict, AdmissionVerdict.accepted);
      expect(receipt.perEngineValidationRefs, hasLength(1));
      expect(
        () => receipt.perEngineValidationRefs.add(
          EngineValidationRef(engineId: 'E2', passed: true),
        ),
        throwsUnsupportedError,
      );
    });
  });
}
