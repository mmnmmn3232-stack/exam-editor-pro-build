# Document Admission Contract — Proposed Technical Design

**Contract ID:** DAC-DC-001  
**Version:** 0.1 — design proposal  
**Date:** 2026-11-30  
**Status:** **OWNER-APPROVED ENGINEERING BASELINE — DESIGN ONLY; IMPLEMENTATION NOT AUTHORIZED**  
**Governing decision:** DC-ADM-001 (owner-approved architectural principle)  
**Repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Branch:** phase-2-engine-map  
**Design baseline:** 1fd39027a4625e0a4ceaff77cff04c52d41dca0c

## 1. Purpose and authority

This proposal translates DC-ADM-001 into a reviewable technical contract for candidate admission, owner validation, and persistence hand-off.

It defines conceptual interfaces, data obligations, result semantics, failure handling, producer-path requirements, and testable evidence. It deliberately does not select a concrete Dart API, digest algorithm, database schema, transaction implementation, or asset-staging protocol where those choices require further source investigation or owner approval.

**Approval boundary:** DC-ADM-001 approves the architectural principle and responsibility split. The project owner has separately approved DAC-DC-001 v0.1 as the engineering baseline for continued design work. This approval is limited to the documented design and does not authorize implementation, schema change, migration, test execution, CI, build, APK, or runtime acceptance.

## 2. Binding principles inherited from DC-ADM-001

1. Document Core is the sole coordinator and authority issuing the final ACCEPTED or REJECTED admission decision.
2. E1–E7 retain ownership of their respective validation rules and semantics. Core must not duplicate or absorb them.
3. Producers submit candidates; they cannot self-certify acceptance.
4. Persistence may commit a document as accepted only when the exact candidate being committed is bound to a valid Core admission decision.
5. The accepted candidate must be immutable or safely isolated. Any change invalidates the prior admission.
6. Persistence owns durable storage, transaction, concurrency, recovery, and technical consistency.
7. Parsing, conversion, deserialization, successful asset extraction, or backup restoration is not itself admission.

## 3. Scope and explicit non-goals

### In scope

- New-document creation.
- Editor mutation and save.
- Legacy Import.
- Backup Restore.
- Any additional production path discovered that can create, replace, or mutate accepted document state.
- Candidate identity, schema compatibility, document-wide invariants, owner-validator coordination, admission decision, and exact-candidate persistence binding.

### Out of scope

- Taking ownership of E1–E7 domain semantics.
- Replacing E6 asset identity, registry, reference, or lifecycle ownership.
- Replacing E7 question semantics, content ordering, or question-position ownership.
- Making Document Core the database, file store, or transaction manager.
- Treating admission as command dispatch, undo/redo, or history recording; Command & History remains separately owned.
- Defining PDF rendering or export validity as a substitute for document admission.
- Selecting a cryptographic or non-cryptographic digest, token format, database revision schema, or concrete transaction strategy in this proposal.

## 4. Contract vocabulary

| Term | Meaning |
|---|---|
| Candidate | A proposed document state submitted by a producer and not yet admitted |
| Candidate Snapshot | A stable, isolated representation of the exact candidate content to be validated and later committed |
| Candidate Identity | Document identity plus a unique candidate/attempt identity |
| Base Revision | The persisted revision the producer expects to replace; absent for a new document |
| Content Fingerprint | A deterministic identity for the complete persisted candidate snapshot |
| Validation Obligation | A required check owned by Core or by an applicable E1–E7 validator |
| Validator Attestation | A versioned result from the owner of a validation rule |
| Admission Decision | Core's final ACCEPTED or REJECTED decision |
| Admission Receipt | A Core-issued, non-producer-forgeable reference binding ACCEPTED to the exact snapshot and validation context |
| Admitted Candidate | The immutable snapshot plus its valid receipt, suitable for submission to Persistence |
| Commit Result | Persistence's separate report of whether the admitted candidate was durably committed |

The words "accepted" and "committed" are not interchangeable. Admission is a domain decision; commit is a storage outcome.

## 5. Candidate input contract

A request to Core should carry the following conceptual information.

| Input | Required | Owner / rule |
|---|---:|---|
| Candidate snapshot | Yes | Producer supplies; Core freezes or verifies isolation |
| Document identity | Yes | Must be stable and valid under the Core identity contract |
| Candidate identity | Yes | Unique per admission attempt; must not be reused for different content |
| Schema identity and version | Yes | Must be explicit; unknown versions cannot silently be treated as the current version |
| Producer/source kind | Yes | NEW_DOCUMENT, EDITOR_MUTATION, LEGACY_IMPORT, BACKUP_RESTORE, or another registered source |
| Base persisted revision | Conditional | Required for updates; absent only for a create operation |
| Validation context | Yes | Core selects/records the applicable policy and validator-set versions |
| Operation/correlation identity | Recommended | Supports tracing across producer, Core, validators, and Persistence |
| Content fingerprint | Core-derived | Producer-supplied digest is never trusted as proof of snapshot identity |

### 5.1 Snapshot requirements

- The snapshot must contain all fields that will be persisted, including document metadata, pages, elements, sheet settings, and relevant references.
- It must be isolated from mutable editor or importer state before validation begins.
- Core and Persistence must operate on the same logical snapshot, not independently re-read a mutable source object.
- The canonical representation used for fingerprinting must cover every persisted semantic field and reference whose change could affect validity.
- The canonicalization rules and fingerprint algorithm remain open design decisions. They must be deterministic across validation and commit.
- Ephemeral UI state may be excluded only when it is demonstrably not part of persisted document state.
- If the snapshot changes after validation, its receipt is invalid. A new candidate identity and a new admission attempt are required.

### 5.2 Source kind is provenance, not privilege

A BACKUP_RESTORE candidate is not trusted merely because it came from a backup. A LEGACY_IMPORT candidate is not accepted merely because conversion succeeded. Source kind is recorded for diagnostics, policy selection, and evidence traceability; it must not create a bypass.

## 6. Validation contract and ownership

Core coordinates the validation plan. It does not implement every domain rule itself.

### 6.1 Core-owned checks

Core is responsible for document-wide rules within its approved boundary, including:

- Presence and validity of the document identity.
- Recognition of the document schema identity/version and compatibility policy.
- Generic document-envelope and structural integrity.
- Cross-document or document-wide invariants that are explicitly assigned to Core.
- Completeness of the required validation plan.
- Consistency of validator attestations and their policy/version context.
- Consolidation of results and issuance of the final admission decision.

Core must not infer or reimplement specialized semantics owned by E1–E7.

### 6.2 Owner validators

Each owner validator is authoritative only for the rules within its owner's boundary. Illustrative boundaries already recorded by the project include:

- E6: assets, AssetId, asset reference registry, and asset lifecycle.
- E7: semantic question content, block ordering, and question positions.
- E1–E5: their respective approved engine-owned structures and invariants.

A validator is invoked when the candidate contains data or operations within its declared scope, or when the approved validation policy explicitly requires it. This does **not** mean every E1–E7 validator must run for every document save.

Applicability must be explicit and auditable. Core must not silently omit a required validator because it is unavailable or not yet implemented.

### 6.3 Conceptual validator interface

**DocumentValidator.validate(snapshot, validationContext) → ValidatorReport**

A report should include:

- Owner/system identity.
- Validator identity and validator version.
- Candidate identity and snapshot fingerprint examined.
- Outcome: PASS, FAIL, NOT_APPLICABLE, or ERROR.
- Structured issues, each with a stable code, severity, affected entity/path where available, and explanation.
- Policy/contract version used.

NOT_APPLICABLE is valid only when the responsible validator explicitly establishes that its owned domain is absent or irrelevant. A missing validator is not equivalent to NOT_APPLICABLE.

### 6.4 Validation plan completeness

Before ACCEPTED can be issued, Core must establish that:

1. All Core-mandatory checks ran and passed.
2. Every applicable mandatory owner validator ran and passed.
3. Every non-applicable validator has an explicit, owner-grounded NOT_APPLICABLE result where the policy requires an attestation.
4. Every report belongs to the same candidate snapshot and validation context.
5. No mandatory check is missing, errored, timed out, or based on a different snapshot.

A missing mandatory validator or unavailable validation policy prevents acceptance. It must not be converted into a successful result.

## 7. Conceptual Core interface

The following names describe responsibilities, not an approved Dart API.

### 7.1 Admission entry point

**DocumentAdmissionAuthority.admit(AdmissionRequest) → AdmissionResult**

Responsibilities:

1. Freeze or verify the candidate snapshot.
2. Establish candidate identity and schema context.
3. Derive the required validation plan from the approved policy and ownership manifest.
4. Run Core-owned checks.
5. Request applicable E1–E7 validator attestations.
6. Verify that all required reports refer to the same snapshot and context.
7. Consolidate the result.
8. Issue an Admission Receipt only when the final outcome is ACCEPTED.
9. Return structured rejection reasons or a blocked evaluation when a final decision cannot safely be made.

### 7.2 Admission result

Admission evaluation has three operational outcomes:

| Outcome | Meaning | Receipt issued? | Persistence allowed? |
|---|---|---:|---:|
| ACCEPTED | All mandatory checks passed for the exact snapshot | Yes | Yes, subject to commit-time verification |
| REJECTED | One or more mandatory domain/contract rules definitively failed | No | No |
| BLOCKED | A final decision cannot be made because required validation or decision context is unavailable, incomplete, or errored | No | No |

**Important distinction:** BLOCKED is an evaluation/operational state, not a third final admission decision. The final domain decision remains ACCEPTED or REJECTED. A blocked attempt has no admission receipt and cannot be persisted as accepted.

### 7.3 Admission Receipt

An ACCEPTED receipt must bind, at minimum:

- Decision identity and issuing Core authority.
- Document identity.
- Candidate identity.
- Schema identity/version.
- Candidate revision or equivalent snapshot identity.
- Content fingerprint of the exact snapshot.
- Validation policy and required validator-set versions.
- References to the validator attestations used.
- Decision timestamp and trace/correlation identity.

The receipt must be opaque or otherwise protected against producer construction or alteration within the application's architecture. A plain caller-set Boolean such as isAccepted is not a valid receipt.

This is an application architecture capability, not a claim of cryptographic protection against a hostile device owner or arbitrary code execution. Whether a signed receipt is necessary remains an explicit threat-model decision.

## 8. Structured rejection and blocked-reason taxonomy

Codes below are proposed stable categories. Their final names and granularity remain subject to contract review.

### 8.1 Definitive rejection reasons

| Proposed code | Meaning |
|---|---|
| DOCUMENT_ID_MISSING | Required document identity is absent |
| DOCUMENT_ID_INVALID | Identity violates the approved identity contract |
| SCHEMA_VERSION_UNSUPPORTED | Schema version is known but unsupported by the active compatibility policy |
| DOCUMENT_STRUCTURE_INVALID | Candidate structure violates a Core-owned structural invariant |
| DOCUMENT_INVARIANT_VIOLATION | A definitive Core-owned document-wide invariant failed |
| OWNER_VALIDATION_FAILED | An E1–E7 owner validator reported a definitive owned-rule violation |
| REFERENCE_INTEGRITY_FAILED | A required reference is definitively invalid under its owning contract |
| VALIDATION_POLICY_VIOLATION | Candidate violates an explicit mandatory admission policy |
| CANDIDATE_SNAPSHOT_INVALID | Candidate cannot be represented as the required valid snapshot |

Owner-specific reports should retain their original issue codes and owner identity; Core should not flatten away the source of the violation.

### 8.2 Blocked reasons — no final decision

| Proposed code | Meaning |
|---|---|
| REQUIRED_VALIDATOR_UNAVAILABLE | A mandatory applicable validator cannot be invoked |
| VALIDATOR_EXECUTION_ERROR | A validator failed operationally without establishing a domain violation |
| VALIDATOR_TIMEOUT | A required validation did not complete within policy |
| VALIDATION_POLICY_UNAVAILABLE | Core cannot establish the applicable validation policy |
| VALIDATOR_SET_INCOMPLETE | Required owner attestations are missing |
| SNAPSHOT_FINGERPRINT_UNAVAILABLE | Exact snapshot identity cannot safely be established |
| VALIDATION_CONTEXT_MISMATCH | Reports do not share the required candidate/policy context |

An operational error must not be mislabeled as a domain rejection. Both REJECTED and BLOCKED prohibit persistence.

### 8.3 Issue severity

- ERROR: mandatory violation; results in REJECTED when the violation is definitive.
- WARNING: non-blocking only when an approved policy explicitly permits it.
- INFO: diagnostic only.

Unknown issue codes or severities must fail closed for mandatory validation rather than being silently treated as warnings.

## 9. Persistence hand-off contract

### 9.1 Conceptual interface

**DocumentPersistence.commit(AdmittedCandidate, expectedBaseRevision) → CommitResult**

The public producer-facing save contract must not accept a raw document as an accepted document. It must require a Core-issued admitted candidate or equivalent unforgeable application capability.

Persistence must verify, before writing:

1. Receipt issuer and accepted outcome are valid.
2. Receipt document identity matches the candidate.
3. Receipt candidate identity matches the candidate.
4. Receipt schema identity/version matches the candidate.
5. Receipt fingerprint matches the exact snapshot bytes/content being committed.
6. Required validation context and attestations are present and consistent.
7. The candidate has not changed since admission.
8. The expected base revision is still current (or the document is still absent for a create operation).

The checks that protect the database write must be performed within the same transaction or concurrency-safe commit protocol as the write. A check performed earlier and trusted later is insufficient.

### 9.2 Concurrency and stale decisions

- For a new document, commit must establish that the expected identity does not already exist, unless an explicitly approved create/replace policy says otherwise.
- For an update, commit must compare the candidate's expected base revision with the current persisted revision.
- If another writer has changed the document, Persistence returns a conflict; it must not silently overwrite the newer state.
- A conflict requires reload/rebase and a new admission attempt for the resulting candidate.
- Replaying a receipt for a different document, candidate, schema, revision, or fingerprint must fail.
- The exact revision storage model and database compare-and-swap/transaction mechanism remain open.

### 9.3 Commit outcomes

| Commit result | Meaning | Accepted document persisted? |
|---|---|---:|
| COMMITTED | Exact admitted snapshot durably committed | Yes |
| ADMISSION_RECEIPT_INVALID | Receipt missing, invalid, mismatched, or not ACCEPTED | No |
| CANDIDATE_MISMATCH | Committed candidate differs from the admitted snapshot | No |
| REVISION_CONFLICT | Stored base revision changed since candidate creation | No |
| STORAGE_FAILURE | Durable write failed or transaction rolled back | No |
| COMMIT_INDETERMINATE | Outcome cannot be safely established after an infrastructure failure | Must be reconciled before retry; never assume success |

Persistence's result does not replace or rewrite Core's admission decision. An ACCEPTED candidate can fail to commit; it remains uncommitted and must not be represented as a successfully saved document.

### 9.4 Raw write bypasses

The target architecture must remove or encapsulate producer-accessible write paths that can persist accepted documents without a receipt. A private helper inside Persistence may write database rows, but no producer or unrelated component may call it directly.

The existence of a Core API alone is not proof of enforcement. The database write boundary and all callers must be traced.

## 10. Four mandatory producer flows

### 10.1 New document

1. Producer constructs the initial candidate.
2. Candidate is frozen and submitted to Core.
3. Core executes the required checks and issues ACCEPTED, REJECTED, or BLOCKED.
4. Only an ACCEPTED candidate is submitted to Persistence.
5. Persistence verifies the receipt and expected absence/revision atomically before commit.

### 10.2 Editor mutation/save

1. Editor changes produce a candidate snapshot; mutable UI state is not itself an admitted document.
2. Save captures a stable snapshot and its expected base revision.
3. Core validates that exact snapshot.
4. Persistence commits only that snapshot with its receipt.
5. Further edits create a new candidate and require new admission.
6. Concurrent saves must not overwrite one another silently.

### 10.3 Legacy Import

1. Legacy input is parsed and converted into a candidate.
2. Conversion success is not acceptance.
3. Malformed source data may fail before a candidate exists; this is an import/parse failure, not a Core rejection.
4. Every produced candidate is submitted to Core.
5. Rejected/blocked candidates are not persisted as accepted.
6. Import reporting distinguishes parsed, converted, accepted, committed, rejected, blocked, and skipped records.
7. One invalid record must not silently be counted as imported.

### 10.4 Backup Restore

1. Backup envelope and format are parsed and compatibility is established.
2. Asset payloads/references are handled under E6 ownership.
3. A candidate is assembled with the restored references and submitted to Core.
4. Successful extraction or file writing is not admission.
5. Only an ACCEPTED candidate may be committed as a document.
6. Asset staging, promotion, rollback, and orphan cleanup must be coordinated with E6. The document database transaction and filesystem writes are not assumed to be one atomic transaction.
7. A failed document admission/commit must not leave the system in a misleading partially-restored state; the concrete compensation/staging design remains open.

## 11. Current-source findings that motivate the contract

The following are static source observations on the reviewed branch, not runtime conclusions:

| Source | Observed behavior | Contract implication |
|---|---|---|
| lib/data/exam_database.dart, lines 47–50 | save accepts ExamDocument directly and performs insert with ConflictAlgorithm.replace | Replace raw producer-facing save with receipt-gated commit; define revision/concurrency behavior |
| lib/features/editor/exam_editor_page.dart, lines 97–105 | Editor constructs a document and calls ExamDatabase.instance.save directly | Editor path must submit a stable candidate through Core |
| lib/data/legacy_import_service.dart, lines 177–189 | Legacy converter constructs a document and saves it directly | Conversion must terminate at candidate submission, not persistence |
| lib/data/backup_service.dart, lines 58–107 | Restore decodes backup, writes restored assets, constructs a document, then saves directly | Core admission must gate document commit; E6 asset staging/compensation needs a separate coordinated contract |
| lib/models/exam_document.dart, lines 5–49 | Model carries document ID and schemaVersion but no explicit admission receipt or persisted revision contract | Candidate identity, revision, and admission binding are not represented by the current model contract |
| lib/models/exam_document.dart, lines 39–50 and 182–240 | Deserialization uses defaults for some absent fields and reconstructs pages/elements | Compatibility/defaulting behavior must be distinguished from strict admission; validation must not lose malformed raw-input evidence through permissive parsing |

The four-path requirement remains open until the full repository call graph is traced, including creation, save, replacement, restore, import, and any alternate database access. The reviewed excerpts do not establish that the listed paths are exhaustive.

## 12. Testable acceptance and evidence matrix

Every test below is a required future proof obligation. This document does not claim that any test has been authored or executed.

| ID | Scenario | Required assertion | Evidence class |
|---|---|---|---|
| DAC-01 | Valid minimal candidate | Core returns ACCEPTED and issues a receipt bound to its snapshot | Unit test |
| DAC-02 | Missing/invalid document identity | Core returns REJECTED with stable reason; no receipt | Unit test |
| DAC-03 | Unsupported schema version | Core rejects; no silent fallback to current schema | Unit test |
| DAC-04 | Core structural invariant failure | REJECTED with issue path/entity and rule identity | Unit test |
| DAC-05 | E6-owned invalid asset reference | E6 reports failure; Core rejects without duplicating E6 semantics | Owner-validator integration |
| DAC-06 | E7-owned question invariant failure | E7 reports failure; Core rejects without taking E7 ownership | Owner-validator integration |
| DAC-07 | Validator missing/unavailable | BLOCKED; no receipt and no persistence attempt | Unit/integration test |
| DAC-08 | Validator operational error/timeout | BLOCKED, not falsely classified as a domain rejection or acceptance | Unit/integration test |
| DAC-09 | Explicit NOT_APPLICABLE | Accepted only when the owning validator/policy authorizes non-applicability | Contract test |
| DAC-10 | Candidate mutated after ACCEPTED | Old receipt rejected; changed candidate requires re-admission | Unit/integration test |
| DAC-11 | Receipt replayed for another document | Persistence rejects; no write | Persistence integration |
| DAC-12 | Receipt replayed for another candidate/fingerprint/schema | Persistence rejects; no write | Persistence integration |
| DAC-13 | Stale base revision | Persistence returns REVISION_CONFLICT; newer stored document remains unchanged | Concurrency integration |
| DAC-14 | Two concurrent updates | At most the update matching the current expected revision commits; no silent last-writer overwrite | Concurrency integration |
| DAC-15 | Rejected candidate submitted to Persistence | No accepted document row is created or replaced | Negative integration test |
| DAC-16 | BLOCKED candidate submitted to Persistence | No accepted document row is created or replaced | Negative integration test |
| DAC-17 | Direct raw-save bypass attempt | No producer-accessible API/path can commit an accepted document without Core receipt | Architecture/static test plus integration |
| DAC-18 | New-document flow | Candidate demonstrably traverses Core before durable commit | End-to-end test |
| DAC-19 | Editor save flow | Every mutation/save path traverses Core; later edit invalidates earlier receipt | End-to-end test |
| DAC-20 | Legacy Import flow | Each converted candidate is admitted before commit; result counts distinguish rejected/blocked/skipped | End-to-end test |
| DAC-21 | Backup Restore flow | Each restored candidate is admitted; asset failure/rollback behavior is evidenced | End-to-end test |
| DAC-22 | Persistence transaction failure | No partial document commit is reported as success | Integration/fault-injection test |
| DAC-23 | Commit outcome indeterminate | Recovery/reconciliation proves whether exact candidate committed before retry | Fault-injection/recovery test |
| DAC-24 | Round-trip after commit | Read-back snapshot matches the committed admitted fingerprint and identity | Persistence integration |
| DAC-25 | Policy/validator version change | Receipt cannot be treated as valid under a different validation context without explicit policy | Contract/integration test |
| DAC-26 | Full write-path inventory | Every production document write is accounted for and receipt-gated | Repository-wide static trace |

### Evidence quality must remain separate

For every DAC item, record separately:

- SPECIFIED: the test/criterion is defined.
- AUTHORED: test source exists.
- EXECUTED: test was run and its result captured.
- CI-VERIFIED: the exact commit has a passing CI run.
- MANUALLY VERIFIED: a documented manual procedure and result exist.
- DEVICE-VERIFIED: physical-device evidence exists where the criterion requires it.

A test's existence is not proof that it passed. A passing unit test is not proof of all producer routes. A source-level call graph is not runtime proof. Evidence must identify the repository commit, test command/run, environment, and result.

## 13. Proposed exit gates for the admission contract

The detailed contract should not be considered implementation-ready until all of the following are resolved:

1. Candidate snapshot and canonicalization definition.
2. Identity, candidate ID, persisted revision, and base-revision semantics.
3. Required-validator applicability manifest and versioning.
4. Stable issue/rejection code ownership and severity policy.
5. Receipt authenticity/capability model and exact-candidate binding.
6. Persistence commit API and commit-time verification.
7. Concurrency, conflict, retry, and indeterminate-outcome semantics.
8. E6 asset staging, promotion, compensation, and orphan cleanup for restore/import.
9. Full source inventory of every document write and mutation path.
10. Test strategy and evidence capture rules for DAC-01 through DAC-26.

## 14. Remaining technical design questions after owner approval — DAC-03…DAC-07 policy is settled

| ID | Question | Proposed direction | Why it remains open |
|---|---|---|---|
| OPEN-DAC-01 | How is a candidate snapshot canonically serialized and fingerprinted? | Versioned canonical JSON representation (exam-document-c14n-v1) using RFC 8785 rules and SHA-256 over trusted canonical UTF-8 bytes | RESOLVED AT DESIGN LEVEL; implementation/evidence pending |
| OPEN-DAC-02 | Where does persisted revision live? | Persistence-owned (generationId, sequence) revision with atomic compare-and-swap | RESOLVED AT DESIGN LEVEL; schema/implementation/evidence pending |
| DAC-03 | Which owner validators apply to a candidate? | Core-derived, versioned E1–E7 applicability manifest; producer-supplied N/A is not trusted | **POLICY APPROVED.** Payload/version declarations, manifest governance and owner validator integration remain technical obligations |
| DAC-04 | How is receipt scope and replay controlled? | Opaque Core-issued capability bound to exact candidate/context; single-use with same-operation reconciliation | **POLICY APPROVED.** Concrete API/object representation and Persistence commit-boundary enforcement remain open; threat model is bounded to in-process application architecture |
| DAC-05 | How are assets staged during backup restore? | E6 stage/verify/promote; Core admission; Persistence commit; E6 reference-aware compensation/recovery | **POLICY APPROVED.** E6 protocol details, owner attestation and fault/recovery evidence remain open |
| DAC-06 | Which warnings may be non-blocking? | Versioned owner/code/severity policy; only explicitly permitted warnings are non-blocking; E5 scientific warnings remain advisory | **POLICY APPROVED.** Owner issue catalogues and exact allowlist entries/policy versions remain open; unknown policy/code/severity must fail closed |
| DAC-07 | How are multi-document import outcomes handled? | Independent per-candidate admission/commit with explicit partial-success reporting; one-document restore remains atomic | **POLICY APPROVED.** Result contracts, count reconciliation and retry/recovery evidence remain open; all-or-nothing batch import is not the default |

## 15. Proposed disposition

**Contract design:** OWNER-APPROVED ENGINEERING BASELINE — DESIGN ONLY. DAC-01…DAC-07 design policies are resolved/approved at design level. Concrete owner validator contracts, API/object representations, E6/Persistence integration protocols, policy catalogues, implementation and evidence remain open. The earlier pre-approval wording that DAC-03…07 awaited owner approval is superseded by the Round 1 project-owner approval recorded below.  
**DC-ADM-001:** remains APPROVED — ARCHITECTURAL PRINCIPLE.  
**Detailed Document Admission Contract:** OWNER-APPROVED ENGINEERING BASELINE — DESIGN ONLY.  
**Implementation authorization:** NOT GRANTED; approval is limited to design.  
**Test execution / CI / build / migration:** NOT AUTHORIZED by this proposal.  
**Document Core:** OPEN.  
**L1:** NOT MET.  
**L2:** NOT MET.  
**L3:** NOT ASSESSABLE AS APPROVED SCOPE.  
**C-L2-A…E:** remain APPROVED — SCOPE BOUNDARY ONLY and OPEN pending evidence.  
**Command & History transition:** NOT AUTHORIZED.

## 16. Change boundary

This is a documentation and design proposal based on static source inspection. No application code, database schema, migration, tests, CI workflow, build, APK, runtime behavior, or user data was changed or executed.

## 17. Source references inspected

- lib/models/exam_document.dart
- lib/data/exam_database.dart
- lib/features/editor/exam_editor_page.dart
- lib/data/legacy_import_service.dart
- lib/data/backup_service.dart
- docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md
- docs/architecture/PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md
- docs/architecture/PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md
- docs/architecture/PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md

## Owner-approved design decisions — DAC-DC-001 (2026-11-30)

The project owner approved DAC-DC-001 v0.1 as the engineering baseline and authorized continued design-level resolution of its seven open questions. This approval does not authorize code changes, database migrations, test execution, CI, builds, APKs, or runtime work. Document Core remains OPEN; no transition to Command & History is authorized.

### OPEN-DAC-01 — Canonical snapshot and fingerprint

**Disposition: RESOLVED AT DESIGN LEVEL — adopt a versioned canonical document representation and SHA-256 fingerprint.**

- Define a dedicated canonical admission representation (not the current persistence toMap()/nested jsonEncode() output) with an explicit canonicalization identifier, initially exam-document-c14n-v1.
- The representation must cover every persisted semantic field, including document metadata, schema identity/version, ordered pages/elements, sheet settings, and owner-issued references. Preserve array/list order; sort object/map keys deterministically; encode strings exactly as supplied (no silent Unicode normalization, trimming, case folding, or whitespace rewriting).
- Use RFC 8785 JSON Canonicalization Scheme rules for canonical JSON bytes, with the document-specific field mapping and date/number constraints defined above it. Reject non-finite numeric values before canonicalization. Normalize negative zero to zero as specified by the canonical number representation. Do not omit a persisted field merely because it currently equals a default.
- Represent createdAt as a UTC instant at microsecond precision in the canonical form. Legacy timestamps without an explicit offset require a separately documented compatibility interpretation; do not silently claim cross-time-zone determinism for ambiguous legacy local timestamps.
- Compute SHA-256 over the exact UTF-8 canonical bytes inside the trusted Core boundary. A producer-supplied digest is advisory only and must never be trusted as proof. Bind both the canonicalization identifier and digest into the admission receipt and verify the same bytes/content at commit.
- A canonicalization-version change is an explicit contract/version change. Old receipts cannot be reinterpreted under a new canonicalization version. Keep document schemaVersion distinct from canonicalization version.

**Rationale / limits:** the current model serializes a nested JSON payload and its deserializers apply defaults for missing fields (for example page dimensions and sheet settings). Hashing that storage output alone would conflate storage formatting and admission semantics, and permissive deserialization could erase evidence of malformed/missing input. The canonical admission snapshot must therefore be established after explicit schema/compatibility interpretation but before lossy defaulting can conceal invalid source data. RFC 8785 specifies canonical JSON formatting; it does not define this product's field mapping, migration semantics, or validation rules.

### OPEN-DAC-02 — Persisted revision and compare-and-swap

**Disposition: RESOLVED AT DESIGN LEVEL — Persistence-owned generation plus monotonic sequence, enforced atomically.**

- Keep document schemaVersion exclusively for document-format compatibility. It is not a concurrency revision.
- Define DocumentRevision = (generationId, sequence), where generationId is a fresh, collision-resistant identifier assigned by Persistence when a document identity is first created, and sequence starts at 1 and increases by exactly one for each successful replacement.
- An update request and its admission receipt bind the exact expectedBaseRevision. During the same database transaction as the write, Persistence must compare the stored (generationId, sequence) with that expected value, then write the candidate and next sequence. A mismatch returns REVISION_CONFLICT and performs no document replacement.
- A create operation must atomically establish that the document identity is absent and create a fresh generation. Delete/recreate must receive a new generation identifier, preventing an old receipt or stale revision from becoming valid again through an ABA cycle.
- Persistence owns generation/sequence assignment and durable storage. Core may carry and bind the expected revision but must not mint or advance it. A successful commit returns the newly assigned revision.
- The revision token is not a substitute for the content fingerprint: revision protects the persisted lineage/concurrency boundary; fingerprint binds the exact candidate content. Both are required.
- Physical SQLite columns, index strategy, migration mechanics, transaction API and exact identifier library remain unapproved implementation details pending authorized implementation design.

**Evidence obligations added:** verify create-vs-existing rejection; successful sequence increment; stale writer rejection; two concurrent writers produce at most one commit; delete/recreate generation changes; stale receipt/revision replay rejection; revision and fingerprint read-back after commit.

### Decision boundary

OPEN-DAC-01 and OPEN-DAC-02 are closed as design questions only, subject to later implementation evidence. OPEN-DAC-03 through OPEN-DAC-07 remain OPEN. No implementation authorization is implied.


## Round 1 — consolidated design resolutions for OPEN-DAC-03…07 (2026-11-30)

**Disposition:** PROPOSED FOR PROJECT-OWNER APPROVAL — DESIGN ONLY. This section records the recommended resolution package after rechecking the active seven-engine ownership register, E6 asset lifecycle decisions, E7 question/content/grade requirements, and the current DAC-DC-001 contract. It does not claim that owner validators exist, that their contracts are approved, or that any implementation/evidence has been delivered.

### R1-DAC-03 — Versioned validator applicability manifest

**Recommended resolution:** Core derives validator applicability from a trusted, schema-aware inventory of the exact immutable candidate snapshot and a versioned ownership/applicability manifest. A producer-supplied flag, list, annotation, or assertion that a validator is “not applicable” is never authoritative.

The manifest must identify, for each owner domain: engine/owner; owned payload types and legacy adapters; supported payload/schema-version range; applicability predicate and its version; validator contract and implementation version; mandatory versus advisory obligations; required attestation fields; and fail-closed behavior for missing or unsupported coverage. These are manifest fields, not a concrete API or serialization decision.

| Owner | Apply when the trusted snapshot inventory contains | Boundary retained |
|---|---|---|
| E1 — Page & Canvas | Page records and/or persisted page-space geometry, hosted visual elements, bounds or transforms. For a page-bearing document this is normally applicable; a genuinely page-less candidate may be N/A only if the Core schema policy permits it. | E1 validates page-space/visual interaction data; Core retains document/page identity and final acceptance. E1 does not validate peer-domain semantics. |
| E2 — Text | Typed text source, paragraphs, blocks/runs, or a recognized legacy text payload handled by a declared adapter. | E2 owns text meaning, shaping, direction, typography and text-payload validity. |
| E3 — Mathematics & Matrix | Typed mathematical expressions, expression trees, matrices or other declared E3 payloads. | E3 owns mathematical meaning and mathematical invariants; rendered glyphs/plain text are not substitutes for typed math. |
| E4 — Geometry | Typed geometric entities, constructions, constraints, measurements or geometry dependency data. | E4 owns geometry semantics and geometric validation; E1 retains generic page/canvas interaction. |
| E5 — Chemistry | Typed chemistry formula/equation/chemical payloads within the currently approved F1–F4 release scope, or a recognized legacy chemistry payload. | E5 owns chemical meaning. Scientific correctness findings are advisory under the owner-approved teacher-intent rule; malformed/unsupported payload structure remains a separate contract issue. L3-A extensions are not implicitly pulled into scope. |
| E6 — Assets | Any document-owned AssetId or normalized owner-to-asset reference, including page images/backgrounds and custom branding references represented as managed assets. | E6 owns AssetId, reference registry, bytes, metadata, resolution and lifecycle. Bundled application resources are not user-managed assets merely because they are images. |
| E7 — Exam & Question | Typed logical questions/parts, ordered question content blocks, question-to-fragment links, marks, numbering, or recognized legacy question/group/grade fields. | E7 owns question identity, hierarchy, semantic order, content membership and grade meaning. Core checks document-wide consistency without reimplementing E7 rules. |

**Applicability and non-applicability rules:**
1. Core builds the typed inventory only after the candidate has been isolated and its schema/compatibility interpretation is explicit; permissive defaults must not erase evidence of malformed or unknown input before the inventory is made.
2. A domain is applicable when its owned typed payload/reference is present, or when the active manifest explicitly requires that owner check for the candidate class.
3. Core may record NOT_APPLICABLE when its trusted inventory proves the owned domain is absent and the versioned policy permits no-op treatment. The receipt records the predicate, manifest/policy version, inspected snapshot fingerprint and reason.
4. If legacy content cannot be classified reliably, a payload type/version is unknown, the manifest is missing, or the required validator/contract version is unavailable or mismatched, the result is BLOCKED. A known schema version explicitly forbidden by the compatibility policy may be REJECTED; lack of validation capability is not itself a domain rejection.
5. A missing validator, timeout, operational error, unsupported payload version or missing attestation must never be translated into NOT_APPLICABLE, SKIP or PASS.
6. Each applicable report binds the exact candidate identity/fingerprint, owner, payload type/version, validator contract/version, policy/manifest version, outcome and structured issues. The receipt records the complete required-validator set and each applicable/N/A disposition.
7. The matrix describes domain applicability only. It does not assert that any E1–E7 production validator or final owner contract currently exists. Each owner must supply/approve its contract and supported-version declaration before that validator can satisfy admission.

**Evidence required:** positive applicability cases for every present domain; N/A cases for absent domains; producer-forged N/A rejection; unknown/unsupported payload and missing/version-mismatched validator BLOCKED outcomes; receipt manifest/version read-back; owner attestations for each validator contract.

### R1-DAC-04 — Receipt authenticity, scope and replay control

**Recommended resolution:** use a Core-issued opaque application capability, bound to the exact accepted candidate and complete validation context. Do not expose a caller-set Boolean or producer-constructible receipt fields as proof of acceptance.

The capability binds: receipt/decision ID; issuing Core authority; document and candidate IDs; schema identity/version; canonicalization ID and fingerprint; expected base revision (or create expectation); validation policy and manifest versions; the complete validator applicability/attestation set; decision timestamp; operation/correlation ID; and a unique nonce.

- Producers may carry the capability to Persistence but may not mint, edit, serialize as a trusted acceptance flag, or substitute it for another candidate.
- Persistence verifies the capability against the exact candidate and expected revision within the concurrency-safe commit boundary.
- A receipt is single-use for one successful commit. Persistence records receipt consumption with the commit/reconciliation record. An exact idempotent retry for the same operation returns/reconciles the original outcome; replay against another candidate, document, fingerprint, schema, revision or operation is rejected.
- After a definitive failed commit that made no write, a new admission attempt is required if the candidate or context changes. An indeterminate result is reconciled by operation identity before retry; never blindly reapply a possibly committed receipt.
- **Threat-model boundary:** this is an in-process application architecture capability intended to prevent accidental/ordinary producer bypass and replay. It is not cryptographic protection against a hostile device owner, compromised process, arbitrary code execution or a modified application binary. Do not claim such protection. A signature/MAC or stronger external trust anchor is not selected by default; it requires a separately approved threat model and key-management design.
- Concrete Dart visibility, object representation, storage format and Persistence verifier API remain implementation choices and are not approved here.

**Evidence required:** producer cannot construct/alter the capability through supported APIs; exact-candidate and context mismatch rejection; one successful consumption; same-operation idempotent reconciliation; cross-operation replay rejection; restart/indeterminate recovery; no security claim beyond the stated threat model.

### R1-DAC-05 — E6 asset staging and restore coordination

**Recommended resolution:** E6 owns the asset side of restore; Persistence owns the document transaction; Core owns the document admission decision. Treat restore as a recoverable coordinated workflow, not a fictional cross-filesystem/database atomic transaction.

Recommended sequence for one restored document:
1. Parse and validate the backup envelope and asset manifest without mutating the existing canonical document.
2. E6 stages incoming bytes under a restore-operation identity, validates type/size/decodability/integrity and verifies the staged bytes. Preserve incoming AssetIds where the approved identity rules require it.
3. E6 resolves identity collisions without overwriting an existing AssetId with different bytes. Same-ID/same-integrity reuse may be idempotent only under E6's approved registry policy; same-ID/different-content or ambiguous mapping blocks pending E6 policy.
4. E6 promotes/registers the verified resources into durable managed storage so every referenced AssetId is resolvable before the document commit is attempted. Promotion is idempotent and must not mutate an existing asset's identity/content.
5. Assemble the exact document candidate with stable AssetIds. E6 supplies a versioned attestation that the candidate's referenced assets resolve and match the restore manifest; Core validates that attestation and all other applicable domains.
6. Persistence commits only the Core-admitted candidate using the expected revision/create rule.
7. If commit succeeds, E6 finalizes the operation and retains referenced assets. If admission/commit definitively fails, E6 performs reference-aware compensation/cleanup of newly promoted assets only after confirming that no other document, active operation or history reference needs them.
8. On process/device interruption, recovery reconciles the restore-operation ID, asset registry, document revision and reference graph. Recovery/cleanup must be idempotent and must not delete shared or pre-existing assets.

The order deliberately prefers a possible temporary orphan asset over a committed document that points to bytes not yet durable/resolvable. Orphans are a recoverable cleanup condition; dangling accepted references are not permitted. The asset promotion/registry mechanics and exact compensation API remain E6 implementation decisions. Backup archive orchestration remains with its designated shared owner; E6 is not made the overall backup manager.

**Evidence required:** missing/corrupt/unsupported bytes; checksum mismatch; duplicate AssetId with same/different content; failure during staging/promotion/Core admission/document commit; crash at each boundary; idempotent recovery; shared-reference protection; no accepted document with unresolved AssetIds; no destructive cleanup of pre-existing assets.

### R1-DAC-06 — Warning and issue policy

**Recommended resolution:** Core applies a versioned issue policy; it does not reinterpret owner-domain meaning. A warning is non-blocking only when an approved policy explicitly permits that owner/code/severity in the applicable context.

- A definitive violation of a mandatory structural/domain invariant reported by its owner is REJECTED.
- A permitted advisory WARNING is retained in the admission result/receipt with owner, issue code, affected path/entity, policy version and any required teacher-intent/override evidence. It is not silently discarded or rewritten as PASS.
- INFO is recorded diagnostically according to policy and does not independently block admission.
- E5 scientific correctness/uncertainty warnings remain advisory: teachers may intentionally author incorrect chemistry for error-detection questions. Such a warning alone must not reject/block a candidate. Any explicit teacher-intent/continue marker required by the E5 contract is preserved. This does not waive structural payload validation or other mandatory invariants.
- An unknown issue code, unknown severity, missing policy, validator-policy version mismatch, or warning whose blocking status cannot be established yields BLOCKED, not silent acceptance or invented rejection.
- A warning may become blocking only through an explicit owner-approved rule in the versioned policy; Core cannot globally promote warnings to errors.
- User acknowledgement is not made a universal requirement by this contract. It is required only where the relevant owner-approved product rule explicitly says so.

**Evidence required:** allowed warning acceptance with retained issue; disallowed warning blocking; E5 intentional-error scenario remains admissible with recorded warning/intent; malformed E5 payload remains subject to structural validation; unknown code/severity/policy version BLOCKED; receipt records policy version and warning set.

### R1-DAC-07 — Multi-document import and batch semantics

**Recommended resolution:** the atomic unit is one candidate document, not the entire multi-document batch. Default multi-document import is independently processed per candidate with explicit partial success; no batch-wide transaction is implied.

- Each parsed/converted candidate receives its own candidate identity, snapshot, admission attempt, receipt and Persistence commit result.
- One candidate's rejection, BLOCKED result or parse failure does not silently invalidate or count as a successful import for another candidate. Successful independent candidates may commit; failed candidates do not.
- Batch reporting distinguishes at least: discovered, parsed, parse-failed, converted, admitted, committed, rejected, blocked, skipped (with reason), and commit-indeterminate. Counts must reconcile to the discovered input set; no double counting between stages.
- Parse failure before a candidate exists is an import/parse outcome, not a Core REJECTED result. A skipped item requires an explicit user/policy reason.
- Batch identity and per-item operation IDs support safe resume/reconciliation. Retrying a completed item must not duplicate a document or replay a receipt as a new commit.
- A single backup restore remains atomic at the one-document acceptance boundary, coordinated with E6 assets under R1-DAC-05. This per-document rule does not permit partial mutation of one restored document.
- All-or-nothing multi-document import is not selected as the default. If later required, it needs an explicit product decision and a separate transaction/compensation contract; it cannot be inferred from the word “batch”.

**Evidence required:** mixed valid/rejected/blocked/parse-failed batch; independent successful commits; exact count reconciliation; retry/resume without duplicates; commit-indeterminate reconciliation; one-document backup restore remains all-or-nothing with its assets.

### Round 1 pre-approval proposal status (superseded by project-owner approval below)

| Item | Proposed disposition | Owner approval |
|---|---|---|
| OPEN-DAC-03 | Resolved at design level by the versioned trusted applicability manifest and E1–E7 matrix above | Required to freeze applicability policy; owner validator contracts remain individually required |
| OPEN-DAC-04 | Resolved at design level by opaque Core capability, exact binding, single-use/idempotent reconciliation and bounded in-process threat model | Required to accept the threat-model boundary; stronger cryptographic threat protection is not included |
| OPEN-DAC-05 | Resolved at design level by E6 stage/verify/promote, Core admission, Persistence commit and E6 reference-aware compensation/recovery | E6 owner attestation and implementation details remain required |
| OPEN-DAC-06 | Resolved at design level by versioned owner/code severity policy; E5 scientific warnings remain advisory | Required to freeze any global warning defaults; E5 boundary is grounded in existing owner-approved rule |
| OPEN-DAC-07 | Resolved at design level by independent per-candidate commits and explicit partial-batch reporting | Required to freeze partial-success as the product default; all-or-nothing remains unselected |

**No implicit implementation approval:** This round only proposes design resolutions for owner review. It does not create production validators, approve their versions, select concrete APIs/database schemas, authorize implementation, tests, CI, builds, migrations, APKs, or runtime acceptance. Document Core and C-L2-A…E remain OPEN until their evidence and formal closure conditions are met.

### Additional future evidence cases

Add the following to DAC-01…DAC-26 when the owner approves this package: DAC-27 (per-engine applicability matrix and explicit N/A); DAC-28 (producer-forged N/A and unknown payload fail-closed); DAC-29 (validator/manifest version mismatch); DAC-30 (E5 advisory scientific warning and intentional-error preservation); DAC-31 (E6 restore failure/recovery and reference-safe compensation); DAC-32 (mixed-outcome batch counts and idempotent resume). These are specified future proof obligations only; none is claimed authored or executed.


## Project-owner approval — Round 1 DAC-03…DAC-07 (2026-11-30)

**Decision: APPROVED by the project owner.** The five Round 1 design resolutions are accepted as the Document Core design baseline: (1) trusted Core-derived versioned E1–E7 applicability manifest; (2) opaque exact-candidate Core receipt with single-use/reconciliation controls and bounded in-process threat model; (3) E6 asset stage/verify/promote and reference-aware compensation/recovery; (4) versioned owner/code warning policy preserving E5 advisory scientific warnings and teacher intent; and (5) independent per-candidate batch admission/commit with explicit partial-success reporting, while a single-document restore remains atomic at its own acceptance boundary.

**Approval boundary:** design policy only. Owner-specific validator contracts/versions, E6 attestations, APIs, storage schemas, implementation, tests, CI, builds, migrations and runtime evidence remain outstanding and are not authorized. This supersedes the earlier pending-owner-disposition status for DAC-03…07 only as to their design policy; evidence obligations remain open.
