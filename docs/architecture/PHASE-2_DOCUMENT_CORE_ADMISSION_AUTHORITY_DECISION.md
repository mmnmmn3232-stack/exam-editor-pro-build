# Document Core Admission Authority — Owner-Approved Architecture Decision

**Decision ID:** DC-ADM-001  
**Decision date:** 2026-11-30  
**Decision authority:** Project owner, Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي)  
**Status:** **APPROVED — ARCHITECTURAL PRINCIPLE**  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch at decision baseline:** `phase-2-engine-map`  
**Baseline commit reviewed:** `19cf3ee10f3c93e3a7c9463a6b7710fd634fd4a6`

## 1. Decision

Document Core is the sole coordinator and authority that issues the final accept/reject decision for a document candidate. E1–E7 retain ownership of their respective domain validation rules and attestations. Persistence must not store a document as an accepted document unless the exact candidate being committed is bound to a valid Core admission decision.

Persistence remains responsible for storage integrity, durable transactions, concurrency control, and technical consistency. Core admission is not a database commit and does not transfer Persistence ownership to Core.

## 2. Binding responsibility boundaries

- **Document Core:** owns canonical document-level structure and invariants; coordinates applicable owner validators; consolidates validation outcomes; issues the single final admission decision; returns explicit rejection reasons; supplies an accepted immutable or safely isolated snapshot.
- **E1–E7:** each remains authoritative for validation rules and semantics inside its approved ownership boundary. Core must not duplicate or absorb those rules. It may validate document-level identity/reference integrity and consume owner-provided validation outcomes.
- **Producers:** new-document creation, editor mutations, Legacy Import, Backup Restore, and any future mutation source submit candidates; none may self-certify acceptance.
- **Persistence:** accepts only an admitted candidate whose decision is valid for the exact candidate/version being committed; it owns durable write, transaction, concurrency, recovery, and storage integrity behavior.
- **Command & History:** remains a separate owner. Admission is not command dispatch, history recording, undo, or redo.

## 3. Candidate-to-decision binding and race prevention

An admission decision must be bound to the exact candidate snapshot, not merely to a mutable object reference or a Boolean flag. The detailed contract must define, at minimum:

- stable document identity and candidate revision/version;
- document schema identity/version and applicable validation/ruleset context;
- a content fingerprint or equivalent immutable snapshot identity;
- validation outcomes and explicit rejection reasons;
- decision identity, outcome and provenance.

The accepted snapshot must not be mutable after admission. If the candidate changes, the previous decision is no longer valid and admission must be repeated. Persistence must verify that the committed bytes/revision are the same candidate covered by the decision, with concurrency/transaction semantics that prevent a check-then-write race (TOCTOU). The exact fingerprint algorithm, token/receipt representation, transaction mechanism and API shape remain to be specified; this decision does not prematurely select them.

## 4. Required admission coverage

The target architecture applies consistently to all candidate-producing paths, including:

1. new-document creation;
2. editor mutation/save;
3. Legacy Import;
4. Backup Restore.

Successful parsing, conversion, deserialization, serialization or asset restoration is not itself admission. No producer may create an accepted/persisted document through a bypass path.

## 5. Explicit non-goals and ownership safeguards

This decision does not create a large validation subsystem, duplicate E1–E7 validators, establish a second asset registry, transfer asset lifecycle from E6, transfer question semantics/content ordering from E7, or merge Core with Persistence or Command & History. A small Core-owned coordination boundary is preferred over a heavyweight intermediary layer.

## 6. Required follow-up contract and proof

The detailed Document Admission Contract must define candidate and accepted-snapshot types, validator invocation/attestation boundaries, decision result/reasons, decision binding, immutability, schema/ruleset context, failure behavior, and Persistence's commit-time verification.

Closure evidence must prove:
- all four named producer paths and any additional discovered mutation path submit through the same Core admission authority;
- accepted decisions cannot be replayed for a changed candidate or different document;
- rejected or unvalidated candidates cannot be persisted as accepted;
- persistence verifies the exact admitted snapshot at commit under concurrency;
- owner-specific validators remain within E1–E7 boundaries;
- authored and executed tests cover acceptance, rejection, mutation-after-admission, stale decision, bypass attempts, and transactional/concurrency failures;
- evidence is tied to a specific repository commit and test/CI execution.

## 7. Approval and scope limits

This approval fixes the architectural principle and responsibility split only. It does **not** approve the detailed technical API/contract, implementation, schema changes, tests, CI, builds, APKs, migrations, backup/restore execution, runtime/device acceptance, or transition to Command & History. Those activities remain subject to the project's separate authorization and evidence gates.

**Document Core status is unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN pending evidence. No requirement is promoted and no closure is declared.

## 8. Change boundary

Documentation/governance only. No application code, tests, CI workflow, build, APK, database schema, migration, user data, or runtime behavior was changed or executed.


 
## 9. Detailed contract companion — 2026-11-30

The follow-on technical design is recorded separately in [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), DAC-DC-001 v0.1. It is a **proposal for owner review**, not an amendment to or automatic consequence of this approved decision. It elaborates conceptual interfaces, candidate snapshots, owner-validator attestations, result/failure semantics, exact-candidate receipt binding, Persistence commit checks, concurrency obligations, producer flows, and evidence criteria.

DC-ADM-001 remains the approved architectural principle. The detailed API, snapshot canonicalization/fingerprint, revision model, receipt capability, validator applicability manifest, E6 asset staging/compensation, warning policy, and batch import semantics remain unresolved until separately reviewed and approved. This section does not authorize implementation or verification.
