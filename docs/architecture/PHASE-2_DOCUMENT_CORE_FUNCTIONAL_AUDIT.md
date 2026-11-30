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

The controlling source is \`docs/requirements/REQUIREMENTS_SPEC.md\` (version 1.1 on this branch).

| Requirement | Current approval marker | Requirement summary | Audit treatment |
|---|---|---|---|
| REQ-DATA-001 | PROPOSED | Central document model independent of PDF and screen presentation | Audit current code against the proposal; do not describe it as owner-approved. |
| REQ-DATA-002 | PROPOSED | Document/Page/Question/Element/Asset/Style/Template/Font entities and relationships | Audit coverage and ownership; final entity set/relations remain unapproved. |
| REQ-DATA-003 | PROPOSED | Stable IDs for document, page, question and element; reorder preserves identity/relationships | Audit current identity coverage; do not freeze IDs or migration shape before E1/E6/E7 contracts. |
| REQ-DATA-004 | PROPOSED | Persisted font, size, color, alignment, direction, spacing, element geometry, image and math properties | Audit current serialized fields; specialized semantics remain engine-owned. |
| REQ-DATA-005 | APPROVED + VERIFY | Preserve ability to read old SQLite/document_json records; verify actual legacy schema before choosing migration | Mandatory compatibility gate; evidence must cover actual historical data/schema, not only synthetic fixtures. |
| REQ-LEGACY-001 | APPROVED | Do not remove legacy functions without explicit approval | Applies to Core migration and representation changes. |
| REQ-LEGACY-002 | APPROVED | Trace legacy function, new implementation, owning file/module, proof test and compatibility status | Requires a real legacy-to-new trace, not only a model round-trip. |
| REQ-LEGACY-003 | PROPOSED | Gradual migration while preserving originals and data integrity | Audit as proposed; no destructive migration may be inferred. |
| REQ-LEGACY-004 | APPROVED | No regression/removal of old functionality without explicit approval | Mandatory non-regression constraint. |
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
| E6 — Assets | Stable asset ID/reference, resolution and ownership/lifecycle contract | Current path-based representation and document-reference checks | Asset-reference validation cannot be finalized. |
| E7 — Exam & Question | Logical question identity and fragment/relationship contract | Existing element IDs and fragment metadata | Question relationship invariants cannot be finalized. |
| Command & History | Responsibility boundary and Core acceptance hand-off | Current direct-write bypasses and required acceptance boundary | Final command-to-acceptance integration cannot be closed. |
| Persistence | Accepted-state input contract, migration and failure/recovery semantics | Core serialization responsibility and direct current write paths | Durable accepted-state lifecycle cannot be claimed. |
| E2–E5 | Typed-content envelopes and engine-owned validators | Core's adapter/extension boundary | Complete acceptance of specialized content cannot be claimed until integrated. |

These are dependency records only. This audit does not perform a joint audit of those systems and does not change their independent order.

## 10. Open questions requiring explicit resolution

1. Which of REQ-DATA-001–004 should be promoted to approved requirements, and what exact scope is approved?
2. What is the approved canonical entity set: are Template and Font first-class persisted entities, or references/metadata owned by separate services?
3. What are the approved identity guarantees for Page, logical Question, Element, Style and Asset, including copy/duplicate/import semantics?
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
