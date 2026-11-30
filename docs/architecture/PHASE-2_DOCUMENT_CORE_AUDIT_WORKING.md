# Phase 2 — Document Core Isolated Functional Audit (Working Document)

**Branch:** `phase-2-engine-map`  
**Status:** OPEN — isolated audit in progress  
**Role:** Temporary working document. Its accepted findings will later be consolidated into `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`; after consolidation and verification, this temporary file is intended to be deleted.  
**Authority:** The comprehensive seven-engine register is the controlling audit record. This file is a focused working ledger for Document Core only.  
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
- Canonical element/content references and typed payload envelopes.
- Document-wide invariants and cross-page/reference integrity.
- Stable logical identities and relationships required by domain objects.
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

The audit must quote or reference the exact controlling owner-approved entry in the comprehensive register for every requirement marked APPROVED. A status in a requirements file alone is not sufficient if the register records a later superseding decision.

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

## 5. Current production model — first-pass source findings

### 5.1 `lib/models/exam_document.dart`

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
- Direct document writes are concentrated behind `ExamDatabase.save()`, but multiple caller paths invoke that persistence method without a Core acceptance step.
- Backup restore and legacy import are independent document ingestion paths.
- The database and document version fields have different scopes; no document JSON migration dispatch is visible in the inspected model.
- The ordinary new-question UI flow appears to preserve both side labels through the matching logical-group branch; the earlier possible mark-loss defect is not confirmed by this source trace.
- No production `questionGrades` symbol was found in the scanned `lib/` files.

**Still open:**
- Embedded PDF restore caller and subsequent state/save behavior.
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
