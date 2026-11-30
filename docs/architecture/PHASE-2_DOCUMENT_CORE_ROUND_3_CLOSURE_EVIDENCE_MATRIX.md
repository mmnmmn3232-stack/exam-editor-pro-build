# Document Core — Round 3 Closure Evidence Consolidation

**Record:** Round 3 / C-L2 evidence consolidation  
**Date:** 2026-11-30  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Reviewed baseline:** `bae56a0b785018246c1f8cf7398288bfe63d3f42`  
**Disposition:** Documentation/review only. Document Core remains OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE.

## 1. Purpose and authority

This record consolidates the C-L2-A…E closure evidence, current production-source route inventory, system-owner evidence obligations, and the relationship to the approved DAC-01…DAC-32 and DIR-DC-001 design baselines.

It is a governance and source-review artifact. It does not create implementation tasks, approve a physical schema/API, promote proposed requirements, certify historical compatibility, authorize tests or runtime work, or declare any gate closed.

The project owner has approved:
- DC-ADM-001: Document Core is the sole final document-candidate accept/reject authority; E1–E7 retain their domain validation; Persistence commits only the exact admitted candidate and retains transaction, storage-integrity, concurrency and recovery responsibility.
- DAC-DC-001 v0.1 as an engineering design baseline, with DAC-03…DAC-07 design package approved in Round 1. Implementation and evidence obligations remain open.
- DIR-DC-001 v0.1 and its eight recommendations in Round 2. This settles the conceptual identity/relationship design only; DIR-01…DIR-16 remain proof obligations.

C-L2-A…E were previously approved as **scope boundary only**. That approval does not close their gates.

## 2. Evidence rules

1. A source file proves only that source exists, not that its behavior passed.
2. Authored tests/fixtures are not executed evidence.
3. Any later execution evidence must bind the exact commit, command/workflow, environment/platform, test or manual procedure, completed steps, result and relevant source/test revision.
4. Owner attestations are required for each system's own responsibility; Core cannot accept on behalf of E1–E7, E6, Persistence, Command & History or Page Flow.
5. A candidate being accepted by Core is not equivalent to a successful durable commit. Persistence owns the commit boundary.
6. No unknown or legacy data is promoted through inferred positional mapping or unsupported compatibility assumptions.
7. Status words follow the Evidence Register vocabulary. No gate is marked ACCEPTED/CLOSED in this round.

## 3. C-L2-A…E consolidated closure matrix

| Gate | Core-owned proof slice | Required evidence to close | External attestations/dependencies | Current result |
|---|---|---|---|---|
| **C-L2-A — Canonical envelope and admission** | Versioned document envelope interpretation; Core invariant set; deterministic final ACCEPTED/REJECTED/BLOCKED result; receipt tied to the exact immutable candidate, fingerprint, revision and policy context. | Approved invariant-to-field map; canonicalization/version policy; positive, negative, stale and mutation-after-admission cases; source trace showing every in-scope producer reaches Core; revision-bound execution results; proof rejected/BLOCKED candidates cannot become canonical. | E1–E7 validator applicability/contracts and owner results; producer hand-off records; Persistence receipt consumption, exact-candidate binding, compare-and-swap and non-commit evidence; Command & History orchestration boundary. | **OPEN — NOT MET.** Design decisions exist; no production Core admission point or executed admission evidence is established. |
| **C-L2-B — Identity and relationship integrity** | Document/Page identity and order; document-wide uniqueness and graph/reference integrity; validation of owner-issued external references without issuing or redefining them. | Approved DIR-DC-001; production identity integration; explicit uniqueness and parent/child/reference rules; duplicate/dangling/cross-document rejection cases and revision-bound results; Page Flow fragment-to-semantic-owner mapping evidence. | E1 page-space/placement; E2–E5 typed payload identities/references as applicable; E6 AssetId and normalized asset-reference records; E7 Question/Part/Content Block/Grade identity and semantics; Page Flow fragment mapping. | **OPEN — NOT MET.** Conceptual ownership and DIR policy approved; inspected production model still lacks the complete identity graph and its evidence. |
| **C-L2-C — Serialization and schema evolution** | Canonical serialization/deserialization and document-schema version interpretation for Core-owned structure; explicit supported/unsupported-version behavior. | Versioned document-schema policy; deterministic adapters; round-trip, malformed/unknown version and non-destructive failure cases; revision-bound execution evidence; field preservation/rejection behavior defined by each payload owner. | Persistence separately attests SQLite schema/migrations/transactions/recovery; E2–E7/E6 attest their payload/resource serialization and evolution. | **OPEN — PARTIAL SOURCE ONLY.** Model map serialization, schema marker/default 1 and basic authored round-trip tests are present; no complete document migration chain or executed proof. SQLite v1→v2 is not document-schema migration. |
| **C-L2-D — Legacy compatibility and source preservation** | Core mapping/preservation of document-owned fields and relationships; bounded statement of supported document inputs; non-destructive handling of ambiguous values. | Authentic provenance-backed DB/document/backup samples; exact app/build and DB/document/backup versions; Core mapping/preservation assertions; unsupported/malformed input outcomes; source-to-target reports; owner-approved bounded support statement. | Persistence supplies authentic DB/backup provenance and DB migration/restore results; E6 supplies asset reconstruction/reference-integrity results; E2–E7 attest typed payload interpretation; project owner accepts any product support-range claim. | **OPEN — NOT VERIFIED.** Existing repository fixtures are synthetic/source-shaped and do not establish authentic production-history compatibility. REQ-DATA-005 remains APPROVED + VERIFY. |
| **C-L2-E — Candidate validation and final acceptance** | One Core accept/reject decision before a candidate becomes canonical; exact candidate/result binding; route inventory and evidence that no in-scope path bypasses admission. | Complete production write-path inventory; route-by-route producer→Core→Persistence trace; ACCEPTED/REJECTED/BLOCKED outcomes; proof stale/mutated/replayed/rejected candidates cannot commit; executed route-level integration and applicable recovery evidence. | Each producer attests candidate construction/operation semantics; Command & History attests orchestration/history; E6 attests asset staging/integrity; Page Flow attests pagination/fragments; E7 attests semantic operations; Persistence attests commit/recovery. | **OPEN — NOT MET.** Inspected routes currently call Persistence directly; no production single-admission integration is evidenced. |

### Gate dependencies

- C-L2-A and C-L2-E share the same Core admission boundary.
- C-L2-B supplies identity/reference integrity consumed by admission and lifecycle operations.
- C-L2-C defines supported document input and serialization behavior used by all candidate producers.
- C-L2-D depends on C-L2-C plus authentic historical inputs and external Persistence/E6/domain evidence.
- C-L2-A…E are scope-approved but independently OPEN; no gate can be closed by this matrix.

## 4. Production source route inventory — reviewed baseline

The following inventory was checked against the active branch source at the reviewed baseline. The `lib/` tree was enumerated and the document model, database, editor, home, backup, legacy import, settings and export services were inspected. This is static source tracing only.

| Route / operation | Source path and observed hand-off | Admission observation | Required owner evidence |
|---|---|---|---|
| New document creation | `lib/features/exams/exam_home_page.dart` — `_create()` constructs `ExamDocument` and calls `ExamDatabase.instance.save(doc)`. | Direct save; no Core candidate admission is visible. | Producer trace + Core admission outcome + Persistence receipt-gated commit. |
| Editor save / ordinary edit | `lib/features/editor/exam_editor_page.dart` — `_document()` builds a snapshot retaining the destination Document ID; `_save()` calls `ExamDatabase.instance.save(_document())`. | Direct save; mutations reach the same path but no Core admission is visible. | All editor mutation paths reconciled to this route; changed snapshot re-admission; accepted/rejected outcomes. |
| Generic PDF import | `lib/features/editor/exam_editor_page.dart` — `_importPdf()` stores an original PDF, extracts editable text and rendered page backgrounds, creates new page/element objects, updates the editor state and calls `_save()`. | Candidate eventually uses the editor's direct-save route; no Core admission is visible. Resource files are created outside a demonstrated shared admission/commit protocol. | PDF producer hand-off; Core structural checks; E6/resource ownership where adopted; Persistence commit evidence. |
| Embedded editable-project PDF import | `lib/features/editor/exam_editor_page.dart` — `_restoreEmbeddedProject()` reads the embedded project payload and restores embedded asset files; `_importPdf()` then replaces the active editor's pages/title/subject/settings and calls `_save()`. The editor's `_document()` retains the active destination Document ID. | Replace-content behavior is statically visible; the source document's IDs/relationships are not shown to be comprehensively remapped. Asset extraction and document save are separate operations. | Explicit destination-ID/identity-remap policy; E6 restore attestation; Core admission; Persistence commit/recovery; source-vs-destination integrity evidence. |
| Legacy import | `lib/data/legacy_import_service.dart` — `pickAndImport()` maps legacy inputs into `ExamDocument` and calls `ExamDatabase.instance.save(document)`. | Direct save; no centralized Core migration/admission point is visible. | Authentic source provenance; Persistence read/migration evidence; Core mapping/preservation and admission; domain-owner attestations. |
| Backup restore | `lib/data/backup_service.dart` — `importBackup()` restores image/PDF/logo files, decodes each document with `ExamDocument.fromMap`, then directly calls `ExamDatabase.instance.save(...)`. | Direct save; asset and document writes are sequential in the inspected code, not proven as one recoverable admission/commit operation. | E6 stage/verify/promote/compensation evidence; Core admission; Persistence transaction/recovery; per-document/batch outcome evidence. |
| Read/list | `lib/data/exam_database.dart` — `all()` maps rows with `ExamDocument.fromMap`; model parsing occurs without a visible post-load Core validation step. | Read path, not a producer write; canonical read validation policy is not evidenced. | Core read-boundary policy and Persistence read-integrity evidence. |
| Delete document record | `lib/data/exam_database.dart` exposes `delete(id)`; no call site was found in the enumerated `lib/` source files during this pass. | API exists; no user-facing document deletion route was established in the inspected production source. | If in scope, route ownership, Core relationship effects, Persistence delete/history evidence. |
| Page/question edit, reflow, add/delete page | `lib/features/editor/exam_editor_page.dart` mutates page/element collections and persists through `_save()`; question grouping is represented by optional element metadata in the inspected model. | These are editor mutations, not separately demonstrated semantic Question/Part entities; they inherit the direct-save gap. | E7 semantic identity/grade contract; Page Flow fragment mapping; Core graph validation; owner evidence for deletion/reflow. |
| Duplicate / clone / append-import | No distinct production entry point was identified in the inspected document-lifecycle, editor, home, data and settings source files in this pass. This is not a repository-wide absence claim; any additional route found in the remaining source files must be added before route completeness is accepted. | **Not identified within the inspected source scope**; this is not a claim that the product requirement is waived or that no other workflow exists outside the inspected tree. | Confirm release-scope status; if present, add exact route and owner hand-offs to the inventory before closure. |

### Persistence boundary observations

- `lib/data/exam_database.dart` exposes a generic `save(ExamDocument)` that uses SQLite insert with `ConflictAlgorithm.replace`; no Core receipt or expected-revision comparison is present in the inspected method.
- `ExamDocument.fromMap` reconstructs the document from serialized maps; it does not visibly dispatch on schema version or run a document-wide graph validator.
- `ExamPage` has no stable Page ID in the inspected production model. Page order is represented by list position.
- `ExamElement` has an element ID and optional `questionGroupId` / segment metadata; these are not a first-class E7 Question/Part identity graph.
- Current source inspection is not runtime proof. No tests, builds, migrations, database operations or device workflows were run in this round.

## 5. DAC-01…DAC-32 and DIR-01…DIR-16 evidence crosswalk

This is a navigation and evidence-allocation crosswalk, not a claim that any DAC/DIR case has been authored or executed.

| Evidence family | Primary gate(s) | Owner(s) required | Evidence dependency / purpose |
|---|---|---|---|
| DAC-01…DAC-04 — valid candidate, invalid identity, unsupported schema, Core invariant failure | A, B, C | Core; Persistence for no-commit assertion | Core envelope and invariant behavior; identity/schema rejection. |
| DAC-05…DAC-06 — E6/E7 owner validation failure | A, B | E6, E7, Core | Domain validation remains with owner; Core applies final result without taking over semantics. |
| DAC-07…DAC-09 — validator unavailable/error and explicit N/A | A, E | Core, E1–E7 | BLOCKED vs REJECTED distinction; trusted applicability policy. |
| DAC-10…DAC-12 — mutation after admission and receipt replay/scope binding | A, E | Core, Persistence, producer | Exact candidate/fingerprint/schema/document binding and re-admission. |
| DAC-13…DAC-16 — stale revision, concurrent update, rejected/BLOCKED commit attempts | A, E | Persistence, Core | Generation/sequence CAS, commit guard and no accepted-state mutation. |
| DAC-17…DAC-21 — raw-save bypass and new/edit/legacy/backup producer flows | A, D, E | Core, producers, Persistence, E6, relevant domain owners | Complete write-path inventory and route-by-route receipt-gated commit. |
| DAC-22…DAC-24 — transaction failure, indeterminate commit, read-back fingerprint | A, C, D, E | Persistence, Core, E6 | Transaction/recovery and exact accepted snapshot verification. |
| DAC-25…DAC-26 — policy/validator version and full write-path inventory | A, E | Core, E1–E7, Persistence | Version-bound admission and completeness of producer inventory. |
| DAC-27 — applicability matrix / explicit N/A | A, B | Core and E1–E7 | Core-derived versioned manifest and owner-defined applicability. |
| DAC-28 — forged N/A / unknown payload fail-closed | A, B, C | Core, producer, relevant engine owner | Producer cannot self-exempt; unknown typed payload handled by owner-defined policy. |
| DAC-29 — validator/manifest version mismatch | A, C | Core, E1–E7 | Validation context is versioned and mismatch blocks unsafe acceptance. |
| DAC-30 — E5 advisory scientific warning / intentional-error preservation | A | E5, Core | Scientific warning remains advisory only under the approved policy; structural validity remains mandatory. |
| DAC-31 — E6 restore compensation/recovery | D, E | E6, Persistence, Core | Resource staging, promotion, reference-safe compensation and interrupted-operation recovery. |
| DAC-32 — mixed batch outcomes and idempotent resume | D, E | Import producer, Core, Persistence, E6 | Per-candidate outcomes, truthful counts and safe retry/resume. |
| DIR-01…DIR-16 — identity/relationship proof obligations | B; dependencies into A/C/D/E | Core, E1, E6, E7, Page Flow, Persistence | Stable Document/Page identity, semantic Question/Part/Block identity/order, grade ownership, fragment references, copy/restore, delete/undo and legacy preservation. |

## 6. Owner evidence requests and acceptance boundaries

| Owner | Evidence that owner must supply | Acceptance boundary |
|---|---|---|
| **Document Core** | Approved invariant-to-field map; admission implementation evidence when separately authorized; exact candidate/fingerprint/revision receipt behavior; identity graph validation; document-schema policy; source-level proof every candidate reaches Core; revision-bound positive/negative results. | Core alone accepts/rejects the document candidate. It does not own producer operation semantics, domain payload meaning, durable commit, cross-resource transactions or recovery. |
| **E1 — Page & Canvas** | Page-space/placement contract and evidence for page-bound references and supported placement/interaction behavior. | E1 owns page-space and interaction semantics; Core owns Document/Page identity/order and graph integrity within approved boundary. |
| **E2 — Text** | Typed text payload/version contract, validator availability/version and rejection/advisory outcomes. | E2 owns text payload meaning and validation. |
| **E3 — Mathematics & Matrix** | Typed math/matrix payload/version contract and validator evidence. | E3 owns mathematical/matrix semantics. |
| **E4 — Geometry** | Typed geometry payload/version contract and validator evidence. | E4 owns geometry construction/measurement semantics. |
| **E5 — Chemistry** | Typed chemistry payload/version contract, structural validation and advisory scientific-warning policy evidence. | E5 owns chemistry semantics; Core does not reinterpret scientific warnings or teacher intent. |
| **E6 — Assets** | AssetId issuance/reference contract; stage/verify/promote lifecycle; integrity checks; failure compensation; restore/recovery and normalized reference-record evidence. | E6 owns IDs, catalog/bytes/lifecycle. Core validates references only; Persistence owns document commit. |
| **E7 — Exam & Question** | Question/Part/Content Block IDs, hierarchy, semantic order, grade ownership and policy, fragment-owner references, copy/import/deletion semantics and validator evidence. | E7 owns semantic Question/Part/content/grade meaning; Core validates graph consistency only. |
| **Persistence** | Accepted-state-only input; receipt verification; expected-revision/generation-sequence CAS; transaction, concurrency, read-back, failure and recovery evidence; DB/document version separation. | Persistence owns durable storage integrity, transactions, concurrency and recovery. It may not claim document acceptance independently of Core. |
| **Command & History** | Candidate dispatch/commit/cancel and undo/redo lifecycle hand-off evidence. | Orchestration/history only; not a second final document acceptance authority. |
| **Page Flow** | Semantic-owner-to-page-fragment mapping, reflow/re-pagination continuity and fragment regeneration/remap evidence. | Page Flow owns pagination and page-bound fragments; it does not own Question/Part identity. |
| **PDF & Print** | Accepted-state consumption, asset resolution and output/print fidelity evidence. | Downstream output consumer; does not redefine canonical document acceptance. |
| **Project owner** | Explicit acceptance of the integrated closure package, any narrowed historical support statement, and any scoped waiver. | Final project-level closure authority; no implicit closure by document update or assistant recommendation. |

## 7. Legacy corpus and compatibility gate

The current repository includes synthetic, source-shaped fixtures under `test/fixtures/legacy_documents/`; their README states that they are not authentic production database exports and that asset paths are placeholders. They may support model-shape regression only.

Before any historical compatibility claim:
1. Acquire authentic, anonymized samples with provenance: source app/build, capture origin/date, SQLite DB version, document schema/version, backup format/version, asset inventory and integrity metadata.
2. Persistence verifies DB readability/migration/restore and reports exact results.
3. E6 verifies asset reconstruction, stable identity/reference resolution and recovery behavior.
4. E7 and other applicable engines verify typed payload interpretation without silent loss.
5. Core verifies document-owned field/relationship mapping and preservation against the same samples.
6. Record unsupported/malformed versions and ambiguous values explicitly; never infer a supported range from schema marker 1 or DB schema v2 alone.
7. The project owner accepts the exact bounded support statement. Until then, historical compatibility remains NOT VERIFIED and REQ-DATA-005 remains APPROVED + VERIFY.

## 8. Round 3 findings and blockers

1. **No common Core admission implementation is evidenced** in the inspected production routes; editor, create, legacy import, backup restore and PDF import all reach the generic Persistence save without a visible Core receipt.
2. **Persistence is not receipt/revision-gated in the inspected source.** The current generic save uses replace semantics and exposes no expected-revision check.
3. **Identity design is approved but not realized in production evidence.** The current model lacks stable Page IDs and a first-class E7 Question/Part graph; optional questionGroupId/segment metadata is not a substitute.
4. **Restore/import resource lifecycle remains a cross-owner gap.** Backup restore and embedded-project import restore files and save document state through separate sequential operations; no integrated E6/Persistence compensation/recovery evidence is present.
5. **Serialization evidence is partial.** Map round-trip source/tests and DB v1→v2 migration do not establish a document-schema migration chain or unknown-version policy.
6. **Authentic historical inputs are absent.** Synthetic fixtures cannot certify real production history.
7. **Duplicate/clone/append routes were not identified** in the enumerated `lib/` source files in this pass; release-scope disposition must be explicit before C-L2-E route completeness is claimed.
8. **No test execution, build, migration, backup/restore, runtime or device validation was performed.**

## 9. Closure decision rule

Document Core can be recommended for closure only when:
- C-L2-A…E remain within the owner-approved boundary and each applicable gate has its own accepted evidence;
- DAC and DIR proof obligations are mapped to exact source/contract/run evidence, with authored vs executed states distinguished;
- every producer route is accounted for and no in-scope route bypasses Core;
- each engine/shared-system owner supplies evidence for its own responsibility;
- Persistence proves accepted-candidate-only durable commit and its own transaction/recovery guarantees;
- historical support claims are bounded by authentic samples or explicitly exclude unverified history;
- the final package identifies exact repository baseline, accepted scope, remaining exclusions/waivers and the project owner's explicit closure decision.

Until then: **Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E APPROVED — SCOPE BOUNDARY ONLY, all OPEN. No transition to Command & History.**

## 10. Next review boundary

The next permitted review can reconcile any additional producer routes or owner-supplied evidence and refine the closure package. It must not treat this matrix as authorization to implement, execute tests, perform migrations, build APKs or perform runtime/device acceptance. Those require separate explicit project-owner authorization.
