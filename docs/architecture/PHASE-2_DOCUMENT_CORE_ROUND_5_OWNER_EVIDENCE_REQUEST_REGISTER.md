# Document Core — Round 5 Owner Evidence Request Register

**Record:** Round 5 / owner evidence request preparation  
**Date:** 2026-11-30  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Baseline:** Round 4 independent evidence-authority review; current Seven-Engine Functional Audit Register; Round 3 closure evidence matrix; owner-approved Document Core decisions  
**Disposition:** Governance/documentation only. Requests are prepared but **NOT ISSUED**. No external messages, GitHub issues, implementation, test execution, build, migration, data operation, device or print verification is authorized or performed.

## 1. Purpose

This register converts the approved evidence-authority model into bounded, owner-specific requests. It tells each accountable system what evidence it must originate, what provenance is mandatory, what it must not claim, and how its response will be reviewed.

It is a request-preparation artifact, not an implementation backlog, delivery commitment, technical contract, waiver, acceptance, or declaration that any evidence exists.

### 1.1 Controlling authority and boundaries

- **DC-ADM-001:** Document Core coordinates and is the sole authority for the final ACCEPTED or REJECTED admission decision. BLOCKED is an operational evaluation state when required validation/context is unavailable or incomplete; it is not a third final admission decision, produces no admission receipt, and cannot be persisted as accepted. E1–E7 retain ownership of their domain validation rules and results.
- **Persistence:** may commit a document as accepted only when the exact immutable/versioned candidate is bound to a valid Core admission decision. Persistence independently owns storage integrity, transactions, revision/concurrency control, read-back and recovery.
- **DIR-DC-001 v0.1:** the eight conceptual recommendations are approved as a design baseline. DIR-01…DIR-16 remain proof obligations.
- **DAC-DC-001 v0.1:** approved engineering design baseline only. OPEN-DAC-03…07 remain open; no detailed implementation/API/schema is approved by this register.
- **C-L2-A…E:** APPROVED — SCOPE BOUNDARY ONLY; all five remain OPEN.
- The seven engines are E1–E7. The five shared systems are Document Core, Command & History, Persistence, Page Flow, and PDF & Print. They are not additional engines.
- Project-owner approval is required for final Document Core closure. General permission to continue documentation is not technical acceptance or execution authorization.

### 1.2 Evidence authority ladder

| Class | Evidence type | What it can establish | What it cannot establish alone |
|---|---|---|---|
| A | Approved policy / contract | Meaning, ownership, scope, version and expected behavior | Production implementation or successful behavior |
| B | Production source trace | Implementation and call path at an exact commit | Runtime behavior, concurrency safety or test success |
| C | Authored test / fixture | An assertion and test data exist | A passing result or authentic historical compatibility without provenance |
| D | Executed automated evidence | A specific command/workflow completed with a recorded result | Device, user-facing, PDF or printer behavior not exercised |
| E | Manual / platform evidence | A named workflow was checked on the stated platform/device/output | Other platforms, workflows or versions |
| F | Integrated acceptance | Required owner evidence is complete, consistent and within approved scope | Automatic authorization to begin another system |

Evidence must never be promoted to a stronger class merely because it is linked from a report or endorsed by another owner.

## 2. Mandatory response envelope — required for every owner

Each submitted evidence item must use the following record. Fields may be marked **N/A** only with a reason and the accountable owner's confirmation. Unknown values must be marked **UNKNOWN**, not guessed.

| Field | Required content |
|---|---|
| Request ID / Evidence ID | Exact request and criterion identifiers from §3 |
| Accountable system / responding owner | System name and named responsible person or formally authorized delegate; do not infer a person from a GitHub account |
| Evidence class and claim | A–F; precise statement the evidence is intended to prove |
| Contract / policy identity | Document name, section, version and approval state; validator/resource-contract version where applicable |
| Repository identity | Full repository, branch/ref, exact commit SHA; source paths and relevant blob/path references |
| Candidate binding | Document ID, generation/revision where applicable, immutable candidate identity and canonical fingerprint; identify the exact test fixture if no document candidate applies |
| Test / procedure | Exact test ID, test file, command and arguments, workflow/run URL, or manual procedure with ordered steps |
| Environment | OS, SDK/runtime/tool versions, platform, device model/API level, build flavor, and output target as applicable |
| Result | PASS / FAIL / INCOMPLETE / BLOCKED / NOT RUN; actual observed result, not expected result |
| Artifacts | Logs, reports, screenshots/video where appropriate, output files, checksums and stable links |
| Defects and limitations | Defect IDs, exclusions, known gaps, retries/flaky behavior, skipped steps and untested cases |
| Owner attestation | Explicit statement of what the owner accepts within their authority, with scope and date |
| Core integration pointer | Where the report is consumed by Core, how its candidate/schema/policy/validator binding is checked; Core completes this field |
| Review disposition | RECEIVED / INCOMPLETE / OWNER-ACCEPTED / CORE-INTEGRATED / REJECTED / WAIVED BY PROJECT OWNER; reviewer and rationale |

### 2.1 Minimum attestation wording

The responding owner should attest in substance:

> I attest that the attached evidence was produced for the identified system and scope, against the stated contract/version and exact repository revision or procedure. The recorded result and limitations are accurate. I accept only the domain/system conclusions explicitly listed in this response; I do not attest for another owner or for project-wide Document Core closure.

A bare “done”, “works”, green badge, screenshot, test filename, source link or CI URL is not a complete attestation.

### 2.2 Evidence integrity rules

1. Preserve original logs and artifacts; do not replace a failed run with a later pass without retaining both and explaining the difference.
2. Bind every relevant report to the exact candidate and version. A report for a different candidate, schema, policy or validator version is not reusable without an explicit equivalence analysis accepted by Core.
3. Distinguish authored, executed, manually verified and owner-accepted evidence.
4. Synthetic fixtures cannot stand in for authentic historical database/document/backup samples where provenance is required.
5. A PoC proves only its stated scope, source revision, environment and run. It does not establish production integration.
6. If an owner cannot provide evidence, return a precise gap and its blocking effect. Do not self-waive a project gate.
7. A waiver is valid only when explicitly granted by the project owner, bounded by requirement/gate, rationale, residual risk and expiry/revisit condition. A waiver does not rewrite technical facts.

## 3. Owner-specific evidence requests

All requests below are **PREPARED — NOT ISSUED**. “Owner” means the accountable system role, not an assumed named individual. The request criteria are limited to existing approved boundaries and recorded audit requirements; they do not silently add product scope.

### OER-DC-01 — Document Core

**Accountability:** Canonical document model, document-owned invariants, typed-envelope/admission orchestration and the sole final candidate admission decision.

**Requested evidence**
1. Current Core-owned invariant catalogue mapped to the approved document envelope and each applicable C-L2-A/B/C criterion. Identify the exact contract and policy versions.
2. Candidate construction/isolation and canonical snapshot/fingerprint implementation trace under the approved DAC-DC-001 baseline; show how mutation after validation invalidates or requires re-admission.
3. Validator applicability manifest: for each E1–E7 validator, identify applicable / not applicable / unavailable / error, the authority that determines applicability, and the exact contract/validator version.
4. Candidate-bound owner-report envelope: candidate identity/fingerprint, schema and policy context, validator identity/version, structured outcome/findings and provenance. Show how missing, stale, mismatched or duplicate reports are handled.
5. Deterministic Core outcomes: ACCEPTED or REJECTED as the final admission decision, and BLOCKED as an operational evaluation state when required validation/context is unavailable, incomplete or errored. No receipt is issued for BLOCKED; distinguish definitive domain rejection from inability to complete validation.
6. Source trace for every in-scope producer route to the single Core decision point, including the exact path to Persistence and proof that no alternate accepted-state route remains.
7. Core-owned positive, negative, duplicate/dangling-reference, unsupported-version, stale-candidate, mutation-after-admission and missing-validator test inventory. For each, distinguish specified, authored and executed.
8. Exact receipt binding fields and how Persistence can verify the receipt for the exact candidate without trusting mutable caller-supplied claims.

**Must not claim:** E1–E7 domain correctness; E6 byte/resource integrity; Persistence durability; Page Flow pagination; Command & History correctness; PDF/print fidelity.

**Blocks:** C-L2-A, applicable parts of B/C/E, and the Core portion of L1/L2. Core's report does not substitute for external owner evidence.

### OER-E1 — Page & Canvas Engine

**Accountability:** Page-space geometry and units, page/canvas transforms, viewport/camera and interaction behavior, placement/selection/transform orchestration within E1's approved boundary.

**Requested evidence**
1. Versioned page-space contract: origin, axes, units, dimensions, precision/tolerance, bounds and legacy interpretation. Separate canonical page coordinates from transient viewport/camera state.
2. Consume Core-issued Page IDs and Core-owned explicit Page order without issuing or redefining either. Define E1's page-space/placement behavior and identify the issuer and uniqueness scope for placement/fragment IDs under the E1/Page Flow contract.
3. Production source trace for page creation/deletion/reorder, element placement and geometry mutation; identify any direct persistence or mutation bypass.
4. Coordinate forward/inverse round-trip, focal zoom, camera non-mutation, hit-testing, selection, move/resize preview, commit/cancel, multi-page isolation and boundary test inventory.
5. Exact executed results for applicable automated tests and manual Android interaction evidence where the criterion requires it. Record device/API level, screen density, orientation and relevant input method.
6. Evidence that editor overlays/transient selection state do not leak into canonical content or PDF output.
7. Candidate-bound validation report for E1-owned page-space, visual and interaction rules, using Core-issued Page IDs and the applicable E1/Page Flow placement/fragment identities. Core checks graph references; E1 attests only to its own geometry/interaction rules, with structured findings and owner-grounded N/A rationale.

**Must not claim:** question/part semantics (E7), geometric construction semantics (E4), text shaping (E2), canonical admission (Core), durable commit (Persistence) or PDF fidelity.

**Blocks:** E1's applicable C-L2-A/B/E dependencies and the relevant E1 L1/L2 evidence. The current audit's basic page composition and raster capture observations are source findings, not acceptance evidence.

### OER-E2 — Text Engine

**Accountability:** Typed text representation, text runs/blocks, editing and text-specific validity, direction/shaping, caret/IME behavior and text measurement within E2's contract.

**Requested evidence**
1. Versioned typed-text payload/schema contract, including TextBlock/TextRun structure, supported styles, direction/bidi semantics and unknown-version behavior. Identify whether text-internal identifiers are required by E2's approved contract, without assuming their schema. Preserve E7-issued Content Block IDs, membership and question-level order as opaque semantic references; E2 does not issue or reorder E7 Content Block identities.
2. Validator identity/version and candidate-bound result for structural and semantic text constraints.
3. Source trace from text authoring/editing through canonical document mutation, save/reopen and the accepted-state output boundary. Identify whether any content remains stored only as a monolithic string or is adapted from legacy form.
4. Tests for RTL/Bidi mixed content, inline formatting, wrapping, caret/selection, keyboard/IME, insertion, deletion, Unicode edge cases, font fallback/coverage and save/reopen. Clearly separate helper/layout tests from editor widget and Android IME tests.
5. Flutter-versus-PDF text measurement/shaping comparison evidence; identify font family/version, resolution and fallback behavior and explain differences. E2 supplies text-source and shaping/measurement evidence; PDF & Print separately owns and proves font embedding, PDF text selectability/extraction and final output fidelity.
6. Executed automated and manual Android/PDF results with exact commit, commands/runs, device, fonts, sample corpus and output artifacts.
7. Explicitly identify any PoC-only results and the limits of their transfer to production.

**Must not claim:** mathematical or chemical semantics, page-space/camera ownership, question hierarchy/marks, Core admission or print acceptance.

**Blocks:** applicable C-L2-A/B/C/E typed-content integration and E2 evidence. Existing source shows plain-text RTL editing and whole-question styling; it does not by itself establish structured rich text, platform IME acceptance or semantic PDF fidelity.

### OER-E3 — Mathematics & Matrix Engine

**Accountability:** Canonical math/matrix semantic source, parser/AST and matrix structure/operations, validation and math-specific rendering/layout contracts.

**Requested evidence**
1. Versioned expression and matrix model/schema, node/operand/arity/precedence rules, matrix identity/dimensions/entry types and supported operation contracts.
2. Parser, symbolic/CAS adapter, editor and renderer identities/versions; explicitly identify any WebView boundary and demonstrate it remains confined to E3.
3. Validator rules and structured candidate-bound outcomes for malformed, incomplete, unsupported, invalid-dimension and mathematically undefined cases.
4. Production source trace from authoring through insertion/editing, canonical serialization, save/reopen and PDF/output. Distinguish standalone tool UI or generic renderer branches from a connected document lifecycle.
5. Corpus and test inventory for nested expressions, fractions, roots, powers, symbols, matrices, malformed input, round-trip semantics and error recovery.
6. Offline/resource/accessibility/recovery evidence for any specialist surface; no network dependency for core authoring.
7. Executed automated results and mathematical-renderer/semantic-reference comparison evidence, including exact environment and any bounded PoC limitations. E3 owns mathematical correctness and its renderer hand-off; PDF & Print owns final PDF/print output acceptance.

**Must not claim:** E2 general text semantics, E4 geometry, E7 question meaning, Core final admission or PDF/print acceptance.

**Blocks:** applicable C-L2-A/B/C/E typed-payload evidence and E3 research/PoC closure. A standalone TeX tool, symbol picker, matrix entry view or generic render branch alone is not proof of the end-to-end lifecycle.

### OER-E4 — Geometry Engine

**Accountability:** Semantic educational 2D geometry, constructions, constraints/dependencies, measurements, transformations, geometric validity and geometry-specific rendering/query semantics.

**Requested evidence**
1. Versioned semantic geometry model and stable object/construction identity, provenance and reference rules.
2. Primitive and construction coverage; constraint/dependency graph, recomputation and branch-continuity contracts; measurement units, precision and tolerance policy.
3. Explicit geometric validation outcomes for degenerate, coincident, near-parallel, tangent, overlap, invalid and non-finite cases; distinguish topology predicates from coordinate construction and viewport hit-test tolerance.
4. Production source trace from geometry authoring to document payload, save/reopen and interaction; identify the geometry-to-PDF/vector hand-off. Separate a standalone drawing tool and renderer branch from an integrated semantic engine. PDF & Print owns final output fidelity.
5. L1/L2/L3 criterion and test mapping under the owner-approved E4 scope; identify dynamic 2D L2 requirements and the non-operational 3D architecture-only boundary.
6. Numerical/degeneracy corpus and authored test references; executed results only where an exact run is supplied.
7. E1 interaction/coordinate, Core admission, Command & History mutation, Persistence and PDF/vector hand-off evidence at the relevant boundaries.

**Must not claim:** E1 camera/gesture ownership, E3 general symbolic mathematics, Core acceptance, Persistence durability or PDF/print acceptance.

**Blocks:** applicable C-L2-A/B/C/E typed-content and identity evidence; E4 L1/L2 technical closure remains open pending its own evidence. Owner approval of functional scope is not implementation or test evidence.

### OER-E5 — Chemistry Engine

**Accountability:** Chemical meaning, typed chemistry models, formula/equation processing and scientific validation within the currently owner-approved F1–F4 release-one scope.

**Requested evidence**
1. Identify the controlling current C1–C4/F1–F4 specification and versions; explicitly exclude superseded historical E5 specifications from current claims. F5 feedback/reporting belongs to the shared application service, not E5 or its release-one gate.
2. Versioned typed chemical payload contract and serialization/round-trip behavior; identify parser, renderer and any bounded specialist surface/version.
3. Scientific validation report distinguishing correct, uncertain/needs review and confirmed error; demonstrate advisory behavior, teacher intent preservation and explicit teacher override/intent recording without silent rewriting.
4. Local/offline reference-data version and provenance for each validation claim; identify the curriculum track (Aden/Sana'a where applicable), edition, grade and school year represented, actual coverage and gaps. Do not generalize beyond the evidenced corpus.
5. Production source trace from chemistry authoring to insertion, edit, canonical document state, save/reopen, restore and output. Distinguish standalone authoring UI and isolated renderer PoC from integrated production behavior.
6. Formula/equation corpus, Arabic/mixed-script behavior, subscripts/superscripts, malformed-input diagnostics and error recovery. E5 supplies the expected chemical semantics and preview/reference evidence; PDF & Print owns final PDF/print output comparison and acceptance.
7. Executed automated, curriculum, Android and PDF evidence only for exact runs/targets; retain PoC scope limits and do not generalize its result.

**Must not claim:** E3 general mathematics, E2 general text shaping, Core admission, Persistence transaction integrity or PDF/print acceptance.

**Blocks:** applicable C-L2-A/B/C/E typed-payload evidence and E5 implementation/verification claims. The specification audit is CLOSED at specification level only; production implementation and execution evidence remain OPEN.

### OER-E6 — Assets Engine

**Accountability:** AssetId issuance/collision behavior, asset registry, byte integrity, normalized references, managed storage lifecycle, retention/deletion and E6-owned asset handling in backup/restore. Cross-commit staging/promotion/compensation remains an OPEN-DAC-05 design decision.

**Requested evidence**
1. Exact approved E6 lifecycle contract/version and owner-issued AssetId rules, collision behavior, reference normalization and registry semantics. Record that E6's functional/specification audit is CLOSED at specification level only; this is not production implementation or execution evidence.
2. Production source trace for image intake (camera/gallery/picker recovery as applicable), validation, durable copy, asset registration, reference creation, export/backup inclusion and restore.
3. Integrity evidence: MIME/type, size/dimensions/decodability, checksum, missing/corrupt asset outcomes, duplicate handling and reference resolution.
4. Map the owner-approved E6 backup/restore lifecycle, integrity checks, interruption handling and recovery behavior, identifying the boundary with Persistence. Separately document options and dependencies for OPEN-DAC-05 (E6-owned staging and promotion/compensation coordinated with document commit); do not treat that unresolved decision as an approved concrete protocol, API or implementation.
5. Reference lifecycle evidence for replace, delete, undo/history, page/question deletion and garbage collection; demonstrate no referenced asset is silently removed.
6. Candidate-bound E6 validation report for all applicable AssetIds/references/bytes; Core consumes the report but does not issue AssetIds.
7. Executed file/backup/restore/device evidence with actual assets, sizes, checksums, environment and artifacts. Separate registry PoC from production implementation.

**Must not claim:** canonical document acceptance (Core), database atomicity (Persistence), question image sequence semantics (E7) or output fidelity (PDF & Print).

**Blocks:** asset-related C-L2-A/B/C/D/E, DIR proof obligations and relevant DAC cases. E6 specification-level approval and in-memory PoC do not establish production lifecycle integration.

### OER-E7 — Exam & Question Engine

**Accountability:** Logical Question/Part/Content Block semantics, hierarchy and ordering, grade/mark ownership, numbering policy, question composition and question-specific operations.

**Requested evidence**
1. Versioned typed Question/Part/Content Block model and identity issuer/scope, parent-child/reference and semantic ordering contract consistent with DIR-DC-001.
2. Grade/mark representation and ownership, integer/non-negative/optional policy as approved, aggregate-versus-part no-double-counting behavior, and copy/duplicate value semantics.
3. Mixed-content sequence contract for text and multiple images, placement/association semantics, and continuity when one logical question spans pages/fragments.
4. Numbering and side-label behavior, optional numbering, question library/template semantics, and operation provenance for create/edit/copy/reorder/delete/import/restore within approved scope.
5. Production source trace for question management, editing, page flow/reflow, save/reopen, backup/restore and PDF output; identify generic element/string/fragment representations that are not yet the typed model.
6. Candidate-bound E7 validation report for identity, hierarchy, order, grade and references; provide positive/negative tests for duplicate IDs, missing parents, cross-document references, grade aggregation and cross-page continuity.
7. Executed results only with exact run and source revision; distinguish authored model tests, synthetic fixtures and production/device evidence.

**Must not claim:** Page Flow fragment algorithm (Page Flow), page geometry/interaction (E1), asset bytes/lifecycle (E6), Core final admission or Persistence commit.

**Blocks:** C-L2-A/B/C/E and DIR-01…DIR-16 proof obligations. Product-level approval of question requirements does not prove production typed-model implementation.

### OER-PER-01 — Persistence

**Accountability:** Database schema and migrations, durable document/asset transaction, revision generation/sequence, compare-and-swap, atomicity, concurrency, read-back and recovery.

**Requested evidence**
1. Current DB/document storage schema and migration inventory, exact version edges and source paths; distinguish SQLite schema version from document JSON schema version and typed engine payload versions.
2. Implementation contract for DocumentRevision = (generationId, sequence), fresh generation on create, expected-pair compare-and-swap on update, atomic sequence increment, and new generation on delete/recreate as required by the approved DAC-DC-001 design baseline.
3. Receipt-gated commit implementation: verify trusted Core admission for the exact candidate/fingerprint/revision/policy context inside the commit boundary; show how stale/replayed/mismatched receipts and raw-save bypasses are rejected.
4. Transaction boundary across document metadata and any staged asset references/bytes; identify what is atomic, compensating, or recoverable and which owner proves each part.
5. Concurrency/race tests, rollback, process interruption, disk-full/IO failure, indeterminate commit, retry/idempotency and recovery behavior.
6. Read-back evidence proving the persisted record corresponds to the exact admitted candidate/fingerprint; include post-commit verification and recovery reconciliation.
7. Authentic historical DB/document/backup samples with source release, schema/version, acquisition provenance and integrity checks for C-L2-D. Synthetic fixtures must be labelled synthetic.
8. Exact migration/test command, run, environment, logs and artifacts when execution is separately authorized.

**Must not claim:** Core semantic admission; E6 asset identity/byte correctness; E7 question meaning; Page Flow layout; Command & History undo semantics.

**Blocks:** C-L2-A/C/D/E and any accepted-state durability claim. Current generic replace-save/source observations are not proof of receipt-gated transactional behavior.

### OER-PF-01 — Page Flow

**Accountability:** Pagination/reflow, page-fragment generation, overflow and mapping between semantic owners and rendered page placements/fragments.

**Requested evidence**
1. Versioned flow/fragment contract: semantic owner identity, fragment/placement identity and issuer, order, continuation metadata and uniqueness scope.
2. Mapping rules from E7 Question/Part/Content Block to E1 Page/placement, including split/continuation, reflow and page deletion behavior.
3. Stable semantic identity through pagination, reorder, resize, text measurement changes, asset insertion/removal and save/reopen.
4. Overflow and multi-page corpus covering long questions, mixed content, RTL text, images, math/chemistry and page boundaries.
5. Source trace for current and intended flow path; distinguish current one-segment/whole-question movement behavior from the approved conceptual need for stable semantic identity.
6. Candidate-bound structural report for fragment references and owner mapping where applicable; Core checks references, Page Flow attests mapping correctness.
7. Executed automated/manual evidence for pagination, fragment continuity and the Page Flow hand-off with exact candidate and environment. PDF & Print separately owns evidence of final PDF/print output fidelity.

**Must not claim:** E7 semantic question identity/grade, E1 camera/interaction, Core admission or PDF renderer fidelity.

**Blocks:** C-L2-B/E and DIR-05 proof obligations; downstream PDF/print and E7 continuity acceptance.

### OER-CH-01 — Command & History

**Accountability:** Existing mutation dispatch/orchestration and command-to-Core hand-off, with command lifecycle, commit/cancel, undo/redo and history provenance remaining Command & History responsibilities. This request is an evidence inventory only; it does not start the Command & History workstream.

**Requested evidence**
1. Identify any existing command lifecycle contract and source trace for dispatch, preview, commit, cancel, undo, redo, import/restore and multi-system operations. Distinguish existing production behavior from proposed or absent lifecycle.
2. Proof that mutation orchestration does not become a second final acceptance authority: every changed canonical candidate returns through Document Core before accepted-state persistence.
3. Evidence that a command cannot reuse a stale admission receipt after undo/redo, replay, candidate mutation or a changed revision; exact candidate must be re-admitted where required.
4. Atomicity/compensation boundary for commands touching document state and assets; identify Persistence/E6 responsibilities and recovery ownership.
5. History provenance: operation/command ID, source candidate/revision, resulting candidate/revision, actor/context where available, timestamp and undo/redo linkage.
6. Inventory existing authored/executed tests for commit/cancel, partial failure, undo/redo identity preservation, asset-reference restoration and re-admission; label each specified, authored-only, executed or absent. Do not author or run new tests under this request. For Document Core closure, isolate the hand-off evidence required by the currently in-scope producer routes. Full Command & History implementation and undo/redo acceptance remain a separate workstream; no transition, implementation or execution is authorized. If required hand-off evidence is absent, record it as a blocker rather than filling the gap by assumption.
7. Executed results only when separately authorized, with exact command/workflow, commit and artifacts.

**Must not claim:** Core domain admission, Persistence transaction correctness, E6 byte lifecycle, E7 semantic operations or Page Flow algorithm.

**Blocks:** cross-system mutation lifecycle evidence and future undo/redo acceptance. Command & History remains a separate shared system and is not the next workstream until Document Core is formally closed.

### OER-PDF-01 — PDF & Print

**Accountability:** Accepted-state consumption, semantic page construction/rendering, text/math/chemistry/geometry output, font handling, asset resolution, PDF generation and print fidelity.

**Requested evidence**
1. Input contract proving PDF/Print consumes a canonical accepted document state, not mutable editor preview or viewport capture.
2. Source trace for page geometry, pagination/fragment consumption, text shaping, math/chemistry/geometry adapters, font resolution/embedding and E6 asset resolution.
3. Evidence distinguishing vector/semantic output from raster viewport screenshots; document which elements remain raster and why.
4. PDF extraction/selectability, RTL/Bidi, font coverage, clipping, wrapping, image resolution, page breaks and deterministic output corpus.
5. Print hand-off and physical output evidence for each required target; identify printer/driver/paper/scale/margins and observed result. A generated PDF alone is not printer acceptance.
6. Comparison artifacts between expected semantic/layout output and actual PDF/print result, with exact source commit, candidate fingerprint, fonts/assets and environment.
7. Failure behavior for missing fonts/assets, unsupported content, output cancellation and partial export.

**Must not claim:** Core acceptance, Persistence durability, E6 asset lifecycle, E2 text correctness or Page Flow pagination semantics.

**Blocks:** downstream accepted-state output claims and relevant cross-system/Phase 2 closure criteria. Current raster capture/export source does not establish semantic PDF or print fidelity.

### OER-PO-01 — Project Owner (scope, waiver and final acceptance)

**Accountability:** Project-level scope decisions, explicit waiver authority and final Document Core closure acceptance.

**Requested decisions/evidence**
1. Confirm or correct named responding delegates for each system; system accountability remains even if no named person is assigned.
2. Decide explicitly whether unresolved operation routes (whole-document duplicate, clone, append and import-as-new, plus any additional route discovered) are in scope, out of scope, or require a separate decision. Do not infer scope from absence in inspected source. Do not reopen the owner-approved saved-project deletion lifecycle: move to Deleted, 30-day retention with restore/automatic expiry, user-directed permanent deletion, and independent exported-PDF retention remain binding; detailed expiry UX and asset cleanup mechanics remain separately specifiable.
3. For any proposed waiver, record exact gate/criterion, affected version/platform/data range, rationale, residual risk, compensating control, owner, expiry/revisit condition and whether historical compatibility or user data is affected.
4. Accept or reject each owner evidence package only within the project-level decision authority; return incomplete evidence to the accountable owner.
5. Make the final Document Core closure decision only after Core's integrated gate package and all applicable external owner evidence are accepted and all exclusions/waivers are explicit.
6. Separately authorize any future implementation, automated test execution, CI, build, APK, migration, backup/restore, runtime/device or PDF/print acceptance work. This register itself grants none of these permissions.

**Must not infer:** silence, “دربك أخضر”, approval of this register, or permission to continue documentation as a waiver, technical acceptance, implementation authorization or Document Core closure.

## 4. Cross-owner evidence dependency and acceptance routing

| Evidence subject | Originating owner | Integration / consistency check | Acceptance authority |
|---|---|---|---|
| Domain validation rules and outcomes | Relevant E1–E7 owner | Core checks applicability, completeness, exact candidate and contract/version binding | Domain owner accepts its rule/result; Core accepts its integration |
| Core invariants and final admission | Document Core | Core verifies its own complete route and outcome | Core for technical admission; project owner for overall closure |
| Asset identity/bytes/lifecycle | E6 | Core checks document references; Persistence checks transaction boundary | E6 for asset slice; project owner for integrated closure |
| Database commit/revision/recovery | Persistence | Core supplies exact admission/candidate context; Persistence verifies commit | Persistence for storage result; project owner for integrated closure |
| Semantic-to-fragment mapping | Page Flow, with E7/E1 inputs | Core checks references and identity consistency | Page Flow for pagination mapping |
| Mutation/history lifecycle | Command & History | Core re-admits each changed candidate; Persistence commits | Command & History for orchestration; project owner for integrated closure |
| PDF/print output | PDF & Print, with E1–E7/E6/Page Flow inputs | Must consume accepted canonical state | PDF & Print for output; project owner for project-level acceptance |
| Final C-L2-A…E / Document Core closure | Core assembles; all relevant owners supply their slices | Cross-owner contradiction and completeness review | Project owner alone |

## 5. Request response tracking — initial state

The following is the register's initial administrative state. No request has been sent and no response is implied.

| Request ID | Accountable system | Prepared scope | Request status | Response status |
|---|---|---|---|---|
| OER-DC-01 | Document Core | Core invariants, validator manifest, candidate-bound admission, route completeness | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E1 | E1 — Page & Canvas | Page-space, identity/placement, interaction and validation | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E2 | E2 — Text | Typed text, shaping/IME, measurement and output evidence | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E3 | E3 — Mathematics & Matrix | AST/matrix contracts, validation, offline and lifecycle | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E4 | E4 — Geometry | Semantic 2D, constraints, numerical robustness and vector hand-off | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E5 | E5 — Chemistry | Current C1–C4/F1–F4, advisory validation and integration | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E6 | E6 — Assets | AssetId, registry, bytes, lifecycle and restore recovery | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-E7 | E7 — Exam & Question | Question/Part/Block identity, order, grades and mixed content | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-PER-01 | Persistence | Receipt-gated commit, revision CAS, read-back, recovery and legacy corpus | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-PF-01 | Page Flow | Semantic fragments, reflow and multi-page continuity | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-CH-01 | Command & History | Mutation lifecycle, undo/redo and re-admission | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-PDF-01 | PDF & Print | Accepted-state output, fonts/assets, PDF and print fidelity | PREPARED — NOT ISSUED | NOT RECEIVED |
| OER-PO-01 | Project Owner | Delegates, scope dispositions, waivers and final closure | PREPARED — NOT ISSUED | NOT RECEIVED |

No due dates are assigned because no named recipients or delivery agreement are recorded. No individual is assumed to be the owner of a system merely from repository metadata.

## 6. Review workflow after evidence is returned

1. **Intake:** register the response and preserve its original artifacts; assign an Evidence ID without changing the owner's claim.
2. **Completeness check:** verify the mandatory provenance tuple, contract/version, exact source revision, candidate binding and result.
3. **Authority check:** confirm the producer is the accountable owner for the evidence slice; reject cross-owner attestations.
4. **Class check:** classify as policy, source, authored, executed, manual/platform or integrated evidence. Never promote it by wording.
5. **Technical review:** the relevant system owner accepts its own domain evidence; Core checks candidate-bound report integration; Persistence independently checks commit/revision/recovery.
6. **Gap disposition:** mark missing, stale, mismatched, synthetic-only, not-run, flaky or inconclusive evidence explicitly. Route the gap to its accountable owner.
7. **Gate reconciliation:** update C-L2-A…E only when every required evidence slice is accepted and cross-references are consistent.
8. **Project-owner decision:** submit a concise closure package with open risks, exclusions and waivers. Only an explicit project-owner decision can close Document Core.

## 7. Round 5 exit criteria

Round 5 documentation preparation is complete when:
- Each E1–E7 and shared-system owner has a bounded request within its recorded responsibility.
- Each request distinguishes required source trace, authored tests, executed results and manual/platform evidence.
- The common response envelope binds evidence to contract, commit, candidate and environment.
- No named individual, due date, implementation task or scope waiver is invented.
- The requests are recorded as prepared only; no external dispatch is implied.
- The current gate status and transition boundary are preserved.

Round 5 preparation **does not** close any technical gate.

## 8. Controlling status and next boundary

- Document Core: **OPEN**.
- L1: **NOT MET**.
- L2: **NOT MET**.
- L3: **NOT ASSESSABLE AS APPROVED SCOPE**.
- C-L2-A…E: **APPROVED — SCOPE BOUNDARY ONLY; all OPEN**.
- DIR-01…DIR-16: proof obligations remain OPEN.
- OPEN-DAC-03…07: remain OPEN.
- No transition to Command & History is permitted before formal Document Core closure and explicit project-owner acceptance.
- No implementation, schema/API, tests, CI, build, APK, migration, backup/restore, DB mutation, runtime/device, PDF or print verification is authorized by this record.

**Next permitted step:** owner review of this prepared register, followed—only if separately authorized—by actual issuance of the requests. Once evidence is returned, the next review should be evidence intake and gap adjudication, not a presumption that the requests themselves have satisfied any gate.


## Round 6 audit and freeze

This request register was adversarially reviewed and corrected in [PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md](PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md). The corrections preserve the distinction between ACCEPTED/REJECTED and operational BLOCKED; Core Page IDs versus E1/Page Flow placement/fragment IDs; E7 Content Block identity/order versus E2 TextBlock/TextRun payload structure; PDF & Print output acceptance; E5 current F1–F4 scope and shared F5; E6 specification-only closure and OPEN-DAC-05; the owner-approved saved-project deletion lifecycle; and the Command & History phase hold.

**Disposition:** 12 owner requests are **READY — PREPARED**; OER-CH-01 is **READY WITH PHASE HOLD — PREPARED**. All 13 remain **NOT ISSUED**. This register is frozen as the request-preparation baseline. It is not an external dispatch, implementation authorization, evidence receipt, technical gate closure or waiver.


## Round 7 intake status (2026-11-30)

The read-only intake result is recorded in `PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md`. All 13 requests remain unissued. No formal response packages were submitted. Administrative status remains **PREPARED — NOT ISSUED / NO RESPONSE WINDOW OPEN**; do not label owners as non-responsive. Pre-existing E1 CI/grade-grid artifacts are bounded supporting material only and do not satisfy the full OER-E1 or OER-PDF-01 requests. No gate closure is implied.


## Final closure sequence disposition — Round 8 (2026-11-30)

Final integrated assessment: `PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md`.

All thirteen requests remain **PREPARED — NOT ISSUED**. No owner response window was opened and no owner failure to respond is inferred. The requests remain a prepared evidence-collection instrument only; they were not dispatched under the current authorization. Round 8 has issued the final determination **DOCUMENT CORE NOT CLOSED**. The eight-round sequence is complete; no Round 9. Any later request issuance or evidence-fulfillment effort requires a separate explicit project-owner decision and scope.
