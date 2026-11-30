# Phase 2 — Document Core Functional Audit

**Repository:** \`mmnmmn3232-stack/exam-editor-pro-build\`  
**Branch:** \`phase-2-engine-map\`  
**Audit status:** OPEN — isolated audit in progress  
**Audit mode:** Static source-to-requirement trace; no implementation or test execution  
**Scope owner:** Document Core only. Other shared systems and E1–E7 are recorded strictly as external ownership boundaries/dependencies.

## 1. Purpose and audit rule

This document is the dedicated audit record for Document Core. It is intentionally separate from the combined five-system overview. The other shared systems will receive their own dedicated audit documents and will not be co-audited here.

The audit proceeds through these gates:

1. Freeze the system boundary and ownership exclusions.
2. Inventory every controlling requirement and classify its approval status.
3. Decompose the requirements across L1, L2 and L3 without converting proposals into approved scope.
4. Trace each requirement to production model definitions, constructors, serializers, validators, acceptance paths and all mutation entry points.
5. Inspect authored tests, fixtures and PoCs; distinguish authored evidence from executed evidence.
6. Record unresolved decisions, external dependencies and negative/edge-case coverage.
7. Reconcile the findings against the source and controlling documents a second time.
8. Close the audit record only when all required traceability and owner decisions are complete. Audit closure does not mean implementation completion.

No source code, database schema, tests, CI workflows or APK artifacts were changed or executed during this audit pass.

## 2. System purpose and ownership boundary

Document Core is the canonical document-state authority. It owns the document-level model and the final decision to accept or reject a proposed canonical document state.

### 2.1 In-scope responsibilities

- Canonical document identity and document-state representation.
- Stable identity and relationships for canonical document-owned entities, subject to the approved ownership contracts of the relevant domain systems.
- Document-wide invariants that span pages and hosted content.
- Separation of canonical persisted document state from transient editor, viewport, preview and rendering state.
- Central validation and the sole final acceptance/rejection boundary for proposed document state.
- Canonical serialization contract and document-schema version semantics.
- Compatibility rules for reading legacy document representations, without silently destroying source data.
- Explicit extension/adaptation boundaries for typed content owned by E1–E7 and managed resources owned by E6.

### 2.2 Explicit exclusions

| Concern | Owner | Document Core boundary |
|---|---|---|
| Page coordinate system, page-space units, camera and gesture semantics | E1 — Page & Canvas | Core consumes the approved canonical page-space contract; it must not invent viewport or gesture semantics. |
| Text shaping, rich text, caret, font metrics and text-specific validation | E2 — Text | Core stores/adopts the approved typed representation and invokes/records the text owner's validation result; it does not implement text semantics. |
| Mathematical and matrix semantics | E3 | Core preserves typed payload and document-level relationships; E3 owns expression/matrix meaning and validation. |
| Geometric construction semantics | E4 | Core preserves typed payload and document-level relationships; E4 owns geometry meaning and constraints. |
| Chemical notation and equation semantics | E5 | Core preserves typed payload and document-level relationships; E5 owns chemistry meaning and validation. |
| Asset identity, physical storage, resolution, lifecycle and garbage collection | E6 — Assets | Core validates document reference consistency against the E6 contract; it does not own file storage or asset lifecycle. |
| Logical question, parts, marks, numbering and exam rules | E7 — Exam & Question | Core owns document-wide identity/reference consistency; E7 owns exam/question semantics. |
| Command routing, reversible operations, undo/redo and history | Command & History | Core is the final state acceptance authority; it is not the command dispatcher or history store. |
| Durable database operations and recovery mechanics | Persistence | Core defines the accepted-state boundary; Persistence stores/retrieves accepted state. |
| Pagination/reflow and output rendering | Page Flow; PDF & Print | Core exposes canonical accepted state; it does not paginate or render PDF. |

### 2.3 Authority invariant

The intended authority chain is:

\`Engine / import / restore intent → Command & History coordination → Document Core validation and acceptance → Persistence of accepted state\`

This is an architectural boundary, not evidence that the production call graph currently follows it.

## 3. Controlling requirements and approval status

The controlling baseline for requirement IDs and their individual approval states is the owner-approved **Requirements Specification v1.2**, retained as an immutable external reference in the read-only historical repository. The active build repository's `docs/requirements/REQUIREMENTS_SPEC.md` v1.1 is an earlier snapshot and is not the controlling status source. The approved authority hierarchy and provenance are recorded in the current Document Core working audit §§45–46.

| Requirement | Current approval marker | Requirement summary | Audit treatment |
|---|---|---|---|
| REQ-DATA-001 | PROPOSED | Central document model independent of PDF and screen presentation | Audit current code against the proposal; do not describe it as owner-approved. |
| REQ-DATA-002 | PROPOSED | Document/Page/Question/Element/Asset/Style/Template/Font entities and relationships | Audit coverage and ownership; final entity set/relations remain unapproved. |
| REQ-DATA-003 | PROPOSED | Stable IDs for document, page, question and element; reorder preserves identity/relationships | Audit current identity coverage; do not freeze IDs or migration shape before E1/E6/E7 contracts. |
| REQ-DATA-004 | PROPOSED | Persisted font, size, color, alignment, direction, spacing, element geometry, image and math properties | Audit current serialized fields; specialized semantics remain engine-owned. |
| REQ-DATA-005 | APPROVED + VERIFY | Preserve ability to read old SQLite/document_json records; verify actual legacy schema before choosing migration | Mandatory compatibility gate; evidence must cover actual legacy data/schema, not only synthetic fixtures. |
| REQ-DATA-006 | APPROVED — PLANNED | Grade persistence, stable question association through reorder and reliable totals | Preserve approval and planned status; this does not authorize implementation in the current phase. |
| REQ-LEGACY-001 | APPROVED | Do not remove legacy functions without explicit approval | Applies to Core migration and representation changes. |
| REQ-LEGACY-002 | APPROVED | Trace legacy function, new implementation, owning file/module, proof test and compatibility status | Requires a real legacy-to-new trace, not only a model round-trip. |
| REQ-LEGACY-003 | PROPOSED | Gradual migration while preserving originals and data integrity | Audit as proposed; no destructive migration may be inferred. |
| REQ-LEGACY-004 | APPROVED | No regression/removal of old functionality without explicit approval | Mandatory non-regression/change-control constraint. |
| REQ-NFR-003 | Requirement text: data integrity | Prevent loss of questions, images and formatting during save/edit/export | Cross-system acceptance criterion; Core owns document-state invariants, not every asset/export implementation. |
| REQ-NFR-004 | Requirement text: stability | Handle errors without corrupting documents or losing prior edits | Core rejection/validation semantics are in scope; persistence/command rollback implementation is externally owned. |
| REQ-NFR-006 | Requirement text: maintainability | Separate responsibilities and prevent data/display/export/editing ownership overlap | Directly relevant to Core boundary and typed adapters. |

**Approval warning:** REQ-DATA-001–004 and REQ-LEGACY-003 are proposals. The architecture decision document \`DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md\` is also explicitly a proposed analysis pending project-owner approval. Its dependency findings are recorded as technical gates to review, not as an approved implementation order.

## 4. Three-level audit model for Document Core

The audit register's common level vocabulary is:
- **L1 — minimum integrated capability**
- **L2 — complete foundational capability**
- **L3 — advanced/future capability** (planned for Phase 3; architectural requirements must be considered in Phase 2)

The following Document Core allocation is a **provisional audit decomposition**, not a new product approval or implementation authorization.

### 4.1 L1 — Minimum canonical document authority

The minimum coherent Core boundary should be assessed for:

1. One canonical document-state representation independent of screen widgets and PDF implementation.
2. Stable document, page and element identity; logical-question and asset identity only to the extent their owner contracts are approved.
3. Explicit canonical page-space data separated from transient viewport/camera/preview state.
4. A central document-level validator for the invariants that Core owns.
5. One final accept/reject authority for proposed canonical state.
6. Deterministic serialization/deserialization of supported current document data.
7. Safe handling of malformed or unsupported data: reject/report without silently fabricating or destructively rewriting content.
8. Legacy read compatibility required by approved REQ-DATA-005.
9. No direct editor/import/restore path that can commit unaccepted document state to Persistence.

**L1 evidence required:** model and schema trace; all mutation entry points; invariant matrix; positive and negative validator tests; legacy read fixtures; evidence that only accepted state reaches Persistence.

### 4.2 L2 — Complete foundational document contract

Assess:

1. Complete document-owned entity relationships and stable identity after E1/E6/E7 minimum contracts are approved.
2. Typed-content admission and document-level validation adapters for E2–E7 without duplicating their domain semantics.
3. Explicit reference integrity for pages, elements, logical questions, styles, templates, fonts and managed assets, with ownership assigned.
4. Versioned document-schema migration adapters and compatibility behavior for unknown/older/newer schema versions.
5. Non-destructive legacy conversion with source preservation, mapping reports and recoverable failure behavior.
6. Cross-document and cross-page invariants, uniqueness constraints and deterministic ordering where approved.
7. Clear boundary between Core acceptance, Command & History orchestration and Persistence writes.
8. A complete test matrix for accepted, rejected, malformed, duplicate-ID, missing-reference, legacy and mixed typed-content cases.

**L2 evidence required:** approved domain contracts; migration decision; source-to-requirement trace; negative and compatibility test coverage; executed CI evidence when execution is later authorized.

### 4.3 L3 — Advanced/future Core capability

Candidate areas to be specified only if approved:

1. Efficient incremental validation for large documents.
2. Schema evolution tooling and diagnosable migration reports.
3. Deterministic document diff/snapshot identity interfaces for history and collaboration boundaries, without taking ownership of Command & History.
4. Rich integrity diagnostics and repair previews that never silently mutate source data.
5. Extensible typed-content registration/version negotiation without weakening validation.
6. Large-document performance, memory bounds and stress-tested invariants.

**L3 warning:** exact acceptance thresholds and feature scope are not currently approved. These candidates must not be treated as committed requirements until separately reviewed.

## 5. Production source inventory and direct findings

### 5.1 Canonical model — \`lib/models/exam_document.dart\`

| Source | Actual responsibility observed | Document Core assessment |
|---|---|---|
| \`ExamDocument\` | Holds id, title, subject, createdAt, schemaVersion, grade, pages and sheetSettings; serializes row metadata plus nested JSON | A usable generic document container exists; it is not a canonical typed domain model or acceptance authority. |
| \`ExamPage\` | Holds width, height, isImportedPdf and elements | No stable page ID, page metadata/version or page-level invariant validation is present. |
| \`ExamElement\` | Holds id, free-form type string, x/y/width/height, content string, basic font size/bold/italic/alignment, side labels and optional questionGroupId/segmentIndex/segmentCount | Generic positioned-element model only; no typed payload contract, managed asset reference, complete logical-question entity or comprehensive style model. |
| \`ExamSheetSettings\` | Holds header strings, labels, exam metadata, logoPath and watermark settings | Persisted template-like settings exist, but there is no first-class Template or Font entity and logo identity is a path. |

**Specific source findings**

- \`ExamDocument.schemaVersion\` defaults to 1 and is written as a database-row field. \`document_json\` stores pages and sheet settings; the nested JSON does not carry an independent document-schema envelope.
- \`ExamDocument.fromMap\` reads the row and JSON directly. It does not branch on schema version, invoke a migration chain, or run document-wide validation.
- \`ExamPage.fromMap\` defaults missing width/height to 595/842 and missing imported marker/elements to defaults. This provides compatibility for some absent fields, but is not a versioned migration adapter.
- \`ExamElement.fromMap\` requires id/type/x/y/width/height and converts numeric geometry to double. Missing required keys or incompatible types can throw. Unknown keys are not preserved by the model.
- No model-level checks were found for empty/duplicate IDs, finite numeric values, positive dimensions, page-bound geometry, valid element types, segment consistency, reference integrity or cross-page invariants.
- The model comment describes coordinates as logical A4 points, while the default dimensions are 595 × 842 approximations. The exact unit/precision/conversion policy is not settled by this class.
- \`ExamElement.content\` is overloaded: text/formula/image/PDF-background or other element data may be stored as a string. Image and PDF background paths are embedded in this generic field.
- \`questionGroupId\`, \`segmentIndex\` and \`segmentCount\` are optional fragment metadata. They do not constitute a first-class logical Question entity.
- Basic formatting fields serialize, but font family, color, persisted text direction, line spacing, rich-text runs and specialized image/math styles are absent from this model.
- Lists and nested objects are serialized, but this model does not enforce immutable snapshots or defensive validation of caller-provided mutable collections.

**Finding:** current production model is a version-tagged generic document transport/storage shape. It does not implement the full proposed Document Core responsibility set.

### 5.2 Acceptance and mutation entry points

| Entry point | Production path observed | Finding |
|---|---|---|
| Editor save | \`lib/features/editor/exam_editor_page.dart\`: \`_document()\` constructs an \`ExamDocument\`; \`_save()\` calls \`ExamDatabase.instance.save(_document())\` | Direct persistence from editor; no Core validation/acceptance call is visible. |
| New document creation | \`lib/features/exams/exam_home_page.dart\`: creates \`ExamDocument\` and immediately calls \`ExamDatabase.instance.save(doc)\` | Creation bypasses a Core acceptance boundary. |
| Backup restore | \`lib/data/backup_service.dart\`: reconstructs asset files, rewrites paths, calls \`ExamDocument.fromMap(map)\`, then directly saves to database | Restore bypasses Core acceptance; document and file writes are sequential, not a Core transaction. |
| Legacy import | \`lib/data/legacy_import_service.dart\`: maps legacy rows/preferences to generic pages/elements, constructs \`ExamDocument\`, then directly saves | Import bypasses Core acceptance; mapping is importer-specific and not a centralized Core migration adapter. |
| Read/list | \`ExamDatabase.all()\` queries rows and maps each through \`ExamDocument.fromMap\` | Deserialization is treated as successful object construction; no Core post-load validation is visible. |

**Repository source inventory:** the tracked production tree contains the generic model and direct services above; no production \`DocumentCore\`, \`DocumentValidator\`, \`DocumentAcceptanceService\` or equivalent central acceptance component was identified in the inspected source inventory.

### 5.3 Authority conclusion

The core acceptance authority is currently absent from the observed production flows. The editor, home creation, backup restore and legacy import can reach SQLite without a shared Core accept/reject boundary. This is the primary L1 blocker.

## 6. Test, fixture and PoC evidence ledger

| Evidence | Scope actually covered | Status and limitation |
|---|---|---|
| \`test/models/exam_document_test.dart\` | Basic map round-trip; two pages/elements; legacy default sheet settings; OCR text remains editable after round-trip | Authored; not executed in this audit. No Core validator, invariant rejection, stable page identity or migration chain assertions. |
| \`test/exam_document_test.dart\` | Imported pages, basic text/style/sheet fields, question fragment metadata round-trip, PDF attachment byte round-trip, side-label preservation | Authored; not executed. PDF attachment test is PDF payload behavior, not Core acceptance. |
| \`test/legacy_document_fixtures_test.dart\` | Synthetic schema-v1 fixtures: omitted dimensions/defaults, custom fractional dimensions/geometry, imported PDF page and two-page imported PDF; repeated map round-trip | Authored; not executed. Exercises model deserialization, not historical SQLite migration or asset restoration. |
| \`test/fixtures/legacy_documents/README.md\` | Documents fixture provenance and limits | Explicitly states fixtures are synthetic/source-shaped, not authentic production database exports; asset paths are placeholders and file existence is not tested. |
| \`test/engine_poc/question_model_poc_test.dart\` | Research-only typed question model with IDs, options, parts and validation | PoC only; not production Core. Uses double marks and belongs to question-domain research, not canonical document acceptance. |
| \`test/engine_poc/assets_registry_poc_test.dart\` | Research-only in-memory asset records/registry, duplicate ID rejection and missing lookup | PoC only; not production Core or durable E6 registry. |
| \`test/exam_database_test.dart\` | SQLite create/save/reopen/update/delete | Persistence evidence, not Core acceptance. Authored; execution not verified here. |

### 6.1 Test evidence classification

- Specified: basic serialization, legacy-fixture and SQLite round-trip checks are represented in test source.
- Authored: the listed test files exist.
- Executed in this audit: **none**.
- CI verified in this audit: **none**.
- Physical Android/device verification in this audit: **none**.
- Authentic historical customer/database fixture coverage: **none identified**.

A test source file is not a pass result. The synthetic fixture suite must not be represented as proof of compatibility with the actual legacy production database.

## 7. Provisional requirement-to-level trace

This table maps only what can currently be grounded. It does not approve the proposed requirements.

| Requirement | Level | Source evidence | Current result |
|---|---|---|---|
| REQ-DATA-001 | L1 | \`ExamDocument.toMap/fromMap\`; editor uses page/document state | **Partial:** generic serializable model exists; independence from PDF is structurally plausible, but canonical authority is not enforced. |
| REQ-DATA-002 | L1–L2 | \`ExamDocument\`, \`ExamPage\`, \`ExamElement\`, \`ExamSheetSettings\` | **Partial:** Document/Page/Element exist; Question/Asset/Style/Template/Font are not first-class canonical entities. |
| REQ-DATA-003 | L1–L2 | Document and element IDs; optional questionGroupId | **Partial:** document/element IDs exist; Page ID absent; Question identity incomplete; Asset ID absent. |
| REQ-DATA-004 | L1–L2 | fontSize, bold, italic, alignment, geometry, side labels, sheet settings | **Partial:** only a subset of proposed style data persists; font family, color, direction, spacing and specialized style contracts are absent. |
| REQ-DATA-005 | L1 | schemaVersion field; SQLite v1→v2 migration; legacy model fixtures | **Partial:** old fields/defaults can be read in synthetic fixtures; no authentic old DB schema validation or general document migration adapter is evidenced. |
| REQ-LEGACY-001/004 | L1–L2 | legacy fixture tests and importer | **Not proven:** current tests do not enumerate all legacy functions or demonstrate no regression across the full old application. |
| REQ-LEGACY-002 | L2 | legacy import service and fixture tests | **Partial:** some mapping paths exist; no complete legacy-function-to-new-owner/test compatibility matrix is demonstrated by Core evidence. |
| REQ-LEGACY-003 | L2 | no production migration chain identified | **Not implemented/evidenced; requirement itself remains proposed.** |
| REQ-NFR-003/004 | L1–L2 | direct save/restore/import paths; model parser | **Not met by Core evidence:** no central rejection/rollback or invariant protection is present. End-to-end data integrity also depends on external Persistence/Assets/History owners. |
| REQ-NFR-006 | L1 | generic model and direct service paths | **Partial/contradictory:** model is separated from PDF package, but canonical acceptance is not separated from editor/import/restore persistence paths. |

## 8. Three-level disposition — current audit pass

| Level | Disposition | Reason |
|---|---|---|
| L1 — Minimum canonical authority | **NOT MET** | Generic model exists, but no Core-owned invariant validator or sole acceptance/rejection boundary; page identity and canonical page-space contract are incomplete. |
| L2 — Complete foundational contract | **NOT MET** | Typed domain relationships, approved E1/E6/E7 identity contracts, typed validation adapters, versioned migration and complete legacy compatibility are not established. |
| L3 — Advanced/future | **NOT CLOSED / scope not approved** | Candidate capabilities are listed for later specification; exact requirements and acceptance thresholds have not been approved. |

**Overall Document Core audit status: OPEN.** This is a source-audit finding, not a claim that the implementation has failed runtime tests.

## 9. External dependencies and bounded blockers

The following items belong to other owners. They block freezing the affected parts of Core's final contract, but they do not prevent continuing the isolated Core audit:

| External dependency | Needed from owner | What Core can audit now | Closure consequence |
|---|---|---|---|
| E1 — Page & Canvas | Approved page origin, axes, units, precision, bounds and conversion contract | Existing model fields, current defaults, separation from viewport state | Spatial invariant portion cannot be finally frozen. |
| E6 — Assets | **No re-approval is pending** for the owner-approved specification-level AssetId, managed-storage, explicit-reference and lifecycle principles. Remaining owner-side details are the concrete ID generation/collision implementation, catalog/schema and transaction boundary, plus integration evidence. | Current path-based production representation; Core's document-level reference and graph-integrity responsibility against the approved AssetId boundary. | Core's AssetId-reference validation and cross-system hand-off cannot be evidenced until the production model/integration adopts the approved boundary; E6 specification approval is not an open decision. |
| E7 — Exam & Question | Preserve the **owner-approved product requirements**; remaining owner-side work is the technical Question/Part identity, typed content/sequence, fragment/continuation and grade/numbering integration contract. Product-level approval must not be mistaken for a completed technical contract. | Existing element IDs, `questionGroupId` and fragment metadata, checked against the approved E7 product scope. | Question relationship invariants and Core integration cannot be finalized until the remaining E7 technical contract and implementation evidence exist; approved product decisions are not pending re-approval. |
| Command & History | Responsibility boundary and Core acceptance hand-off | Current direct-write bypasses and required acceptance boundary | Final command-to-acceptance integration cannot be closed. |
| Persistence | Accepted-state input contract, migration and failure/recovery semantics | Core serialization responsibility and direct current write paths | Durable accepted-state lifecycle cannot be claimed. |
| E2–E5 | Typed-content envelopes and engine-owned validators | Core's adapter/extension boundary | Complete acceptance of specialized content cannot be claimed until integrated. |

These are dependency records only. This audit does not perform a joint audit of those systems and does not change their independent order.

## 10. Open questions requiring explicit resolution

1. Which of REQ-DATA-001–004 should be promoted to approved requirements, and what exact scope is approved?
2. What is the approved canonical entity set: are Template and Font first-class persisted entities, or references/metadata owned by separate services?
3. What remaining technical identity guarantees apply to Page/Core-owned entities and E7 logical Question/Part identities, including copy/duplicate/import semantics? Preserve E6's already approved stable immutable AssetId principle and owner-to-asset reference boundary; only concrete ID generation/collision implementation and cross-system integration details remain deferred.
4. What is the exact canonical page-space unit, origin, axis direction, numeric precision and legacy conversion/tolerance policy? This is gated by E1.
5. What is the policy for unknown element types and unknown schema fields: preserve opaque payloads, reject, or use a versioned adapter? No silent loss is acceptable.
6. How should unsupported newer schema versions be handled on older app versions?
7. What constitutes a valid document at Core level, versus a document that is structurally valid but incomplete/draft?
8. Which invariants are hard rejection rules and which are warnings that allow acceptance?
9. How are cross-document identity collisions handled during import/restore and duplicate operations?
10. What exact L3 Core acceptance thresholds are required, if any?

No answer is inferred in this audit.

## 11. Closure checklist

Document Core cannot be marked audit-closed until all applicable items are evidenced or explicitly waived by the project owner.

- [ ] Requirements and approval states reconciled; proposed requirements not mislabeled as approved.
- [ ] L1/L2/L3 acceptance scope approved or explicitly recorded as provisional with owner disposition.
- [ ] Canonical entity and identity matrix complete, including E1/E6/E7 owner contracts.
- [ ] Full production source/call-path inventory reconciled; all state mutation entry points identified.
- [ ] Core validator and sole acceptance authority requirements traced to production code or recorded as absent.
- [ ] Serialization, unknown-field/type behavior and schema-version policy fully specified.
- [ ] Legacy schema verified against authentic historical database evidence, not only synthetic fixtures.
- [ ] Positive, negative, malformed, duplicate-ID, boundary and compatibility tests specified.
- [ ] Test files and fixture provenance reviewed; authored/executed/CI/device statuses separately recorded.
- [ ] Dependencies and exclusions reconciled without absorbing other systems' ownership.
- [ ] Final source re-fetch/review completed and findings verified.
- [ ] Owner approval recorded for any remaining proposed requirements or explicit scope exclusions.

## 12. Audit pass log

### Pass 1 — Baseline requirements and source inventory (2026-11-30)

**Completed**
- Read the controlling requirements sections for REQ-DATA-001–005, REQ-LEGACY-001–004 and relevant non-functional constraints.
- Read the Document Core precedence analysis and preserved its status as proposed/pending owner approval.
- Inspected the complete production model file, database service, backup service, legacy import service, editor save path and new-document creation path.
- Inspected model tests, document tests, synthetic legacy fixtures and the two relevant research PoCs.
- Recorded current production bypasses of the proposed Core acceptance authority.
- Recorded fixture provenance and separated authored tests from executed evidence.

**Findings**
- A generic serializable model exists; a production Document Core validator/acceptance service was not identified.
- Four mutation/creation paths inspected can save directly to SQLite without a common Core acceptance call: editor save, new-document creation, backup restore and legacy import.
- Page, Question, Asset, Style, Template and Font are not all first-class canonical entities in the current model.
- Schema version metadata exists, but no general document-schema migration chain was identified in the model.
- Existing legacy fixtures are explicitly synthetic and do not validate authentic historical database compatibility.
- No tests, CI or device checks were run.

**Not completed**
- The source inventory still requires a second-pass repository-wide reconciliation of every model construction/deserialization/save path.
- Authentic legacy database schema/data evidence is not present in the reviewed fixtures.
- Requirement approval, detailed L1/L2 scope and L3 criteria remain owner decisions.
- E1/E6/E7 minimum contracts and Command & History hand-off remain external gates.
- No closure decision is made.

**Pass 1 disposition: OPEN — further isolated Document Core audit required.**

## 13. Pass 2 — source inventory reconciliation and authority normalization (2026-11-30)

**Scope:** Read-only re-fetch of the active branch and the complete tracked production Dart source tree. This pass reconciles the dedicated functional audit with the later working-audit decisions; it does not reopen the four roadmap gaps or expand the audit into implementation design.

### 13.1 Current branch and source reconciliation

- Active branch: `phase-2-engine-map`; audited head at the start of this pass: `7783443cfb72cbb8d4ee4c56502791e003bb9c5d`.
- The tracked `lib/` tree contains 19 Dart source files. The full source inventory was re-fetched and the document construction, deserialization, page/question mutation, database read/write/delete, import, restore and export references were reconciled.
- The observed persistence callers remain the editor save path, new-document creation, backup restore and legacy import. Generic PDF import and embedded editable-PDF project import update editor state and then use the editor save path. The database exposes `all()`, `save()` and `delete()`; no production caller of whole-document `delete(id)` was found in the inspected `lib/` tree.
- No production Document Core validator/acceptance service or shared accept/reject call was identified in the inspected production source. This confirms the existing L1 blocker; it does not create a new implementation requirement or authorize a fix.
- The lifecycle inventory and bounded operation classifications already recorded in the working audit §§39–40 cover these routes. No new route finding requiring a change to the approved roadmap map was identified in this pass.

### 13.2 Requirement authority correction

The earlier v1.1 statement in §3 is superseded. The controlling baseline is the owner-approved v1.2 source pointer, with the project-wide authority hierarchy approved in the working audit §46. Preserve the exact status matrix, including **REQ-DATA-006 — APPROVED / PLANNED**. The v1.1 file in the active build repository remains an earlier snapshot; the historical repository remains read-only and no v1.2 snapshot is copied into the active repository.

### 13.3 Four evidence questions

1. **What does the code actually establish?** A generic serializable document model, SQLite persistence, editor-local page/question mutations, legacy/PDF/backup import and restore paths, and PDF export paths. The inspected mutation/save routes do not demonstrate a common Core acceptance boundary.
2. **What do authored tests cover?** Model/map serialization, selected page/element fields, SQLite CRUD/reopen, synthetic legacy-shaped model fixtures, and PDF export attachment/asset packaging. Test source existence is not a passing result; PoC tests remain separate from production implementation.
3. **What was actually executed, and what is the evidence?** Nothing was executed in this pass. No tests, CI, builds, APK, migrations, restore operations or device checks were run. Existing historical CI references retain only their previously documented commit/step scope.
4. **What remains unproven?** Canonical Core admission and invariant enforcement; complete accepted-state lifecycle integration; authentic historical compatibility under REQ-DATA-005; and the separately owned E1–E7/shared-system integration and user/platform acceptance evidence.

### 13.4 Disposition

This pass reconciles the functional-audit summary with the later working-audit findings and corrects the controlling requirements source/status reference. It does **not** close Document Core, promote proposed requirements, certify historical compatibility, or authorize implementation.

**Status unchanged:** L1 — **NOT MET**; L2 — **NOT MET**; L3 — **NOT ASSESSABLE AS APPROVED SCOPE**. Document Core remains **OPEN**. The next step remains consolidation/review of the current map and outstanding owner/evidence gates; do not transition to Command & History until Document Core is formally closed and accepted by the owner.

**Change boundary:** documentation only. No application code, schema, tests, CI, APK, migration, backup/restore, runtime behavior or device state was changed or executed.


## 14. Evidence traceability companion register — cross-document alignment (2026-11-30)

The companion `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` consolidates the C-L2-A…E evidence ownership, source/provenance expectations, evidence-state vocabulary, owner acceptance authority, cross-owner dependencies and closure decision rule. Read it together with this functional audit; it does not replace this audit's production-source findings, test inventory, or L1/L2/L3 disposition.

**Authority boundary:** the companion register does not approve C-L2-A…E, promote requirements, approve technical contracts, authorize implementation or execution, or change the current Document Core status. The controlling v1.2 requirement statuses and the approved E6/E7 boundaries remain unchanged.

**Current disposition remains:** Document Core **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**. C-L2-A…E owner disposition remains pending.

**Change boundary:** documentation-only cross-reference. No production source, tests, CI, build, migration, runtime behavior or device state was changed or executed.


## 15. Project-owner approval of the C-L2-A…E scope boundary — 2026-11-30

The project owner explicitly selected **APPROVE — SCOPE BOUNDARY ONLY** for the five-gate C-L2-A…E decomposition, as recorded in the Owner Decision Brief §13 and the Evidence & Approval Traceability Register §14.

This approval makes the five-gate decomposition the approved Document Core L2 roadmap/scope boundary, subject to the ownership splits and cross-system accounting already recorded in the controlling documents. It does not change the production-source findings, authored-test classification, evidence sufficiency conclusions, or closure criteria in this functional audit.

**Current disposition:**
- C-L2-A…E: **APPROVED — SCOPE BOUNDARY ONLY**; each gate remains OPEN pending its own evidence.
- Document Core: **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- E6/E7 approved boundaries and v1.2 requirement statuses remain unchanged.
- No transition to Command & History is permitted before formal Document Core closure and owner acceptance.

No technical contract, implementation, test execution, CI/build, migration, backup/restore, runtime/device or PDF/print acceptance is authorized by this scope decision. Separate explicit authorization is required.

**Supersession:** Earlier statements in this functional audit that owner disposition remains pending are superseded only for the scope-decision status. All evidence and closure findings remain unchanged.

**Change boundary:** documentation/governance update only; no implementation or execution performed or authorized.

## 16. Evidence fulfillment plan — companion register reference (2026-11-30)

The gate-by-gate evidence fulfillment plan is maintained in PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md §15. It translates the approved C-L2-A…E boundary into owner-attributed evidence requirements, provenance and revision controls, outstanding proof, acceptance conditions and a dependency-aware review sequence.

This is a navigation/authority cross-reference only. The functional audit's source inventory, authored-test classification, and L1/L2/L3 findings remain unchanged. The plan does not establish that missing evidence has been acquired, executed or accepted.

**Current disposition:** C-L2-A…E are **APPROVED — SCOPE BOUNDARY ONLY**, all remain **OPEN**; Document Core remains **OPEN** (L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**). No technical contract, implementation or verification is authorized; no transition to Command & History.

**Change boundary:** documentation-only cross-reference.


## 17. Owner-approved admission authority architecture — 2026-11-30

The project owner approved **DC-ADM-001**. The target architecture assigns Document Core the single final candidate admission decision, while E1–E7 retain their domain-specific validation ownership. Persistence is the durable storage authority and must verify that the exact immutable/versioned candidate being committed is covered by a valid Core decision. A candidate mutation invalidates the prior admission; commit-time identity/revision/fingerprint verification and concurrency-safe transaction semantics are required to prevent TOCTOU races.

This decision responds to the previously identified direct-save/multi-producer gap as an approved target principle; it is **not evidence that the current production repository already implements the authority or that any producer path has been integrated**. The four required paths remain new-document creation, editor mutation/save, Legacy Import and Backup Restore, with further paths subject to repository-wide trace.

See [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md) for the binding decision and proof obligations.

**Disposition unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN. Detailed contract, implementation and verification remain unauthorized; no transition to Command & History.

**Change boundary:** documentation/governance only. No code, schema, tests, CI, build, migration or runtime behavior changed or executed.

 
## 18. Document Admission Contract proposal — 2026-11-30

[DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md) defines proposed contract **DAC-DC-001 v0.1** as a design companion to the approved principle DC-ADM-001. It separates final Core admission (ACCEPTED/REJECTED) from an operational BLOCKED evaluation that has no receipt and cannot be persisted. It specifies snapshot identity/fingerprint obligations, owner-validator boundaries, Persistence receipt verification and concurrency requirements, structured failure categories, the four producer flows, and 26 future evidence cases.

The source paths inspected for this design show direct persistence calls from the editor (`exam_editor_page.dart:97–105`), Legacy Import (`legacy_import_service.dart:177–189`), and Backup Restore (`backup_service.dart:58–107`), while `ExamDatabase.save` accepts a raw `ExamDocument` (`exam_database.dart:47–50`). These are concrete bypass paths in the inspected code. The complete repository-wide mutation/write graph, including new-document creation, remains to be established.

The proposal preserves E6 ownership of AssetId/asset references/lifecycle and E7 ownership of question semantics/order/positions. It does not claim those owner validators are already implemented or integrated. Backup asset staging and compensation remains open with E6.

**Approval boundary:** DAC-DC-001 is proposed, not approved. No implementation/API/schema choice, test execution, CI, build, migration, or runtime acceptance is authorized. The audit disposition remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain scope-boundary approvals only and OPEN.
