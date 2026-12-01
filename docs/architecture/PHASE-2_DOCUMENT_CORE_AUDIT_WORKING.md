# Phase 2 — Document Core Isolated Functional Audit (Working Document)

**Branch:** `phase-2-engine-map`  
**Status:** OPEN — isolated audit in progress  
**Role:** Active, focused working ledger for Document Core; maintained as a companion record alongside the functional audit, owner decision brief and evidence traceability register.  
**Authority:** The comprehensive seven-engine register remains the controlling cross-engine audit record. This file is the detailed Document Core working ledger and is not a temporary artifact scheduled for deletion.  
**Audit boundary:** Static repository inspection and specification analysis. No application code is changed by this audit. No tests, CI workflows, APK builds, or physical-device checks are run unless separately authorized.

> This working document is newly established for the current audit. Earlier standalone Document Core documents and roadmap/audit snapshots are not used as controlling inputs in this work.

---

## 1. Audit objective and rules

The purpose is to determine whether the current production repository provides a coherent Document Core that owns canonical document state and acts as the single final acceptance authority for all document mutations.

The audit must establish, from the current branch:

1. The Core domain boundary and explicit non-responsibilities.
2. The owner-approved requirements versus proposed or unresolved requirements.
3. Level 1, Level 2 and Level 3 capabilities, without confusing maturity classification with implementation order.
4. Every production construction, deserialization, mutation, validation, save, restore, import and deletion path that can affect document state.
5. Whether every mutation passes through one canonical acceptance boundary.
6. Schema/version behavior, migration compatibility and legacy preservation.
7. Evidence quality: specified, authored, executed, CI-verified, manually verified, or verified on a physical device.
8. Cross-system contracts and unresolved owner decisions.
9. Explicit closure criteria and a defensible audit disposition.

### 1.1 Owner-approved governing objective and stopping rule — 2026-11-30

**Controlling objective:** This audit exists to define, with sufficient precision, what must be implemented in Document Core and how that work depends on the other shared systems and E1–E7, so the project owner can establish a correct, level-based execution order. It is not an exercise in maximizing audit depth, accumulating evidence requests, or proving production acceptance before an implementation plan can be formed.

**Required output — execution-definition readiness:** Document Core review is sufficient when every material implementation item needed for planning can be stated with:
1. Its authoritative requirement or owner-decision source, approval status and L1/L2/L3 placement.
2. The required behavior, invariant, data/identity contract or externally visible hand-off.
3. Its single accountable owner and the systems/engines that consume or depend on it.
4. The current production gap, stated only to the extent supported by inspected evidence.
5. Its prerequisite dependencies and whether it can proceed independently or in parallel.
6. The implementation boundary and the acceptance tests/evidence that will be required when the work is executed.
7. Any unresolved owner decision that materially changes scope, ownership, contract, dependency, sequencing or acceptance.

**Mandatory stop rule:** Once the above information is sufficiently complete to produce a reliable Document Core implementation breakdown and dependency map, stop Document Core audit expansion and move to the next shared system. Do not open another audit round, sub-audit, evidence campaign or deeper source investigation merely to increase completeness or confidence.

**Materiality test for further investigation:** Continue investigating an open item only if resolving it could change at least one of: (a) what must be implemented; (b) which level it belongs to; (c) who owns it; (d) a contract/interface or invariant; (e) a prerequisite/dependency or parallelization decision; or (f) the required acceptance method. Otherwise, record the uncertainty, its bounded impact and its owner, then defer it to implementation design or the appropriate later verification gate.

**Explicit non-blockers for execution-definition readiness:** A missing executed test, CI result, APK, physical-device check, PDF/print run, runtime observation, authentic historical database sample, owner evidence response or final production-acceptance proof does not by itself prevent this audit from reaching execution-definition readiness. Such evidence remains necessary at the relevant implementation/verification/acceptance gate if applicable. It blocks planning only when its absence prevents a reliable decision about scope, compatibility behavior, ownership, contract, dependency, sequence or acceptance criteria.

**38-family / 44-criterion discrepancy:** Investigate the discrepancy only to the extent necessary to establish a reliable requirement-to-contract-to-owner crosswalk. Do not continue searching for the historical source of the number 38 if the 44 approved/audit criteria can be mapped accurately enough to define implementation scope and dependencies. If the discrepancy remains immaterial or unrecoverable, record it as a bounded traceability limitation; do not let it create an open-ended audit branch.

**Status distinction:** “AUDIT SUFFICIENT FOR EXECUTION PLANNING” is not “Document Core CLOSED,” does not mean L1 or L2 is met, does not certify implementation, and does not authorize implementation. Existing technical statuses and proof obligations remain unchanged unless separately evidenced and accepted. The purpose of this stopping rule is to finish the definition needed for prioritization, then continue the same bounded audit method across the other four shared systems.

This owner-approved rule governs all remaining Document Core audit work and takes precedence over any earlier wording that could be read as requiring exhaustive evidence closure before execution planning. It does not create a ninth closure round or reopen the completed Round 8 technical closure assessment.

### Evidence discipline

- A source file proves only what is present in that source path.
- A test file proves that a test is authored, not that it passed.
- A PoC is not production implementation.
- A database schema migration is not automatically a document-schema migration.
- Serialization round-trip is not proof of domain validity or migration correctness.
- Absence claims are scoped to the files and paths actually inspected; they become repository-wide findings only after the complete source tree and relevant call sites are searched.
- Proposed requirements must never be represented as owner-approved decisions.
- No implementation, schema migration, refactor, or feature work is authorized by this audit document.

---

## 2. Document Core responsibility boundary

### 2.1 Core owns

- Canonical document identity and document metadata.
- Canonical page collection and stable page identity.
- Document-level references to owner-issued domain identities and typed payload envelopes, without minting or redefining those identities.
- Document-wide invariants and cross-page/reference integrity across Core-owned structure and externally owned references.
- Stable identity for Core-owned objects only (Document and Page); validate, but do not own, E1–E7 identities and semantic relationships.
- The single final validation/acceptance boundary for document mutations.
- Compatibility interpretation and document-schema migration hand-off.
- Accepted immutable or safely isolated document snapshots handed to Command & History and Persistence.
- Explicit rejection/error reporting for invalid document states.

### 2.2 Core does not own

- Pointer, gesture, camera, selection-overlay or viewport behavior (E1).
- Text shaping, editing widgets, caret/IME or text measurement implementation (E2).
- Mathematical, chemical or geometric domain authoring semantics (E3–E5).
- Asset file import, registry, physical storage and asset lifecycle (E6); Core owns only stable references and document-level reference integrity.
- Question authoring UI, grading policy UI or numbering presentation (E7); Core owns canonical logical identity/relationships and accepted serialized state for these domains.
- Command dispatch, undo/redo or mutation history (Command & History).
- Durable database transactions and recovery implementation (Persistence).
- Pagination/reflow algorithms (Page Flow).
- PDF rendering, raster/vector output, printing or printer hand-off (PDF & Print).

### 2.3 Authority rule

All sources of document mutation—editor interactions, new-document creation, import, restore, reflow, domain-engine output and future automated operations—must ultimately submit a candidate state to the same Core acceptance boundary. A direct database save or successful serialization must not bypass or substitute for Core acceptance.

---

## 3. Requirement and decision register

The following is the initial extraction from the comprehensive audit register and current source evidence. It is not a claim that every underlying requirement has been fully revalidated.

| ID / subject | Current classification | Audit treatment |
|---|---|---|
| REQ-DATA-001 | PROPOSED | Do not treat as approved until owner decision is found in the controlling register |
| REQ-DATA-002 | PROPOSED | Same |
| REQ-DATA-003 | PROPOSED | Same |
| REQ-DATA-004 | PROPOSED | Same |
| REQ-DATA-005 | APPROVED + VERIFY | Preserve approval; verify compatibility against actual legacy data/schema |
| REQ-DATA-006 | APPROVED – PLANNED | Preserve the approved grade-persistence requirement; trace stable question ownership, reorder safety and reliable totals; no implementation is implied |
| REQ-LEGACY-001 | APPROVED | Preserve and trace to implementation/evidence |
| REQ-LEGACY-002 | APPROVED | Preserve and trace to implementation/evidence |
| REQ-LEGACY-003 | PROPOSED | Not an active mandatory requirement until approved |
| REQ-LEGACY-004 | APPROVED | Preserve and trace to implementation/evidence |
| NFR-003 / NFR-004 / NFR-006 | Related non-functional requirements | Map each to Core invariants and acceptance evidence |

### 3.1 Requirements requiring explicit traceability

- Unique, stable document/page/element/logical-domain identities and uniqueness scope.
- Typed content representation and schema evolution.
- Page coordinate frame, unit, origin, axes, precision and bounds contract.
- Finite and valid geometry; valid dimensions; cross-page constraints.
- Referential integrity for assets, question fragments, parent/child objects and domain payloads.
- Document-wide validation and deterministic rejection behavior.
- Legacy read compatibility and non-destructive migration.
- Single acceptance authority and immutable/isolated accepted snapshots.
- Safe hand-off to Command & History and Persistence.
- Recovery behavior when document data and referenced assets are incomplete or inconsistent.

### 3.2 Approval gate

For every requirement marked APPROVED, the audit must cite its authoritative requirement source or a later explicit owner decision. The comprehensive register is the controlling audit/traceability record, but its classification alone cannot create, revoke or promote product approval. A later register entry supersedes an earlier requirement status only when it records an explicit owner decision, its exact scope, date and source/provenance. A later engine-specific approval changes only the scope it explicitly covers. If no such superseding approval is recorded, preserve the per-requirement state in the latest owner-approved requirements specification.

---

## 4. Three-level capability model

The levels describe functional completeness, not implementation sequence. Classification below is an audit framework; it does not authorize implementation.

### Level 1 — Minimum canonical authority

Required capabilities:
- Canonical document/page/element envelope with stable identity.
- Explicit schema version semantics.
- A single Core validation/acceptance entry point.
- Minimum invariant validation: required fields, identity uniqueness, finite geometry, positive dimensions, valid references and valid page membership.
- Typed or safely discriminated content boundary sufficient to prevent ambiguous payload interpretation.
- Deterministic serialization/deserialization and rejection behavior.
- Legacy input compatibility without silent data loss or coordinate reinterpretation.
- Accepted-state hand-off contract to Persistence and Command & History.

**Exit evidence:** every production mutation source is traced through the same acceptance boundary; required invariants have authored and executed tests; legacy compatibility is backed by representative data.

### Level 2 — Complete foundational Core

Required capabilities:
- Complete typed domain envelopes and stable relationships across E1–E7.
- Stable logical question/part identity independent of page, list order, visual fragment or numbering.
- Stable page identity and fragment-to-logical-object links.
- Cross-page and cross-domain integrity checks.
- Explicit schema migration adapters and version compatibility policy.
- Asset reference validation and restore-integrity contract.
- Defensive snapshot/immutability guarantees.
- Atomic acceptance hand-off semantics, with clear coordination boundaries to Persistence and Command & History.
- Full regression coverage for import, restore, reflow, reorder, save/reopen and migration.

**Exit evidence:** approved domain contracts, migration fixtures from authentic legacy sources, executed integration suites and verified recovery behavior.

### Level 3 — Advanced / future capability

Candidate capabilities may include advanced schema evolution tooling, richer semantic graph validation, incremental validation, large-document optimization, advanced collaborative or external interchange capabilities. These are not release requirements unless separately approved.

**Status:** L3 scope and acceptance criteria are not closed by this initial audit.

---
## 5. Current production model — first-pass source findings### 5.1 `lib/models/exam_document.dart`
The current production model contains:
- `ExamDocument`: id, title, subject, createdAt, schemaVersion (default 1), grade, pages and sheetSettings.
- `ExamPage`: width, height, isImportedPdf and elements; no page ID is present in the model.
- `ExamElement`: id, type, x/y/width/height, string content, basic font flags/alignment, side labels, optional questionGroupId, segmentIndex and segmentCount.
- `ExamSheetSettings`: exam heading/labels, metadata, logo path and watermark settings.

Observed limitations in this file:
- The model is serializable but does not itself establish a Core acceptance authority.
- `ExamElement.type` and `content` remain generic rather than a typed domain payload hierarchy.
- No page identity is represented.
- The element model does not encode complete typed Question, Asset, Style, Template or Font entities.
- `fromMap` does not dispatch through a document-schema migration chain.
- `ExamPage.fromMap` supplies defaults (595 × 842) for missing dimensions; this is fallback deserialization behavior, not evidence of a versioned migration adapter.
- `ExamElement.fromMap` casts required identity/type/geometry fields and may throw for missing or incompatible values.
- No document-wide validation is visible here for duplicate IDs, empty IDs, finite geometry, positive dimensions, page bounds, supported type discriminators, segment consistency or reference integrity.
- The model comment describes logical A4 points, while the default 595 × 842 values and legacy/custom page fixtures require a separately approved unit/precision compatibility contract.
- `questionGroupId` and segment metadata provide partial fragment grouping, not a complete canonical logical-question model.
- No defensive deep-copy or immutable accepted-snapshot guarantee is established by this model.

**Classification:** basic generic serializable model — partially present; canonical Core authority — not evidenced in this file.

### 5.2 `lib/data/exam_database.dart`

Observed:
- SQLite database file `professional_exam_editor_v1.db`.
- SQLite schema version is 2.
- Upgrade from database version 1 to 2 adds a `grade` column.
- `save(ExamDocument)` serializes with `toMap()` and inserts using `ConflictAlgorithm.replace`.
- `all()` queries rows and maps them through `ExamDocument.fromMap`.
- `delete(id)` directly deletes by document ID.

The database version and `ExamDocument.schemaVersion` are separate version concepts in the current code. The database migration shown is a table-column migration; it does not establish a document JSON migration chain.

### 5.3 Direct document lifecycle paths observed in the first pass

| Path | Source / method | Observed behavior | Core acceptance evidenced? |
|---|---|---|---|
| Editor save | `lib/features/editor/exam_editor_page.dart` — `_document()`, `_save()` | Rebuilds an `ExamDocument` from widget metadata and local `_pages` / `_sheetSettings`, then calls database save | No |
| New document | `lib/features/exams/exam_home_page.dart` — `_create()` | Constructs a new `ExamDocument`, saves directly, then opens editor | No |
| Open/list | `ExamHomePage._reload()` and `ExamDatabase.all()` | Loads rows and deserializes to documents | No post-load Core validation evidenced |
| Legacy import | `lib/data/legacy_import_service.dart` | Converts legacy inputs to document model and saves to database | No shared Core acceptance evidenced in first-pass inspection |
| Backup export | `lib/data/backup_service.dart` — `exportBackup()` | Loads documents, serializes and embeds image/PDF assets into portable backup payload | Export reads persisted model; not an acceptance path |
| Backup restore | `lib/data/backup_service.dart` — `importBackup()` | Decodes backup payload, restores asset files and reconstructs/saves documents | No shared Core acceptance evidenced in first-pass inspection |

**Important limitation:** this is a first-pass list, not yet a complete repository-wide call-site inventory. Pass 2 must search all production source files for constructors, deserializers, raw database operations, clone/reorder/reflow paths and direct writes.

---

## 6. Versioning, migration and legacy compatibility

The current source shows at least two version fields with different scopes:
1. SQLite database version (currently 2, used by `openDatabase`).
2. Document row `schema_version` (default 1, serialized with each document).

The current implementation must not conflate these.

Open audit questions:
- Is `schema_version` a real document schema version or merely a persisted marker?
- Which historical document JSON versions exist in real user databases?
- Are schema-v1 defaults and normalization rules formally specified?
- Does any importer rewrite old values or paths before deserialization?
- How are unknown future versions rejected or preserved?
- Can a failed restore leave partially written asset files or documents?
- Are document and external asset references committed atomically?
- Is rollback defined when any part of import/restore fails?

### Legacy evidence limitation

The repository's `test/fixtures/legacy_documents/README.md` explicitly describes its fixtures as synthetic, source-shaped regression inputs, not copies of production SQLite data. Asset paths are placeholders, and the fixtures do not verify asset existence or importer reconstruction. Therefore these fixtures are useful for model regression but cannot establish authentic legacy compatibility.

Authentic, anonymized legacy database samples or a documented export corpus are required before claiming full legacy migration compatibility.

---

## 7. Tests and evidence inventory — first pass

| Test / evidence | What it covers | Evidence status | Limitation |
|---|---|---|---|
| `test/models/exam_document_test.dart` | Map round-trip, multiple pages/elements, settings defaults, OCR text | Authored; execution not verified in this audit | Does not test Core acceptance or invalid-state rejection |
| `test/exam_document_test.dart` | Imported page fields, basic style, metadata and element fields | Authored; execution not verified | Does not establish complete typed model |
| `test/legacy_document_fixtures_test.dart` | Synthetic v1 defaults, fractional geometry, imported PDF and multipage round-trips | Authored; execution not verified | Synthetic fixtures; not authentic database migration proof |
| `test/fixtures/legacy_documents/README.md` | Documents fixture provenance and limitations | Repository evidence | Explicitly disclaims production database authenticity |
| `test/exam_database_test.dart` | SQLite persistence behavior | Authored; execution not verified | Persistence test, not Core acceptance proof |
| `test/engine_poc/question_model_poc_test.dart` | Experimental typed question model | PoC only | Not production Core; must not be treated as implementation |
| `test/engine_poc/assets_registry_poc_test.dart` | Experimental in-memory asset registry | PoC only | Not durable production asset/Core integration |

No tests were run for this audit. No CI result, physical-device result or PDF/print validation is claimed here.

---

## 8. Dependency and ownership contracts

| External owner | Core hand-off / dependency | Core must not absorb |
|---|---|---|
| E1 — Page & Canvas | Page-space geometry, coordinate frame, page identity and element placement invariants | Camera, viewport and gesture implementation |
| E2 — Text | Typed text payload and text metadata validity | Shaping, caret, IME and measurement engine |
| E3 — Mathematics & Matrix | Typed math payload/version and structural validity | TeX editing/rendering implementation |
| E4 — Geometry | Typed geometry payload and invariant validation hooks | Geometry authoring tools and construction algorithms |
| E5 — Chemistry | Typed chemistry payload and domain validation status/provenance contract | Chemistry authoring and scientific validation implementation |
| E6 — Assets | Stable asset IDs and reference integrity | Asset registry, physical file lifecycle and import pipeline |
| E7 — Exam & Question | Stable logical question/part IDs, parent-child links, grade/number ownership and fragment references | Question UI and numbering presentation |
| Command & History | Candidate mutation input; accepted-state result and rejection details | Undo/redo and command dispatch |
| Persistence | Accepted snapshot and schema/migration metadata | Database transactions/storage/recovery implementation |
| Page Flow | Valid page/fragment graph and acceptance of reflow result | Pagination and reflow algorithm |
| PDF & Print | Canonical accepted document snapshot and resolvable references | PDF rendering and printer hand-off |

These are ownership boundaries for audit purposes. They do not approve new implementation or settle unresolved cross-system contracts.

---

## 9. Required complete trace matrix — to be filled in Pass 2

Every production call site must be inventoried. Each row must record source path, method, operation, state mutation, Core validation/acceptance call, persistence call, and evidence status.

| Lifecycle category | Search targets | Pass 2 status |
|---|---|---|
| Construction | `ExamDocument(`, `ExamPage(`, `ExamElement(` | OPEN — first-pass direct paths recorded in §5 |
| Deserialization | `ExamDocument.fromMap`, `ExamPage.fromMap`, `ExamElement.fromMap`, JSON decode | OPEN |
| Serialization | `toMap()`, `document_json`, backup/project payloads | OPEN |
| Save/write | `ExamDatabase.save`, raw insert/update/replace, direct SQL | OPEN |
| Read/load | `ExamDatabase.all`, document lookup, row mapping | OPEN |
| Import | Legacy import, PDF/project import, other external formats | OPEN |
| Restore | Backup restore, embedded project restore, asset reconstruction | OPEN |
| Mutation | Edit, move, resize, reorder, reflow, delete, duplicate, clone | OPEN |
| Recovery | Partial restore failure, missing assets, malformed document, interrupted writes | OPEN |
| Delete | Document deletion and associated asset cleanup/reference handling | OPEN |

No category may be marked complete based on a search excerpt alone. Search results must be followed to the owning method and full call path.

---

## 10. Initial gap register

| Gap | Initial observation | Severity for Core audit | Closure evidence |
|---|---|---|---|
| G-DC-01 | No single Core acceptance service evidenced in first-pass production paths | Critical | Complete call-site trace plus one enforced acceptance boundary |
| G-DC-02 | Generic `type` + string `content` payload | High | Approved typed payload contract and migration/compatibility plan |
| G-DC-03 | Page identity absent from current model | High | Approved page identity and legacy mapping contract |
| G-DC-04 | No document-wide invariant validator evidenced | Critical | Invariant catalogue, validator and executed negative/positive tests |
| G-DC-05 | Document schema version lacks visible migration dispatch | High | Version policy and executable migration adapters |
| G-DC-06 | DB schema version and document schema version have distinct scopes but unclear coordinated policy | High | Explicit separation and compatibility matrix |
| G-DC-07 | Direct persistence paths may bypass common acceptance | Critical | Every write path traced and routed through approved Core boundary |
| G-DC-08 | Legacy fixtures are synthetic, not authentic production exports | High | Authentic anonymized legacy corpus and migration verification |
| G-DC-09 | Asset paths are embedded in generic content/settings fields | High | Stable asset reference contract and restore-integrity evidence |
| G-DC-10 | Accepted-state immutability/isolation not established | Medium/High | Snapshot semantics and mutation-isolation tests |
Severity is an engineering assessment for audit prioritization, not an owner-approved product priority.
---
## 11. Questions requiring owner decisions or authoritative evidence
1. What is the canonical page coordinate unit and exact compatibility rule for existing 595 × 842 and custom/fractional page sizes?
2. What exact document/page/element identity uniqueness scopes are required?
3. Which of REQ-DATA-001…004 and REQ-LEGACY-003 should be approved, revised or rejected?
4. Which legacy database versions and backup formats must be supported for release one?
5. Can an anonymized authentic legacy database/export be supplied for migration fixtures?
6. What is the required policy for unsupported future document schema versions: reject, read-only open, preserve opaque payload, or another explicit behavior?
7. What is the canonical typed content envelope for E1–E7 and how are versioned payloads upgraded?
8. What is the required behavior when a document references a missing or corrupt asset?
9. Does Core acceptance require a full deep immutable snapshot, copy-on-write semantics, or another enforceable isolation model?

Do not infer answers from current implementation defaults.

---

## 12. Closure checklist

Document Core cannot be declared closed until all applicable items are satisfied:

- [ ] Core responsibility boundary and exclusions are approved and consistent with the comprehensive register.
- [ ] All requirements are classified as owner-approved, proposed, rejected or deferred.
- [ ] L1/L2/L3 capabilities and exit criteria are explicit and approved where required.
- [ ] Complete production construction/deserialization/serialization/read/write/import/restore/mutation/delete call-site inventory is complete.
- [ ] Every mutation source is traced to one Core acceptance authority; bypasses are either eliminated by an approved design or explicitly dispositioned.
- [ ] Canonical document/page/element identity and uniqueness scopes are defined.
- [ ] Coordinate frame, unit, precision and legacy compatibility are resolved.
- [ ] Typed content and cross-engine reference contracts are resolved.
- [ ] Document-wide invariant catalogue and rejection behavior are defined.
- [ ] Database schema version and document schema version are explicitly separated.
- [ ] Versioned migration policy and adapters are specified and implemented as required by the approved scope.
- [ ] Authentic legacy evidence is available for all compatibility claims.
- [ ] Positive, negative, migration, import, restore, reorder/reflow and save/reopen tests are authored and executed.
- [ ] CI evidence is recorded; physical-device/PDF evidence is recorded where relevant.
- [ ] Asset-reference and partial-failure/recovery behavior is dispositioned with the owning systems.
- [ ] All findings are consolidated into the comprehensive register and this temporary file is then deleted only after verification.

**Current result:** OPEN. This first-pass document does not meet the closure checklist and does not claim implementation or runtime acceptance.

---

## 13. Audit round log

### Pass 1 — Baseline and first-pass source inspection

**Date:** 2026-11-30  
**Branch:** `phase-2-engine-map`  
**Scope inspected:** comprehensive audit register, current document model, SQLite service, editor save path, home/new-document path, legacy import path (initial inspection), backup path (initial inspection), and selected document/fixture tests.

**Confirmed in inspected source:**
- A generic serializable `ExamDocument` / `ExamPage` / `ExamElement` model exists.
- The document model defaults `schemaVersion` to 1.
- SQLite database schema version is 2 and its v1→v2 migration adds the `grade` column.
- Editor save and new-document creation directly call `ExamDatabase.instance.save()`.
- The fixture README states that legacy fixtures are synthetic and asset paths are placeholders.
- Existing model tests and PoC tests are source artifacts only; they were not executed during this audit.

**Not yet established:**
- Complete call-site inventory across all production source.
- Complete behavior of every import/restore path.
- All mutations, cloning, reorder, reflow and deletion effects.
- Full compatibility behavior for authentic legacy records.
- Whether any other production validation/acceptance abstraction exists outside the initially inspected paths.

**Actions deliberately not performed:** no application code edits, no test execution, no CI run, no APK build, no migration or data modification.

**Next pass:** exhaustive source-tree search and trace of every construction, deserialization, mutation, save, import, restore and delete path; then inspect the complete database/version lifecycle and reconcile findings against the controlling comprehensive register.


---

## 14. Pass 2 — exhaustive production-source call-site scan (2026-11-30)

**Scope:** All 19 tracked Dart files under `lib/` on `phase-2-engine-map` were fetched and searched for document/page/element constructors and deserializers, database save/read/delete calls, raw exam-table writes, schema-version fields, question grouping/fragment metadata and grade-side fields. This is static source inspection only.

### 14.1 Complete production document lifecycle trace — current scan

| Lifecycle | Exact source path / method | Observed state transition | Core acceptance evidenced? | Persistence |
|---|---|---|---|---|
| New exam construction | `lib/features/exams/exam_home_page.dart` — `_create()` | Constructs a new generic `ExamDocument` | No | Direct `ExamDatabase.instance.save(doc)` |
| PDF import placeholder | `lib/features/exams/exam_home_page.dart` — `_uploadFile()` | Constructs an empty document passed to editor with `startWithPdfImport: true` | No | No immediate save in this method; editor import/save path must be traced |
| Editor candidate construction | `lib/features/editor/exam_editor_page.dart` — `_document()` | Rebuilds document from original metadata plus current title/subject, `_pages` and `_sheetSettings` | No | Consumed by editor `_save()` |
| Editor save | `lib/features/editor/exam_editor_page.dart` — `_save()` | Calls database save with `_document()`; queued saves can recursively run after current save | No | Direct `ExamDatabase.instance.save(...)` |
| Legacy import | `lib/data/legacy_import_service.dart` — `pickAndImport()` | Converts legacy question records into generic elements/pages, creates a document with ID `legacy-$legacyId` | No | Direct database save |
| Backup restore | `lib/data/backup_service.dart` — `importBackup()` | Decodes backup, writes referenced image/PDF/logo bytes to managed directories, rewrites paths, deserializes document | No | Direct database save after file writes |
| Embedded PDF project restore | `lib/features/editor/exam_editor_page.dart` — `_restoreEmbeddedProject()` | Reads embedded project JSON/assets from PDF attachment, writes restored asset files, then returns `ExamDocument.fromMap(documentMap)` | No | Caller hand-off still requires tracing; this method itself returns a candidate |
| Database read | `lib/data/exam_database.dart` — `all()` | Queries rows ordered by `created_at DESC`, maps each row through `ExamDocument.fromMap` | No post-load Core validation evidenced | SQLite read |
| Database write gateway | `lib/data/exam_database.dart` — `save()` | Calls `document.toMap()` and SQLite `insert` with `ConflictAlgorithm.replace` | No; this is a persistence gateway, not semantic acceptance | SQLite insert/replace |
| Database delete API | `lib/data/exam_database.dart` — `delete(id)` | Deletes row by ID | No | SQLite delete; no caller found in the scanned `lib/` files |

### 14.2 Construction and deserialization inventory

**ExamDocument construction sites found:**
- `lib/features/exams/exam_home_page.dart` — `_create()`.
- `lib/features/exams/exam_home_page.dart` — `_uploadFile()`.
- `lib/features/editor/exam_editor_page.dart` — `_document()` (candidate snapshot for save).
- `lib/data/legacy_import_service.dart` — legacy conversion.
- The constructor and factory implementation in `lib/models/exam_document.dart`.

**ExamDocument deserialization sites found:**
- `lib/models/exam_document.dart` — `ExamDocument.fromMap` implementation.
- `lib/data/exam_database.dart` — `all()`.
- `lib/data/backup_service.dart` — backup restore.
- `lib/features/editor/exam_editor_page.dart` — embedded PDF project restore.

**Page/element mutation and construction paths found:**
- `lib/features/editor/exam_editor_page.dart`: generic add, PDF page raster import, PDF background element creation, question logical grouping, question editing/rebuild, page reflow, question deletion, page addition and page replacement.
- `lib/data/legacy_import_service.dart`: legacy question-to-element conversion and page grouping.
- `lib/models/exam_document.dart`: page/element serialization and deserialization.

No separate production typed Document Core model or validator was identified in the scanned `lib/` files. This is a bounded source-tree finding, not proof about generated files or untracked code.

### 14.3 Question identity and grade-side revalidation

The scan found no production symbol named `questionGrades` in the tracked `lib/` files.

The current question representation is still `ExamElement`:
- Logical grouping uses `questionGroupId ?? id`.
- Visual fragments use `segmentIndex` and `segmentCount`.
- `_logicalQuestions()` groups question elements by that group key and orders groups using Y position.
- Fragment order is reconstructed by sorting `segmentIndex`.
- `sideLabelRight` and `sideLabelLeft` are stored as strings on each visual element and serialized in the generic element map.

**New-question path revalidation:** `_add('question')` first inserts a blank question element into the current page through `_setElements()`, then calls `_edit(element)`. The normal `_edit()` path therefore finds that question in `_logicalQuestions()` and replaces the matching group while copying both `result.sideLabelRight` and `result.sideLabelLeft`. The separate fallback branch used when no matching group is found does not copy those side labels. Based on the traced normal add flow, the earlier suspected creation-time loss is **not confirmed for the ordinary UI path**. The fallback branch remains a defensive-path question for further review; no defect should be declared without a reachable scenario or test.

**Reorder/grade ownership:** this scan did not find a separate `questionGrades` map. The side labels travel on the generic `ExamElement` objects through the observed logical-question reconstruction and segment rebuild paths. This reduces support for the earlier index-map hypothesis but does not prove canonical mark ownership: side-label semantics are not typed, there is no independent logical Question entity, and the behavior across every page/reflow/import/legacy scenario still requires a full path trace and tests.

### 14.4 Persistence and versioning findings

- The only production SQLite table write found in the scanned `lib/` tree is `ExamDatabase.save()`, implemented with `insert(... ConflictAlgorithm.replace)`.
- Direct callers found: editor `_save()`, home `_create()`, legacy import, and backup restore.
- `ExamDatabase.delete()` exists but no production caller was found in the scanned `lib/` files.
- `ExamDatabase.all()` is the only document-list read found in the scan; it deserializes without a separate Core validation call.
- Database schema version is 2. Its visible upgrade from version 1 adds only the `grade` column.
- Document `schemaVersion` defaults to 1 and is copied unchanged by editor `_document()`; `toMap()` writes it to the row-level `schema_version` column.
- `document_json` contains pages and sheet settings, but no nested document-schema envelope/version dispatch was found in the model.
- These are separate version scopes. The current source does not demonstrate a coordinated document JSON migration chain.

### 14.5 Restore atomicity observation

Backup restore writes extracted image/PDF/logo files before it calls `ExamDocument.fromMap` and `ExamDatabase.save`. The inspected method has no encompassing transaction or compensating cleanup for already-written files if a later asset decode, document deserialization or database save fails. This creates a source-level partial-restore/orphan-file risk. It is not a runtime-confirmed failure; execution and recovery behavior remain untested.

Embedded PDF project restore also writes asset files before returning the reconstructed document. The caller path and failure cleanup must be traced in the next pass.

### 14.6 Pass 2 disposition
**Confirmed:**
- The production model remains generic and serialization-oriented.
- Direct document writes are concentrated behind `ExamDatabase.save()`, but multiple caller paths invoke that persistence method without a Core acceptance step.- Backup restore and legacy import are independent document ingestion paths.
- The database and document version fields have different scopes; no document JSON migration dispatch is visible in the inspected model.
- The ordinary new-question UI flow appears to preserve both side labels through the matching logical-group branch; the earlier possible mark-loss defect is not confirmed by this source trace.- No production `questionGrades` symbol was found in the scanned `lib/` files.

**Still open:**- Embedded PDF restore caller and subsequent state/save behavior.
- Full import failure cleanup and backup restore idempotence.
- Exact semantics of side labels versus the approved integer-only grading model.
- Whether question grouping/fragment IDs remain stable through every page/reflow/legacy path.
- Full scan of test sources and exact test-to-production traceability.
- Whether any non-Dart/generated platform code writes or mutates document records.
- Authentic legacy DB compatibility and migration behavior.

**Next pass:** trace the complete embedded-PDF caller path and all editor mutation routes, inspect every test source for actual Core invariants versus serialization-only checks, and reconcile the current findings into the concise §14.1 summary of the comprehensive register. No application code or tests were changed or executed.


### 14.7 Embedded PDF project restore — caller trace completed

The caller is `_importPdf()` in the same editor file:
1. Copies the selected source PDF into the app-owned `ImportedPdf/Originals` directory.
2. Calls `_restoreEmbeddedProject(pdfBytes)` before generic PDF extraction.
3. If an embedded project is found, rejects projects over three pages.
4. Copies restored pages/title/subject/sheet settings into editor-local state with `setState`.
5. Marks the editor dirty and calls `_save(quiet: true)`.
6. Returns without running generic text/image extraction.

If no embedded project is found, the generic PDF importer extracts text, renders page backgrounds, constructs `ExamPage` / `ExamElement` objects, installs them into editor state, and calls `_save(quiet: true)`.

**Core finding:** both branches mutate editor-local document state and then use the existing direct persistence path. Neither branch invokes a shared Core validator/acceptance method in the inspected call path. The embedded restore writes files into a unique `RestoredAssets/<uuid>` directory before the document is installed/saved. No cleanup of that directory on later failure is visible in the inspected method/caller. This remains a source-level risk, not a runtime-confirmed defect.

### 14.8 Test-source scan — all tracked Dart tests

All 20 tracked Dart test files under `test/` were fetched and searched for document constructors/deserializers, database writes, page/element constructors, question grade-side fields and schema-version references.

**Relevant authored tests found:**
- `test/models/exam_document_test.dart`: model map round-trip, multi-page content, legacy default sheet settings and OCR text round-trip.
- `test/exam_document_test.dart`: imported-page/model fields, question side labels, segment/group metadata and other document fields.
- `test/legacy_document_fixtures_test.dart`: synthetic schema-v1 defaults, fractional page/element geometry, imported PDF page(s), repeated map round-trips and row save/reopen at the model-map level.
- `test/exam_database_test.dart`: SQLite create/save/read/close/reopen/replace/delete lifecycle against an FFI database. It creates a fresh database for the test; it does not demonstrate migration from an authentic historical v1 database or Core validation.
- `test/exam_pdf_export_integration_test.dart`: PDF export-service output, multi-page bounds/attachment, embedded project JSON and asset bytes; it reconstructs the document directly from the attachment payload. It does not invoke the editor's private `_restoreEmbeddedProject()` caller path or prove restore cleanup.
- `test/widget_test.dart`: editor/widget behavior with constructed document fixtures; not a document-wide acceptance validator.

**Search result:** no test source contains a call to a Core acceptance/validation service because no such production API was identified in the scanned `lib/` files. The only explicit `questionGrades` string found in the production scan was absent; the test scan also found no `questionGrades` reference. Side-label serialization assertions exist, but they do not prove integer-grade semantics, canonical grade ownership or reorder integrity.

Other tests under `test/engine_poc/` are isolated PoC tests for assets, canvas, geometry, math, question model and RTL text. They are not integrated Document Core acceptance tests. The question-model PoC's `schema_version` field does not make it the production document schema.

**Evidence status:** all of the above tests are authored repository files. None was executed during this audit. No pass/fail claim is made.

### 14.9 Pass 2 consolidated disposition

The source scan now covers all 19 production Dart files and all 20 Dart test files tracked in the branch tree.

**Current confirmed picture:**
- Production has a generic document model and a SQLite persistence service.
- All discovered document writes route through `ExamDatabase.save()`, but multiple independent callers bypass any observed Core acceptance boundary.
- Editor add/edit/delete/reflow, PDF import, embedded project restore, legacy import and backup restore each construct or mutate document candidates through their own paths.
- The regular question creation path preserves both side labels through the normal matching-group branch; no creation-time loss defect is confirmed.
- Question grouping and fragments are generic element metadata, not a dedicated typed logical-question entity.
- Backup and embedded-PDF restore write asset files before final document save; cleanup/atomicity is not established.
- Tests cover serialization and persistence basics but not a canonical validator, complete invariant set, authentic schema migration, or all ingestion/recovery paths.

**Audit disposition remains OPEN.** The next required work is requirement-level invariant definition and full traceability of editor mutation paths, then an explicit owner decision on unresolved contracts. No code changes, test execution, CI run or APK build occurred.


---

## 15. External hand-off incorporated — grade investigation (2026-11-30)

**Source document supplied for this audit:** `docs/grades-investigation-document-core-handoff.md` on repository branch `main` (blob SHA `c9d6c73ddd48a5582e2d213f0418beb00c988f45`). This is a hand-off record, not an implementation authorization. Its own limitation statement says the source path had not been rechecked against the reference branch when the hand-off was written.

### 15.1 Problem A — loss of `sideLabelLeft` when creating a question

The hand-off identifies `_edit()`'s `if (!inserted)` fallback as the loss point: it builds the replacement `ExamElement` without copying `result.sideLabelLeft`.

**Cross-branch source comparison:**

| Source behavior | `main` | `phase-2-engine-map` |
|---|---|---|
| `_add('question')` | Does not insert/persist an empty placeholder; calls `_edit(element)` directly | Inserts a blank question with `_setElements()` before calling `_edit(element)` |
| `_logicalQuestions()` | Delegates to `QuestionSidePanelsPainter.logicalQuestions(questions)` | Groups page elements by `questionGroupId ?? id` and returns one logical element per group |
| `_edit()` normal insertion | For a newly created question, the question is not yet in `_pages`; `allGroups` therefore does not contain its ID and `inserted` remains false | The placeholder has already been inserted into `_pages`; the logical group normally matches and `inserted` becomes true |
| `!inserted` fallback | Omits `sideLabelLeft: result.sideLabelLeft` | Omits both `sideLabelRight` and `sideLabelLeft` |
| Editor side-label contract | The inspected `main` editor passes/returns the left-side label only | The inspected phase-2 branch passes/returns both left and right side labels |

**Disposition:**
- On `main`, the hand-off's code-path explanation is directly supported by the current source: new-question creation calls `_edit()` without pre-inserting the question; the new question therefore follows the `!inserted` branch, which omits the left-side value returned by the editor. This confirms a source-level defect in that branch. The hand-off's reported UI symptom is recorded as investigation evidence, not independently reproduced in this audit.
- On `phase-2-engine-map`, the ordinary `_add('question')` flow first inserts a placeholder, so the normal path reaches the matching-group branch and copies both returned side labels. The `!inserted` fallback still omits both fields and remains a latent loss path if reached by another caller/state transition. The hand-off's exact main-branch symptom must not be represented as proven behavior on this active audit branch.
- This distinction corrects the earlier broad conclusion: the prior phase-2 trace did not inspect the `main` implementation and therefore could not invalidate the hand-off's finding for `main`.

No fix was made. This defect is now part of the Core lifecycle/acceptance audit and must be handled only after the Core contract and implementation plan are approved.

### 15.2 Problem B — positional grade ownership versus stable question identity

The hand-off raises an architectural risk: marks or grade associations tied to question order/index can become misaligned when questions are reordered or reflowed across pages.

**What current source establishes:**
- In the inspected phase-2 production source, logical grouping uses `questionGroupId ?? id`; visual fragments carry `segmentIndex` and `segmentCount`.
- The editor reconstructs logical groups and reflows them in reading order across pages.
- No production `questionGrades` symbol was found in the scanned phase-2 `lib/` or `test/` trees.
- The current phase-2 model still stores side labels on visual `ExamElement` records; it does not provide a separate canonical `Question` entity or an independently typed mark ownership record.
- The inspected main branch has a different side-panel/numbering implementation, so its grade/number behavior must not be inferred from the phase-2 implementation.

**Still unproven / unresolved:**
- Whether a positional `questionGrades` data structure exists in historical data, another branch, an older implementation, or external backup payloads.
- Whether page reflow, deletion, duplicate/clone, reorder or restore can associate an existing mark with the wrong logical question.
- Whether `sideLabelLeft` is a teacher-entered mark, a display label, or a mixture of grade value and explanatory text in every supported workflow.
- Whether the intended grade source of truth is the logical question entity, a separate grade record keyed by question ID, or another owner-approved model.
- How legacy positional grade data, if present, is detected, mapped, reconciled or safely preserved during migration.

**Core contract implications to resolve before implementation:**
1. Stable logical question identity independent of page, visual fragment, ordinal number and list position.
2. Stable fragment identity and explicit parent-question relationship.
3. A single canonical owner for mark/grade values and their type/semantics.
4. Deterministic rules for reorder, reflow, page transfer, deletion, duplication and restoration.
5. Derived page/section/exam totals from canonical question-owned grade data rather than parallel positional sources.
6. A backward-compatible migration and preservation policy for any legacy `questionGrades` values discovered in real records/backups.
7. Validation rules preventing orphan marks, duplicate logical IDs, fragment mismatch and cross-question grade transfer.

These are design requirements to investigate, not approved schema decisions. The hand-off does not authorize implementing a new grade engine or changing the existing data model.

### 15.3 Required evidence and owner gates

- [ ] Inspect the current main-branch hand-off path and active phase-2 path separately; never merge their source conclusions.
- [ ] Obtain authentic legacy examples or repository history proving whether `questionGrades` existed and what its key/index semantics were.
- [ ] Trace all question creation entry points, including editor toolbar and question-management UI.
- [ ] Trace logical question identity through edit, fragment rebuild, page reflow, delete, duplicate, import, backup restore and embedded-PDF restore.
- [ ] Define the semantic distinction between question mark value, side-panel text, section totals and final exam grade.
- [ ] Resolve the stable identity and grade ownership contract before specifying migrations.
- [ ] Keep the reported `sideLabelLeft` defect recorded without applying a code fix in this audit phase.

**Current status:** both issues are now included in Document Core's open audit scope. No implementation or test action was taken.

---

## 16. Stable Identity & Grade Ownership Contract — focused design audit (2026-11-30)

**Status:** OPEN — proposed architectural contract for owner review.  
**Purpose:** Define the identity and ownership invariants that must be resolved before any Document Core implementation or grade-related repair.  
**Authority:** This section records the project owner's latest architectural direction as an audit contract. It does not approve concrete classes, database tables, serialization fields, APIs, migration algorithms, or implementation changes.

### 16.1 Canonical conceptual hierarchy

The audit shall evaluate the document model against the following conceptual separation:

```text
Document
└── Pages
    └── Logical Questions
        └── Logical Parts
            └── Grade Records (owned by question or part)
    └── Visual Fragments (page-bound presentation of logical content)
```

The hierarchy is conceptual, not a final physical schema. In particular, Visual Fragments are not children that define the identity of a Logical Question. A logical question may be represented by one or more visual fragments, potentially across pages. A logical part is a semantic branch/sub-question; a visual fragment is a layout/rendering segment. These concepts must not be conflated.

| Concept | Required identity/ownership property | Must not depend on |
|---|---|---|
| Document | Stable document identity across save, reopen, backup and restore | File path, title, page count or current editor session |
| Page | Independent stable page identity | Page ordinal, current order or visual position |
| Logical Question | Stable identity for the semantic question across edit, move, reorder and reflow | Page ID, element ID of a rendered fragment, list index, displayed question number |
| Logical Part | Stable identity within its owning logical question | Visual fragment identity, page position or displayed sub-question label |
| Grade Record | Explicit owner reference to a Logical Question or Logical Part; record identity and value semantics must be defined | Page ID, fragment ID, array index or displayed numbering |
| Visual Fragment | Page-bound presentation segment linked to its logical owner; may be regenerated/repartitioned | Ownership of the question, part or grade |

**Important distinction:** Logical Parts express the semantic structure of a question. Visual Fragments express how that structure is laid out. Splitting a question across pages must not silently create a new Logical Part; creating a semantic branch must not be represented merely as another visual fragment.

### 16.2 Non-negotiable identity invariants

The following are proposed acceptance invariants for the contract review:

1. **Reorder invariance:** changing logical question order does not change question IDs, part IDs or grade ownership.
2. **Page-transfer invariance:** moving a question or part to another page does not change its logical identity or grade owner.
3. **Reflow invariance:** pagination, splitting, merging or rebuilding visual fragments does not create a new logical question or transfer its grades.
4. **Fragment regeneration:** visual fragments may be deleted and recreated while preserving their links to the same logical question/part; fragment regeneration must not reset logical data.
5. **Copy isolation:** copying a question creates new logical question and part identities. The copy must not reuse or alias the source identities. Whether grade values are copied as initial values is a separate policy decision; any copied grade records must be newly identified and rebound to the new owners.
6. **Deletion integrity:** deleting a logical question must follow an explicit policy for its parts and owned grade records. The operation must not leave orphan grade records or silently reassign them. Hard deletion, tombstoning/archival and history retention remain design choices to resolve.
7. **Restore fidelity:** backup, embedded-project and other restore paths preserve original document, page, question, part and grade relationships. Restore must not regenerate logical IDs merely because visual fragments are rebuilt.
8. **Identity uniqueness:** IDs must be unique within an explicitly defined scope, and references must resolve to exactly one owner. The scope (document-wide, globally unique, or another rule) remains to be specified.
9. **No positional ownership:** page order, element order, array index and displayed numbering are presentation/order attributes, never grade ownership keys.
10. **No silent identity substitution:** a missing or invalid logical ID must trigger a defined compatibility/rejection path; it must not be replaced silently in a way that can detach or misassign existing grades.

### 16.3 Logical order — source of truth to be resolved

The current audit record describes logical grouping and ordering behavior in the editor, including grouping by `questionGroupId ?? id`, fragment ordering by `segmentIndex`, and a reading-order reconstruction involving page position. That is evidence about the inspected implementation path, not an approved canonical ordering contract.

The design review must identify one authoritative representation of logical question order that is independent of visual page layout. It must answer:

- Is logical order stored explicitly as an ordered relation/sequence among Logical Questions?
- Is the order scoped to the document, a section, or another named container?
- How are question moves between sections/containers represented?
- How does a teacher's manual reorder update the logical order?
- How is display numbering derived from logical order, and how are numbering exceptions represented?
- How does Page Flow consume logical order without becoming its owner?
- What deterministic rule resolves legacy documents whose only recoverable order is page/element position?

**Open decision:** the current source-of-truth mechanism for logical order is not approved by this section. Do not infer that page Y-position, page array order, `segmentIndex`, or an element list is the final authority.

### 16.4 Grade ownership contract
The grade model must support the owner-approved functional requirements already recorded for the project: optional/flexible grading, question-level and part-level values, partial marks, manual or automatic allocation, section and exam totals, excluded-from-calculation questions, and a configurable final grade. Negative marks are explicitly excluded.

For Document Core, the identity contract is narrower:
- Every grade value/record must resolve to exactly one stable logical owner: either a Logical Question or one of its Logical Parts.
- A question-level grade and part-level grades must have an explicit, non-ambiguous relationship; the system must define whether they are mutually exclusive, additive, or governed by a selected grading mode.
- Grade totals are derived from the canonical grade records and approved calculation policy; page/fragment presentation must not be a second source of truth.
- Excluded questions remain identifiable and retain their grade data unless an explicit deletion/change policy says otherwise; exclusion from a total is not deletion of the question or its grade.- Display labels (including side-panel text) must not be treated as numeric grade records until their semantics and type are established.
- Grade records must not be keyed by question ordinal, page, fragment or displayed number.
- The grade record schema, precision, rounding, null/unset representation, allocation provenance and calculation-policy version remain open design items.

The existing hand-off and source scan report that no production `questionGrades` symbol was found in the inspected `phase-2-engine-map` `lib/` and `test/` trees. This is a bounded negative search result only. It does **not** prove that such data never existed in historical commits, old releases, external backups or other branches. No migration may be designed on the assumption that `questionGrades` exists—or that it never existed—until repository history and authentic legacy sources are examined.

### 16.5 Lifecycle behavior matrix

| Operation | Identity behavior required | Grade behavior required | Unresolved policy / evidence |
|---|---|---|---|
| Create question | Allocate a new stable Logical Question ID | New grade ownership starts empty/unset unless teacher enters or allocates marks | ID scope and initialization rules |
| Add logical part | Allocate a new part ID under the existing question | Grade record may target that part only under the approved grading mode | Part identity and parent relation |
| Edit content | Preserve question/part IDs | Preserve grade ownership unless the user explicitly changes grading | Field-level mutation contract |
| Reorder | Preserve all logical IDs | No grade reassignment | Canonical order source |
| Move between pages | Preserve all logical IDs | No grade reassignment | Page transfer and fragment mapping |
| Reflow / split / rebuild fragments | Preserve question/part IDs; visual fragments may be regenerated | Preserve grade ownership and values | Fragment-link lifecycle |
| Copy / duplicate | Allocate new question/part IDs | Never share grade-record identity; value-copy policy must be explicit | Whether marks are copied as initial values |
| Delete question | Apply explicit cascade/archive/tombstone policy to parts and grades | No orphaning or silent transfer | Retention, undo/history and hard-delete policy |
| Delete part | Preserve parent question identity | Resolve the part's grade according to explicit deletion policy | Part-level cascade/archive behavior |
| Save / reopen | Preserve all canonical IDs and references | Preserve values, owners and calculation metadata | Serialization/version contract |
| Backup / restore | Preserve original IDs and relationships | Preserve grade ownership exactly | Collision and partial-restore policy |
| Import legacy | Preserve IDs if reliably present; otherwise use a documented deterministic migration mapping | Never guess a positional mapping when ambiguous | Authentic legacy evidence and migration policy |

### 16.6 Legacy and migration investigation requirements

Before selecting a schema or migration strategy, the audit must:

1. Search repository history (not only the current branch) for historical `questionGrades`, grade maps, positional grade arrays and earlier question/segment models.
2. Inspect historical commits and release-era schemas that actually shipped, where available.
3. Identify authentic legacy database/backup examples. Synthetic fixtures are useful for regression but cannot establish historical field presence or semantics.
4. Record whether each legacy value is keyed by stable ID, array position, page/element position, displayed number, or another key.
5. Define deterministic mapping only where the source relationship is unambiguous.
6. Preserve ambiguous/unmappable legacy values for explicit recovery or user review; do not silently discard, reassign or fabricate ownership.
7. Keep SQLite database versioning distinct from document-payload schema versioning.
8. Specify rollback, idempotence and partial-failure behavior for document plus asset restoration.

**No historical `questionGrades` field or migration rule is asserted by this section.** Its existence and semantics remain an evidence question.

### 16.7 Required lifecycle test matrix

The following tests are required in the eventual implementation plan. Their presence here does not mean they exist or have been run.

| Test family | Minimum scenario | Required assertion |
|---|---|---|
| Identity creation | Create document/page/question/part | IDs are present, unique in scope and correctly related |
| Edit stability | Edit question and part content repeatedly | Logical IDs and grade owners remain unchanged |
| Reorder | Reorder questions before and after save/reopen | Grade records remain attached to the same logical owners |
| Page transfer | Move a question across pages | Question/part IDs and grades remain unchanged |
| Fragment reflow | Split one question over multiple pages, then rebuild layout | One logical question remains; fragment count/order may change without changing logical IDs |
| Part semantics | Add, reorder and remove semantic parts | Part identity/parent relationship and grade ownership remain correct |
| Copy isolation | Duplicate a question with parts and grades | All copied logical IDs and grade-record IDs are new; no shared ownership references |
| Deletion | Delete question/part with owned grades | Explicit policy is applied; no orphan or reassigned grade remains |
| Exclusion | Exclude a question from totals, then reorder/reopen | Identity and grade data persist; only calculation inclusion changes |
| Persistence | Save, close, reopen and serialize/deserialize | IDs, relationships, order and grade ownership round-trip exactly |
| Backup/restore | Restore a document containing split questions and part grades | Original logical identities and ownership relationships are preserved |
| Legacy migration | Import representative historical records | Deterministic mappings are preserved; ambiguous values are surfaced, not guessed |
| Failure recovery | Interrupt/fail restore after asset extraction or document decoding | No silent partial state, orphan ownership or destructive loss |
| Invalid references | Duplicate IDs, missing owners, orphan grades and mismatched fragments | Core rejects or quarantines the candidate according to explicit policy |

No tests were created or executed as part of this documentation update.

### 16.8 Acceptance questions that remain open

The contract cannot be frozen until the following decisions are resolved with evidence and owner approval:

- What is the canonical source of logical question order, and what is its scope?
- What are the uniqueness scopes and generation rules for document, page, question, part, grade-record and visual-fragment identities?
- Are grade records first-class entities, or typed values embedded in question/part records? Either option must preserve stable ownership.
- Can a question have both an aggregate grade and independently graded parts at the same time? If so, what prevents double counting?
- Does copying a question copy grade values as initial values, or create an ungraded copy by default?
- What is the explicit deletion policy for questions, parts and grade records, including undo/history and backup retention?
- What should happen when a legacy document has no stable question identity or its positional mapping is ambiguous?
- Which visual-fragment fields are persisted, derived, or transient, and what is the authoritative fragment-to-logical-owner relation?
- How are grade precision, rounding, unset values and calculation-policy versions represented without changing the approved no-negative-marks rule?

### 16.9 Current disposition and next work

**Disposition:** the stable-identity and grade-ownership principles are recorded as the proposed Document Core contract for review. The conceptual separation is suitable for the next focused audit, but the physical schema and unresolved policies are not approved.

**Next audit sequence:**
1. Trace the actual production lifecycle of question and part identities through create, edit, reflow, reorder, move, delete, duplicate, import and restore.
2. Trace the authoritative logical ordering behavior and identify whether it is stored or reconstructed.
3. Search Git history and authentic legacy artifacts for historical grade structures, including—but not assuming—the existence of `questionGrades`.
4. Map each lifecycle path to the acceptance, persistence and recovery boundaries.
5. Resolve the open questions in §16.8 and obtain explicit owner decisions.
6. Only then produce the implementation-level schema proposal and the detailed test plan.

**Change boundary:** this section is documentation only. No application source, tests, schema, migration, branch other than the documented working branch, or CI workflow was changed or executed.

---

## 17. Source-of-truth and identity trace — current production implementation

**Inspected source ref:** `cb7a4ca75681ce3dec8e7daf3090013ef520dc3d` on `phase-2-engine-map`.  
**Scope:** static source and test inspection of the current editor/model paths. No runtime behavior is claimed.  
**Disposition:** source-level findings below are confirmed for the inspected paths; repository-wide absence claims remain bounded to the tracked tree and files listed.

### 17.1 Page identity and page order

**Observed in `lib/models/exam_document.dart` (ExamPage model and serialization):**
- `ExamPage` contains width, height, imported-PDF flag and an ordered `elements` list.
- It has no page ID, stable page key, explicit page-order field or page-level logical-content references.
- Serialization preserves pages as an array in `ExamDocument.document_json`; page order is therefore represented by array position.
- `ExamEditorPage._addPage()` appends a default page. `_selectPage()` selects by list index. `_deleteCurrentPage()` removes the page at the current index.
- The editor's question reflow rebuilds each page as a new `ExamPage`, copying dimensions and imported-PDF status but with no stable page identity to preserve.

**Finding DC-ID-01 — no stable page identity is represented in the inspected production model.**  
**Finding DC-ORD-01 — page sequence is the persisted page-order representation; page ordinal is not separated from page identity.**  
This does not prove that no other external page identifier exists in uninspected formats; none is represented by the inspected `ExamPage` schema.

### 17.2 Logical question identity

**Observed in `lib/models/exam_document.dart` (`ExamElement`):**
- Every visual element has an `id`.
- Question fragments may additionally carry `questionGroupId`, `segmentIndex` and `segmentCount`.
- The model comment describes `questionGroupId` as a shared identity for visual fragments of one editable logical question.
- `questionGroupId` is nullable. When absent, editor grouping falls back to the visual element's own `id`.

**Observed in `lib/features/editor/exam_editor_page.dart` (`_add`, `_logicalQuestions`, `_edit`, `_buildQuestionSegments`):**
1. `_add('question')` creates a question element with a UUID as its element ID and no explicit `questionGroupId`, inserts it into the current page, then opens `_edit()`.
2. `_logicalQuestions()` uses `questionGroupId ?? id` as the grouping key. It synthesizes a logical-question-shaped `ExamElement` whose ID and group ID equal that key.
3. `_edit()` uses the same fallback key. When it rebuilds the edited question, it retains the group key as `questionGroupId`.
4. `_buildQuestionSegments()` creates a fresh UUID for the visual element ID while retaining the supplied `groupId` as `questionGroupId`.
5. Consequently, the ordinary editor path can preserve a question-group key across a rebuild even though the underlying visual element ID is regenerated.

**Finding DC-ID-02 — a partial stable logical-question key exists, but it is encoded as optional metadata on visual elements, not as a first-class Logical Question entity.**  
**Finding DC-ID-03 — identity fallback is ambiguous for multi-fragment legacy/content records without `questionGroupId`: each fragment's own element ID becomes its grouping key.**  
The current path does not prove stable identity across every import, clone, restore or malformed-fragment case.

### 17.3 Visual fragments versus semantic parts

- The current model has visual-fragment metadata (`segmentIndex`, `segmentCount`); it has no separate Logical Part model, part ID, parent-question ID or semantic part ordering.
- The current production `_buildQuestionSegments()` implementation returns a one-element list with `segmentIndex: 0` and `segmentCount: 1`. It rejects a question that exceeds the available single-page height rather than splitting it into multiple production fragments.
- The editor's grouping routine can nevertheless read multiple stored fragments and concatenates their text after sorting by `segmentIndex`.
- The authored round-trip test `test/exam_document_test.dart` constructs two fragments manually on two pages and verifies that their shared `questionGroupId`, segment indexes and concatenated text survive model serialization. It does not exercise editor reflow, fragment regeneration or semantic parts.

**Finding DC-ID-04 — visual segmentation metadata exists, but semantic question parts and their identities do not appear in the inspected production model.**  
**Finding DC-FRAG-01 — the editor currently emits one visual fragment per logical question; multi-fragment coverage is a model round-trip fixture, not proof of production fragment lifecycle correctness.**

### 17.4 Logical order — current source of truth

**Observed in `_logicalQuestions()`:**
- The method traverses `_pages` in list order.
- Within each page, question elements are sorted by ascending `y`.
- Elements are grouped by `questionGroupId ?? id`.
- The returned logical-question list follows the insertion order of the grouping map, which is determined by the first encountered fragment in page-array / Y-position traversal.
- Within each group, fragments are sorted by `segmentIndex` for text reconstruction.

**Observed in question management:**
- `ExamQuestionsPage` renders the supplied list in a standard `ListView` and displays `index + 1`.
- The inspected page provides add, edit and delete actions; it does not provide a drag/reorder control or persist an explicit logical order value.
- The displayed number is therefore derived from the current list position, not stored as a stable question number.

**Finding DC-ORD-02 — current logical question order is reconstructed from page-array order and vertical position, not stored as an independent logical-order relation.**  
**Finding DC-ORD-03 — displayed question numbering is derived from list index in the management view; it is not an identity.**  
**Finding DC-ORD-04 — a manual logical reorder operation is not evidenced in the inspected question-management UI.**  
A future independent logical order must not be conflated with page order, Y-position, fragment index or display numbering.

### 17.5 Grade/side-label ownership implications

- `sideLabelRight` and `sideLabelLeft` are nullable-in-practice strings stored directly on each `ExamElement`; they are not typed Grade Records.
- The editor copies these strings through the question-edit and visual rebuild path, but this only demonstrates preservation of element fields in that path.
- The model contains no grade-record ID, grade-owner reference, question/part grade entity, calculation inclusion flag, allocation provenance or calculation-policy version.
- The question model tests verify serialization of side-label strings; they do not verify numeric grade ownership, partial marks, question/part grade relationships, or invariance under reorder/page transfer.

**Finding DC-GRADE-01 — side labels are visual/question-element text fields, not an explicit grade ownership model.**  
**Finding DC-GRADE-02 — no grade-to-question/part identity relationship is represented in the inspected `ExamElement` schema.**  
Do not reinterpret existing side-label text as numeric grade data without a separately approved semantic mapping.

### 17.6 Import, deletion and lifecycle edge paths

- The legacy importer assigns question element IDs using `legacy-$legacyId-q-$questionIndex`; it creates pages as `ExamPage` values without page IDs and does not populate `questionGroupId` or logical-part IDs. Its question index increments across the imported document's parsed page keys.
- Backup and embedded-PDF restore deserialize the saved document payload and preserve the fields present in that payload; no Core identity validator is called in the inspected restore paths.
- The editor's question deletion removes every element matching the computed group key. This is a group-based visual deletion operation, not a policy over independently modeled parts and grade records.
- Page deletion removes the selected page and all its elements. No explicit rule is present in that method to transfer logical questions to another page or preserve a separate logical-question entity.
- Question edit reflows the full logical-question list and rebuilds page objects; visual question element IDs are newly generated by `_buildQuestionSegments()`, while the group key is passed through.

**Finding DC-LIFE-01 — legacy import creates deterministic element IDs from legacy document/question sequence, but does not create explicit page/question/part entities.**  
**Finding DC-LIFE-02 — current delete behavior operates on grouped elements; no explicit grade/part cascade or retention policy is represented.**  
**Finding DC-LIFE-03 — current page deletion is destructive to that page's elements; no independent logical-content relocation policy is evidenced.**  
**Finding DC-LIFE-04 — question edit rebuilds visual IDs while retaining the group key in the ordinary path; this is partial support for the proposed identity/fragment separation, not a complete contract implementation.**

### 17.7 Evidence and test coverage

| Evidence | What it establishes | What it does not establish |
|---|---|---|
| `lib/models/exam_document.dart` — `ExamPage`, `ExamElement`, map serialization | Current persisted shape; optional group/segment metadata; absence of page/part/grade entities in these model types | Repository-wide absence outside inspected model and formats |
| `lib/features/editor/exam_editor_page.dart` — `_logicalQuestions()`, `_edit()`, `_buildQuestionSegments()` | Current grouping, order reconstruction and rebuild behavior | All possible runtime paths; a canonical Core invariant |
| `lib/features/editor/exam_management_pages.dart` — `ExamQuestionsPage` | Index-derived numbering and add/edit/delete UI | Manual reorder capability elsewhere in the app |
| `lib/data/legacy_import_service.dart` | Legacy sequence-derived question element IDs and page construction | Historical semantics beyond the importer mapping |
| `test/exam_document_test.dart` | Authored serialization test for two manually constructed fragments sharing a group ID | Executed success; editor lifecycle; semantic parts; grade ownership |
| `test/models/exam_document_test.dart` | Basic document/page serialization and legacy defaults | Stable identity or logical-order invariants |

No tests were run during this trace. Test presence is not execution evidence.

### 17.8 Contract comparison and audit disposition

| Proposed contract requirement (§16) | Current source status | Disposition |
|---|---|---|
| Stable page identity | No page ID in inspected `ExamPage` model | Not evidenced / gap |
| Stable logical question identity | Optional `questionGroupId`; fallback to visual element ID | Partial, fragile |
| Stable logical part identity | No Logical Part entity or part ID | Not evidenced / gap |
| Independent logical order | Reconstructed from page sequence and Y-position | Not met by inspected path |
| Visual fragments independent of logical identity | Group key can survive regenerated element IDs; current production builder emits one segment | Partial |
| Grade records owned by question/part identity | Side-label strings only; no grade-owner relation | Not evidenced / gap |
| Reorder invariance | No explicit reorder operation or order field in inspected UI/model | Not demonstrated |
| Page-transfer invariance | Reflow preserves group key in the ordinary edit path; no stable page ID | Partial, not verified across all paths |
| Copy isolation | No question duplication path identified in the inspected editor flow | Not verified |
| Explicit delete policy | Group element removal / page element removal; no grade/part policy | Not met by inspected path |
| Restore fidelity | Payload round-trip tests exist; no Core identity validation | Partial, serialization only |

**Overall finding:** the current implementation has a useful transitional grouping convention, but it does not yet implement the proposed Document → Page → Logical Question → Logical Parts → Grade Records / Visual Fragments contract. In particular, page identity and logical order are not independent, semantic parts are not modeled, and grade ownership is not identity-based.

### 17.9 Next required investigation

1. Trace historical commits around the introduction and subsequent adjustment of question segmentation to determine which multi-fragment behavior was intended to ship and which fixtures represent only model-level compatibility.
2. Inspect all production construction and mutation call sites for question duplication, reordering and cross-page movement beyond the editor path inspected here.
3. Determine whether any alternate format, backup version or historical release contains page IDs, question IDs, semantic part IDs or grade-owner references.
4. Define the explicit deletion, duplication and manual-reorder policies with the owner before designing implementation.
5. Update the comprehensive audit register only after these findings are reconciled against the fixed release-reference commit `ca6cf736925e4960113492889c98c0a2c6743a3f`.

**Change boundary:** documentation only. No application code, tests, schema, migrations, CI or APK build was changed or executed.

---

## 18. Reconciliation against the fixed release-reference commit

**Release reference:** `ca6cf736925e4960113492889c98c0a2c6743a3f`  
**Actions run:** `45846242134`  
**Purpose:** Reconcile the branch-scoped findings in §17 with the exact release-reference source. The phase-2 working branch and release-reference commit must remain separate evidence scopes.

### 18.1 Same architectural shape, different implementation path

The release-reference source confirms the following:
- `ExamPage` still has no page ID or explicit logical order field.
- `ExamElement` still stores the optional `questionGroupId`, `segmentIndex` and `segmentCount` fields; there is no first-class Logical Question or Logical Part model in the inspected model file.
- `_buildQuestionSegments()` still emits one question element with `segmentIndex: 0` and `segmentCount: 1`.
- The editor's `_logicalQuestions()` now delegates grouping to `QuestionSidePanelsPainter.logicalQuestions()`, rather than implementing the grouping loop locally as in the phase-2 working branch.
- Before delegation, the release editor traverses pages in `_pages` order and sorts question elements within each page by ascending Y position. The painter helper groups by `questionGroupId ?? id`, preserves first-seen map-entry order, and sorts fragments within each group by `segmentIndex`.
- The question-management view remains a standard `ListView` with index-derived labels and add/edit/delete actions; no explicit reorder operation or persisted logical-order field is evidenced in the inspected path.

**Release-reference disposition:** the architectural findings DC-ID-01, DC-ID-02, DC-ID-04, DC-ORD-01, DC-ORD-02, DC-ORD-03, DC-ORD-04 and DC-FRAG-01 remain applicable to the release-reference source, with the implementation detail for grouping delegated to `QuestionSidePanelsPainter.logicalQuestions()`.

### 18.2 Important correction: positional `questionGrades` exists in the release reference

The phase-2 branch scan reported no production `questionGrades` symbol in its inspected `lib/` and `test/` trees. That negative finding is valid only for that branch snapshot.

The fixed release-reference commit contains `ExamSheetSettings.questionGrades`:
- It is persisted in the sheet-settings map as `question_grades`.
- Its model comment explicitly describes integer-only marks keyed by visible question order.- Deserialization converts supported numeric/integer-like values to `int?`.
- It has no grade-record ID or owner reference to a Logical Question or Logical Part.

The release-reference PDF template also:
1. Reconstructs `logicalQuestions` by flattening all pages' elements and calling `QuestionSidePanelsPainter.logicalQuestions()`.
2. Builds `capsuleGradeLabels` by mapping each logical question's `sideLabelLeft` in that reconstructed list order.
3. Passes both `settings.questionGrades` and the non-null `questionGradeLabels: capsuleGradeLabels` to `ExamGradeGridLayout.valuesForPage()`.

In `valuesForPage()`, the supplied `questionGradeLabels` path is selected whenever it is non-null; the `questionGrades` list is used only by the fallback path when labels are not supplied. Thus the inspected template call derives the displayed grade-grid sequence from the ordered question side-labels, while the persisted positional integer list remains a parallel legacy/fallback representation in the model/API.

**Finding DC-GRADE-03 — the release reference contains a positional integer grade list keyed by visible question order.**  
**Finding DC-GRADE-04 — the release template derives grade-grid values from side-labels ordered by the reconstructed logical-question list; it does not establish a grade record linked by stable question/part ID.**  
**Finding DC-GRADE-05 — the release model retains two grade representations: the positional `questionGrades` list and per-question side-label text. Their synchronization and migration semantics are not established by the inspected source.**

This corrects the scope of the earlier negative search. It does not prove that `questionGrades` existed in every earlier release or that it is populated in actual user documents. Those questions require historical payloads and authentic backup/database evidence.

### 18.3 Grade and numbering order are both derived, not identity

- Question numbering is generated from reading order. The release editor supplies `questionIndex + 1`-based ordinal labels during reflow; the side-panel helper also computes labels by traversing pages and page-local question groups.
- Grade-grid labels are collected from `sideLabelLeft` values in the reconstructed logical-question list.
- The grade grid maps question labels into cells using positional indexes and a fixed page-slot calculation.
- The stored `questionGrades` list is explicitly keyed by visible question order.

These facts establish that the release reference uses order-derived numbering and grade-grid placement. They do not, by themselves, prove a live grade misassignment bug during a particular reorder operation; the inspected UI does not expose a manual reorder control. The architectural mismatch is that the persisted grade representation and display mapping are positional rather than explicitly owner-linked.

### 18.4 Historical segmentation evidence — bounded conclusion

The repository history contains a commit dated 2026-11-17, `2097f3c15049b72e126f9a86decdc8e457ee95e6`, whose commit message records work on logical-question segment metadata and pagination, as well as removal of an obsolete segmentation helper and keeping a multi-line question intact on one A4 page.

Inspection of the editor source at that commit shows the final `_buildQuestionSegments()` implementation already returns one visual element with `segmentIndex: 0` and `segmentCount: 1`. The later release-reference implementation has the same one-fragment output. The release test suite contains manually constructed multi-fragment fixtures across pages, but those tests establish model/grouping/numbering behavior for supplied fragments, not that the production editor currently generates multi-fragment questions.

**Historical disposition:** segment metadata is a persisted compatibility capability and is exercised by fixtures/helpers; the inspected production builder emits a single fragment. The exact history of intermediate implementation states inside the earlier development sequence is not fully reconstructed here.

### 18.5 Cross-ref evidence table

| Contract area | Phase-2 working branch snapshot | Fixed release reference | Reconciled conclusion |
|---|---|---|---|
| Page identity | No page ID in `ExamPage` | No page ID in `ExamPage` | Confirmed gap in both inspected snapshots |
| Logical question identity | Optional group ID, element-ID fallback | Same | Partial convention, not first-class entity |
| Logical part identity | No separate part model | No separate part model | Gap in both |
| Logical order | Page-array order + Y-position traversal | Same, via side-panel helper | Derived from visual layout |
| Visual fragments | One fragment emitted by builder; metadata exists | Same | Partial separation only |
| Positional grade list | No symbol in inspected phase-2 model | `questionGrades` exists and is visible-order keyed | Branch discrepancy; release reference has positional legacy representation |
| Grade owner reference | None in inspected model | None in inspected model | No stable question/part grade ownership |
| Manual reorder UI | Not evidenced | Not evidenced | Reorder invariance unproven |
| Grade grid mapping | Not applicable to phase-2 snapshot inspected here | Derived from ordered side-labels; positional fallback list retained | Requires explicit migration/ownership design |

### 18.6 Updated audit disposition

The stable identity and logical-order gaps are not artifacts of the phase-2 working branch; they are also present in the fixed release-reference commit. The release reference additionally contains the positional `questionGrades` list, so the earlier phase-2 negative search must not be generalized to the release baseline.

**The most important newly confirmed release-baseline issue is not simply “missing questionGrades.” It is the absence of an explicit stable owner relationship for grade data, alongside a positional legacy list and order-derived capsule-label mapping.**

No grade migration should be designed until:
- actual use/population of `questionGrades` is established from authentic persisted data;
- side-label semantics and the two grade representations are reconciled;
- stable question/part identity and logical order contracts are approved;
- all release-reference write, import, backup and restore paths are traced.

**Change boundary:** this section documents a static comparison. It does not change the release-reference commit, application code, tests, schema or migration behavior. No tests or CI were run.

---

## 19. Release-reference lifecycle trace — import, restore and deletion

**Source ref:** `ca6cf736925e4960113492889c98c0a2c6743a3f`.  
This section extends the identity trace to the release-reference ingestion and deletion paths. It remains static source analysis.

### 19.1 Legacy import identity behavior

In `lib/data/legacy_import_service.dart`:
- Legacy pages are created as `ExamPage` objects without page IDs.
- Each imported question is assigned an element ID of the form `legacy-$legacyId-q-$questionIndex`.
- `questionIndex` increments across the imported document's parsed page keys, giving the imported question elements a deterministic sequence-derived ID for a fixed source ordering.
- The importer does not assign `questionGroupId`, semantic part IDs or grade-owner references to those question elements.
- The document ID is `legacy-$legacyId`, so re-importing the same legacy ID targets the same document identity.

**Finding DC-LEGACY-ID-01 — legacy import supplies deterministic document and question-element IDs, but not independent page or logical-question/part identities.**  
**Finding DC-LEGACY-ID-02 — the imported question element ID is derived from legacy document ID plus visible/import sequence; it is not a separately modeled logical-question identity.**  
A deterministic import ID is useful for repeatability, but it does not by itself satisfy the stable identity contract through later copy, reorder, fragment regeneration or migration.

### 19.2 Backup restore identity behavior

In `lib/data/backup_service.dart`:
- Export serializes each document's existing map and embeds image/PDF asset bytes by replacing asset paths in the payload.
- Import decodes each document map, rewrites restored asset paths, then calls `ExamDocument.fromMap(map)` and `ExamDatabase.instance.save(...)`.
- The inspected import path does not generate new document, page, question, fragment or group IDs. IDs present in the backup payload are retained during deserialization.
- `ExamDatabase.save()` writes with `ConflictAlgorithm.replace`; therefore a restored document with an ID already present replaces that row rather than creating a distinct copy.

**Finding DC-RESTORE-01 — backup restore preserves IDs present in the payload at the model/deserialization boundary.**  
**Finding DC-RESTORE-02 — backup restore is identity-preserving restore/replace, not a duplicate operation; collision behavior is document-ID replacement.**  
**Finding DC-RESTORE-03 — no Core identity/reference validation is called between deserialization and persistence in the inspected path.**  
The source does not establish atomicity across extracted asset files and the document-row write; that recovery concern remains part of the broader Core audit.

### 19.3 Embedded-PDF project import identity behavior

In `lib/features/editor/exam_editor_page.dart`:
- `_restoreEmbeddedProject()` decodes the embedded document map and its JSON payload, restores referenced asset bytes, rewrites only asset path fields, and returns `ExamDocument.fromMap(documentMap)`.
- The caller `_importPdf()` installs the returned pages, title, subject and sheet settings into the currently open editor state, then saves through `_document()`.
- `_document()` uses `widget.document.id` and the original document metadata identity, not the embedded project's document ID. Thus this path imports the embedded document's content into the currently open document record rather than restoring it as a separate document row.
- Question element IDs and `questionGroupId` values present in the embedded payload are not regenerated by the asset-path rewrite.

**Finding DC-RESTORE-04 — embedded-PDF import preserves payload question/group IDs while replacing the active document's content; the active document ID remains the current editor document ID.**  
This may be an intentional “import into current exam” behavior rather than a defect. The product contract must distinguish importing content into an existing document from restoring a document as a separate record.

### 19.4 Question and page deletion implications

- The question-management delete callback removes all question elements whose `questionGroupId ?? id` equals the selected group's key.
- It does not update or explicitly reconcile `ExamSheetSettings.questionGrades` in the same callback.
- The deleted question's side-label grade text disappears with its elements. The positional `questionGrades` list remains in sheet settings unless another path changes it.
- Page deletion removes the selected page and its elements. No independent logical-question relocation or grade-owner cascade is present in the inspected page-delete method.

**Finding DC-DELETE-01 — question deletion cascades across visual elements sharing the group key, but no explicit logical-part or Grade Record deletion policy exists.**  
**Finding DC-DELETE-02 — the question-delete callback does not visibly reconcile the persisted positional `questionGrades` list.**  
This is a confirmed source-level synchronization gap between two stored representations; whether it causes a user-visible stale value in the current PDF path depends on the caller path, because the template currently supplies non-null capsule labels and uses that path instead of the positional fallback list.

### 19.5 Lifecycle disposition

| Operation | Release-reference behavior | Identity-contract result |
|---|---|---|
| Legacy import | Deterministic sequence-based question element IDs; no page/logical-part IDs | Partial identity only |
| Backup restore | Preserves payload IDs; same document ID replaces existing row | Preserves existing IDs, no Core validation |
| Embedded-PDF import | Preserves question/group IDs but saves content under active editor document ID | Import semantics need explicit distinction from restore |
| Question deletion | Removes grouped elements; does not reconcile positional grade list | Delete/grade policy gap |
| Page deletion | Removes page and its elements | No independent logical-content ownership or transfer policy |

**Next owner-level clarification:** distinguish the intended semantics of (a) restoring a complete document as a record, (b) importing another document's content into the currently open record, and (c) duplicating a document/question as a new identity. These operations must not share an implicit identity policy.

No tests or CI were run. No application code, schema, migrations or release-reference files were changed.

---

## 20. Restore, import and duplication — identity-semantics proposal (2026-11-30)

**Status:** PROPOSED — requires explicit project-owner approval.  
**Basis:** §19.2–§19.5 source findings and the stable-identity invariants in §16.  
**Scope:** Resolve the conceptual identity distinction between restoring a document, importing content into an existing document, and creating a duplicate. This section does not approve concrete APIs, UI, schema fields, ID-generation technology, asset-copy implementation or migration code.

### 20.1 Governing rule

These are three different user intents and must not share an implicit identity policy:

- **Restore** recovers an existing document identity and its saved state.
- **Import into current document** brings content from another source into an already-existing destination document.
- **Duplicate** creates a new independent document or question derived from an existing one.

The destination identity context, not merely the source file format, determines the operation. An embedded project payload imported into the currently open exam is an import, not a restore of the source document as a separate record.

### 20.2 Recommended identity behavior

| Operation | Document identity | Page / question / part identities | Grade records and relationships | Current audit status |
|---|---|---|---|---|
| Restore a complete document to its original record | Preserve the original Document ID | Preserve all IDs and references in the payload | Preserve values, owners and references exactly | Recommended; owner approval pending |
| Restore when the same Document ID already exists | Require an explicit conflict choice; never silently replace | If replacing, preserve restored IDs; if recovering as a separate copy, apply duplicate rules | Preserve ownership; copy recovery must rebind all copied grade owners | Recommended; conflict UX/policy open |
| Import pages/questions into the currently open document | Keep destination Document ID | Allocate new destination-scoped IDs for imported pages, logical questions, parts and fragments; remap internal references | Preserve imported grade values only where their semantics are known; create new grade-record identities and bind them to the new owners | Recommended; grade-value policy open |
| Import a complete document as a new document record | Allocate a new Document ID | Apply duplicate-document identity rules to all document-owned entities | Rebind every internal grade owner to the new logical owners | Treat as duplicate/“import as new”, not restore |
| Duplicate a document | Allocate a new Document ID | Allocate new IDs for all copied pages, questions, parts and document-owned fragments | Create new grade-record identities; copied values versus reset-to-unset remains a product decision | Recommended; value policy open |
| Duplicate a question within a document | Preserve destination Document ID | Allocate new question and part IDs; do not reuse source IDs | Never share grade-record identity; whether values are copied as initial values or cleared must be explicit | Recommended; value policy open |

### 20.3 Reference-remapping requirements

For any import-as-content or duplicate operation that creates new logical identities:

1. Build a complete old-ID → new-ID mapping for the copied identity graph before persisting the candidate.
2. Rewrite every internal reference consistently, including question-to-part, fragment-to-question/part, grade-to-owner, and any document-local relationship owned by another engine.
3. Preserve the source ordering and semantic structure without using source IDs as destination identities.
4. Preserve opaque/unknown fields according to the approved compatibility policy; do not silently discard them while remapping known references.
5. Resolve asset references through the E6 asset contract. This audit does not decide whether a copied document shares immutable assets or creates independent asset records.
6. Treat remapping plus document persistence and asset-reference changes as one recoverable operation. Partial success must have an explicit rollback/recovery outcome.
7. Make retries deterministic/idempotent for one operation so a retry cannot create a second set of duplicate pages/questions.

### 20.4 Why this distinction is necessary

The release-reference source trace shows two materially different behaviors:

- Backup restore deserializes the payload and saves using the payload Document ID; the inspected database write uses replace-on-conflict.
- Embedded-PDF project import loads the embedded pages/content into the active editor but saves through the active document identity. The asset-path rewrite does not regenerate the imported question/group IDs.

Therefore, the current embedded import path can carry source question/group IDs into a different destination document identity. That is not proof of an observed collision, but it is insufficient as a general identity contract: the destination may already contain matching IDs, and copied logical content must not accidentally alias existing destination entities. The import contract needs explicit ID remapping and reference validation.

### 20.5 Recommended product defaults — pending owner approval

- Restore means “recover this same document”; a same-ID conflict must be surfaced as a deliberate replace or recover-as-copy choice.
- Import into the open document means “add this content here”; imported document-local entities receive new IDs.
- Duplicate means “create an independent copy”; all copied document-owned identities are new.
- Grade ownership is always rebound to the copied/imported question or part. Grade values are copied only under an explicit user-visible policy; identity must never be shared.
- Asset sharing/cloning follows E6 and must not be guessed in Document Core.
- A failed import/duplicate/restore must not leave a partially inserted document graph or orphaned assets/grade references.

These are recommendations, not approved product decisions.

### 20.6 Owner decisions required to close this proposal

1. Should restore conflict handling offer exactly two outcomes: replace the matching document, or recover as a new independent copy?
2. When importing questions/pages into an existing document, should known grade values be preserved by default, or should imported questions start ungraded unless the teacher explicitly selects “include grades”?
3. When duplicating a question or document, should grade values be copied as initial values by default, or reset to unset?
4. Should imported content retain source provenance metadata (source document ID and import operation reference) for traceability?
5. Which asset-sharing/cloning behavior does E6 require for imports and duplicates?

Until these are answered, no UI wording, API, schema or migration behavior should be frozen.

### 20.7 Disposition and next audit step

**Disposition:** the semantic separation and identity recommendations are recorded for owner review. They are not approved requirements and do not authorize implementation.

**Next audit step:** continue the production-source trace for question creation, edit, copy/duplicate and manual reorder paths, then reconcile those paths with the proposed identity/remapping rules above. The investigation must distinguish confirmed source behavior from missing paths and must not infer that a UI operation exists merely because its lifecycle is specified here.

**Change boundary:** documentation only. No application source, tests, schema, migration, CI workflow or APK was changed or executed.

---

## 21. Production question lifecycle trace — create, edit, order and available management actions (2026-11-30)

**Status:** source-level findings, bounded to the inspected production paths.  
**Inspected references:** `lib/features/editor/exam_editor_page.dart` and `lib/features/editor/exam_management_pages.dart` on `phase-2-engine-map`.  
**Change boundary:** static inspection only; no source, tests or CI changed or executed.

### 21.1 Ordinary question creation and the `sideLabelLeft` finding

The ordinary add path is:

1. `_add('question')` creates an initial `ExamElement` with a UUID as its element ID.
2. `_setElements([..._page.elements, element])` inserts that element into the active page and marks/saves the document.
3. `_edit(element)` is then opened.
4. `_edit()` derives `groupId = element.questionGroupId ?? element.id`, rebuilds `_logicalQuestions()`, and checks whether that group is already present.
5. Because the initial element was inserted before the editor opens, the ordinary path appears to match the existing-group branch. That branch copies both `result.sideLabelRight` and `result.sideLabelLeft`.

The fallback `if (!inserted)` branch does omit `sideLabelLeft: result.sideLabelLeft`. That omission is real in the inspected source, but the ordinary `_add()` sequence does not appear to enter that branch. The inspected evidence therefore supports this narrower conclusion:

**Finding DC-QUESTION-CREATE-01 — the fallback new-group branch omits `sideLabelLeft`; loss of the field on the ordinary add-question path is not established by the current source trace.**

The earlier hand-off description that treated ordinary creation loss as proven was too broad. The reported user-visible behavior remains a valid observation to investigate, but its triggering path has not been identified or reproduced here. No test was run. The finding must not be treated as a confirmed ordinary-create defect or repaired independently.

### 21.2 Question and fragment identity through edit/reflow

- The initial question element UUID is used as the fallback group key because the element has no `questionGroupId` yet.
- `_logicalQuestions()` groups page elements using `questionGroupId ?? id`, sorts elements within each page by `y`, and creates a temporary logical-question projection whose ID is the group key.
- `_buildQuestionSegments()` generates a fresh UUID for each rebuilt visual element while assigning the same `questionGroupId` to the segment.
- Thus, the ordinary edit/reflow path can regenerate visual element IDs while retaining the group key. This is a transitional grouping convention, not a first-class Logical Question record with its own model lifecycle.
- The edit path constructs `orderedGroups` from the current projection and lays them out again. The inspected code does not store a separate logical-order field.

**Finding DC-QUESTION-ID-01 — visual element IDs are regenerated during reflow while the group key is retained; logical identity is represented by a grouping convention rather than an independent canonical entity.**

### 21.3 Current ordering behavior and management UI

- `_logicalQuestions()` traverses `_pages` in page-array order.
- Within each page, question elements are sorted by their `y` coordinate.
- Group order is then the insertion order of the grouping map, which is derived from that traversal.
- `ExamQuestionsPage` renders a normal `ListView.separated` with edit, delete and add actions. The inspected widget has no `onReorder` callback or reorderable list.
- No manual question reorder action was identified in these two inspected production files.

**Finding DC-QUESTION-ORDER-01 — the inspected question order is reconstructed from page-array order and vertical position; no independent persisted logical order or manual reorder control was found in the inspected paths.**

This is a bounded finding, not proof that no alternate ordering action exists elsewhere in the repository.

### 21.4 Duplicate/copy behavior

No question-copy or question-duplicate callback is present in the inspected `ExamQuestionsPage`; its available callbacks are edit, delete and add. No duplicate operation was identified in the inspected portion of `exam_editor_page.dart`.

**Finding DC-QUESTION-COPY-01 — question duplication is not evidenced in the inspected editor management flow.** A repository-wide absence claim is not made; the remaining production call sites still require reconciliation.

### 21.5 Delete behavior

The inspected question-delete callback removes every question element whose `questionGroupId ?? id` matches the selected group key, then saves. It does not operate on an independent Logical Question or Logical Part entity and does not show a Grade Record cascade policy. This is consistent with the release-reference deletion finding in §19.4.

**Finding DC-QUESTION-DELETE-01 — deletion currently removes grouped visual elements; no independent question/part/grade lifecycle is visible in this path.**

### 21.6 Embedded project import mode — replace versus append

The embedded-project branch in `_importPdf()` assigns the embedded payload's pages to `_pages` and replaces the active editor's title, subject and sheet settings before saving. The active editor document identity remains the destination identity through its normal save path.

Accordingly, this path is **import-as-content with replacement of the active document content**, not additive page/question insertion. The `replaceCurrentPage` option used by the generic PDF path does not alter this embedded-project branch in the inspected code.

**Finding DC-IMPORT-MODE-01 — embedded-project import replaces the open document's current page/content state while retaining the destination document record identity.**

The operation contract must distinguish at least:
- restore a source document as its own record;
- replace the current document's content from an imported project;
- append/insert imported content into the current document;
- duplicate/import-as-new-document.

All content-import modes must define destination identity mapping and internal-reference remapping. The appropriate policy may differ between replace-content and append/insert, and must be explicitly approved.

### 21.7 Consolidated disposition and next evidence

| Area | Current source finding | Remaining evidence/decision |
|---|---|---|
| Ordinary create | Initial element is inserted before `_edit`; normal path appears to preserve both side labels | Identify/reproduce the reported loss path; do not assume `!inserted` is the ordinary path |
| Fallback creation | `!inserted` branch omits `sideLabelLeft` | Establish whether and how this branch is reached in production |
| Logical identity | Group key survives visual element regeneration | Approve a first-class question identity contract |
| Logical order | Derived from page order and `y` | Approve independent logical-order authority and scope |
| Manual reorder | No control in inspected management widget | Reconcile other production paths; define owner policy |
| Duplicate | No operation in inspected management flow | Reconcile other production paths; approve copy identity and grade-value policy |
| Delete | Removes grouped elements | Approve part, grade, history and retention behavior |
| Embedded import | Replaces active content under destination Document ID | Distinguish replace-content from append/insert and define remapping |

**Next audit step:** inspect the remaining production repository for other question construction, move, copy, reorder and import entry points, then reconcile their identity behavior with §§16 and 20. Any negative result must state the exact search scope. Authentic user database/backup samples remain necessary before a final legacy migration policy can be approved.

No tests, CI, APK build or runtime/device checks were performed.

---

## 22. Cross-file production inventory — document, page, question and import identities (2026-11-30)

**Status:** static source findings; exact inspected scope is listed below.  
**Branch:** `phase-2-engine-map`.  
**Change boundary:** documentation only. No application source, tests, CI, schema or APK was changed or executed.

### 22.1 Exact source scope inspected

The inventory covered every Dart source file present under `lib/` in the inspected branch tree:

- `lib/app/app_locale.dart`
- `lib/app/app_theme.dart`
- `lib/app/exam_editor_app.dart`
- `lib/data/backup_service.dart`
- `lib/data/exam_database.dart`
- `lib/data/exam_pdf_export_service.dart`
- `lib/data/legacy_import_service.dart`
- `lib/features/editor/exam_editor_page.dart`
- `lib/features/editor/exam_management_pages.dart`
- `lib/features/editor/exam_tools_page.dart`
- `lib/features/editor/math_symbol_picker.dart`
- `lib/features/editor/question_layout.dart`
- `lib/features/editor/question_template_picker.dart`
- `lib/features/editor/yemen_emblem.dart`
- `lib/features/exams/exam_home_page.dart`
- `lib/features/settings/settings_page.dart`
- `lib/main.dart`
- `lib/models/exam_document.dart`
- `lib/widgets/exam_paper_template.dart`

The scan looked for document/page/question constructors, question-group identity, save/import/restore paths, delete, copy/duplicate, move and reorder callbacks. It is exhaustive for the Dart file set in this branch tree at the time inspected, not for generated/native code, external packages, runtime behavior or untracked files.

### 22.2 Canonical model fields actually present

- `ExamDocument` has a persistent `id`, but `ExamPage` has no ID field in the current model; a page is represented by dimensions, imported-PDF flag and its element list.
- `ExamElement` has a required `id`, optional `questionGroupId`, `segmentIndex` and `segmentCount`. The group key is nullable and is not a separate first-class Question record.
- The current question builder emits one visual element per logical question (`segmentCount: 1`); its element ID is freshly generated while the group key is retained through reflow.
- No first-class Part or Grade Record model was found in the inspected `lib/` Dart source set. Side labels remain strings on visual elements; the legacy `questionGrades` list remains a separate positional settings representation described in §19 and the grade hand-off.

**Finding DC-MODEL-IDENTITY-01:** current model identity is explicit for Document and visual Element, optional/conventional for logical Question, and absent for Page and independent Part/Grade entities.

### 22.3 Backup export/import is a same-identity restore/upsert path

- Backup export serializes each document using `ExamDocument.toMap()`, retaining its Document ID and serialized page/element payload. It embeds referenced image/PDF-background bytes and a custom logo into the backup JSON.
- Backup import restores asset bytes to new local file paths, then calls `ExamDocument.fromMap(map)` and saves the document without changing the Document ID or page/element/question-group IDs.
- `ExamDatabase.save()` inserts with `ConflictAlgorithm.replace`. Therefore, importing a backup whose Document ID already exists replaces that database row; it does not offer a conflict choice or automatically create a new independent copy.
- This is technically a same-ID restore/upsert behavior, but the current path has no explicit user-facing conflict policy.

**Finding DC-BACKUP-IDENTITY-01:** backup import preserves source identities and can replace an existing same-ID document record; recovery-as-copy and explicit conflict resolution are not implemented in the inspected path.

### 22.4 Embedded editable-PDF import is replace-content under destination identity

- PDF export attaches `exam_editor_project.json` containing the source document map and embedded asset bytes.
- Embedded-project import restores asset files, reconstructs the source `ExamDocument`, then the active editor copies its pages, title, subject and sheet settings into its own state and saves through the active editor's document identity.
- The source Document ID is therefore not adopted as the active record ID, but page/element IDs and question-group keys inside the imported payload are retained. The current pages are replaced, so this is not an append/merge operation.
- No ID remapping or reference-graph validation is performed in this path.

**Finding DC-EMBEDDED-IMPORT-IDENTITY-01:** the operation combines destination Document identity with imported source content identities. This is a replace-content operation and must be specified separately from restore, append/insert and duplicate. The identity mixture is not proof of a current collision, but it requires an explicit ownership/remapping contract before future merge operations.

### 22.5 Legacy import creates deterministic element IDs but no independent logical-question IDs

- Legacy import reads question text and both side-label values from the old XML preferences and creates an `ExamElement` for each imported question.
- Each element ID is generated as `legacy-<legacyDocumentId>-q-<questionIndex>`; `questionGroupId` is not populated.
- The question index increments across the imported pages of that legacy document, making the element ID stable for the same import ordering and source legacy ID.
- Re-importing the same legacy ID uses the same `legacy-<id>` Document ID and replaces that row through the database conflict policy.
- The importer does not preserve a source question ID because none is read from the inspected legacy structure. It must not be assumed that the deterministic imported element ID proves a durable source identity.

**Finding DC-LEGACY-IDENTITY-01:** legacy questions enter as individual visual elements with deterministic import-generated IDs and no explicit logical-question ID; their side-label strings are retained as strings.

### 22.6 Generic PDF extraction creates text/background elements, not logical questions

- Generic PDF extraction generates fresh UUIDs for extracted text elements and PDF background elements.
- Extracted text is stored as `type: 'text'`, not `type: 'question'`; no question-group identity or grade ownership is inferred.
- Depending on the selected option, imported pages replace the current page set or are inserted after the current page. The inserted-page path preserves the current Document ID and does not remap any logical-question graph because it does not create logical question entities from extracted text.

**Finding DC-PDF-EXTRACTION-IDENTITY-01:** generic PDF extraction imports visual text/background elements only; semantic question identity and grade linkage are not reconstructed.

### 22.7 Copy, reorder and move inventory

- No question-copy or duplicate action was found in the inspected `lib/` Dart source set.
- The question-management screen exposes add, edit and delete; it uses a normal list and has no reorder callback.
- The editor derives question order from page-array traversal and each page's `y)-sorted question elements; no independent persisted logical-order field was found.
- The canvas wraps elements in `GestureDetector`, but the inspected wrapper supplies no pan/drag callbacks. The geometry-tool page supports moving/resizing shapes inside its own drawing canvas; that is not movement or reordering of exam questions/elements in the document.
- No page reorder action was found in the inspected page-navigation UI; it selects a page by index and provides add/delete page actions.

**Finding DC-COPY-ORDER-MOVE-01:** question/document duplication, manual question/page reorder and document-canvas element dragging are not evidenced in the inspected production Dart UI. Geometry-shape manipulation is a separate tool-local behavior.

### 22.8 Consolidated requirements for the Document Core contract

1. Give Document, Page, logical Question, logical Part, visual Fragment/Element and Grade Record distinct ownership and identity semantics; do not reuse a visual element ID as an implicit permanent question ID.
2. Specify separate commands/contracts for restore-same-record, restore-as-copy, replace-content, append/insert, import-as-new-document and duplicate.
3. Specify whether IDs are preserved or regenerated for each operation, and remap every internal reference atomically when identities are regenerated.
4. Define a collision policy for backup restore and any import that combines source and destination content; never silently overwrite or alias unrelated identities.
5. Define ordering authority independently of visual `y) coordinates and page layout. If user-controlled reordering is supported, persist logical order and preserve it through reflow/page redistribution.
6. Define deletion/retention/cascade behavior for question parts, fragments, grades and assets.
7. Treat legacy import-generated IDs as provenance/compatibility identities unless a stronger source identity can be demonstrated from real legacy data.
8. Do not infer question semantics or grades from generic PDF text extraction without an explicit, reviewable conversion step.
9. Require real backup/legacy-document samples before finalizing migration and conflict behavior.

### 22.9 Next step and evidence boundary

The cross-file source inventory is complete for the 19 Dart files listed in §22.1. The next useful step is to reconcile these findings with the existing Document Core sections and the seven-engine ownership contracts, then prepare a single identity-and-lifecycle decision matrix for owner approval. No API/schema/UI or migration choice is approved by this inventory.

No tests, CI, APK build or runtime/device checks were performed.

---

## 23. Document identity and lifecycle decision matrix — owner review draft (2026-11-30)

**Status:** DRAFT RECOMMENDATION — not approved.  
**Purpose:** consolidate the source findings in §§19–22 into one reviewable matrix before freezing the Document Core contract. This section proposes semantics only; it does not authorize API, schema, UI, migration or implementation changes.

### 23.1 Entity identity and ownership matrix

| Entity | Recommended identity | Owner / relationship | What must not define its identity | Approval status |
|---|---|---|---|---|
| Document | Stable Document ID for the lifetime of that document record | Root aggregate; owns pages and document-scoped settings | Title, subject, creation timestamp, list position | Recommendation; pending |
| Page | Independent stable Page ID | Owned by one Document; has independent logical order and page properties | Current page index, array offset, physical sheet number | Recommendation; consistent with previously approved Document → Page separation |
| Logical Question | Independent stable Question ID | Owned by one Document; contains/owns ordered parts and visual fragments | Any one visual Element ID, current page, current y-coordinate or question number | Recommendation; pending |
| Logical Part / sub-question | Independent stable Part ID when it has independent content, order, grade or lifecycle | Owned by one Question; parent/child relation is explicit | Text position, line number or current visual fragment | Recommendation; pending |
| Visual Fragment / Element | Separate rendering/editing identity; may be regenerated by reflow if no external semantic reference depends on it | Represents part or question content on a page; references its semantic owner | Permanent Question identity or grade ownership | Recommendation; pending |
| Grade Record | Independent stable Grade Record ID, explicitly bound to a Question or Part ID | Owned by the grading domain; references semantic owner and grading policy | Positional index, visual fragment ID, side-label text or page coordinate | Recommendation; pending |
| Asset | Independent asset identity under E6 | Referenced by document-owned content; sharing/copy semantics governed by E6 | File path alone or copied element identity | E6 contract dependency; pending reconciliation |
| Logical order | Explicit persisted ordering value scoped to its owner collection | Question order within Document; Part order within Question; Page order within Document | y-coordinate, page assignment or generated question number | Recommendation; pending |

**Important distinction:** visual numbering, page assignment and rendered coordinates are projections of semantic order and layout. They must not silently become the authority for identity, grade ownership or logical order.

### 23.2 Lifecycle operation matrix

| Operation | Document ID | Page / Question / Part IDs | Fragment IDs | Grade identity and values | Status |
|---|---|---|---|---|---|
| Create new document | New | New for all created entities | New | New records only when grades are assigned | Recommended |
| Edit question/part content | Preserve | Preserve | May regenerate during reflow | Preserve owner binding and existing values unless teacher edits them | Recommended |
| Reflow / pagination | Preserve | Preserve | May regenerate or be recreated | No grade identity/value change | Recommended |
| Move question to another page | Preserve | Preserve | May regenerate as layout changes | Preserve grade owner and value | Recommended |
| Reorder questions or parts | Preserve | Preserve | No semantic identity change | Preserve grade owner and value | Recommended |
| Delete question/part | Preserve | Retire/delete target semantic identity according to retention policy | Remove or retire dependent fragments | Explicit cascade/retention policy required; never silently reassign grades | Open policy |
| Restore backup to same record | Preserve source ID | Preserve source IDs and references | Preserve source IDs unless fragment identity is explicitly non-semantic | Preserve records and values | Recommended; conflict handling open |
| Restore backup as independent copy | New | Regenerate all document-owned IDs and remap references | Regenerate/remap | New grade-record IDs; copied values policy open | Recommended |
| Replace current document content from imported project | Preserve destination Document ID | Recommended: allocate destination-scoped IDs for imported pages/questions/parts and remap references | Regenerate/remap | Preserve values only if their owners can be remapped unambiguously | Recommended; value policy open |
| Append/insert imported pages/questions | Preserve destination Document ID | New destination-scoped IDs for imported entities | New/remapped | Preserve only explicitly included, semantically valid grade data | Recommended |
| Import as a new document | New | New IDs for all document-owned entities | New/remapped | New grade-record IDs; values policy open | Recommended |
| Duplicate document | New | New IDs for all document-owned entities | New/remapped | New grade-record IDs; copy/reset value policy open | Recommended |
| Duplicate question/part | Preserve destination Document ID | New Question/Part IDs | New fragment IDs | Never share Grade Record identity; copy/reset value policy open | Recommended |

### 23.3 Cross-cutting invariants recommended for approval

1. **Identity is semantic, not visual.** Reflow, coordinate changes, page redistribution and display-number changes cannot change Document/Page/Question/Part identity.
2. **Order is explicit.** Page order, question order and part order are persisted semantic order; layout coordinates are derived presentation data.
3. **References are closed under copy/import.** Every copied entity reference must point to the copied graph or an explicitly shared external asset; no accidental reference to the source graph.
4. **Grades follow owners.** A grade belongs to a logical Question or Part, never to an index, visual fragment or page coordinate.
5. **Operations are atomic and retry-safe.** Identity remapping, asset reference changes and document persistence must succeed or recover as one operation; retry cannot duplicate the graph.
6. **Unknown legacy data is preserved.** Preserve raw values and provenance when semantics cannot be safely inferred; do not silently coerce side-label text into numeric grades.
7. **Restore is not import.** Restore recovers a record; replace-content/append import changes an existing record; duplicate creates a new record.
8. **E6 remains asset authority.** Document Core references assets through E6 identity/ownership rules and does not invent asset clone/share behavior.

### 23.4 Decisions reserved for the project owner

The following cannot be frozen by source inspection alone:

1. On a same-Document-ID restore conflict, are the only allowed outcomes **replace existing** or **recover as independent copy**, with no silent merge?
2. For replace-content and append/insert imports, should grade values be preserved by default when ownership is certain, or should teachers explicitly opt in to importing grades?
3. For duplicate document/question/part, should grade values be copied as initial values or reset to unset by default?
4. Should imports retain source provenance (source Document ID, import operation ID, timestamp and origin) for audit and recovery?
5. Does E6 require immutable shared assets, copied asset records, or a policy depending on the operation?
6. Should deleted semantic entities be hard-deleted, soft-deleted, or retained in a recoverable history/tombstone model? What retention boundary applies?
7. Is manual question/part reordering a required user capability, and should order be represented by integer positions, fractional/rank keys, or another explicit ordering contract?
8. Are all visible question subparts true semantic Part entities, or do some remain formatting-only fragments? The product's question-type contract must determine this distinction.

### 23.5 Recommended next review sequence

1. Owner reviews and accepts/rejects the identity and operation semantics in §§23.1–23.3.
2. Resolve the owner decisions in §23.4, with E6 and grading-engine dependencies explicitly consulted.
3. Reconcile the approved matrix against all seven engine ownership contracts and the existing Document Core sections.
4. Only after the complete contract is internally consistent, prepare the file-by-file implementation plan and migration evidence plan.
5. Implementation, tests, CI and APK work remain blocked until the owner approves the final roadmap and separately authorizes execution.

**No decision in this draft is approved merely by being recorded here.**


---

## 24. Cross-engine ownership reconciliation for Document Core identity and lifecycle — 2026-11-30

**Status:** Static specification reconciliation; engineering findings and boundary clarifications. This section does not approve the pending decisions in §23.4 and does not authorize implementation, schema changes, tests, CI or APK work.

**Controlling source:** `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` on `phase-2-engine-map`, reviewed at the fetched branch revision for this audit. Relevant sections: §§1–3, 4.5, 5.5, 6.5, 7.1 and 7.5, 8.0 and 8.14, 9.0–9.5 and 9.11, 10/15, 11, 13 and 14.1–14.12. The register itself distinguishes owner-approved requirements from proposed classifications and source findings.

### 24.1 Reconciled ownership matrix

| Document/Core concern | Domain or capability owner | Document Core responsibility | Boundary / evidence status |
|---|---|---|---|
| Document identity and canonical aggregate | Document Core | Own stable Document identity, canonical aggregate, document metadata and final accepted snapshot | Core is the sole final acceptance authority under register §1 and working §2. This is an architectural authority rule, not evidence that production currently implements it. |
| Page identity and collection membership | Document Core | Own Page identity, membership, uniqueness, order/integrity and accepted page records | E1 owns page workspace, geometry, camera and visual interaction. Current production model lacks a Page ID (§22.2). Stable Page ID remains a proposed Core contract in §23. |
| Page geometry and interaction | E1 | Validate accepted page/element geometry against Core invariants | E1 owns coordinate transforms, camera, hit testing, selection and generic transform interaction; it must not own canonical document acceptance or persistence (§4.5). Units/origin/precision remain open contracts. |
| Text source and structure | E2 | Admit versioned typed text payloads and preserve their identity/references in accepted state | E2 owns text source, blocks/runs, bidi, shaping, caret/IME, typography and measurement; Core does not implement text editing or shaping (§5.1, §5.5). TextBlock/TextRun is approved at specification level only; production integration/evidence remains open. |
| Mathematical expressions and matrices | E3 | Validate typed payload envelope, schema/version and references; accept only through Core | E3 owns math/matrix semantics, expression structures, symbolic operations and mathematical rendering contracts. It does not own question identity, page placement or persistence (§6.1, §6.5). Production integration is not evidenced by the preliminary source audit. |
| Geometry constructions | E4 | Validate typed geometry payload envelope and cross-document references | E4 owns construction semantics, constraints, measurements and geometry-specific operations; E1 owns generic placement/interaction. Standalone geometry tooling is not proof of an integrated semantic document object (§7.1, §7.5). |
| Chemistry content | E5 | Accept versioned typed chemistry objects and preserve validation status/provenance without reinterpreting scientific meaning | E5 owns chemistry authoring and domain semantics. Its approved C1–C4 specifications distinguish authoring, formula parsing, equation processing and validation; Core does not become a scientific validator. E5 production integration/evidence remains open (§8.0, §8.14, §8.8). |
| Asset identity, bytes and metadata | E6 | Store stable Asset references in canonical content and validate document-level reference integrity | E6 owns Asset IDs, intake, validation, managed bytes, metadata, resolution, variants and asset lifecycle. Core must not become a second asset registry or own physical file operations (§9.0–9.5). The accepted E6 contract and L1/L2/L3 approval are specification-level, not production implementation (§9.11–9.12). |
| Question, part and template semantics | E7 | Preserve stable semantic identities, relationships and typed references in accepted document state | E7 owns exam/question domain, hierarchy, content composition, marks and numbering. Core owns acceptance and document-wide integrity, not question-authoring UI or grading/numbering presentation (§13, §15.4, §15.8). The proposed typed E7 model is not yet an approved schema. |
| Question-to-asset relationship | E7 for the relation; E6 for the asset | Validate that each referenced Asset ID resolves according to the accepted reference policy | E7 decides question-level multiplicity, order and placement relation; E6 owns asset identity/bytes/lifecycle. The owner-approved product requirement supports multiple images per question and teacher-controlled placement (§13.3). |
| Question/part marks and grade ownership | E7 domain; grading capability logically separate within E7 | Validate stable ownership links and accepted values; preserve integer-only policy | Owner-approved E7 requirements specify optional integer-only marks, question/part marks, partial marks, manual/automatic distribution, totals and non-scored items (§13.4). Grade identity and the final record schema remain part of the §23 proposal, not an approved schema. |
| Numbering and displayed labels | E7 | Preserve numbering configuration and semantic owner links; do not use displayed number as identity | Optional automatic/manual numbering and supported styles are owner-approved (§13.5). Displayed numbers are projections, not persistent IDs. |
| Visual fragments and pagination | Page Flow cross-engine; E7 owns semantic question/part continuity; content engines own their source | Validate fragment-to-owner references, page membership and accepted reflow result | Page Flow consumes E1 page constraints, E2 measurements and E7 logical questions; it is not E1-only or E7-only (§11.2, §14.4). Exact fragment identity and lifecycle remain open in §23.4. |
| Mutation dispatch and history | Command & History | Accept/reject candidate canonical state and provide the accepted result to the coordinator | Command & History owns dispatch, grouping, undo/redo and history; it must not become a second acceptance authority. Production gateway/history is not evidenced (§14.2). |
| Durable document storage | Persistence | Supply accepted snapshots and schema metadata for storage | Persistence owns database transactions, storage and recovery, but must not accept unvalidated candidate state. Current direct-save paths bypass Core (§14.1–14.3). |
| Backup, restore and import orchestration | Shared Backup/Restore with E6 and Persistence; Core owns final acceptance | Validate the resulting document graph and accept the restored/imported candidate | E6 supplies asset manifest/bytes; Persistence owns durable transaction/recovery; Command & History coordinates mutation; Core owns final document validity. Existing flows do not demonstrate this complete hand-off (§9.4, §14.1–14.3, §22). |
| PDF & Print | Shared PDF & Print | Provide accepted canonical document state and stable references | PDF & Print owns output composition, page mapping and printing; it consumes E2–E6 adapters and E6-resolved assets. Current raster capture is not an independent semantic renderer (§14.5, §14.11). |

### 24.2 Cross-engine lifecycle authority chain

The register's ownership rules imply the following target hand-off. This is a contract-level reconciliation, not a claim that the production path already exists:

1. **Domain proposal:** E1–E7 (or an import/recovery operation) creates a candidate change using the identity and typed payload rules of the relevant domain owner.
2. **Resource preparation:** where assets are involved, E6 acquires/validates/stages bytes and provides stable Asset IDs; it does not commit question or document semantics.
3. **Mutation coordination:** Command & History groups the logical operation and owns preview/commit/cancel and undo/redo semantics.
4. **Canonical acceptance:** Document Core validates document-wide invariants, typed payload envelopes, identity uniqueness, page membership, question/part relationships and asset references. It is the sole final acceptance authority.
5. **Durable commit:** Persistence stores the accepted snapshot and coordinates its own database/recovery transaction. Cross-store asset/document failure handling must not leave accepted references to missing or unregistered assets.
6. **Derived presentation:** E1, Page Flow and PDF & Print consume accepted state and domain-engine measurements/rendering adapters. Derived coordinates, page fragments and displayed numbering do not replace semantic identity.

**Important separation:** E6 staging may precede Core acceptance so bytes are available for reference validation, but an unaccepted candidate must not become a permanent document reference. Cancellation/failure requires safe cleanup or retention according to the approved E6 and history policies. The exact transaction/rollback mechanism remains an implementation contract to be specified; it is not decided here.

### 24.3 Identity and lifecycle conflict checks against §23

| §23 proposal | Reconciliation result | Disposition |
|---|---|---|
| Document is the root aggregate with stable identity | Consistent with Core's canonical aggregate and sole acceptance role | Retain as recommendation; no new owner decision required by this crosswalk |
| Page has independent identity/order | Consistent with Core owning page collection/integrity and E1 owning page geometry | Retain as recommendation; Page ID is absent in current production model |
| Question and Part have semantic identities independent of fragments | Consistent with E7 ownership of question hierarchy and numbering; fragments are layout projections coordinated by Page Flow | Retain as recommendation; exact Part-versus-formatting-fragment classification remains open |
| Visual Fragment/Element identity may differ from semantic owner | Consistent with E1 rendering and Page Flow fragmentation; E7 retains semantic ownership relation | Retain as recommendation; whether fragment IDs survive reflow is not settled by the cross-engine register |
| Grade Record binds to Question/Part, not index or visual fragment | Consistent with E7 marks policy and the grade-integrity investigation | Retain as recommendation; record schema, deletion/retention and migration mapping remain open |
| Asset has independent identity under E6 | Directly consistent with E6's stable Asset ID rule | Asset identity authority is established by E6; sharing/copy behavior must follow its accepted contract and must not be invented by Core |
| Logical order is explicit and independent of y/page assignment | Consistent with E7 semantic order and Page Flow's cross-engine role | Retain as recommendation; representation and whether/where manual reorder is a required capability remain owner decisions |
| Restore, replace-content, append/insert, import-as-new and duplicate are distinct operations | Consistent with shared lifecycle boundaries; current backup/PDF/legacy paths demonstrate materially different behaviors | Retain; conflict resolution and ID-remapping details remain owner decisions |
| Copy/import references are remapped atomically | Required by E6 reference integrity and Core graph validation | Retain as recommendation; exact transaction protocol remains open |
| Grades preserved only when ownership is unambiguous | Consistent with grade-integrity and legacy-preservation constraints | Do not convert into a default product policy; owner must decide import/duplicate value behavior in §23.4 |
| Deletion cascades/retention | E6 reference-aware deletion and Command & History recovery impose dependencies | Keep open; Core must not select hard-delete/soft-delete/tombstone policy without owner decision and retention-contract reconciliation |

### 24.4 Confirmed architecture gaps and contradictions to carry forward

1. **Core acceptance gap:** shared-system audit §14.1 reports no production Core acceptance service; editor, creation, legacy import and backup restore paths can save directly. This is a production architecture gap, not a reason to assign acceptance to any engine.
2. **Mutation/history gap:** §14.2 reports no production command dispatcher or undo/redo lifecycle. The target contract must keep Command & History separate from Core acceptance.
3. **Typed-content gap:** current generic `ExamElement.type/content` does not yet establish the typed E2–E7 payload and reference contracts required by Core.
4. **Asset-reference gap:** current path-based image handling is not the approved E6 stable-ID lifecycle. Core must not normalize paths into a guessed Asset identity without the E6 migration contract.
5. **Question-identity/order gap:** current `questionGroupId` is a grouping convention, not a first-class Question aggregate; logical order remains coupled to page traversal and y-coordinate in the audited production source (§22, register §15.13).
6. **Page Flow gap:** current question-only reflow does not demonstrate typed cross-engine measurement, logical fragmentation or a shared continuation protocol (§14.4 and §11).
7. **PDF/output gap:** raster capture and fixed A4 output do not demonstrate a semantic renderer consuming accepted canonical state (§14.5).
8. **Import/restore atomicity gap:** backup and embedded-PDF flows restore asset files and document state through separate operations; no encompassing transaction/rollback or Core acceptance was evidenced in the inspected paths (§14.12 and §22).
9. **Legacy evidence gap:** synthetic fixtures do not establish authentic historical database migration. Legacy side labels and positional grade representations must remain raw/traceable until real samples and ownership mappings justify conversion.

### 24.5 Evidence scope and limits

- This was a read-only review of the controlling seven-engine register on `phase-2-engine-map` and reconciliation against the current Document Core working ledger, especially §§2, 8, 19–23.
- It is a specification-to-specification ownership reconciliation plus use of source-audit findings already recorded in those documents. It is not a fresh full source-code audit of every E1–E7 implementation path.
- The engine register contains both current and historical/superseded sections. This reconciliation uses the current controlling entries identified by the register's own authority labels, including E5 §8.0/§8.14, E6 §9.11/§9.12 and E7 §§13/15; historical entries are not treated as current authority where superseded.
- Owner-approved product requirements are distinguished from proposed E7 model details, proposed engine maturity classifications and unresolved §23.4 choices.
- No application source, schema, tests, CI workflow or APK was changed or executed. No runtime, physical-device, PDF fidelity or printer evidence was produced.

### 24.6 Result and next gate

**Result:** §23's semantic identity direction is broadly compatible with E1–E7 and the five shared-system boundaries, provided the contract explicitly separates (a) semantic ownership, (b) mutation coordination, (c) Core acceptance, (d) persistence, and (e) derived layout/output. No cross-engine ownership collision was found that requires moving canonical question/grade ownership out of E7 or asset lifecycle out of E6.

**Not closed:** §23.4 owner decisions; exact Page/Question/Part/Fragment/Grade schemas; order representation; restore conflict policy; import/duplicate grade-value policy; provenance; deletion retention; E6 asset-sharing behavior; and transaction/rollback mechanics.

**Next audit step:** produce a focused contradiction-and-invariant review of §§23–24 against the already recorded Document Core lifecycle, restore/import and grade-integrity findings. The output should identify which statements are true invariants, which are operation-specific policies, which depend on E6/Command & History/Persistence contracts, and which require explicit owner choice. Do not turn the result into an implementation plan until the owner approves the final roadmap.

No code, tests, CI, APK or runtime verification was performed.


---

## 25. Contradiction and invariant review of the identity/lifecycle matrix — 2026-11-30

**Status:** Engineering classification for owner review. This section refines the status of statements in §§23–24; it does not approve unresolved product policies or implementation mechanisms.

### 25.1 Classification rules

- **Invariant:** must hold for any valid representation or operation within the approved product scope.
- **Operation contract:** defines how a named operation affects identities/references; it does not imply that the user-facing operation itself is approved or implemented.
- **Owner policy:** a product choice that source inspection or cross-engine architecture cannot settle.
- **Implementation mechanism:** a technical means of satisfying an invariant/contract; it remains open until separately specified and authorized.
- **Evidence requirement:** proof needed before a migration or implementation can be accepted.

### 25.2 Statements that should be treated as invariants

| Statement | Classification | Why it is invariant | Qualification |
|---|---|---|---|
| Document identity is not title, subject, list position or filename | Invariant | Document is the root record and identity must survive ordinary metadata edits | Current model already has Document ID; accepted-state rules still require Core |
| Page has identity independent of its current index | Invariant / owner-approved Page separation | The owner-approved Document → Page decision requires an independently identified Page and independent ordering | Page ID is absent in the current production model; this is a target contract, not an implementation claim |
| Question identity is independent of page, y-coordinate, fragment and displayed number | Invariant / owner-approved E7 product requirement | E7 requires a structured question with stable identity and parent-child relationships independent of visual position, numbering and page location | Current questionGroupId is only a grouping convention; the first-class Question schema remains to be specified |
| Parent-child question/part relationships must survive layout and numbering changes | Invariant | E7's approved structured-question requirements require explicit main-question/subordinate-part relationships | Exact arbitrary nesting depth and Part-vs-formatting-fragment classification remain open |
| Grade ownership follows semantic Question/Part, not list index or fragment | Invariant | E7 marks attach to questions/parts; index/visual ownership is incompatible with stable question identity and reorder/reflow | Grade Record entity ID/schema remains proposed; legacy mapping needs authentic data |
| Marks are optional and integer-only | Invariant / owner-approved product requirement | E7 §13.4 explicitly excludes fractional/decimal marks and does not force grading on every question/exam | This does not decide import/duplicate value policy |
| Displayed numbering is not persistent identity | Invariant / owner-approved product requirement | E7 §13.5 makes numbering optional and configurable; changing style must not change identity | Collision validation and manual-number policy remain detailed open specifications |
| Asset identity is independent of path, filename, URI, question and element IDs | Invariant / owner-approved E6 contract | E6 §9.0 and §9.3 require stable Asset IDs and managed-byte identity | E6 owns physical lifecycle; Core validates document references only |
| Question-to-asset relation is owned by E7; asset lifecycle by E6 | Invariant / owner-approved boundary | The E7 and E6 cross-engine contracts explicitly separate relation/cardinality from bytes/identity | Shared-vs-copied reference policy must follow E6's accepted contract; do not infer it here |
| Reflow and page redistribution do not change semantic Document/Page/Question/Part identity | Invariant | Layout is derived; semantic ownership cannot depend on current page assignment or y-coordinate | Fragment recreation/identity behavior is a separate contract |
| Every candidate mutation is finally accepted or rejected by Document Core | Invariant / controlling architecture rule | Register §1 and working §2 define Core as the sole final document-state acceptance authority | This does not make Core the command dispatcher or persistence engine |
| Engines do not write accepted document state directly to Persistence | Invariant / controlling boundary | Domain engines propose typed changes; Command & History coordinates; Core accepts; Persistence stores accepted state | Existing direct-write paths are gaps, not alternate valid authority |
| Accepted content references must not silently point to missing/unregistered assets | Invariant | E6 integrity and Core reference validation require reference safety | Exact cross-store transaction/rollback mechanism remains open |
| Legacy values whose meaning is uncertain must not be silently coerced or discarded | Invariant / legacy-preservation rule | Grade and side-label investigations show ambiguous historical representations | A conversion requires explicit mapping evidence and authentic samples |

### 25.3 Operation contracts versus product capabilities

| Operation in §23 | What can be specified as an invariant/contract now | What is not thereby approved |
|---|---|---|
| Reflow / pagination | Preserve semantic owner IDs, grade ownership, asset relations and logical content order; regenerate only derived layout/fragment data under the fragment contract | Any particular fragmentation algorithm, page limit or UI behavior |
| Move content/image within a question | Preserve Question/Part and Asset identities; update only placement/ordering metadata through the owning contracts | Any unconstrained drag model beyond the owner-approved image placement requirement |
| Move an entire question between pages | If supported, preserve Question/Part/Grade/Asset identity and update page/fragment references | A dedicated whole-question move capability or its UX |
| Reorder questions/parts | If supported, update explicit semantic order without changing identity, grade ownership or child relationships | Manual reorder as a required UI capability, ordering algorithm or collision policy |
| Delete a visual fragment | Must not silently delete the semantic Question/Part or grade unless the fragment is the final representation and an explicit semantic delete is requested | Whether fragment-level delete exists and its exact effect |
| Delete a Question/Part | Must not reassign its grades/assets to another semantic owner; dependent records/references require an explicit retention/cascade result | Hard delete vs soft delete vs tombstone/history and retention duration |
| Restore backup to same record | Restore semantics must be distinct from import/duplicate; accepted result must satisfy Core and asset integrity | Same-ID conflict resolution, overwrite confirmation and recovery-as-copy choices |
| Replace content / append / insert | Must preserve destination Document identity; imported identity/reference handling must be explicit and collision-safe | Whether grades are imported by default or require teacher opt-in |
| Import as new / duplicate | New independent document/semantic identities and closed reference graph are required if the result is an independent copy | Whether marks are copied as initial values or reset |
| Undo / redo | Restore the prior accepted semantic state and keep any assets needed by reachable history entries | History depth, persistence of history, pruning and exact retention duration |
| PDF export | Consume accepted canonical state and resolved assets; rendering/numbering must not become a new identity authority | Exact renderer, vector/raster fallback, physical-print tolerances and export layout details |

### 25.4 Owner policies that remain genuinely unresolved

The following remain owner decisions, not technical deductions:

1. **Restore conflict:** same Document ID already exists — replace, recover as copy, or another explicitly selected behavior. Silent merge is not justified by current evidence.
2. **Grade import policy:** for replace-content and append/insert, preserve grades when ownership is proven, or require an explicit teacher choice.
3. **Duplicate grade policy:** copy mark values as initial values or reset them; in either case Grade Record identity must not be shared.
4. **Provenance:** whether all import/restore/duplicate operations retain source Document ID, operation ID, timestamp and origin, and which provenance fields are mandatory.
5. **Deletion/retention:** semantic Question/Part/document deletion policy and history/tombstone retention. E6's asset-retention rules do not automatically settle document/question retention.
6. **Question/Part nesting:** whether nested subparts may be recursive or only one level, and which templates need a semantic Part rather than a formatting-only fragment.
7. **Manual reordering:** whether teacher-controlled question/part reorder is a required capability; semantic order itself must still be explicit and stable independently of layout.
8. **Asset sharing/copy:** whether a copied question/document shares immutable Asset IDs or creates independent asset records/copies, subject to the accepted E6 contract.
9. **Restore UI and conflict recovery:** exact teacher-facing options and safeguards.
10. **Operation availability:** whether whole-question move, fragment deletion, question duplication and other lifecycle operations are exposed in the product; defining safe semantics does not authorize the feature.

### 25.5 Implementation mechanisms that must not be mistaken for invariants

- Integer order positions, fractional/rank keys, linked ordering or another ordering algorithm are alternative mechanisms; the invariant is stable semantic order independent of y/page position.
- A database transaction, staged files plus journal, two-phase protocol or compensating cleanup are possible mechanisms; the invariant is no accepted document reference to absent/unregistered assets and recoverable failure.
- UUIDs are a possible ID-generation mechanism, not the identity contract itself.
- Immutable snapshots, deep copies or persistent data structures are possible means of preventing mutation leakage; the invariant is that accepted state cannot be altered outside the acceptance lifecycle.
- A tombstone, soft-delete flag or append-only event is a possible retention mechanism; no one mechanism is approved here.
- A stable fragment ID across reflow is not automatically required if fragments are purely derived and no durable external reference depends on them. If history, annotations or cross-engine references depend on fragment identity, the contract must preserve or remap those references explicitly.

### 25.6 Corrections and refinements to §23

1. Page identity and independent Page ordering are not merely an unapproved convenience: they align with the earlier owner-approved Document → Page separation decision. The implementation fields and exact ordering mechanism remain open.
2. Stable Question identity, explicit question hierarchy, marks ownership and numbering independence are owner-approved E7 product requirements. The detailed Question/Part/GradeRecord schema remains proposed.
3. Asset identity under E6 is an established owner-approved boundary; §23 should not imply that Core may choose an alternate asset identity or storage model.
4. A separate Grade Record ID is a reasonable proposal, not yet an owner-approved data-schema decision. The semantic owner relationship is the invariant; the record shape is open.
5. “Explicit logical order” means the semantic sequence is not derived from y-coordinate or current page index. It does not by itself approve manual reorder controls or a particular rank-key representation.
6. The operation matrix in §23 describes target semantics where an operation exists. It must not be read as approval to add every listed operation to the product.
7. Atomicity is an outcome requirement across accepted document/asset references; the transaction protocol, ordering of physical writes and recovery implementation remain open engineering contracts.

### 25.7 Audit conclusion and next gate

The §23 direction has no fundamental conflict with the seven-engine ownership map after the distinctions above are applied. The main correction is status precision: some identity/ownership rules are already owner-approved product or architecture requirements; several entity schemas and lifecycle policies are still proposals; and several rows describe safe semantics for hypothetical operations rather than approved user-facing features.

The next gate is owner review of the unresolved policies in §25.4 together with §23.4. After that review, the Document Core contract can be consolidated without accidentally converting an engineering recommendation into a product decision.

No application code, schema, tests, CI, APK or runtime verification was changed or performed.


---

## 26. Document Core — expanded three-level capability and acceptance framework (2026-11-30)

**Status:** Expanded audit specification for owner review. This section replaces the brevity of the initial level summary in §4 for detailed audit planning; it does not silently approve proposed requirements, authorize implementation, or claim test execution. The comprehensive register remains the controlling record. Level boundaries follow the provisional shared-system vocabulary in register §14.7: L1 minimum integrated foundation, L2 complete foundational/release-scope capability, L3 production maturity and future readiness.

### 26.1 Level separation and cumulative rules

| Level | Purpose | What it proves | What it does not prove |
|---|---|---|---|
| **L1 — Minimum Integrated Foundation** | Establish one safe canonical document lifecycle for the minimum supported document workflow | A document can be constructed/read, validated, accepted, saved, reopened and rejected deterministically through one authority without bypasses or silent corruption | Complete E1–E7 domain coverage, full historical migration, advanced recovery or scale maturity |
| **L2 — Complete Foundational Core** | Complete the canonical model and lifecycle across all approved release-one domains and operations | Stable semantic identity, typed cross-engine content, reference integrity, versioned migrations, import/restore/reflow lifecycle and recoverable persistence are specified and verified end-to-end | Unapproved product features, collaboration, cloud sync or speculative future capabilities |
| **L3 — Production Maturity and Future Readiness** | Demonstrate operational robustness, diagnosability, safe evolution and measured behavior at production scale | Core remains diagnosable, recoverable, performant and safely extensible under defined stress/failure/version scenarios | Any new user-facing feature merely because it is technically possible |

Levels are cumulative: L2 includes all applicable L1 guarantees; L3 includes the accepted L1/L2 contract plus separately approved maturity criteria. A level cannot be passed by counting documents, classes or authored tests. Each criterion needs a defined owner, source/contract, acceptance evidence and status. A criterion that is only proposed remains proposed even if its technical rationale is strong.

### 26.2 L1 — Minimum Integrated Foundation

**Objective:** establish Document Core as the only authority that accepts or rejects canonical document state, and connect the minimum supported workflow to Persistence without direct-write bypasses.

#### L1 functional scope and completion criteria

| ID | Required capability | Completion criterion | Current audit disposition |
|---|---|---|---|
| DC-L1-01 | Canonical root document envelope | Document identity, metadata, schema version, ordered page collection and document-scoped settings have one canonical representation | **Partial:** ExamDocument exists; it is a generic serializable carrier |
| DC-L1-02 | Minimum stable identity | Document, Page and visual Element identities have explicit type, uniqueness scope, requiredness and reference rules; page identity is independent of page index | **Not met:** Page ID absent; Element ID exists; Question is not first-class |
| DC-L1-03 | Canonical construction/deserialization boundary | New, opened and deserialized documents enter the same Core validation/admission path before becoming active canonical state | **Not evidenced:** constructors/fromMap and editor paths do not show a Core admission service |
| DC-L1-04 | Sole mutation acceptance | Every production mutation source submits a candidate to one Core validate/accept/reject boundary; no editor/import/restore path can commit around it | **Not met:** direct editor, new-document, legacy-import and backup-restore saves were traced |
| DC-L1-05 | Minimum invariant catalogue | Required fields, identity uniqueness, valid page membership, finite geometry, positive dimensions, supported discriminators and basic reference integrity have deterministic rules | **Not met:** no central validator found in inspected source |
| DC-L1-06 | Safe typed-content admission | Unknown/unsupported content cannot be silently mistaken for another type; the minimum envelope has explicit discriminator and payload version or a safe opaque-preservation rule | **Not met:** generic string type/content model |
| DC-L1-07 | Coordinate compatibility baseline | Coordinate unit, origin, axes, precision, bounds and legacy defaults are explicit; existing page dimensions are not silently reinterpreted | **Open:** 595×842 defaults and custom/fractional legacy values require an approved compatibility contract |
| DC-L1-08 | Deterministic serialization | Accepted state serializes and deserializes deterministically; malformed or unsupported input has defined reject/preserve behavior | **Partial:** toMap/fromMap exist; deterministic invalid-input behavior and Core acceptance are not evidenced |
| DC-L1-09 | Version separation | Database schema version and document schema version have distinct definitions, compatibility responsibilities and upgrade rules | **Partial:** DB v2 and document schemaVersion 1 exist; coordinated policy is not established |
| DC-L1-10 | Persistence hand-off | Persistence accepts only Core-accepted snapshots and reports commit failure without exposing a partially accepted state | **Not met:** current database save accepts an ExamDocument directly; no Core snapshot boundary |
| DC-L1-11 | Minimum asset-reference safety | A document cannot be accepted with a reference that is known to be malformed or unresolved under the minimum supported asset contract | **Not met:** current path-based fields and restore flow do not show E6 AssetId/Core reference validation |
| DC-L1-12 | Minimum compatibility preservation | Legacy fields not yet understood are preserved or rejected explicitly; no silent deletion, numeric coercion or coordinate reinterpretation | **Partial/open:** synthetic fixtures exist; authentic historical corpus is absent |
| DC-L1-13 | Acceptance/rejection observability | Core returns structured acceptance or rejection information sufficient for callers to handle invalid candidates without mutating the prior accepted state | **Not evidenced:** no shared result contract found |
| DC-L1-14 | Minimum evidence | Positive, negative, serialization, save/reopen and bypass-prevention tests are authored and executed against the Core boundary | **Not met:** existing model/DB tests are not Core acceptance tests; no tests were run in this audit |

#### L1 minimum acceptance suite — specification only

| Test ID | Scenario | Required result |
|---|---|---|
| DC-L1-T01 | Construct a minimum valid new document | Core accepts a canonical document with required metadata and a valid initial page |
| DC-L1-T02 | Deserialize a valid supported document | The same canonical values and identities are reconstructed without silent reinterpretation |
| DC-L1-T03 | Duplicate Document, Page or Element identity within the defined uniqueness scope | Core rejects the candidate with a deterministic identity error |
| DC-L1-T04 | Missing/empty required identity or required envelope field | Core rejects or invokes an explicitly approved legacy adapter; it does not invent a semantic identity silently |
| DC-L1-T05 | NaN/infinite coordinates, non-positive dimensions or invalid page membership | Core rejects the invalid candidate and preserves the prior accepted state |
| DC-L1-T06 | Unsupported content discriminator or malformed typed envelope | Core rejects or preserves as an explicitly opaque compatible payload; it does not reinterpret as another domain type |
| DC-L1-T07 | Save and reopen a Core-accepted document | All supported canonical values, ordering and identities round-trip exactly |
| DC-L1-T08 | Attempt a direct editor/import/restore persistence bypass | The production architecture prevents the bypass or the path is explicitly blocked pending integration |
| DC-L1-T09 | Database schema version differs from document schema version | The correct independent migration/compatibility path is selected |
| DC-L1-T10 | Persistence commit fails | No partially accepted canonical state is exposed; caller receives a defined failure outcome |
| DC-L1-T11 | Document references an invalid/missing asset | Core rejects or applies the explicitly approved missing-asset state; it never silently drops the reference |
| DC-L1-T12 | Open and save a supported legacy-shaped document | Recoverable values remain unchanged and unknown values are preserved or explicitly rejected |

**L1 exit gate:** all applicable DC-L1 criteria have an approved contract; all production mutation/read admission and persistence paths are inventoried; every mutation reaches one Core authority; required positive/negative tests are authored and executed; supported legacy behavior has representative fixtures. Until then L1 remains **NOT MET**.

### 26.3 L2 — Complete Foundational Core

**Objective:** establish complete identity, typed-content, cross-engine reference and lifecycle integrity for the approved release-one scope across E1–E7 and the shared systems.

#### L2 functional scope and completion criteria

| ID | Required capability | Completion criterion | Current audit disposition |
|---|---|---|---|
| DC-L2-01 | Complete typed domain envelopes | Approved versioned payload contracts exist for all in-scope E1–E7 document content; Core validates envelope integrity without taking over domain semantics | **Not met:** generic ExamElement payload remains |
| DC-L2-02 | Stable Page identity/order | Every page has a stable identity and explicit logical order independent of array index and page rendering position | **Not met:** Page has no ID; order is array position |
| DC-L2-03 | Stable logical Question identity | Each logical question has a stable ID independent of fragment, page, y-coordinate, list index and display number | **Not met:** questionGroupId is optional metadata, not a first-class entity |
| DC-L2-04 | Logical Part hierarchy | Semantic parts have stable IDs, explicit parent/owner relationships and independent order; formatting-only fragments are not misclassified as parts | **Not met/open:** no Part model; product question-type contract must define semantic boundary |
| DC-L2-05 | Fragment ownership and continuity | Each visual fragment resolves to exactly one semantic owner and page; reflow/regeneration cannot change question/part identity or grade ownership | **Not met:** segment metadata exists, but complete ownership and production lifecycle are absent |
| DC-L2-06 | Explicit semantic ordering | Page, question and part order have independent authoritative representations; layout coordinates and display numbering are projections | **Not met:** current order derives from page-array traversal and y-coordinate |
| DC-L2-07 | Cross-domain reference integrity | Core validates all document-local relationships and typed references across E1–E7; domain-specific validity remains with the domain owner | **Not met:** no central graph/reference validator |
| DC-L2-08 | E6 AssetId integration | Canonical content references stable Asset IDs; Core validates reference existence/ownership status while E6 owns bytes, metadata, variants and physical lifecycle | **Not met:** path-based references; no complete AssetId integration evidenced |
| DC-L2-09 | Question/Part grade ownership | Marks bind to stable Question/Part owners; one canonical source of truth; optional integer-only marks and approved derived totals remain consistent through structural mutations | **Not met:** no Grade Record/owner model in current production schema; legacy positional/side-label representations need migration |
| DC-L2-10 | Import/restore/duplicate operation contracts | Restore, restore-as-copy, replace-content, append/insert, import-as-new and duplicate have explicit identity, remapping, grade and asset-reference semantics | **Partial specification:** §20/§23 proposals exist; owner policies remain open |
| DC-L2-11 | Reference remapping | Copy/import creates a complete old→new identity mapping and rewrites every internal reference before acceptance; no source-graph aliasing or collisions | **Not met:** embedded-project import retains source page/element/group IDs; no complete remapping |
| DC-L2-12 | Versioned document migrations | Explicit document-schema migration chain, supported-version matrix, unknown-future-version policy, non-destructive adapters and idempotence rules exist | **Not met:** no document migration dispatch evidenced |
| DC-L2-13 | Authentic legacy compatibility | Real anonymized database/backup/export corpus covers supported historical shapes, including legacy grade/side-label semantics and asset references | **Not met:** available legacy fixtures are synthetic |
| DC-L2-14 | Snapshot isolation | Accepted snapshots cannot be mutated by callers after acceptance; nested collections/payloads have enforceable isolation semantics | **Not evidenced:** current model does not establish deep immutability/isolation |
| DC-L2-15 | Atomic mutation coordination | Command & History coordinates one logical mutation; Core accepts/rejects canonical candidate; Persistence commits accepted state; E6 asset staging/reference effects have recoverable failure semantics | **Not met:** no production command/history or cross-resource transaction boundary evidenced |
| DC-L2-16 | Reflow integration | Page Flow consumes domain measurements and semantic order, produces fragment/page assignments, and submits a candidate through Core without altering semantic identity | **Not met:** current question-only reflow is not a cross-engine canonical flow |
| DC-L2-17 | Restore and recovery integrity | Backup restore and embedded-project import validate document and asset graph, resolve conflicts according to owner policy, and recover safely from partial failure | **Not met:** assets are written before document save without observed encompassing transaction/rollback |
| DC-L2-18 | Delete/retention integrity | Delete semantics cover semantic owners, parts, fragments, grade records, asset references and history without orphaning or silent reassignment | **Open/not met:** owner retention policy and E6/history contracts unresolved |
| DC-L2-19 | PDF/output consistency | PDF & Print consumes accepted canonical content and resolved assets; numbering, text and semantic ownership match canonical state | **Not met:** current raster/fixed-A4 path does not establish semantic renderer parity |
| DC-L2-20 | Full release-scope acceptance evidence | Cross-engine tests cover create/edit/reorder/move/reflow/delete/import/restore/duplicate/migration/save-reopen and failure recovery | **Not met:** specified cases exist in fragments (e.g. E7-CORE-T01…T08) but no complete executed Core suite |

#### L2 acceptance suite — specification only

| Test ID | Scenario | Required result |
|---|---|---|
| DC-L2-T01 | Create/edit a logical question and its semantic parts | Stable IDs and parent-child links are assigned and retained through edit/save/reopen |
| DC-L2-T02 | Reorder questions and parts | Only semantic order changes; IDs, parent links and grade owners remain unchanged |
| DC-L2-T03 | Move a question/part across pages | Semantic identities and all owned data remain unchanged; page/fragment links update correctly |
| DC-L2-T04 | Reflow a long question into multiple visual fragments/pages | Fragments resolve to the same logical owner; no new Question/Part or grade transfer is introduced by layout |
| DC-L2-T05 | Regenerate visual fragments | All external semantic references are preserved or explicitly remapped; logical owners remain stable |
| DC-L2-T06 | Attach multiple images/assets to one question and reorder/position them | Every relation points to a stable E6 Asset ID; image order/placement follows the E7 content relation; bytes remain E6-owned |
| DC-L2-T07 | Create and edit question-level and part-level integer marks | Each mark resolves to exactly one semantic owner and follows the approved question/part grading mode |
| DC-L2-T08 | Calculate section/exam totals with excluded and unset marks | Totals derive only from accepted grade data and the approved integer-only calculation rules |
| DC-L2-T09 | Duplicate a question/document | All copied semantic IDs and grade-record IDs are new; copied/reset values follow the owner-approved policy; no source references leak |
| DC-L2-T10 | Import pages/questions into an existing document | Destination Document ID is preserved; imported document-local identities are remapped; references remain closed |
| DC-L2-T11 | Restore a backup with matching Document ID | Explicit conflict policy is followed; the resulting document and asset graph are internally consistent |
| DC-L2-T12 | Restore/import with missing, corrupt or duplicate assets/IDs | The operation rejects or recovers according to the approved policy; no partial accepted graph or silent reference loss |
| DC-L2-T13 | Migrate every supported historical document version | All recoverable fields and relationships are preserved; unknown fields follow the approved opaque-preservation/rejection rule |
| DC-L2-T14 | Repeat migration/open/save multiple times | Migration is idempotent; no duplicated entities, changed IDs or shifted grade associations |
| DC-L2-T15 | Mutate a caller-owned object after Core acceptance | Accepted snapshot remains unchanged |
| DC-L2-T16 | Fail during asset staging, Core acceptance or Persistence commit | The operation leaves a defined recoverable state; no accepted dangling asset reference or half-imported document |
| DC-L2-T17 | Delete a Question/Part with dependent grades, fragments and assets | Approved deletion/retention rules are applied; no orphan or reassigned semantic data remains |
| DC-L2-T18 | Export accepted document to PDF and compare semantic content/order | PDF output reflects accepted text, question hierarchy, numbering, marks and resolved assets |
| DC-L2-T19 | Open/save a legacy document with positional grade list and side labels | Legacy values are preserved and mapped only where ownership is provable; no positional guessing |
| DC-L2-T20 | Reject stale or conflicting cross-engine mutation | Prior accepted state remains unchanged and the caller receives a deterministic conflict/rejection result |

**L2 exit gate:** all approved release-one E1–E7 payloads and relationships have stable contracts; all applicable DC-L1 and DC-L2 invariants are implemented and verified; authentic migration evidence exists; import/restore/reflow/asset/document persistence failure cases are tested; all owner policies that affect data loss or identity are decided. L2 remains **NOT MET**.

### 26.4 L3 — Production Maturity and Future Readiness

**Objective:** define a bounded maturity layer that hardens the accepted L1/L2 Core contract. L3 must not be used to smuggle unapproved user-facing features into release scope.

The register's shared-system crosswalk marks L3 Core as not assessable because its exact acceptance budget is not separately specified. The criteria below are therefore a **proposed maturity framework**, not approved release requirements. Owner approval is required before treating any criterion as mandatory.

#### Proposed L3 maturity domains

| ID | Maturity domain | Proposed completion criterion | Current evidence/disposition |
|---|---|---|---|
| DC-L3-01 | Schema evolution governance | Published compatibility matrix, migration diagnostics, staged rollout/rollback rules and explicit support window for old/new document versions | **Not evidenced; proposal** |
| DC-L3-02 | Recovery and integrity diagnostics | Detect malformed documents, missing assets, broken references and interrupted writes; provide actionable repair/recovery reports without silent destructive repair | **Not evidenced; proposal** |
| DC-L3-03 | Large-document performance | Defined representative corpus and measurable load/validation/serialization/reflow latency and memory budgets | **Not specified; proposal** |
| DC-L3-04 | Incremental validation | Safe dependency-aware validation that avoids unnecessary full-document work while preserving equivalence with full validation | **Not specified; proposal** |
| DC-L3-05 | Observability and diagnostics | Structured error taxonomy, operation correlation IDs, migration/recovery logs and privacy-safe diagnostics sufficient to reproduce failures | **Not specified; proposal** |
| DC-L3-06 | Fault-injection resilience | Repeatable tests for interrupted writes, process termination, storage exhaustion, corrupt payloads and asset-store failures with deterministic recovery outcomes | **Not evidenced; proposal** |
| DC-L3-07 | Safe extension seams | New domain payload versions/engines can be introduced without bypassing Core acceptance or breaking older supported documents | **Not evidenced; proposal** |
| DC-L3-08 | Long-term integrity audit | Tooling to scan stored documents for duplicate IDs, orphan references, unsupported versions and asset inconsistencies, with non-destructive reporting | **Not specified; proposal** |
| DC-L3-09 | Scale and concurrency policy | Explicit document revision/conflict semantics for concurrent editors or external writers, only if such workflows are approved | **Scope not defined; do not assume collaboration is required** |
| DC-L3-10 | Interchange/archival readiness | Versioned export/import contract and integrity manifest for long-term portability, only to the extent approved by product scope | **Scope not defined; proposal** |

#### L3 acceptance suite — proposed, not approved

| Test ID | Scenario | Proposed expected result |
|---|---|---|
| DC-L3-T01 | Open a corpus spanning every supported document schema version | Compatibility is deterministic and every unsupported version has the documented outcome |
| DC-L3-T02 | Inject a crash at each durable commit boundary | Recovery yields either the previous accepted document or the complete new accepted document, never a partial accepted graph |
| DC-L3-T03 | Corrupt or remove referenced asset bytes | Diagnostics identify affected Asset IDs and documents; repair does not silently rewrite semantic content |
| DC-L3-T04 | Validate a representative very large document corpus | Agreed latency/memory budgets are met without weakening invariant coverage |
| DC-L3-T05 | Compare incremental validation with full validation | Both produce equivalent acceptance/rejection outcomes |
| DC-L3-T06 | Add a new domain payload version | Existing supported versions remain readable and the new payload still passes the single Core acceptance boundary |
| DC-L3-T07 | Run integrity scan over stored documents | Duplicate IDs, orphan references and unsupported versions are reported with stable diagnostic identifiers |
| DC-L3-T08 | Trigger repeated migration/recovery on the same corpus | Operations remain idempotent and preserve the last accepted state |
| DC-L3-T09 | Execute approved concurrent-edit scenario, if any | Revision conflict is explicit; no last-writer-wins silent semantic overwrite occurs |
| DC-L3-T10 | Export and re-import an archival package, if approved | Integrity manifest and identity/reference graph verify without data loss |

**L3 exit gate:** the owner first approves the L3 scope and measurable budgets. Only then can criteria be marked applicable and tests authored. No L3 feature, collaboration mode, cloud sync or archival capability is approved by this proposal. Current L3 disposition remains **NOT ASSESSABLE AS APPROVED SCOPE**.

### 26.5 Cross-level traceability and dependency gates

| Contract area | L1 minimum | L2 complete | L3 maturity | Primary owner / dependency |
|---|---|---|---|---|
| Canonical document/page model | Valid envelope and identity baseline | Complete semantic graph and independent order | Evolution/diagnostic tooling | Document Core |
| E1 page/geometry | Basic finite valid geometry and page membership | Coordinate/fragment integrity through move/reflow | Measured performance/diagnostics | E1 + Page Flow |
| E2 text | Safe typed discriminator and compatible source | Versioned text payload, measurement/flow integration | Large-document and incremental validation | E2 + Page Flow |
| E3 mathematics | Safe typed admission | Versioned semantic source and references | Compatibility/performance hardening | E3 |
| E4 geometry | Safe typed admission | Geometry payload and cross-document references | Scale/diagnostic hardening | E4 |
| E5 chemistry | Safe typed admission | Versioned chemistry structures and validation provenance | Compatibility and corpus maturity | E5 |
| E6 assets | Minimum reference validation | Stable AssetId graph, staged/atomic lifecycle and recovery | Integrity scan and fault diagnostics | E6 + Persistence |
| E7 questions/grades/numbering | Minimum question-safe identity admission | Stable Question/Part/order/Grade ownership and migration | Large exams, diagnostics and evolution | E7 |
| Command & History | Mutation coordination contract | Atomic logical commands, undo/redo and import/restore | Durable history/replay policy if approved | Command & History |
| Persistence | Accepted snapshot write/read | Schema adapters, transactions and recovery | Crash resilience and integrity diagnostics | Persistence |
| Page Flow | Valid page placement | Cross-engine measurement/fragmentation and stable semantic owners | Incremental/large-document optimization | Page Flow |
| PDF & Print | Consume accepted minimum content | Semantic parity and resource resolution | Performance/output diagnostics | PDF & Print |

**Mandatory dependency gates before L2 closure:**
1. E1 coordinate/page-space contract.
2. E2–E5 typed payload and version contracts.
3. E6 AssetId, asset staging, reference accounting and deletion/restore contract.
4. E7 Question/Part/Grade/Numbering semantic contract.
5. Command & History mutation/undo/redo lifecycle.
6. Persistence accepted-snapshot, migration, transaction and recovery contract.
7. Page Flow fragment/continuation and cross-engine measurement contract.
8. PDF & Print canonical-state/resource-resolution contract.

A missing dependency is not a reason to invent a Core-owned replacement. Core must define the admission boundary and the contract it expects from the domain owner.

### 26.6 Current three-level disposition — evidence-based

| Level | Status | Basis |
|---|---|---|
| **L1** | **NOT MET** | Basic serializable model and SQLite CRUD exist, but stable Page identity, sole Core acceptance, invariant validation, typed admission, bypass prevention and Core-to-Persistence hand-off are absent or not evidenced |
| **L2** | **NOT MET** | Typed E1–E7 graph, stable Question/Part/Grade ownership, explicit order, AssetId integration, versioned migration, authentic legacy corpus, atomic import/restore and full cross-engine acceptance are not established |
| **L3** | **NOT ASSESSABLE AS APPROVED SCOPE** | Shared-system register §14.7 explicitly says detailed L3 Core criteria are not separately specified; §26.4 is a proposal pending owner approval |

**Important evidence distinction:** all DC-L1/DC-L2/DC-L3 test IDs in this section are acceptance-test specifications only. They are not proof of authored tests, executed tests, CI success or device verification. Existing tests and PoCs remain classified by the evidence inventory in §7 and the detailed source trace in §§14–22.

### 26.7 What is still required to call the three-level audit complete

1. Map every existing Core requirement ID (including REQ-DATA and REQ-LEGACY) to exactly one primary level, with cross-level dependencies explicitly noted.
2. Resolve the approval state of REQ-DATA-001…005 and REQ-LEGACY-003 against the controlling requirements register; do not promote proposals by repetition.
3. Reconcile each E1–E7 contract's Core hand-off and payload requirements with the level matrix above; identify any missing or contradictory requirements.
4. Complete the requirement-to-source-to-test trace for every DC-L1/DC-L2 criterion, including exact production call sites and test paths.
5. Separate authored test inventory from the new acceptance specifications; no test is considered executed unless a recorded run exists.
6. Obtain authentic legacy DB/backup samples or record a precise, owner-approved limitation on the compatibility claim.
7. Obtain owner decisions for the data-affecting policies in §§23.4 and 25.4.
8. Obtain owner approval for the proposed L3 maturity scope before assigning L3 mandatory acceptance.
9. Only after the above, consolidate the approved Core contract and final level dispositions into the controlling seven-engine register.

**Audit result after this section:** the three levels now have a detailed provisional scope, completion criteria, acceptance-test specifications, dependency gates and a current evidence-based disposition. The overall three-level audit is still **OPEN** because requirement traceability, owner approvals, full source/test mapping and authentic legacy evidence remain incomplete.

No application code, schema, tests, CI workflow, APK or runtime/device operation was changed or executed.

---

## 27. REQ-DATA / REQ-LEGACY three-level traceability reconciliation (2026-11-30)

**Purpose:** reconcile every Core requirement identifier currently listed in §3 against the L1/L2/L3 capability and acceptance framework in §26. This section is a requirement-trace audit, not an approval of proposed requirements or a change to product scope.

**Source-control result and limitation**
- The isolated working ledger §3 is the only file in the fetched current-branch audit pair that enumerates REQ-LEGACY-001…004 and their approval states.
- The controlling seven-engine register contains exact short descriptions and provisional level mappings for REQ-DATA-001…005 in §14.7.1, but it does not contain the canonical requirement text for REQ-LEGACY-001…004.
- GitHub repository search for the exact legacy IDs and for legacy/document-data requirement wording returned no matching indexed file. This is not proof that no such source exists anywhere; it means the controlling source text was not available in the files and search results inspected in this round.
- Accordingly, this section does **not** invent the missing legacy requirement wording or claim a verified primary-level assignment for those IDs. Their approval labels from §3 are preserved, while their traceability remains blocked pending retrieval of the exact controlling requirement source. This is an evidence gap, not a rejection or downgrade of an approved requirement.

### 27.1 Requirement-to-level traceability matrix

| Requirement ID | Exact requirement wording available in controlling audit source | Approval state in §3 | Primary level | §26 criterion mapping | Cross-level dependency / rationale |
|---|---|---|---|---|---|
| REQ-DATA-001 | “canonical model independent of PDF” (§14.7.1) | PROPOSED | L1 — provisional audit classification only | DC-L1-01, DC-L1-03, DC-L1-06; supporting DC-L2-01, DC-L2-19 | L1 establishes a canonical document envelope independent of the PDF view/output. L2 adds typed cross-engine payloads and semantic PDF consistency. It remains proposed and is not an approved release requirement. |
| REQ-DATA-002 | “Document/Page/Question/Element/Asset/Style relationships” (§14.7.1) | PROPOSED | L2 — provisional audit classification only | DC-L2-01, DC-L2-02, DC-L2-03, DC-L2-04, DC-L2-07, DC-L2-08; minimum identity dependency DC-L1-02 | Full entity relationships require the complete semantic graph, stable Page/Question/Part identity and E6 AssetId integration. L1 supplies only the minimum typed envelope and identity baseline. It remains proposed. |
| REQ-DATA-003 | “stable identity” (§14.7.1) | PROPOSED | L1 — provisional audit classification only | DC-L1-02, DC-L1-05; extended identity dependencies DC-L2-02, DC-L2-03, DC-L2-05, DC-L2-06 | L1 requires stable identity for Document/Page/Element with defined uniqueness rules. L2 extends this to logical Question/Part identity, fragment ownership and semantic ordering. It remains proposed. |
| REQ-DATA-004 | “persisted formatting” (§14.7.1) | PROPOSED | L1 — provisional audit classification only | DC-L1-06, DC-L1-08; supporting DC-L2-01 and DC-L2-19 | L1 must preserve a safe discriminator and deterministic serialization for supported formatting. L2 defines complete versioned domain/style payloads and output parity. It remains proposed. |
| REQ-DATA-005 | “legacy database compatibility” / “SQLite and legacy compatibility” (§14.7.1, §14.7.3) | APPROVED + VERIFY | L1 | DC-L1-08, DC-L1-09, DC-L1-12, DC-L1-14; extended DC-L2-12, DC-L2-13, DC-L2-17; proposed maturity DC-L3-01, DC-L3-08 | L1 requires explicit version separation and non-destructive handling of supported legacy-shaped data. L2 requires migration adapters, authentic historical corpus and restore integrity. L3 governance/tooling remains proposed and cannot be used to enlarge the approved requirement. |
| REQ-LEGACY-001 | Canonical wording not present in the fetched controlling register or working ledger; only the identifier and approval label are available in §3 | APPROVED | **Unassigned — source text required** | Candidate legacy trace only: DC-L1-12, DC-L1-14; DC-L2-12, DC-L2-13, DC-L2-19 | These are plausible legacy-preservation touchpoints, not a verified mapping. Do not assign a primary level until the exact approved requirement is retrieved. |
| REQ-LEGACY-002 | Canonical wording not present in the fetched controlling register or working ledger; only the identifier and approval label are available in §3 | APPROVED | **Unassigned — source text required** | Candidate legacy trace only: DC-L1-12, DC-L1-14; DC-L2-12, DC-L2-13, DC-L2-17 | Candidate mapping is not authoritative. The exact requirement may address a different legacy behavior; primary level remains blocked. |
| REQ-LEGACY-003 | Canonical wording not present in the fetched controlling register or working ledger; only the identifier and proposal label are available in §3 | PROPOSED | **Unassigned — source text required** | No binding criterion assignment. Candidate review after source retrieval against DC-L1-12 and DC-L2-12/13 | It is not an active mandatory requirement. Do not promote it by mapping it into §26. |
| REQ-LEGACY-004 | Canonical wording not present in the fetched controlling register or working ledger; only the identifier and approval label are available in §3 | APPROVED | **Unassigned — source text required** | Candidate legacy trace only: DC-L1-12, DC-L1-14; DC-L2-12, DC-L2-13, DC-L2-17 | Candidate mapping is not authoritative. Preserve approved status; retrieve the exact source before level assignment. |

**Classification note:** the primary levels for REQ-DATA-001…004 are audit placements only. Their PROPOSED status is unchanged. REQ-DATA-005 is mapped to L1 because minimum non-destructive compatibility/version handling is required at the first usable Core boundary; L2 supplies the complete migration corpus and adapters. The three approved REQ-LEGACY IDs are not downgraded; their primary level is deliberately left unassigned because their exact approved text is missing from the inspected source.

### 27.2 Source-to-production evidence and current status

| Requirement | Production evidence reviewed | Test / fixture evidence reviewed | Evidence status |
|---|---|---|---|
| REQ-DATA-001 | ExamDocument is serializable; current PDF export captures raster page images and embeds a project payload. No Core model independent of the PDF view/output or sole acceptance service is evidenced. | test/models/exam_document_test.dart and test/exam_document_test.dart contain generic map/JSON round-trip coverage; test/exam_pdf_export_integration_test.dart covers raster/project attachment recovery. | **Partial source substrate; requirement itself proposed.** Tests are authored evidence only; no execution claimed. |
| REQ-DATA-002 | ExamDocument, ExamPage, and ExamElement exist. Page has no stable ID; Question, Part, Asset and Style are not complete first-class canonical entities in the inspected production model. | Generic model round-trip tests preserve supplied fields; E7 question-model and E6 asset-registry tests are PoCs, not production Core coverage. | **Partial/absent; requirement itself proposed.** |
| REQ-DATA-003 | Document and Element IDs exist; Page ID and independent logical Question identity do not. questionGroupId is optional grouping metadata, not a first-class Question identity. | Existing model tests can round-trip provided IDs/fragment metadata; they do not establish uniqueness, collision rejection or identity lifecycle invariants. | **Partial; requirement itself proposed.** |
| REQ-DATA-004 | Basic font size, bold/italic, alignment and side-label values serialize. Complete font-family, persisted text-direction, rich-run and typed style contracts are not evidenced in the current generic model. | Existing serializer tests cover basic style/side-label round trips; they do not prove complete formatting fidelity across every domain or PDF output. | **Partial; requirement itself proposed.** |
| REQ-DATA-005 | SQLite schema v1→v2 adds a document-level grade column; ExamDocument.schemaVersion defaults to 1. No document JSON migration dispatch or profile-aware migration chain is evidenced. Legacy importer and backup restore are partial adapters; current fixtures are synthetic. | test/legacy_document_fixtures_test.dart and test/exam_database_test.dart are authored. The fixture README states that fixtures are synthetic, not authentic production database samples. | **Partial; approved requirement not verified.** |
| REQ-LEGACY-001 | Cannot select source-specific production paths until its canonical wording is recovered. General legacy import/backup findings in §§13.3 and 13.9 may be relevant but are not a substitute for the missing requirement text. | No requirement-specific test mapping can be verified. Existing synthetic legacy tests cannot be promoted to coverage without knowing the requirement's exact behavior. | **Not traceable from available source; approved status preserved.** |
| REQ-LEGACY-002 | Same source limitation; do not infer its subject from adjacent IDs. | Same limitation. | **Not traceable from available source; approved status preserved.** |
| REQ-LEGACY-003 | No active production obligation can be inferred while it remains proposed and its wording is unavailable. | No binding test mapping. | **Not active; source retrieval required before review.** |
| REQ-LEGACY-004 | Same source limitation; do not infer its subject from adjacent IDs. | Same limitation. | **Not traceable from available source; approved status preserved.** |

**Production evidence boundary:** source findings above are based on the current phase-2-engine-map branch and the already recorded source inventory in §§21–22 and register §§14.7.1/14.12. They do not establish runtime behavior. The tests named above are authored sources only; no test was executed in this round.

### 27.3 Duplicate, omission and level-placement review of §26

1. **No exact duplicate criterion found in the REQ-DATA mapping.** The apparent overlaps are intentional layered contracts:
   - DC-L1-09 separates database and document version scopes; DC-L2-12 adds the actual document migration chain.
   - DC-L1-12 requires safe minimum preservation/rejection of unknown legacy data; DC-L2-13 requires authentic corpus-backed compatibility.
   - DC-L2-10 defines operation semantics; DC-L2-11 defines the identity/reference remapping mechanism required by those operations.
   - DC-L2-17 addresses restore/recovery integrity, while DC-L2-15 addresses the broader atomic mutation coordination boundary.
2. **One traceability weakness remains:** REQ-DATA-004's persisted-formatting requirement is represented across DC-L1-06/DC-L1-08 and DC-L2-01, but §26 does not yet expose a separately named formatting-preservation criterion. The current mapping is defensible for minimum safe serialization and full typed payloads, but the final contract should explicitly state that supported formatting values survive edit, save, reopen, migration and output without silent loss. This is a proposed traceability clarification, not a new owner-approved requirement.
3. **No L3 requirement may be inferred from the approved legacy IDs.** DC-L3-01/02/06/08 are proposals. They may support future maturity, but they are not mandatory acceptance gates until the owner approves the L3 scope.
4. **No accepted REQ-DATA requirement has been omitted from §26's conceptual coverage.** However, the legacy requirement rows cannot be confirmed complete until their exact source text is retrieved. This remains a material closure blocker.
5. **No acceptance test in §26 is execution evidence.** DC-L1-T01…T12, DC-L2-T01…T20 and DC-L3-T01…T10 remain specifications; current test inventory must be maintained separately.

### 27.4 Corrections and additions required before closure

- Retrieve the authoritative source containing the full text, version/date and approval provenance of REQ-LEGACY-001…004. Then assign exactly one primary level to each approved requirement and map it to exact §26 criteria and source/test evidence.
- Retrieve the controlling Requirements Specification entry for REQ-DATA-001…005 and verify that the short descriptions and approval states in the register have not been superseded. Until then, retain the existing status labels; do not approve REQ-DATA-001…004 by implication.
- Clarify the formatting-preservation statement under the existing L1/L2 contract without expanding scope or changing owner approval status.
- After those source checks, reconcile the final trace matrix into the controlling seven-engine register. This working ledger remains the detailed evidence record until that consolidation is completed.

### 27.5 Round disposition

**Result:** REQ-DATA-001…005 now have an explicit provisional primary-level mapping and criterion/test/source trace, with proposal and approval states preserved. The three approved REQ-LEGACY IDs and one proposed REQ-LEGACY ID are enumerated individually, but their exact requirement text is absent from the inspected controlling sources; therefore a defensible primary-level assignment and exact source/test trace cannot yet be completed for those four rows.

**Document Core three-level audit remains OPEN.** This round does not close L1 or L2, approve L3, resolve owner policies in §§23.4/25.4, or authorize implementation. No application code, tests, CI, schema, APK or runtime operation was changed or executed.

### 27.6 Authoritative requirement-source recovery and corrective trace (2026-11-30)

**Source recovered:** `REQUIREMENTS_SPEC_v1.2.md`, title “وثيقة المتطلبات الرسمية”, explicitly marked “الإصدار 1.2 – معتمد نهائيًا” and “معتمد نهائيًا – تحديث 1.2”. The historical repository is used as a read-only source reference; no file in that repository was changed. Exact source:
- Repository: `Xhdkxnnd/exam-editor-pro` (historical reference only)
- Commit: `c19c812240860829660ee26c32b1469bb970260c`
- File: `REQUIREMENTS_SPEC_v1.2.md`
- Blob SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`
- Sections: §4 (REQ-DATA-001…006) and §11 (REQ-LEGACY-001…004).

This recovered source resolves the missing canonical wording. It also reveals that the initial §3 extraction omitted **REQ-DATA-006**, an approved planned requirement. The §3 register is corrected above. This is a documentation correction; it does not approve new scope because REQ-DATA-006 was already marked APPROVED–PLANNED in the official v1.2 specification.

**Authority qualification:** the current seven-engine register §14.7.1 contains only the preliminary REQ-DATA-001…005 crosswalk and §14.10.3 explicitly preserves the PROPOSED state of REQ-DATA-001…004. No later superseding approval for DATA-001…004 was found in the current controlling register sections inspected. Accordingly, their PROPOSED state is retained. REQ-DATA-005 remains APPROVED + VERIFY. REQ-DATA-006 is APPROVED–PLANNED in the recovered official specification; its omission from the current working ledger and preliminary crosswalk is an extraction omission, not evidence of rejection.

#### 27.6.1 Canonical wording and Core-level primary assignment

The “primary level” below means the primary level of the **Document Core contribution only**. System-wide legacy requirements can span all engines and cannot be declared fully satisfied by Document Core alone.

| Requirement | Canonical requirement from official v1.2 source | Official status | Core primary level | §26 criteria / dependencies | Reason for placement |
|---|---|---|---|---|---|
| REQ-DATA-001 | “اعتماد نموذج مستند مركزي مستقل عن محرك PDF، يمثل المصدر الأساسي لمعلومات الامتحان.” | PROPOSED | L1 | DC-L1-01, DC-L1-03, DC-L1-06; output dependency DC-L2-19 | A canonical root independent of PDF is the minimum Core foundation; semantic output consistency is completed at L2. |
| REQ-DATA-002 | The model must support Document, Page, Question, Element, Asset, Style, Template and Font entities, with the initial relationship Document → Pages → Questions → Elements and page-level independent elements where needed. | PROPOSED | L2 | DC-L2-01…04, DC-L2-07, DC-L2-08; minimum identity dependency DC-L1-02 | The complete entity graph, typed domain payloads, stable semantic relationships and E6 asset references are L2 capabilities. |
| REQ-DATA-003 | “يجب أن يمتلك كل مستند وصفحة وسؤال وعنصر معرفًا مستقرًا. تغيير ترتيب السؤال لا يغير هويته ولا يقطع علاقته بصوره أو تنسيقاته أو محتواه.” | PROPOSED | L1 | DC-L1-02, DC-L1-05; extended DC-L2-02…06, DC-L2-09 | L1 establishes the minimum identity baseline for Document/Page/Element. Stable logical Question/Part identity, fragment ownership, independent ordering and grade continuity are completed in L2. |
| REQ-DATA-004 | Formatting properties must be stored in the data model, including font type/size, color, alignment, direction, spacing, size, position, image properties and mathematical properties. | PROPOSED | L2 | DC-L1-06, DC-L1-08; complete contracts DC-L2-01, DC-L2-07, DC-L2-19 | L1 safely serializes a supported discriminated payload; L2 must persist the full typed cross-engine formatting/content contract and preserve it through output. |
| REQ-DATA-005 | Preserve the ability to read old exams; new JSON properties may be added while retaining old-data compatibility; inspect the actual schema before selecting migration; do not assume one table per new property is required. | APPROVED + VERIFY | L1 | DC-L1-08, DC-L1-09, DC-L1-12, DC-L1-14; extended DC-L2-12, DC-L2-13, DC-L2-17 | L1 requires safe version separation and non-destructive legacy admission. L2 supplies the migration chain, authentic corpus and restore-integrity coverage. |
| REQ-DATA-006 | Persist teacher-entered question grades with the exam and restore them on reopen; bind each grade to its intended question so reorder does not break the association; persist or reliably recalculate totals so displayed and derived totals cannot diverge. | APPROVED – PLANNED | L2 | DC-L1-08, DC-L1-14; DC-L2-03, DC-L2-05, DC-L2-06, DC-L2-09, DC-L2-13, DC-L2-19, DC-L2-20 | Basic serialization/save-reopen is an L1 prerequisite, but the defining requirement is stable semantic grade ownership through reorder and lifecycle operations, which is explicitly L2. |
| REQ-LEGACY-001 | “يجب المحافظة على جميع الوظائف التي يقدمها التطبيق القديم.” | APPROVED | L2 — Core contribution only | DC-L1-12, DC-L1-14; DC-L2-01, DC-L2-09, DC-L2-12, DC-L2-13, DC-L2-20 | This is a system-wide parity requirement, not a Core-only feature. The Core contribution is preservation of document semantics/data and lifecycle compatibility; full functional parity requires E1–E7 traceability. |
| REQ-LEGACY-002 | Create a traceability matrix linking each old-app function to its new-app implementation, responsible file, proof test and compatibility status. | APPROVED | L2 — Core contribution only | DC-L1-14; DC-L2-13, DC-L2-20 | A complete function-to-source-to-test-to-status matrix is a cross-engine completeness activity. Core can supply its rows but cannot close the whole-app requirement. |
| REQ-LEGACY-003 | Support reading and gradually migrating old data while preserving original copies and data integrity. | PROPOSED | L2 | DC-L1-12; DC-L2-12, DC-L2-13, DC-L2-17, DC-L2-19 | The Core contribution requires explicit versioned migration, authentic legacy shapes and safe restore. Its PROPOSED status remains unchanged; mapping does not promote it. |
| REQ-LEGACY-004 | “أي إصدار جديد يجب ألا يسقط وظيفة موجودة سابقًا دون موافقة صريحة.” | APPROVED | L2 — Core contribution only | DC-L1-12, DC-L1-14; DC-L2-13, DC-L2-17, DC-L2-20 | The system-wide no-regression guarantee needs complete release-scope regression evidence. Core contributes preservation of data, identity and restore behavior; it cannot certify all legacy functions alone. |

#### 27.6.2 Corrected source and test evidence for REQ-DATA-006

- The active `phase-2-engine-map` audit inventory records no production `questionGrades` symbol in its 19-file `lib/` scan. The active model still lacks a first-class Grade Record/owner entity; the available question grouping is optional `questionGroupId`, and side-label fields remain text.
- The main-branch handoff `docs/grades-investigation-document-core-handoff.md` documents the historical `List<int?> questionGrades` positional representation in `ExamSheetSettings`, serialized as `question_grades`, plus the separate text representations `sideLabelLeft`/`sideLabelRight`. It records that deletion did not update the positional list and that reordering/reflow can break correspondence. This is historical/main-branch evidence and must not be misreported as an active symbol in the phase-2 branch.
- The same handoff records that legacy `sideLabelLeft` values must not all be coerced to numbers: they can be arbitrary historical text. It also requires preservation of the complete positional list including nulls and preservation of raw side-label strings until their ownership can be proven.
- Existing generic document serializer and SQLite tests are not sufficient proof of REQ-DATA-006. No executed grade-owner/reorder/migration test evidence is available in this audit. DC-L2-T02, T07, T08, T13, T14 and T19 are acceptance specifications only, not executed tests.

**REQ-DATA-006 disposition:** approved requirement, not implemented/verified to the required semantic ownership standard in the inspected phase-2 source. The positional historical representation is migration input only; no automatic index-based reassignment is justified.

**Reconciliation with the later approved grading-engine direction:** REQ-DATA-006 is a persistence-and-identity floor, not a restriction to the legacy seven-cell layout or to a positional grade list. The later owner-approved grading direction supports an optional flexible grading engine, independent question/part marks, partial marks, manual or automatic allocation, section/exam totals and exclusion of non-counting questions, with no negative marks. Therefore the Core contract must persist the approved grade model and its ownership semantics without importing obsolete layout limits into the domain schema. The exact grade value type and calculation rules must follow the approved grading-engine contract; this source recovery does not independently decide them.

#### 27.6.3 Corrected legacy requirement traceability and boundaries

The canonical wording is now available, so the previous “source text required / unassigned” classification for all four REQ-LEGACY rows is superseded. However, these requirements are system-wide. The L2 assignment above is the primary **Core contribution** classification, not a claim that the whole requirement is owned or closed by Document Core.

- REQ-LEGACY-001 requires the full old-application function inventory and E1–E7 parity trace; Document Core alone cannot prove “all functions”.
- REQ-LEGACY-002 explicitly requires the function → new implementation → responsible file → proof test → compatibility-status matrix. The current Core audit has not completed the equivalent whole-product matrix.
- REQ-LEGACY-003 remains PROPOSED and is not a mandatory gate unless separately approved. Its candidate Core mapping does not change that.
- REQ-LEGACY-004 is an approved no-regression rule. Core must preserve document data and semantic behavior, but engine-level regression evidence remains owned by the corresponding engine and shared-system tests.

#### 27.6.4 Corrected omission/duplication review

1. **REQ-DATA-006 was omitted from the original §3 extraction and §27.1–§27.2 matrix.** It is now added to §3 and explicitly traced here. This is a confirmed omission correction.
2. **REQ-DATA-006 is not a duplicate of REQ-DATA-003 or the flexible grading-engine decision.** DATA-003 is a proposed general identity requirement; DATA-006 is an approved planned data-persistence and grade-owner requirement. The flexible grading decision defines supported grading behavior, while DATA-006 requires persistence and identity continuity for the teacher-entered question grades. Their scopes overlap by dependency, not duplication.
3. **REQ-LEGACY-001 and REQ-LEGACY-004 overlap but are not identical.** LEGACY-001 is affirmative preservation of all old functions; LEGACY-004 is a release-to-release no-regression constraint absent explicit approval. Both need evidence, but the second is a continuing change-control rule.
4. **REQ-LEGACY-002 is a verification/traceability mechanism, not another feature-parity requirement.** It supplies the evidence matrix needed to demonstrate LEGACY-001/004.
5. **REQ-LEGACY-003 remains proposed.** Its mapping is recorded for completeness only and does not create an implementation or acceptance obligation.
6. **No L3 assignment is made.** The source requirements do not approve the proposed L3 maturity scope in §26.4.

#### 27.6.5 Corrected round disposition

The source-text blocker for REQ-LEGACY-001…004 is closed by recovering the official v1.2 source. The initial omission of REQ-DATA-006 is corrected in §3 and traced here. The remaining blockers are no longer missing requirement text; they are evidence and scope boundaries: complete whole-app legacy function traceability, requirement-to-source/test mapping, authentic legacy database/backup samples, grade-owner migration evidence, owner decisions in §§23.4/25.4, and owner approval of L3.

**Document Core remains OPEN.** L1 and L2 remain NOT MET; L3 remains NOT ASSESSABLE AS APPROVED SCOPE. No owner policy was decided here. No application code, tests, CI, schema, APK or runtime operation was changed or executed.


---

## 28. L1/L2 criteria reconciliation against E1–E7 and shared-system ownership (2026-11-30)

**Status:** Crosswalk-level consistency review; findings and boundary clarifications only. This section does not approve the proposed DC-L1/DC-L2 expansion, alter release scope, close any engine audit, or authorize implementation. The review compares §26 criterion IDs with the current seven-engine register, especially §§1–3, 4–15 and 14.7–14.9. It is not a fresh exhaustive source audit of every E1–E7 implementation path.

### 28.1 Review method and controlling distinction

Each Core criterion was checked for: (a) a recognizable architectural or requirement basis, (b) the actual domain owner, (c) the Core responsibility that remains after ownership is separated, (d) whether the acceptance case tests that Core responsibility or accidentally tests another system's implementation, and (e) whether the status is source evidence, a specification, or an executed result.

The governing split is:

- **Domain/engine owner:** defines and produces valid domain data and domain-specific semantics.
- **Shared-system owner:** performs its shared function (commands/history, persistence, page flow, or output).
- **Document Core:** validates document-level envelope, identity, relationship and cross-reference integrity; accepts or rejects the complete candidate state.
- **Acceptance evidence:** proves the end-to-end contract across owners. It must not be misreported as proof that Core alone implements every dependent function.

### 28.2 L1 criterion-by-criterion ownership reconciliation

| Core criterion | Architectural basis / owner | Core's proper acceptance responsibility | Review result |
|---|---|---|---|
| DC-L1-01 Canonical root document envelope | Document Core; REQ-DATA-001 is still PROPOSED in the current register | One canonical root representation and document-scoped metadata | **Retain.** Treat the precise schema as a contract to approve, not as an already approved schema. |
| DC-L1-02 Minimum stable identity | Core owns Document/Page/Element identity rules; E1 consumes page/element identity; E7 owns logical Question/Part identity; E6 owns Asset IDs | Enforce declared identity types, uniqueness scopes and valid references without inventing engine identities | **Retain with boundary clarification.** The phrase “minimum stable identity” spans owners; Core enforces the cross-document contract, while each domain owner defines its entity identity. |
| DC-L1-03 Canonical construction/deserialization boundary | Core; Persistence supplies loaded records; import adapters supply candidates | Route new/open/deserialized candidates through one admission path before canonical activation | **Retain.** Persistence loading is not itself Core admission. |
| DC-L1-04 Sole mutation acceptance | Core authority rule in §2.3 and register §1.9; Command & History coordinates mutations | One final validate/accept/reject decision for every mutation source | **Retain as a Core invariant.** Command dispatch and undo/redo remain Command & History responsibilities. |
| DC-L1-05 Minimum invariant catalogue | Core, with domain validators supplied by E1–E7 | Validate envelope, identity, membership and cross-reference invariants; invoke/consume domain validation without duplicating domain semantics | **Retain with scope clarification.** Geometry validity, typed-domain validity and asset resolution need owner-defined contracts; Core must not invent their detailed rules. |
| DC-L1-06 Safe typed-content admission | E1–E7 define payloads; Core defines the enclosing document admission contract | Verify discriminator/version/envelope consistency and safe unknown-payload handling | **Retain.** Payload schemas belong to engines, not to Core. |
| DC-L1-07 Coordinate compatibility baseline | E1 owns page-space/interaction frame; Page Flow consumes geometry; PDF & Print owns output page mapping; Persistence/legacy adapter preserve stored values | Enforce a single declared coordinate contract and reject unsafe reinterpretation | **Retain but mark cross-system.** Core can enforce the chosen contract; it cannot choose units/origin/axes unilaterally. |
| DC-L1-08 Deterministic serialization | Core model contract; Persistence stores bytes/rows; engines serialize their typed payloads | Ensure accepted document representation has deterministic, versioned round-trip semantics | **Retain with boundary clarification.** Deterministic bytes/order and payload serialization details need explicit contract; database CRUD alone does not prove them. |
| DC-L1-09 Version separation | Core owns document-schema version; Persistence owns database-schema version | Select the correct document compatibility path independently of SQLite migration | **Retain.** This is a necessary separation, not duplicate migration ownership. |
| DC-L1-10 Persistence hand-off | Core produces accepted snapshot; Persistence commits it | Prevent persistence of unaccepted candidates and define commit-failure outcome | **Retain as shared acceptance gate.** Persistence owns durable commit/rollback mechanics. |
| DC-L1-11 Minimum asset-reference safety | E6 owns AssetId, bytes, registry and physical lifecycle; Core owns document references | Validate reference shape/ownership status and preserve unresolved references according to approved policy | **Retain but narrow.** Core must not resolve files, stage bytes or own asset lifecycle. |
| DC-L1-12 Minimum compatibility preservation | Core plus legacy adapters and Persistence; REQ-DATA-005 is APPROVED + VERIFY | Preserve or explicitly reject unknown/unmapped values; prohibit silent coercion/reinterpretation | **Retain.** Authentic legacy fixtures remain an evidence dependency, not a Core-only task. |
| DC-L1-13 Acceptance/rejection observability | Core defines structured result; callers/Command & History consume it | Return deterministic accepted/rejected outcome and preserve prior accepted state on rejection | **Retain.** UI presentation and diagnostic logging are caller/shared-service concerns. |
| DC-L1-14 Minimum evidence | All relevant owners; Core acceptance suite integrates Persistence and mutation callers | Prove positive/negative admission, serialization, save/reopen and bypass prevention | **Retain as an exit gate, not a standalone Core feature.** Tests must be authored and executed; current §26 test IDs are specifications only. |

**L1 result:** no criterion should be removed merely because it depends on another system. The correction needed is ownership precision: Core is the final document-state authority, not the implementation owner of E1 geometry, E6 assets, E7 question semantics, Command & History, Persistence or Page Flow.

### 28.3 L2 criterion-by-criterion ownership reconciliation

| Core criterion | Primary owner(s) and dependency | Core's proper acceptance responsibility | Review result |
|---|---|---|---|
| DC-L2-01 Complete typed domain envelopes | E1–E7 define versioned payload contracts; Core owns document envelope admission | Admit only structurally valid, versioned domain envelopes and preserve domain ownership | **Retain.** “Complete” must be limited to approved release scope; it must not imply every conceivable engine feature. |
| DC-L2-02 Stable Page identity/order | Core owns canonical page identity and logical order; E1 owns scene presentation; Page Flow owns page assignment/reflow | Preserve page identity and authoritative order independent of render position/index | **Retain.** Array index and visual placement are projections, not identity. |
| DC-L2-03 Stable logical Question identity | E7 owns Question identity/semantics; Core enforces document-level uniqueness and references | Preserve stable Question references across page/layout changes | **Retain with owner correction.** Core must not define the question domain in place of E7. |
| DC-L2-04 Logical Part hierarchy | E7 owns semantic Question/Part distinction and parent-child rules; E2/E1 may create visual fragments | Validate declared parent/owner relationships; do not infer semantic parts from formatting fragments | **Retain, dependency-gated.** E7's question-type contract must settle the semantic boundary first. |
| DC-L2-05 Fragment ownership and continuity | Page Flow produces fragment/page assignments; E1 presents them; E2–E7 provide domain content; Core accepts the resulting graph | Verify each fragment has one valid semantic owner and valid page relationship | **Retain.** Fragment generation is not a Core algorithm. |
| DC-L2-06 Explicit semantic ordering | Core owns canonical page order; E7 owns question/part order; E1 owns z-order; Page Flow owns layout placement | Validate separate order domains and prevent coordinates/display numbering from becoming semantic order | **Retain with terminology separation.** Visual z-order is not question order. |
| DC-L2-07 Cross-domain reference integrity | Core; domain owners define reference semantics; E6/E7 are key dependencies | Validate graph closure and ownership consistency across accepted document content | **Retain.** Domain-specific correctness remains with the owning engine. |
| DC-L2-08 E6 AssetId integration | E6 owns AssetId registry, bytes, metadata, variants and lifecycle; Core owns references | Validate document references against E6's declared reference/availability contract | **Retain.** Asset lifecycle must not be duplicated in Core. |
| DC-L2-09 Question/Part grade ownership | E7 owns grading modes, mark semantics and totals; Core owns accepted identity/reference integrity; Persistence stores accepted records | Ensure grade records refer to stable semantic owners and remain internally consistent through accepted mutations | **Retain with dependency correction.** Core does not calculate or design grading policy; the approved E7 integer-only/optional grading contract governs. |
| DC-L2-10 Import/restore/duplicate operation contracts | Core defines document-state outcomes; Command & History coordinates logical operation; Persistence handles commit; E6 handles assets; E7 defines question/grade copy semantics | Require each operation to produce a valid candidate with explicit identity/reference semantics | **Retain, but policy remains open.** §23.4 decisions cannot be treated as settled by this criterion. |
| DC-L2-11 Reference remapping | Import/duplicate coordinator with Core graph validation; E6/E7 provide domain-specific reference maps | Verify complete mapping and absence of stale/colliding internal references before acceptance | **Retain.** Core validates mapping completeness; it need not own every ID generator. |
| DC-L2-12 Versioned document migrations | Core owns document migration contract/adapters; Persistence owns database migration and transaction mechanics; engines own payload migrations | Ensure document-version transitions are explicit, safe and non-destructive | **Retain with split ownership.** Do not conflate SQLite migrations with document/payload migrations. |
| DC-L2-13 Authentic legacy compatibility | Core + legacy adapters + Persistence + E6/E7 semantics | Accept only mappings supported by evidence; preserve or reject ambiguous values without guessing | **Retain as a cross-system gate.** Authentic data corpus is still absent in the recorded evidence. |
| DC-L2-14 Snapshot isolation | Core defines accepted snapshot immutability; Command & History and Persistence consume snapshots | Prevent caller mutation from changing already accepted state | **Retain.** Persistence transaction isolation is related but not equivalent to in-memory snapshot isolation. |
| DC-L2-15 Atomic mutation coordination | Command & History coordinates; Core accepts; Persistence commits; E6 stages/retains assets | Define one logical candidate and a recoverable accepted-state outcome across participants | **Retain as integration criterion.** Core must not claim ownership of the distributed transaction mechanism. |
| DC-L2-16 Reflow integration | Page Flow computes assignments/fragments; E1–E7 supply geometry/measurements/semantics; Core accepts result | Validate semantic identity and graph integrity after reflow | **Retain.** Reflow algorithm and measurements are not Core responsibilities. |
| DC-L2-17 Restore and recovery integrity | Persistence + E6 + Command & History + Core; import adapters | Accept only a complete valid restored graph and preserve prior accepted state on failure | **Retain as cross-system gate.** File staging/rollback belongs to E6/Persistence coordination. |
| DC-L2-18 Delete/retention integrity | E7 owns Question/Part semantics; E6 asset lifecycle; Command & History retention; Core validates graph | Reject orphaned or silently reassigned references under approved deletion policy | **Retain, policy-blocked.** Hard/soft delete, tombstones and retention are unresolved owner decisions. |
| DC-L2-19 PDF/output consistency | PDF & Print owns output; E2–E7 provide semantic content; E6 resolves assets; Core supplies accepted snapshot | Ensure output consumes the accepted canonical state and its stable relationships | **Retain as end-to-end criterion.** Core does not render PDF or guarantee printer fidelity itself. |
| DC-L2-20 Full release-scope acceptance evidence | All seven engines and shared systems | Verify integrated lifecycle outcomes and cross-owner invariants | **Retain as a program-level exit gate.** It is not a Core-only test suite and cannot close while engine specifications/evidence remain open. |

**L2 result:** the 20 criteria form a coherent cross-system acceptance envelope, but they are not 20 capabilities implemented by Document Core alone. Their ownership must be read as “Core contract plus named producer/consumer owners.” L2 must remain **NOT MET** until the approved scope, owner contracts and end-to-end evidence are complete.

### 28.4 Acceptance-test boundary corrections

The §26 test specifications remain useful, with these ownership interpretations:

- **DC-L1-T05/T06/T11:** test Core rejection/preservation behavior against geometry, typed payload and asset-reference contracts supplied by the relevant owners. They do not test E1's gesture behavior, E6's file registry implementation or each engine's full semantic validator.
- **DC-L1-T07/T09/T10/T12:** test Core serialization/version hand-off together with Persistence; database save/reopen or SQLite migration alone is insufficient.
- **DC-L1-T08:** test architectural bypass prevention across editor, import, restore and command entry points; this is an integration property.
- **DC-L2-T01…T05:** E7 owns question/part semantics; Page Flow owns fragment assignment; Core checks identity and relationship preservation.
- **DC-L2-T06:** E6 owns AssetIds and bytes; E7 owns the ordered question-content relation; E1 owns generic placement interaction. Core checks accepted references and relation integrity, not image picking/drag UI.
- **DC-L2-T07…T09/T19:** E7 owns grading semantics and migration meaning; Core checks stable owner links and non-lossy admission. No numeric conversion or positional reassociation may be inferred from legacy side labels.
- **DC-L2-T10…T12/T16/T17:** these are cross-system lifecycle tests involving Core, Command & History, Persistence, E6 and E7; they require explicit owner policies before expected outcomes can be finalized.
- **DC-L2-T13/T14:** migration fixtures and idempotence must cover authentic supported source versions; synthetic fixtures alone cannot close this gate.
- **DC-L2-T18:** PDF & Print owns rendering/output assertions; Core contributes the accepted semantic snapshot and relationship invariants.
- **DC-L2-T20:** stale/conflicting mutation rejection is a shared command/Core integration contract.

None of these test specifications is reclassified as authored or executed by this reconciliation.

### 28.5 Gaps, overlaps and disposition

1. **No demonstrated missing Core invariant was found in the §26 L1/L2 list at crosswalk level.** The criteria cover root state, identity, admission, validation, serialization/versioning, references, snapshot isolation and lifecycle acceptance.
2. **Several criteria are cross-system gates rather than Core-exclusive capabilities.** This is intentional if ownership is explicit; it becomes misleading only if the roadmap assigns their entire implementation to Core.
3. **Potential duplication is resolved by owner split, not deletion:** Core document-version migration versus Persistence database migration; Core identity/reference validation versus E6/E7 identity generation/semantics; Core acceptance versus Command & History dispatch; Core fragment-graph validation versus Page Flow generation; Core accepted snapshot versus PDF rendering.
4. **Scope risk remains:** “all approved release-one domains” in DC-L2-01 and “full release-scope” in DC-L2-20 must be traced to the current owner-approved Phase 2/release-one baseline. The presence of an engine section or a proposed L1/L2 table is not, by itself, approval to implement every listed capability in the current phase.
5. **L1/L2 status remains unchanged:** L1 NOT MET; L2 NOT MET. L3 remains NOT ASSESSABLE AS APPROVED SCOPE. No criterion is promoted to owner-approved solely by this audit.
6. **Cross-engine audit completion is not claimed.** This pass reconciles Core criterion ownership against the register's recorded crosswalk and relevant engine boundary specifications. It does not complete every REQ-to-source-to-test trace for E1–E7 or independently revalidate every engine implementation.

### 28.6 Required follow-up before consolidation

- Carry the ownership clarifications above into the final Core contract only after the relevant engine owners' payload and identity contracts are reconciled.
- Trace each L1/L2 criterion to exact current production source paths and authored tests; distinguish authored from executed evidence.
- Reconcile the phrase “approved release-one scope” against the controlling owner decisions and Phase 2 boundary, especially for cross-page movement/reflow, question/part lifecycle, assets, grading, restore/duplicate and semantic PDF output.
- Resolve the still-open owner policies in §23.4 before freezing lifecycle acceptance expectations.
- Keep L3 outside mandatory acceptance until its scope is explicitly approved.

**Round disposition:** L1/L2 framework is structurally coherent as a provisional cross-system acceptance framework after ownership clarification. It is not yet a fully traced, owner-approved Core contract. No source code, schema, tests, CI workflow or APK was modified or executed in this round.


---

## 29. L1 criterion-to-production-source-and-test trace (2026-11-30)

**Status:** Static source/test inventory for the 14 L1 criteria in §26.2. The line references below were checked against the current `phase-2-engine-map` file contents fetched in this round. “Authored” means test source exists; no test execution is claimed. Negative findings are bounded by the production/test source inventory recorded in §§22, 27–28 and the exact paths listed below; this is not runtime evidence.

### 29.1 L1 trace matrix

| Criterion | Production source and exact evidence | Test source / evidence | Trace disposition |
|---|---|---|---|
| **DC-L1-01 — Canonical root document envelope** | `lib/models/exam_document.dart:4–52` defines the root `ExamDocument`, metadata, schema marker, pages and sheet settings; `:170–188` defines the page carrier. `lib/features/exams/exam_home_page.dart:36–45` constructs and saves a new document. | `test/models/exam_document_test.dart:7–43` round-trips root metadata, two pages and settings; `test/exam_document_test.dart:8–80` covers imported pages and settings. | **Partial.** A serializable root envelope exists. The tests prove current-model round-trip only, not a Core-owned canonical schema/admission boundary. |
| **DC-L1-02 — Minimum stable identity** | `exam_document.dart:4–20` gives Document an ID; `:170–188` shows Page has no ID; `:191–238` gives visual Element an ID and optional `questionGroupId`. | `test/exam_document_test.dart:82–121` checks preservation of supplied fragment group/index metadata; no inspected test asserts ID uniqueness, requiredness, collision rejection or stable Page identity. | **Not met.** Document/Element identifiers exist, but Page identity and first-class logical Question identity do not. Fragment round-trip is not identity validation. |
| **DC-L1-03 — Canonical construction/deserialization boundary** | Deserialization is `ExamDocument.fromMap` at `exam_document.dart:39–51`. New-document construction is `exam_home_page.dart:36–45`. Editor reconstructs a document at `exam_editor_page.dart:87–94` and saves it at `:97–105`. Backup restore deserializes and saves at `backup_service.dart:103–108`; legacy import constructs/saves at `legacy_import_service.dart:175–190`. | Model/fixture tests call `fromMap` directly: `test/models/exam_document_test.dart:29,69,87`; `test/legacy_document_fixtures_test.dart:16–17`. No inspected test routes all entry paths through a common Core admission service. | **Not evidenced / not met.** The paths deserialize or construct directly; no shared admission service appears in these call paths. |
| **DC-L1-04 — Sole mutation acceptance** | Direct editor persistence: `exam_editor_page.dart:97–105`; new-document persistence: `exam_home_page.dart:36–45`; legacy import: `legacy_import_service.dart:175–190`; backup restore: `backup_service.dart:103–108`. The database accepts an `ExamDocument` directly at `lib/data/exam_database.dart:47–50`. | `test/exam_database_test.dart:30–83` tests CRUD and replacement only. No inspected test attempts to prove bypass prevention or one acceptance authority. | **Not met.** Multiple production paths call Persistence without a demonstrated Core validate/accept/reject boundary. |
| **DC-L1-05 — Minimum invariant catalogue** | `exam_document.dart:39–51, 182–188, 224–239` deserializes with casts/defaults but contains no document-wide validator. `exam_database.dart:47–56` serializes/saves and maps rows without a validation call. | `test/models/exam_document_test.dart`, `test/exam_document_test.dart`, and `test/legacy_document_fixtures_test.dart` test supported round-trips/defaults; no inspected case asserts rejection of duplicate/empty IDs, NaN/infinite geometry, non-positive dimensions, invalid membership or broken references. | **Not met.** No central invariant validator or corresponding negative acceptance suite is evidenced in the inspected paths. |
| **DC-L1-06 — Safe typed-content admission** | `exam_document.dart:191–238` represents content as generic `String type` plus `String content`; `fromMap` casts these fields but has no typed payload version/discriminator registry. | Existing model tests use values such as `text`, `question` and `pdf_background`; they do not test unsupported discriminator rejection or opaque preservation. | **Not met.** Generic type/content fields exist; a versioned typed envelope or explicit unknown-payload policy is not evidenced. |
| **DC-L1-07 — Coordinate compatibility baseline** | `exam_document.dart:2,170–188,191–215` documents logical A4 points and stores numeric page/element geometry; Page deserialization defaults missing dimensions to 595×842 at `:182–188`. PDF output currently fixes A4 in the output-service path already inventoried in the register §14.7.5 and the working ledger's cross-system trace (§22/§28); this is a PDF & Print dependency, not a Core implementation path. | `test/legacy_document_fixtures_test.dart:20–57,60–105` preserves default and custom/fractional values through model round-trips. These tests do not define units/origin/axes/bounds or prove Core validation. | **Open / partial.** Numeric preservation is tested in authored fixtures; the complete coordinate contract and safe rejection rules remain unapproved/unproven. |
| **DC-L1-08 — Deterministic serialization** | `exam_document.dart:26–52,177–188,215–239` defines map serialization/deserialization; nested page/element order follows list order. | `test/models/exam_document_test.dart:7–43`, `test/exam_document_test.dart:8–80,82–121`, and `test/legacy_document_fixtures_test.dart:35–57,93–105` test value round-trips. No inspected test compares canonical serialized output across repeated runs or verifies malformed/unsupported input policy. | **Partial.** Round-trip behavior is authored; deterministic canonical encoding and invalid-input handling are not established. |
| **DC-L1-09 — Version separation** | SQLite schema version 2 and v1→v2 `grade` column migration are in `lib/data/exam_database.dart:12–33`; document `schemaVersion` default and row mapping are in `exam_document.dart:8–20,26–51`. | `test/exam_database_test.dart:30–83` covers database persistence; `test/legacy_document_fixtures_test.dart:20–22,93–105` expects document schema version 1. No test demonstrates a document-schema migration dispatcher independent of DB migration. | **Partial.** Two version markers exist; only the SQLite column migration is evidenced. A document-version migration chain is absent in inspected source. |
| **DC-L1-10 — Persistence hand-off** | `exam_database.dart:47–50` accepts any `ExamDocument` and writes its map; editor/new/import/restore callers above invoke it directly. No accepted-snapshot type or Core token is visible in these signatures. | `test/exam_database_test.dart:30–83` proves authored SQLite save/reopen/update/delete behavior, not accepted-snapshot-only persistence or failed-commit isolation. | **Not met as Core hand-off.** Basic persistence exists, but the API does not evidence a Core-accepted snapshot boundary. |
| **DC-L1-11 — Minimum asset-reference safety** | Current assets are path strings in `ExamElement.content` and sheet `logoPath`; backup export reads paths and fails on missing page image at `lib/data/backup_service.dart:15–49`; restore writes files and rewrites paths before saving at `:58–108`. No stable AssetId/Core reference validator is present in these paths. | `test/exam_document_test.dart:8–80,123–147` checks path fields/project attachment shape; `test/exam_pdf_export_integration_test.dart:12–96` covers embedded project/asset payload round-trip as recorded in §22. No inspected test validates an AssetId graph or Core rejection of unresolved references. | **Not met.** Path-based compatibility behavior exists; the approved E6 AssetId contract and Core-level reference admission are not evidenced. |
| **DC-L1-12 — Minimum compatibility preservation** | Legacy defaults are applied in `exam_document.dart:39–51,121–165,182–188,224–239`. The importer maps legacy records to generic elements and saves at `legacy_import_service.dart:170–190`. Backup import reconstructs current model at `backup_service.dart:103–108`. | `test/legacy_document_fixtures_test.dart:20–105` covers synthetic fixtures and repeated round-trips; fixture provenance is explicitly synthetic in §6 and §27. No authentic anonymized production corpus was available in the inspected evidence. | **Partial / open.** Some current and synthetic legacy shapes round-trip; authentic historical compatibility and explicit unknown-field preservation/rejection are not proven. |
| **DC-L1-13 — Acceptance/rejection observability** | `exam_database.dart:47–50` returns `Future<void>` for save and has no Core acceptance result. `exam_editor_page.dart:97–115` handles thrown save errors locally; no shared structured rejection contract is visible. | No inspected test asserts structured Core acceptance/rejection codes, prior-state preservation on rejection or caller handling across entry paths. | **Not evidenced / not met.** Local exception handling is not a Core result contract. |
| **DC-L1-14 — Minimum evidence** | Required production boundary would span the editor, create, legacy-import, backup-restore, model and database paths cited above. No Core acceptance service/test target was found in the inspected production tree. | Authored related tests: `test/models/exam_document_test.dart`, `test/exam_document_test.dart`, `test/exam_database_test.dart`, `test/legacy_document_fixtures_test.dart`, and `test/exam_pdf_export_integration_test.dart`. Their limits are described above and in §22. No tests were run in this audit round. | **Not met.** Existing tests cover model/persistence/fixture behavior, not Core positive/negative acceptance, bypass prevention or accepted-state save/reopen. |

### 29.2 L1 source-path index

The principal production paths confirmed in this round are:

- **Root model and serializers:** `lib/models/exam_document.dart` — `ExamDocument.toMap/fromMap` (26–52), `ExamPage.toMap/fromMap` (170–188), `ExamElement.toMap/fromMap` (191–239).
- **Persistence:** `lib/data/exam_database.dart` — database schema/version and migration (12–33), direct save/read/delete (47–61).
- **Editor mutation/save:** `lib/features/editor/exam_editor_page.dart` — canonical object reconstruction and direct save (87–105); embedded project reconstruction uses `ExamDocument.fromMap` (around 274).
- **Create/read:** `lib/features/exams/exam_home_page.dart` — list reload (27–34), new document creation/direct save (36–49).
- **Legacy import:** `lib/data/legacy_import_service.dart` — generic document construction and direct save (175–190).
- **Backup/restore:** `lib/data/backup_service.dart` — export (15–55), import and direct restore save (58–108).

### 29.3 L1 test-evidence index

| Test file | Authored coverage relevant to L1 | Does not establish |
|---|---|---|
| `test/models/exam_document_test.dart` | Current root model map round-trip, OCR text preservation, default sheet settings | Core acceptance, invalid-state rejection, unique IDs, typed envelopes |
| `test/exam_document_test.dart` | Imported-page round-trip, supplied fragment metadata round-trip, PDF project attachment byte round-trip, side-label round-trip | Production reflow correctness, Core admission, semantic page/question identity |
| `test/exam_database_test.dart` | SQLite create/save/close/reopen/update/delete | Core-only accepted snapshot persistence, atomic asset/document transaction, rejection behavior |
| `test/legacy_document_fixtures_test.dart` | Synthetic legacy defaults, custom/fractional geometry, imported-PDF page round-trips | Authentic production legacy compatibility, general migration chain, Core validation |
| `test/exam_pdf_export_integration_test.dart` | Current PDF/project attachment and embedded asset round-trip (see §22) | Core acceptance, AssetId integrity or semantic output parity |

**Execution status:** every test above is classified as authored source only for this audit. No test command, CI workflow, APK build or device check was run.

### 29.4 L1 disposition after exact trace

- **DC-L1-01:** partial.
- **DC-L1-02 through DC-L1-06:** not met.
- **DC-L1-07:** open/partial.
- **DC-L1-08:** partial.
- **DC-L1-09:** partial.
- **DC-L1-10 through DC-L1-14:** not met.

The §26 overall L1 status remains **NOT MET**. The trace strengthens the evidence behind that status; it does not introduce a new requirement or authorize implementation.

### 29.5 Remaining trace work

1. Complete the same criterion-to-source/test matrix for all 20 L2 criteria, including exact E1–E7 and shared-system producer/consumer paths.
2. Where a criterion depends on an owner contract not yet frozen, record the dependency rather than assigning a speculative implementation path.
3. Reconcile exact test filenames and source references with the final controlling register only after L1 and L2 trace passes are complete.
4. Keep authored, executed, CI-verified and device-verified evidence as separate statuses.

**Round boundary:** this was read-only source/test inspection and documentation. No application source, schema, test, CI workflow or APK was modified or executed.


---

## 30. L2 — source-to-test trace for the twenty criteria (2026-11-30)

**Status:** First-pass static trace of DC-L2-01…DC-L2-20 against the current `phase-2-engine-map` production and test tree. This section extends the ownership crosswalk in §28; it does not replace it. It records present source evidence, missing production contracts, relevant authored test sources and the responsible owners. No test was executed. No CI, APK or device verification was performed.

**Classification rule:** “Not evidenced” means no production implementation/contract was located in the inspected source paths; it is not a claim about runtime behavior. “PoC only” is not production evidence. A test filename is evidence that test source exists, not that the test passed. No criterion or requirement is promoted to owner-approved status by this trace.

### 30.1 Twenty-criterion source/test matrix

| Criterion | Current production source trace | Related test source / evidence class | Trace result and ownership boundary |
|---|---|---|---|
| **DC-L2-01 — Complete typed domain envelopes** | `lib/models/exam_document.dart:191–239` retains generic `ExamElement.type/content`; no production versioned E1–E7 payload envelope is evidenced in the inspected model. | `test/models/exam_document_test.dart`, `test/exam_document_test.dart`; `test/engine_poc/math_renderer_poc_test.dart`, `geometry_primitives_poc_test.dart`, `text_rtl_poc_test.dart`, `question_model_poc_test.dart` are model/PoC evidence only. | **Not met.** E1–E7 own payload schemas and semantics; Core admits versioned envelopes and validates their structural/document-level integrity. |
| **DC-L2-02 — Stable Page identity/order** | `exam_document.dart:170–188`: `ExamPage` has dimensions/import flag/elements but no ID or independent order key. Editor traverses `_pages` by list order. | `test/exam_document_test.dart`, `test/legacy_document_fixtures_test.dart` round-trip page collections; no stable page-ID/independent-order assertion located. | **Not met.** Core owns canonical page identity/order; E1 presentation and Page Flow page assignment are projections/consumers. |
| **DC-L2-03 — Stable logical Question identity** | `exam_document.dart:191–212,224–239`: visual `ExamElement.id` plus optional `questionGroupId`; `exam_editor_page.dart:761–795` groups by `questionGroupId ?? id`. No first-class Question entity/identity contract is present. | `test/exam_document_test.dart:82–121` preserves supplied fragment metadata; `test/engine_poc/question_model_poc_test.dart` is PoC only. | **Not met.** E7 defines Question identity/semantics; Core enforces document-wide uniqueness and relationship integrity. Visual element IDs/group fallbacks are not proof of durable semantic identity. |
| **DC-L2-04 — Logical Part hierarchy** | No production Part model or parent/child question-part relation was located in `exam_document.dart` or the inspected editor paths. | `test/engine_poc/question_model_poc_test.dart` only; no production Part lifecycle test located. | **Not met / dependency-gated.** E7 must define the semantic Part boundary; E1/E2 visual fragments must not be inferred as semantic Parts. Core validates declared parent/owner links. |
| **DC-L2-05 — Fragment ownership and continuity** | `exam_editor_page.dart:735–758` builds one segment (`segmentIndex: 0`, `segmentCount: 1`); `:761–795` regroups fragments; `:847–896` rebuilds question elements. Cross-page fragmentation of one oversized logical question is not implemented in this path. | `test/exam_document_test.dart:82–121` round-trips manually supplied fragment metadata; `test/question_layout_test.dart` covers layout calculations, not the full production cross-page ownership lifecycle. | **Not met.** Page Flow generates fragment/page assignment; E1 presents; E2–E7 supply content; Core validates each fragment's unique semantic owner and page relation. |
| **DC-L2-06 — Explicit semantic ordering** | `exam_editor_page.dart:761–795` derives question order from page traversal and y-position, with segment sorting; no independent canonical question/part order field is evidenced. `ExamPage` order is list position. | No inspected test proves independent page/question/part order survives reorder/reflow. Existing fragment round-trip is insufficient. | **Not met.** Core owns page order; E7 owns question/part order; E1 owns visual z-order; Page Flow owns placement. These order domains must remain distinct. |
| **DC-L2-07 — Cross-domain reference integrity** | `exam_document.dart:26–52,177–239` serializes model fields but no central document graph/reference validator is present in the inspected production model or database paths. | Model round-trip tests cover values, not broken/cyclic/foreign cross-domain reference rejection. PoC tests do not establish production graph validation. | **Not met.** Core validates graph closure and ownership; domain engines define domain reference meaning; E6/E7 are principal dependencies. |
| **DC-L2-08 — E6 AssetId integration** | `exam_document.dart:224–239` stores image path in generic element content; `backup_service.dart:15–49,58–108` reads/writes file paths; `exam_pdf_export_service.dart:68–104` embeds path-keyed assets. No production AssetId registry/reference contract is evidenced. | `test/engine_poc/assets_registry_poc_test.dart` is PoC only; `test/exam_document_test.dart:123–147` and `test/exam_pdf_export_integration_test.dart` cover path/project payload round-trip, not AssetId ownership. | **Not met.** E6 owns IDs, bytes, metadata, variants and physical lifecycle; E7 owns ordered question-to-asset content relations; E1 owns placement interaction; Core validates document references only. |
| **DC-L2-09 — Question/Part grade ownership** | No production Grade Record or stable Question/Part mark owner is present in `exam_document.dart`. Historical `questionGrades` is positional; `sideLabelLeft/right` are strings. `exam_editor_page.dart:761–795,810–896` reconstructs questions and may drop side labels. | `test/engine_poc/question_model_poc_test.dart` uses a PoC mark model (not production); `test/exam_document_test.dart` checks side-label serialization only. No production grade-owner/reorder test located. | **Not met.** E7 owns optional integer-only grading modes, mark semantics and totals; Core validates stable owner links; Persistence stores accepted records. Never infer marks from side labels or positional legacy arrays. |
| **DC-L2-10 — Import/restore/duplicate operation contracts** | Backup restore: `backup_service.dart:58–108`; legacy import: `legacy_import_service.dart:170–190`; embedded PDF project import: `exam_editor_page.dart:196–274,396–418`; PDF page import: `:427–577`. No complete operation taxonomy covering restore-as-copy, replace, append/insert, import-as-new and duplicate is evidenced. | `test/legacy_document_fixtures_test.dart`, `test/exam_document_test.dart`, `test/exam_pdf_export_integration_test.dart` cover selected format/round-trip cases, not the full operation-policy matrix. | **Partial implementation; contract not met.** Core defines resulting document-state invariants; Command & History coordinates the operation; Persistence commits; E6 handles assets; E7 defines question/grade copy policy. Owner policy remains open. |
| **DC-L2-11 — Reference remapping** | Embedded-project import reconstructs source document data at `exam_editor_page.dart:196–274`; no complete old→new mapping for document/page/element/question/part/asset references is evidenced. Backup import restores the original document ID via serialized map at `backup_service.dart:103–108`. | No inspected test asserts collision-free identity remapping or closure of every internal reference after copy/import. | **Not met.** Import/duplicate coordinator performs mapping with owner-provided maps; Core validates completeness and absence of stale/colliding references. |
| **DC-L2-12 — Versioned document migrations** | `exam_database.dart:12–33` shows SQLite schema version 2 and DB migration; `exam_document.dart:8–20,26–51` stores document `schemaVersion` (default 1) but no document migration dispatcher is evidenced. | `test/exam_database_test.dart` covers DB persistence; `test/legacy_document_fixtures_test.dart` exercises synthetic model defaults/round-trips, not a migration chain. | **Not met.** Core owns document-schema adapters; Persistence owns SQLite schema/transaction migration; engines own payload-version migration. |
| **DC-L2-13 — Authentic legacy compatibility** | `legacy_import_service.dart:*` maps legacy records into generic elements; `backup_service.dart:58–108` restores current backup format. The inspected importer does not create typed Question/Part/Grade/Asset relations. | `test/legacy_document_fixtures_test.dart` and `test/fixtures/legacy_documents/README.md` explicitly use synthetic fixtures; no anonymized production DB/backup corpus was available in this evidence set. | **Not met.** Core + adapters + Persistence + E6/E7 must map only what evidence supports; ambiguous values must be preserved or rejected, never guessed. |
| **DC-L2-14 — Snapshot isolation** | `exam_document.dart:4–20,170–239` exposes mutable page/element lists and mutable model objects; no defensive deep-copy/immutable accepted-snapshot boundary is evidenced. | No inspected test mutates caller-owned nested lists/payloads after acceptance and checks accepted-state isolation. | **Not met.** Core defines accepted snapshot isolation; Command & History and Persistence consume it. This is distinct from DB transaction isolation. |
| **DC-L2-15 — Atomic mutation coordination** | Editor saves via `exam_editor_page.dart:97–105`; new-document flow saves via `exam_home_page.dart:36–49`; legacy import via `legacy_import_service.dart:175–190`; backup restore stages files then saves at `backup_service.dart:58–108`. No shared command/Core/Persistence/E6 atomic coordinator is evidenced. | `test/exam_database_test.dart` covers SQLite CRUD; no test spans asset staging + Core acceptance + Persistence commit + rollback. | **Not met.** Command & History coordinates the logical operation; Core accepts/rejects; Persistence commits; E6 stages/retains assets and participates in recovery. Core is not the transaction manager. |
| **DC-L2-16 — Reflow integration** | `exam_editor_page.dart:735–758,810–896` has question-specific segmentation/rebuild; current builder returns one segment and rejects an oversized question rather than creating cross-page fragments. No shared Page Flow engine contract is evidenced in production paths reviewed. | `test/question_layout_test.dart` covers layout helper behavior; `test/exam_document_test.dart` round-trips supplied segments. Neither proves cross-engine semantic reflow. | **Not met.** Page Flow computes placement/fragments; E1–E7 provide measurements/semantics; Core validates the resulting graph and identity continuity. |
| **DC-L2-17 — Restore and recovery integrity** | `backup_service.dart:58–108` writes restored asset files before `ExamDatabase.save`; no encompassing transaction/rollback is visible. Embedded PDF import writes extracted assets before the caller saves at `exam_editor_page.dart:196–274,396–418`. | `test/exam_pdf_export_integration_test.dart` covers successful embedded project/asset recovery only; no failure-injection tests for partial restore, corrupt/missing/duplicate assets or rollback were located. | **Not met.** Persistence/E6/import adapters coordinate staging and rollback; Core admits only a complete valid restored graph and preserves prior accepted state on failure. |
| **DC-L2-18 — Delete/retention integrity** | Question deletion: `exam_editor_page.dart:899–916`; page deletion: `:946–974`; document deletion: `exam_database.dart:59–61`. No corresponding production Grade Record, AssetId reference cleanup, tombstone/retention or Command & History delete lifecycle is evidenced. | `test/exam_database_test.dart` covers document-row deletion; no question/part dependent-data, asset retention or undo/delete test located. | **Open / not met.** E7 defines semantic cascade/retention for Question/Part/grades; E6 defines asset lifecycle; Command & History defines reversible history; Core rejects orphaned/reassigned references. Hard/soft delete policy remains undecided. |
| **DC-L2-19 — PDF/output consistency** | `exam_editor_page.dart:*` captures visible paper widgets for PDF; `exam_pdf_export_service.dart:*` builds PDF from visual page bytes and attaches serialized project JSON/assets. The output path is raster/visual, not a semantic Question/Part/grade/numbering renderer. | `test/exam_pdf_export_integration_test.dart` checks multi-page raster PDF/project attachment and asset payload; it does not compare semantic order, marks, numbering or typed blocks. | **Not met for semantic parity.** PDF & Print owns rendering/output; Core supplies accepted canonical snapshot; E2–E7 and E6 supply semantic content/assets. |
| **DC-L2-20 — Full release-scope acceptance evidence** | Relevant paths span the model, editor, create flow, import/backup, database, PDF output and E1–E7/shared-system owners. No single end-to-end Core/cross-system acceptance boundary is evidenced. | Related authored sources include `test/models/exam_document_test.dart`, `test/exam_document_test.dart`, `test/exam_database_test.dart`, `test/legacy_document_fixtures_test.dart`, `test/exam_pdf_export_integration_test.dart`, `test/question_layout_test.dart`, plus `test/engine_poc/*`. No tests were run. | **Not met.** Program-level gate across E1–E7, Command & History, Persistence, Page Flow, E6 assets and PDF & Print; not a Core-only test suite. |

### 30.2 Cross-cutting relationship findings

1. **Question and Part identity:** E7 must define semantic Question/Part IDs and parent-child semantics. Core enforces uniqueness and valid references. Element IDs, optional `questionGroupId`, segment indices, page indices, y-coordinates and display numbers are not substitutes for semantic identity.
2. **Grade ownership:** E7 owns the approved optional integer-only grade model, per-question/per-part allocation and derived totals. Core validates that every grade owner reference resolves to the intended semantic object. Persistence stores accepted records. Historical `questionGrades` and side-label strings remain compatibility inputs, not canonical owners; no positional reassociation or numeric coercion is permitted without evidence and an approved migration rule.
3. **Assets:** E6 owns AssetIds, bytes, metadata, variants, file intake and lifecycle. E7 owns ordered content relations that attach assets to questions/parts. E1 owns generic placement/transform interaction. Core validates stable references and graph closure only.
4. **Reflow:** Page Flow owns fragmentation and page assignment; E1 owns scene/coordinate presentation; E2–E7 provide domain measurement and semantic content; Core checks identity/relationship continuity and accepts or rejects the resulting candidate.
5. **Import and restore:** Legacy/PDF/backup adapters produce candidate content. Command & History coordinates the logical operation; E6 stages assets; Core validates and accepts the candidate; Persistence commits it. Restore-in-place, restore-as-copy, replace-content, append/insert, import-as-new and duplicate are distinct operations and must not share implicit ID/grade semantics.
6. **Deletion:** E7 defines semantic deletion of Question/Part and dependent grade data; E6 determines asset retention/reference release; Command & History governs undo/redo retention; Core rejects dangling references. No cascade, hard-delete, soft-delete or tombstone policy is assumed here.
7. **Output:** PDF & Print owns rendering and print fidelity. It consumes an accepted semantic snapshot and resolved E6 assets; Core does not own PDF generation. Existing raster export remains evidence only for the current visual path.
8. **Shared systems:** Command & History owns mutation orchestration/history; Persistence owns durable commit, database migration and recovery mechanics; Page Flow owns reflow; Core owns final document-state admission and graph integrity. These responsibilities are complementary, not interchangeable.

### 30.3 Evidence and status summary

- **20/20 criteria traced at a first-pass source/test level.**
- **No criterion is marked met by this trace.** Current production code demonstrates selected generic document, path-based asset, import/backup, question grouping and raster PDF behavior; it does not establish the complete L2 contract.
- Relevant tests are **authored source only**. PoC tests remain PoC. No test execution, CI result, APK build, device verification or output verification is claimed.
- Criteria depending on owner policies remain blocked, particularly DC-L2-10/11/15/17/18. Authentic legacy data blocks DC-L2-13. Approved E7 contracts are dependencies for DC-L2-03/04/06/09; E6 contract for DC-L2-08; Page Flow for DC-L2-05/16; PDF & Print for DC-L2-19.
- This trace does not independently close the seven engine audits and does not establish that all release-one engine payload contracts are owner-approved.

### 30.4 Disposition and next work

**L2 remains NOT MET.** The 20 criteria are a cross-system acceptance envelope, not 20 Core-only implementation tasks. The ownership split in §28 is retained. No criterion is promoted to owner-approved status; no unresolved policy is silently decided.

Next, reconcile the exact current owner-approved E1–E7 payload/identity contracts and the shared-system contracts against these 20 rows, then resolve the operation policies that affect identity/data loss. Only after that should the L2 matrix be reviewed for gaps/overlaps and prepared for owner decision. Do not modify application code, create/run tests, run CI or build an APK under the current audit restriction.

**Round boundary:** static repository inspection and documentation only. No application code, schema, test, CI workflow or APK was modified or executed.


---

## 31. L2 controlling-contract reconciliation — owner status and dependency correction (2026-11-30)

**Purpose:** Reconcile the first-pass DC-L2-01…DC-L2-20 matrix in §30 against the controlling requirements, the current seven-engine register, the accepted E6 contract and the separate shared-system audit. This section corrects interpretation where a technical gap, an approved product requirement, a proposed requirement and an unapproved implementation contract were previously too close together.

**Status:** Static document reconciliation only. This section does not approve any new scope, promote a proposal, close L2, or authorize implementation.

### 31.1 Authority hierarchy established by the controlling records

| Source | Actual authority/status | Consequence for Document Core L2 |
|---|---|---|
| `REQUIREMENTS_SPEC_v1.2.md` — official owner-approved baseline; read-only historical source at `Xhdkxnnd/exam-editor-pro`, commit `c19c812240860829660ee26c32b1469bb970260c`, blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`, §§2, 4, 11, 18–20 | Document version is marked **APPROVED FINAL**; each requirement retains its own explicit status: DATA-001–004 **PROPOSED**, DATA-005 **APPROVED + VERIFY**, DATA-006 **APPROVED — PLANNED**, LEGACY-001/002/004 **APPROVED**, LEGACY-003 **PROPOSED**. | This is the controlling v1.2 baseline for these IDs. Document-level approval does not promote rows explicitly marked PROPOSED. The twenty audit criteria remain a traceability framework, not an implicit approval of proposed scope. |
| `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` §§3–4, 10–12 | Core L1/L2/L3 allocation remains provisional; the document explicitly requires owner approval of requirements, entity set, identity guarantees and unknown-schema behavior. | Do not describe the L2 decomposition or the twenty criteria as owner-approved acceptance scope. |
| `DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md` | Proposed analysis pending owner approval. | Its dependency model is useful technical analysis, not an approved global implementation order or authorization. |
| Seven-engine register §13 (E7 owner-approved product requirements, 2026-11-30) | Question library/composition, main/sub-question relationships, multiple/interleaved images and content, optional integer-only marks, optional numbering and ownership boundaries are **OWNER-APPROVED PRODUCT REQUIREMENTS**. E7 schema, engine-level L1/L2/L3 allocation and implementation are explicitly not approved by §13. | These product behaviors are binding inputs to E7/Core contract design. They do not approve a concrete Question/Part schema, Core entity graph, migration, or production implementation. |
| Seven-engine register §9.11 and `PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on `main` | E6 architecture/lifecycle contract and L1/L2/L3 allocation are accepted/owner-approved at specification level, subject to the recorded safeguards. | E6 stable immutable AssetId, managed-copy default, explicit references, no silent cascade deletion, staged integrity protocol, Deleted/30-day retention and safe backup/restore are controlling E6 architecture. E6 implementation/device/release acceptance remains open. The exact ID format, persistence schema and other listed technical parameters remain deferred. |
| Seven-engine register §14.7 (five shared systems) | The shared-system L1/L2/L3 crosswalk is explicitly **provisional**, not owner-approved scope. | The shared-system portions of DC-L2-10/14/15/17/18/19/20 are audit gates and dependencies, not a newly approved shared-system feature commitment. |
| E1 coordinate review `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` | Page origin/axes and canonical page unit remain open; legacy numeric preservation is a non-destructive requirement only. Precision policy and PDF page mapping remain open/blocked. | Core must not freeze page-space units, axis conventions, coordinate conversions or physical page mapping by assumption. Preserve legacy values; do not silently rescale them. |
| Seven-engine register §14.1–§14.6 | Shared-system production source audit records Core acceptance, Command & History, cross-resource Persistence and general Page Flow as absent/not evidenced or partial in the inspected production paths; PDF & Print is currently raster visual export plus print hand-off. | Current implementation findings are evidence of gaps in inspected paths, not approval of the full future shared-system scope and not proof of runtime failure. |

### 31.2 Corrections and qualifications to §30

1. **DC-L2-01 (typed envelopes):** retain **not evidenced in current production model**. Do not treat a complete E2–E7 typed payload schema as already approved by REQ-DATA-001/002; those requirements remain proposed. The approved E7 product behaviors and accepted E6 contract are constraints for their respective future owner contracts, not approval of a universal Core payload schema.
2. **DC-L2-02 (Page identity/order):** stable Page ID is present in proposed REQ-DATA-002/003, not yet owner-approved through the dedicated Core audit. Record the missing production Page ID as a source gap and the proposed identity requirement as awaiting owner disposition. E1 page-space conventions remain open separately.
3. **DC-L2-03/04/05/06 (Question/Part/fragment/order):** E7's product requirements for stable logical question identity, explicit parent-child relationships and independence from page location/visual numbering are owner-approved. However, the concrete ID format, canonical aggregate/payload, fragment-to-question mapping, ordering fields and migration semantics are not approved by E7 §13. The production implementation remains absent in the inspected path. Core's role is document-wide uniqueness/reference validation; E7 owns semantic Question/Part meaning; Page Flow owns fragmentation/assignment; E1 owns spatial presentation.
4. **DC-L2-08 (assets):** supersede any implication that E6's asset identity/lifecycle contract is merely an unresolved proposal. The accepted E6 contract on `main` is controlling at architecture/specification level. The production code still uses path-based references in the inspected model and is not evidence of the accepted E6 implementation. Exact ID-generation strategy and persistence schema remain open under E6 §9.11.6.
5. **DC-L2-09 (grades):** the optional integer-only grading behavior is owner-approved E7 product scope: main-question marks, independent part marks, partial marks, manual/automatic distribution, section/question/exam totals, non-scored items and target total. Fractional marks are explicitly unsupported. The current production model still lacks canonical Grade Records/owner references. Do not infer canonical marks from legacy side-label strings or positional legacy fields. The detailed E7 grade schema and engine-level L1/L2 allocation are not approved by §13.
6. **DC-L2-10/11/15/17 (import, restore, remapping and atomicity):** keep the observed sequential file-write/database-save behavior as a current-source gap. The E6 contract requires staged verified asset writes and recoverable restore; Persistence and Command & History must define their own transaction/command boundaries. Core validates the candidate document graph and accepts/rejects it; Core is not the filesystem journal, database transaction manager or command dispatcher. Restore-in-place, restore-as-copy, duplicate, import-as-new, replace and append/insert still require explicit operation-specific identity/grade/reference mapping policies.
7. **DC-L2-12/13 (migration/legacy):** approved REQ-DATA-005 and REQ-LEGACY-001/002/004 impose real compatibility and non-regression gates. Synthetic fixtures do not prove historical compatibility. REQ-LEGACY-003's gradual migration mechanism remains proposed. No destructive conversion or source rewrite is authorized by the audit.
8. **DC-L2-14 (snapshot isolation):** the observed mutable model is a technical finding. The exact immutable snapshot/revision interface must be reconciled with the still-proposed Core contract and the Command & History hand-off; do not define history ownership inside Core.
9. **DC-L2-16 (reflow):** the one-segment legacy builder and question-only reflow are current-source findings. A general Page Flow L2 contract is not owner-approved by the provisional shared-system crosswalk. E7 question continuation constraints and E2 measurement are owner-engine inputs; Core validates identity/reference continuity after a candidate flow result.
10. **DC-L2-18 (delete/retention):** distinguish two separately owned lifecycles. E6 managed assets have an accepted logical-delete/Deleted/30-calendar-day retention contract and block deletion while active references/in-flight operations remain. E7 semantic Question/Part/grade deletion policy and Command & History undo retention are not settled by the E6 contract. Core must reject dangling references, not invent cascade policy.
11. **DC-L2-19 (output):** raster PDF capture is the current implementation evidence. PDF & Print's future semantic renderer scope and shared-system L1/L2/L3 classification remain subject to separate approval. Core supplies accepted canonical state; PDF & Print owns output composition and fidelity.
12. **DC-L2-20 (release acceptance):** a cross-system gate is technically necessary to claim a complete document lifecycle, but the provisional shared-system crosswalk is not itself approved release scope. Keep it as a dependency/acceptance gap; do not call it an approved commitment or a Core-only gate.

### 31.3 Ownership matrix — corrected authority boundaries

| Concern | Product/domain authority | Shared-system responsibility | Core responsibility | Explicit non-owner |
|---|---|---|---|---|
| Document identity and document-wide invariants | Core requirements remain partly proposed; approved legacy/data-integrity constraints apply | Persistence stores accepted state | Canonical document state, graph validation, final accept/reject | Editor widgets, PDF renderer, database |
| Page identity and page-space | E1 owns spatial semantics; exact origin/unit/precision still open | Page Flow consumes page constraints | Stable document reference integrity once Page contract is approved | Core must not invent axes, units or PDF points |
| Question/Part identity and hierarchy | E7 owns semantic Question/Part model; product behavior approved, concrete schema not yet approved | Command & History routes changes; Page Flow assigns fragments | Uniqueness and document-wide relationship/reference integrity | E1 coordinates, display numbers, page indexes, segment positions |
| Grades and numbering | E7 owns optional integer-only grade and optional numbering semantics | Persistence stores accepted values; PDF & Print renders them | Validate references/structural consistency only | Core must not calculate domain totals or own numbering policy |
| Assets | E6 accepted contract owns AssetId, metadata, bytes, references and lifecycle | Persistence stores catalog/relations; backup/restore coordinates packages; PDF & Print consumes resolved bytes | Validate document-to-asset reference consistency | Core must not own file paths, bytes, trash, retention or garbage collection |
| Typed content E2–E5 | Each engine owns payload meaning and validation | Page Flow/PDF & Print consume owner-defined interfaces | Envelope/version/reference admission and document-level integrity, once approved | Core must not reimplement text/math/geometry/chemistry semantics |
| Reflow and fragmentation | E7 defines semantic continuation constraints; E1 defines page geometry | Page Flow computes placement and fragmentation; Command & History coordinates accepted operation | Validate preserved semantic identity and reference graph | Core does not paginate or measure content |
| Import/restore/duplicate | Source adapters plus E6/E7 supply mapping rules | Command & History coordinates operation; Persistence commits; E6 stages managed files | Validate candidate state and accept/reject | Core does not decide all source-specific transformation semantics |
| Deletion | E7 defines Question/Part/grade behavior; E6 defines asset lifecycle | Command & History owns reversible history; Persistence commits durable state | Reject orphaned/dangling references | Core does not impose unapproved cascade or retention policy |
| PDF/export | E1–E7 provide canonical data and resources | PDF & Print composes/export/print | Supplies accepted state only | Core does not render PDF or define printer fidelity |

### 31.4 Decision-sensitive open items — no inferred answers

The following cannot be closed by source inspection alone and remain explicit owner/system gates:

- Promote or retain as proposed REQ-DATA-001–004; settle exact Core entity set and whether Style/Template/Font are entities, metadata or external references.
- Approve Core L1/L2/L3 scope and the twenty-criterion audit crosswalk as a scope/acceptance instrument, if intended.
- Approve the minimum E1 page-space contract (origin, axes, canonical unit, precision, bounds, conversions) before spatial invariants are frozen.
- Approve E7's detailed canonical Question/Part/ContentBlock/Fragment/Grade/Numbering model and its L1/L2/L3 allocation; the product requirements are approved, not the schema.
- Confirm the E6 accepted contract is the controlling branch-independent architecture source for this audit; the current register already points to `main`.
- Define operation-specific ID/reference/grade semantics for import-as-new, restore-in-place, restore-as-copy, duplicate, replace and append/insert.
- Define the shared Command & History/Core acceptance hand-off and failure semantics; define Persistence's accepted-state and cross-resource recovery boundary.
- Determine how unknown older/newer schema versions and unknown typed payloads are preserved/rejected without destructive loss.
- Obtain authentic historical SQLite/document_json/backup samples for REQ-DATA-005 and the approved legacy compatibility gates.

No answer is inferred in this audit.

### 31.5 Corrected status of the twenty criteria

The §30 matrix remains a useful **technical coverage index**, but its “not met” labels must be read with the following precision:

- **Current production gap:** no implementation/contract was evidenced in the inspected production source paths.
- **Approved product requirement, implementation absent:** product behavior is binding (notably E7 §13), but implementation/schema/evidence is still missing.
- **Accepted architecture, implementation absent:** architecture is binding (notably E6 accepted contract), but production integration and acceptance remain open.
- **Proposed requirement / provisional level:** do not classify as an approved product failure or committed release requirement until the owner decides.
- **External shared-system dependency:** record the missing contract/evidence under its actual owner; do not attribute it to Document Core.
- **Evidence not yet obtained:** especially authentic legacy data, executed CI, Android-device, restore, PDF and physical-print evidence.

Accordingly, **L2 remains OPEN / NOT CLOSED**, but this is not equivalent to saying that all twenty criteria are approved product requirements and already failed. The audit must distinguish approval state, production implementation state and evidence state in every row before any closure recommendation.

### 31.6 Reconciliation disposition

- Section 30 is retained as the first-pass source/test trace.
- This section is the controlling qualification of §30 where approval status or ownership was too broadly stated.
- No requirement, E7 schema, Core L2 scope, shared-system L2 scope, operation policy or implementation sequence is newly approved here.
- The next pass is a row-by-row status normalization of DC-L2-01…DC-L2-20 using the classifications in §31.5, followed by a final source re-fetch against the controlling owner documents.
- No application code, database schema, test, CI workflow or APK was modified or executed in this round.


---

## 32. DC-L2-01…DC-L2-20 — normalized approval / implementation / evidence register (2026-11-30)

**Status:** Audit normalization based on §§30–31 and the controlling owner records cited there. This is not owner approval of the twenty-criterion set. “Approval” below refers only to the underlying requirement or architecture already recorded in its authoritative source.

| ID | Subject | Approval / authority state | Current production / evidence state | Accountable owner boundary | Normalized disposition |
|---|---|---|---|---|---|
| **01** | Typed domain envelopes | Core typed-model requirements REQ-DATA-001/002 are **PROPOSED**. E2–E7 domain semantics remain engine-owned; E7 product behavior and E6 architecture are separately approved. | Generic `type/content` fields; no complete typed envelope/admission layer evidenced. Tests/PoCs do not establish production integration. | E2–E7 define payloads/validators; Core defines envelope admission and document-wide integrity after scope approval. | **Production gap + scope decision pending.** Do not freeze a universal payload schema. |
| **02** | Page identity and order | Page entity/stable-ID requirement in REQ-DATA-002/003 is **PROPOSED**. E1 page-space origin/unit/precision remain open. | `ExamPage` has no stable ID in inspected production model; list position is current order. | E1 owns spatial semantics; Core owns canonical page identity/order if approved. Page Flow consumes the contract. | **Production gap + proposed requirement.** No page-space assumptions approved. |
| **03** | Logical Question identity | E7 stable identity independent of position/page/numbering is **OWNER-APPROVED product behavior**; concrete schema/ID policy is not approved. | Current `questionGroupId` is optional visual grouping metadata; no production logical Question aggregate evidenced. | E7 owns identity semantics; Core enforces uniqueness and graph integrity. | **Approved behavior / schema pending / implementation gap.** |
| **04** | Part hierarchy | E7 main/sub-question explicit parent-child relationship is **OWNER-APPROVED product behavior**; detailed Part model and level allocation remain open. | No production Part entity/typed relation evidenced in inspected paths. | E7 owns parent-child semantics and part behavior; Core validates references. | **Approved behavior / schema pending / implementation gap.** |
| **05** | Fragment ownership and continuity | E7 requires question identity independent of page location and content composition; E1/E7/Page Flow implementation details remain contract work. | Current builder creates one segment and rejects oversized question; manually serialized segment metadata round-trip is not operational fragmentation evidence. | Page Flow creates fragments/placement; E7 defines continuation constraints; Core validates stable ownership and references; E1 owns presentation geometry. | **Approved semantic constraint / integration contracts and implementation absent.** |
| **06** | Semantic ordering | E7 requires question/part identity independent of visual position and displayed numbering; exact canonical ordering fields are not yet approved. | Order currently derived from page traversal/y-position in inspected path; no independent canonical order model evidenced. | E7 owns question/part order; Core owns page order/document-level consistency; E1 owns z-order; Page Flow owns placement. | **Approved separation principle / concrete order contract pending / implementation gap.** |
| **07** | Cross-domain reference integrity | Document-wide integrity is part of Core's proposed scope and approved data-integrity constraints; exact entity graph under REQ-DATA-002 remains proposed. | No central production graph validator evidenced. | Core validates document graph; E1–E7/E6 define reference meaning; shared systems persist/coordinate. | **Technical requirement boundary clear; exact graph scope pending; production gap.** |
| **08** | E6 AssetId integration | **ACCEPTED architecture** in E6 contract on `main`; L1/L2/L3 allocation owner-approved in register §9.11. | Inspected production uses paths; E6 PoC is not production registry. | E6 owns immutable IDs, records, bytes, references and lifecycle; Core validates document reference consistency; E7 owns question-to-content relation. | **Accepted architecture / production integration gap.** Exact ID generation and catalog schema remain deferred. |
| **09** | Question/Part grade ownership | E7 optional integer-only marks, main/part marks, partial marks, manual/automatic distribution, totals and non-scored items are **OWNER-APPROVED product requirements**. Detailed schema/engine L1/L2/L3 allocation remains open. | No canonical production grade record/owner reference evidenced; legacy side labels are display strings and positional legacy data is not a canonical grade model. | E7 owns grade semantics and calculations; Core validates owner references; Persistence stores accepted records; PDF & Print renders. | **Approved behavior / schema pending / production gap.** Fractional marks remain explicitly excluded. |
| **10** | Import/restore/duplicate operation contracts | E6 backup/restore architecture is accepted; legacy preservation requirements are approved. Operation taxonomy and E7 copy/grade semantics are not fully decided. | Current backup, legacy and embedded-PDF paths exist but do not evidence one coordinated operation contract. | Adapters define source conversion; Command & History coordinates; E6 stages assets; Core validates candidate; Persistence commits. | **Partial legacy behavior / operation policies pending / integration gap.** |
| **11** | Reference remapping | No owner-approved universal remapping policy for duplicate/import-as-new/restore-as-copy was found. | Complete old→new mapping for document/page/element/question/part/asset is not evidenced. | Operation coordinator applies owner-supplied mappings; E6/E7 define owned IDs; Core validates graph closure/collisions. | **Open owner/system decision + production gap.** |
| **12** | Versioned document migrations | REQ-DATA-005 legacy-read compatibility is **APPROVED + VERIFY**; REQ-LEGACY-003 gradual migration remains **PROPOSED**. E6 requires versioned asset package/migration handling. | SQLite v1→v2 migration and document schemaVersion field exist; no complete document-schema migration chain evidenced. | Core owns document-schema adapters; Persistence owns database migration/transactions; E6 and E2–E7 own their payload/storage migrations. | **Approved compatibility gate / migration design and authentic evidence missing.** |
| **13** | Authentic legacy compatibility | REQ-DATA-005 and REQ-LEGACY-001/002/004 are **APPROVED**; source-preserving/non-regression constraints are binding. | Synthetic fixtures only in inspected test set; authentic historical database/backup corpus not evidenced. | Core + legacy adapters + Persistence + relevant engine owners. | **Approved requirement / verification blocked by missing authentic data and mapping evidence.** |
| **14** | Snapshot isolation | Not separately owner-approved as a specific API/immutability mechanism; Core L2 decomposition and shared-system crosswalk remain provisional. | Mutable lists/model objects are exposed in current model; no accepted-snapshot isolation test evidenced. | Core defines accepted-state immutability boundary if approved; Command & History owns history/revisions; Persistence stores accepted state. | **Technical risk evidenced / exact contract pending.** |
| **15** | Atomic mutation coordination | E6 staged-write/recovery principles are accepted; Command & History and shared-system L2 allocation remain provisional/unclosed. | Direct editor/import/restore saves and sequential asset writes are evidenced; no cross-system atomic coordinator found. | Command & History coordinates operation; Core accepts/rejects; Persistence commits DB state; E6 journals file operations. | **Accepted E6 safety principle + shared transaction contract pending / production gap.** |
| **16** | Reflow integration | E7 identity/parent-child semantics are approved; general Page Flow L1/L2 scope is provisional in shared-system register; E1 spatial details remain open. | Legacy question-only reflow; one segment per question; no general cross-engine flow service evidenced. | Page Flow computes flow; E1 supplies page geometry; E2–E7 supply measurement/semantics; Core validates identity/reference continuity. | **Owner inputs partly approved / shared-system scope pending / production gap.** |
| **17** | Restore and recovery integrity | E6 safe staged backup/restore and failed-restore protection are **ACCEPTED architecture**; Core/Persistence/Command integration details remain open. | Current backup writes asset files before document save; rollback across files and DB is not evidenced. | E6 stages/verifies assets; Persistence manages durable consistency; Command & History coordinates; Core accepts complete candidate state. | **Accepted E6 principle / end-to-end implementation and evidence gap.** |
| **18** | Delete/retention integrity | E6 asset logical delete, Deleted, restore, manual permanent delete and 30-calendar-day retention are **ACCEPTED architecture**. E7 Question/Part/grade cascade and undo policy are not approved by E6. | Document-row/page/question delete paths exist; no complete semantic dependent-data/asset-reference lifecycle evidenced. | E7 defines Question/Part/grade deletion; E6 owns asset lifecycle and reference protection; Command & History owns undo/redo; Core rejects dangling refs. | **Asset policy accepted / question deletion policy pending / integration gap.** |
| **19** | PDF/output consistency | Existing raster PDF behavior is established. Future semantic renderer and shared PDF & Print L1/L2 scope are not owner-approved by provisional §14.7. | Widget capture to PNG and fixed-A4 output; attached project payload is separate from visual PDF semantics. | PDF & Print owns output; Core supplies accepted state; E1–E7 provide typed data; E6 resolves bytes. | **Current behavior evidenced / future output contract and acceptance scope pending.** |
| **20** | Full release-scope acceptance | Cross-system completeness is a necessary audit question; shared-system L1/L2/L3 crosswalk remains **PROVISIONAL** and is not a new approved release scope. | No single end-to-end accepted-document lifecycle evidence; no tests were run in this audit. | Program-level gate across E1–E7 and shared systems; each owner supplies its own contract/evidence; Core is not sole owner of all outcomes. | **Cross-system dependency gate / approval and execution evidence pending.** |

### 32.1 Counts by normalized state

These counts classify the twenty rows by their principal blocker; they are not completion percentages and do not imply a mutually exclusive implementation plan:

- **Approved product behavior / accepted architecture exists, implementation or integration still absent:** DC-L2-03, 04, 05, 08, 09, 13, 17; with partial approved sub-scope in 06, 10, 12, 15, 16, 18.
- **Proposed or provisional Core/shared scope, requiring owner disposition before being called approved acceptance scope:** DC-L2-01, 02, 07, 14, 16, 19, 20.
- **Explicit operation/migration policy still unresolved:** DC-L2-10, 11, 12, 14, 15, 18.
- **Authentic external evidence unavailable:** DC-L2-13; execution/device/output evidence remains absent across applicable rows.

### 32.2 Audit control conclusion

1. All twenty rows now distinguish approval state from source implementation and execution evidence.
2. E7 product behavior is not downgraded merely because its schema/implementation is absent.
3. E6 accepted architecture is not downgraded to a proposal; conversely it is not misreported as implemented or release-accepted.
4. The proposed Core requirements and provisional shared-system crosswalk are not silently promoted.
5. No single system is assigned another system's implementation duties.
6. **Document Core L2 remains OPEN / NOT CLOSED.** The next work is to verify whether each row is necessary for the approved Core L2 scope, identify the minimum owner contract needed, and obtain explicit owner dispositions for proposed scope. No implementation or test execution follows from this audit normalization.

**Round boundary:** repository-document reconciliation and documentation only. No application code, schema, tests, CI, APK or runtime behavior was changed or executed.


---

## 33. L2 minimum-scope boundary — Core exit gates vs external dependencies (2026-11-30)

**Purpose:** Derive the minimum defensible Document Core L2 boundary from the dedicated Core audit §§2–4, the normalized twenty-row register in §32, and the owner boundaries reconciled in §31. This section is a scope analysis, not an approval of L2 scope or a change to the owner-approved E6/E7 requirements.

### 33.1 Scope rule

A criterion belongs to the **Document Core exit gate** only to the extent that it tests a responsibility owned by Core: canonical document-state admission, document-owned identity/relationships, document-wide invariants, schema interpretation, non-destructive compatibility and final accept/reject behavior.

A criterion belongs to an **external dependency gate** when the implementation or decision is owned by E1–E7 or a shared system. Core may require a valid owner contract and verify the resulting document-level invariants, but must not implement that owner's behavior or claim its completion.

A criterion may therefore have two separate sub-results:
- **Core sub-result:** Core's own contract and boundary are present and evidenced.
- **Owner/dependency sub-result:** the external contract and its integration are present and evidenced.

Do not collapse these into one “Core failed” result.

### 33.2 Minimum Core L2 exit-gate proposal

| Core gate | Derived minimum capability | Source criteria | Required evidence owned by Core | Exclusions / dependency |
|---|---|---|---|---|
| **C-L2-A — Canonical document envelope and admission** | A versioned canonical document envelope with explicit supported schema/version and a single validation/acceptance boundary. Unknown/malformed data must be rejected or preserved through an explicit compatibility path, never silently fabricated. | DC-L2-01, 07, 12, 14 | Canonical model/envelope contract; supported-version policy; central validator; acceptance result contract; malformed/unknown-version negative cases; all mutation entry points shown to pass through acceptance. | E2–E7 define typed payload meaning. Core does not own their internal schemas or domain validators. Snapshot/revision mechanics must be coordinated with Command & History. |
| **C-L2-B — Document-owned identity and relationship integrity** | Stable identity for Core-owned document entities and document-wide uniqueness/reference checks. External IDs are treated as opaque owner-issued references with explicit owner contracts. | DC-L2-02, 03, 04, 05, 06, 07, 08, 09, 11 | Entity ownership register; identity uniqueness rules for Core-owned entities; cross-page/document graph validator; dangling/duplicate/collision rejection; accepted relationship graph. | Page identity awaits Core/E1 disposition; Question/Part/Grade IDs and semantics belong to E7; AssetId belongs to E6; fragment creation belongs to Page Flow; Core validates only graph integrity and continuity. |
| **C-L2-C — Deterministic serialization and non-destructive schema evolution** | Canonical serialization/deserialization for approved current entities, explicit document-schema versions, and safe older/newer/unknown-version behavior. | DC-L2-01, 12, 13 | Schema-version dispatch; deterministic mapping for supported versions; preservation/diagnostic behavior for unsupported fields/versions; migration reports; failure leaves source intact. | Persistence owns DB schema and transaction mechanics; E2–E7/E6 own payload/resource migrations. No coordinate-unit conversion until E1/P1–P3 decisions. |
| **C-L2-D — Legacy compatibility and source preservation** | Read and preserve actual legacy document records required by approved REQ-DATA-005 and REQ-LEGACY-001/002/004; any conversion must be explicit, traceable and recoverable. | DC-L2-12, 13 | Authentic historical corpus; source-to-target field mapping; legacy function trace; non-regression matrix; exact preservation/round-trip rules; failure/recovery evidence. | REQ-LEGACY-003 gradual migration remains proposed. Synthetic fixtures are supplemental only. Persistence and E6 own database/asset restoration mechanics. |
| **C-L2-E — Candidate-state validation and final acceptance** | All create/edit/import/restore/duplicate/reorder/delete/reflow candidates enter one Core validation and accept/reject boundary before becoming canonical persisted state. | DC-L2-07, 10, 11, 14, 15, 16, 17, 18 | Call-graph/source trace for every candidate-producing entry point; validator outcomes; rejected candidate leaves prior canonical state unchanged; explicit acceptance payload/version. | Command & History owns command routing and undo/redo; Persistence owns durable commit; E6 owns asset staging/lifecycle; Page Flow owns pagination; E7 owns semantic mutation policy. Cross-resource atomicity is not a Core implementation duty. |

**Interpretation:** C-L2-A…E are the proposed minimum Core exit gates derived from the existing Core responsibility statement. They do not make every row of the twenty-criterion framework a Core-owned feature. The Core owner must approve this decomposition before it becomes the binding L2 acceptance checklist.

### 33.3 External dependency gates — required for end-to-end document lifecycle, not Core-owned implementation

| Dependency gate | Required owner deliverable | Related criteria | What Core may verify | What Core must not own |
|---|---|---|---|---|
| **D-E1 — Page-space contract** | Approved page identity/page-space contract: origin, axes, unit/profile, precision, bounds and legacy behavior. | 02, 05, 16, 19 | That persisted page metadata is structurally valid and that references resolve. | Coordinate transforms, camera, gestures, geometry interpretation or physical PDF mapping. |
| **D-E6 — Managed assets** | Accepted E6 contract integration: stable AssetId references, staged writes, integrity verification, backup/restore, reference protection and retention lifecycle. | 08, 10, 11, 15, 17, 18, 19 | That document references point to valid owner-issued assets and no dangling references remain. | File bytes/paths, registry/catalog, asset storage, trash, retention, garbage collection or filesystem journal. |
| **D-E7 — Exam/question domain** | Approved detailed Question/Part/content/fragment/grade/numbering contracts and operation semantics consistent with owner-approved product behavior. | 03, 04, 05, 06, 09, 10, 11, 16, 18, 19 | Uniqueness and validity of external references, document graph closure and preservation of identity across accepted candidate states. | Question hierarchy meaning, grade calculation/distribution, numbering policy, semantic delete/cascade rules or continuation semantics. |
| **D-CH — Command & History** | Command lifecycle, candidate construction, acceptance hand-off, undo/redo and failure compensation contract. | 10, 11, 14, 15, 17, 18 | That candidate state is validated before Core acceptance and accepted-state version/revision is coherent. | Command dispatch, history stack, inverse commands, undo retention or cross-system compensation implementation. |
| **D-P — Persistence** | Accepted-state storage contract, document/database migrations, transactional writes and crash recovery. | 12, 13, 15, 17, 18, 20 | That only Core-accepted state is eligible for durable persistence and schema/version metadata is coherent. | SQLite transaction manager, DB schema migration, file/database atomic commit or backup journal. |
| **D-PF — Page Flow** | Cross-engine measurement/placement/reflow/fragmentation contract and stable continuation mapping. | 05, 06, 10, 11, 16, 19 | That resulting candidate retains semantic IDs/references and has no duplicate or orphaned document relationships. | Pagination, line breaking, placement, fragment creation or layout optimization. |
| **D-PDF — PDF & Print** | Output source contract, page mapping, rendering fidelity, export/print and compatibility behavior. | 13, 17, 19, 20 | That export consumes a known accepted document snapshot/version where the integration boundary is defined. | PDF composition, fonts, text shaping, vector/raster rendering, MediaBox, printer behavior or output fidelity. |
| **D-E2–E5 — Typed content owners** | Versioned typed payload schemas and owner validators for text, math, geometry and chemistry. | 01, 07, 12, 13, 16, 19 | Envelope/version admission and document-level relationship integrity. | Text/math/geometry/chemistry semantics, metrics or domain-specific validation. |

### 33.4 Criteria classification for scope accounting

| Criteria | Core exit-gate coverage | External dependency coverage | Classification |
|---|---|---|---|
| 01 | Envelope/version admission only | Typed payload schemas E2–E7 | **Split** |
| 02 | Core page identity only after owner decision | E1 page-space semantics | **Split / decision pending** |
| 03 | Uniqueness/reference integrity only | E7 Question identity/schema | **Split** |
| 04 | Reference integrity only | E7 Part hierarchy/schema | **Split** |
| 05 | Verify accepted identity/reference continuity | E7 continuation semantics + Page Flow fragmentation | **Dependency-led** |
| 06 | Document/page relationship integrity only | E7 semantic order + E1 z-order + Page Flow placement | **Split** |
| 07 | Central document graph validator | Every owner defines reference semantics | **Core-owned with owner inputs** |
| 08 | Validate AssetId references only | E6 registry, bytes, lifecycle | **Dependency-led** |
| 09 | Validate Grade owner references only | E7 grade schema/calculation; Persistence storage | **Dependency-led** |
| 10 | Validate candidate graph at acceptance | Adapter, Command & History, E6, Persistence | **Dependency-led** |
| 11 | Validate completed mapping graph/collisions | Operation-specific ID mapping by E6/E7/Core entity owners | **Split / policy pending** |
| 12 | Document schema dispatch and adapters | DB and payload/resource migrations by Persistence/E6/E2–E7 | **Split** |
| 13 | Core legacy mapping/preservation | Authentic DB/asset restoration and owner payload compatibility | **Split** |
| 14 | Accepted-state contract only | Immutable revisions/history in Command & History | **Split / interface pending** |
| 15 | Acceptance precondition only | Atomic commands, DB/filesystem recovery | **Dependency-led** |
| 16 | Identity/reference validation after flow | Page Flow placement/fragmentation and E1/E2–E7 inputs | **Dependency-led** |
| 17 | Validate restored candidate before acceptance | E6 staging + Persistence recovery + Command compensation | **Dependency-led** |
| 18 | Reject dangling references | E7 semantic deletion + E6 asset retention + history undo | **Split** |
| 19 | Supply accepted canonical state/version | E1–E7 output data + PDF & Print rendering | **Dependency-led** |
| 20 | Evidence that Core gate passed only | Program-wide release gate across all owners | **Not a Core-only criterion** |

### 33.5 Minimum evidence package required to close Core L2

The Core L2 closure package should be limited to evidence that proves C-L2-A…E, with owner contracts attached as dependencies:

1. **Authority and scope:** owner-approved Core entity set, L2 allocation and responsibility matrix; no proposed requirement silently promoted.
2. **Canonical contract:** versioned envelope and canonical entity/relationship definitions for Core-owned data; explicit opaque-reference rules for E1–E7/E6 IDs.
3. **Admission:** one Core validator/acceptance boundary and a complete trace of every state-producing path through it.
4. **Integrity:** positive and negative cases for duplicate Core IDs, duplicate external references where prohibited, missing/dangling references, invalid ownership, malformed values and unsupported typed payload versions.
5. **Serialization/migration:** deterministic supported-version round-trips, older/newer/unknown-version policy, and migration reports with source preservation.
6. **Legacy:** authentic historical SQLite/document_json/backup corpus and traceability to approved legacy functions; synthetic fixtures alone cannot close this gate.
7. **Cross-system hand-off:** documented interfaces to Command & History and Persistence, and owner evidence from E1–E7/E6 where their IDs or payloads enter the document graph.
8. **Execution evidence:** authored tests plus later authorized executed CI/device evidence. No test is marked passed based only on source existence.

The end-to-end lifecycle gate remains separate and requires the shared-system owners and all applicable engines; it cannot be satisfied by Core's own closure alone.

### 33.6 Explicit unresolved decisions — preserved, not inferred

- Owner approval of the Core L2 exit gates C-L2-A…E and the scope crosswalk in §33.4.
- Final Core-owned entity set: especially Page identity and whether Style/Template/Font are entities, metadata or external references.
- E1 page-space decisions P1–P8; P3 only preserves legacy values and does not authorize coordinate migration.
- E7 detailed canonical Question/Part/content/fragment/grade/numbering schema and operation-specific copy/delete semantics.
- The exact accepted-state/snapshot/revision interface between Core, Command & History and Persistence.
- Unknown typed payload behavior: preserve opaque bytes/fields where safe, or reject with a non-destructive diagnostic; the policy must be explicit per owner schema.
- Operation-specific ID/reference/grade mapping for duplicate, import-as-new, restore-as-copy, replace and append/insert.
- Authentic historical records and asset bundles required to verify approved legacy compatibility.
- Whether the twenty criteria remain the final Core L2 checklist or only a cross-system lifecycle traceability index.

### 33.7 Disposition

- The twenty criteria are retained as a **cross-system traceability index**, not twenty Core-owned deliverables.
- C-L2-A…E are a **proposed minimum Core L2 exit-gate decomposition** derived from the existing Core responsibility boundary.
- D-E1, D-E6, D-E7, D-CH, D-P, D-PF, D-PDF and D-E2–E5 remain external owner dependencies.
- No proposed requirement, Core entity set, shared-system scope, interface, migration or implementation order is approved by this section.
- Document Core L2 remains **OPEN / NOT CLOSED** until the owner decisions and evidence package are complete.
- No application code, database schema, test, CI workflow, APK or runtime behavior was changed or executed in this round.

---

## 34. Shared-system ownership and hand-off gap audit — 2026-11-30

**Status:** Static contract/source reconciliation. Findings and proposed hand-off clarifications only; no new owner approval, implementation authorization, schema decision, or execution evidence is created by this section.

**Audited sources**
- `docs/architecture/PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md`, §§2, 30–33 — Core authority boundary, L2 traceability, dependency gates and proposed exit gates.
- `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`, §§1, 14.2–14.11 — shared-system boundaries, production-source findings, source-to-requirement traces and provisional level crosswalk.
- `docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on `main`, §§1–8, 10–11 — accepted E6 asset authority, staged import, reference relations, lifecycle, backup/restore and acceptance boundary. This contract is explicitly an architecture decision, not proof of production implementation or integration acceptance.

### 34.1 Ownership model reconstructed from the existing records

| Responsibility / authoritative fact | Current owner stated by the records | Boundary that must remain explicit |
|---|---|---|
| Candidate document invariants, canonical document graph and final accept/reject | **Document Core** | Core validates and accepts/rejects candidate document state; it does not dispatch commands, write the database, manage asset bytes, or render PDF. |
| Question identity, hierarchy, semantic order, question/part grades and numbering meaning | **E7** | E7 supplies domain meaning and proposed mutations; Core enforces document-wide identity/reference invariants without taking over E7 semantics. |
| Page-space, viewport interaction, gesture routing and visual transforms | **E1** | E1 supplies page/interaction data under an approved page-space contract; it does not define semantic question order or final document acceptance. |
| Asset identity, metadata, managed bytes, asset lifecycle and normalized owner-to-asset relations | **E6** | E6 is authoritative for assets and asset relations; Core validates document-level references but must not become a second asset registry or file manager. |
| Logical change coordination, command dispatch, reversible operations, undo/redo and compensation | **Command & History** | It coordinates changes and history; it cannot independently accept canonical document state or persist around Core. |
| Durable accepted-state storage, DB transactions, schema migration and recovery | **Persistence** | It stores Core-accepted state; it does not decide semantic validity or replace Core acceptance. |
| Measurement, placement, pagination, fragmentation and overflow | **Page Flow**, coordinated across E7/E2/E1 | It computes flow/layout outcomes; it must preserve semantic IDs and submit resulting candidate state through Core acceptance. |
| PDF composition, output rendering, print hand-off and export artifact | **PDF & Print** | It consumes a defined accepted snapshot and resolved assets; it must not infer canonical semantics from editor viewport pixels. |

**Interpretation:** The records define domain owners, but they do not yet define one complete transaction coordinator or a normative end-to-end commit protocol. The ownership table is a reconciliation of existing statements, not a new approved contract.

### 34.2 Orphan responsibilities — owner or hand-off is not sufficiently specified

| Gap ID | Responsibility without a complete accountable hand-off | Evidence / why it remains open | Required clarification (proposal only) |
|---|---|---|---|
| O-01 | Creation and ownership of a mutation candidate across all entry points | §14.2 and §14.7.2 report local editor mutation/save paths and direct import/restore database saves; no shared command gateway is evidenced. | Define which producer creates each candidate, the command envelope, and the mandatory route into Core. |
| O-02 | Coordination of document acceptance with durable persistence and asset finalization | §33.3 assigns Core acceptance, Persistence storage and E6 asset staging/lifecycle to separate owners; §14.7.3 reports no coordinated document/asset transaction. | Define a cross-owner coordinator/protocol, failure states and recovery ownership without moving domain authority away from Core, Persistence or E6. |
| O-03 | Atomic history recording relative to durable commit | §14.2 / §14.7.2 do not evidence a production command/history lifecycle; §14.3 / §14.7.3 do not evidence an accepted revision journal. | Define when a command becomes undoable, what durable token/version it records, and how failed persistence or failed history recording is reconciled. |
| O-04 | Snapshot/revision provider for export | §33.3 makes PDF & Print dependent on an accepted snapshot/version, while §14.5 reports export from the active editor widget tree. | Assign the snapshot contract/provider and define consistency while export runs concurrently with later edits. |
| O-05 | Cross-engine flow result acceptance and failure ownership | §14.4 and §14.7.4 show specialized question reflow, not a shared E1/E2/E7/Core hand-off. | Define the Page Flow request/result envelope, source revision, stable fragment mapping, stale-result handling and Core revalidation. |
| O-06 | Restore orchestration across document, database, assets and history | §14.2/§14.7.2 report direct restore save; §14.7.3 reports files written before document save; E6 contract §7 requires staging, validation and rollback. | Define one restore operation coordinator and its recoverable phases; specify whether restore creates a new command/revision or a controlled replacement baseline. |
| O-07 | Canonical owner of document-to-asset relation persistence versus asset relation registry | E6 contract §§1, 3 and 8 makes E6 relations authoritative normalized DB relations; Core §§2 and 33.3 require document-level reference integrity. The cross-store boundary is not stated. | Define one authoritative relation record and a read/validation interface for Core; prohibit duplicate independently mutable relation truth. |

### 34.3 Overlapping authority risks — prevent two systems from owning the same fact

1. **Asset references (E6 ↔ Core ↔ Persistence):** E6 contract §§1, 3 and 8 makes E6 authoritative for asset identity and normalized asset-reference relations. Core owns document graph validity and must verify references, not independently maintain a competing asset registry/reference counter. Persistence physically stores records but must not become the semantic owner of asset relations. The exact relation write/read boundary remains unresolved.
2. **Accepted-state version and history (Core ↔ Command & History ↔ Persistence):** Core decides whether a candidate becomes canonical; Command & History owns logical command/history identity; Persistence owns durable storage. A single version number must not be independently minted as three competing authorities. The contract must identify the canonical accepted revision token and the mapping to command/history and storage transaction identifiers.
3. **Question identity/order/grades (E7 ↔ Core):** E7 owns question and part semantics, order and grade meaning; Core enforces uniqueness, referential integrity and accepted-state invariants. Core must not calculate or redefine grading/numbering policy; E7 must not bypass Core acceptance.
4. **Page geometry/flow/export (E1 ↔ Page Flow ↔ PDF & Print):** E1 owns interaction/page-space behavior, Page Flow owns placement/fragmentation, and PDF & Print owns physical output mapping. The current records leave page-space and physical PDF mapping unresolved; no system should silently reinterpret coordinates or make editor viewport geometry canonical for export.
5. **Deletion and undo (E7 ↔ E6 ↔ Command & History):** E7 owns semantic deletion of questions/parts; E6 owns asset lifecycle and blocks destructive deletion while referenced; Command & History owns reversible logical operations. A question deletion must not imply immediate physical asset deletion, and an undo record must not independently override E6 retention/reference rules.

**No confirmed circular dependency is declared by the current documents.** However, the unresolved asset-reference and accepted-revision hand-offs can create a circular protocol if Core requires an already committed E6 relation before acceptance while E6 requires an already accepted/persisted document before committing that same relation. The protocol must validate staged asset availability before Core acceptance and finalize the relation under a recoverable coordinated operation, or explicitly choose another non-circular sequence.

### 34.4 Lifecycle hand-off audit

| Lifecycle stage | Required authority / output | Current evidence and gap |
|---|---|---|
| 1. Mutation proposal | E1–E7/import/restore/automation produce a typed candidate or command intent; Command & History coordinates the operation. | Production source trace reports local state mutation and direct saves; common command entry is not evidenced (§14.2, §14.7.2). |
| 2. Candidate validation | Core validates candidate against canonical document invariants and owner-supplied typed/reference validators. | Core acceptance authority is the controlling architectural rule (§2.3); production implementation is not evidenced (§14.1, §14.6). |
| 3. Acceptance decision | Core issues one explicit accept/reject result tied to the candidate and its base revision; rejected/stale candidates leave prior accepted state unchanged. | Proposed Core gates C-L2-A…E in §33; exact accepted-state/snapshot/revision interface remains unresolved (§33.6). |
| 4. Asset staging/finalization | E6 stages bytes, verifies integrity, and commits asset metadata/relations under its lifecycle contract. | E6 contract §5 specifies staged import and §3/§8 specify relations and consistency; the point at which document relations become active relative to Core acceptance and Persistence commit is not specified. |
| 5. Durable persistence | Persistence commits only Core-accepted document state and coordinates required durable metadata/recovery. | SQLite CRUD exists, but the accepted-state gate, coordinated E6 transaction and recovery protocol are not evidenced (§14.3, §14.7.3). |
| 6. History finalization | Command & History records the accepted logical operation and its undo/redo/compensation data against the committed revision. | No production command/history lifecycle or durable history protocol is evidenced (§14.2, §14.7.2). |
| 7. Export snapshot | PDF & Print obtains a stable accepted snapshot/revision plus resolved E6 assets and output mapping. | Existing raster export captures the active editor widget tree and forces A4; a canonical snapshot/export interface is not evidenced (§14.5). |

### 34.5 Proposed non-normative hand-off sequence for contract design

The following sequence is a **design candidate for owner review**, not an approved implementation order or transaction algorithm:

1. A producer (engine, import or restore workflow) submits a command intent with a base accepted revision and explicit affected document/asset references.
2. Command & History coordinates the operation and requests candidate construction from the relevant domain owner(s).
3. E6 stages any new managed bytes and returns verifiable staged-asset handles/metadata; these are not yet treated as committed active relations.
4. Document Core validates the candidate graph, stable identities, owner-supplied typed payloads and the staged/existing asset references; Core returns one accept/reject decision tied to the base revision.
5. A shared operation coordinator asks Persistence and E6 to finalize the accepted document state and required asset records/relations through a recoverable commit protocol. If any stage fails, the operation remains explicitly pending/recoverable or is compensated; no partially successful state is silently reported as accepted and durable.
6. Command & History marks the command committed/undoable only after the durable outcome is known, recording the accepted revision and the compensation/undo data required by the owner contracts.
7. PDF & Print requests an immutable or isolated snapshot for a specific accepted revision and resolves assets through E6; subsequent edits cannot mutate the export input.

**Important:** this sequence deliberately does not claim that a database transaction can atomically include filesystem operations. E6 contract §5 explicitly says AtomicFile alone does not make a multi-file operation plus a database transaction atomic and requires a recoverable operation journal. The coordinator/journal ownership, idempotency keys, crash recovery states, and exact compensation rules remain open.

### 34.6 Minimum contract questions that must be answered before lifecycle closure

- What is the canonical accepted revision token, who creates it, and how is it mapped to command ID, database transaction and export snapshot?
- Does Command & History create the command envelope before candidate construction, and which component owns candidate construction for each operation type?
- What exact staged-asset proof can Core validate without depending on an already committed active relation?
- Which component writes the authoritative document-to-asset relation, and how are E6 relation rows and document references kept consistent without duplicate authority?
- What is the durable commit point? What states exist for staged, accepted-pending-commit, committed, compensating, recovered and rejected operations?
- What happens if document persistence succeeds but E6 finalization or history recording fails, and vice versa?
- How are stale candidates rejected when the base revision changes during a long-running import, restore or Page Flow calculation?
- Does undo create a new accepted revision, and how does it respect E6 reference protection and Deleted retention?
- Does restore replace the current document, create a copy/new identity, or append/insert? Which owner maps IDs and relations for each operation?
- What exact immutable/isolated snapshot does PDF & Print consume, and how are fonts, typed payloads and E6 assets pinned to that revision?

### 34.7 Audit disposition

- **Orphan / underspecified hand-offs:** O-01 through O-07 are recorded as open contract gaps, not proof that a new subsystem must be created.
- **Overlapping authority risks:** asset relation truth, accepted revision/history identity, question semantics, page/flow/output geometry, and deletion/undo require explicit single-source-of-truth rules.
- **Circularity:** no existing circular dependency is proven; a potential E6/Core ordering cycle is identified and requires a staged-reference protocol.
- **Current production status:** the shared-system register's source findings remain unchanged: Command & History not evidenced; Persistence partial for SQLite CRUD but incomplete for accepted-state/asset recovery; Page Flow partial and question-centric; PDF & Print operational for raster export/print hand-off but not a canonical semantic renderer. E6 accepted architecture is not production implementation evidence.
- **Decision status:** this section approves no new architecture, transaction coordinator, revision model, operation sequence, schema, API, or implementation order. Each proposal requires explicit owner review.
- **Document Core L2:** remains **OPEN / NOT CLOSED**. C-L2-A…E remain proposals from §33; the twenty criteria remain a cross-system traceability index.
- **Execution boundary:** no application code, database schema, test, CI workflow, APK or runtime behavior was changed or executed in this round.

---

## 35. Failure & Recovery Matrix — cross-system lifecycle failure audit (2026-11-30)

**Status:** Static contract analysis and proposed recovery requirements. This section records failure modes, durable-state boundaries and recovery obligations. It does not approve a transaction coordinator, journal schema, API, implementation order or compensation algorithm.

**Scope:** Document Core acceptance; E6 asset staging and relations; Persistence durable storage; Command & History recording; undo/redo; backup and restore. This is a cross-system lifecycle audit, not a claim that Document Core alone owns every recovery action.

**Controlling evidence**
- §§16 and 34: accepted-state, identity, ownership and shared-system hand-off boundaries.
- Part 1/10 — Document Identity & Snapshot Contract: stable identities, immutable snapshots, revision/CAS, Persist-Then-Publish, publication barriers, asset integrity, backup consistency and recovery-journal state distinctions.
- E6 accepted contract on `main`, §§3–8: staged writes, normalized reference relations, operation journal, integrity reconciliation, quarantine rather than destructive orphan cleanup, and restore staging/rollback.
- §34.5 is a non-normative candidate hand-off sequence only. It is not evidence of an implemented coordinator.

### 35.1 Recovery principles used by this matrix

1. **No cross-system atomicity assumption.** A SQLite transaction does not make filesystem writes, E6 relation finalization, Core publication and history recording one atomic operation.
2. **Separate decision from durability.** Core may return an acceptance decision for a candidate, but that decision is not yet a published durable canonical state. Publication follows confirmed durable commit under the accepted Persist-Then-Publish rule.
3. **One operation identity across retries.** Recovery must identify the same logical operation and resume/reconcile it idempotently. A retry must not create duplicate assets, relations, document revisions, commands or restore copies.
4. **Never destroy the last known-good state to recover a candidate.** Failed or incomplete work is isolated, retained for diagnosis or safely cleaned only after ownership and references are verified.
5. **Do not guess whether a commit happened.** If the caller lost the response, inspect durable operation evidence and reconcile. Do not blindly repeat a non-idempotent write.
6. **Separate publication from operation completion.** Core may publish a durable, validated document revision once its required document and asset dependencies are reconciled. That does not by itself mean the originating command is fully finalized: if history recording remains pending, expose a distinct history-pending operation status and do not claim undo/redo availability or full command completion until the approved history boundary is met. Readers must never observe a document whose required asset relations are unresolved.
7. **Compensation is a new controlled state transition.** It is not equivalent to erasing evidence of a durable commit. If a durable operation must be reversed, record and validate a compensating operation.
8. **Recovery itself can fail.** Every recovery action must be restartable, idempotent and leave enough journal evidence for the next attempt.

### 35.2 Failure & Recovery Matrix

| ID / interruption point | What may already exist | Failure consequence / invariant at risk | Required detection and recovery behavior | Authority / owner boundary | Current evidence status |
|---|---|---|---|---|---|
| **FR-01 — after asset staging, before Core acceptance** | Temporary or promoted-but-unreferenced asset bytes; staging metadata; operation journal entry. No accepted document candidate is published. | Orphaned temporary files, duplicate staged imports, or premature visibility of an asset that no accepted document uses. Existing document must remain unchanged. | On restart, locate the operation by stable operation ID; verify staged bytes/hash and current references; resume only if the same candidate is still valid and requested, otherwise clean/quarantine staged data after confirming it is not referenced or in-flight. Cleanup must be idempotent and must never remove a shared/active asset. | E6 owns bytes, AssetId, staging and asset lifecycle. Command & History/coordinator owns operation intent. Core has not accepted the candidate. | E6 staged protocol and journal requirement are accepted architecture; cross-system recovery integration is not evidenced. |
| **FR-02 — during Core validation or immediately before acceptance result** | Candidate and staged asset handles may exist; canonical published document remains at its previous revision. | Partial candidate mutation may leak into live state, or a stale candidate may be accepted against a changed base revision. | Validate an isolated candidate against its recorded base revision. On interruption, discard/reconstruct the unaccepted candidate from the operation intent; re-check CAS/base revision before retry. Never infer acceptance from an in-memory flag or staged file. | Core owns validation and accept/reject. Command & History owns operation coordination. E6 supplies verifiable staged-asset evidence. | Core acceptance is an architectural authority; exact candidate isolation and coordinator protocol remain open. |
| **FR-03 — after Core accepts, before durable document save** | A positive Core decision may exist in memory or operation journal; no durable document commit is confirmed. | The UI or another reader could expose an accepted-but-unsaved state; restart could lose the candidate while a success message was already shown. | Treat this as **accepted-pending-durability**, not committed. Do not publish the new snapshot or report completion. On restart, either resume persistence from the same accepted candidate and base revision, or record an explicit **ABORTED_AFTER_ACCEPTANCE_BEFORE_COMMIT** outcome while retaining the previous durable revision. Do not relabel this as Core rejection; rejection means Core itself declined the candidate. Revalidate if the base revision changed. | Core owns the acceptance verdict; Persistence owns durable commit; coordinator owns transition tracking. | Part 1 establishes Persist-Then-Publish; no production implementation of this boundary is evidenced. |
| **FR-04 — during document database transaction / commit response lost** | Database transaction may have rolled back, committed, or committed while the process lost the response. | Blind retry may duplicate a revision or overwrite a newer state; assuming rollback may lose a successful operation. | Resolve outcome using durable operation ID, accepted revision/token and transaction/journal evidence. If committed, continue finalization; if rolled back, retry the same idempotent operation only after checking the base revision; if ambiguous, quarantine the operation as unresolved and do not publish. | Persistence owns transaction outcome and durable storage. Core does not infer database success. | SQLite CRUD is present in source; accepted-state commit protocol and durable operation lookup are not evidenced. |
| **FR-05 — after document save, before E6 asset relations are finalized** | Document row/snapshot may be durable and contain AssetId references; staged bytes and/or asset records may exist; authoritative owner-to-asset relations may still be incomplete. | Dangling document-to-asset references, missing assets in readers/export, or a document appearing committed while its referenced media is unavailable. This is a cross-store partial commit. | Keep the operation in a non-published/pending-reconciliation state. Reconcile document references against E6 records, bytes and relation rows. If all required assets verify, finalize missing relations idempotently and then permit publication. If an asset is missing/corrupt, do not silently drop the reference: quarantine the operation and preserve the last known-good published snapshot; restore/re-stage from verified source or perform an explicit compensating operation. | E6 is authoritative for asset identity, bytes and normalized relations. Persistence owns document durability. Core validates document graph integrity. Coordinator owns cross-system completion. | E6 requires journaled cross-file/DB recovery; §34 O-02/O-07 identify unresolved hand-offs. No coordinated production protocol is evidenced. |
| **FR-06 — after document and asset relation commit, before Core publication** | Durable document data and E6 asset records/relations may both be complete; published in-memory/read snapshot may still be the previous revision. | Readers may disagree about the current revision; export may capture stale state or a mixture of old document and new assets. | Reconstruct the committed snapshot from durable state and its exact asset manifest; verify revision and references; publish once, idempotently, only after all required durable checks pass. Block export/read paths that require the new revision until publication is resolved. | Core owns canonical accepted-state publication; Persistence and E6 provide durable evidence; PDF & Print consumes a pinned published snapshot. | Snapshot/ReadHandle and publication barriers are accepted Part 1 contract principles; end-to-end implementation is not evidenced. |
| **FR-07 — after durable save/publication, before history command recording** | New document revision may already be durable and published; Command & History may lack a committed history entry or undo payload. | A successful user operation becomes invisible to undo/redo, or a retry repeats the edit and creates a second revision. | Do not roll back the durable document by deleting its row. Reconcile using the shared operation ID and committed revision. Complete the missing history record idempotently from retained command intent/compensation data. If that data is unavailable, mark history as incomplete and block unsafe undo claims; use an explicit compensating operation if reversal is required. | Command & History owns command/history identity and undo data. Persistence owns commit evidence. Core owns accepted document state. | §34 O-03 records this as an unresolved hand-off; no production command/history lifecycle or durable journal is evidenced. |
| **FR-08 — after history record, before caller receives success** | Durable document, asset relations and history entry may all be committed; client may believe the operation failed because the response was lost. | User retries and duplicates the operation; UI and persisted history may diverge. | On retry, query/reconcile by operation ID and return the existing outcome rather than re-executing. The operation result must be recoverable from durable records, not only an in-memory callback. | Coordinator/Command & History owns retry identity; Persistence/E6 expose durable outcomes; Core remains acceptance authority. | Idempotency is required by E6 lifecycle principles; a shared operation-ID contract is not yet evidenced. |
| **FR-09 — during undo/redo before durable commit** | An inverse/replay candidate may exist; prior accepted revision and history entry remain durable. | Partial in-memory reversal, history cursor movement without document commit, or loss of the original state. | Treat undo/redo as a new candidate operation. Validate it through Core against the current base revision; do not advance the durable history cursor or publish the inverse until Persistence and required E6 changes are confirmed. On failure, retain the previous accepted state and retry/reconcile the same operation. | Command & History defines inverse/replay semantics; Core validates; Persistence commits; E6 enforces asset references/retention. | Ownership boundaries are recorded; complete undo/redo commit and compensation protocol is not evidenced. |
| **FR-10 — after undo document commit, before asset/history reconciliation** | Inverse document state may be durable; asset relation changes, retention state or history cursor may not be finalized. | Asset may be deleted too early, references may dangle, or the history stack may claim an undo that did not fully complete. | Keep the undo operation pending. Finalize relation changes transactionally under E6 rules; never physically delete an asset while references, in-flight operations or unresolved journal entries remain. Reconcile history cursor only after durable outcome. If a step cannot complete, resume or issue a new compensating operation; do not mutate the old history record as if no commit occurred. | E6 owns asset retention and deletion protection; Command & History owns stack/cursor; Persistence owns durable document state; Core validates resulting graph. | E6 deletion/retention contract is accepted; cross-owner undo integration remains open. |
| **FR-11 — during backup snapshot capture** | A document revision, asset bytes, metadata and relations may be changing concurrently; partial backup staging may exist. | Backup could combine document revision N with asset relations/bytes from N+1, omit an in-flight asset or capture an asset being deleted. | Capture from one consistent snapshot/quiescent point with a pinned revision and manifest. Coordinate or block conflicting cleanup/mutation as required. Verify each required asset's size/hash and relation set before declaring the package valid. Interrupted package creation remains incomplete and is not presented as a valid backup. | Backup orchestration coordinates; Core supplies accepted snapshot; Persistence supplies consistent DB view; E6 supplies bytes/manifest and protects in-flight assets. | E6 §7 requires consistent snapshot/quiescent point; Part 1 Backup Consistency is established; integration evidence is absent. |
| **FR-12 — during restore staging or validation** | Extracted files and reconstructed database/document candidates may exist only in a staging area; current working dataset should remain intact. | Zip-slip/path traversal, corrupt/missing bytes, unsupported schema, ID collisions or partial replacement could damage the current dataset. | Validate archive paths, schema/version, IDs, hashes, required files, relation closure and candidate graph before promotion. Keep restored data isolated. On any failure, discard/quarantine staging safely and leave the current dataset untouched. Never promote a partial restore as success. | E6 owns asset/archive validation and staging; Persistence owns DB restore transaction; Core validates candidate document graph; Command & History/coordinator owns restore operation semantics. | E6 §7 specifies staging, validation and rollback; current source audit found sequential writes and no complete coordinated restore. |
| **FR-13 — after restore validation, during promotion/commit** | All staged restore components may be valid; promotion may have started across database and filesystem. | Database may point to unpromoted files, files may be promoted while DB remains old, or same-ID replacement may occur partially. | Use a recoverable promotion journal with explicit phase markers and deterministic recovery. Keep the old dataset recoverable until the new dataset is fully promoted and verified. After restart, complete promotion or restore the prior dataset; never guess based only on file presence. Same-ID conflict policy must be resolved before promotion. | Persistence owns database promotion; E6 owns managed files/relations; Core owns final acceptance; coordinator owns cross-resource recovery. | E6 architecture requires failed restore to leave current data untouched; exact cross-store promotion protocol and owner decision on conflict are open. |
| **FR-14 — after restore durable commit, before history/baseline finalization** | Restored dataset may be durable and active; history may still describe the pre-restore document or have no restore boundary record. | Undo could replay commands against the wrong baseline; restored state may be overwritten by stale history replay. | Treat restore as a distinct operation with an explicit history policy: either record a restore command with a safe prior-state reference, or establish a new history baseline. Do not resume old undo entries against an incompatible restored revision. Finalize only after durable restore outcome is known. | Product owner must approve restore/history semantics; Command & History owns history boundary; Core/Persistence/E6 own accepted/durable restored state. | §34 O-06 and §34.6 identify restore orchestration and history semantics as open. |
| **FR-15 — recovery process itself crashes or is run twice** | Any subset of staged, accepted-pending, committed, relation-finalized, published, history-pending or cleanup-pending evidence may exist. | Duplicate finalization, premature cleanup, double compensation, repeated revision creation or destruction of a valid asset. | Recovery must be a deterministic state reconciliation, not a blind replay of every step. Each transition must be idempotent and keyed to one operation ID. Re-check actual DB rows, E6 relations, file existence/hash, published revision and history record before acting. Preserve unknown/inconsistent states for diagnostics; never destructive-clean an unresolved journal entry. | Shared coordinator owns orchestration; each subsystem verifies and mutates only its own authoritative data. | E6 requires idempotent crash recovery and Part 1 defines journal-state distinctions; a unified coordinator/state machine is not yet specified or evidenced. |

### 35.3 Cross-cutting recovery state model — proposal for analysis, not approval

The following states are useful labels for the matrix. They are not a finalized enum or database schema:

1. **PREPARING** — operation intent exists; assets/candidate may be staged.
2. **VALIDATING** — Core is checking the candidate against its base revision and owner contracts.
3. **ACCEPTED_PENDING_DURABILITY** — Core accepted the candidate, but no durable document commit is confirmed; not publishable.
4. **DOCUMENT_COMMITTED_PENDING_RESOURCES** — document persistence is confirmed, but required E6 asset records/relations or other durable dependencies are not yet reconciled.
5. **RESOURCES_COMMITTED_PENDING_PUBLICATION** — required durable document/resource state is verified, but canonical snapshot publication is not yet confirmed.
6. **PUBLISHED_PENDING_HISTORY** — accepted state is published, but command/history finalization is outstanding; user-visible completion and undo availability must follow an explicit policy.
7. **COMMITTED** — document, required resources/relations, publication and required history outcome are reconciled and verified.
8. **COMPENSATION_PENDING** — a durable partial outcome requires an explicit compensating transition; the original commit remains part of the audit trail.
9. **REJECTED** — Core declined the candidate; no candidate commit was made, and staged resources are eligible for safe cleanup only after reference/in-flight checks.
10. **ABORTED_BEFORE_COMMIT** — the operation was accepted or initiated but was explicitly abandoned before durable document commit; retain the distinction from Core rejection and verify that no commit occurred before cleanup.
11. **CLEANUP_PENDING** — logical operation outcome is settled, but temporary files or obsolete staged resources remain to be safely reconciled.
12. **RECOVERY_BLOCKED** — evidence is inconsistent or insufficient; preserve data and require diagnostic/manual resolution rather than guessing.

**Important distinction:** the exact point at which the product may tell the user “saved successfully” must be tied to a defined terminal state. A durable document row alone is insufficient if required assets or operation history are still inconsistent. Whether history finalization is mandatory for the success boundary, or whether a recoverable history-pending state can be reported differently, remains an explicit product/Command & History decision.

### 35.4 Failure classes and non-negotiable invariants

| Failure class | Invariant that must survive |
|---|---|
| Process death / OS kill / power loss | Restart can identify the operation and reconcile without guessing. |
| Storage full / permission revoked / provider unavailable | Previous valid document and assets remain usable; failure is reported without silent data loss. |
| Database error / transaction rollback | No unaccepted candidate is published; commit outcome is verified before retry. |
| Filesystem write/rename/delete failure | No active relation points to incomplete bytes; unexplained files are quarantined, not blindly deleted. |
| Stale candidate / concurrent edit | CAS/base-revision check rejects or rebuilds stale work; newer accepted state is never overwritten. |
| Duplicate callback / user retry / worker retry | Same operation is idempotent; no duplicate document, revision, asset relation or history entry. |
| Corrupt/missing asset or backup member | Candidate is rejected or isolated; no silent removal/replacement of referenced content. |
| History failure | Durable accepted state is not erased; history is reconciled or an explicit compensation is recorded. |
| Undo/redo interruption | History cursor and document state cannot claim different completed outcomes. |
| Restore interruption | Current working dataset remains recoverable until complete validated promotion. |
| Recovery interruption | Recovery is itself restartable; unresolved journal entries block destructive cleanup. |

### 35.5 Ownership and unresolved protocol questions

The matrix does not assign a new owner. The existing boundaries remain:

- **Document Core:** candidate validation, document graph invariants, accept/reject and canonical publication.
- **E6:** AssetId, bytes, integrity, staging, normalized relations, asset retention and file recovery.
- **Persistence:** database transaction outcome, durable document state, schema/database migration and restore storage.
- **Command & History:** operation identity, command lifecycle, undo/redo, history finalization and compensation semantics.
- **Shared coordinator:** cross-owner sequencing and recovery orchestration; its accountable owner and implementation form remain unresolved.
- **Backup/Restore workflow:** operation-level coordination using the above owners; exact restore/history semantics require owner approval.

Questions still requiring later contract decisions:
1. Who owns the shared operation coordinator and the authoritative operation journal: Command & History, Persistence, or a separately assigned shared capability?
2. What exact durable token links operation ID, Core accepted revision, Persistence transaction outcome, E6 operation/relation state and history command ID?
3. Is Core acceptance recorded durably before document persistence, or reconstructed from the operation journal after restart? What evidence makes that record trustworthy?
4. Does the system publish only after E6 relations are finalized, or is there a rigorously isolated pending-resource state that readers cannot observe?
5. Is history finalization part of the “saved successfully” boundary, or can the document be saved while undo/history is visibly pending?
6. What is the approved restore history policy: reversible restore command or new history baseline?
7. Which failures are automatically retried, which require user action, and what retry/retention limits apply?
8. What diagnostic and user-visible states are required for RECOVERY_BLOCKED, missing assets, corrupt backups and failed compensation?

### 35.6 Audit findings and disposition

**Confirmed from existing contracts**
- E6 explicitly rejects the assumption that AtomicFile makes a multi-file operation plus database transaction atomic.
- E6 requires staged writes, integrity verification, normalized reference relations, an operation journal and idempotent crash recovery.
- E6 restore must stage and validate first; failed restore must leave the current working dataset untouched.
- Part 1 separates Core acceptance, durable persistence and publication, and requires revision-aware snapshots, publication barriers and recovery-journal distinctions.
- §34 already records missing coordination between Core acceptance, Persistence commit, E6 finalization and Command & History recording.

**Not established by current evidence**
- A production shared transaction coordinator.
- One authoritative cross-system operation journal and its durable schema.
- An end-to-end recovery state machine covering document, assets, publication and history.
- Executed crash-injection tests for the listed interruption points.
- Verified atomic/recoverable restore across the database and managed files.
- A final product success boundary when history finalization is delayed.

**Disposition**
- Failure & Recovery Matrix FR-01…FR-15 is recorded as a **proposed audit/contract matrix**, not an approved implementation specification.
- The state labels in §35.3 are provisional analytical states, not approved persisted enums.
- The existing Part 1/10 recovery and snapshot principles are retained and connected to this matrix; they are not treated as proof of an implemented recovery protocol.
- No new ownership, transaction algorithm, compensation rule, restore UX, schema or implementation order is approved by this section.
- Document Core and the cross-system lifecycle remain **OPEN**.
- **Change boundary:** documentation only. No application code, database schema, tests, CI, APK or runtime behavior was changed or executed.

### 35.7 Additional failure modes found in cross-contract review

The first fifteen rows covered the principal save/history/backup/restore hand-offs, but comparison with the accepted E6 lifecycle contract exposed additional independent interruption surfaces. These are added rather than assumed to be covered implicitly.

| ID / interruption point | What may already exist | Failure consequence / invariant at risk | Required detection and recovery behavior | Authority / owner boundary | Current evidence status |
|---|---|---|---|---|---|
| **FR-16 — during logical asset deletion / move to Deleted** | Asset metadata and references may exist; file may be in original or trash namespace; lifecycle metadata may have been updated partially. | Database says deleted while bytes remain in active location, or bytes moved while metadata still says active; shared references may be broken. | Treat deletion as a journaled state transition. Reconcile actual file location, lifecycle record and active relation set. Never purge while references, in-flight operations or unresolved journal entries remain. Resume the same transition idempotently; do not infer deletion from a missing source path alone. | E6 owns asset lifecycle, bytes and reference guard; Persistence owns metadata transaction; coordinator owns cross-resource recovery. | E6 §6 specifies logical delete, retention and crash reconciliation; end-to-end evidence is not established. |
| **FR-17 — during permanent purge after retention expiry** | Expiry may have passed; cleanup worker may have started; database record, trash bytes and references may be changing concurrently. | A worker may delete an asset that was restored/referenced concurrently, or delete bytes but fail to finalize metadata. | Re-check expiry and active references immediately before purge; serialize or safely coordinate with restore, backup and reference creation. Make purge idempotent. If file deletion and metadata finalization diverge, retain a recoverable journal state and quarantine rather than deleting related data. | E6 owns expiry, retention and purge safety; Persistence owns lifecycle metadata; coordinator arbitrates concurrent operations. | E6 contract explicitly requires re-check and protection of in-flight/referenced assets; concurrency protocol remains unproven. |
| **FR-18 — external-link permission revoked / provider unavailable during read, save, backup or export** | Asset identity and relation may remain durable; URI permission or provider availability may no longer permit reading bytes. | A document may appear to contain usable media when its source is inaccessible; backup may silently omit required content. | Preserve the logical asset and references; mark it MISSING or ACCESS_REVOKED with the reason. Do not fabricate a managed copy or silently omit it from a backup declared complete. Offer relink to a user-selected replacement and validate the replacement before changing the relation. | E6 owns external-link state and access validation; Core validates whether the document's required content is satisfiable; backup/export workflow reports incompleteness. | E6 §§2 and 6 define this behavior; integration behavior is not evidenced. |
| **FR-19 — during schema/database/document migration** | Old schema and data may coexist with staged migrated rows/files; migration version or journal may be partially advanced. | Mixed-schema reads, repeated ID generation, lost identity/relations, or an irreversible partial migration. | Use versioned, restartable migrations with explicit start/commit markers and deterministic mapping. Preserve source data until target validation succeeds. Re-running must not regenerate DocumentId/PageId/QuestionId/PartId/AssetId or duplicate relations. Unknown future schema versions must not be reinterpreted. | Persistence owns database/schema migration; Core validates migrated document graph and identity; E6 owns asset metadata/byte compatibility. | Part 1 requires repeatable migration and stable identity; E6 requires versioned schema handling; a complete cross-domain migration protocol is not evidenced. |
| **FR-20 — concurrent operations touch the same document or asset** | Two saves, save plus backup, undo plus edit, reference removal plus purge, or restore plus cleanup may each hold valid local snapshots/locks. | Lost update, stale acceptance, inconsistent reference counts, deletion of an asset newly referenced by another operation, or snapshot assembled from different revisions. | Use revision/CAS for document writes and transactional relation checks for asset lifecycle. Define conflict outcomes and lock/lease or snapshot pinning boundaries for long-running operations. Revalidate immediately before irreversible transitions. Do not let a locally valid subsystem operation override a newer cross-system state. | Core owns document revision acceptance; Persistence owns transaction isolation/CAS; E6 owns relation and purge guards; coordinator defines cross-owner serialization. | CAS and transactional reference rules exist as contract principles; system-wide concurrency behavior and lock ordering are not established. |
| **FR-21 — during PDF/export generation or writing to user-selected destination** | A pinned ReadHandle/snapshot and temporary export file may exist; destination may be partially written; source assets may be changing. | Export mixes revisions, produces a truncated file presented as complete, or deletes/changes canonical assets because an exported copy is confused with a managed original. | Generate from one pinned immutable snapshot and verified asset set. Write to a temporary destination where supported, finalize only after close/validation, and report partial/failed exports clearly. Treat exported copies as independent deliverables; never mutate canonical managed assets as export cleanup. Reconcile or clean temporary output safely after interruption. | PDF & Print owns rendering/output; Core supplies pinned snapshot; E6 supplies readable asset bytes; destination provider/user storage owns final exported copy. | Part 1 defines ReadHandle; E6 distinguishes exported copies and managed originals; atomic export behavior across SAF providers is not evidenced. |
| **FR-22 — backup package finalized or copied to destination, but manifest/verification/result not finalized** | Archive bytes may exist and appear in a destination; manifest, final checksum or completion marker may be absent or stale. | Incomplete package may be mistaken for a valid backup; user may delete the only good backup after seeing premature success. | A backup is valid only after package closure, manifest consistency, required-member verification and final integrity checks. Publish/rename a completion marker only after validation where destination semantics support it; otherwise clearly identify incomplete output and preserve prior verified backups. Retrying must not overwrite the last known-good backup prematurely. | Backup workflow coordinates; Persistence and E6 supply consistent data; destination provider controls external write guarantees. | E6 defines valid package contents and consistent capture; final destination commit protocol is not specified. |
| **FR-23 — cleanup or rollback after failed restore / failed compensation** | New staged files/database may coexist with the prior valid dataset; rollback itself may partially execute or crash. | Recovery cleanup may remove old data still needed for rollback, or leave a mixed active dataset. | Keep old dataset recoverable until promotion is fully verified. Give rollback its own journaled, idempotent phases. Do not purge either generation while references, readers, backups or unresolved recovery entries may still depend on it. If rollback cannot be proven complete, enter RECOVERY_BLOCKED and preserve both generations for diagnosis. | Persistence owns database rollback; E6 owns file generations and references; Core validates the active dataset; coordinator controls promotion/rollback lifecycle. | E6 requires failed restore to leave current data untouched; explicit rollback-of-rollback behavior is not specified or evidenced. |

### 35.8 Consistency corrections and clarified boundaries

1. **Publication vs completion:** FR-06 permits canonical publication after document and required asset state are durable and verified. FR-07 then allows a distinct PUBLISHED_PENDING_HISTORY interval. Therefore the earlier blanket wording that publication must wait for history finalization was too strong. Correct rule: publication must wait for required document/resource integrity; full command completion and undo/redo availability must wait for the approved history-finalization condition.
2. **Acceptance vs rejection:** a candidate accepted by Core but abandoned before durable commit is not REJECTED. It is an aborted pre-commit operation. This distinction is reflected in FR-03 and the provisional state labels.
3. **Database and filesystem authority:** the database is authoritative for logical asset identity and relations; the filesystem/provider is authoritative for byte availability and integrity. Neither side alone proves a valid usable asset. Recovery must reconcile both directions.
4. **Reference finalization boundary:** do not assume FR-05 always represents a separate database transaction. If document and E6 relations share one database, they may be committed in one DB transaction, but file promotion and Core publication still cross resource boundaries. If they use separate stores, the journal must coordinate them. The architecture must establish which topology is real before selecting a transaction algorithm.
5. **History is not a substitute for durable state:** history records intent/undo semantics and operation outcome; it must not be treated as the canonical document database. Conversely, document persistence alone cannot prove that the command is undoable.
6. **Export is not backup and neither is the canonical document:** a PDF export is an independent user deliverable; a backup is a verified restorable package; managed originals remain E6-owned. Failure recovery and success messages must not conflate these three products.
7. **No unconditional rollback promise:** after a durable commit, “rollback” may require a compensating operation, not physical erasure. The prior valid state must remain recoverable, and the committed event must remain auditable.
8. **No fixed automatic-retry promise yet:** transient I/O/provider failures, stale revision conflicts, corruption, permission revocation and unknown commit outcomes need different handling. Retry classes, limits and user prompts remain open decisions.

### 35.9 Updated audit disposition

- Matrix coverage is expanded from FR-01…FR-15 to **FR-01…FR-23**.
- The corrections in §35.8 resolve wording conflicts; they do not approve an implementation protocol.
- The matrix now covers asset deletion/purge, external-link failure, migration, concurrent operations, export finalization, backup destination finalization and rollback failure.
- Remaining architectural unknowns include storage topology (shared vs separate DB), coordinator/journal ownership, exact operation identity/token, concurrency/locking boundaries, retry policy, and history success semantics.
- The next step is to derive a minimum acceptance-case register from FR-01…FR-23, mapping each case to trigger, expected durable state, forbidden outcome, recovery action, owner and evidence type. These are authored requirements only; do not execute tests or CI.
- Document Core and cross-system lifecycle remain **OPEN**. Documentation-only boundary remains in force.

## 36. Failure & Recovery Acceptance Register — roadmap-level mapping (2026-11-30)

**Purpose and scope:** This register translates FR-01…FR-23 into a compact roadmap view. It identifies where future verification is needed and which system boundaries are involved. It is not an implementation contract, finalized acceptance specification, test plan, or approval of a recovery protocol.

**Reading rule:** “Required check” describes the future proof the architecture must eventually provide. Evidence types are proposed categories only. No test in this register has been executed.

| Case | Failure point / risk to investigate | Future proof required (high-level) | Main owner boundary | Evidence category (future) |
|---|---|---|---|---|
| FR-01 | Asset staged, before Core admission | Rejected/abandoned candidate leaves no active document reference; staged bytes remain safely identifiable for cleanup | E6 + Core | Integration; crash recovery |
| FR-02 | During Core validation | Invalid or stale candidate is not admitted; existing accepted revision remains intact | Core | Unit/contract |
| FR-03 | Core accepted, before durable document commit | Acceptance is not mistaken for a durable save; restart/abort leaves an unambiguous outcome | Core + Persistence + coordinator | Crash injection; integration |
| FR-04 | During database commit or unknown commit result | Recovery distinguishes committed from uncommitted outcome without duplicate revision or blind retry | Persistence | Integration; process-death |
| FR-05 | Document saved, asset relations not reconciled | No active document relation points to unavailable/incomplete bytes; storage topology is accounted for | Persistence + E6 | Integration; crash recovery |
| FR-06 | Durable resources ready, before Core publication | Publication exposes only a verified, internally consistent revision | Core + Persistence + E6 | Integration; contract |
| FR-07 | Published state, before history finalization | Document durability and history readiness are distinguishable; undo is not falsely advertised | Command & History + Core | Integration; crash recovery |
| FR-08 | History recorded, before success response | Restart and UI outcome agree with durable operation status; no duplicate command on retry | Command & History + coordinator | Integration; process-death |
| FR-09 | Undo/redo interrupted before commit | Neither document state nor history cursor claims an uncommitted transition | Command & History + Persistence | Integration; crash injection |
| FR-10 | Undo/redo committed, follow-up reconciliation pending | Durable result is retained and pending history/resource work is detectable and resumable | Command & History + E6 + Persistence | Integration; recovery |
| FR-11 | Backup snapshot capture interrupted | Backup inputs belong to one consistent document revision and asset set | Backup workflow + Core + E6 + Persistence | Integration; backup scenario |
| FR-12 | Restore staging/validation interrupted | Existing working data remains usable; incomplete staged restore is distinguishable | Backup workflow + E6 + Persistence + Core | Restore; process-death |
| FR-13 | Restore promotion/commit interrupted | Active dataset is either the prior verified generation or the fully validated restored generation, not an unexplained mixture | Persistence + E6 + Core | Restore; crash injection |
| FR-14 | Restore committed, history/baseline not reconciled | Restored state and its history/baseline policy are explicit and consistent | Command & History + Persistence | Integration; restore |
| FR-15 | Recovery interrupted or repeated | Recovery can resume safely and a second recovery pass does not create new damage or duplicate work | All participating owners; coordinator unresolved | Crash/restart; idempotency |
| FR-16 | Logical asset deletion / move to Deleted | Lifecycle metadata, relations and physical location reconcile; shared references remain valid | E6 + Persistence | Integration; crash recovery |
| FR-17 | Permanent purge after retention | No referenced, restored, in-flight or recovery-dependent asset is purged | E6 + Persistence | Concurrency; integration |
| FR-18 | External permission revoked/provider unavailable | Missing or inaccessible source is surfaced; required content is not silently omitted or fabricated | E6 + Core + backup/export | Android SAF/provider; integration |
| FR-19 | Database/document/schema migration | Repeated migration preserves identities and relations; legacy source remains recoverable until validation | Persistence + Core + E6 | Migration; legacy compatibility |
| FR-20 | Concurrent document/asset operations | Stale writes, mixed-revision snapshots and unsafe asset deletion are detected/prevented | Core + Persistence + E6 + coordinator | Concurrency/race |
| FR-21 | PDF/export interrupted | Output derives from one pinned snapshot; partial output is not reported as complete; managed originals remain untouched | PDF & Print + Core + E6 | Export; Android destination/provider |
| FR-22 | Backup package/destination finalization interrupted | Incomplete package is not represented as a verified backup; last known-good backup is preserved | Backup workflow + Persistence + E6 | Backup integrity; provider scenario |
| FR-23 | Cleanup/rollback after failed restore or compensation | Prior and candidate generations remain recoverable until outcome is proven; uncertain recovery is preserved for diagnosis | Persistence + E6 + Core + coordinator | Restore; crash recovery |

### 36.1 Cross-cutting roadmap checks

The future evidence should be selected according to the failure boundary, rather than assuming one generic test suite:

- **Core contracts:** validation, identity/reference integrity and stale-revision rejection.
- **Cross-system integration:** document persistence, E6 relations/bytes, publication and history hand-offs.
- **Process-death/crash scenarios:** interruption before and after durable boundaries, including recovery restart.
- **Android/provider scenarios:** SAF permissions, external providers, destination write failures and device process termination.
- **Backup/restore and migration:** package integrity, preservation of the prior dataset, authentic legacy inputs and repeatable migration.
- **Concurrency:** overlapping saves, restore, backup, reference changes and purge.

A future case is not considered demonstrated merely because a test exists. Evidence must show the relevant durable document state and revision, asset bytes and logical relations, operation/recovery status, and history outcome where applicable. Where recovery is involved, a repeated recovery pass should also be checked for safe idempotency, alongside confirmation that previously valid data was not damaged.

### 36.2 Open dependencies — deliberately not decided here

The roadmap cannot yet prescribe a single recovery sequence because the following remain unresolved:

1. Accountable owner and scope of a shared coordinator/operation journal.
2. Actual storage topology: shared database transaction versus separate stores, and the file/provider boundary.
3. The durable operation identifier/token linking Core, Persistence, E6 and Command & History.
4. Exact success/completion boundary when history finalization is pending.
5. Restore history policy: reversible restore operation or a new history baseline.
6. Retry classes, limits and user-action requirements.
7. Concurrency/locking and snapshot-pinning boundaries.

These are dependencies to resolve in the relevant system audits, not decisions made by this register.

### 36.3 Disposition

- FR-01…FR-23 are mapped to roadmap-level future proof obligations.
- This register is an audit navigation aid; it does not freeze enums, APIs, transaction algorithms, ownership changes or test specifications.
- Evidence status for all rows: **requirement mapped only — not executed; no passing result claimed**.
- No application code, database schema, tests, CI, APK or runtime behavior was changed or executed.
- Document Core and the cross-system lifecycle remain **OPEN**.


---

## 15. Cross-system dependency / unknown register — roadmap reconciliation (2026-11-30)

**Purpose:** Reconcile the remaining Document Core unknowns with the already-recorded E7, E6, Page Flow, Persistence and PDF & Print findings. This is a dependency map only. It does not establish a new schema, mutation protocol, acceptance contract, migration policy or implementation order.

### 15.1 Evidence labels

- **SOURCE FACT:** directly observed in the current branch's inspected production source.
- **OWNER-APPROVED:** a product/architecture decision explicitly recorded as approved in the controlling register.
- **PROPOSED:** a candidate capability or model awaiting owner review; not binding.
- **UNKNOWN:** current source and approved decisions do not establish the answer.
- **FUTURE EVIDENCE:** a test, migration fixture, runtime or output verification still required; not executed by this audit.

### 15.2 Dependency register

| Core question | Established evidence / decision | Related owner(s) | Remaining unknown — do not infer | Future evidence needed |
|---|---|---|---|---|
| Document / Page / Question / Part identity | **SOURCE FACT:** current production model has document ID and element ID; no Page ID or first-class typed Question/Part aggregate. **OWNER-APPROVED:** E7 requires stable logical question/part ownership as a product direction. | Core, E1, E7 | Identity scopes, parent/part cardinality, page-fragment identity, legacy ID mapping and uniqueness rules are not approved as a complete graph. | Trace every construction/import/clone/reorder/reflow/restore path; representative legacy mapping and identity-integrity tests. |
| Mutation and acceptance authority | **SOURCE FACT:** editor save, new-document creation, legacy import and backup restore call the SQLite save gateway without an evidenced shared Core acceptance call. Embedded PDF restore installs state then uses the editor save path. | Core, Command & History, Persistence, E1–E7 | Whether any uninspected/generated/non-Dart path mutates records; exact boundary between candidate mutation, validation, accepted revision and history remains unresolved. | Complete call-site inventory; later integration evidence proving all mutation origins converge without bypass. |
| Grade source and legacy semantics | **SOURCE FACT:** no production `questionGrades` symbol was found in the scanned `lib/` tree. `sideLabelLeft/Right` are generic strings carried by elements; the ordinary phase-2 new-question flow copies both through its matching-group path. **OWNER-APPROVED:** marks are optional integer-only, with question/part ownership and partial/manual/automatic allocation requirements. | E7, Core, Persistence, legacy importer | The historical meaning and authoritative source of grades in real databases/backups; any out-of-tree or dynamically decoded historical fields; exact migration mapping. Side labels are not proven canonical marks. | Authentic anonymized legacy database/backup corpus; exact historical field trace; non-destructive migration and reorder/part-preservation evidence. |
| Asset identity and relations | **OWNER-APPROVED:** AssetId is distinct from document/page/element/question identity; E6 owns bytes/lifecycle while Core owns document references/integrity. **SOURCE FACT:** current production paths are path-based; backup restore writes files before document save. | E6, Core, E7, Persistence, Command & History, PDF & Print | Asset catalog representation, reference cardinality/sharing, reference lifecycle across copy/delete/history, and atomicity of document-to-asset acceptance are not settled here. | Path-to-ID migration fixtures; multiple-reference and missing/corrupt-asset scenarios; restore interruption/retry and cleanup evidence. |
| Logical order vs page position | **SOURCE FACT:** current logical question grouping uses `questionGroupId ?? id`, fragment sequence uses `segmentIndex`, and logical groups are ordered using Y position. | E7, E1, Page Flow, Core | Canonical semantic order source, stable order keys, manual numbering interaction, and legacy reconstruction rules remain unresolved. | Trace add/edit/reorder/copy/import/reflow/save/reopen; verify semantic order is unchanged by page geometry and numbering presentation. |
| Fragmentation and page flow | **SOURCE FACT:** current reflow is question/segment-oriented; fragments are represented by element grouping metadata, not a complete logical-question/page-fragment graph. Oversized-question and cross-engine content behavior remain limited. | Page Flow, E1–E4, E7, Core | Fragment ownership, continuation semantics, mixed-content measurement, cross-page references and deterministic reflow acceptance are not closed. | Representative multi-page content scenarios, stable fragment identity across reflow, overflow and save/reopen evidence. |
| Versioning, revisions and migration | **SOURCE FACT:** SQLite DB version 2 (visible v1→v2 grade-column migration) is separate from document `schemaVersion` default 1; no document JSON migration dispatch is evidenced. | Persistence, Core, E6, E7 | Revision identity/CAS, schema compatibility matrix, unknown-future-version policy, migration sequencing and rollback boundary remain unresolved. | Authentic versioned data corpus; migration idempotence/rollback/reopen evidence; document-vs-database version compatibility trace. |
| PDF/output resource mapping | **SOURCE FACT:** current export uses raster page capture and A4 PDF generation; asset references are currently path-oriented. | PDF & Print, E1–E7, E6, Core | Canonical page dimensions/coordinate mapping, semantic content-to-output mapping, asset resolution after restore and preview/output parity are not established. | Page-size and coordinate fixtures; image/font/resource resolution checks; PDF extraction/visual parity and physical print verification. |

### 15.3 Dependency interpretation — what is and is not settled

1. The E7 product requirements for Test/Exam metadata, question composition, multiple images, optional integer-only marks and optional numbering are owner-approved product scope. They do **not** approve a typed storage schema or resolve identity, ordering, migration and acceptance mechanics.
2. The E6 AssetId direction is owner-approved. It does **not** mean the current path-based production implementation has been migrated, nor does it decide question-level sharing/count/order semantics.
3. Current fragment fields and Y-based ordering are source facts, not an approved semantic-order contract.
4. SQLite CRUD and the database v1→v2 migration are source facts, not proof of document-schema migration, atomic document/asset persistence or recovery.
5. Existing test definitions, PoCs and source inspection remain distinct from executed integration, authentic legacy migration, device and PDF/print evidence.

### 15.4 Roadmap disposition

- **Mapped sufficiently to carry forward:** ownership boundaries, current production lifecycle entry points, the principal identity/grade/asset/order/fragment/version/output dependencies, and the known evidence gaps.
- **Still unknown:** canonical identity graph, final mutation acceptance/revision authority, historical grade semantics, AssetId reference lifecycle, semantic order independent of layout, fragment continuation semantics, document migration/revision policy and canonical PDF mapping.
- **Not performed:** no new engine audit, contract approval, source-code modification, test execution, CI run, APK build or runtime/device verification.

**Conclusion:** this pass makes the remaining Document Core dependencies explicit, but does not close Document Core or establish that the final three-level roadmap is ready for implementation. Owner review remains the gate.


---

## 16. Cross-level boundary audit — L1 / L2 / L3 (2026-11-30)

**Purpose:** Check whether the current Core level framework contains duplicated responsibilities, missing boundaries or unclear level transitions. This is a roadmap consistency review only. It does not change the DC-L1/DC-L2 criteria, approve L3, or establish implementation order.

### 16.1 L1-to-L2 boundary clarifications

| Topic appearing at more than one level | L1 minimum proof | Additional L2 proof | Audit finding |
|---|---|---|---|
| Identity | Required identity fields, declared uniqueness scope and safe page membership for the minimum supported document | Stable Page, Question and Part identities and relationships survive reorder, cross-page movement, fragmentation, duplication, import and migration | Intentional cumulative dependency; L1 must not be read as requiring the full E7 semantic graph |
| Typed content | Safe discriminator/version envelope or explicit opaque-preservation/rejection behavior | Complete approved E1–E7 payload contracts and cross-domain reference integrity | Not duplicate: safe admission precedes complete domain coverage |
| Asset references | Reject malformed/known-invalid references or apply an explicitly approved unresolved-reference state | Stable AssetId graph, sharing/reference accounting, staged lifecycle, migration, restore and deletion integrity | Not duplicate: L1 protects admission; L2 proves lifecycle consistency |
| Versioning and legacy | Distinguish document and database version scopes; avoid silent coercion or reinterpretation | Explicit document/payload migration chain, supported-version matrix, authentic historical corpus, idempotence and rollback evidence | Not duplicate: L1 defines safe minimum compatibility; L2 proves supported historical evolution |
| Persistence | Only accepted canonical state is eligible for durable save; deterministic save/reopen for the minimum supported path | Recoverable coordination across document, assets, history, import/restore, stale revisions and failures | Not duplicate: L1 is the basic accepted-state boundary; L2 is cross-resource lifecycle integrity |
| Mutation coordination | One Core accept/reject authority; no production write bypass | Coordinated logical commands, assets, durable commit, history and recovery across participating owners | Core acceptance is L1; distributed coordination is an L2 integration dependency |
| Ordering and fragments | Minimum page membership and deterministic representation; do not treat visual position as identity | Independent semantic page/question/part order and stable fragment ownership/continuity through reflow | L1 must not absorb full Page Flow or E7 ordering semantics |
| Evidence | Basic positive/negative admission, serialization and save/reopen/bypass proof | Full cross-engine regression, migration, restore, reflow, reorder, delete and failure-recovery proof | Cumulative evidence, not two competing test suites |

### 16.2 Specific overlap risks requiring care during final consolidation

1. **Page identity appears in both levels.** Retain the distinction above: L1 minimum identity/uniqueness; L2 complete page-order and relationship behavior across lifecycle operations. Do not count the same criterion twice as separate capability.
2. **Legacy compatibility appears in both levels.** L1 protects against silent loss/reinterpretation in the minimum supported path; L2 establishes authentic historical coverage and repeatable migration. Synthetic fixtures cannot satisfy the L2 historical evidence gate.
3. **Asset validation appears in both levels.** L1 validates the minimum document-facing reference boundary; L2 requires E6 lifecycle, reference accounting and coordinated restore/delete behavior. Core does not own asset bytes or the E6 registry.
4. **Save/reopen appears in both evidence layers.** L1 proves one accepted document round-trip; L2 proves the round-trip under cross-engine operations, migration, assets and recovery. The same simple CRUD test cannot satisfy both.
5. **Validation appears in both Core and engine scopes.** Engines own domain-specific payload semantics; Core validates the document envelope and graph. A single Core criterion must not be interpreted as reimplementing every engine validator.

### 16.3 L3 boundary

L3 remains a proposed maturity layer, not an approved third release scope. Its candidate domains—schema governance, diagnostics, fault injection, scale/performance, incremental validation and safe extension—are distinguishable from L1/L2 only when they harden already accepted capabilities rather than add user-facing features.

Still not defined by an approved owner decision:
- Which L3 maturity domains are mandatory, optional or out of scope.
- Measurable document-size, latency and memory thresholds.
- Supported-version window and migration support duration.
- Diagnostic retention/privacy limits and operational ownership.
- Whether concurrency, external interchange or archival capabilities are required at all.

No L3 criterion should be counted as a mandatory closure gate until the owner explicitly approves its scope and measurable acceptance boundary.

### 16.4 Omission check and disposition

- The current L1/L2 framework covers the principal Core responsibilities already identified: canonical envelope, identity, admission, invariants, typed-content boundary, version/legacy handling, accepted-state persistence, asset references, semantic relationships, migration, snapshots and cross-system lifecycle.
- This cross-level review found **no additional Core-owned functional domain that can be safely added from the current evidence**. Several details remain unknown, but they are owner decisions or domain/shared-system responsibilities—not justification to invent another Core capability.
- The important corrections are boundary clarifications, not new requirements: distinguish minimum identity from complete semantic identity; admission safety from full domain validation; reference admission from asset lifecycle; basic round-trip from recoverable cross-resource persistence.
- **L1:** NOT MET. **L2:** NOT MET. **L3:** NOT ASSESSABLE AS APPROVED SCOPE.
- This review does not close the three-level audit. Remaining closure work is requirement/source/test traceability, owner disposition of proposed requirements, authentic legacy evidence and explicit L3 scope decision.

**Change boundary:** documentation-only roadmap reconciliation. No application code, schema, tests, CI, APK or runtime/device behavior was changed or executed.


---

## 17. Document Core requirement-to-evidence traceability audit (2026-11-30)

**Purpose:** Normalize the original REQ-DATA / REQ-LEGACY requirements against the three-level Core roadmap, production-source evidence, authored tests and actual execution evidence. This is a traceability audit only. It does not promote proposed requirements, approve a schema, close L1/L2, define L3 scope or authorize implementation.

### 17.1 Traceability rules

- Authority status is taken from the recovered official `REQUIREMENTS_SPEC_v1.2.md` and the corrective reconciliation in §27.6; §31 supplies the ownership and approval qualifications.
- A primary level is the Core contribution's roadmap placement, not proof that the entire system-wide requirement is owned by Core.
- A source path establishes only the behavior visible in that source. A test path establishes an authored test, not a passing execution.
- The DC-L1/DC-L2 test IDs are acceptance specifications unless a separate authored test and execution record is identified.
- The provisional shared-system crosswalk and proposed DC criteria are not owner-approved product scope.
- “No executed evidence recorded” means this audit has no matching execution result; it is not a claim that a test has never been run elsewhere.

### 17.2 Requirement-to-level/source/test/evidence matrix

| Requirement | Authority | Core primary level | Production source trace and current finding | Authored test / specification trace | Execution evidence | Traceability disposition |
|---|---|---|---|---|---|---|
| REQ-DATA-001 — canonical document model independent of PDF | **PROPOSED** | L1 (provisional) | `lib/models/exam_document.dart`; `lib/features/editor/exam_editor_page.dart`; `lib/data/exam_pdf_export_service.dart`. A serializable generic model and attached project payload exist; no independent canonical Core admission authority is evidenced. | `test/models/exam_document_test.dart`, `test/exam_document_test.dart`, `test/exam_pdf_export_integration_test.dart` cover model round-trip / raster export attachment, not Core authority. DC-L1-T01/T02/T07 are specifications. | No matching executed Core-acceptance evidence recorded. | Source/test links exist, but the requirement remains proposed; the architectural outcome is not implemented/evidenced. |
| REQ-DATA-002 — Document/Page/Question/Element/Asset/Style/Template/Font relationships | **PROPOSED** | L2 (provisional) | `lib/models/exam_document.dart`: Document/Page/Element classes exist; Page has no stable ID and the complete Question/Part/Asset/Style/Template/Font graph is not represented as canonical typed entities. | Generic model tests cover serialization only. `test/engine_poc/question_model_poc_test.dart` and `test/engine_poc/assets_registry_poc_test.dart` are PoCs, not production Core tests. DC-L2-T01…T06 are specifications. | No executed production-graph evidence recorded. | Partial source substrate; proposed requirement and full relationship graph remain unapproved/unimplemented. |
| REQ-DATA-003 — stable identity for document/page/question/element | **PROPOSED** | L1 (provisional), extended in L2 | `lib/models/exam_document.dart`: Document and Element IDs exist; Page ID and first-class logical Question identity do not. `questionGroupId` is grouping metadata, not a complete semantic identity. | Generic serializer tests round-trip supplied IDs; they do not test uniqueness, collision rejection or identity continuity. DC-L1-T03/T04 and DC-L2-T01…T05 are specifications. | No executed identity-invariant evidence recorded. | Source and test trace is incomplete for the required invariants; requirement remains proposed. |
| REQ-DATA-004 — persisted formatting properties | **PROPOSED** | L2 (provisional) | `lib/models/exam_document.dart`: basic font size, bold/italic, alignment and side-label values serialize; complete font family, direction, rich runs and specialized typed formatting contracts are not evidenced. | `test/models/exam_document_test.dart` and `test/exam_document_test.dart` cover basic style round-trip only. DC-L1-T06/T07 and DC-L2-T01/T18 are broader specifications, not proof of full formatting fidelity. | No executed full formatting lifecycle/output evidence recorded. | Trace exists for a subset only; no separately authored complete formatting-preservation test is identified. |
| REQ-DATA-005 — preserve old exams and inspect schema before migration | **APPROVED + VERIFY** | L1; extended migration corpus in L2 | `lib/models/exam_document.dart`; `lib/data/exam_database.dart`; `lib/data/legacy_import_service.dart`; `lib/data/backup_service.dart`. DB v1→v2 adds a grade column; document schemaVersion defaults to 1; no document JSON migration dispatch is evidenced. Import/restore are partial adapters. | `test/legacy_document_fixtures_test.dart`, `test/exam_database_test.dart`, `test/exam_document_test.dart`; fixtures README identifies synthetic fixtures. DC-L1-T09/T12 and DC-L2-T12…T14/T19 are specifications. | No executed migration/compatibility result or authentic legacy corpus evidence recorded in this audit. | Approved but not verified. Synthetic fixture tests cannot establish authentic historical compatibility. |
| REQ-DATA-006 — persist question grades, retain question ownership through reorder, preserve/recalculate totals | **APPROVED — PLANNED** | L2; L1 serialization is prerequisite | Current branch model has no first-class Grade Record/owner entity; the 19-file `lib/` scan recorded no production `questionGrades` symbol. Historical handoff `docs/grades-investigation-document-core-handoff.md` records positional `List<int?> questionGrades` / `question_grades` and separate text side labels; it is historical/main-branch evidence, not an active phase-2 symbol. | Generic model/DB tests are not grade-owner tests. DC-L2-T02/T07/T08/T13/T14/T19 and E7-CORE-T01…T08 are acceptance specifications; no requirement-specific authored production test is identified in the current trace. | No executed grade persistence, reorder, migration or totals evidence recorded. | Approved requirement, not met to semantic ownership standard. Preserve legacy positional values and raw side-label strings; do not infer or remap by index. |
| REQ-LEGACY-001 — preserve all old application functions | **APPROVED** | L2 — Core contribution only | Core-relevant paths include `lib/models/exam_document.dart`, `lib/data/legacy_import_service.dart`, `lib/data/backup_service.dart` and the editor lifecycle. These do not constitute a whole-app function parity inventory. | Existing model/legacy fixture tests cover only selected data shapes. The required whole-app function-to-new-function matrix is not complete. | No executed whole-app parity evidence recorded. | Approved system-wide obligation; Core can trace document/data preservation only, while E1–E7 must prove their own functional parity. |
| REQ-LEGACY-002 — function → implementation → file → proof test → compatibility matrix | **APPROVED** | L2 — Core contribution only | Core source paths are partially inventoried in §§5, 21–22 and register §14.7.1; the present matrix is a Core-level partial trace, not a completed whole-product matrix. | Relevant authored tests are listed above and in register §14.8; no complete function-by-function proof-test mapping is established. | No execution ledger proving the full matrix recorded. | The current trace improves coverage but does not satisfy the approved whole-application matrix requirement. |
| REQ-LEGACY-003 — gradual old-data migration while preserving originals and integrity | **PROPOSED** | L2 (candidate mapping only) | Import/restore paths exist, but no complete document migration chain, authentic corpus or source-preserving migration protocol is evidenced. | Synthetic legacy fixtures and DC-L2-T12…T14/T19 specifications are not binding coverage for a proposed requirement. | No executed evidence recorded. | Not an active mandatory gate. Mapping does not promote it. |
| REQ-LEGACY-004 — no release may drop an existing function without explicit approval | **APPROVED** | L2 — Core contribution only | Core-relevant model/import/backup paths are partial evidence only; Core cannot establish engine-level feature non-regression. | Selected model/legacy tests exist; no complete cross-engine regression matrix or requirement-specific coverage is identified. | No executed whole-product non-regression evidence recorded. | Approved system-wide change-control rule; Core contribution is preservation of document data/identity/restore semantics. |

### 17.3 Coverage gaps and corrections

1. **Authority is not uniform:** REQ-DATA-001…004 remain PROPOSED; REQ-DATA-005 is APPROVED + VERIFY; REQ-DATA-006 is APPROVED–PLANNED; REQ-LEGACY-001/002/004 are APPROVED; REQ-LEGACY-003 remains PROPOSED. None of the proposed items becomes binding because it is mapped to a DC criterion.
2. **Source trace is stronger than test trace:** all six DATA requirements have relevant production paths identified, but several paths prove only a partial substrate. The generic model tests do not test the missing Core acceptance, identity, graph, grade-ownership or migration invariants.
3. **Legacy requirement mapping is system-wide:** the Core contribution cannot certify all old application functions or whole-product no-regression. REQ-LEGACY-002's full function/file/test/status matrix remains incomplete.
4. **Authored test coverage is not execution evidence:** register §14.8 lists the relevant current test sources as authored and not executed/verified in this audit. No CI, test-run, device or physical-output evidence was generated in this round.
5. **Legacy corpus remains synthetic:** current fixtures are explicitly not authentic production database samples. REQ-DATA-005 and approved legacy compatibility therefore remain VERIFY/open.
6. **Formatting trace needs a distinct acceptance assertion:** existing tests cover only basic style fields. The final Core roadmap must make preservation across edit, save, reopen and supported migration explicit, without silently expanding the proposed requirement into approved scope.
7. **L3 is not assigned:** no original REQ-DATA/REQ-LEGACY item authorizes the proposed L3 maturity criteria. L3 remains outside the approved requirement trace.

### 17.4 Disposition and next dependency

The original requirement IDs now have a row-level authority, Core-level mapping, source trace, test/specification trace and evidence-state classification. The trace is **not complete as a proof matrix**: REQ-LEGACY-002 still requires whole-product function inventory; REQ-DATA-005 and the approved legacy safeguards still need authentic historical samples and verified migration evidence; REQ-DATA-006 still needs a canonical grade-owner model and specific authored/executed tests; proposed requirements still require owner disposition before they can be treated as mandatory scope.

**Document Core remains OPEN: L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** This round neither approves contracts nor changes level allocations. Documentation only; no application code, tests, CI, schema, APK or runtime behavior was changed or executed.


---

## 18. Focused legacy-component and historical-grade source reconciliation (2026-11-30)

**Purpose:** Close the current source-discovery gap around the recovered legacy component inventory and refine the historical grade-data evidence. This is a bounded Core-facing architectural-impact review, not the Phase 3 full legacy feature-parity audit required by REQ-LEGACY-002. The old repository is read-only historical evidence; no branch or code there is modified.

### 18.1 Controlling phase boundary

The historical project records explicitly separate:
- Phase 2: focused legacy architectural-impact review using the already recovered inventory; map known capabilities to engine/shared-system contracts and disposition architecture-impacting findings.
- Phase 2.5: consolidate the known legacy inventory, requirements and teacher requests into one traceable scope.
- Phase 3: full feature-by-feature parity, implementation or approved equivalent, and acceptance-test closure.

Therefore, this section does not restart a full legacy inventory, claim parity, or pull Phase 3 work into Document Core. The recovered inventory is used only to identify Core/data/persistence/import/restore impacts and to locate the existing evidence boundary.

### 18.2 Recovered legacy inventory — source and confidence

The historical repository `Xhdkxnnd/exam-editor-pro`, snapshot `c19c812240860829660ee26c32b1469bb970260c`, contains `docs/legacy-app-recovery/README.md`. That recovery note identifies the original APK as `com.nasa.edateor.exsam.A11`, recovered from `Xhdkxnnd/exam-editor-25` through APKTool/JADX. It explicitly warns that decompiled output is reconstructed reference material, not a clean build-ready source project.

| Recovered legacy component / behavior | Verified responsibility in recovered inventory | Current-repository candidate path(s) for Core-facing trace | Authored test trace | Status and boundary |
|---|---|---|---|---|
| `HomeActivity` | Exam list, create/edit exam metadata, open exam | `lib/features/home/exam_home_page.dart`; `lib/data/exam_database.dart`; `lib/models/exam_document.dart` | `test/exam_database_test.dart`; `test/exam_document_test.dart` | Workflow analogue identified; tests cover storage/model behavior, not complete legacy home-workflow parity. |
| `EnterOneActivity` | Question text, mark/side fields, per-question style, math-symbol insertion | `lib/features/editor/exam_editor_page.dart`; `lib/models/exam_document.dart`; E2/E3 owner paths | `test/exam_document_test.dart`; E2/E3 test sources in the engine register | Partial architectural mapping only. The Core model still has generic elements and text side labels; no complete Question/Part/Grade graph or editor parity test is evidenced. |
| `ExzamVActivity` | Preview, page continuation, question management, PDF generation/sharing | `lib/features/editor/exam_editor_page.dart`; `lib/widgets/exam_paper_template.dart`; `lib/data/exam_pdf_export_service.dart` | `test/exam_pdf_export_integration_test.dart`; `test/legacy_document_fixtures_test.dart` | Preview/export analogues exist; current export is raster A4 and the tests do not establish visual, semantic-PDF, print or complete legacy parity. |
| `DatabaseHelper` | Legacy SQLite helper with dynamic tables and CRUD | `lib/data/exam_database.dart`; `lib/data/legacy_import_service.dart`; `lib/data/backup_service.dart` | `test/exam_database_test.dart`; `test/legacy_document_fixtures_test.dart` | Current persistence/import paths are identified, but the old schema is not a migration contract. The recovered note identifies destructive `DROP TABLE IF EXISTS nabeel_table` upgrade behavior; it must not be transplanted. |
| `tarwesah.xml` | Editable exam heading/header form | `ExamSheetSettings` in `lib/models/exam_document.dart`; editor settings path | `test/exam_document_test.dart` | Field-semantic comparison only. The recovered old-school identity must not be copied into the current template. No field-by-field compatibility matrix exists. |
| `enter_one.xml` / `exzam_v.xml` | Legacy editor toolbar/input and preview layouts | `lib/features/editor/exam_editor_page.dart`; `lib/widgets/exam_paper_template.dart` | Existing model/PDF tests only | Visual/layout reference, not an approved target design. No UI parity test matrix is identified. |
| Font selection and formatting behavior | Font-size spinner 0–59; chooser for 12 bundled TTFs; bold/italic and right/center/left alignment | E2 formatting owner; `lib/models/exam_document.dart`; current font inventory/reference records | Basic style serialization tests only; no complete font-selection or metrics-parity test identified | Partial behavior recovered. Licensing/redistribution of the 12 old fonts is unverified; no font equivalence or full formatting parity is claimed. |
| Math-symbol insertion | Insert selected symbol at current text cursor | E2/E3 text/math ownership; editor toolbar path | No Core-specific parity test identified | Recovery note says a math-symbol palette was ported in the historical branch; this is not proof that the current phase-2 branch contains or accepts the complete legacy behavior. |

**Interpretation:** this table supplies a bounded legacy-component → current candidate path → test-source map for Core-facing concerns. It is not the complete function-level matrix required by REQ-LEGACY-002: the recovered README is a component inventory, not a complete enumeration of every user-visible legacy function, edge case, workflow, or compatibility outcome. In particular, the existence of a candidate new file or a generic test does not establish feature parity.

### 18.3 Historical grade-source reconciliation

The main-branch handoff `docs/grades-investigation-document-core-handoff.md` and the historical Git records provide the following bounded findings:

1. Commit `5339652ba17e04fcdf2d2d44a838e3a04db199e8` (`Implement integer question grades and safe bottom toolbar`) introduced `ExamSheetSettings.questionGrades` as `List<int?>`, serialized under `question_grades`. The list is positional and carries no stable question owner ID.
2. The later commit `8b9f15f27168bdf204fe9dd7b2c8eb08b78002a7` (`feat: mirror question capsule grades in score grid`) changed the score-grid source precedence: when `questionGradeLabels` are supplied, those labels are used; the old `questionGrades` list remains a fallback for older callers. The helper also extracts leading integer values from free-form labels for totals. This is historical source evidence, not proof of a canonical Grade Record model or proof that the behavior exists in the active `phase-2-engine-map` source.
3. The handoff records that deleting a question/page did not update the positional `questionGrades` list in the inspected paths. The list could therefore become detached from logical questions after deletion, reorder or page redistribution.
4. The old importer reads legacy fields `item['2']` and `item['3']` as strings into `sideLabelRight` and `sideLabelLeft`. These fields can contain arbitrary side text; they are not reliable numeric-grade records.
5. The active phase-2 production inventory still records no production `questionGrades` symbol and no canonical Grade Record/owner entity. The current approved grading direction is flexible and optional, with question/part ownership and integer-only marks; it must not inherit the historical seven-cell layout or positional list as its domain model.

**Historical-data safety boundary:** retain the original positional list including order and null entries, and retain raw `sideLabelLeft`/`sideLabelRight` strings. No automatic index-based grade-to-question reassignment, numeric coercion, or loss of ambiguous values is justified. Actual historical database/backup samples are still required to establish which shapes occur in user data.

### 18.4 Remaining traceability gaps and evidence status

| Gap | Current evidence | Missing evidence / owner | Status |
|---|---|---|---|
| Complete legacy function inventory | Recovered component inventory in historical README; old project register identifies a separate Phase 3 parity branch | Exhaustive user-visible function/workflow/edge-case inventory and owner disposition of intentional differences | **Not complete here; full parity remains Phase 3** |
| Function → new implementation → file → proof test → compatibility matrix | Bounded Core-facing mapping in §18.2; source/test paths identified | Every legacy function mapped to exact implementation, exact assertion and compatibility outcome; cross-engine ownership | **REQ-LEGACY-002 remains OPEN** |
| Real historical grade data shapes | Git history and source handoff identify positional `questionGrades`, `question_grades`, capsule-label precedence and string side labels | Authentic anonymized SQLite/document JSON/backup samples; observed frequency and provenance of each field shape | **Source history found; real-data verification absent** |
| Grade owner continuity | Current phase-2 model has no canonical Grade Record owner | Approved E7 semantic owner mapping plus later authored/executed reorder, delete, copy, import, save/reopen and migration evidence | **REQ-DATA-006 not verified** |
| Legacy DB migration | Recovered legacy component identifies dynamic SQLite CRUD and a destructive old upgrade statement | Actual user DB schema/version samples and safe importer mapping; no reuse of destructive legacy upgrade logic | **REQ-DATA-005 VERIFY remains open** |
| Test evidence | Generic database/model/fixture/PDF tests are authored | Requirement-specific tests, followed by separately authorized execution and result capture | **Authored only / execution not established by this round** |

### 18.5 Disposition

- The prior “legacy source inventory not found” gap is narrowed: a recovered component inventory exists in the historical repository and its provenance/limitations are now explicitly traced.
- The existence of that component inventory does **not** close REQ-LEGACY-002. The full function-level matrix is a Phase 3 parity deliverable and remains incomplete.
- Historical grade-source ambiguity is narrowed at the code-history level: the old positional list and later capsule-label precedence are identified. Real user-data shapes and safe owner mapping remain unknown.
- No additional Document Core scope, schema, grade model, migration policy, or implementation order is approved here.

**Document Core remains OPEN: L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** Documentation-only reconciliation. No application code, tests, CI, APK, branch state or runtime data was changed or executed.


---

## 37. DC-L1 / DC-L2 / DC-L3 criterion-to-authority crosswalk — 2026-11-30

**Purpose:** Reconcile every criterion in the existing three-level Document Core framework against the original REQ-DATA / REQ-LEGACY authority states, the actual owner boundary, source/test trace already recorded in §§29–32, and the existence (or absence) of execution evidence. This is a traceability and scope-quality audit only. It does not approve criteria, contracts, schemas, or implementation.

### 37.1 Reading rules

- **Requirement authority** answers whether the source requirement is owner-approved; a technical criterion does not become approved merely because it appears in this framework.
- **Owner boundary** identifies who owns the behavior. A Core dependency is not automatically a Core implementation responsibility.
- **Evidence state** distinguishes production source observations, authored tests/specifications, and executed results. The current round ran no tests.
- Existing source/test detail remains in §§29–32. This crosswalk normalizes authority and ownership; it does not duplicate the full source call-site trace.
- REQ-DATA-001…004 and REQ-LEGACY-003 remain PROPOSED. REQ-DATA-005 is APPROVED + VERIFY; REQ-DATA-006 is APPROVED — PLANNED; REQ-LEGACY-001/002/004 are APPROVED.

### 37.2 L1 criterion crosswalk

| Criterion | Original requirement / authority | Owner boundary | Source, test and evidence finding | Crosswalk disposition |
|---|---|---|---|---|
| DC-L1-01 Canonical root envelope | REQ-DATA-001 **PROPOSED**; REQ-DATA-005 compatibility constraints **APPROVED + VERIFY** | Core owns document envelope; Persistence stores accepted state | Generic ExamDocument serialization exists; no canonical admission service or executed Core evidence | **Core scope partly proposed; source substrate partial; not met** |
| DC-L1-02 Minimum stable identity | REQ-DATA-002/003 **PROPOSED** | Core owns document identity; E1 page-space semantics; E7 question identity | Document/Element IDs exist; Page ID and first-class Question identity absent; generic round-trip tests do not test uniqueness | **Proposed Core scope plus external owner identities; not met** |
| DC-L1-03 Construction/deserialization admission | REQ-DATA-001 **PROPOSED**; approved legacy preservation constrains adapters | Core owns admission; import adapters supply candidates; Persistence loads | Constructors/fromMap and current load paths do not show a shared admission gate; no executed admission test | **Proposed Core gate; not evidenced** |
| DC-L1-04 Sole mutation acceptance | REQ-DATA-001 **PROPOSED**; REQ-LEGACY-004 **APPROVED** supplies non-regression constraint, not a detailed API | Core accepts/rejects; Command & History routes operations; Persistence commits; engines produce candidates | Direct editor/create/import/restore persistence paths were traced; no common gate or bypass-prevention execution evidence | **Core responsibility is clear in the audit framework, but approval of its exact contract remains pending; not met** |
| DC-L1-05 Minimum invariant catalogue | REQ-DATA-001/003 **PROPOSED**; REQ-DATA-005 constrains compatibility | Core owns document-wide invariants; domain owners define payload semantics | No central validator found in inspected production paths; DC-L1 tests are specifications | **Proposed Core scope; not met** |
| DC-L1-06 Safe typed-content admission | REQ-DATA-001/002 **PROPOSED** | E2–E7 define domain payloads; Core validates envelope/discriminator only after owner contracts exist | Production type/content remains generic; PoCs and generic model tests are not production typed admission | **Scope depends on proposed universal typed-model requirements; do not freeze schema; not met** |
| DC-L1-07 Coordinate compatibility baseline | REQ-DATA-005 **APPROVED + VERIFY** for preservation; no approved page-space unit/origin contract identified | E1 owns page-space and coordinate semantics; Core preserves/validates agreed metadata | 595×842 defaults and fractional/custom legacy values are source observations; no approved coordinate contract or authentic corpus | **Compatibility concern is valid; detailed coordinate rule is an E1 dependency, not a Core-owned design decision** |
| DC-L1-08 Deterministic serialization | REQ-DATA-001 **PROPOSED**; REQ-DATA-005 **APPROVED + VERIFY** | Core owns canonical document mapping; payload owners own their migrations; Persistence owns DB schema | toMap/fromMap and synthetic fixture round-trips exist; invalid-input determinism and executed migration results absent | **Partial source evidence; proposed canonical contract plus approved compatibility verification** |
| DC-L1-09 Version separation | REQ-DATA-005 **APPROVED + VERIFY** | Persistence owns database versioning; Core owns document schema interpretation | DB v2 and document schemaVersion 1 are distinct in source; no complete document migration dispatch/policy or executed compatibility evidence | **Approved compatibility gate; implementation/evidence gap** |
| DC-L1-10 Persistence hand-off | No dedicated approved REQ establishes the precise accepted-snapshot API; REQ-LEGACY-004 is a non-regression constraint | Core owns admission result; Persistence owns durable commit/transaction | ExamDatabase.save accepts ExamDocument directly; no accepted-snapshot boundary or failure-path execution evidence | **Derived Core/Persistence interface requirement; exact contract is not separately approved** |
| DC-L1-11 Minimum asset-reference safety | REQ-DATA-002 **PROPOSED** for asset relations; E6 AssetId architecture **ACCEPTED** | E6 owns AssetId registry/bytes/lifecycle; Core checks document references | Current paths are path-based; no complete AssetId integration or reference validation in production | **Accepted E6 dependency, but Core criterion wording must remain limited to reference integrity; implementation absent** |
| DC-L1-12 Minimum compatibility preservation | REQ-DATA-005 **APPROVED + VERIFY**; REQ-LEGACY-001/004 **APPROVED** | Core/adapters preserve document semantics; Persistence/E6 own durable restoration | Synthetic fixtures and historical importer traces exist; authentic legacy data absent; historical grade list/side labels require raw preservation | **Approved preservation obligation; verification incomplete** |
| DC-L1-13 Acceptance/rejection observability | No direct REQ-DATA/REQ-LEGACY identifier specifies this result contract | Core owns accept/reject outcome; callers own presentation/recovery | No shared structured result contract found in inspected source; no authored-and-executed Core boundary proof identified | **Derived technical criterion; exact API/shape is unapproved and should not be treated as a frozen contract** |
| DC-L1-14 Minimum evidence | REQ-DATA-005 and REQ-LEGACY-001/002/004 provide approved compatibility/non-regression obligations; DC-L1 acceptance suite defines proposed Core proof | Each owner proves its own behavior; Core proves Core invariants; integrated gates require all owners | Existing model/DB/fixture/PDF tests are authored; DC-L1-T01…T12 are specifications; no execution evidence from this audit | **Valid evidence gap, but tests listed in the framework are not evidence of passing implementation** |

### 37.3 L2 criterion crosswalk

| Criterion | Original requirement / authority | Owner boundary | Source, test and evidence finding | Crosswalk disposition |
|---|---|---|---|---|
| DC-L2-01 Typed domain envelopes | REQ-DATA-001/002 **PROPOSED**; separate E6/E7 product/architecture approvals do not approve a universal schema | E2–E7 own payload meaning; Core owns envelope admission | Generic ExamElement remains; PoCs are not production; tests do not prove full typed envelopes | **Proposed Core scope / domain dependency; do not promote to approved universal schema** |
| DC-L2-02 Stable Page identity/order | REQ-DATA-002/003 **PROPOSED**; E1 page-space details unresolved | Core may own Page identity/order if approved; E1 owns spatial frame; Page Flow consumes | No Page ID; array position is current order; no uniqueness/continuity proof | **Proposed Core requirement and production gap; owner disposition required** |
| DC-L2-03 Stable logical Question identity | E7 stable identity independent of page/fragment/numbering **OWNER-APPROVED product behavior** | E7 owns semantic identity; Core validates uniqueness/reference integrity | Optional questionGroupId is not a first-class Question entity; no production identity lifecycle proof | **Approved behavior / detailed schema pending / implementation gap** |
| DC-L2-04 Logical Part hierarchy | E7 main/sub-question parent-child behavior **OWNER-APPROVED** | E7 owns Part semantics; Core validates links and graph integrity | No production Part entity; question-type contract defines semantic boundary; no execution proof | **Approved behavior / schema and implementation absent** |
| DC-L2-05 Fragment ownership/continuity | E7 identity independent of page location **APPROVED**; Page Flow integration scope provisional | Page Flow creates fragments; E7 defines continuation; Core validates owner/reference continuity; E1 owns spatial presentation | Segment metadata exists; builder is one-segment and rejects oversized questions; no integrated reflow evidence | **Approved semantic constraint, but not a Core-owned fragmentation engine; integration gap** |
| DC-L2-06 Explicit semantic ordering | E7 separation of identity from visual numbering/location **APPROVED**; exact order fields/policy pending | E7 owns Question/Part order; Core owns document/page consistency; E1 z-order; Page Flow placement | Current order derives from page traversal/y-position; no canonical independent order model | **Approved separation principle / concrete order contract pending / implementation gap** |
| DC-L2-07 Cross-domain reference integrity | REQ-DATA-002 **PROPOSED**; document-wide integrity is stated Core responsibility but exact graph scope is not fully approved | Core validates graph closure; E1–E7/E6 define reference meaning | No central production graph validator; tests/PoCs do not prove graph-wide validation | **Core boundary plausible, exact scope remains proposed; not met** |
| DC-L2-08 E6 AssetId integration | E6 AssetId architecture **ACCEPTED** | E6 owns IDs, registry, bytes and lifecycle; Core validates document reference integrity; E7 owns question-content relation | Production remains path-based; E6 PoC is not production registry; no end-to-end integration evidence | **Accepted external architecture / production integration gap; Core must not own asset lifecycle** |
| DC-L2-09 Question/Part grade ownership | REQ-DATA-006 **APPROVED — PLANNED**; E7 integer-only question/part marks, totals and non-scored behavior **APPROVED** | E7 owns grade semantics/calculation; Core validates owner references; Persistence stores | No canonical Grade Record/owner in production; historical positional list and side labels are not canonical; no grade-specific execution evidence | **Approved product requirement / schema pending / implementation gap; preserve legacy values without guessing** |
| DC-L2-10 Import/restore/duplicate contracts | REQ-DATA-005 and REQ-LEGACY-001/002/004 **APPROVED** preservation constraints; E6 restore architecture **ACCEPTED**; full operation semantics not approved | Adapters translate; Command & History coordinates; E6 stages assets; Core validates candidate; Persistence commits; E7 defines semantic copy rules | Current paths exist but no common operation contract; proposals in §§20/23 are not owner approvals | **Partial approved constraints / operation policies pending / multi-owner integration gap** |
| DC-L2-11 Reference remapping | No approved universal old→new remapping policy identified | Operation coordinator applies owner-defined mappings; E6/E7 issue their IDs; Core checks graph closure/collisions | Embedded import retains source IDs in inspected path; no complete mapping proof or approved policy | **Unresolved owner/system decision; not a Core-only approved criterion** |
| DC-L2-12 Versioned document migrations | REQ-DATA-005 **APPROVED + VERIFY**; REQ-LEGACY-003 **PROPOSED**; E6 versioned package/migration requirements accepted within E6 scope | Core owns document schema adapters; Persistence DB migration; E6/domain owners resource/payload migration | DB v1→v2 exists; no document migration dispatch; synthetic fixtures only | **Approved compatibility gate; design, authentic evidence and migration implementation absent; gradual-migration proposal remains non-binding** |
| DC-L2-13 Authentic legacy compatibility | REQ-DATA-005 and REQ-LEGACY-001/002/004 **APPROVED** | Core/adapters/Persistence/E6 and relevant engines share proof responsibilities | Current fixtures explicitly synthetic; historical component inventory is bounded; no authentic anonymized corpus | **Approved requirement / verification blocked by missing real historical data and complete mapping** |
| DC-L2-14 Snapshot isolation | No direct approved REQ defines a specific immutability/revision mechanism; shared-system crosswalk is provisional | Core may define accepted-state isolation; Command & History owns history/revisions; Persistence stores | Mutable model/list exposure observed; no isolation test; exact API not approved | **Technical risk, not an approved frozen API; owner disposition and boundary coordination required** |
| DC-L2-15 Atomic mutation coordination | E6 staged-write/recovery principles **ACCEPTED**; Command & History/Persistence shared-system L2 allocation remains provisional | Command & History coordinates; Core accepts/rejects; Persistence commits; E6 stages/journals assets | Direct saves and sequential asset writes observed; no encompassing transaction coordinator; no failure-injection execution | **Accepted E6 safety principle / cross-system contract pending; Core is not transaction manager** |
| DC-L2-16 Reflow integration | E7 identity/continuation inputs **APPROVED**; general Page Flow L1/L2 scope provisional | Page Flow computes placement/fragments; E1 geometry; E2–E7 semantics/measurement; Core validates graph continuity | Question-only reflow and one-segment builder observed; layout tests do not prove cross-engine flow | **Approved owner inputs / Page Flow scope pending / Core validation is dependency, not flow ownership** |
| DC-L2-17 Restore/recovery integrity | E6 staged backup/restore and failed-restore protection **ACCEPTED**; REQ-DATA-005/legacy preservation **APPROVED** | E6 stages/verifies assets; Persistence durable consistency; Command & History operation; Core candidate acceptance | Assets written before document save in current backup path; no encompassing rollback or failure-injection evidence | **Accepted E6 principle / end-to-end implementation and evidence gap; shared ownership** |
| DC-L2-18 Delete/retention integrity | E6 asset logical-delete/retention contract **ACCEPTED**; E7 Question/Part/grade cascade and undo policy not approved | E7 semantic deletion; E6 asset retention/reference protection; Command & History undo; Core rejects dangling references | Row/page/question delete paths exist; no complete dependent-data lifecycle; database delete test is not semantic cascade proof | **Split criterion: E6 asset policy accepted; E7 semantic deletion policy unresolved; Core only checks graph integrity** |
| DC-L2-19 PDF/output consistency | No approved Core requirement establishes a semantic PDF renderer; future PDF & Print shared scope remains provisional | PDF & Print owns rendering/output; Core supplies accepted snapshot; E1–E7/E6 supply data/assets | Current raster A4 capture and project payload attachment evidenced; no semantic parity tests or output execution in this audit | **External output dependency, not Core implementation; retain as end-to-end roadmap dependency only** |
| DC-L2-20 Full release-scope acceptance evidence | No approved requirement makes the provisional shared-system L1/L2 map a binding Core-only release gate; approved legacy requirements still require non-regression | Program-level gate across E1–E7 and shared systems; each owner proves its own scope | No complete cross-engine suite or execution result; DC-L2-T01…T20 are specifications, not runs | **Program-level dependency gate; not a Core-only approved criterion** |

### 37.4 L3 proposal-only crosswalk

| Criteria | Original approved requirement found? | Owner / scope observation | Disposition |
|---|---|---|---|
| DC-L3-01…DC-L3-08 | No direct approved REQ-DATA/REQ-LEGACY requirement establishes these as mandatory release gates | Schema governance, diagnostics, performance, incremental validation, observability, fault injection, extension seams and integrity scanning are future maturity candidates. Their detailed owners and measurable thresholds are not approved here. | **Proposal only; do not include in mandatory L1/L2 closure or claim approved scope** |
| DC-L3-09 | No | Concurrent editing/external-writer revision policy is expressly conditional on future product approval | **Out of approved scope unless separately approved** |
| DC-L3-10 | No | Interchange/archival readiness is conditional on product scope and export/import owner decisions | **Proposal only** |

All DC-L3-T01…T08 remain proposed test scenarios, not acceptance obligations or executed tests.

### 37.5 Crosswalk findings — omissions, overreach and evidence gaps

1. **No original requirement is silently promoted.** DC-L1-01/02/03/05/06/08 and DC-L2-01/02/07 remain dependent on proposed REQ-DATA scope. DC-L2-14 and DC-L2-20 likewise lack an approved requirement for the exact contract/gate described.
2. **Approved E7 behavior is not downgraded.** DC-L2-03/04/05/06/09 have approved semantic/product constraints, but their concrete schema, ID policy, ordering representation, fragment mapping and persistence contract are not thereby approved.
3. **Accepted E6 architecture is not treated as implemented.** DC-L1-11 and DC-L2-08/15/17/18 depend on accepted E6 boundaries, while current production remains path-based and does not establish full integration.
4. **Cross-system work is sometimes presented as if it were Core closure.** DC-L1-07, DC-L1-10/11 and DC-L2-05/08/10/15/16/17/18/19/20 require split Core/dependency results. Core validates document state and references; it does not own page-space semantics, asset bytes/lifecycle, question grading, command routing, durable transactions, pagination or PDF rendering.
5. **No explicit REQ identifier directly defines the precise structured acceptance-result API (DC-L1-13), universal reference-remapping policy (DC-L2-11), or immutable snapshot mechanism (DC-L2-14).** These remain derived technical candidates pending owner disposition, not approved contracts.
6. **No requirement is omitted from the existing ten-row REQ trace.** REQ-DATA-001…006 and REQ-LEGACY-001…004 are all represented in §§17/41; however REQ-LEGACY-002 remains only partially traced at Core level and requires the whole-product function-to-proof matrix at its designated later phase.
7. **Test evidence remains a separate blocker.** DC-L1-T01…T12 and DC-L2-T01…T20 are specifications. Existing tests are authored sources with bounded coverage; no execution/CI/device result was generated by this round. L3 tests remain proposals.
8. **Potentially missing evidence is not proof of missing behavior outside inspected scope.** Source absence statements remain scoped to the paths and searches documented in §§29–32 and the current production inventory.

### 37.6 Normalized disposition

- **L1:** framework criteria contain a mix of proposed Core scope, approved compatibility obligations, and external dependencies. Several production gaps are directly evidenced. **L1 remains NOT MET.**
- **L2:** approved E7/E6 behaviors create real owner dependencies, while several Core/shared-system details remain proposed or unresolved. The twenty criteria must not be read as twenty approved Core-owned deliverables. **L2 remains NOT MET.**
- **L3:** all ten maturity domains and their tests remain proposals or conditional future scope. **L3 remains NOT ASSESSABLE AS APPROVED SCOPE.**
- No criterion is marked complete by this crosswalk. No requirement, ownership contract, implementation sequence or test execution is approved.

**Change boundary:** documentation-only audit. No application code, database schema, tests, CI, APK, runtime behavior or device state was changed or executed.


---

## 38. L2 minimum Core exit-gate boundary audit — C-L2-A…E vs §37 and owner register — 2026-11-30

**Purpose:** Test the five proposed minimum Core L2 exit gates in §33 against the criterion-authority crosswalk in §37 and the cross-engine ownership rules in §24. This round checks whether each gate is genuinely Core-owned, whether its evidence asks Core to prove another owner's implementation, and whether any requirement/criterion has been omitted or overstated. It does not approve the five gates.

### 38.1 Gate-by-gate boundary result

| Proposed gate | What is genuinely Core-owned | What must be split out or narrowed | Result |
|---|---|---|---|
| C-L2-A — Canonical envelope and admission | Canonical Document envelope/version interpretation; document-level validation; Core accept/reject result; proof that Core's own admission boundary rejects invalid candidates | Typed payload meaning and domain validation remain E2–E7. Command & History / operation coordinators must demonstrate that all candidate-producing routes call Core; Core must not own dispatch. Snapshot/revision isolation belongs to a coordinated Core–Command & History–Persistence interface, not an assumed Core mechanism. | **Retain as proposed, with split ownership of route coverage and snapshot behavior.** |
| C-L2-B — Identity and relationship integrity | Document identity and Core-owned entity identity once the owner-approved entity set is fixed; document-wide uniqueness and graph/reference integrity | Page ID remains pending Core/E1 owner disposition. Question/Part/Grade identities belong to E7; AssetId to E6; fragment creation/continuity semantics to Page Flow/E7. Core validates external owner-issued references and graph closure; it must not mint, remap or define those IDs. | **Retain as proposed, but condition Core identity scope on an approved entity register.** |
| C-L2-C — Serialization and schema evolution | Canonical serialization/deserialization of Core-owned envelope and entities; document schema version dispatch; non-destructive behavior at the document boundary | Persistence owns DB schema/transactions. E2–E7/E6 own payload/resource migration and semantic interpretation. Preservation of unknown payload fields must be explicit per owner schema; Core cannot promise safe opaque preservation where a payload owner has not defined it. | **Retain as proposed, split document schema from DB and domain migrations.** |
| C-L2-D — Legacy compatibility and source preservation | Core-side mapping and preservation of document-owned fields/relationships; explicit traceable accept/reject of legacy-derived candidates | Authentic database/backup acquisition, asset restoration and DB migration are shared/external evidence. E6 owns asset restoration; Persistence owns DB migration; E7/content owners own semantic payload interpretation. Full REQ-LEGACY-002 parity is whole-product/later-phase scope, not a Core-only closure artifact. | **Retain as proposed, but define Core's evidence slice and do not require Core to own the whole legacy corpus or parity program.** |
| C-L2-E — Candidate validation and final acceptance | Validate each candidate graph against Core invariants and return a final Core acceptance/rejection result before that candidate is treated as canonical document state | The operation owner constructs the candidate and defines operation semantics. Command & History coordinates command lifecycle/undo; E6 stages resources; Page Flow creates layout candidates; E7 defines semantic mutations; Persistence commits accepted state. Atomicity, rollback and compensation are not Core gate deliverables. | **Retain as proposed, but rewrite route evidence as integration proof and exclude cross-resource transaction ownership.** |

### 38.2 Corrections to §33 wording required for a reliable roadmap

1. **C-L2-A — “all mutation entry points”:** read this as an integration proof that every state-producing path hands its candidate to Core before canonical acceptance. It does not mean Core owns editor/import/restore/duplicate/reorder/delete/reflow dispatch or must directly call every subsystem.
2. **C-L2-B — “stable identity for Core-owned entities”:** cannot be closed until the Core-owned entity register is approved. Page identity is not to be silently treated as settled. External IDs are opaque, owner-issued identifiers; Core checks their reference integrity only.
3. **C-L2-C — unknown data:** replace any blanket promise to preserve every unknown field with an owner-defined policy: preserve opaque content only where the owner contract says it is safe; otherwise reject or quarantine non-destructively with a diagnostic. Core must not reinterpret unknown domain payloads.
4. **C-L2-D — authentic corpus:** the evidence corpus is a program-level acquisition/de-identification dependency. Core is responsible for proving its own field/relationship mapping against the corpus once supplied, not for owning historical DB/asset extraction or all-product legacy parity.
5. **C-L2-E — acceptance vs commit:** acceptance is a Core decision about candidate document validity. Durable commit is Persistence's decision/process. The hand-off must prevent unaccepted candidates from becoming canonical, but transaction atomicity and compensation belong to Persistence/E6/Command & History under their approved contracts.
6. **C-L2-E — operation list:** create/edit/import/restore/duplicate/reorder/delete/reflow are examples of candidate-producing operations, not a Core-owned operation catalogue. Their semantics and candidate construction remain with their respective owners.
7. **L2-20 / release gate:** whole-program release evidence cannot be folded into Core closure. Core supplies its own gate evidence; the program gate assembles evidence from every responsible engine and shared system.

### 38.3 Completeness check against the twenty L2 criteria

- DC-L2-01…07 are represented by envelope/admission and identity/relationship gates, but typed payload and semantic identity proofs remain with domain owners.
- DC-L2-08 and DC-L2-09 are represented only as external Asset/Grade owner contracts plus Core reference-integrity checks; their lifecycle/calculation is not Core scope.
- DC-L2-10 and DC-L2-11 are operation/mapping dependencies. Core validates the resulting graph and collisions according to owner-issued mappings; operation-specific remapping policy remains unapproved.
- DC-L2-12 and DC-L2-13 are represented by document schema compatibility and Core-side legacy mapping, with Persistence/E6/domain-owner evidence separated.
- DC-L2-14 is not a standalone Core gate: snapshot/revision isolation requires a jointly approved interface with Command & History and Persistence.
- DC-L2-15 and DC-L2-17 are external transaction/recovery dependencies; Core's contribution is acceptance of the candidate graph and rejection of invalid references.
- DC-L2-16 is Page Flow-led; Core validates the semantic identity/reference graph after the flow result.
- DC-L2-18 is split: Core rejects dangling references; E7 owns semantic deletion/cascade policy, E6 asset retention, and Command & History undo.
- DC-L2-19 is PDF & Print-owned; Core supplies a known accepted document state/version at an agreed interface.
- DC-L2-20 is a program-level evidence gate, not a Core criterion.

No DC-L2 criterion disappears from the cross-system traceability index. However, the mapping does not imply that all twenty criteria are Core-owned acceptance deliverables.

### 38.4 Minimum Core L2 closure package — normalized owner split

The Core-specific closure evidence can be limited to:

1. Approved Core entity/field ownership register and the exact boundary of document-owned identity.
2. Canonical Document envelope and supported document-schema version policy.
3. Core validator and explicit accept/reject result for document-wide invariants.
4. Proof that candidate routes are integrated with the Core boundary before canonical acceptance; route orchestration evidence is jointly owned with Command & History and the relevant adapters.
5. Uniqueness and graph-closure tests for Core-owned identities and external references, without reimplementing E6/E7 semantics.
6. Deterministic serialization and non-destructive document-level migration evidence for supported document versions.
7. Core-side compatibility mapping for approved legacy fields and relationships, tested against authentic historical samples once available.
8. Separate owner evidence for E1 page-space, E2–E7 typed payloads, E6 assets, Page Flow, Command & History and Persistence. These are dependencies, not Core implementation deliverables.
9. Later authorized execution evidence for the Core tests and integration gates. Authored tests alone do not close the gates.

Cross-resource atomicity, DB/file rollback, asset retention, grade calculations, semantic deletion, pagination and PDF fidelity are explicitly excluded from Core-only closure.

### 38.5 Disposition

- The five C-L2-A…E gates remain a useful **proposed minimum Core decomposition**, after the boundary qualifications above.
- §33.4's twenty-criterion list remains a **cross-system traceability index**, not a Core-owned checklist.
- No criterion or gate is marked complete. No exact Core entity set, interface, unknown-payload policy, migration policy or operation semantics is approved by this audit.
- **L2 remains NOT MET.** L1 remains NOT MET. L3 remains NOT ASSESSABLE AS APPROVED SCOPE.
- This is a documentation-only scope audit. No application code, schema, tests, CI, APK or runtime behavior was changed or executed.

---

## 39. Document lifecycle route-coverage audit — 2026-11-30

**Purpose:** Check whether the Document Core roadmap represents the full document lifecycle as distinct, evidence-backed operation paths. This is a static reconciliation of §§14, 19–24, 29–36 and the current production/test inventory. It is not a claim that every listed operation is implemented, and it does not approve operation contracts.

**Reading rules:**
- **Observed** means a production source path was identified; it does not mean the path is correct, complete or Core-accepted.
- **Partial** means only part of the operation or a nearby path is evidenced.
- **Not evidenced** means no production path was identified in the inspected 19-file Dart source set; it is not a universal claim about uninspected/native/untracked code.
- **Core acceptance: No evidence** means no shared Core validation/acceptance call was found in the traced route.
- Tests listed below are authored source files only. No tests were executed for this audit.

### 39.1 Lifecycle coverage matrix

| Lifecycle operation | Current production trace / roadmap coverage | Semantic owner boundary | Shared Core acceptance evidenced? | Authored test evidence | Gap / status |
|---|---|---|---|---|---|
| Initial document creation | **Observed:** `ExamHomePage._create()` constructs and saves a new `ExamDocument` (§14.1, §29.1). | Core: document envelope/admission; Persistence: row write; editor/home flow: initiation. | **No.** Direct save. | Model round-trip; widget coverage; database CRUD. | **Partial route coverage.** No canonical create/admission boundary or negative acceptance proof. |
| Open/load existing document | **Observed:** `ExamDatabase.all()` reads rows and calls `ExamDocument.fromMap`; home reload/list path (§14.1, §29.1). | Persistence: read; Core: document-level admission after deserialize; UI: open/navigation. | **No post-load validation evidenced.** | Model deserialization and database read/reopen tests. | **Partial.** List/load is traced; a complete single-document open/revision-validation path is not established. |
| Edit document metadata/content | **Observed:** editor local state is rebuilt by `_document()`; `_save()` writes it (§14.1, §29–30). | Domain owner for content semantics; Core for candidate graph/admission; Command & History for command lifecycle; Persistence for save. | **No.** Direct persistence path. | Model/widget/database tests; basic fields round-trip. | **Partial.** No unified candidate acceptance route or complete mutation-to-test trace. |
| Add page | **Observed:** editor page-add path is recorded in §14.2 and page lifecycle inventory. | Editor/E1 initiates; Core validates page membership/identity; Persistence stores. | **No evidence.** | General model multi-page round-trip; no specific acceptance test identified. | Page has no first-class ID in current model; page-add invariants and route-specific test are missing. |
| Delete page | **Observed:** editor page-delete path; removes page and contained elements (§14.2, §19.4). | Page/editor operation; E7 owns question semantics; Core checks graph/reference integrity; Persistence stores. | **No evidence.** | Database row-delete test is not page-delete proof; no page-cascade test identified. | No independent question relocation, grade-owner or asset-reference cascade proof. |
| Replace page(s) | **Observed:** generic PDF import can replace current page set or insert imported pages; embedded-project import replaces active document content (§21.6, §22.6). | Import adapter/editor owns mode; E1 owns page-space; Core validates resulting graph; Persistence saves. | **No evidence.** | PDF export integration does not prove editor import caller; no replace-page acceptance test identified. | Distinguish page replacement from whole-document replace-content; reference and identity collision rules unresolved. |
| Add/edit/delete question or parts | **Observed:** question add/edit/delete and logical grouping in editor; visual segments are rebuilt (§14.2, §21.1–21.5). | E7 owns Question/Part semantics, marks and deletion meaning; Page Flow owns fragmentation; Core validates relationships. | **No evidence.** | Side-label/group/segment serialization tests; question-model PoC is not production. | No first-class production Question/Part/Grade Record; deletion removes grouped visual elements only; no semantic cascade proof. |
| Reorder questions/pages | **Not evidenced as a user operation** in inspected production UI. Current question order is derived from page-array order and Y position; no reorder callback was found (§21.3, §22.7). | E7 owns semantic question order; E1/Page Flow own placement/page sequence as applicable; Core validates identity continuity. | Not applicable to an evidenced operation; no acceptance route found. | No manual reorder test identified. | Do not describe reorder as implemented. Persisted semantic order and page reorder are unresolved capabilities. |
| Change document/header/settings | **Observed:** editor maintains `_sheetSettings`; embedded import replaces settings; document serialization includes settings (§14.1, §19.3, §21.6). | Core owns document-level metadata envelope; E7/product owner defines exam-specific semantics; Persistence stores. | **No evidence.** | Model/settings default and round-trip tests. | Basic persistence exists; field validation, versioning, and mutation acceptance are not established. |
| Add/replace/delete images and other assets | **Partial:** editor/import paths use file paths; backup and embedded-PDF restore write asset files and rewrite paths (§14.5, §19.2–19.3, §22.1). | E6 owns AssetId, bytes, registry and asset lifecycle; Core validates document references; Persistence/coordinator handle durable relations. | **No evidence.** | Asset-registry PoC only; PDF export integration embeds bytes; no production asset lifecycle suite identified. | Production remains path-based; per-operation add/replace/delete/reference-count/retention behavior and failure cleanup are not established. |
| Save | **Observed:** editor `_save()` and home/import/restore callers reach `ExamDatabase.save()`; SQLite uses replace (§14.1, §14.4). | Core accepts candidate; Persistence writes durable row; Command & History coordinates command outcome. | **No.** | `test/exam_database_test.dart` covers SQLite CRUD/reopen/replace. | Persistence test is not Core acceptance or full editor lifecycle proof. |
| Autosave | **Not established as a distinct operation.** The editor has queued/re-entrant save behavior noted in §14.1, but this alone does not prove a timer/background autosave policy. | If present: editor/command coordinator initiates; Core admission; Persistence durability. | No evidence. | No distinct autosave test identified. | Keep autosave **unverified**, not an assumed capability. |
| Legacy import | **Observed:** `LegacyImportService.pickAndImport()` converts legacy records and saves under deterministic legacy document ID (§14.1, §19.1, §22.5). | Legacy adapter maps; Core validates document-owned result; E7 validates question semantics; Persistence stores. | **No.** Direct save. | Synthetic legacy fixture tests and importer-related model tests; fixtures are not authentic production DB samples. | No authentic corpus, full identity mapping, or shared admission route. Re-import replaces same-ID row. |
| Generic PDF import | **Observed:** PDF extraction creates text/background elements; can replace pages or insert after current page (§14.7, §22.6). | PDF import adapter; E1 page geometry; Core validates candidate; Persistence saves. | **No evidence.** | PDF export integration is not generic PDF import caller coverage. | Extracted text is not semantic Question content; replace/insert identity rules and route tests remain open. |
| Embedded editable-PDF project import | **Observed:** restores embedded assets and replaces active editor content/settings under destination document identity (§14.7, §19.3, §21.6, §22.4). | Import adapter; E6 restores bytes; Core validates destination graph; Persistence saves; E7 owns question semantics. | **No.** | PDF export integration tests attachment JSON/asset bytes, not private restore caller/cleanup. | Source element/group IDs are retained while destination Document ID remains; no remapping or failure cleanup proof. This is replace-content, not restore-as-new-record. |
| Backup export | **Observed:** backup service serializes documents and embeds referenced asset bytes (§14.1, §22.3). | Backup workflow coordinates; Core/Persistence provide consistent document snapshot; E6 supplies asset bytes. | Not an acceptance path; no snapshot admission proof. | No specific backup consistency/failure test identified in the cited inventory. | Snapshot consistency, completeness manifest, and destination finalization remain unverified. |
| Backup restore | **Observed:** backup service writes assets, deserializes document and saves same ID; conflict replaces existing row (§14.1, §19.2, §22.3). | Backup workflow; E6 asset staging; Core candidate acceptance; Persistence commit; Command & History restore baseline policy. | **No.** Direct save after file writes. | Database/model tests do not prove restore; no failure-injection/atomic restore test identified. | No explicit conflict choice, atomic promotion/rollback, or cleanup evidence. Restore is not duplicate/copy. |
| Duplicate/copy document or question | **Not evidenced** in inspected production Dart UI/source (§21.4, §22.7). | Operation policy pending; Core validates new graph; E6/E7 issue/remap owned IDs; Persistence stores copy. | No evidence. | No duplicate-specific test identified. | Do not count backup restore or embedded import as duplication. Copy identity/remapping policy remains unresolved. |
| Append/insert imported content | **Partial / distinct:** generic PDF import supports inserting pages after current page (§22.6); embedded-project import replaces current content (§21.6). | Import adapter; E1/Page Flow page placement; Core graph validation; E6/E7 identity owners. | **No evidence.** | No append/insert-specific acceptance test identified. | Page insertion is evidenced; append of semantic questions or merging a whole project is not established. |
| Reflow / redistribute questions / fragments | **Observed, bounded:** editor has question grouping and rebuild/reflow path; current builder emits one segment and regenerates visual element IDs while retaining group key (§14.2, §21.2, §22.2). | Page Flow owns pagination/fragmentation; E7 owns logical question/part continuity; Core validates graph; E1 owns geometry. | **No evidence.** | Layout/widget tests and question PoC are not complete cross-page identity/continuity proof. | Current grouping convention is partial; cross-page fragments, stable semantic order and multi-segment lifecycle are not established. |
| Delete whole document | **API only:** `ExamDatabase.delete(id)` exists, but no caller was found in inspected `lib/` source (§14.1, §14.4). | Product/UI operation; Core/reference integrity; E6 retention; Persistence row deletion; Command & History undo policy. | No evidence. | Database CRUD test calls delete; it does not prove a user-facing document deletion workflow or cross-resource cascade. | No production caller, confirmation/undo/asset-retention policy or full deletion test evidenced. |
| Undo/redo | **Not evidenced as a production command path** in the inspected source inventory. FR-07/09/10 describe roadmap failure scenarios, not proof of an implemented history subsystem (§35–36). | Command & History owns command lifecycle; Core validates candidate; Persistence commits; E6 coordinates resources. | No evidence. | No integrated undo/redo test identified. | Keep as dependency/future requirement, not implemented lifecycle behavior. |
| PDF preview/export/print | **Export observed:** PDF export service captures/renders and attaches editable project payload (§14.8, §22.4); preview/print hand-off not established by this route inventory. | PDF & Print owns preview/render/export/print; Core supplies accepted snapshot; E6 supplies readable assets. | No Core acceptance hand-off evidenced for output snapshot. | `test/exam_pdf_export_integration_test.dart` tests export payload/output structure; no execution result. | Export source/test exists; print execution, preview parity and semantic PDF fidelity are not proven. Export is not backup. |

### 39.2 Cross-cutting findings — missing routes and conflated operations

1. **The lifecycle is not yet represented as one end-to-end route graph.** Existing sections contain the source findings, ownership tables, criteria and failure scenarios, but no single operation-by-operation matrix connecting trigger → candidate construction → Core acceptance → Persistence/E6 effects → completion/recovery → authored test → executed evidence. This section supplies that navigation view, not the missing implementation.
2. **Three import/restore modes must remain distinct:** legacy/PDF import into a document, embedded-PDF replace-content under destination identity, and backup restore/upsert under source identity. None is equivalent to duplicate.
3. **Page insertion is evidenced; semantic append is not.** Generic PDF page insertion must not be generalized into support for appending questions or merging document graphs.
4. **Save is evidenced; autosave is not.** Queued saves do not prove an autonomous autosave policy.
5. **Deletion has multiple layers:** question-group visual deletion and page deletion are observed; whole-document database deletion exists only as an uncalled API; asset logical deletion/purge belongs to E6 and is not demonstrated by these editor paths.
6. **Reorder, duplicate, undo/redo, and print hand-off remain unproven production operations** in the inspected source scope. Their appearance in proposals or failure/recovery matrices does not upgrade their evidence status.
7. **Reflow is present but semantically incomplete:** current grouping/segment metadata and one-segment builder do not prove stable cross-page logical-question/part continuity.
8. **Tests are operation-incomplete and unexecuted.** Model round-trip, SQLite CRUD, synthetic legacy fixtures and PDF export tests cover isolated slices; they do not prove the integrated lifecycle or Core acceptance.
9. **No production mutation route in the inspected set demonstrates a shared Core acceptance boundary.** This is consistent with the earlier source scan and remains the central L1/L2 gap.

### 39.3 Coverage disposition and next evidence

- The **inventory coverage** is now explicit for the operation categories above; it is not implementation coverage.
- Observed production routes: create, list/load/deserialization, editor mutation/save, page add/delete/replace, question add/edit/delete, header/settings update, path-based asset use/import/restore, legacy import, generic PDF import/insert, embedded-project replace-content, backup export/restore, question reflow, and PDF export.
- Not evidenced as production operations in the inspected source set: autonomous autosave, manual question/page reorder, question/document duplicate, whole-document deletion caller, undo/redo, and print hand-off.
- Partially evidenced: single-document open, asset add/replace/delete lifecycle, semantic append, cross-page reflow/fragmentation, PDF preview, and complete recovery/cleanup.
- The next evidence needed is exact per-route call-site and test linkage only where a material path remains ambiguous; no implementation or test execution is authorized by this audit.
- **Disposition remains OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** No requirement, operation contract, ownership change, gate or implementation sequence is approved.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK, runtime behavior or device state was changed or executed.


## 40. Failure & Recovery Matrix ↔ production lifecycle route reconciliation — 2026-11-30

**Purpose:** Determine whether FR-01…FR-23 each has a specifically identified production lifecycle route, or is currently a cross-system risk scenario without a demonstrated production trigger. This reconciles §35–36 with the operation inventory in §39. It is a static source/documentation audit, not runtime verification.

**Interpretation rules**
- A route is **observed** only where §39 identifies a production source path in the inspected 19-file Dart source set.
- **Partial** means a related path exists but the precise operation, resource boundary, or recovery transition is not demonstrated.
- **No production route evidenced** means the FR remains a valid architectural failure scenario, but no corresponding operation path was identified in the inspected source set. It must not be described as an implemented feature.
- A generic save/import/export call is not enough to prove that its candidate passes through Core, that its cross-resource commit is atomic, or that recovery is implemented.
- FR coverage is not test coverage. Authored tests are not executed evidence; no tests, CI, APK, device or output checks were run.

### 40.1 FR-to-route traceability matrix

| FR | Production route that can trigger the failure | Route status in §39 | Failure/recovery linkage result |
|---|---|---|---|
| FR-01 — asset staging before Core acceptance | Path-based asset use/import; backup and embedded-PDF asset restoration | **Partial** | Asset bytes can be introduced by observed routes, but production AssetId staging, operation journal and pre-Core cleanup are not evidenced. The FR is linked to real asset-ingress routes only at a broad level. |
| FR-02 — during Core validation | Create, edit, page/question mutation, settings update, import and reflow candidates | **Observed routes; no Core gate evidenced** | Many candidate-producing routes exist, but none in the inspected inventory demonstrates the shared Core validation/acceptance step. FR-02 maps to multiple production mutation routes, while its recovery boundary remains architectural rather than implemented. |
| FR-03 — Core accepted before durable save | Create/edit/save, page/question/settings mutation and import callers reaching Persistence | **Observed routes; acceptance stage not evidenced** | Save paths exist, but the production route does not demonstrate a prior durable Core acceptance result. This is a required future boundary, not an observed interruption point in the current implementation. |
| FR-04 — database commit or lost commit response | ExamDatabase.save() and SQLite replace/write paths | **Observed** | The database write is real; operation-ID outcome resolution, durable commit lookup and safe retry after an unknown response are not evidenced. |
| FR-05 — document save before asset relations finalize | Asset-bearing document save, legacy/PDF import, embedded-project import and backup restore | **Partial** | These routes can save documents involving file paths/assets, but normalized E6 relations and a cross-resource finalization boundary are not evidenced. Current path-based storage must not be mistaken for FR-05's proposed AssetId relation protocol. |
| FR-06 — durable resources before Core publication | Any accepted document read/publish path; PDF export consuming a document snapshot | **No complete publication route evidenced** | Save and export exist, but a revision-pinned Core publication barrier after document and asset verification is not established. The risk is architectural and cross-cutting. |
| FR-07 — publication before history recording | Editor mutation/save routes | **Observed mutation; history route absent** | The document can be saved, but no production Command & History recording route is evidenced. FR-07 is not evidence that undo/history exists; it identifies a missing integration boundary. |
| FR-08 — history recorded before success response | Editor save/import/restore callers and their completion responses | **Partial** | Callers and save paths exist, but durable command identity and idempotent outcome lookup after a lost response do not. The history-first interruption point has no demonstrated production history subsystem. |
| FR-09 — undo/redo before durable commit | No identified production undo/redo caller | **No production route evidenced** | Keep as a future Command & History failure scenario. Do not map it to ordinary edit/save as though undo/redo were implemented. |
| FR-10 — undo/redo committed before asset/history reconciliation | No identified production undo/redo caller; asset deletion/retention is separately partial | **No production undo/redo route evidenced** | Asset retention concerns are relevant, but the composite undo-plus-asset/history transition has no production route. |
| FR-11 — backup snapshot capture | Backup export serializes documents and embeds referenced asset bytes | **Observed** | A real backup-export route exists. Consistent pinned revision, quiescent asset set, manifest/hash verification and interrupted-package handling remain unverified. |
| FR-12 — restore staging/validation | Backup restore; embedded editable-PDF project import has a distinct asset-restore path | **Observed, recovery incomplete** | Both routes can reconstruct data, but backup restore is same-ID upsert and embedded-PDF import is replace-content. Neither demonstrates isolated staging, complete candidate validation or safe discard on failure. |
| FR-13 — restore promotion/commit | Backup restore writes assets then saves the document; embedded-project import restores assets and replaces content | **Observed, cross-resource promotion incomplete** | These are concrete routes exposed to partial promotion. The current source audit records sequential writes/direct save, not a recoverable cross-store promotion journal or proven rollback. |
| FR-14 — restore before history/baseline finalization | Backup restore and embedded-project replace-content | **Observed restore/import routes; history route absent** | Restore/replace-content can change the active document baseline, but no production history-boundary policy or stale-history protection is evidenced. Product-owner semantics remain open. |
| FR-15 — recovery crashes or runs twice | No unified recovery worker/state-reconciliation route identified | **No complete recovery route evidenced** | The matrix's central idempotent-recovery scenario is not connected to a production coordinator/journal implementation. Individual restore/write paths do not establish restartable recovery. |
| FR-16 — logical asset deletion / move to Deleted | Editor asset replacement/deletion-related paths and any path-based cleanup | **Partial** | Asset add/replace/delete lifecycle is only partially evidenced; no production logical-delete state transition, Deleted namespace reconciliation or reference-safe recovery is established. |
| FR-17 — permanent asset purge after retention | No complete production asset-retention/purge route identified | **No production purge route evidenced** | This is an E6 lifecycle risk without a demonstrated purge scheduler/caller, retention gate or reference/in-flight guard in the inspected source set. |
| FR-18 — external permission revoked/provider unavailable | Asset access/import, backup destination, PDF export destination and external file-provider operations | **Partial / route-dependent** | External-file operations exist or are implicated, but provider revocation, permission persistence, unavailable-source handling and non-silent failure behavior are not traced end-to-end. |
| FR-19 — database/document/schema migration | SQLite database migration; document deserialization and legacy import | **Partial** | Database v1→v2 migration is a separate observed storage concern. A version-dispatched document JSON migration chain, authentic historical corpus validation and coordinated asset/reference migration are not evidenced. |
| FR-20 — concurrent document/asset operations | Editor saves, asset-bearing imports/restores and backup/export reads | **Observed routes; concurrency controls unverified** | These routes can overlap in principle, but no explicit production concurrency/CAS protocol, stale-write rejection, pinned cross-resource snapshot or race-recovery route is evidenced. |
| FR-21 — PDF/export interrupted | PDF export service and its destination/output path | **Observed export route** | Export is real, but pinned accepted snapshot, asset-read integrity, partial-output cleanup and reliable destination-finalization behavior are not proven. Export must remain distinct from backup. |
| FR-22 — backup package/destination finalization interrupted | Backup export and external destination write | **Observed backup route; finalization partial/unverified** | Package creation is present, but atomic destination finalization, preservation of the last known-good backup and incomplete-package identification are not evidenced. |
| FR-23 — cleanup/rollback after failed restore or compensation | Backup restore and embedded-project replace-content cleanup paths | **Observed initiating routes; rollback incomplete** | These routes can require rollback, but a journaled rollback-of-rollback, preservation of both generations and a RECOVERY_BLOCKED path are not evidenced. |

### 40.2 Findings — where FR risks are not yet attached to a production route

The reconciliation yields four distinct classes:

1. **Directly attached to observed production operations, but recovery unproven:** FR-04 (database save), FR-11 (backup export), FR-12/13 (restore/import), FR-21 (PDF export). Their initiating routes exist; the specified recovery protocol does not.
2. **Attached to observed mutation routes, but the assumed Core/history boundary is absent:** FR-02/03/06/07/08. These describe interruption points around candidate validation, acceptance, publication and history, but current source paths do not demonstrate those stages as a single production pipeline.
3. **Attached only partially to existing asset/provider/migration behavior:** FR-01/05/16/18/19/20/22/23. A neighboring route exists, but the precise managed-asset, external-permission, migration, concurrency, finalization or rollback operation is not established.
4. **Not attached to a demonstrated production operation:** FR-09/10 (undo/redo) and FR-15 (unified recovery execution); FR-17 (permanent asset purge) also lacks a demonstrated production caller/worker. These remain roadmap failure scenarios, not implemented features.

### 40.3 Lifecycle gaps not to be hidden by the FR mapping

- **Whole-document deletion:** §39 identifies only an uncalled ExamDatabase.delete(id) API. FR-16/17 concern E6 asset lifecycle and must not be used as proof that a user-facing document-delete workflow, confirmation, undo or cross-resource cascade exists.
- **Question/page deletion:** observed visual/group/page deletion does not establish semantic Question/Part/Grade deletion, asset-reference cascade, or recoverable deletion. Those need their own route-level trace when the production semantics are inspected.
- **Duplicate/copy and semantic append:** no production route is evidenced. Backup restore, PDF page insertion and embedded-project replace-content are not substitutes for document/question duplication or semantic merge.
- **Reorder and reflow:** current reflow is bounded and question-centric. FR-20 may describe concurrency around it, but does not prove stable semantic ordering, fragment identity or a production reorder route.
- **Autosave:** queued/re-entrant saves do not establish an autonomous autosave trigger. No separate autosave failure route should be claimed.
- **Open/load and recovery:** list/load/deserialization is observed, but post-load Core admission, revision verification, damaged-record quarantine and recovery selection are not demonstrated.
- **Export versus backup:** FR-21 concerns a user-facing PDF deliverable; FR-11/22 concern a consistent restorable backup package. Their success, cleanup and recovery rules must remain separate.

### 40.4 Coverage disposition and next evidence

- FR-01…FR-23 are now individually classified against the §39 lifecycle inventory; none is silently treated as proof of an implemented recovery mechanism.
- The highest-confidence production trigger mappings are save/database commit, backup export, backup restore, embedded-project replacement and PDF export.
- The largest unrepresented production capabilities are undo/redo, unified recovery execution, permanent asset purge, whole-document deletion workflow, autonomous autosave, duplicate/copy, and semantic append/reorder.
- The central architectural gap remains unchanged: no inspected production mutation route demonstrates a common Document Core accept/reject boundary before durable persistence.
- The next useful audit artifact is a **route-specific recovery coverage index** for the observed routes only: trigger/call site → candidate/source data → durable writes/resources → possible interruption point → current fallback/cleanup → missing recovery evidence. It must not invent routes for features marked not evidenced.
- **Disposition remains OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** This reconciliation does not approve a new FR, contract, coordinator, state enum, recovery algorithm, ownership change or implementation sequence.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK, runtime behavior or device state was changed or executed.


## 41. Owner decision — limit audit depth and close failure/recovery mapping at roadmap level — 2026-11-30

**Decision: APPROVED.** The owner accepts the current FR-01…FR-23 to lifecycle-route reconciliation as sufficient for the present roadmap stage. Failure & Recovery mapping is considered complete at the **functional/architectural map level**, with the identified gaps retained as findings. It is not necessary to produce the previously suggested route-by-route recovery coverage index in this phase.

**Depth boundary from this point:**
- Record major lifecycle routes, principal failure/recovery risks and material coverage gaps.
- Do not continue tracing every failure point into call sites or designing detailed recovery mechanisms unless needed to establish a missing capability or resolve a material ambiguity in the map.
- Do not turn findings into implementation contracts, algorithms, coordinators, state machines or code changes.
- Preserve unresolved items as explicit gaps; do not imply they are implemented or verified.

**Next step:** perform a concise final completeness review of Document Core's three levels, checking that each level has a clear scope and that the map covers the essential lifecycle responsibilities. Keep the review at map level and record its outcome before considering transition to another engine.

**Status:** failure/recovery mapping closed for this phase; Document Core itself remains open pending the concise three-level completeness review. Documentation only; no code, tests, CI or runtime work.


## 42. Final concise review — completeness and separation of the three Document Core levels — 2026-11-30

**Review scope:** final map-level check of level separation, scope ownership, lifecycle coverage and material closure blockers. This is not a new source-code trace, contract approval or implementation review.

### 42.1 Three-level separation result

| Level | Intended boundary | Review result | Current disposition |
|---|---|---|---|
| **L1 — Minimum Integrated Foundation** | Minimum canonical document authority: envelope/version, identity baseline, one accept/reject boundary, minimum invariants, deterministic serialization and Persistence hand-off | **Clearly distinguished.** It establishes the minimum safe canonical workflow and does not claim complete E1–E7 semantic coverage. Its criteria still mix proposed Core requirements with approved compatibility obligations and external integration proof; that classification must remain visible. | **NOT MET** |
| **L2 — Complete Foundational Core** | Full approved release-scope document graph and lifecycle: stable semantic identity/relationships, typed-owner integration, schema/legacy compatibility and candidate acceptance across lifecycle operations | **Clearly distinguished from L1.** The crosswalk and C-L2-A…E boundary review prevent the twenty broad criteria from being mistaken for twenty Core-owned deliverables. Several items are split dependencies or still provisional, not settled Core scope. | **NOT MET** |
| **L3 — Production Maturity and Future Readiness** | Additional measurable robustness, diagnostics, scale and evolution maturity after L1/L2 scope is accepted | **Clearly separated as optional/future maturity.** The domains and tests remain proposals; no mandatory L3 release scope or measurable budget has owner approval. | **NOT ASSESSABLE AS APPROVED SCOPE** |

### 42.2 Cross-level and lifecycle completeness

- The cumulative relationship is clear: L2 includes applicable L1 guarantees; L3 hardens the accepted L1/L2 baseline and cannot introduce unapproved product features.
- The main lifecycle categories are represented in §39, including create/read/edit/save, import/restore, page and question operations, reflow, export, deletion, duplication/reorder and history. The matrix distinguishes observed, partial and not-evidenced production routes; it does not falsely mark absent routes as implemented.
- Shared-system ownership is sufficiently separated at roadmap level: Core owns canonical document admission and document-wide integrity; E1–E7 and Command & History, Persistence, Page Flow, PDF & Print own their respective domain and operational responsibilities. Cross-resource atomicity, asset lifecycle, grading semantics, pagination and rendering are not assigned to Core.
- Failure/recovery risks are mapped to lifecycle routes at the accepted roadmap depth in §§35–41. Known gaps remain explicit.

### 42.3 Material blockers retained — no deeper tracing in this phase

1. **Approved Core scope is not yet a single closed baseline.** The entity/field ownership register and exact Core-owned identity set remain unresolved in places (notably Page identity and the boundary with E1/E7-owned identities).
2. **Requirement authority is mixed.** Some criteria derive from approved owner requirements, while others remain proposed technical candidates or external dependencies. The crosswalks classify this correctly, but the proposed items must not be promoted by repetition.
3. **Evidence closure is outstanding.** L1/L2 source-to-test mapping and executed acceptance evidence are incomplete; authentic historical samples needed for approved legacy compatibility are unavailable in the current evidence set.
4. **External contracts remain dependencies.** E1 page-space, E2–E5 typed payloads, E6 AssetId lifecycle, E7 Question/Part/Grade semantics, Command & History, Persistence, Page Flow and PDF & Print must provide their own approved boundaries/evidence. These are not reasons to expand Core ownership.

### 42.4 Final disposition

**The three-level map is structurally clear and sufficiently separated for roadmap planning. The three-level audit is not closed, and Document Core is not ready to be marked complete or to transition as a completed system.** The remaining blockers are approval/evidence/owner-boundary gaps, not a reason for another deep exploratory pass at this stage.

Retain the statuses without upgrading them: **L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** The next action should be limited to owner decisions and consolidation of the already identified gaps when authorized; do not continue detailed source tracing now.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK, runtime behavior or device state was changed or executed.


## 43. Four remaining roadmap gaps — bounded owner dispositions — 2026-11-30

**Purpose:** close the four review gaps as roadmap decisions/limitations without reopening source exploration, approving implementation contracts, or claiming unavailable evidence. These dispositions preserve the existing L1/L2/L3 status.

### 43.1 Core entity and ownership boundary — DISPOSITION RECORDED

Use the existing ownership decisions as the roadmap baseline:
- **Document Core:** canonical Document identity; Page identity, membership, independent page order and document-wide integrity. This reflects the already stated Document → Page distinction and the cross-engine ownership matrix (§24).
- **E1:** page geometry, coordinate space and visual interaction; it does not own canonical Page identity or document acceptance.
- **E7:** semantic Question/Part identity, hierarchy, order, marks and numbering meaning.
- **E6:** AssetId, asset records, bytes and asset lifecycle. Core stores references and checks document-level integrity only.
- **E2–E5:** their own typed content identities/payload semantics; Core admits the declared envelopes and checks document-level relationships.
- **Command & History / Persistence / Page Flow / PDF & Print:** retain their previously recorded shared-system responsibilities; none becomes a Core-owned subsystem.

**Boundary:** this closes the high-level ownership ambiguity for the roadmap. It does not freeze ID formats, generation algorithms, uniqueness scopes, migration maps or API/schema contracts; those remain L2 owner-contract details. No owner may infer those details from this summary.

### 43.2 Requirement authority and scope — DISPOSITION RECORDED

Preserve the controlling official v1.2 status register and do not promote proposals by repetition:
- REQ-DATA-001…004: **PROPOSED**.
- REQ-DATA-005: **APPROVED + VERIFY**.
- REQ-DATA-006: **APPROVED — PLANNED**.
- REQ-LEGACY-001, 002 and 004: **APPROVED**.
- REQ-LEGACY-003: **PROPOSED**, not a mandatory gate.

The recovered official wording and Core-contribution level mapping in §27.6 supersede the earlier temporary “source text unavailable” note in §27.1. The legacy requirements are system-wide: their L2 Core contribution does not establish whole-product completion. L3 maturity proposals remain outside approved mandatory scope.

**Boundary:** no new product feature or Core contract is approved by this disposition. Existing proposed REQ-DATA-001…004 and REQ-LEGACY-003 remain proposals until a separate explicit owner approval.

### 43.3 Source/test/acceptance evidence — AUDIT GAP CLOSED; EXECUTION GATE REMAINS OPEN

The audit has identified the evidence categories and the responsible owners sufficiently for the roadmap. The evidence is not yet complete:
- Existing source inspection and authored tests are not executed acceptance evidence.
- No tests, CI, APK or runtime/device verification were run in this phase, consistent with the owner's phase boundary.
- L1/L2 proof remains a later authorized gate: Core admission/invariant evidence, route-to-Core integration proof, serialization/version and save/reopen proof, plus separately owned E1–E7/shared-system integration evidence.
- REQ-LEGACY-001/002/004 require their whole-product legacy parity/traceability evidence; Core alone cannot close them.

**Disposition:** close the roadmap's evidence-classification ambiguity, not the technical evidence obligation. Keep L1/L2 **NOT MET** until the relevant implementation and authorized execution evidence exists. No test is marked passed by this section.

### 43.4 Authentic historical database/backup corpus — COMPATIBILITY CLAIM BOUNDED

No authentic anonymized historical database/backup corpus is established in the current evidence set; existing fixtures are synthetic. Therefore:
- Do not claim broad compatibility with all historical releases, databases or backup formats.
- Compatibility claims are limited to specifically inspected formats and behaviors for which source and fixture evidence is actually available; synthetic fixtures prove only their stated synthetic cases.
- REQ-DATA-005 remains **APPROVED + VERIFY**. Its L2 migration/compatibility proof remains blocked until authentic representative samples are supplied or an explicit, narrower supported-version boundary is approved.
- If authentic samples cannot be obtained, record the exact supported legacy versions/formats and the excluded/unverified versions before making any release compatibility claim. Do not silently treat absence of samples as proof of compatibility.

**Disposition:** close the decision ambiguity by adopting a conservative evidence-bounded compatibility claim. The authentic-corpus evidence gate itself remains open; no historical-data compatibility is newly certified.

### 43.5 Consolidated result

| Original gap | Roadmap disposition | What remains open |
|---|---|---|
| Core entity/owner boundary | **Closed at ownership-map level** | Exact ID scopes and owner contracts |
| Requirement authority | **Closed at classification level** | Separate approval of proposed requirements; whole-product legacy proof |
| Source/test evidence | **Closed as an audit classification** | Implementation and authorized execution evidence; L1/L2 remain NOT MET |
| Authentic legacy corpus | **Closed by conservative scope limitation** | Authentic samples or an explicitly narrowed supported-version claim; REQ-DATA-005 verification |

**Final status remains:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. These four dispositions close the current roadmap ambiguity without claiming Document Core implementation completion. No deeper source tracing is requested by this round.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK, runtime behavior or device state was changed or executed.

---

## 44. Focused re-open of entity ownership — contradiction and boundary audit (2026-11-30)

**Status:** Focused audit findings and recommended normalization; owner confirmation pending. This section reopens only the first gap from §43.1. It does not approve a physical schema, ID format, API, migration algorithm, or implementation.

### 44.1 Material contradictions found

1. **Question-to-page hierarchy is stated inconsistently.** §16.1 visually places Logical Questions beneath Pages, while §§23.1, 24.1 and E7 §15.5 describe a stable document-owned question that may span pages. The former can imply that moving/reflowing a question changes its parent or identity. These statements cannot both define canonical ownership.
2. **Question-to-asset relation uses two meanings without naming the distinction.** E7 §15.4 says E7 owns the question-to-asset relationship; E6's accepted contract and register §9 make E6 authoritative for normalized owner-to-asset reference records, lifecycle and reference tracking. Treating both as owners of the same relation record would create duplicate authority.
3. **Logical Part and Visual Fragment are not consistently separated in the hierarchy.** A semantic Part belongs to a Question; a page-bound Fragment is a layout representation. The current diagram can be read as making both children of Page, although the lifecycle rules elsewhere correctly state that reflow may rebuild fragments without changing semantic ownership.
4. **“Element” is overloaded.** It can mean a semantic content block, a typed domain payload, a page-positioned visual object, or a derived flow fragment. §§2, 8, 23, 24 and E7 §15.5 do not always identify which meaning is intended. A generic Element ID must not become a substitute for Question/Part identity or for E2–E6 domain identity.
5. **Grade Record entity shape is not settled.** E7 owns grading meaning and question/part ownership, but whether a grade is a separately identified record or a typed value embedded in its owner remains a proposal. Core should validate references and invariants without imposing a Grade Record entity prematurely.

### 44.2 Recommended canonical ownership model

| Concept / fact | Single semantic owner | Document Core responsibility | Explicit non-owner |
|---|---|---|---|
| Document identity, document metadata, page collection, Page identity and Page order | Document Core | Own and validate canonical document/page graph | E1 does not own Page identity; Persistence does not own semantic identity |
| Logical Question identity, hierarchy, membership in a document, question order and question content-block sequence | E7 | Validate uniqueness, document membership, graph integrity and accepted-state invariants | A Page or Page Flow fragment does not own a Question |
| Logical Part identity, parent relationship and Part order | E7 | Validate stable references and parent/child integrity | A line, visual fragment or page position does not own a Part |
| Typed payload meaning and domain-specific payload identity | Relevant domain engine E2, E3, E4 or E5 | Admit the declared typed envelope/version and validate cross-document references | Core does not reinterpret or become the domain editor/validator |
| Question content-block identity, sequence and semantic membership | E7 | Validate the block/reference graph at document acceptance | E1 does not own semantic block order; E6 does not own question composition |
| Page-space placement, visual transform and direct manipulation state | E1 | Validate document-level geometry/reference invariants under the approved coordinate contract | E1 does not own Question/Part identity or semantic order |
| Page-bound fragmentation, pagination and reflow mapping | Page Flow, coordinated with E1/E2/E7 | Validate that accepted fragments resolve to their semantic owners and valid pages | Page Flow does not create/own semantic Questions or Parts |
| Asset identity, metadata, bytes, normalized owner-to-asset reference records, reference tracking and lifecycle | E6 | Validate that document content references resolve consistently to E6-owned assets/relations | E7 does not own AssetId or E6's registry/reference record; Core does not maintain a second registry |
| Semantic image/content block within a question, including its order and question membership | E7 | Validate the document graph and reference integrity | E6 does not decide where/how an image participates in question content |
| Grade meaning, grading policy and association to a Question or Part | E7 | Enforce stable owner/reference integrity and accepted-state consistency | Core does not calculate or redefine grading policy |
| Command identity/history, durable transaction, output rendering | Command & History / Persistence / PDF & Print respectively | Accept/reject candidate state and expose accepted canonical state to these owners | None of these systems becomes a second Core authority |

### 44.3 Corrected conceptual graph

The recommended graph is:

```text
Document Core
├── Document
│   ├── Pages (stable Page IDs + independent page order)
│   │   └── Page-bound visual fragments / placements
│   │       └── references to semantic content owners
│   └── E7 Question collection (document-scoped semantic identities + logical order)
│       └── Logical Questions
│           ├── Logical Parts (semantic children)
│           ├── Ordered content blocks (E7 membership/sequence)
│           │   ├── E2–E5 typed payloads where applicable
│           │   └── E6 AssetId references for image/media blocks
│           └── Question/Part grading data (E7-owned meaning)
└── Cross-graph acceptance and reference integrity
```

This is a conceptual ownership graph, not a physical nesting/schema instruction. A Question may be rendered through fragments on one or multiple Pages. A fragment points to its semantic owner; it does not own or redefine that owner. A Page owns its page identity and page order, not the semantic Question merely displayed on it.

### 44.4 Asset relation split — one fact, one owner per layer

The apparent E7/E6 conflict is resolved by distinguishing two layers:

- **E7 semantic content relation:** which question content block references an asset, where it occurs in the ordered question content, and what its question-level role/placement intent is.
- **E6 resource reference relation:** the normalized owner-to-AssetId registry relation used for asset resolution, reference tracking, retention and safe deletion.
- **Document Core integrity:** verifies that the canonical content graph's AssetId references and E6 reference records agree; it does not write a competing asset registry.
- **Persistence:** stores the records under the relevant owners' contracts but does not decide their semantic meaning.

No layer may independently maintain a second, conflicting truth. The exact write/commit protocol remains a coordinated L2 contract dependency, not a decision made by this audit.

### 44.5 Element and fragment vocabulary boundary

Do not use “Element” as a universal owner-bearing entity without qualification. For roadmap discussion, distinguish:
- **Semantic content block:** E7-owned membership/order within a question; may refer to a typed E2–E5 payload or an E6 AssetId.
- **Typed domain payload:** owned and interpreted by its relevant domain engine.
- **Page placement:** E1-owned page-space placement/transform representation.
- **Visual fragment:** Page Flow output/representation linked to a semantic owner and Page; its persistent identity policy remains open only if history or external references depend on it.

The exact identity and persistence of a page placement or visual fragment are not settled here. This audit does settle that neither may replace Question/Part identity.

### 44.6 Remaining boundary decisions and closure test

The following are not required to decide the owner map and must remain explicitly deferred:
- ID generation, global versus document-scoped uniqueness, and concrete field names.
- Physical storage/nesting of Questions and typed payloads.
- Whether Grade data is a standalone record or embedded typed value.
- Whether visual fragment IDs persist across reflow or are regenerated/remapped.
- Transaction coordinator, revision token, and cross-store commit/rollback mechanics.
- Question deletion retention and duplicate/import grade-copy policy.

**Recommended disposition:** correct §16.1's conceptual diagram so Questions are document-scoped and Pages contain only page-bound placements/fragments; explicitly split E7 semantic content membership from E6 normalized asset-reference records; reserve “Element” for a qualified layer rather than a universal semantic identity. The existing high-level owner allocation in §43.1 can then be retained with these clarifications.

**Closure test for this gap:** no entity/fact has two semantic owners; every reference has one authoritative owner; page layout cannot redefine semantic identity; and Core's role is limited to canonical graph acceptance/integrity. **Owner decision (2026-11-30): APPROVED.** The owner explicitly approved the normalized conceptual ownership map, including document-scoped semantic Questions, Page-owned visual representations only, and the E7/E6 split between question-content semantics and asset-reference lifecycle records. The closure test is therefore satisfied at the roadmap/ownership-map level. The deferred technical details listed below remain open for their later owner contracts.

**Change boundary:** documentation-only audit. No application code, schema, tests, CI, APK, runtime behavior or implementation contract was changed or executed.

---

## 45. Focused audit of requirement authority and approval provenance (2026-11-30)

**Purpose:** Reopen the second roadmap gap beyond a status-only classification. Determine which source controls each requirement, whether later approvals supersede the baseline, and whether approval provenance is sufficiently explicit to prevent accidental promotion or downgrade. This is an authority audit, not an approval of new product scope.

### 45.1 Source recovery and repository-version reconciliation

The controlling baseline for the ten REQ-DATA / REQ-LEGACY identifiers is:

- **Source:** `REQUIREMENTS_SPEC_v1.2.md`, title “وثيقة المتطلبات الرسمية”.
- **Source repository:** `Xhdkxnnd/exam-editor-pro` — historical/read-only reference only.
- **Exact source commit:** `c19c812240860829660ee26c32b1469bb970260c`.
- **Exact file blob SHA:** `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- **Controlling sections:** §2 (status definitions), §4 (REQ-DATA-001…006), §11 (REQ-LEGACY-001…004), §§17–19 (change control, approval state and separation from implementation), §20 (version history).
- **Source URL:** https://github.com/Xhdkxnnd/exam-editor-pro/blob/c19c812240860829660ee26c32b1469bb970260c/REQUIREMENTS_SPEC_v1.2.md

The v1.2 header identifies the document as “1.2 – معتمد نهائيًا” and “معتمدة نهائيًا – تحديث 1.2”. §18.1 states that v1.2 is finally approved and records three explicit user approvals incorporated into that release. Crucially, §2 defines requirement-level status separately: `[APPROVED]` means a user-approved decision; `[PROPOSED]` means an engineering proposal requiring approval; `[VERIFY]` requires evidence; and `[PLANNED]` denotes an approved requirement scheduled for later implementation.

**Repository divergence found:** the active build repository branch contains `docs/requirements/REQUIREMENTS_SPEC.md` at v1.1 (blob SHA `20bf11a6977187366d823523805e35c9335df4b4`). The active branch does not contain a v1.2 copy at either `docs/requirements/REQUIREMENTS_SPEC_v1.2.md` or the repository root. Therefore:
- The in-repository v1.1 file is an earlier snapshot, not the controlling source for the current ten-ID status matrix.
- v1.2 remains externally referenced from the historical repository, which must remain read-only.
- The exact v1.2 commit/blob pointer above is sufficient to identify the source for this audit; no change to the historical repository is requested.
- The v1.1 citation in §31.1 was stale and has been corrected to the exact v1.2 source.

The commit timestamp of the containing repository commit must not be treated as the approval date of the requirements document; the source file itself declares final approval but does not provide a separate per-requirement approval timestamp ledger.

### 45.2 Requirement-by-requirement authority matrix

| Requirement | v1.2 source location | Explicit status | Authority interpretation | Current disposition |
|---|---|---|---|---|
| REQ-DATA-001 | §4 | PROPOSED | The unified canonical document model is a proposal; inclusion in the finally approved v1.2 document does not approve this row. | Remains proposed; no later explicit promotion found in the reviewed branch/decision history. |
| REQ-DATA-002 | §4 | PROPOSED | The full Document/Page/Question/Element/Asset/Style/Template/Font entity and relationship proposal is not approved as a whole. Scoped E6/E7 approvals do not promote the complete universal entity graph. | Remains proposed; no later explicit promotion found. |
| REQ-DATA-003 | §4 | PROPOSED | The general stable-identity requirement is proposed. Later E7 approval of Question/Part identity and the owner-approved Core ownership map approve narrower behaviors, not the entire DATA-003 requirement for all listed entities. | Remains proposed; scoped identity decisions remain binding within their own boundaries. |
| REQ-DATA-004 | §4 | PROPOSED | The broad persisted-formatting requirement is proposed. Approval of specific E2–E5 or E7 behaviors does not approve the entire cross-engine formatting persistence requirement. | Remains proposed; no later explicit promotion found. |
| REQ-DATA-005 | §4 | APPROVED + VERIFY | The preservation/compatibility obligation is approved; verification against actual schemas and supported historical data remains required. VERIFY is not a downgrade of approval. | Approved; evidence/verification gate remains open. |
| REQ-DATA-006 | §4 | APPROVED — PLANNED | Grade persistence, stable question association through reorder and reliable totals are approved; PLANNED is a scheduling/execution state, not a proposal. | Approved; later E7 grading decisions add scoped product detail without changing this requirement's approval state. |
| REQ-LEGACY-001 | §11 | APPROVED | Preserve all old-application functions. This is a whole-product obligation, not a Core-only deliverable. | Approved; full parity proof remains cross-engine and open. |
| REQ-LEGACY-002 | §11 | APPROVED | Build the function → implementation → responsible file → proof test → compatibility-status traceability matrix. | Approved; full whole-product matrix remains incomplete. |
| REQ-LEGACY-003 | §11 | PROPOSED | Gradual old-data migration with original-copy preservation is proposed, not mandatory scope. The approved DATA-005 compatibility requirement does not automatically approve this particular gradual migration mechanism. | Remains proposed; no later explicit promotion found. |
| REQ-LEGACY-004 | §11 | APPROVED | No release may drop an existing function without explicit approval. This is a continuing non-regression/change-control obligation. | Approved; evidence remains cross-engine. |

### 45.3 Later owner approvals — exact scope, no implicit promotion

The audit found later explicit owner approvals that must be preserved, but their scope must not be enlarged:

1. **E6 — §9.11.9:** owner approval on 2026-11-30 of the E6 L1/L2/L3 allocation and three binding safeguards. This controls the E6 asset capability and safeguards; it does not approve the full DATA-002 entity list or DATA-003 general identity requirement.
2. **E7 — §13:** owner approval on 2026-11-30 of question-library/composition behavior, Question/Part relationships, multiple/interleaved images, optional integer-only grading, totals and numbering. This is an explicit product-requirements approval. It supplies binding E7 scope and supports parts of DATA-003/DATA-006, but does not promote DATA-001…004 wholesale or approve a concrete universal Core schema.
3. **Document Core ownership map — register §51:** owner approval on 2026-11-30 is limited to the conceptual owner boundaries. It does not approve the proposed requirement IDs, physical schema, identity format or implementation contract.
4. **E5 authority rule — register §8.0:** the “latest explicitly owner-approved” conflict rule is explicitly scoped to E5 material. It cannot be silently generalized as an already-approved project-wide requirements authority rule.

Prior-conversation approval review found no explicit user decision after v1.2 that promotes REQ-DATA-001…004 or REQ-LEGACY-003. Procedural permission to continue an audit (for example, “دربك أخضر”) is not approval of a requirement ID. This finding preserves the existing statuses; it does not claim that all possible historical records outside the inspected sources have been exhaustively searched.

### 45.4 Material authority and provenance defects

1. **No project-wide conflict/precedence rule is recorded.** The register contains a detailed E5-only precedence rule, but no equivalent general rule defining how the official requirements specification, later user decisions, engine-specific approvals and audit classifications interact across the whole project.
2. **The audit register's role is easy to overstate.** It is the controlling audit record, but it is not automatically a product-approval authority. A status copied into the register, a technical crosswalk, or a proposed criterion cannot change an approved requirement state without an explicit owner decision.
3. **The working-document §3.2 rule was too broad.** It implied that a register entry could supersede a requirements-file status without requiring the register entry to carry explicit owner approval provenance. It has been corrected: supersession requires an explicit owner decision, exact scope, date and source/provenance.
4. **The v1.1/v1.2 source split was not consistently represented.** The current build repository has a v1.1 copy, while the recovered v1.2 controlling source is in the read-only historical repository. §31.1 was corrected to point to the exact v1.2 commit/blob. A future repository-governance decision may choose whether to add a read-only source snapshot or keep the immutable external pointer; this audit does not choose.
5. **Approval transition records are not normalized.** The source defines status labels and change controls, but the current trace does not provide a consistent per-change ledger with old/new status, exact scope, explicit approver, approval date, source record and supersession pointer for every transition. This is a governance/evidence weakness, not grounds to invent a new approval.

### 45.5 Recommended project-wide authority hierarchy — pending owner approval

The following is a recommendation, not yet an approved project-wide policy:

1. **Latest explicit owner decision with recorded scope** controls only the exact product/architecture requirement it explicitly approves or changes. It supersedes an earlier source only to that extent.
2. **Latest owner-approved version of the official Requirements Specification** is the baseline for requirement IDs and their per-ID states. The document-level “approved final” label does not override a row marked PROPOSED.
3. **Owner-approved engine-specific specifications/contracts** control their own engine/domain scope and may add or refine scoped requirements. They do not automatically promote a broader REQ-DATA or REQ-LEGACY identifier.
4. **The comprehensive seven-engine register** is the controlling audit/traceability record. It records approvals and evidence but may change requirement authority only by pointing to an explicit owner decision and its provenance.
5. **Working documents, technical crosswalks, architecture proposals, issue tickets, code and tests** are analysis, planning or evidence sources. They do not create product approval merely by being present, implemented, tested or repeated.

For every future requirement status change, the approval record should include at least: requirement ID; prior and new status; exact approved/rejected/deferred wording; scope and exclusions; explicit owner approver; decision date; source record or conversation reference; affected engines/levels; and the item(s) superseded. This is a proposed minimum record format, not a frozen schema.

### 45.6 Disposition and closure condition

**Findings supported by source evidence:** the v1.2 status matrix is clear; DATA-001…004 and LEGACY-003 remain proposals; DATA-005/006 and LEGACY-001/002/004 remain approved with their separate VERIFY/PLANNED/evidence qualifications. The E6, E7 and Core approvals are scoped and do not implicitly promote the proposed IDs.

**Gap 2 remains OPEN pending owner approval** of the project-wide authority hierarchy in §45.5 and confirmation of the v1.2 source-control treatment (immutable external pointer versus a read-only snapshot in the new repository). The requirement statuses themselves are not being changed by this audit.

**Document Core remains:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

Documentation-only. No application code, database schema, tests, CI, APK, runtime behavior or historical repository content was changed.

---

## 46. Owner approval — project-wide requirement authority and v1.2 source control — 2026-11-30

**Owner decision: APPROVED.** The owner explicitly approved the project-wide authority hierarchy recommended in §45.5 and selected the immutable external-pointer treatment for `REQUIREMENTS_SPEC_v1.2.md`.

### 46.1 Approved authority hierarchy

1. The latest explicit owner decision with recorded scope controls only the exact product/architecture requirement it explicitly approves or changes. It supersedes earlier authority only within that scope.
2. The latest owner-approved official Requirements Specification is the baseline for requirement IDs and their individual statuses. Document-level final approval does not override a row explicitly marked PROPOSED.
3. Owner-approved engine-specific specifications/contracts control their own domain. They may add or refine scoped requirements but do not automatically promote a broader REQ-DATA or REQ-LEGACY identifier.
4. The seven-engine register is the controlling audit/traceability record, not an independent product-approval authority. A register entry can supersede a requirement status only by recording an explicit owner decision and its scope, date and provenance.
5. Working documents, technical crosswalks, proposals, issue tickets, code and tests are analysis, planning or evidence sources. Their existence, implementation or repetition does not create product approval.

### 46.2 Approved v1.2 source-control treatment

Keep the official v1.2 source as an immutable external reference in the read-only historical repository. The controlling pointer remains:

- Repository: `Xhdkxnnd/exam-editor-pro` (historical/read-only).
- Commit: `c19c812240860829660ee26c32b1469bb970260c`.
- Blob SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- File: `REQUIREMENTS_SPEC_v1.2.md`.

Do not modify the historical repository and do not create a duplicate v1.2 snapshot in the active build repository as part of this decision. The current build repository's v1.1 file remains an earlier snapshot and must not be represented as v1.2.

### 46.3 Status and scope safeguards

The owner approval does not change any individual requirement status. Preserve the v1.2 matrix exactly:

- REQ-DATA-001…004: **PROPOSED**.
- REQ-DATA-005: **APPROVED + VERIFY**.
- REQ-DATA-006: **APPROVED — PLANNED**.
- REQ-LEGACY-001/002/004: **APPROVED**.
- REQ-LEGACY-003: **PROPOSED**.

The approval establishes governance and source precedence only. It does not approve proposed requirements, freeze physical schemas/contracts, authorize implementation, claim verification or close Document Core's L1/L2 evidence gates.

**Gap 2 disposition: CLOSED at the project-wide authority/governance and source-control level.** This does not mean all requirements are approved or implemented. Cross-engine proof obligations and the verification status of approved requirements remain open.

Document Core remains L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

Documentation-only. No application code, schema, tests, CI, APK, runtime behavior or historical repository content was changed.


---

## 47. Focused revalidation of Gap 3 — source, test and acceptance evidence classification (2026-11-30)

**Purpose:** Revalidate whether the evidence-classification ambiguity recorded in §43.3 is genuinely resolved by the existing Core audit artifacts, or whether the roadmap still lacks a necessary evidence category or distinction. This is a documentation-level consistency check. It does not run tests, CI, builds or device checks, and it does not authorize implementation.

### 47.1 Existing evidence map is sufficient for roadmap classification

The existing audit already separates the evidence layers needed to classify Core claims:

| Evidence layer | Existing audit artifact | What it establishes | What it does not establish |
|---|---|---|---|
| Requirement / acceptance definition | §§26–28, 31–38 | Criterion wording, authority qualification, Core ownership versus external dependencies | That a criterion is implemented or passed |
| Production source | §§22, 27–30, 39–40 | Inspected implementation paths, observed/partial/not-evidenced route status, source-level boundaries | Runtime behavior, successful integration, or Core admission where no gate is shown |
| Authored tests | §§29–30 and related test inventories | Test source exists and its authored assertions can be classified | That the test ran, passed, or proves more than its assertions cover |
| Executed / CI evidence | Evidence records where a run, commit, step and result are explicitly identified | A specific test or workflow step ran against the identified revision and produced the recorded result | Current-head success when the run is historical, skipped, incomplete, or tied to different source blobs |
| User / platform acceptance | Device, PDF/print and manual acceptance records where present | Acceptance of the named workflow on the named platform/output | Acceptance of untested workflows, other engines, or other platforms |

This is sufficient to classify the evidence for the roadmap. No additional evidence category is required to resolve the original ambiguity.

### 47.2 Mandatory distinctions confirmed

1. **Specified is not implemented.** A DC-L1/DC-L2 criterion or acceptance statement defines a target; it is not production evidence.
2. **Source-present is not accepted.** A production call path proves only the code path inspected. It does not prove that the path passes through a common Document Core acceptance boundary.
3. **Authored is not executed.** A test file, test name or assertion is not a passing result.
4. **Executed is revision- and step-specific.** A CI result applies only to the recorded commit and the steps actually completed. A skipped Test step is not a pass; an unfinished run has no final test result; a historical pass is not automatically current-head evidence.
5. **Automated pass is not user/device acceptance.** Flutter/model/database/PDF-file tests do not by themselves establish physical Android, manual workflow, printer or visual-output acceptance.
6. **A neighboring system's evidence is not Core evidence.** E1–E7, Persistence, Command & History, Page Flow and PDF & Print retain their own implementation and acceptance responsibilities. Their evidence can satisfy a Core dependency only when the exact interface, revision and integrated route are traced.
7. **Absence is bounded.** “Not evidenced” remains limited to the inspected source/test inventory and must not be restated as proof that a feature can never work or that no code exists outside the inspected scope.

### 47.3 What remains open is proof, not classification

The following are outstanding evidence obligations already identified elsewhere in this working document:

- A production mutation route demonstrably submits its candidate to one canonical Core accept/reject boundary before persistence.
- Core-owned invariants and deterministic rejection behavior are evidenced against the approved scope.
- Serialization/version interpretation and save/reopen behavior are proven for the relevant accepted state.
- Each material lifecycle route is linked to its actual producer, Core admission point, durable effects, recovery behavior and appropriately scoped test evidence.
- Cross-engine/shared-system hand-offs are proven by the respective owners; Core must not claim their implementation or acceptance on their behalf.
- Approved legacy and whole-product obligations retain their own compatibility/parity evidence gates; they are not discharged by Core-only evidence.
- Execution evidence must be recorded only when an authorized run exists, with exact commit, workflow/command, completed step, result and relevant source/test revision. Manual/device/output acceptance must identify the workflow and platform actually checked.

These are not missing evidence *categories*. They are unfulfilled implementation and verification obligations. Under the current phase boundary, they remain deferred; this audit does not initiate them.

### 47.4 Gap 3 disposition

**Finding:** §43.3's classification is substantively sufficient when read together with §§1, 29–30, 39–40 and the evidence-state normalization in the seven-engine register. The weakness was that §43.3 summarized the categories without explicitly pointing to the existing detailed trace artifacts and without spelling out the revision/step boundary for execution claims. This section supplies that navigation and interpretation clarification.

**Disposition: GAP 3 CLOSED at roadmap evidence-classification level.** The closure does not mean that source, test, CI, runtime, device, PDF/print or user-acceptance evidence is complete. L1 and L2 remain **NOT MET**; L3 remains **NOT ASSESSABLE AS APPROVED SCOPE**. No test is newly marked passed, no criterion is newly approved, and no technical gate is waived.

**Change boundary:** documentation only. No application code, schema, test source, CI, APK, runtime behavior or device state was changed or executed.


## 48. Focused revalidation of Gap 4 — historical compatibility boundary and evidence sufficiency (2026-11-30)

**Purpose:** Revalidate whether §43.4 sufficiently bounds the historical compatibility claim, and whether the repository actually identifies supported legacy database/document/backup versions. This is a documentation-only audit. It does not run migrations, tests, CI, builds or restore operations, and does not authorize implementation.

### 48.1 What the current evidence establishes

The inspected evidence supports only the following bounded statements:

- The active production database source declares SQLite database schema version **2**, creates the `exams` table with a `document_json` column, and contains one explicit v1-to-v2 database migration adding the `grade` column (`lib/data/exam_database.dart`). This establishes the currently inspected schema code path; it does not establish that every historical database labelled v1 is compatible or that all intervening released schemas are represented.
- The active `ExamDocument` model defaults its document `schemaVersion` to **1** and serializes document data into `document_json` (`lib/models/exam_document.dart`). The inspected source does not establish a version-dispatch migration chain for document JSON versions, nor a declared matrix of accepted older/newer document versions.
- `test/fixtures/legacy_documents/README.md` explicitly identifies its four fixture shapes as synthetic, source-shaped regression inputs: omitted page dimensions/defaults, custom/fractional geometry, a legacy imported-PDF page, and a two-page imported-PDF representation. Asset paths are placeholders; these fixtures do not contain authentic SQLite databases, verify external asset existence or demonstrate importer reconstruction.
- The current audit inventory identifies a legacy importer and backup/restore paths, but the inspected evidence does not provide a provenance-backed catalogue of historical release versions, database schema revisions, document JSON revisions, or backup package format revisions supported by those paths.

Accordingly, the evidence identifies **one current DB schema version (2), one explicit DB upgrade edge (1→2), one current document schema marker/default (1), and several synthetic model-shaped test cases**. It does not identify a certified historical compatibility range.

### 48.2 Compatibility boundary — what may and may not be claimed

| Area | Evidence-bounded statement | Claim not supported by current evidence |
|---|---|---|
| SQLite database | Current source declares DB version 2 and an explicit v1→v2 `grade`-column upgrade | All historical production DBs, every released v1 variant, or arbitrary older schemas are supported |
| Document JSON | Current model uses document schema marker/default 1; synthetic schema-v1-shaped records exercise selected defaults and round-trips | A complete v0/v1/v2… document migration matrix, forward compatibility, or unknown-field preservation across real historical records |
| Backup package | Current backup/restore source paths exist and are inventoried elsewhere in this audit | Every historical backup revision/container format is readable, restorable or non-destructive |
| Imported PDF/assets | Synthetic fixtures describe placeholder paths and selected page shapes | Historical external files exist, can be reconstructed, or are included in every old backup |
| Historical release coverage | No authentic anonymized corpus or provenance-backed release matrix is established in the inspected evidence | A release-wide or all-history compatibility guarantee |

The phrase “synthetic schema v1 fixture” must not be expanded into “authentic v1 database compatibility.” A model-shaped JSON fixture is not a SQLite database, a backup archive, or proof that the production importer can ingest a user's historical package.

### 48.3 Gap finding and minimum roadmap correction

**Finding:** §43.4 already makes the correct conservative decision: no broad historical compatibility claim; REQ-DATA-005 remains APPROVED + VERIFY; authentic samples or an explicitly narrowed supported-version boundary are required. However, the phrase “specifically inspected formats and behaviors” could be misread as a supported-version list. The inspected artifacts do not currently supply such a list.

Therefore the roadmap must distinguish three separate states:

1. **Observed source format/version:** a marker or migration edge found in current source (DB v2, DB v1→v2, document schema marker/default 1).
2. **Synthetic regression shape:** a generated/source-shaped test input exercising only its documented assertions.
3. **Authentic supported historical format:** a provenance-backed real historical database/backup sample, mapped to an exact source release/schema revision and verified through read/restore/preservation checks.

Only states 1 and 2 are currently evidenced here. State 3 is not established. No supported historical release range or backup-format range may be published from the current evidence.

### 48.4 What can be closed now versus what remains evidence-gated

- **Can be closed at roadmap-decision level:** the rule that compatibility claims must be explicit, version-scoped and evidence-backed; absence of authentic samples must never be treated as compatibility. This is already the conservative disposition in §43.4 and is reaffirmed here.
- **Cannot be closed by documentation inference:** the exact historical release/database/document/backup versions that are genuinely supported. Naming a range requires either authentic representative samples and verification, or an explicit owner-approved narrower support boundary that clearly excludes unverified history.
- **Still required for REQ-DATA-005 verification:** provenance for each accepted sample (originating app release/build where known, DB schema version, document JSON version, backup/container version, and asset/package characteristics); read-only preservation of the original; source-to-target mapping; successful read/restore and data-integrity checks; explicit failure behavior for unknown or malformed versions. These are future evidence requirements, not tests executed in this round.
- **No need to request samples from the owner at this roadmap stage:** the absence and consequence are already explicit. If authentic samples later become available, they can be inventoried without changing this conservative claim boundary. If they remain unavailable, the owner must explicitly approve a narrow release support statement before any such claim is made.

### 48.5 Gap 4 disposition

**Disposition: ROADMAP DECISION CLOSED BY CONSERVATIVE CLAIM LIMITATION; HISTORICAL COMPATIBILITY VERIFICATION REMAINS OPEN.** The audit has found no missing decision principle in §43.4, but it has confirmed that no exact historical supported-version range can currently be named. Current source markers and synthetic fixtures are not certified historical compatibility evidence. REQ-DATA-005 remains **APPROVED + VERIFY**; its L2 authentic-corpus/migration proof remains unverified. Do not mark Document Core L1/L2 closed: L1 remains **NOT MET**, L2 remains **NOT MET**, and L3 remains **NOT ASSESSABLE AS APPROVED SCOPE**.

**Change boundary:** documentation only. No application code, database schema, fixtures, tests, CI, APK, migration, backup/restore, runtime behavior or device state was changed or executed.

## 49. Resume checkpoint — branch re-fetch and functional-audit reconciliation (2026-11-30)

**Checkpoint basis:** active branch `phase-2-engine-map`, head observed before this documentation update: `7783443cfb72cbb8d4ee4c56502791e003bb9c5d`. The working audit was re-fetched at blob `04208f5cafd0210fcf8a9735e28d688606fa793d`; the dedicated functional audit was re-fetched at blob `42a7620659ed382fb25228afbaadb295ca6c090a`; the seven-engine register was re-fetched at blob `2f85a2557288ba89e82ea66f5d234f21c584f5c5`.

### 49.1 Reconciliation performed

- Re-read the three current branch documents and confirmed the latest working-audit point is §48, with the four roadmap dispositions retained and Document Core still open.
- Reconciled the complete tracked production Dart source inventory (19 files) against the lifecycle map in §§39–40. The editor save, new-document creation, legacy import, backup restore, generic PDF import and embedded editable-PDF replace-content paths remain represented. No common production Core acceptance boundary was found; the whole-document database delete API still has no production caller in the inspected `lib/` tree.
- Corrected the dedicated functional audit's stale v1.1 controlling-source statement and added the v1.2 requirement status **REQ-DATA-006 — APPROVED / PLANNED**, in line with the owner-approved authority decision in §46. The functional-audit continuation is recorded in `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` §13.
- The seven-engine register was reviewed as the E1–E7 engine register; this checkpoint does not rename the seven engines as systems or merge the five shared-system audits into that engine list.

### 49.2 Four evidence questions

1. **Code:** generic document serialization and direct Persistence paths exist; no shared Core admission gate is evidenced.
2. **Authored tests:** existing model, SQLite, synthetic fixture and PDF export test sources cover selected slices only; their existence is not execution evidence.
3. **Executed:** no tests, CI, build, APK, migration, restore or device operation was run in this checkpoint.
4. **Unproven:** Core invariants/admission across all lifecycle routes, authentic historical compatibility, and external owner integration/acceptance remain open.

### 49.3 Disposition and boundary

The source reconciliation did not reveal a new material roadmap gap that warrants reopening any of the four bounded dispositions. No requirement status, ownership boundary, physical schema, implementation contract or acceptance gate is changed.

**Document Core remains OPEN:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. Do not advance to Command & History before formal owner acceptance of Document Core closure.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK, migrations, backup/restore operations, runtime behavior or device state was changed or executed.

## 50. Document Core — consolidated closure-readiness review and owner gates (2026-11-30)

**Purpose:** consolidate the already-recorded source, lifecycle, ownership, authority and evidence findings into one closure-readiness view. This is a map-level synthesis under the owner's approved audit-depth boundary (§41), not another deep source trace and not an implementation proposal.

**Review baseline:** branch `phase-2-engine-map`, HEAD `51d4046f294d6e09f1b24e79daf5cc82ecc6c142` before this documentation update. Reconciled artifacts: this working audit through §49 (blob `8f2478935d48584178e2254624b041e96c730064`), the dedicated functional audit through §13 (blob `4f9fd9120fe1bd66657de477e19ef3f39358854a`), and the Seven Engine Functional Audit Register (blob `2f85a2557288ba89e82ea66f5d234f21c584f5c5`).

### 50.1 What is sufficiently resolved at roadmap/map level

| Area | Current disposition | Controlling record | Boundary that remains |
|---|---|---|---|
| Document Core conceptual ownership | **Owner-approved at conceptual map level** | §44 | Exact fields, ID formats/scopes and physical graph representation remain later contracts. |
| Project-wide requirement authority and v1.2 source pointer | **Owner-approved / closed** | §46 | Requirement statuses remain exactly as v1.2; this approval does not promote proposals. |
| Source/test/acceptance evidence classification | **Closed at roadmap classification level** | §47 | Actual implementation, execution and user/platform evidence remain open. |
| Historical compatibility claim boundary | **Closed by conservative limitation** | §48 | Authentic historical compatibility verification remains open; REQ-DATA-005 stays APPROVED + VERIFY. |
| Failure/recovery mapping depth | **Closed at the owner-approved roadmap depth** | §§35–41 | Known failure and recovery gaps remain findings; no detailed recovery design is authorized here. |
| Three-level separation and lifecycle route coverage | **Reviewed and structurally mapped** | §§39–42 | The level outcomes remain NOT MET / NOT MET / NOT ASSESSABLE; structural clarity is not maturity or closure. |

These dispositions are not reopened by this synthesis. Revisit one only if new source evidence, a contradictory owner decision, or a specifically identified material ambiguity appears.

### 50.2 Why Document Core is still not ready for closure

| Level | Current status | Remaining closure blockers (summary) |
|---|---|---|
| **L1 — Minimum Integrated Foundation** | **NOT MET** | No production single Core accept/reject boundary is evidenced; mutation/save paths can bypass it; a central invariant validator and deterministic rejection contract are not evidenced; the production model remains generic/untyped; Page identity and coordinate/version compatibility are not fully contracted; the required Core-boundary positive/negative and save/reopen proof has not been executed. |
| **L2 — Complete Foundational Core** | **NOT MET** | Typed E1–E7 payload and identity contracts are incomplete; E6 AssetId and E7 Question/Part/Grade integration are not present in the inspected production model; semantic order and fragment continuity are not fully contracted; import/restore/duplicate/delete policies and reference remapping remain open; document-version migration and authentic legacy compatibility are unverified; accepted-state, Command & History and Persistence hand-offs lack integrated proof. |
| **L3 — Production Maturity and Future Readiness** | **NOT ASSESSABLE AS APPROVED SCOPE** | No approved mandatory L3 scope or measurable maturity budget exists. Keep L3 proposals separate; do not infer release obligations. |

These are closure blockers, not instructions to implement them in this phase. The current phase boundary continues to prohibit code changes, fixes, test execution, CI, builds, APKs, migrations and runtime/device experiments.

### 50.3 Cross-owner dependencies — keep responsibility separated

| Owner | Required input to the eventual Core closure package | Core boundary |
|---|---|---|
| **E1 — Page & Canvas** | Approved page-space/coordinate and page-geometry contract, including legacy interpretation | Core owns canonical Page identity and document graph integrity; E1 owns geometry and interaction. |
| **E2 — Text** | Versioned typed text payload and owner-side validity contract | Core admits the declared envelope and validates document-level references; it does not own text semantics. |
| **E3 — Mathematics & Matrix** | Versioned typed math/matrix payload contract | Core validates envelope/version and graph references, not mathematical meaning. |
| **E4 — Geometry** | Versioned typed geometry payload contract | Core validates envelope/version and graph references, not construction semantics. |
| **E5 — Chemistry** | Approved E5 payload boundary and integration evidence | Core preserves the declared typed object and validation provenance; it does not become the chemistry validator. |
| **E6 — Assets** | AssetId/reference lifecycle and managed-asset integration evidence | E6 owns IDs, bytes, registry and lifecycle; Core checks document-level reference integrity. |
| **E7 — Exam & Question** | Question/Part/content/grade/numbering semantics and stable owner references | E7 owns semantic meaning; Core checks identity/reference integrity and accepted document-wide consistency. |
| **Command & History** | Candidate mutation, commit/cancel, undo/redo and recovery hand-off | Coordinates mutations; it is not a second Core acceptance authority. |
| **Persistence** | Accepted-state storage, versioned DB/document persistence and recovery hand-off | Stores accepted state; it does not decide semantic validity. |
| **Page Flow** | Cross-engine measurement, pagination, fragment and continuation mapping | Produces layout/fragment results; it does not own semantic Question/Part identity. |
| **PDF & Print** | Accepted-state input, asset resolution and output/print integration evidence | Owns output rendering and print fidelity; it does not become canonical document authority. |

The five shared systems remain a separate audit track; they are not additional engines. This table records dependencies and boundaries, not approval of their detailed contracts or evidence.

### 50.4 Owner decisions/evidence still needed before a final closure recommendation

1. **Scope classification:** preserve the v1.2 statuses exactly. Any L1/L2 criterion that relies on REQ-DATA-001…004 or REQ-LEGACY-003 must remain explicitly proposed/conditional until the owner separately approves, revises or rejects that requirement. The project-wide authority decision in §46 is not such an approval.
2. **Core exit-gate approval:** C-L2-A…E remain a proposed minimum decomposition (§§33, 38). The owner must approve or revise the Core-owned exit-gate boundary before it is treated as the binding L2 checklist. The twenty DC-L2 criteria remain a cross-system traceability index, not twenty Core-owned deliverables.
3. **Identity and compatibility contracts:** the conceptual ownership map is approved, but exact uniqueness scopes/identity representation, page-space compatibility, supported document-version behavior and unknown typed-payload handling remain unapproved or dependent on E1/E2–E7 contracts.
4. **Operation policies where included in approved release scope:** restore conflict; grade behavior on replace/append/import/duplicate; provenance; deletion/retention; manual reorder and semantic Part boundaries; and asset sharing/copy behavior. Do not treat a safe-operation description as approval to add that operation to the product.
5. **REQ-DATA-005 evidence:** either obtain provenance-backed authentic historical database/document/backup samples and verify the supported formats in a separately authorized phase, or obtain an explicit owner-approved narrow compatibility statement that excludes unverified history. Until then, no historical support range is certified.
6. **Later implementation/evidence gate:** after the final roadmap and contracts are approved and implementation is separately authorized, prove the Core admission boundary, route integration, invariants, serialization/version behavior, persistence hand-off and applicable cross-owner integration with authored and executed evidence. No such execution is authorized by this checkpoint.

These are grouped decision/evidence gates, not a request for the owner to approve routine audit steps one by one. A continuation instruction such as “دربك أخضر” authorizes progress within the agreed audit scope; it does not approve requirement IDs, implementation contracts or execution.

### 50.5 Consolidated disposition and recommendation

**Recommendation:** retain Document Core as **OPEN**. The roadmap-level map is now sufficiently consolidated to stop repeating the already-closed governance/source-classification investigations. The remaining work is owner-scope confirmation for the proposed exit-gate boundary and unresolved product policies, followed—only in a separately authorized implementation/verification phase—by the evidence needed to satisfy L1/L2.

Do not transition to Command & History yet. Do not mark the four roadmap dispositions as technical implementation closure. Do not promote proposed requirements, certify historical compatibility, or infer that external engine/shared-system dependencies are implemented.

**Status remains:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. Document Core **OPEN**.

**Change boundary:** documentation-only consolidation. No application code, schema, tests, CI, APK, migrations, backup/restore operations, runtime behavior or device state was changed or executed.


## 51. Owner decision brief issued — pending explicit owner disposition (2026-11-30)

**Purpose:** record the hand-off from the consolidated closure-readiness review (§50) to a concise owner decision artifact. This checkpoint records issuance and traceability only; it does not record or infer an owner decision.

### 51.1 Artifact issued

Created `docs/architecture/PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` on the active branch.

- Commit: `6b62c95b497ce8996acc4be55a4b6d8e58e4213f`
- Verified content blob SHA after re-fetch: `0204d7de2f2114af5352900cb8207b8aa6b8f087`
- The file was re-read after creation; its core checks confirmed the C-L2-A…E decision request, preservation of requirement statuses, explicit non-authorization of implementation/execution, continued Core OPEN status, and no transition to Command & History.
- The brief is a decision aid and does not replace the requirements specification or the controlling audit records.

### 51.2 Decision boundary presented to the owner

The brief asks for a bounded roadmap-scope disposition:

1. Approve, revise or reject C-L2-A…E as the proposed Core-owned L2 exit-gate decomposition.
2. Confirm that the twenty DC-L2 criteria remain a cross-system traceability index, not twenty Core-owned deliverables.
3. Preserve all current v1.2 requirement statuses; any proposed requirement requires its own explicit decision.
4. Keep unresolved technical contracts and operation-specific policies deferred to their responsible owners and approved release scope.

Approval of this boundary would not close L1/L2, approve detailed technical contracts, promote requirements, or authorize implementation or execution.

### 51.3 Current state and continuation rule

- **Owner disposition:** pending; no approval, rejection or revision is inferred from a general continuation instruction.
- **Document Core:** OPEN.
- **Levels:** L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.
- **Next permitted work:** maintain traceability, identify evidence-backed contradictions or omissions, and prepare affected audit records for an explicit owner decision. Do not manufacture a decision or repeatedly reopen resolved roadmap classifications.
- **Transition:** do not begin the Command & History audit until Document Core is formally closed and accepted by the owner.

**Change boundary:** documentation-only checkpoint. No application code, database schema, tests, CI, build, APK, migration, restore, runtime or device action was performed.


## 52. Owner brief consistency correction — preserve approved E6 boundaries (2026-11-30)

**Trigger:** A read-only cross-document consistency check compared the current Document Core owner brief with the active seven-engine register's E6 accepted-contract and closure records (§§9.11.5–9.11.12), and with the Core ownership split in §44.

### 52.1 Finding

The owner brief's deferral list was too broad in describing E6 AssetId, staging, missing-file, retention and restore lifecycle as matters still awaiting approval. The active register already records the E6 architecture/lifecycle principles and E6 L1/L2/L3 allocation as owner-approved at specification level. It also assigns E6 ownership of AssetId, asset metadata/bytes, normalized owner-to-asset reference records and lifecycle, while Document Core validates the document's AssetId references and graph integrity without maintaining a competing asset registry.

The actual remaining E6 deferrals are narrower: concrete ID generation/collision implementation; physical catalog/schema and cross-store transaction boundary; exact storage-root mapping; numerical file limits/allowlists; detailed variant/edit policies and UX; and coordinated Core/Command & History/Persistence acceptance/commit behavior. The E6 specification approval remains distinct from production implementation and execution evidence.

### 52.2 Correction recorded

Updated PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md to:
- state that the existing E6 specification-level approval is a controlling external boundary and is not being re-submitted for approval;
- preserve the approved stable AssetId, import-by-copy, app-managed storage, explicit references, no-silent-cascade, staged integrity/recovery and Deleted/restore/30-day-retention principles;
- clarify that Core validates E6 references and graph integrity but does not own asset bytes/lifecycle or a second registry;
- narrow the deferral list to the concrete E6 implementation parameters and cross-system hand-offs that remain open.

**Updated artifact**
- Commit: `0a7d0907078cda33860e0a5c2ee2a83d02cc2a23`
- Verified content blob SHA after re-fetch: `5f85e0aff4d8d831aad6fd9c2bc5a4e8d50676d0`
- Post-write checks passed: E6 approval preserved; stable AssetId and lifecycle principles explicit; Core non-ownership of registry explicit; exact implementation details still deferred; requirement status matrix retained; no implementation/execution authorization added.

### 52.3 Disposition and boundaries

This is a documentation consistency correction, not a new owner decision, not a change to E6's approved scope, and not a promotion of any requirement. The C-L2-A…E proposal remains pending explicit owner disposition. Document Core remains OPEN: L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE. Do not transition to Command & History.

**Change boundary:** documentation-only. No application code, database schema, tests, CI, build, APK, migration, restore, runtime or device action was performed.

## 53. Grade-source evidence boundary — refreshed handoff reconciliation (2026-11-30)

**Purpose:** Reconcile the refreshed read-only grade-investigation handoff on the repository's `main` branch with the active `phase-2-engine-map` audit records. This is a cross-document evidence-boundary check, not a new grade design or a reopening of previously closed roadmap decisions.

### 53.1 Source and active-branch reconciliation

- Refreshed handoff read from `main`: `docs/grades-investigation-document-core-handoff.md`, blob SHA `e40a6bcd926e6199d6f25c4bfe38261bc58418c2`.
- Its corrected ordinary-create finding agrees with active-branch §21.1: the `!inserted` fallback omits `sideLabelLeft`, but the ordinary `_add('question')` path inserts a placeholder before `_edit()`; loss on the ordinary path is not established by the inspected source. No runtime reproduction or test was performed.
- Its 19-file production inventory and import/restore findings are already represented in active-branch §§21–22. The current production model still has no first-class Question, Part or Grade Record; Page has no independent ID; question grouping uses `questionGroupId ?? id`; and restore/import paths have materially different identity behavior.
- The historical `questionGrades` findings are already traced in §§18.3–18.4 and 42.3: historical source records a positional `List<int?>` serialized as `question_grades`, while the active phase-2 production `lib/` scan found no `questionGrades` symbol. Side-label fields remain raw strings and are not reliable canonical grade records.

### 53.2 Three evidence classes — keep separate

1. **Active phase-2 production source:** no production `questionGrades` field/owner was found in the inspected `lib/` tree; no canonical Question/Part/Grade Record model is evidenced.
2. **Historical Git/source evidence:** a positional `ExamSheetSettings.questionGrades` representation and later score-grid label precedence are identifiable in historical source. This proves that the representation existed in code history, not that every or any particular user database/backup contains it.
3. **Authentic historical user data:** no provenance-backed user database/backup corpus has been verified here. Actual field prevalence, version coverage and safe question-to-grade mapping remain unproven; REQ-DATA-005 remains **APPROVED + VERIFY**, and REQ-DATA-006 remains **APPROVED — PLANNED**.

The register's §39.1 Grade truth row and §39.2 evidence rules were clarified to preserve these distinctions and link back to this audit's §§18.3, 18.4 and 42.3.

### 53.3 Disposition and boundary

- No new owner decision, grade schema, migration rule, data conversion or product policy is inferred.
- No previously closed roadmap gap is reopened. This is a precision correction to the cross-system evidence map.
- The C-L2-A…E owner disposition remains pending. Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- Do not transition to Command & History before formal Document Core closure and owner acceptance.

**Change boundary:** documentation only. No application code, database schema, tests, CI, build, APK, migration, backup/restore, runtime or device action was performed.

## 54. Owner decision brief — section-numbering and cross-reference correction (2026-11-30)

**Trigger:** A focused structural review of the current owner decision brief found duplicate top-level section numbering: two distinct sections were both labeled §5. The decision table's §5 deferral reference was therefore ambiguous.

### 54.1 Correction applied

Updated `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` without changing its decision content:
- Retained §5 for **Existing approved external boundaries — preserve, do not reopen**.
- Renumbered **What can be deferred** from §5 to §6.
- Renumbered the following sections sequentially: Requirements and historical compatibility §7; What this decision does not authorize §8; Current disposition and next gate §9; Controlling audit references §10.
- Corrected the decision table's deferral pointer from §5 to §6.

**Updated artifact**
- Commit: `3c983dd2efcd51ef22a67273be7bfc6b58c97183`
- Verified content blob SHA after re-fetch: `ac08624fa2d4a647c6560ddee7d5e40dfb8657b1`.

### 54.2 Scope and disposition

This is a document-structure and cross-reference correction only. It does not change C-L2-A…E, the twenty-criterion accounting, E6's approved specification boundary, any requirement status, any deferred owner policy, or implementation/execution authorization.

Document Core remains **OPEN**. L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. The C-L2-A…E owner disposition remains pending. Do not transition to Command & History before formal Core closure and owner acceptance.

**Change boundary:** documentation only. No application code, schema, tests, CI, build, APK, migration, backup/restore, runtime or device action was performed.

## 55. Cross-document dependency and active-record alignment — E6/E7 and Core companion artifacts (2026-11-30)

**Purpose:** Reconcile the dedicated Document Core functional summary, the controlling cross-engine register, the owner decision brief and this detailed working ledger. This pass corrects stale dependency phrasing and artifact-status descriptions; it does not reopen approved owner decisions or establish implementation evidence.

### 55.1 Findings and corrections

1. **E6 approval versus Core integration:** The functional audit's external-dependency table previously described the stable AssetId/reference/lifecycle contract as an approval still needed from E6. This was stale. E6's architecture/lifecycle principles and L1/L2/L3 allocation are already owner-approved at specification level. The functional audit now records that approval as settled and identifies only the remaining concrete ID generation/collision, catalog/schema/transaction details and production/Core integration evidence as open.
2. **E7 product approval versus technical contract:** The functional audit now distinguishes owner-approved E7 product requirements from the remaining technical Question/Part identity, typed content/sequence, fragment/continuation and grade/numbering integration contract. The owner brief's deferral bullet was narrowed accordingly; approved product policies are preserved, not requested for re-approval.
3. **Core identity question:** The functional audit's open identity question no longer treats E6 AssetId principles as wholly unresolved. It preserves the approved stable immutable AssetId and owner-to-asset reference boundary, while leaving concrete generation/collision and integration details deferred.
4. **Five shared systems versus seven engines:** The register's shared-system precedence paragraph now says Core must consume/integrate the approved E6 boundary, while the remaining E1 page-space, E7 technical and Command & History hand-off gates remain distinct. No system or engine was merged or renamed.
5. **Active document set:** The register's §14.1 and §14.12 descriptions were corrected. The Core working ledger, functional audit and owner decision brief are active companion records; the comprehensive register controls cross-engine evidence and engine status. The working ledger is not a temporary artifact awaiting deletion.

### 55.2 Updated and re-read artifacts

- `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md`
  - Commit: `f3da776ce0ec7c6949cb3c10b3989f07265b215f`
  - Verified content SHA: `15b4a8b259a2794216972d5d7a2595bba545fa62`
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`
  - Final correction commit: `a8dd3c46b064ede5570aac4669d7a1d1dbd9d518`
  - Verified content SHA: `1bcb3fe9fd40f4a8254c0b66a2a05d8b16854aef`
- `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md`
  - Commit: `abf7ea2346f227f2137636bec59f8525a8d64994`
  - Verified content SHA: `1969b9d416d66a44c90a689557498364bd543696`

All three artifacts were fetched again after their updates. Cross-checks confirmed the E6 specification approval is not described as pending, E7 approved product scope is distinguished from technical implementation, the brief's section numbering remains sequential, and stale temporary-ledger deletion language is absent.

### 55.3 Disposition and boundary

- No E6 or E7 specification-level approval was reopened.
- No new Core technical contract, ID format, schema, grade model, migration rule or product policy was approved.
- No requirement status changed: REQ-DATA-001…004 remain **PROPOSED**; REQ-DATA-005 remains **APPROVED + VERIFY**; REQ-DATA-006 remains **APPROVED — PLANNED**; REQ-LEGACY-001/002/004 remain **APPROVED**; REQ-LEGACY-003 remains **PROPOSED**.
- Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. C-L2-A…E owner disposition remains pending.
- Do not transition to Command & History before formal Document Core closure and owner acceptance.

**Change boundary:** documentation-only. No application code, database schema, tests, CI, build, APK, migration, backup/restore, runtime or device action was performed.


## 56. Document Core evidence traceability register — companion alignment (2026-11-30)

**Purpose:** establish reciprocal navigation between the detailed working ledger, the functional audit, the owner decision brief and the new evidence traceability register. This is a documentation-only alignment; it does not change the owner-decision state or the audit conclusions.

### 56.1 Companion record and cross-references

- `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` — dedicated C-L2-A…E evidence ownership, source/provenance, evidence-state, acceptance-authority and closure-decision register. It is a companion record, not a replacement for this detailed working ledger or the controlling requirements/engine registers.
- `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` §14 — links the evidence register while retaining the production-source inventory, test evidence classification and functional disposition.
- `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` §§10–11 — links the evidence register while retaining C-L2-A…E as a proposed boundary pending explicit owner disposition.
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — remains the controlling cross-engine evidence and engine-status register; the new Core register does not supersede it.

### 56.2 Re-fetch and consistency checks

The following companion artifacts were fetched from the active branch after the cross-reference updates:

| Artifact | Verified blob SHA | Alignment result |
|---|---|---|
| `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` | `c0d5d59bfb6b78cdbb2112258c3993d75b99e008` | §14 points to the evidence register and preserves OPEN / NOT MET / NOT ASSESSABLE outcomes. |
| `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` | `1a7d3fd13f8635c24cbcbe90e8632754db2bf3a2` | §§10–11 point to the evidence register; owner decision remains pending. |
| `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` | `98a2732355230348b077b364223971dca663e9fe` | Contains all five proposed gates, owner/evidence/authority boundaries, unchanged requirement states, and the explicit non-authorization boundary. |

The active branch HEAD before this working-ledger entry was `2bd284f928d9f5cce8fed81c6ad9de1229cbcf5a`. The cross-reference updates are documentation-only and were applied sequentially to avoid concurrent writes to the branch.

### 56.3 Authority and disposition preserved

- C-L2-A…E remain **PROPOSED / PENDING** explicit project-owner disposition; the register does not make them approved.
- REQ-DATA-001…004 remain **PROPOSED**; REQ-DATA-005 remains **APPROVED + VERIFY**; REQ-DATA-006 remains **APPROVED — PLANNED**; REQ-LEGACY-001/002/004 remain **APPROVED**; REQ-LEGACY-003 remains **PROPOSED**.
- E6 specification-level approval and E7 product-level approval remain preserved; remaining implementation and integration evidence is separate.
- DC-L2-01…20 remain a cross-system traceability index, not twenty Core-owned deliverables.
- Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- No transition to Command & History is permitted before formal Core closure and owner acceptance.

### 56.4 Change boundary

This entry and the reciprocal links are documentation-only. No application code, database schema, tests, CI, build, APK, migration, backup/restore, runtime behavior, device state, requirement status, technical contract or product policy was changed or executed.


## 57. v1.2 requirement authority crosswalk and working-ledger status correction (2026-11-30)

**Purpose:** record the direct comparison between the active C-L2-A…E evidence matrix and the exact status labels/text in the owner-approved v1.2 requirements source. Also correct the stale introductory lifecycle description of this working ledger. This is documentation-only; it does not change requirement authority or approve the proposed Core gates.

### 57.1 Controlling v1.2 source re-check

Read-only source checked: `Xhdkxnnd/exam-editor-pro/REQUIREMENTS_SPEC_v1.2.md`, commit `c19c812240860829660ee26c32b1469bb970260c`, sections 4 and 11. The source labels are:

- REQ-DATA-001…004 — **PROPOSED**.
- REQ-DATA-005 — **APPROVED + VERIFY**.
- REQ-DATA-006 — **APPROVED — PLANNED**.
- REQ-LEGACY-001/002/004 — **APPROVED**.
- REQ-LEGACY-003 — **PROPOSED**.

The exact source wording for REQ-DATA-005 requires preserving readability of old exams, checking the actual schema before migration decisions, and not assuming a separate table is required for each new property. REQ-DATA-006 is specifically planned grade persistence/restoration, association with the intended question despite reorder, and reliable totals. REQ-LEGACY-001/002/004 are product-level function preservation, legacy-function audit matrix, and no-regression obligations; they do not assign all legacy behavior to Core.

### 57.2 Gate-level consequence

The new §10 of `PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` supplies the detailed requirement-to-gate crosswalk. Key constraints:

- C-L2-A…E remain proposed roadmap gates pending explicit owner disposition; no v1.2 requirement is used to silently approve them.
- REQ-DATA-001…004 and REQ-LEGACY-003 cannot be presented as approved mandatory obligations.
- REQ-DATA-005 is the approved compatibility anchor but remains unverified; it does not certify every historical version or backup format and does not prove a document-schema migration chain.
- REQ-DATA-006 is approved but planned; it does not establish a completed Question model or transfer grade semantics to Core.
- REQ-LEGACY-001/002/004 remain approved at product/function-audit level; they do not prove implementation parity or historical DB migration.
- E6 specification approval and E7 product approval remain intact; remaining technical integration evidence stays with the respective owners.

### 57.3 Working-ledger description correction

The introductory metadata previously described this file as a temporary artifact intended for deletion after consolidation. That description conflicted with §55, which had already identified this working ledger as an active companion record. The introduction is corrected: this file is the active detailed Document Core working ledger; the Seven Engine register remains the controlling cross-engine audit record. This is a metadata correction only and does not change the audit findings or record hierarchy.

### 57.4 Disposition and boundary

- Requirement statuses are unchanged.
- C-L2-A…E remain pending owner disposition.
- Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- No implementation, tests, CI, build, APK, migration, backup/restore, runtime/device action, or transition to Command & History was authorized or performed.

**Change boundary:** documentation-only source-authority crosswalk and stale metadata correction.


## 58. Cross-system ownership reconciliation — 2026-11-30

**Purpose:** verify that Document Core's current proposed gates and accepted ownership boundaries do not absorb E1–E7 domain responsibilities or the four other shared systems. The controlling references are the seven-engine register §§14, 18, 19 and 51, the approved conceptual ownership map, and the Core evidence register §11.

### 58.1 Reconciled ownership

- Core owns Document identity, the canonical Page collection and Page identity/order, document-wide graph/reference integrity, and final candidate accept/reject.
- E1 owns page-space geometry, placement and visual interaction. Core consumes the approved page-space contract; it does not define camera, gesture or geometry-editing semantics.
- E2–E5 own their typed payload meaning and domain validation. Core validates declared envelopes/versions and document-level references, not specialized semantics.
- E6 owns AssetId, metadata/bytes, normalized owner-to-asset reference records and asset lifecycle. Core validates document-side references; it does not create a second asset registry.
- E7 owns document-scoped Question/Part identity, hierarchy, semantic order, content-block membership/order and grade meaning. Core validates uniqueness and graph references; it does not own grading or numbering policy.
- For question media, E7 owns the semantic content-block relation and question-level role/placement intent; E6 owns the normalized owner-to-asset reference record, AssetId and lifecycle. Core checks consistency between them. This layered distinction was explicitly approved in seven-engine register §51.
- Command & History owns mutation/history lifecycle; Persistence owns durable storage/transactions/recovery; Page Flow owns pagination/reflow/fragments; PDF & Print owns output/print. None replaces Core's canonical accept/reject authority.

### 58.2 Contradiction status

The earlier §50 audit's pending owner-confirmation status is superseded by explicit owner approval in §51. The apparent E7/E6 question-to-asset overlap is a two-layer relationship, not shared ownership of one record. The prior Pages-versus-Questions ambiguity is resolved: Questions are document-scoped semantic entities; Pages own page-bound placements/fragments. The detailed cross-system map and wording clarification are recorded in the controlling seven-engine register §19.

### 58.3 Disposition

- Conceptual ownership map: **APPROVED** (existing owner decision; not newly approved here).
- Cross-system responsibility reconciliation: **NO UNRESOLVED CONCEPTUAL CONFLICT FOUND** against the cited current records.
- Technical interfaces, concrete schemas/ID scopes, cross-resource transaction/recovery, and production integration evidence: **OPEN** with the respective owners.
- Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- C-L2-A…E remain proposed pending owner disposition. No transition to Command & History.

**Change boundary:** documentation-only reconciliation. No code, tests, CI, build, APK, migration, runtime/device or output acceptance was changed or executed.


## 59. Final C-L2-A…E ownership-boundary review — 2026-11-30

**Scope:** final read-only comparison of the proposed Core gate decomposition against the owner-approved conceptual map in the seven-engine register §51 and the cross-system reconciliation in §19. The detailed evidence split is recorded in the companion traceability register §12.

### 59.1 Gate-by-gate result

- **C-L2-A — Canonical envelope and admission:** remains Core-owned for document envelope/version interpretation, document-level invariants and the single accept/reject result. E2–E7 retain payload meaning and domain validation; producers retain candidate construction; Command & History retains command orchestration; Persistence retains durable commit. The proof that only accepted state is committed is an integration hand-off proof, not transfer of commit ownership to Core.
- **C-L2-B — Identity and relationship integrity:** Core identity ownership is limited to Document and Page identity/order and document-wide graph integrity. E1/E2–E5/E6/E7 retain their respective domain identities and semantics. In particular, E7 owns Question/Part identity and semantic relations; E6 owns AssetId and normalized asset-reference records; Page Flow owns page-bound fragments. Core validates references and consistency without issuing or redefining those identities.
- **C-L2-C — Serialization and schema evolution:** Core owns serialization and version interpretation for Core-owned document structure. Persistence owns SQLite/database schema, transactions and durable recovery; E2–E7/E6 own their typed-payload/resource migration. Round-trip or DB migration evidence must not be substituted for document-schema migration evidence.
- **C-L2-D — Legacy compatibility and source preservation:** Core evidence is limited to mapping/preservation and validation of document-owned fields and relationships, plus a bounded statement of supported document inputs. Authentic DB/backup acquisition and DB migration belong to Persistence; asset restoration belongs to E6; domain payload interpretation belongs to the relevant engine. Integrated historical read/restore results require those owners' attestations and are not Core-only deliverables.
- **C-L2-E — Candidate validation and final acceptance:** Core owns the final document-level accept/reject decision and evidence that candidate state reaches that decision. Producers/orchestrators own operation semantics and candidate construction; Command & History owns command/history lifecycle; Persistence owns commit/recovery; E6 owns resource staging/integrity; Page Flow owns pagination/fragments; E7 owns semantic question operations. Route tracing is a cross-owner integration proof, not an ownership transfer.

### 59.2 Findings and disposition

1. The five gate purposes and accountable Core role remain valid as a **proposed** decomposition; no gate is newly approved by this review.
2. The broad wording in §2.1 about Core owning stable logical identities/relationships has been narrowed to Core-owned Document/Page identity and validation of owner-issued domain references. This aligns the working boundary with the approved §51 map.
3. Evidence spanning historical restore, resource recovery, canonical commit or operation orchestration must be split by owner. The companion register §12 makes explicit which evidence is Core-owned and which is an external attestation/integration dependency.
4. The owner-approved E6 principles and E7 product decisions remain preserved. Their technical realization and production integration evidence remain separate; they are not reopened here.
5. C-L2-A…E remain **PENDING** explicit project-owner disposition. Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. No transition to Command & History.

**Change boundary:** documentation-only boundary clarification and traceability. No application code, schema, tests, CI, build, APK, migration, backup/restore, runtime/device or PDF/print acceptance was changed or executed.


## 60. Final C-L2-A…E evidence-sufficiency assessment — 2026-11-30

**Purpose:** assess whether the evidence currently recorded in the active audit is sufficient to close each proposed gate, while separating source observations, authored tests, executed/CI evidence and user/platform acceptance. This is an evidence-readiness assessment, not execution, implementation approval or owner approval of the gates.

### 60.1 Gate-by-gate sufficiency result

| Gate | What current evidence supports | Evidence still missing for a defensible closure claim | Sufficiency result |
|---|---|---|---|
| **C-L2-A — Canonical envelope and admission** | Source inspection establishes a generic serializable `ExamDocument` envelope and identifies direct editor/create/import/restore persistence paths. The source trace supports the finding that no common Core admission service is evidenced in those paths. | A production Core-owned invariant validator and deterministic accept/reject result; positive and negative assertions against the approved Core invariant set; route-linked evidence that each in-scope producer submits a candidate to that boundary; separately attested Persistence hand-off showing rejected candidates cannot become canonical. No Core-admission test execution is recorded. | **INSUFFICIENT — NOT MET.** The current evidence is sufficient to substantiate the gap, not to demonstrate gate satisfaction. |
| **C-L2-B — Identity and relationship integrity** | Source/model inspection supports Document and Element IDs, optional question-group/fragment metadata, and the absence of first-class Page, Question/Part and AssetId integration in the inspected production model. Owner-approved §51/§19 records settle conceptual ownership. | Approved concrete Core-owned entity/field and uniqueness-scope contract; production Page identity; owner-issued E1/E6/E7 identity/reference contracts at the integration boundary; graph/duplicate/dangling-reference rejection tests and recorded execution; Page Flow fragment-to-semantic-owner attestation. The conceptual ownership approval is not implementation evidence. | **INSUFFICIENT — NOT MET.** Ownership is conceptually settled; production identity and relationship evidence is not. |
| **C-L2-C — Serialization and schema evolution** | Source inspection supports current map serialization, document schema marker/default 1, SQLite schema version 2 and one DB v1→v2 migration adding `grade`. Authored tests cover basic map round-trip and synthetic legacy shapes. | An approved document-schema version/unknown-version policy; actual document-schema migration adapters and non-destructive migration evidence for Core-owned fields; exact supported-version behavior; executed round-trip/migration/rejection results bound to a commit; separate Persistence and domain-owner attestations for their own schemas. The SQLite migration is not document migration. | **INSUFFICIENT — PARTIAL SOURCE/TEST DESIGN ONLY.** Authored round-trip coverage does not prove migration or execution. |
| **C-L2-D — Legacy compatibility and source preservation** | The importer, backup/restore source and synthetic legacy fixtures are inventoried. Fixture documentation explicitly says they are synthetic/source-shaped and not authentic production database exports. REQ-DATA-005 remains APPROVED + VERIFY. | Provenance-backed historical DB/document/backup samples with exact app/DB/document/backup versions; Persistence read/migration/restore results; E6 asset reconstruction/reference-integrity results; Core-side field/relationship mapping and preservation assertions against those samples; bounded supported-version statement accepted by the owner. | **INSUFFICIENT — NOT VERIFIED.** Existing fixtures support regression-shape testing only; no certified historical compatibility range is evidenced. |
| **C-L2-E — Candidate validation and final acceptance** | Source trace covers create, edit/save, legacy import, backup restore and embedded editable-PDF replace-content, and identifies direct-save routes without a common Core acceptance call in the inspected paths. The route matrix is useful audit evidence. | A production single Core accept/reject boundary; complete route-to-boundary trace for all in-scope candidate producers; accept/reject outcomes including proof rejected candidates do not become canonical; integration attestations from producers, Command & History, Persistence and E6 where applicable; executed route-level integration tests and applicable recovery evidence. | **INSUFFICIENT — NOT MET.** Current route evidence establishes bypass risk; it does not establish a corrected integrated lifecycle. |

### 60.2 Evidence-class status — keep the layers separate

- **Specification/authority:** the conceptual ownership map is owner-approved (§51); C-L2-A…E remain proposed and pending explicit project-owner disposition. Requirement statuses remain governed by v1.2 and §57.
- **Production source:** current source inspection is sufficient to support the recorded gap findings and bounded call-path observations. It is not proof of runtime behavior or successful Core admission.
- **Authored tests:** model round-trip, synthetic legacy fixture, SQLite CRUD and PDF attachment/export tests exist. Their assertions are limited to the behaviors recorded in the functional audit and shared-system register; none is a substitute for a Core validator/admission test.
- **Executed/CI evidence:** this evidence review does not identify a revision-bound executed result that proves any C-L2 gate. Historical CI evidence elsewhere in the repository must be assessed by exact commit, source/test blob identity and completed workflow step; it must not be generalized into current-head Core gate acceptance. No test or CI run was initiated in this review.
- **User/platform acceptance:** no Core-specific manual Android workflow, physical-device, backup/restore acceptance, or PDF/print acceptance result is established by the current gate evidence. These remain distinct owner/platform evidence where applicable.

### 60.3 Overall sufficiency conclusion

1. The present evidence package is **sufficient to justify keeping all five proposed gates open and to explain why they are not met**. It is **not sufficient to close any of the five gates**.
2. C-L2-A and C-L2-E are blocked principally by the absent production Core admission authority and route integration; C-L2-B by incomplete production identities/contracts and missing graph-validation proof; C-L2-C by missing document-schema evolution and execution evidence; C-L2-D by missing authentic historical inputs and multi-owner verification.
3. The next evidence step is not another broad audit pass. It is to obtain the explicit owner disposition of the proposed gate boundary and, only after separate authorization, build the missing implementation/execution evidence against the approved scope.
4. Do not treat external-owner evidence as Core implementation. Assemble it as separately attributed integration attestation in the final closure package.
5. No gate is marked complete; no requirement status is changed; no implementation, tests, CI, build, APK, migration, backup/restore, runtime/device or PDF/print acceptance was performed.

**Disposition:** Document Core remains **OPEN** — L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. C-L2-A…E remain pending owner disposition. No transition to Command & History.

**Change boundary:** documentation-only evidence-sufficiency assessment.


## 61. Project-owner disposition of C-L2-A…E — 2026-11-30

**Decision authority:** Project owner, Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي).  
**Decision:** **APPROVE — SCOPE BOUNDARY ONLY** for C-L2-A…E, as recommended in §12.4(1) of the Owner Decision Brief.

The five-gate decomposition is now approved as the Document Core L2 roadmap/scope boundary, subject to the ownership splits in the Owner Decision Brief §§3–4 and the controlling cross-system reconciliation in the Seven-Engine Functional Audit Register §19. This approval resolves the roadmap-boundary decision only.

**Updated disposition:**
- C-L2-A…E owner disposition: **APPROVED — SCOPE BOUNDARY ONLY**.
- All five gate evidence/closure outcomes remain unchanged; none is closed.
- Document Core remains **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- E6 specification-level approvals and E7 product-level decisions remain preserved.
- v1.2 requirement statuses remain unchanged; the twenty DC-L2 criteria remain a cross-system traceability index.

This decision does not authorize implementation, technical-contract finalization, code/schema changes, tests, CI, builds, APKs, migrations, backup/restore, runtime/device or PDF/print acceptance. It does not permit transition to Command & History. Any implementation or verification requires separate explicit authorization.

**Status precedence:** Earlier statements in this working audit that C-L2-A…E are pending owner disposition are superseded only as to the owner-decision status. Their evidence findings, blockers and OPEN/NOT MET conclusions remain controlling.

**Change boundary:** documentation/governance update only; no implementation or execution performed or authorized.

## 62. Evidence fulfillment plan — companion register reference (2026-11-30)

The approved C-L2-A…E scope boundary now has a gate-by-gate evidence fulfillment plan in PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md §15. That plan records the accountable evidence owner by system, evidence artifacts/classes, source and provenance expectations, outstanding closure evidence, acceptance conditions, minimum evidence metadata, dependency order and project-owner acceptance authority.

Use §15 as the traceability index for preparing a future closure package. Keep the findings in this working audit §§60–61 as the source of the current evidence-sufficiency conclusion. The plan does not replace source findings or claim any evidence has since been acquired.

**Disposition:** C-L2-A…E remain **APPROVED — SCOPE BOUNDARY ONLY** and individually **OPEN**. Document Core remains **OPEN** — L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. No requirement status changes; no implementation or verification authorization; no transition to Command & History.

**Change boundary:** documentation-only cross-reference to the evidence fulfillment plan.

## 63. Evidence review checklist — companion control (2026-11-30)

The reviewer checklist is maintained in PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md §16. It provides a packet cover sheet, universal admissibility checks, gate-specific item checks for A1–A5, B1–B6, C1–C5, D1–D6 and E1–E7, item-level disposition vocabulary, gate-level decision rules and an explicit project-owner status lock.

Use §16 together with the evidence fulfillment plan in §15. Do not mark checklist items accepted merely because the plan names them. Initial checklist entries remain NOT PROVIDED until actual artifacts are submitted and reviewed.

**Disposition unchanged:** C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN. Document Core remains OPEN (L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE). No implementation or verification authorization; no transition to Command & History.

**Change boundary:** documentation-only checklist and cross-reference.


## 64. Repository-wide source-backed evidence inventory — 2026-11-30

A one-pass static inventory of the complete tracked repository tree (96 files; recursive tree not truncated) was recorded in Evidence Traceability Register §17 at branch head `efbb119c86cb01a7d3eccffe188c5c0a8ad1b608`.

### Findings reconciled against the current source

- Production source contains a generic ExamDocument/ExamPage/ExamElement model and basic serializers, but no identified production DocumentCore, DocumentValidator, DocumentAcceptanceService or equivalent shared admission authority.
- Direct persistence paths are present in editor save, new-document creation, legacy import and backup restore. The inspected source does not show a common Core accept/reject decision before those writes.
- ExamPage has no stable page ID in the current model. Document/element IDs exist, while questionGroupId/segment metadata is only partial logical-question representation.
- schemaVersion defaults to 1 and is stored at the database-row level. fromMap decodes document_json directly; no document-schema adapter/migration chain or document-wide invariant validation is evidenced.
- Authored tests cover basic map round-trip, selected legacy-shaped fixtures, SQLite persistence, and PDF export payload behavior. They do not establish Core admission or invalid-state rejection.
- Legacy fixture documentation explicitly identifies the fixtures as synthetic/source-shaped and their asset paths as placeholders; authentic historical DB/backup compatibility is not established.
- The current branch-head Actions run 46460681257 for efbb119c86cb01a7d3eccffe188c5c0a8ad1b608 completed FAILURE at Analyze; Test, Build APK and Upload APK were skipped. No current-head passing test/build result is claimed.
- External system-owner attestations, route-level integrated outcomes and applicable recovery evidence were not found in the inspected repository snapshot.

### Reconciled disposition

- L1: **NOT MET**.
- C-L2-A…E: **OPEN**; the approved disposition remains **APPROVED — SCOPE BOUNDARY ONLY**.
- L2: **NOT MET**.
- L3: **NOT ASSESSABLE AS APPROVED SCOPE**.
- Requirements v1.2 statuses and E6/E7 ownership approvals remain unchanged.
- No transition to Command & History.
- This is a documentation-only source/evidence inventory. It does not authorize implementation, tests, CI, builds, APKs, migrations, backup/restore, runtime/device or PDF/print acceptance.

See Evidence Traceability Register §17 for the criterion-by-criterion A1–E7 matrix, L1 mapping, U-01…U-12 admissibility snapshot, inspected blob SHAs and CI run details.


## 65. Owner-approved Document Core admission authority — 2026-11-30

The project owner approved architecture decision **DC-ADM-001**. Document Core is the sole coordinator/authority issuing the final accept/reject decision for each document candidate. E1–E7 retain ownership of their respective domain validation rules; Core coordinates applicable owner validators and document-wide invariants without absorbing their semantics. Persistence may store a document as accepted only when the exact immutable/versioned candidate is bound to a valid Core decision. Persistence retains durable storage, transaction, concurrency, recovery and technical-consistency responsibilities.

The admission decision must be bound to the candidate identity/revision, schema/ruleset context and immutable snapshot identity (for example, a content fingerprint). Mutation invalidates prior admission. Persistence must verify the exact admitted candidate at commit under concurrency-safe semantics, preventing stale-decision and TOCTOU races. Concrete API, fingerprint, receipt/token and transaction design remain for the detailed contract.

All four producer paths are in scope: new-document creation, editor mutation/save, Legacy Import and Backup Restore. Their current implementation integration is **not** established by this approval; each route still requires source-backed tracing and proof. Parsing, conversion, serialization or restore success is not admission.

Canonical decision and proof obligations: [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md).

**Disposition unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN. No technical contract, implementation, tests, CI, builds, migrations or runtime acceptance is authorized; no transition to Command & History.

**Change boundary:** documentation/governance only; no code, tests, CI, build, migration, data or runtime behavior changed or executed.

 
## 66. Document Admission Contract proposal — 2026-11-30

A detailed design proposal is recorded in [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), contract ID **DAC-DC-001**, version 0.1. It specifies the candidate snapshot/input contract, Core admission entry point, owner-validator attestations, ACCEPTED/REJECTED/BLOCKED evaluation semantics (BLOCKED is not a final admission decision and has no receipt), proposed rejection/blocked reason taxonomy, receipt-to-exact-snapshot binding, Persistence commit guard, concurrency/revision requirements, four producer flows, and 26 testable evidence obligations.

Static source inspection for this design identified direct save calls in:
- Editor: `lib/features/editor/exam_editor_page.dart` lines 97–105.
- Legacy Import: `lib/data/legacy_import_service.dart` lines 177–189.
- Backup Restore: `lib/data/backup_service.dart` lines 58–107.
- Persistence API: `lib/data/exam_database.dart` lines 47–50 accepts a raw `ExamDocument` and uses replacement semantics.
- New-document creation and the full write call graph still require exhaustive tracing; the listed paths are not asserted to be complete.

The contract also records that current deserialization defaults and the absence of an explicit revision/admission binding require careful compatibility and candidate-identity design. E6 asset staging/compensation during restore remains an explicit cross-owner open question.

**Status:** DAC-DC-001 is PROPOSED FOR OWNER REVIEW, not approved for implementation. DC-ADM-001 remains approved as the architectural principle. No implementation, tests, CI, build, migration, or runtime verification was performed or authorized.

**Document Core disposition unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN. No transition to Command & History.

## DAC-DC-001 owner approval and technical decision update — 2026-11-30

The project owner approved DAC-DC-001 v0.1 as an engineering baseline for continued design work only. OPEN-DAC-01 is resolved at design level: use a versioned document-specific canonical JSON representation (exam-document-c14n-v1), RFC 8785 canonical JSON rules, and SHA-256 over trusted canonical UTF-8 bytes; preserve list order and exact strings, cover all persisted semantic fields, reject non-finite numbers, and do not hash the current permissive persistence serialization as a substitute. OPEN-DAC-02 is resolved at design level: Persistence owns DocumentRevision = (generationId, sequence); creates establish a fresh generation at sequence 1, updates compare the expected pair and increment sequence atomically, and delete/recreate uses a new generation to prevent ABA/stale replay. Fingerprint and revision serve distinct purposes and both remain required.

The current ExamDocument model has schemaVersion but no persisted revision contract; the current ExamDatabase.save performs replace semantics without an expected-revision comparison. These remain static source observations, not runtime findings. Physical schema, migration, implementation APIs, and tests are not approved or executed.

OPEN-DAC-03, OPEN-DAC-04, OPEN-DAC-05, OPEN-DAC-06 and OPEN-DAC-07 remain OPEN. Document Core remains OPEN; L1/L2 are not met; no Command & History transition is authorized. No code, schema, migration, test, CI, build, APK, or runtime work was performed or authorized.


## Round 1 — focused admission-contract resolution review (2026-11-30)

**Review scope:** Re-read DAC-DC-001, the active seven-engine ownership register (E1–E7), E6 asset lifecycle and restore boundaries, E7 approved question/content/grade requirements, and the current Core evidence register on `phase-2-engine-map`.

**Material findings used in the proposal:**
- E1 owns page-space/visual interaction, not question/domain semantics; E2 owns text source and text-payload validity; E3 mathematical/matrix semantics; E4 geometry semantics; E5 chemistry semantics; E6 AssetId/asset bytes/reference lifecycle; E7 question identity/hierarchy/order/content membership/grade meaning.
- E5's owner-approved scientific validation is advisory and must preserve teacher intent, including intentionally incorrect chemistry questions. This does not make malformed typed payloads structurally valid.
- E6 requires stable AssetIds, managed durable bytes, integrity checks, reference-aware deletion and recoverable restore. Bundled application resources are distinct from user-managed assets.
- E7 owns heterogeneous question content order and grade semantics; E6 owns asset reference records/lifecycle; E1 owns placement geometry. These responsibilities must remain layered.
- The current generic document model and source snapshot do not establish production E1–E7 validator interfaces or versioned owner attestations. The proposed manifest is therefore a contract requirement, not evidence that validators already exist.

**Round 1 proposed resolutions:** DAC-03 trusted applicability manifest; DAC-04 opaque exact-candidate Core capability with bounded in-process threat model and replay/reconciliation controls; DAC-05 E6 stage/verify/promote plus reference-aware compensation; DAC-06 versioned issue policy preserving E5 advisory warnings; DAC-07 independent per-candidate batch commits with explicit partial-success reporting. Full design and owner-approval table are in `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md`.

**Disposition:** PROPOSED FOR PROJECT-OWNER APPROVAL — DESIGN ONLY. Do not change OPEN-DAC-03…07 to finally resolved until the owner accepts the proposed policy defaults. Owner-specific validator contracts, E6 attestations, implementation choices and all execution evidence remain outstanding. Proposed DAC-27…DAC-32 future evidence cases are specification candidates only.

**Change boundary:** documentation/design only. No application code, schema, migrations, tests, CI, build, APK, backup/restore operation, runtime or device behavior was changed or executed. Document Core remains OPEN; L1/L2 NOT MET; no Command & History transition.


## Round 2 — Document identity and relationship contract review (2026-11-30)

**Review scope:** Re-read working-audit §§16–25 and §§50–51; the active Seven-Engine Functional Audit Register's E6/E7 ownership and owner-approved E7 product requirements; the Document Core evidence register's C-L2-B boundary; and source findings for Page/Question identity, ordering, restore/import and historical grades.

### Findings and corrections
1. **Correct the graph:** the earlier §16.1 sketch places Questions beneath Pages. The controlling owner-approved normalized map (§51) and E7 contract establish document-scoped Questions separate from Pages. Pages contain page-bound placements/fragments referring to semantic Questions/Parts; a Question may span multiple Pages. The companion DIR-DC-001 proposal records the corrected graph.
2. **Keep authority layered:** Core owns Document/Page identity, membership/order and document-wide integrity; E7 owns Question/Part identity, hierarchy, semantic order, ordered content membership and grade meaning; E6 owns AssetId and normalized owner-to-asset reference records; E1 owns geometry/placement; Page Flow owns pagination/reflow/fragments. No ownership transfer is proposed.
3. **Identity versus display/layout:** page indexes, y-coordinates, visual Element IDs, segment indexes and displayed numbering are not semantic Question/Part identity or grade ownership. Explicit semantic ordering is recommended, but no physical ordering algorithm is selected.
4. **Grade history:** historical Git source identifies a positional `questionGrades` list serialized as `question_grades`; legacy side labels are arbitrary strings. Preserve positional list order/nulls and raw side labels. No index-based grade reassignment or numeric coercion is justified without authentic provenance-backed samples and an unambiguous mapping.
5. **Operation distinction:** backup restore preserves source IDs under the same Document ID; embedded-project import replaces content under the active destination Document ID and may carry source question/group IDs. Restore, replace-content, append/insert, import-as-new and duplicate must be distinct identity operations with complete reference remapping where new identities are created.
6. **Evidence boundary:** current production source lacks stable Page IDs and first-class Question/Part/Grade ownership; existing fragment grouping is partial. These are source observations, not runtime findings. No tests were run.

### Round 2 output
Created `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` (DIR-DC-001 v0.1), containing the normalized entity graph, ownership matrix, identity invariants, recommended ID scopes/issuers, explicit semantic ordering, grade ownership and legacy preservation, restore/import/copy semantics, deletion/retention boundaries, migration requirements and DIR-01…DIR-16 proof obligations.

**Owner decision remains pending** for recommendations in DIR-DC-001 §12. The already-approved conceptual ownership map and E7 product requirements are not reopened. The contract does not approve physical schema, APIs, ID library, migration, implementation or user-facing features.

**Disposition:** C-L2-B remains OPEN; Document Core remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. No Command & History transition. Documentation/design only; no code, schema, tests, CI, build, APK, migration, restore operation or runtime/device behavior was changed or executed.

## 67. Owner decision — execution-definition readiness is the Document Core audit stopping point (2026-11-30)

**Decision:** The project owner approved a bounded audit objective. The purpose of the Document Core audit is to determine precisely what must be implemented, its level, accountable owner, contract/invariants, current supported implementation gap, dependencies, parallelization constraints and required acceptance evidence. The purpose is to enable a reliable level-based implementation plan across Document Core, the other four shared systems and E1–E7.

**Stop condition:** Stop expanding the Document Core audit once the material implementation items and their dependencies are sufficiently defined to produce a reliable implementation breakdown and prioritization map. Do not continue additional rounds or deeper investigations solely for exhaustive audit completeness.

**Continue only for material uncertainty:** An unresolved item justifies further investigation only if it can change implementation scope, maturity-level placement, ownership, contract/invariant, dependency/parallelization or acceptance criteria. Otherwise preserve it as a bounded open item with its impact and owner, and defer it to the appropriate design or verification stage.

**Evidence boundary:** Missing executed tests, CI, APK/device checks, PDF/print runs, authentic historical samples, owner evidence packages or production acceptance do not independently block execution-definition readiness. They remain required at the relevant later gate where applicable. They block the planning definition only when they prevent a reliable decision on scope, compatibility, contract, ownership, dependency, sequencing or acceptance.

**38 versus 44:** Continue reconciling the 38 contract-family count and 44 audit criteria only as far as needed for a trustworthy crosswalk. If the original 38-family source remains unavailable but the implementation requirements and dependencies can still be identified accurately, record the discrepancy and stop investigating it.

**No status inflation:** Reaching execution-definition readiness does not close Document Core, satisfy L1/L2, approve L3, prove implementation or authorize code changes. The existing technical dispositions remain in force. Round 8 remains the final technical closure assessment; this decision does not create Round 9.

**Next transition:** After the stop condition is met, move to the next shared system using the same bounded method. Once the five shared-system definitions are ready, consolidate their dependencies with E1–E7 and derive the level-based execution waves. The project owner retains final approval of the resulting execution priorities.

**Change boundary:** Owner-approved documentation/governance decision only. No application code, schema, tests, CI, build, migration, runtime, device, PDF/print or production data was changed or executed.


---

## 68. First reconciliation checkpoint — 38 contract families versus 44 Document Core criteria (2026-12-01)

**Purpose:** establish what the existing “44 criteria” count actually refers to before attempting any 38-to-44 crosswalk.

**Verified source:** §37 of this working document is an existing criterion-to-authority crosswalk. Its stated coverage is:
- **14 DC-L1 criteria** (DC-L1-01…DC-L1-14);
- **20 DC-L2 criteria** (DC-L2-01…DC-L2-20);
- **10 DC-L3 proposal domains** (DC-L3-01…DC-L3-10).

The arithmetic is 14 + 20 + 10 = 44. This is a mixed-maturity inventory, not 44 uniformly approved requirements: §37.4 explicitly classifies all ten L3 domains as proposal-only/conditional future scope. The L1/L2 rows also contain a mixture of approved requirements, proposed Core scope, accepted external architecture, split-owner dependencies and evidence gaps.

**Important distinction:** the existing §37 crosswalk maps the 44 criterion IDs to requirement authority, owner boundaries, source/test observations and evidence disposition. It does **not** establish a mapping from 38 named contract families to those 44 criteria.

**Current verified result:**
1. The 44-criterion inventory is identifiable in the current branch and already has a documented criterion-to-authority crosswalk in §37.
2. The controlling Seven Engine Functional Audit Register §43.1 independently confirms the 14 / 20 / 10 coverage.
3. No source list naming and defining all 38 contract families has yet been identified in the inspected controlling documents.
4. Therefore, a 38-family-to-44-criterion matrix cannot yet be validated. Do not infer the 38 family names from section numbers, test IDs, C-L2 gates, or the 44 criterion IDs.
5. The remaining material question is whether the 38-family source exists in another controlling artifact/history location, or whether the 38 count is a historical count whose source is unavailable. Resolve only to the extent needed to test whether implementation scope/owners/dependencies are already sufficiently defined.

**Disposition:** partial reconciliation completed; the 44 side is identified and crosswalked; the 38 side remains source-unverified. No new contracts are approved, no criterion status is changed, and no L1/L2/L3 status is upgraded.

**Change boundary:** documentation-only audit checkpoint. No code, schema v1, templates, tests, CI, build, migration, runtime, device, PDF or print behavior was changed or executed.


---

## 69. Final bounded disposition — 38 contract-family count (2026-12-01)

**Decision under the owner-approved stop rule in §1.1:** close the historical-source investigation of the “38 contract families” count as a bounded traceability limitation. The inspected controlling records do not provide a complete, named, authoritative list of 38 families. Repository code-search queries for the count and family-registry terminology also returned no indexed matches; this is not proof that no unindexed historical artifact exists, so the finding is deliberately phrased as “not located in the inspected controlling record,” not “never existed.”

**Why this does not block the execution-definition handoff:** the 44-side inventory is already enumerated and crosswalked in §37: 14 L1 criteria, 20 L2 criteria and 10 L3 proposal-only domains. That crosswalk records source authority, approval state, accountable owner boundaries, source/test observations and evidence disposition. §§29–32 retain the production/source trace; §38 audits the five proposed Core L2 gates and splits Core responsibilities from Command & History, Persistence, Page Flow, PDF & Print and E1–E7 dependencies. The unresolved details are explicitly marked proposed, pending owner disposition, or evidence gaps rather than being silently assigned to Core.

**Final answer to the count question:** 44 is the verified criterion inventory; 38 is an unverified historical contract-family count. A 38-to-44 mapping is **NOT ESTABLISHED** and must not be fabricated. Treat the 38 count as a bounded historical traceability limitation, not as 38 missing implementation tasks and not as a reason to continue searching indefinitely.

**Stop decision:** no further search round for the historical 38 list and no Round 9. Proceed using the verified 44-criterion crosswalk plus the existing owner/dependency map. Any newly surfaced authoritative 38-family artifact can be reconciled later only if it materially changes requirement scope, contract, owner, dependency, sequencing or acceptance.

**Status boundary unchanged:** this closes only the count-source investigation. Document Core remains OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. No contract or requirement is newly approved. No implementation, code, schema v1, templates, tests, CI, build, migration, runtime, device, PDF or print evidence is claimed or changed.


---

## 70. Final bounded inventory — remaining work to close the Document Core audit for execution planning (2026-12-01)

### 70.1 Meaning of “audit closure”

The controlling stop rule in §1.1 and owner decision in §67 define the audit's stopping point as **AUDIT SUFFICIENT FOR EXECUTION PLANNING**: the project must be able to derive a reliable implementation breakdown and dependency map. This is not formal technical closure of Document Core, does not satisfy L1/L2, does not approve L3, and does not authorize implementation or verification.

The 38-family investigation is closed under §69. No Round 9, renewed historical search, or further broad source-discovery pass is part of the remaining audit work.

### 70.2 Complete residual audit-only checklist

The remaining audit work is one bounded consolidation deliverable, not another investigation campaign:

1. **Produce the final Document Core implementation-definition matrix** from the verified 44-criterion crosswalk in §37, the five approved scope gates in §38, lifecycle routes in §39, failure/recovery mapping in §§35–36 and 40, and the approved owner decisions in the DAC/DIR records.
2. For every material implementation work package, state all seven fields required by §1.1:
   - authoritative requirement/decision source, approval state and L1/L2/L3 placement;
   - required behavior, invariant, data/identity contract or external hand-off;
   - one accountable owner and the consuming/dependent systems;
   - current production gap, limited to inspected evidence;
   - prerequisite dependencies and whether work is sequential or parallelizable;
   - implementation boundary and the acceptance tests/evidence required at the later authorized gate;
   - any unresolved owner decision that materially changes scope, ownership, contract, dependency, sequencing or acceptance.
3. **Separate Core-owned work from dependency work** in that matrix. Core's scope is document envelope/version interpretation, Core-owned identity and graph integrity, final candidate admission, document-level invariants, canonical serialization/migration hand-off and accepted-state hand-off. E1–E7 and shared systems retain their approved domain and operational ownership; a dependency must not be relabelled as a Core implementation task.
4. **Mark each residual uncertainty as either material-before-planning or deferred-to-design/verification.** Do not leave a generic “OPEN” label without naming its owner, impact and the gate at which it must be resolved.
5. **Reconcile the final matrix into the controlling Seven-Engine register and this handoff**, then re-read all three records and confirm that their branch, commit references, statuses and next action agree.

### 70.3 Work packages that the final matrix must carry forward

- **L1 — minimum integrated foundation:** canonical document envelope; Document/Page identity baseline; one Core admission authority for construction, load and mutation candidates; minimum document-wide invariant catalogue; safe typed-content envelope boundary; coordinate compatibility dependency; deterministic serialization and document/database version separation; accepted-snapshot Persistence hand-off; minimum asset-reference integrity; compatibility preservation; deterministic accept/reject diagnostics and evidence.
- **L2 — complete foundational integration:** owner-issued typed E1–E7 entities and references; stable Page and semantic Question/Part/Content Block identity and order; E7 grade ownership and totals; E1/Page Flow placement/fragment continuity; E6 AssetId/reference integration; import/restore/replace/copy/remap/delete operation boundaries; document-schema evolution; authentic legacy mapping; snapshot/revision and stale-candidate handling; Core admission across all in-scope producer routes; integration and recovery hand-offs.
- **External acceptance dependencies:** Persistence owns durable commit, revision/CAS, database migration and recovery; Command & History owns operation orchestration and undo/redo; E6 owns asset bytes, registry, staging and lifecycle; Page Flow owns pagination and fragmentation; PDF & Print owns preview/render/export/print acceptance; E1–E7 own their respective domain semantics and validation. The final matrix must show these as dependencies/attestations, not Core-owned implementation.
- **L3:** retain all ten domains as proposal-only/conditional. They are not mandatory L1/L2 closure tasks unless separately approved.

### 70.4 Explicitly not remaining audit-discovery tasks

The following are already bounded or resolved at the roadmap/definition level and must not be reopened merely to make the audit appear more exhaustive:

- 38-family historical count and the 38-to-44 mapping: closed as a traceability limitation; no mapping established.
- Requirement authority: official v1.2 source recovered and approval states reconciled; proposed requirements remain proposed.
- Conceptual entity/owner boundaries: owner-approved in the normalized Core/E1/E6/E7/Page Flow model.
- Admission and revision design baseline: DC-ADM-001 and DAC-DC-001 v0.1 approved within their recorded design boundaries.
- DAC-03…07 design policies and DIR-DC-001's eight conceptual recommendations: owner-approved as design baselines; their implementation and evidence obligations remain open.
- Lifecycle inventory and FR-01…FR-23 roadmap-level mapping: complete at the approved map level; do not expand into another route-by-route recovery audit absent a material contradiction.
- L1/L2/L3 separation, evidence taxonomy and the five C-L2-A…E scope boundaries: sufficiently mapped and owner-approved at scope level.

### 70.5 Deferred technical/evidence gates — not prerequisites to audit stopping

These remain real obligations for later, separately authorized design, implementation, verification or production-acceptance work. Their absence does not independently block execution-definition readiness under §1.1/§67:

- detailed owner validator contracts/versions and candidate-bound attestations;
- concrete receipt/API representation and Persistence verification implementation;
- E6 production catalog/ID-collision/transaction integration and asset recovery evidence;
- E1 page-space coordinate contract and E2–E7 typed payload/semantic integration contracts;
- physical document schema, ID encoding and ordering algorithm choices;
- document migration adapters, authentic provenance-backed historical DB/document/backup samples and a supported-version claim;
- production implementation and complete no-bypass route proof;
- executed unit/integration/migration/recovery tests, CI/build evidence and physical-device checks where applicable;
- PDF preview/export/print and physical-output acceptance;
- the thirteen OER evidence requests, which remain PREPARED — NOT ISSUED; no response window or owner failure is inferred.

These items must remain attached to their accountable owner and later acceptance gate. They must not be converted into new audit rounds.

### 70.6 Final stopping test and disposition

The audit may stop when the final matrix answers all seven questions in §70.2 for every material work package and leaves no unresolved item capable of changing scope, level, owner, contract, dependency, sequencing or acceptance without an explicit disposition.

**Target audit disposition:** AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT.

**Technical status remains unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN; DIR-01…DIR-16 remain proof obligations; OPEN-DAC-03…07 retain their approved design policy but outstanding owner-contract/implementation/evidence obligations. Command & History remains on PHASE HOLD until separate formal Core closure and owner acceptance.

**Change boundary:** documentation-only inventory. No code, schema v1, templates, API, migration, tests, CI, build, APK, database, backup/restore, runtime, device, PDF/print or production behavior is changed, executed or authorized by this section.


---

## 71. Final implementation-definition matrix completed — Document Core audit stopping point achieved (2026-12-01)

**Deliverable:** [PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md](PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md)

The matrix consolidates eight accountable work packages (DC-PLAN-01…08) and records, for each, the seven fields required by §1.1: authority/level; behavior/contract; accountable owner/consumers; inspected production gap; prerequisites/parallelization; implementation boundary/later acceptance; and unresolved decision with impact and resolution gate.

The matrix explicitly separates:
- L1 Core-owned canonical envelope, admission, minimum invariants, canonical fingerprint and accepted-state hand-off;
- L2 Core graph/identity, schema evolution, lifecycle integration and cross-owner validation contributions;
- E1–E7 and shared-system dependencies, each retaining its own domain/operational ownership;
- L3 proposal-only scope;
- deferred design/verification obligations from items that would materially block planning.

It carries forward the approved 44-criterion crosswalk (§37), five C-L2-A…E boundaries (§38), lifecycle route map (§39), FR-01…FR-23 failure/recovery map (§§35–36, 40–41), DAC/DIR owner decisions and Package 1/2 design findings. It does not reopen the 38-family investigation, lifecycle map or failure/recovery map.

**Stopping test:** satisfied for execution-definition readiness. Every material work package has a named accountable lead, scope/level, source-backed gap, dependency sequence, acceptance method and explicit deferral for unresolved technical details. No unresolved item requires another broad Core audit round to determine the implementation breakdown or owner boundaries.

**Audit disposition: AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT.**

**Technical status unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN — SCOPE BOUNDARY ONLY. Command & History remains on PHASE HOLD pending separate formal Core technical closure and owner acceptance.

**Change boundary:** documentation-only. No code, schema v1, template, API, migration, test, CI, build, APK, database, backup/restore, runtime, device, PDF/print or production behavior was changed or executed. No implementation or verification is authorized by this section.
