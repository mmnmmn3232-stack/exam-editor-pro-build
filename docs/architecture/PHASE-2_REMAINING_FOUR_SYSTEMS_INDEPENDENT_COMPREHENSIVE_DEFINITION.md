# Phase 2 — Independent Comprehensive Definition Document: Four Remaining Shared Systems

**Document type:** Standalone comprehensive system-definition and execution-planning document  
**Date:** 2026-12-01  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Scope:** Command & History, Persistence, Page Flow, PDF & Print  
**Status:** Planning definition only — no implementation or technical closure

---

## 1. Purpose, independence and scope

This is an independent document dedicated exclusively to defining the **four remaining shared systems**. It is not a chapter, appendix, embedded section, or continuation of the seven-engine functional audit register or the Document Core matrix. It applies the same comprehensive seven-field definition standard and level of rigor, while maintaining its own scope, work packages, evidence ledger, decisions, status and stopping criteria:

1. Command & History
2. Persistence
3. Page Flow
4. PDF & Print

Document Core is deliberately excluded because its separate audit-definition track has reached **AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT**. Its technical status remains OPEN, L1/L2 NOT MET, and its accepted-state/admission boundary is a prerequisite for the integrated shared-system lifecycle. This document neither reopens nor closes Document Core.

These four systems are shared cross-engine responsibilities. They are **not** additional engines and must not be numbered E8–E11 or added to the seven-engine count.

The objective is to define, for each material work package, the authority and level, required behavior/contract, one accountable owner, evidence-backed production gap, prerequisites and parallelization, implementation boundary and later acceptance evidence, and material unresolved decisions with their resolution gates.

### 1.1 Non-authorization statement

This is an architecture/audit planning document. It does not authorize or claim:
- code changes, schema/API freezes, database mutations or migrations;
- command/history, persistence, pagination or renderer implementation;
- test execution, CI, builds, APKs, runtime/device validation;
- PDF export acceptance, physical printing or legacy compatibility certification;
- closure of any shared system or transition to Phase 3.

Any such work requires a separate explicit project-owner authorization at the relevant gate.

### 1.2 Evidence vocabulary

- **Source-observed:** established by static inspection of the recorded production source paths.
- **Authored:** test source or specification exists; execution is not implied.
- **Executed:** an exact command/workflow, revision, environment and result are recorded.
- **Device/manual:** a named physical device/workflow was actually exercised.
- **Output acceptance:** generated PDF/printed output was inspected against explicit criteria.

No evidence class may be silently promoted to another.

---

## 2. Authority, scope and level rules

Source authority is consulted for traceability only: `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` provides prior source observations, shared-system inventory and owner-approved boundaries; `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` provides the Core admission/accepted-state boundary. Neither document contains this independent definition document, and neither is replaced or expanded by it. This document retains its own work-package definitions, status table, evidence ledger, unresolved-decision register and stopping test.

The register's L1/L2/L3 vocabulary is used here as a planning crosswalk:

- **L1 — Minimum integrated foundation:** the smallest safe end-to-end contract needed for a valid accepted-document workflow.
- **L2 — Complete foundational capability:** full approved release-scope lifecycle and cross-engine integration.
- **L3 — Production maturity/future readiness:** measured recovery, scale, diagnostics, deterministic output and safe extension.

Where the existing audit only supplied a provisional level mapping, this document preserves that qualification. It does not create new owner-approved feature scope. L3 is not assessable as approved scope where no formal acceptance budget exists.

### 2.1 Shared-system ownership boundary

| System | Accountable responsibility | Explicit exclusions |
|---|---|---|
| Command & History | Shared mutation orchestration, command lifecycle, grouping/coalescing, undo/redo and replay semantics | Does not own document validity/admission (Core), durable database commit (Persistence), domain semantics (E1–E7), page fragmentation (Page Flow), or output rendering (PDF & Print) |
| Persistence | Durable storage, database transaction/commit, revision and migration, backup/restore durability, recovery and integrity | Does not decide candidate validity (Core), command semantics (Command & History), asset identity/lifecycle (E6), question semantics (E7), pagination or PDF fidelity |
| Page Flow | Page capacity, layout flow, pagination, overflow, semantic fragmentation and page-bound fragment mapping | Does not own canonical Document/Page identity (Core), text shaping/measurement semantics (E2), math/geometry/chemistry semantics (E3–E5), question identity/order (E7), or final PDF rendering |
| PDF & Print | Canonical output projection, preview/export/print rendering, page boxes, fonts/assets, output fidelity and output acceptance | Does not own editor viewport/camera (E1), semantic source models (E2–E7), document admission (Core), persistence, or pagination policy (Page Flow) |

### 2.2 Required cross-system lifecycle

The intended high-level lifecycle is:

1. A producer/editor/importer constructs a candidate and expresses a user operation.
2. Command & History coordinates the operation and its preview/commit/cancel semantics.
3. Document Core validates and admits the exact immutable candidate.
4. Persistence commits only that exact admitted candidate and returns durable revision/receipt information.
5. Page Flow derives deterministic page placements/fragments from semantic content and the agreed page model.
6. PDF & Print consumes a known accepted document state/version plus Page Flow output and owner-engine render projections; it does not capture the visible editor viewport as its canonical source.

This is a target hand-off model, not evidence that the production application currently follows it. Exact API shapes and transaction protocol remain open.

---

## 3. Command & History — final implementation definition

**Current source-audit disposition:** L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. The production mutation path inspected uses local UI state/direct save; no common command/history API is evidenced. Import and restore also save directly to the database. This is a static source finding, not a runtime test result.

### CH-PLAN-01 — Unified mutation command boundary and operation identity

1. **Authority / level:** REQ-UI-002 and the approved cross-system ownership boundary; E1 transient-preview/commit/cancel boundary; Document Core admission boundary. L1 foundation, with L2 route coverage.
2. **Required behavior / contract:** Every canonical mutation is represented as an explicit operation/command with a stable operation identity, target document/revision context, intent, candidate or deterministic transformation, provenance and outcome. Editing previews remain transient; commit produces one logical mutation; cancel produces none. No editor, importer or restore route may silently mutate persisted canonical state outside the shared lifecycle.
3. **Accountable owner / consumers:** Command & History. Consumers/producers include E1–E7, editor UI, Legacy Import, Backup Restore, Document Core and Persistence.
4. **Source-backed production gap:** The inspected `exam_editor_page.dart` path uses local `setState` and direct save; no shared command dispatch/acceptance API appears. Legacy import and backup restore save directly to `ExamDatabase`, bypassing a common command/Core hand-off.
5. **Prerequisites / parallelization:** Core's immutable candidate/admission contract; Persistence commit/revision contract; producer route inventory; engine-specific mutation semantics. Command envelope and operation taxonomy can be designed in parallel with Persistence/Core contract work, but integrated acceptance depends on all three.
6. **Implementation boundary / later acceptance:** Command & History orchestrates intent and operation lifecycle; it does not validate domain semantics or commit bytes itself. Acceptance must trace every in-scope producer route through command orchestration, Core admission and Persistence commit; prove preview/commit/cancel, exactly-one logical mutation, stale revision handling and no direct-write bypass.
7. **Unresolved decisions / gate:** Exact command envelope, operation ID issuer, candidate binding, idempotency key and conflict response remain OPEN. Resolve jointly with Core and Persistence before API freeze; do not invent field names or claim a frozen schema.

### CH-PLAN-02 — Undo/Redo, grouping, coalescing and reversibility

1. **Authority / level:** REQ-PDF-005 centralized Undo/Redo; REQ-UI-002 clear editing operations; L1 minimum reversible user operation and L2 cross-engine coverage.
2. **Required behavior / contract:** Define reversible command semantics, inverse/compensation strategy, history ordering, grouping, coalescing, boundaries between independent user actions, and deterministic undo/redo outcomes. Cross-engine actions must be atomic at the logical command boundary or explicitly expose partial/compensated outcomes.
3. **Accountable owner / consumers:** Command & History; E1–E7 provide domain-aware command payloads/inverses; Core admits resulting candidates; Persistence stores accepted state.
4. **Source-backed production gap:** No undo/redo API or command history appears in the inspected production mutation path. Reorder/edit flows reconstruct content but no general reversible operation record or preservation contract is evidenced.
5. **Prerequisites / parallelization:** CH-PLAN-01; owner-defined mutation semantics for E1–E7; Core acceptance and Persistence revision/commit handshake. Per-engine command definitions can proceed in parallel once the envelope is agreed.
6. **Implementation boundary / later acceptance:** Command & History owns history semantics and grouping. Domain owners own safe inverse transformations. Persistence owns durability of accepted state, not command meaning. Tests must cover edit/insert/delete/reorder, cross-engine grouped actions, repeated undo/redo, coalescing, cancellation, failure midway, compensation, stale state and identity preservation.
7. **Unresolved decisions / gate:** In-memory versus durable history, history retention, coalescing windows, command merge rules, undo across app restart and partial-failure policy are not approved. Decide by explicit product/architecture gate; do not infer L3 persisted journaling as current scope.

### CH-PLAN-03 — Import, restore, duplicate, reorder and multi-step operation orchestration

1. **Authority / level:** Approved lifecycle ownership map and FR-01…FR-23 route/failure map; REQ-Q-001/002/003 for question reorder/swap; L2 integrated lifecycle.
2. **Required behavior / contract:** Distinguish create, open, edit/save, reorder, duplicate/copy, legacy import, backup restore, replace-content, delete and export. Define command grouping, identity preservation/remapping, provenance, per-item outcomes and compensation. Restore of one document must preserve its approved atomicity boundary; batch workflows must report reconciled outcomes.
3. **Accountable owner / consumers:** Command & History for orchestration; producers/importers for candidate construction/provenance; Core for admission; Persistence for durable commit; E6 for asset staging/lifecycle; E7 for semantic copy/order/delete behavior.
4. **Source-backed production gap:** Import/restore direct database writes are observed; no shared operation orchestration is evidenced. Existing sequential asset writes plus database save do not prove a cross-resource transaction or compensation protocol.
5. **Prerequisites / parallelization:** CH-PLAN-01/02; Core lifecycle admission; Persistence transaction/recovery; E6 stage/promote/compensate; E7 semantic identity/copy/delete; authentic legacy mapping rules. Operation taxonomy can be documented in parallel; end-to-end implementation depends on all owner contracts.
6. **Implementation boundary / later acceptance:** Command & History coordinates the operation; it does not become the asset manager, migration adapter, semantic question owner or database transaction engine. Acceptance traces each route, including duplicate/collision, retry, partial success, restore interruption, rollback/compensation, undo/redo and provenance.
7. **Unresolved decisions / gate:** Same-ID restore conflict, append/insert availability, asset sharing versus copy, duplicate identity remapping, ambiguous legacy handling and provenance placement remain deferred to operation/owner contracts. UI availability of a feature is not authorized by this matrix.

**Command & History exit disposition:** L1/L2 remain NOT MET. No command/history transition or implementation is authorized by this definition.

---

## 4. Persistence — final implementation definition

**Current source-audit disposition:** L1 partially met for basic SQLite CRUD/save-reopen only; not met as persistence of Core-accepted canonical state. L2 NOT MET. L3 not evidenced / not assessable as approved scope. The source audit found a SQLite database, save/read/delete and a basic v1→v2 migration adding grade; it did not establish Core-gated commits, a domain migration chain, coordinated document/asset transactions, revision journal or crash recovery.

### PERS-PLAN-01 — Accepted-state commit, revision and concurrency boundary

1. **Authority / level:** REQ-DATA-005 and Core accepted-candidate hand-off; L1 minimum durable save/reopen; L2 revision and stale-candidate integration.
2. **Required behavior / contract:** Persistence accepts only the exact immutable candidate admitted by Core. The commit must bind candidate identity/fingerprint and expected prior revision, reject stale or replayed commits deterministically, and return a durable revision/commit result. Read-after-write/reopen must reproduce the accepted state.
3. **Accountable owner / consumers:** Persistence. Core supplies admission result and candidate binding; Command & History supplies operation context; editor/import/restore are producers.
4. **Source-backed production gap:** `ExamDatabase.save` accepts a raw `ExamDocument`; the inspected path does not evidence a Core-admitted snapshot/receipt verifier. Editor, import and restore can reach the database directly.
5. **Prerequisites / parallelization:** Core admission/receipt contract; CH command envelope; document canonical serialization/fingerprint policy; database transaction design. Logical commit semantics can be designed alongside CH-PLAN-01, but integrated proof requires Core and Command & History.
6. **Implementation boundary / later acceptance:** Persistence owns durable transaction, revision, conflict and reopen semantics. It must not revalidate engine-domain semantics or issue Core admission. Acceptance: exact candidate binding, reject unadmitted/raw writes, atomic commit, revision monotonicity, stale/concurrent writer rejection, reopen equality and crash/interruption recovery.
7. **Unresolved decisions / gate:** Receipt/API shape, revision granularity, compare-and-swap strategy, idempotent retry semantics, and whether revision metadata resides in DB rows or a journal remain OPEN. Joint Core/Persistence contract approval is required before implementation.

### PERS-PLAN-02 — Database schema evolution and legacy document migration

1. **Authority / level:** REQ-DATA-005 approved compatibility obligation; REQ-DATA-001…004 remain PROPOSED where recorded; approved legacy requirements REQ-LEGACY-001/002/004; REQ-LEGACY-003 remains PROPOSED. L1 compatibility baseline; L2 multi-version evolution.
2. **Required behavior / contract:** Keep database schema version distinct from document schema version, engine payload versions, canonicalization version and Persistence revision. Define ordered, deterministic, idempotent migration adapters with explicit source/target versions, validation, provenance, rollback/recovery and non-destructive handling of unknown/ambiguous data.
3. **Accountable owner / consumers:** Persistence owns database schema migration and durable migration transaction. Document Core owns document-level schema interpretation/adapters; E1–E7 own payload migrations for their domains.
4. **Source-backed production gap:** Existing DB migration is limited to adding a grade column in v1→v2. A general domain migration chain, profile-aware adapter pipeline and multi-version authentic fixture matrix are not evidenced.
5. **Prerequisites / parallelization:** Approved version ownership map; Core document schema policy; engine payload version declarations; authentic legacy corpus and provenance. Database migration framework can be designed in parallel with payload contracts, but actual conversion requires owner-approved mappings and fixtures.
6. **Implementation boundary / later acceptance:** Persistence must not reinterpret unknown domain fields or invent semantic defaults. Acceptance requires exact supported-version matrix, migration idempotence, rollback/backup safety, old-to-new round-trip, unknown-version fail-closed behavior, preserved raw evidence where policy requires, and tests over authentic versioned samples.
7. **Unresolved decisions / gate:** Supported historical versions, unknown-field policy, lossy conversion rules, ambiguous academic/template fields and authentic legacy corpus are OPEN/deferred. No broad legacy compatibility claim is permitted without source-backed samples and owner-approved mapping.

### PERS-PLAN-03 — Atomic backup/restore, asset coordination and recovery

1. **Authority / level:** Approved E6 asset lifecycle direction; REQ-LEGACY-002/004; FR-01…FR-23 failure/recovery map; L2 cross-resource lifecycle.
2. **Required behavior / contract:** Backup/export must include exactly the referenced managed assets and a versioned document payload. Restore must validate and stage assets, verify integrity, promote them and commit the accepted document under a recoverable protocol. A failed restore must leave the pre-existing document usable; retry/recovery and compensation outcomes must be explicit.
3. **Accountable owner / consumers:** Persistence owns durable document/DB commit and recovery. E6 owns AssetId, metadata/bytes, registry, reference tracking and asset lifecycle. Command & History coordinates the operation; Core admits the candidate.
4. **Source-backed production gap:** Current backup flow embeds path-keyed Base64 assets; restore writes extracted files before saving the document. This is sequential behavior, not proof of atomic DB+file commit, ID-based asset resolution or rollback.
5. **Prerequisites / parallelization:** Core admission; CH lifecycle orchestration; E6 stage/verify/promote/compensate contract; canonical asset-reference graph; Persistence transaction/recovery design.
6. **Implementation boundary / later acceptance:** Persistence owns database durability; E6 owns asset bytes/IDs/lifecycle. Acceptance injects failures at every stage (read, decode, validation, staging, promotion, DB commit, finalization), verifies rollback/compensation, missing/corrupt assets, collisions, duplicate assets, exact reference closure, restore idempotence and pre-existing-data preservation.
7. **Unresolved decisions / gate:** Cross-resource transaction mechanism, staging location, orphan cleanup, deduplication policy, restore identity conflict and retry strategy remain OPEN. Require joint Persistence/E6/Command & History/Core contract review.

### PERS-PLAN-04 — Integrity, offline durability, backup portability and operational recovery

1. **Authority / level:** Hybrid storage direction and asset lifecycle decisions in the handoff; approved backup/restore boundaries; L2 baseline and L3 maturity where formally scoped.
2. **Required behavior / contract:** Preserve user data under offline operation, app restart, process death, storage pressure and recoverable failures. Define integrity checks, backup portability, retention boundaries, corrupt-record handling, recovery diagnostics and safe behavior when subscription/entitlement changes.
3. **Accountable owner / consumers:** Persistence; E6 owns media integrity and asset recovery; project owner defines retention/entitlement policy; Command & History consumes recoverable operation outcomes.
4. **Source-backed production gap:** Existing basic CRUD and backup tests do not establish crash recovery, revision integrity, offline interruption recovery, media integrity or measured failure-injection behavior.
5. **Prerequisites / parallelization:** PERS-PLAN-01…03; approved storage layout; E6 lifecycle; product retention policy. Threat/failure taxonomy and observability requirements can be documented in parallel.
6. **Implementation boundary / later acceptance:** Persistence proves DB-level durability/recovery; E6 proves media integrity; no subscription expiry may silently delete user data. Later acceptance includes process-kill/power-loss simulations, corrupt DB/asset handling, backup portability on a clean install, restore interruption, storage exhaustion, offline workflows and recovery logs.
7. **Unresolved decisions / gate:** Numeric durability/performance budgets, retention/cleanup rules, encryption/key handling, backup compatibility horizon and L3 diagnostics thresholds need explicit owner approval. Do not infer them from the existing implementation.

**Persistence exit disposition:** Basic SQLite CRUD is a limited existing foundation only. Core-gated accepted-state persistence, migration completeness, coordinated asset transactions and recovery remain OPEN.

---

## 5. Page Flow — final implementation definition

**Current source-audit disposition:** L1 partial; L2 NOT MET; L3 not assessable as approved scope. The inspected editor has question-height measurement and question-only page reflow, but no general cross-engine flow service. The current builder returns one segment and oversized questions are rejected; a hard page cap and fixed output assumptions remain concerns. These are static source observations.

### PF-PLAN-01 — Canonical page geometry and layout coordinate contract

1. **Authority / level:** REQ-PAGE-001/002 and E1 Page & Canvas boundary; Document Core owns Document/Page identity and order; L1.
2. **Required behavior / contract:** Define page dimensions, units, coordinate frames, margins, usable content region, page presets and conversion rules independently of viewport pixels and editor zoom. Page Flow consumes stable page identity/order from Core and E1's page-space geometry contract.
3. **Accountable owner / consumers:** Page Flow owns flow-area and pagination interpretation; E1 owns page-space/viewport transforms and interaction geometry; Core owns Page identity/order; PDF & Print consumes physical page boxes.
4. **Source-backed production gap:** The model stores page width/height, but the PDF export path forces A4 for every page. A complete shared page-unit, measurement and physical-output mapping contract is not evidenced.
5. **Prerequisites / parallelization:** Core page identity/order; E1 coordinate frame/units/precision; approved page presets/margins; PDF page-box contract. Unit/coordinate agreement can proceed in parallel with content measurement design.
6. **Implementation boundary / later acceptance:** Page Flow does not own viewport transforms or physical PDF rendering. Acceptance verifies non-A4 page sizes, portrait/landscape, mixed page sizes if supported, margins, page capacity and invariant conversion across editor, flow and PDF.
7. **Unresolved decisions / gate:** Canonical unit, precision, page preset catalog, margin ownership and whether mixed page dimensions are in release scope remain open until E1/Core/PDF agreement.

### PF-PLAN-02 — Cross-engine content measurement and flow protocol

1. **Authority / level:** REQ-PAGE-003 and cross-engine ownership map; E2 owns text shaping/measurement; E3–E5 own semantic object dimensions/projections; E6 supplies asset metadata; E7 owns question/part structure and semantic order. L1 minimum, L2 full approved content.
2. **Required behavior / contract:** Each content owner supplies deterministic layout constraints/measurement projections in agreed units. Page Flow composes these projections into page placements without reimplementing domain semantics or text shaping. Measurements must identify source revision/version and remain stable for identical inputs.
3. **Accountable owner / consumers:** Page Flow owns orchestration of page capacity and placement; each engine owns its measurement semantics. E1 consumes placements; PDF & Print consumes the resulting layout projection.
4. **Source-backed production gap:** Existing question layout uses local measurement for basic text; no break-aware E2 contract or general typed-content flow service for math, geometry, chemistry, assets and non-question content is evidenced.
5. **Prerequisites / parallelization:** PF-PLAN-01; E2 measurement/break opportunities; E3–E5 object bounds; E6 asset dimensions; E7 semantic block ordering; Core identities. Owner measurement contracts can proceed in parallel; integration requires common units and version binding.
6. **Implementation boundary / later acceptance:** Page Flow places owner-defined content; it does not parse formulas, shape Arabic, calculate geometry or reinterpret question marks. Acceptance uses deterministic fixtures per owner, mixed-content pages, font/scale changes, stale measurement responses and round-trip consistency.
7. **Unresolved decisions / gate:** Measurement API, asynchronous measurement/cancellation, cache invalidation, minimum/maximum constraints, baseline/grid alignment and unsupported-object behavior remain open for owner contract review.

### PF-PLAN-03 — Pagination, fragmentation, continuation and overflow

1. **Authority / level:** REQ-PAGE-003; REQ-Q-005 is proposed and must not be treated as approved; approved E7 semantic question identity/order; L1 basic pagination, L2 robust fragmentation.
2. **Required behavior / contract:** Determine page breaks from available capacity and owner-supplied break constraints. Preserve logical question/content identity across page fragments; represent continuation explicitly; avoid splitting atomic content; define deterministic overflow when an item cannot fit. Page fragments are visual/layout records, never replacements for semantic question/part identity.
3. **Accountable owner / consumers:** Page Flow; E7 owns question/part identity, hierarchy and semantic order; Core owns Document/Page identity; E1 owns placements and visual interaction.
4. **Source-backed production gap:** `_buildQuestionSegments()` currently returns one segment; oversized questions are rejected; existing reflow moves whole questions between pages and lacks a general fragmentation/overflow protocol.
5. **Prerequisites / parallelization:** PF-PLAN-01/02; E7 semantic structure and break constraints; Core graph identities; E1 placement contract. Basic whole-object pagination can be separately specified while fragmentation semantics are reviewed.
6. **Implementation boundary / later acceptance:** Page Flow owns fragment IDs/relationships only if explicitly approved, and must reference semantic owner IDs. It does not split or rewrite semantic text/math/chemistry source. Acceptance covers oversized content, legal/illegal breakpoints, continuation numbering, no lost/duplicated content, stable identity, reflow after edits and deterministic page assignment.
7. **Unresolved decisions / gate:** Whether and how questions, paragraphs, tables or typed objects may split; continuation labels; minimum fragment size; page balancing; manual page breaks; and user-directed move/reorder semantics remain OPEN. REQ-Q-005 stays PROPOSED unless separately approved.

### PF-PLAN-04 — Reflow invalidation, editing interaction and recovery

1. **Authority / level:** E1 preview/commit/cancel boundary; E7 semantic order; Core admission; L2 integrated lifecycle.
2. **Required behavior / contract:** Reflow is deterministic for a given accepted source revision and layout configuration. Edits invalidate only dependent measurements/layout; preview does not persist; commit produces one logical accepted mutation; cancel restores prior layout. Reflow failure must preserve last valid accepted state and expose diagnosable overflow.
3. **Accountable owner / consumers:** Page Flow owns layout recomputation and diagnostics; Command & History owns operation lifecycle; Core admission and Persistence own acceptance/durability.
4. **Source-backed production gap:** Existing reflow is coupled to editor mutation logic; no shared invalidation, revision-bound layout snapshot, cancellation or recovery contract is evidenced.
5. **Prerequisites / parallelization:** CH-PLAN-01; PF-PLAN-01…03; Core accepted revision; E1 interaction. Failure taxonomy and invalidation rules can be designed before implementation.
6. **Implementation boundary / later acceptance:** Page Flow must not persist document changes directly. Acceptance verifies deterministic reflow, incremental invalidation, cancel/no mutation, failed layout preserving prior accepted state, stale async result rejection and cross-page identity continuity.
7. **Unresolved decisions / gate:** Incremental versus full reflow strategy, cache policy, pagination determinism across platform/font versions and user override persistence remain open. Numeric performance budgets require measured baselines.

**Page Flow exit disposition:** Basic question-only measurement/reflow is partial evidence, not a general pagination system. L1 remains partial; L2 remains NOT MET; L3 remains not assessable as approved scope.

---

## 6. PDF & Print — final implementation definition

**Current source-audit disposition:** L1 partial; L2 NOT MET; L3 not established. Existing export creates visual PDF pages and passes PDF bytes to the print hand-off, and embeds project JSON/path-keyed Base64 assets for recovery. However, visible pages are rasterized editor captures, every page is forced to A4, and no independent canonical semantic renderer, searchable text/font parity or physical print acceptance is evidenced.

### OUT-PLAN-01 — Canonical accepted-state output input and renderer independence

1. **Authority / level:** REQ-PDF-001/003 and the shared ownership boundary; Core supplies accepted document state/version; Page Flow supplies layout; E1–E7 supply semantic/render projections. L1.
2. **Required behavior / contract:** Preview/export/print consume a stable accepted document revision and deterministic layout/output projections. Output must not depend on the active editor widget tree, viewport zoom, selection chrome, device screen resolution or transient camera state.
3. **Accountable owner / consumers:** PDF & Print. Inputs: Core, Persistence, Page Flow and E1–E7.
4. **Source-backed production gap:** Current export captures the editor widget through a RepaintBoundary path; PDF page content is represented as page PNGs. An independent renderer consuming canonical typed state is not implemented in the inspected source.
5. **Prerequisites / parallelization:** Core accepted snapshot/version; Persistence revision; Page Flow layout contract; owner semantic projections and E2 text shaping. Renderer architecture can be designed in parallel with engine output adapters.
6. **Implementation boundary / later acceptance:** PDF & Print owns output composition and rendering; it does not become an alternate editor or semantic authority. Acceptance renders the same accepted revision independent of viewport/device, checks reproducibility and verifies no transient UI artifacts.
7. **Unresolved decisions / gate:** Renderer technology, intermediate display list/document projection, deterministic font environment and preview architecture remain open pending comparative technical evaluation and license/SDK review.

### OUT-PLAN-02 — Hybrid content policy, semantic text/vector output and page boxes

1. **Authority / level:** REQ-PDF-001/002/003; E1–E5 semantic boundaries; REQ-PAGE-001/002. L1–L2.
2. **Required behavior / contract:** Define per-content output policy across Original+Overlay, Selective Reconstruction and Full Rendering, with explicit preservation/flattening rules. Text should remain semantically represented where supported; geometry/vector-capable content should use vector output; raster fallback must be explicit and bounded. Respect each source page's physical dimensions and page box.
3. **Accountable owner / consumers:** PDF & Print; E1–E5 provide typed render projections; Page Flow provides page layout and fragmentation.
4. **Source-backed production gap:** No integrated hybrid reconstruction policy was found. Current pages are raster captures placed on fixed A4 pages, regardless of stored source page width/height.
5. **Prerequisites / parallelization:** OUT-PLAN-01; PF-PLAN-01…03; E1 geometry; E2 text output; E3 math; E4 vector geometry; E5 chemistry projections; E6 assets. Per-engine adapters can be designed in parallel once the output contract is stable.
6. **Implementation boundary / later acceptance:** PDF & Print chooses output representation and composes page boxes; semantic owners remain responsible for content meaning. Acceptance covers searchable/selectable text where required, vector geometry, raster fallback quality, clipping, crop/media/trim boxes where applicable, mixed page sizes, margins and deterministic page count.
7. **Unresolved decisions / gate:** Exact hybrid policy per content type, PDF conformance target, selectable-text requirements, page-box policy and acceptable raster fallback thresholds remain open pending requirement-to-fixture review.

### OUT-PLAN-03 — Arabic shaping, fonts, mathematics, chemistry and assets fidelity

1. **Authority / level:** REQ-PDF-004 and engine-specific output contracts; L2 output integration.
2. **Required behavior / contract:** Ensure Arabic RTL/bidi and shaping, font fallback/embedding, glyph coverage, mathematical notation, chemistry formula/reaction layout, geometry paths and image resolution are consistent with semantic source and preview. Font and asset resolution must be deterministic and versioned.
3. **Accountable owner / consumers:** PDF & Print owns final output fidelity; E2 owns Arabic/text shaping; E3–E5 own semantic content; E6 owns asset IDs/bytes/metadata and integrity.
4. **Source-backed production gap:** Raster output does not establish embedded font correctness, searchable text, text extraction, shaping parity or vector fidelity. Existing asset embedding is path-keyed and does not prove the approved ID-based asset lifecycle.
5. **Prerequisites / parallelization:** E2 RTL/PDF shaping research and payload contract; E3–E5 output projections; E6 asset resolution; shared font catalog/embedding policy; PF layout. Owner test corpora can be developed in parallel.
6. **Implementation boundary / later acceptance:** PDF & Print verifies final composition and output; E2–E6 retain semantic/asset ownership. Acceptance requires Arabic/Latin mixed-script visual corpus, diacritics, fonts/glyph coverage, math/chemistry fixtures, geometry vector comparison, image DPI/crop/transparency and missing/corrupt asset handling.
7. **Unresolved decisions / gate:** Font licensing/embedding rights, fallback order, subset strategy, supported glyph corpus, color profile and image-resolution thresholds require explicit technical and product decisions.

### OUT-PLAN-04 — Preview/export/print parity, diagnostics and physical acceptance

1. **Authority / level:** REQ-PDF-003 and print hand-off requirement; L1 preview/export relationship, L2 parity, L3 operational maturity.
2. **Required behavior / contract:** Preview, saved/exported PDF and print hand-off must derive from the same accepted revision and layout. Diagnostics identify page/content failures; export is reproducible; errors do not mutate or corrupt the source document. Physical output must be evaluated at intended paper size and scale.
3. **Accountable owner / consumers:** PDF & Print; Page Flow, Persistence, Core and E1–E7 supply revision/layout/semantic inputs.
4. **Source-backed production gap:** Print hand-off through `Printing.layoutPdf` exists, but source audit did not establish physical printer fidelity. Existing integration test checks PDF signature, page count and attachment round-trip; it does not prove MediaBox/page dimensions, text extraction, font embedding, semantic parity or physical print.
5. **Prerequisites / parallelization:** OUT-PLAN-01…03; stable page boxes and layout; output test corpus; named target printers/paper where physical acceptance is required.
6. **Implementation boundary / later acceptance:** PDF & Print owns export and print diagnostics. Physical printer acceptance is a distinct evidence class and cannot be inferred from PDF generation or CI. Acceptance includes golden visual diffs, PDF structural inspection, text extraction, font inspection, page-box checks, repeatability, preview parity and physical 100% scale print measurements.
7. **Unresolved decisions / gate:** Supported printer environments, color/scale policy, output diagnostics schema, regression tolerance and physical acceptance devices/printers remain OPEN. Define thresholds from representative baselines, not guesses.

### OUT-PLAN-05 — Editable project portability and independent output retention

1. **Authority / level:** REQ-PDF-001 and approved lifecycle/retention boundaries; L1–L2.
2. **Required behavior / contract:** Keep editable project payload and visible PDF output as distinct deliverables with distinct validation and retention rules. Project restore must validate versioned document data and referenced assets; PDF retention must not be coupled to deletion of the editable project unless an explicit policy says so.
3. **Accountable owner / consumers:** PDF & Print owns PDF artifact; Persistence owns project backup/restore durability; E6 owns media lifecycle; project owner controls retention policy.
4. **Source-backed production gap:** Current PDF attachment contains project JSON and path-keyed Base64 assets, with partial restore support. This convenience attachment does not prove canonical project portability or semantic PDF output; the two deliverables need separate contracts.
5. **Prerequisites / parallelization:** Persistence backup/restore contract; E6 asset registry; Core schema/version policy; output artifact metadata and approved retention policy.
6. **Implementation boundary / later acceptance:** PDF & Print must not own project database restore; Persistence must not treat the PDF's visual pages as canonical editable state. Acceptance uses clean-install export/import, version mismatch, missing asset, corrupted attachment, output retention after project deletion and explicit separation of project versus PDF integrity results.
7. **Unresolved decisions / gate:** Exact attachment format/version, portability horizon, independent PDF retention duration and deletion semantics remain subject to owner-approved policy. Preserve the approved distinction; do not infer a new retention duration.

**PDF & Print exit disposition:** L1 partial; L2 NOT MET; L3 not established. Existing raster export and print hand-off are useful foundations but do not constitute semantic renderer or physical print acceptance.

---

## 7. Consolidated dependency and sequencing model

### 7.1 Primary dependency graph

```text
Engine owner contracts (E1–E7) ───────────────┐
                                              v
Command & History command envelope <──> Document Core admission
             |                                |
             └──────── operation context ─────┘
                              |
                              v
                 Persistence accepted commit
                              |
                 accepted revision/snapshot
                    /                 \
                   v                   v
              Page Flow           PDF & Print
                   |                   ^
                   └── layout/output ──┘
         E1–E7 semantic projections and E6 assets
```

The diagram is conceptual. It does not prescribe concrete APIs or imply that all systems must be implemented serially. Owner contracts and source audits can proceed in parallel; integrated acceptance cannot bypass prerequisites.

### 7.2 Design work that can proceed in parallel

- Command envelope, operation taxonomy and history policy draft.
- Persistence revision/CAS/commit-verifier and migration framework design.
- E6 asset staging/verification/compensation contract.
- E1 page coordinate/units contract and Page Flow page geometry.
- E2 text measurement/break and output shaping contracts.
- E3–E5 semantic measurement/output projections.
- E7 question/part identity/order and permitted break constraints.
- PDF renderer technology evaluation, font/asset strategy and golden corpus design.

### 7.3 Integrated prerequisite order

1. Reconfirm approved ownership and requirement status; preserve proposed requirements as proposed.
2. Agree Core candidate/admission and immutable accepted-state identity/version.
3. Agree Command & History operation envelope and preview/commit/cancel semantics.
4. Agree Persistence exact-candidate commit, revision, stale-write and recovery handshake.
5. Agree E6 asset staging and E7 semantic identity/order/copy/delete contracts.
6. Agree E1–E5 typed geometry/measurement/output projections and Page Flow fragmentation/layout contract.
7. Agree PDF & Print accepted-state input, page boxes, semantic/vector/raster policy and output fidelity contract.
8. Produce integrated test corpus and owner-specific acceptance plans.
9. Only after separate authorization, implement, execute tests and collect CI/device/PDF/physical-print evidence.

### 7.4 Critical path and concurrency controls

- Core admission and Persistence commit verification form a critical integrity path.
- Command & History depends on Core and Persistence for accepted mutation semantics; its envelope/history design can be prepared earlier, but production acceptance cannot.
- Page Flow depends on Core identity/order, E1 coordinates, E2–E7 semantic/measurement contracts and must not invent their meanings.
- PDF & Print depends on accepted-state identity, Page Flow layout and engine projections; it can evaluate renderer candidates in parallel but cannot close output fidelity before these contracts exist.
- No direct database save path may be accepted as a substitute for the agreed admission/command boundary.
- No screenshot of the editor viewport may be treated as proof of canonical semantic PDF rendering.
- No authored test is a passed test without a recorded execution result.

---

## 8. Cross-system evidence and acceptance ledger

| System | Existing source evidence | Authored tests / specifications | Missing acceptance evidence |
|---|---|---|---|
| Command & History | Direct UI mutation/save paths; no common command/history API found | No executed command/history suite established by this audit | Command envelope, undo/redo, grouping/coalescing, import/restore integration, no-bypass trace, failure compensation |
| Persistence | SQLite CRUD; basic v1→v2 grade-column migration; path-keyed backup/restore | `test/exam_database_test.dart` authored; execution not verified | Core receipt-gated exact commit, revision/CAS, domain migrations, atomic DB+asset restore, crash/failure injection, authentic legacy corpus |
| Page Flow | Basic question measurement and whole-question page reflow; segment builder returns one segment | `test/question_layout_test.dart` authored for line/wrap/basic style measurement | General typed-content measurement, fragmentation/continuation, overflow, deterministic reflow, page geometry parity |
| PDF & Print | Raster page capture; fixed A4 PDF pages; print hand-off; project JSON/asset attachment | `test/exam_pdf_export_integration_test.dart` authored for signature/page count/attachment round-trip | Independent semantic renderer, vector/selectable text, fonts, correct page boxes, golden corpus, physical print and preview parity |

### 8.1 Mandatory evidence envelope

Every later acceptance record must identify:
- system and criterion/work-package ID;
- exact requirement/owner authority and status;
- repository, branch and exact commit SHA;
- source path/API/contract version;
- exact test/procedure and command/workflow;
- platform, runtime, device/printer and relevant configuration;
- input fixture/document identity and version;
- expected versus actual result;
- artifacts/logs/screenshots/PDF hashes where applicable;
- failure, limitation and untested conditions;
- accountable owner disposition.

### 8.2 Minimum integrated acceptance scenarios

1. Edit a typed object, preview, cancel, and prove no canonical mutation or persistence write occurred.
2. Commit one logical edit; prove one command, one Core admission result and one exact Persistence revision.
3. Attempt a raw/unadmitted database write and stale/replayed commit; prove rejection.
4. Undo and redo a cross-engine operation; prove semantic identity, references and accepted revisions remain consistent.
5. Import/restore with assets; inject failures before/after asset staging and database commit; prove compensation and preservation of prior data.
6. Reorder/duplicate/delete questions; prove E7 semantic identity/order and Core graph integrity.
7. Reflow oversized/mixed content; prove no loss/duplication, valid continuation and deterministic page placement.
8. Export the same accepted revision at different viewport sizes/zoom levels; prove output independence from editor viewport.
9. Verify source page dimensions, page boxes, Arabic shaping, fonts, math/chemistry, geometry vectors and asset quality.
10. Inspect generated PDF structurally and visually, then perform physical print at 100% scale on named hardware.
11. Reopen/restore exported project on a clean install and verify editable project integrity independently from PDF artifact integrity.
12. Repeat failure/recovery cases on exact release candidates and preserve all evidence provenance.

No scenario above is claimed passed.

---

## 9. Material unresolved decisions and deferral register

| Open item | Accountable owner(s) | Potential impact | Resolution gate | Current disposition |
|---|---|---|---|---|
| Command envelope, IDs, idempotency and candidate binding | Command & History + Core + Persistence | API and sequencing | Joint contract review | OPEN |
| Undo/redo persistence, retention and coalescing rules | Command & History + project owner | Product scope and history architecture | Explicit history policy | OPEN; L3 not inferred |
| Restore conflict and duplicate identity semantics | Command & History + Core + E6 + E7 + Persistence | Identity and asset correctness | Lifecycle owner contract | OPEN |
| Commit receipt, CAS/revision and retry protocol | Persistence + Core | Integrity and concurrency | Exact accepted-candidate handshake | OPEN |
| Supported legacy versions and authentic corpus | Project owner + Persistence + Core + domain owners | Compatibility claims and migration scope | Provenance-backed corpus/owner mapping | OPEN |
| Cross-resource DB/asset transaction and compensation | Persistence + E6 + Command & History | Restore atomicity/recovery | Joint failure protocol | OPEN |
| Canonical page unit/precision and margins | E1 + Core + Page Flow + PDF & Print | Geometry and physical output | Coordinate/page contract | OPEN |
| Text/typed-content measurement and breakpoints | E2–E7 + Page Flow | Pagination fidelity | Owner-specific measurement declarations | OPEN |
| Fragment identity and allowed split rules | Page Flow + E7 + Core + E2–E5 | Semantic continuity | Explicit content fragmentation policy | OPEN |
| Renderer architecture and hybrid output policy | PDF & Print + E1–E7 | Fidelity, editability, technology | Comparative PoC and requirement trace | OPEN |
| Font embedding/licensing and fallback | PDF & Print + E2–E5 | Arabic/math/science output | Font corpus/license audit | OPEN |
| Physical printer/device matrix and tolerances | PDF & Print + project owner | Release acceptance | Measured baseline and named hardware | OPEN |
| Numeric performance/recovery budgets | Each system owner + project owner | L3 readiness | Baseline measurements and explicit approval | Deferred; do not invent thresholds |

A deferred decision remains a real gate at the relevant later stage. Deferral is not approval and does not permit implementation to guess.

---

## 10. System status and stopping criteria

### 10.1 Current technical status

| Shared system | L1 | L2 | L3 | Overall |
|---|---|---|---|---|
| Command & History | NOT MET | NOT MET | NOT ASSESSABLE AS APPROVED SCOPE | OPEN |
| Persistence | PARTIAL basic CRUD only; accepted-state gate NOT MET | NOT MET | NOT ESTABLISHED / scope not approved | OPEN |
| Page Flow | PARTIAL question-only flow | NOT MET | NOT ASSESSABLE AS APPROVED SCOPE | OPEN |
| PDF & Print | PARTIAL raster export/print hand-off | NOT MET | NOT ESTABLISHED | OPEN |

### 10.2 Audit-definition stopping test

This document is sufficient for execution planning only when:
- each of the four systems has explicit material work packages;
- every package has all seven definition fields;
- authority/status and L1/L2/L3 distinctions are preserved;
- accountable owners and consumer boundaries are unambiguous;
- production gaps are tied to inspected source observations;
- dependencies and parallelizable work are identified;
- later acceptance evidence is concrete and provenance-bound;
- unresolved decisions have named owners and resolution gates;
- no authored, executed, device, PDF or print evidence is conflated;
- this standalone document is internally complete and its own status/limitations are explicit; its existence does not depend on being embedded in, appended to, or incorporated into the shared-system register.

**Target disposition:** `AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING THE FOUR SHARED-SYSTEM DEFINITION AUDIT` once the cross-document verification is complete.

This stopping disposition is not technical closure. All four systems remain OPEN until their separately authorized design, implementation and evidence gates are met.

---

## 11. Relationship to other controlling documents

- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — controlling shared-system inventory, source audit, evidence ledger and owner boundaries.
- `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` — Core admission, identity, serialization and accepted-state hand-off boundary.
- `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` — Core criteria, source trace and technical open items; not reopened here.
- `PROJECT_HANDOFF_AND_CONTINUITY.md` — project continuity, phase boundary and current next task.
- Engine research artifacts for E1–E7 — owner-specific semantic, coordinate, measurement and output contracts.

Where a source document contains an older or provisional statement, use its latest explicitly controlling section and preserve the recorded approval state. This matrix does not override owner-approved requirements or promote proposed scope.

---

## 12. Final disposition

**Four-system definition scope:** Command & History, Persistence, Page Flow and PDF & Print.

**Document Core:** excluded from this document; its audit-definition track remains stopped at execution-planning sufficiency. Technical Core status remains OPEN and its admission contract remains a prerequisite.

**Phase 2:** remains in progress. Phase 3 has not started.

**Implementation and verification:** not authorized or performed by this document.

**No closure claim:** none of the four shared systems is technically closed; L1/L2 gaps and L3 scope limitations remain as stated.

**Next controlled action:** use this independent document as the planning basis for selecting the first bounded system audit under the dependency order defined herein. Maintain the shared-system register and Document Core matrix as separate records; do not merge this document into either one.


## 13. Cross-document integration completeness review — Round 24 (2026-12-01)

**Inspection baseline:** branch phase-2-engine-map, HEAD 9837cecab9f286a419cafd66ad7d9b4b2a93e8bf. The review reconciled this definition with the five-system register, Document Core matrix, seven-engine register and project handoff. The branch tree contains 139 entries; the actual standalone definition path is this file.

### Result — bounded planning sufficiency, not integrated contract closure

- The five-system responsibility map is sufficiently defined at the system-scope and architectural ownership level for planning: Document Core owns final candidate admission and document-wide integrity; Command & History coordinates logical mutation/history; Persistence owns durable accepted-state storage/revision/recovery; Page Flow owns pagination, placement/fragment orchestration and reflow; PDF & Print owns output projection/rendering/print fidelity.
- The four remaining systems have 16 defined work packages (CH 3, Persistence 4, Page Flow 4, PDF & Print 5). The Document Core matrix contributes eight implementation-definition packages. These packages consistently state authority, behavior, owner/consumers, observed gap, prerequisites/parallelism, acceptance and unresolved decisions.
- E1–E7 responsibilities are represented across the Core typed-payload matrix and the engine-specific cross-boundary sections. Examples include E1 page-space/camera, E2 text source/shaping/measurement, E3 mathematical semantics, E4 geometry semantics/vector data, E5 chemistry semantics, E6 asset identity/bytes/lifecycle, and E7 question identity/order/marks. E4's dependency matrix and E5's integration specification are explicitly owner-approved at specification level; E6/E7 records provide detailed boundaries. These approvals do not prove implementation or integration.

### Remaining completeness gap — no single edge-level integration ledger

The cross-system diagram is explicitly conceptual, while DEP-CS-001…010 remain hypothesis records in the shared register. The engine register contains substantial pairwise boundaries, but they are distributed across sections and are not reconciled into one edge-level ledger for every applicable shared-system ↔ E1–E7 interface. For each applicable edge, the consolidated ledger still needs to identify: direction; owner and consumer; exact input/output or projection; identity/version/revision binding; mutation versus read-only behavior; failure and recovery propagation; dependency classification; acceptance scenario; and evidence reference. Do not manufacture all 35 possible system/engine pairs: record only evidenced or required applicable edges and mark the rest Not applicable with rationale or Unverified.

### Critical unresolved integration contracts

1. **Core ↔ Persistence ↔ Command & History:** exact admitted-candidate binding, durable commit/revision proof, commit-indeterminate recovery, post-commit History publication and retry/idempotency remain open. G3 blockers remain open; Command & History stays PHASE HOLD.
2. **E1–E7 ↔ Command & History:** engine-specific inverse/replay and compound-operation declarations are not replaced by the general statement that engines supply inverses. Actual owner declarations remain 0/7.
3. **E1–E7 ↔ Page Flow:** common units/revision-bound measurement inputs, per-engine break constraints, fragment identity/continuation and failure/cancellation semantics remain to be reconciled. REQ-Q-005 remains proposed and must not be promoted by implication.
4. **E1–E7 ↔ PDF & Print:** renderer-neutral projections, accepted snapshot selection, per-content hybrid/raster/vector policy, page-box mapping, fonts/assets and output tolerances remain unresolved. The current raster/A4 path is source evidence, not semantic PDF acceptance.
5. **Persistence ↔ E6 assets:** DB/file atomicity, staging, promotion, compensation and recovery remain unresolved; current path-based sequential restore is not a cross-store transaction.

### Evidence classification and disposition

- **Approved architectural boundaries:** use the owner-approved decisions and exact controlling sections cited in the Core and engine registers; do not generalize an approval beyond its stated scope.
- **Conceptual/target relationships:** lifecycle diagrams and proposed integration flows are design targets, not proof of production call paths.
- **Source-observed behavior:** the bounded Round 23 source review records direct/raw save paths, path-based asset handling, editor-coupled page reflow and raster/A4 PDF export. Those findings are limited to inspected source paths.
- **Unverified behavior:** runtime failure recovery, concurrent commit behavior, complete cross-engine integration, device behavior, semantic PDF fidelity and physical printing remain unverified unless separately evidenced.

**Audit assessment:** SYSTEM SCOPE & OWNERSHIP MAP — SUFFICIENT FOR PLANNING; EDGE-LEVEL INTEGRATION / DEPENDENCY MAP — PARTIAL, NOT CLOSED. This is a review assessment only. It does not change requirement statuses, owner decisions, L1/L2/L3 gates, G3 blockers, the 0/7 owner-attestation count, or any implementation hold. No production code, schema, API, migration, test, CI/build, device, PDF or print work was performed or authorized.

**Bounded next action:** create and reconcile the single edge-level integration ledger described above from the existing Core and E1–E7 records. Reuse existing evidence; do not repeat broad Command & History discovery or invent runtime dependencies. Reassess only the specific edges whose missing contract could change scope, ownership, sequencing or acceptance.


## 14. Consolidated integration edge ledger — Round 25 (2026-12-01)

The applicable cross-system/engine relationships are now consolidated in `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`. It is the navigation and reconciliation record for direct, mediated and conditional edges between the five shared systems and E1–E7, plus the shared-system dependency spine.

The ledger deliberately does not treat every system/engine pair as a direct call path. In particular, E1–E5 and E7 canonical payloads reach Persistence only through the Core-admitted candidate; E6 has a separate conditional file/catalog cross-store lifecycle edge. E6↔Page Flow remains conditional/provisional pending owner confirmation of whether asset intrinsic dimensions are a direct measurement input or mediated through E1/E7.

**Round 25 assessment:** edge inventory first consolidated pass complete; edge-contract maturity PARTIAL; production integration unverified except bounded source observations already recorded in Round 23. No API/schema is frozen, no formal requirement or maturity status changes, no G3 blocker is closed and no production implementation is authorized. The ledger identifies the bounded next reconciliation order: Core/Command & History/Persistence plus E6 side effects, followed by owner declarations for Page Flow and PDF & Print.
