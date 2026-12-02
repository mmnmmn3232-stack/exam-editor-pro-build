# Phase 2 — Shared-System ↔ Engine Integration Edge Ledger

**Date:** 2026-12-01  
**Branch:** `phase-2-engine-map`  
**Baseline HEAD before this ledger:** `bb597f3c531a4f6de5078722737d1e079a783cc0`  
**Status:** DETAILED SPECIALIST EDGE LEDGER — FINAL FIVE-SYSTEM RECONCILIATION COMPLETE (3/3); historical edge evidence and technical verification obligations remain distinct/open  
**Purpose:** Reconcile applicable interfaces between the five shared architectural systems and E1–E7 into one traceable edge ledger.  
**Authority:** Existing owner-approved decisions and controlling architecture records only. This document records and cross-references them; it does not create new owner decisions, freeze APIs/schemas, change requirement states, or authorize implementation.

---

## 1. Governing interpretation

The five shared systems are Document Core, Command & History, Persistence, Page Flow, and PDF & Print. They are not additional engines. E1–E7 retain their domain responsibilities.

This ledger distinguishes:

- **Direct edge:** the two parties exchange an owner-defined request, result, projection, resource or lifecycle operation.
- **Mediated edge:** an engine's canonical payload reaches the shared system only inside a Document Core-admitted candidate or another named shared boundary. It is not permission for the engine to call Persistence directly.
- **Conditional edge:** applicable only when the relevant content/resource exists.
- **No direct edge:** the relationship is deliberately mediated elsewhere; absence of a direct interface is a boundary, not a missing feature.

### Evidence/status vocabulary

| Label | Meaning |
|---|---|
| **APPROVED PRINCIPLE** | Explicit owner-approved architectural boundary, within its stated scope |
| **APPROVED SPECIFICATION** | Owner-approved detailed specification/acceptance definition; not implementation evidence |
| **DOCUMENTED TARGET** | Defined target relationship or work-package requirement; approval/implementation may remain open |
| **PROVISIONAL** | Draft or candidate contract requiring owner/peer reconciliation |
| **UNVERIFIED** | No sufficient contract, source path or executed integration evidence to establish behavior |
| **BLOCKED** | A known unresolved dependency prevents the relevant gate from passing |

A row may have an approved principle and still have an unverified API, implementation or runtime behavior. “Acceptance” below means the required future proof, not a claim that it has passed.

## 2. Non-negotiable boundary rules

1. Document Core alone admits/rejects the canonical document candidate. Engine owners validate their domain payloads; Core validates document-wide structure, identity and reference integrity.
2. Command & History coordinates logical user operations, grouping, preview/commit/cancel, undo/redo and replay. It does not replace Core admission or Persistence durability.
3. Persistence stores only the exact Core-admitted candidate and owns durable revision/commit/recovery. Engines do not write directly to the database.
4. E1 owns page-space/camera/interaction. Camera, selection, gesture preview and editor overlays are transient and are not canonical document payloads.
5. Page Flow coordinates measurements, page capacity, placement, fragmentation, continuation and reflow. It does not redefine engine semantics or mint replacement semantic identities.
6. PDF & Print consumes a known accepted document revision plus Page Flow layout and engine-owned render projections. It must not use viewport/camera/editor screenshots as the canonical semantic source.
7. E6 owns AssetId, bytes, metadata and asset lifecycle. E7 owns the semantic relationship/order of assets inside questions. Core validates document references; Persistence coordinates durable document state; PDF & Print owns output composition.
8. A proposal, diagram, authored test or owner-approved specification is not proof of production call paths, passing tests, Android behavior, PDF fidelity or physical printing.

---

## 3. Shared-system ↔ engine edge ledger

### 3.1 Document Core edges

**System authority:** Core owns final admission, document-wide invariants, canonical Document/Page identity and accepted-state identity. Each engine remains responsible for its own typed payload and domain validator.

| Edge ID | Direction / mode | Owner → consumer | Contract data and invariants | Failure / recovery obligation | Status and acceptance evidence required |
|---|---|---|---|---|---|
| CORE-E1 | E1 → Core; direct candidate contribution | E1 → Document Core | Page-space element geometry, persisted placement where part of the candidate, stable engine-owned element identity, typed E1 payload/version. Camera, viewport transform, selection, handles and previews are excluded. | Invalid/stale geometry or broken page reference rejects the candidate; cancel leaves accepted state unchanged. | **APPROVED PRINCIPLE** for Core authority; E1 coordinate frame/unit/precision and full typed payload remain **PROVISIONAL**. Prove round-trip, page-boundary/reference checks, transient-state exclusion and rejected-candidate immutability. |
| CORE-E2 | E2 → Core; direct candidate contribution | E2 → Document Core | Canonical text source, TextBlock/TextRun structure, direction/style/font metadata, payload version and E2 domain-validation declaration. Rendered glyphs/DOM are projections, not source. | Malformed/unsupported payload or stale edit cannot replace canonical text; preserve legacy v1 values without silent reinterpretation. | TextBlock + TextRun model and minimum PoC decisions are owner-approved at specification level; final typed Core adapter/validator contract and executable integrated proof remain open. Prove source-preserving round-trip, RTL/bidi invariants and rejection behavior. |
| CORE-E3 | E3 → Core; direct candidate contribution | E3 → Document Core | Typed math/matrix source, stable object identity, payload version and E3 mathematical-domain validity. WebView/rendered output is not canonical source. | Invalid/stale math mutation is rejected without altering accepted source; renderer failure cannot erase source. | **DOCUMENTED TARGET**; exact payload/version/validator declaration remains owner contract work. Prove typed round-trip, domain validation and stale-result rejection. |
| CORE-E4 | E4 → Core; direct candidate contribution | E4 → Document Core | Typed geometric entities, relations, constraints, measurements and stable geometry IDs; E4 validates geometric meaning while Core validates envelope/graph integrity. | Invalid geometry or dangling references reject the whole candidate; previews do not enter canonical state. | E4 dependency/integration matrix is **APPROVED SPECIFICATION**; concrete Core typed adapter and execution remain open. Prove identity, reference closure, geometric-validator handoff and atomic rejection. |
| CORE-E5 | E5 → Core; direct candidate contribution | E5 → Document Core | Typed chemical formula/equation/structure source, stable object identity, question/content relationship, schema/parser/provenance versions and validation metadata. Scientific warnings remain advisory under approved policy; structural admission is separate. | Stale async results/corrections cannot overwrite newer source; rejection leaves accepted source unchanged; renderer/WebView failure is non-destructive. | E5 cross-component integration and E5-I01…I20 are **APPROVED SPECIFICATION** only. Prove typed round-trip, version/context binding, warning-vs-invalid distinction and no direct component persistence. |
| CORE-E6 | E6 ↔ Core; conditional direct reference/validation edge | E6 → Core; Core → E6 | E6 issues stable AssetId and owns bytes/metadata/variants/reference lifecycle; document candidate carries stable references, not absolute paths as sole identity. Core checks reference closure and document graph; E6 resolves asset availability/integrity. | Missing/unregistered/corrupt asset reference must not be admitted as a valid canonical reference; failed/cancelled operations clean staged assets; restore validates/stages before document reference commit. | E6 asset identity/lifecycle principles and L1/L2/L3 allocation are owner-approved at specification level. Concrete ID/catalog/transaction details remain open. Prove hash/ID/reference integrity, staged rollback, restore and missing/corrupt handling. |
| CORE-E7 | E7 → Core; direct semantic graph contribution | E7 → Document Core | Stable Question/Part/Content Block IDs, parent-child links, semantic order, marks/grade ownership, question-to-page-fragment relationships and typed payload references. Display numbers/indexes/coordinates are not identity. | Stale/invalid question changes reject without changing IDs, hierarchy or marks; copy uses defined new-ID/reference mapping; reorder changes order only. | **APPROVED PRINCIPLE** for identity/ownership boundaries; detailed typed graph and grade mapping remain contract work. Prove stable IDs, integer mark ownership, reorder/move/reflow, legacy migration and round-trip. |

**Core-wide unresolved contract items:** exact typed payload envelopes and owner validator declarations; applicability-manifest inputs; immutable candidate/receipt binding; Core–Persistence commit verifier; stable Page ID migration; and full graph/reference closure. The logical contract must not be mistaken for a frozen API or physical schema.

### 3.2 Command & History edges

**System authority:** Command & History owns the logical operation lifecycle. The engine owns the domain operation and inverse/replay meaning. Core alone accepts canonical state; Persistence alone proves durable commit.

| Edge ID | Direction / mode | Owner → consumer | Contract data and invariants | Failure / recovery obligation | Status and acceptance evidence required |
|---|---|---|---|---|---|
| CH-E1 | E1 → CH; direct intent | E1 → Command & History | Completed page-space move/resize/placement intent, target identity, before/after domain values and gesture grouping. Camera/pan/zoom/selection/preview do not create document history entries. | Cancel produces no command; failed Core admission restores the previous accepted placement; undo/redo must restore exact placement without replaying transient camera state. | General boundary is documented; E1-specific inverse/replay owner declaration remains **UNVERIFIED**. Required: owner declaration plus move/resize/group/cancel/undo/redo tests. |
| CH-E2 | E2 → CH; direct intent | E2 → Command & History | Text insertion/deletion/format/structure changes, source identity, operation grouping and reversible source delta. Caret/selection/IME composition preview are transient. | Cancel/composition abort creates no permanent command; rejected/stale edit preserves prior source; undo/redo restores text and style semantics. | E2 editing model/PoC is specification-level evidence; engine-specific inverse/replay declaration and integrated history proof remain open. |
| CH-E3 | E3 → CH; direct intent | E3 → Command & History | Typed math/matrix edit intents, stable object identity, canonical source delta and domain-specific inverse/replay information. | Failed validation or stale calculation cannot commit; undo/redo restores source, structure and related object identity, not merely rendered output. | **UNVERIFIED** owner inverse/replay declaration; require typed operation inventory and executable undo/redo evidence. |
| CH-E4 | E4 → CH; direct intent | E4 → Command & History | Geometry construction/edit/delete/constraint intents, dependency-aware operation grouping, stable entity references and inverse/replay data. | Undo/redo must preserve dependent constructions/constraints or return a defined failure; no half-applied geometric graph. | E4 shared mutation/history boundary is **APPROVED SPECIFICATION**; concrete command/inverse inventory and owner declaration remain open. |
| CH-E5 | E5 → CH; direct intent | E5 → Command & History | Typed chemistry insertion/replacement, accepted balance/correction proposal, teacher-intent decisions and compound C1–C4 action grouping. Previews and unaccepted suggestions are non-mutating. | Rejected proposal is no-op; accepted compound action is one coherent reversible operation where specified; stale validator output cannot overwrite newer source. | E5 integration workflow is **APPROVED SPECIFICATION**; engine-specific inverse/replay declaration and executable compound-history proof remain open. |
| CH-E6 | E6 ↔ CH; conditional direct side-effect edge | E6 ↔ Command & History | Import/replace/delete/restore operations coordinate staged bytes, AssetId/reference changes, history retention and cleanup. Preview/cancel creates no permanent document reference. | Undo must retain bytes needed to restore a reference; failed/cancelled staging is cleaned safely; orphan cleanup waits for reference/history checks; compound file/document operation needs compensation. | E6 lifecycle allocation is owner-approved at specification level; exact cross-resource transaction/inverse protocol remains **BLOCKED** by CH-G3-04 and Persistence/E6 contract work. |
| CH-E7 | E7 → CH; direct intent | E7 → Command & History | Question create/edit/move/reorder/copy/delete and image/content relation intents; grouping must preserve question/part identity, semantic order and mark ownership. | Rejected operation leaves question graph/marks/assets unchanged; undo/redo restores entire logical question operation; copy regenerates IDs per policy. | E7 ownership and operation intents are documented; engine-specific inverse/replay declaration remains **UNVERIFIED**. Require owner declaration and multi-question/compound-asset history tests. |

**CH gate note:** the seven-engine owner declaration count remains 0/7 in the latest recorded G3 review. The five G3 blockers remain open; -01, -02 and -05 are critical. Command & History remains PHASE HOLD. This ledger does not resolve those blockers.

### 3.3 Persistence edges

**System authority:** Persistence commits only the exact Core-admitted immutable candidate, owns durable DocumentRevision and recovery. Engine payloads reach Persistence through Core's accepted document representation; this is a mediated boundary, not direct engine database access.

| Edge ID | Direction / mode | Owner → consumer | Contract data and invariants | Failure / recovery obligation | Status and acceptance evidence required |
|---|---|---|---|---|---|
| PERS-E6 | E6 ↔ Persistence; conditional direct cross-store edge | E6 ↔ Persistence, coordinated with Core and Command & History | Asset catalog metadata, stable AssetId, managed bytes/variants, hashes, manifest and document-reference consistency. Persistence owns database transaction/revision; E6 owns file bytes/catalog lifecycle. | Stage and verify assets before references become durable; define promotion/compensation, commit-indeterminate reconciliation, restore atomicity, orphan protection and crash recovery. Never leave accepted document references to absent/unregistered bytes. | **APPROVED PRINCIPLE** for split ownership; concrete cross-store transaction/recovery is **BLOCKED / UNVERIFIED**. Round 23 source spot-check found restore writes extracted files before SQLite save in the inspected path, without evidenced unified transaction/compensation. Require fault-injection at every stage and clean restore proof. |

**Explicit no-direct-edge rule for PERS-E1/E2/E3/E4/E5/E7:** these engines do not call Persistence or write SQLite. Their versioned canonical payloads are included in the candidate admitted by Core; Persistence stores the exact accepted snapshot. Payload serialization/version migration remains the engine/Core contract, while database revision/transaction/migration remains Persistence-owned. Any direct engine-to-database route is a bypass to be removed or reconciled, not an intended integration edge.

### 3.4 Page Flow edges

**System authority:** Page Flow coordinates page capacity, measurement aggregation, pagination, fragmentation, continuation and reflow. It consumes engine-owned measurements and semantic constraints; it does not reinterpret domain content or replace semantic identity with fragment identity.

| Edge ID | Direction / mode | Owner → consumer | Contract data and invariants | Failure / recovery obligation | Status and acceptance evidence required |
|---|---|---|---|---|---|
| PF-E1 | E1 ↔ Page Flow; direct geometry/layout edge | E1 ↔ Page Flow | Canonical page bounds, coordinate frame/unit, page-space placement and layout constraints. E1 owns viewport/camera and visual interaction; Page Flow owns page assignment/fragment orchestration. | Camera/viewport changes cannot alter canonical page geometry; cancel restores prior layout; stale layout result must not replace a newer revision. | **DOCUMENTED TARGET**; E1 origin/axis/unit/precision and common page geometry remain open. Require transform/placement, mixed page size, resize and stale-layout tests. |
| PF-E2 | E2 ↔ Page Flow; direct measurement edge | E2 → Page Flow | Text source revision, shaped/measured bounds, line metrics, paragraph direction and legal break opportunities under explicit width/font/style constraints. E2 owns shaping and measurement semantics. | Stale measurement is discarded; unsupported shaping/measurement reports a bounded error; reflow must not mutate text source. | E2 owns text shaping/measurement; shared measurement protocol, units, async cancellation and cache invalidation remain open. Require Arabic/RTL, font/width changes, legal breaks and deterministic reflow fixtures. |
| PF-E3 | E3 ↔ Page Flow; direct measurement edge | E3 → Page Flow | Typed math/matrix bounds, layout constraints and any atomic/non-splittable break constraints; source/model revision accompanies measurement. | Stale renderer/measurement response cannot replace newer content; overflow is explicit and canonical source remains unchanged. | **DOCUMENTED TARGET**; exact measurement/break adapter and atomicity rules remain open. Require oversized math, mixed text/math, scale and reflow continuity cases. |
| PF-E4 | E4 ↔ Page Flow; direct measurement/placement edge | E4 ↔ Page Flow | Geometry bounds, anchors, labels/attachments and domain constraints; E4 owns geometry meaning, Page Flow owns page capacity and fragment placement. | Reflow cannot rewrite geometric semantics or detach labels/constraints; illegal split is rejected or reported as overflow. | E4 dependency matrix is **APPROVED SPECIFICATION**; Page Flow adapter, common units and fragment policy remain open. Require constrained geometry across page boundaries and stable IDs. |
| PF-E5 | E5 ↔ Page Flow; direct measurement/semantic-order edge | E5 ↔ Page Flow | Typed chemical object dimensions, inline boundaries and source/model version; E7 retains question semantics/order while Page Flow places the result. | Stale chemistry measurement is rejected; unsupported/oversized content produces diagnostics, not source mutation or silent truncation. | E5 integration specification is **APPROVED SPECIFICATION**; unified cross-engine measurement/break protocol remains open. Require mixed Arabic/Latin/chemical content, width changes and stale async results. |
| PF-E6 | E6 → Page Flow; conditional resource-measurement edge | E6 → Page Flow | Resolved asset metadata needed for intrinsic dimensions/orientation or a stable missing/corrupt state; bytes remain E6-owned and question relation remains E7-owned. | Missing/corrupt assets must not produce guessed dimensions or silent reference loss; reflow reports deterministic placeholder/overflow behavior according to a future approved policy. | **CONDITIONAL / PROVISIONAL**: asset dimension hand-off is implied by resource use but its exact Page Flow interface is not established. Confirm whether this is a direct edge or mediated through E1/E7; do not freeze until owner review. |
| PF-E7 | E7 ↔ Page Flow; direct semantic-flow edge | E7 ↔ Page Flow | Ordered logical questions/parts/content blocks, page-flow intents, allowed break constraints and mapping from visual fragments back to stable semantic IDs. Display numbering derives from semantic order and continuation policy. | No lost/duplicated content across fragments; rejected reflow preserves prior accepted graph; fragment IDs never replace Question/Part identity. | **DOCUMENTED TARGET**; E7 owns identity/order and Page Flow owns fragmentation. REQ-Q-005 remains PROPOSED. Split rules, continuation labels, minimum fragment size and manual breaks remain unresolved. |

### 3.5 PDF & Print edges

**System authority:** PDF & Print owns canonical output projection/composition, page boxes, fonts/resources, export and print mechanics. It consumes the accepted revision and Page Flow result plus semantic projections from engine owners. Output failure must not mutate source state.

| Edge ID | Direction / mode | Owner → consumer | Contract data and invariants | Failure / recovery obligation | Status and acceptance evidence required |
|---|---|---|---|---|---|
| OUT-E1 | E1 → PDF & Print; page-geometry projection | E1 → PDF & Print, via canonical page/layout data | Page-local placement and page geometry required for output. Viewport, camera, zoom, pan, selection handles, overlays and screen pixels are excluded. | Output must be invariant to viewport/device resolution; missing placement/page data is diagnosed, not inferred from screen capture. | **DOCUMENTED TARGET**; page units/boxes and independent renderer remain open. Current inspected path uses RepaintBoundary raster captures; this is not semantic output proof. |
| OUT-E2 | E2 → PDF & Print; semantic text projection | E2 → PDF & Print | Canonical text source, paragraph/run order, RTL/bidi/shaping metadata, styles and font requirements; PDF & Print owns page composition/font embedding. | Font/glyph/shaping failure is explicit; source text remains intact; no silent rasterization as a substitute for required selectable/searchable text. | E2 text model and comparison work are documented; final output adapter, font licensing/embedding and selectable-text acceptance remain open. Require extraction, glyph/font inspection, golden Arabic/Latin corpus and print comparison. |
| OUT-E3 | E3 → PDF & Print; semantic math projection | E3 → PDF & Print | Canonical math/matrix source and renderer-neutral layout/render information; no dependence on WebView or editor screenshot. | Renderer failure cannot replace source; missing glyphs/unsupported objects produce diagnostics or approved fallback. | **DOCUMENTED TARGET**; renderer-neutral math projection and fidelity tolerances remain open. Require structured fixtures, visual comparison and source/output traceability. |
| OUT-E4 | E4 → PDF & Print; vector geometry projection | E4 → PDF & Print | Typed geometry paths, coordinates, dimensions, strokes/fills, annotations and vector-capable representation independent of viewport. | Unsupported vector feature has explicit fallback/diagnostic; no screen-pixel/camera dependence; semantic geometry remains editable in source. | E4 vector/page-mapping boundary is **APPROVED SPECIFICATION**; actual PDF adapter and visual/structural output proof remain open. |
| OUT-E5 | E5 → PDF & Print; semantic chemistry projection | E5 → PDF & Print | Typed formula/equation/structure source, stable object identity, dimensions, glyph/font requirements and renderer-independent projection. | WebView/renderer failure cannot destroy source; unsupported glyphs/objects are reported; output must not use transient editor UI. | E5 integration specification is **APPROVED SPECIFICATION**; implementation, PDF/print tests and physical fidelity remain unverified. Require chemistry corpus and cross-engine page/output comparison. |
| OUT-E6 | E6 → PDF & Print; conditional asset-resource edge | E6 → PDF & Print | Resolved bytes, stable AssetId, integrity/availability, variant and orientation metadata. PDF & Print owns PDF import/rasterization/composition and output; E6 owns managed asset bytes/lifecycle. | Missing/corrupt resources are explicit; output failure cannot delete/alter managed assets; restore and output retention remain separate lifecycles. | E6/PDF boundary and L1/L2/L3 safeguards are owner-approved at specification level; exact resource resolver and output proof remain open. Require missing/corrupt, orientation, DPI/alpha and clean restore/export tests. |
| OUT-E7 | E7 → PDF & Print; semantic exam projection | E7 → PDF & Print, via accepted document and Page Flow | Logical question/part order, marks, numbering, continuation relationships and content membership; output page mapping comes from Page Flow, not list index or viewport. | No lost/duplicated question or mark; numbering/continuation is deterministic; output failure leaves accepted document untouched. | **DOCUMENTED TARGET**; E7 semantic graph and Page Flow mapping are not yet integrated. Require cross-page question/mark fixtures, reorder consistency, PDF structure/text extraction and print-scale verification. |

---

## 4. Shared-system ↔ shared-system spine

These are system-level edges, not additional E1–E7 ownership assignments.

| Edge ID | Direction | Contract / data crossing | Current disposition and missing proof |
|---|---|---|---|
| SYS-CORE-CH | Command & History ↔ Document Core | Operation context, exact immutable candidate, admission result/receipt and accepted revision association. CH coordinates; Core alone admits. | Core/CH ownership principle is documented; exact receipt binding and operation-result association remain open. CH G3 blocker -03 is open. |
| SYS-CORE-PERS | Document Core → Persistence, with result/reconciliation back to Core | Exact admitted candidate, trusted fingerprint/receipt, expected base revision; Persistence returns durable revision/commit outcome. | Critical path. Receipt verifier, CAS/transaction, commit-indeterminate recovery and exact-candidate proof remain open; G3 -01 and -03 are open. |
| SYS-CH-PERS | Command & History ↔ Persistence | Commit operation identity, durable outcome/revision and post-commit History publication/recovery signal. | Durable commit followed by History publication failure and retry/idempotency remain open; G3 -02 and -05 are open. |
| SYS-CORE-PF | Core → Page Flow; result/layout references back to consumer | Accepted Document/Page identity and semantic graph references; Page Flow returns layout/fragment projection referencing owner IDs. | Target relationship documented; Page identity migration and fragment mapping contract remain open. |
| SYS-CH-PF | Command & History ↔ Page Flow | Page-level operation grouping, reflow preview/commit/cancel and reversible logical page changes. | Dependency hypothesis remains unverified at implementation level; define command ownership and reflow rollback before integration. |
| SYS-PERS-PF | Persistence → Page Flow / Page Flow read of accepted state | Durable accepted revision and persisted page/layout inputs; transient layout caches remain derived. | Exact durable-vs-derived page state and revision-bound layout snapshot remain open. |
| SYS-PF-OUT | Page Flow → PDF & Print | Deterministic page assignment, fragments, continuation and page geometry for a specific accepted revision. | Explicit target dependency; editor-to-output pagination mapping and mixed-size page acceptance remain open. |
| SYS-PERS-OUT | Persistence → PDF & Print | Explicit accepted snapshot/revision selected for preview/export/print. | Snapshot choice is unresolved; do not infer whether current in-memory or last-saved state is canonical. |
| SYS-PERS-E6 | Persistence ↔ E6 Assets | Database metadata/references versus managed file bytes/catalog, staging/promotion/compensation and manifest/restore. | Cross-store atomicity/recovery is unresolved; inspected restore path writes files before SQLite save without evidenced unified compensation. |

**Dependency classification safeguard:** the legacy DEP-CS-001…010 rows in the shared register remain hypothesis records until the exact edge contract and evidence above are reconciled. This ledger does not silently promote all of them to CONFIRMED production dependencies. It identifies the intended architectural edge, the current evidence class and the proof still required.

---

## 5. Cross-edge invariants

1. **Revision binding:** every accepted-state-derived measurement, layout, render projection, export and print operation must identify the source DocumentRevision or immutable snapshot. Stale asynchronous results must not overwrite newer state.
2. **Identity continuity:** Document/Page IDs, E7 Question/Part/Content Block IDs, E6 AssetIds and engine object IDs remain distinct identity domains. Page fragments, display numbering, array indices and coordinates cannot replace semantic IDs.
3. **No hidden writers:** engines may propose typed mutations; only Core admits canonical document state; only Persistence commits durable state. E6 may stage/manage bytes under its own lifecycle contract but cannot silently publish document references.
4. **Preview/cancel isolation:** interaction previews, layout previews, chemistry correction proposals and output previews do not become accepted document mutations until the explicit shared commit path succeeds.
5. **Compound operation integrity:** question+asset, geometry+label, chemistry+text, and other cross-owner actions require one declared logical operation boundary, inverse/replay semantics and compensation for non-database side effects.
6. **Failure propagation:** distinguish domain rejection, stale revision, missing/unsupported owner declaration, transient technical failure, indeterminate durable commit, post-commit publication failure and output-only failure. Do not collapse them into one generic rejection.
7. **Recovery:** after a reported user-visible success, canonical state and required resource references must be recoverable. A failed derived renderer/output must not corrupt the source document.
8. **Determinism:** identical accepted revision, owner payload versions, layout configuration, fonts/resources and policy context should yield reproducible layout/output within defined tolerances.
9. **No semantic leakage:** E1 does not parse peer semantics; Page Flow does not rewrite them; PDF & Print does not become a second semantic authority; Persistence does not validate domain meaning; Core does not implement engine-specific semantics.
10. **Evidence separation:** authored specification, authored test, executed test, CI result, Android/device result, PDF artifact inspection and physical-print result are separate evidence classes.

---

## 6. Integrated acceptance scenario crosswalk

| Scenario ID | Edges exercised | Required expected result | Minimum evidence |
|---|---|---|---|
| EDGE-T01 — typed mutation admission | CORE-E1…CORE-E7, SYS-CORE-CH, SYS-CORE-PERS | Each engine submits its typed candidate; Core applies owner/domain declarations and document-wide checks; only exact admitted candidate can commit. | Owner payload/validator declarations, immutable candidate/fingerprint, positive/negative/blocked fixtures, durable revision proof. |
| EDGE-T02 — edit/undo/redo/save/reopen | CH-E1…CH-E7, SYS-CORE-CH, SYS-CH-PERS | Logical operation is reversible; durable accepted state matches the committed operation; history lifetime is explicit. | Owner inverse/replay declarations, command/result trace, executed round-trip tests. |
| EDGE-T03 — question reorder with mixed content | CORE-E6/CORE-E7, CH-E6/CH-E7, PF-E6/PF-E7, OUT-E6/OUT-E7 | Question/part IDs and marks stay with their semantic owners; asset order/references remain intact; layout and output follow new order. | Stable-ID fixtures, asset manifest/hash, reflow and output comparison. |
| EDGE-T04 — mixed content pagination | PF-E1…PF-E7, CORE-E1…CORE-E7 | Text/math/geometry/chemistry/assets/questions reflow without lost/duplicated source; fragments reference original semantic IDs. | Deterministic measurement corpus, legal-break rules, stale-response and overflow tests. |
| EDGE-T05 — export accepted snapshot | SYS-PERS-OUT, SYS-PF-OUT, OUT-E1…OUT-E7 | Export consumes the explicitly selected accepted revision and corresponding layout/projections; viewport changes do not affect output. | Revision-bound snapshot record, PDF structural inspection, semantic extraction, visual golden tests. |
| EDGE-T06 — asset mutation and restore | PERS-E6, CH-E6, CORE-E6, SYS-PERS-CH | Staging, document reference commit, history retention, backup/restore and compensation preserve ID/bytes/reference consistency. | Crash/fault injection at each stage, checksums, manifest, clean-destination restore, undo/redo. |
| EDGE-T07 — stale async result | PF-E2…PF-E6, CORE-E2…CORE-E6, OUT-E2…OUT-E6 | Old measurements, validators or render projections cannot overwrite a newer accepted source revision. | Controlled out-of-order response fixtures and deterministic stale-rejection evidence. |
| EDGE-T08 — unsupported version / migration | CORE-E2…CORE-E7, PERS-E6, SYS-CORE-PERS | Document, engine payload, database and asset versions are handled separately; unsupported/ambiguous data is preserved, rejected or quarantined by explicit policy, never silently guessed. | Versioned legacy corpus, idempotent migration, rollback and repeated open/save evidence. |
| EDGE-T09 — output/print failure | OUT-E1…OUT-E7, SYS-PERS-OUT | Output failure reports accurately and leaves accepted document and assets unchanged; PDF success is not confused with physical print success. | PDF artifact inspection, failure injection, print-service/device evidence where required. |

---

## 7. Open decisions and blockers attached to edges

| Open item | Affected edges | Why it matters | Accountable reconciliation |
|---|---|---|---|
| Exact Core receipt/admitted-candidate binding and Persistence verifier | CORE-E1…CORE-E7; SYS-CORE-CH; SYS-CORE-PERS | Prevents a changed or stale candidate from being committed as previously admitted. | Document Core + Persistence + Command & History |
| Commit-indeterminate and durable-commit/History-publication recovery | SYS-CORE-PERS; SYS-CH-PERS; CH-E1…CH-E7 | Prevents lost/duplicated operations and false user-visible success. | Persistence + Command & History |
| Engine-specific inverse/replay declarations | CH-E1…CH-E7 | Cannot safely define undo/redo from a generic statement; domain side effects differ. | Each E1–E7 owner; compound owners for cross-engine actions |
| E6 staging/promotion/compensation and cross-store atomicity | CORE-E6; CH-E6; PERS-E6; OUT-E6 | File bytes and document references can diverge across crashes/restores. | E6 + Persistence + Core + Command & History |
| E1 canonical page coordinate frame/unit/precision | CORE-E1; PF-E1; OUT-E1 | Required for stable page placement, measurement and page-size-correct output. | E1 with E4/E2/PDF & Print |
| E2/E3/E4/E5/E6 measurement and break adapters | PF-E2…PF-E6 | Page Flow cannot safely infer semantic sizes or split rules. | Each engine owner + Page Flow |
| E7 fragmentation/continuation and semantic graph mapping | CORE-E7; PF-E7; OUT-E7 | Prevents identity/grade/content loss across pages and output. | E7 + Page Flow + Core |
| Accepted snapshot selection for export/print | SYS-PERS-OUT; OUT-E1…OUT-E7 | Current saved versus unsaved state must be explicit and revision-bound. | PDF & Print + Persistence + Core + Command & History |
| Hybrid semantic/vector/raster policy, page boxes, fonts and fidelity thresholds | OUT-E1…OUT-E7 | Current raster/A4 output does not prove semantic text/vector output or physical print correctness. | PDF & Print + engine owners |
| Direct/mediated status of asset intrinsic-dimension input to Page Flow | PF-E6 | Avoid inventing a direct interface if E1/E7 should mediate it. | E6 + Page Flow + E1/E7 |

---

## 8. Bounded disposition and next review

### What this ledger establishes

- One consolidated inventory of applicable target edges between the five shared systems and E1–E7.
- Explicit separation of direct, mediated and conditional relationships.
- Named ownership, exchanged data, invariants, failure/recovery obligations and later acceptance evidence.
- Explicit no-direct-edge rule preventing engines from bypassing Core/Persistence.
- A system-to-system dependency spine linking the engine edges to the five-system lifecycle.

### What it does not establish

- That any new API, payload, schema, event, identifier format or transaction protocol is approved/frozen.
- That the conceptual edges are current production call paths.
- That any open dependency hypothesis has been promoted to verified production dependency.
- That G3 blockers, engine owner declarations, functional audit gates or L1/L2/L3 status have changed.
- That tests were authored/executed, CI passed, or Android/device/PDF/physical-print behavior was verified.
- Authorization for production implementation, schema-v1 change, migration, template change, API freeze or release.

### Current assessment

**EDGE INVENTORY:** FIRST CONSOLIDATED PASS COMPLETE.  
**EDGE CONTRACT MATURITY:** PARTIAL — owner/API details and recovery contracts remain open.  
**PRODUCTION INTEGRATION:** UNVERIFIED except for bounded source observations already recorded in Round 23.  
**IMPLEMENTATION AUTHORIZATION:** NONE ADDED.

### Bounded next action

Run a focused owner/contract reconciliation against this ledger, beginning with the critical integrity path (Core ↔ Command & History ↔ Persistence and E6 side effects), then E1–E7 declarations for Page Flow and PDF & Print. Resolve only edges where a missing contract can change scope, ownership, sequencing or acceptance. Do not repeat broad source discovery already bounded in prior rounds. Any decision requiring project-owner approval must be presented separately and left pending until explicit approval.

---

## 5. Focused contract reconciliation — Round 26 (2026-12-01)
**Baseline:** branch HEAD before this review: `b52b4eb88012fcf678079ff248e6c862fa402450`. This is a documentation/contract reconciliation only. No API, schema, migration, code, test, CI, device, PDF or print work is authorized.

### 5.1 Design decisions already present — do not reopen

The owner-approved DAC-DC-001 v0.1 design baseline already fixes:
- Canonical candidate fingerprinting through versioned `exam-document-c14n-v1`, RFC 8785 canonical JSON rules and SHA-256 over trusted canonical UTF-8 bytes.
- Persistence-owned `DocumentRevision = (generationId, sequence)`; create starts a fresh generation at sequence 1; update compares the expected pair and increments atomically; delete/recreate uses a new generation.
- Core-derived, versioned validator-applicability policy; producer-supplied NOT_APPLICABLE is not trusted.
- Opaque Core-issued receipt, exact-candidate/context binding and single-use policy, with same-operation reconciliation; concrete capability representation and commit-boundary enforcement remain open.
- E6 stage/verify/promote and reference-aware compensation/recovery as the approved policy direction; concrete protocol and evidence remain open.

These are design-level approvals, not implementation or execution evidence.

### 5.2 Recommended identity and request/result contract — NOT YET APPROVED

Keep four identities distinct:
1. **Operation/Request ID:** stable identity for one logical user operation across retries.
2. **Candidate ID:** unique identity for one immutable candidate snapshot/admission attempt.
3. **Content fingerprint:** SHA-256 of the exact canonical snapshot; not an operation ID.
4. **DocumentRevision:** Persistence-owned durable version; not a candidate or request identity.

Recommended request envelope: operation/request ID; document ID; candidate ID and isolated snapshot; schema identity/version; expected base revision (absent only for create); producer/source kind; operation kind; correlation metadata. Core derives the applicable validator manifest and fingerprint; it must not trust producer-supplied acceptance, validator applicability or fingerprint.

Recommended Core result:
- **ACCEPTED:** exact candidate accepted; return the opaque receipt bound to document, candidate, fingerprint, schema, base revision and validator/policy context.
- **REJECTED:** definitive domain/contract failure with stable owner-attributed reasons; terminal for that request identity.
- **BLOCKED / transient failure:** no final domain decision and no receipt; preserve the attempt for recovery/retry rather than recording a final rejection.

Recommended retry rule: reuse the same operation/request identity only for retrying the same unchanged logical operation and exact candidate after a transient/indeterminate outcome. A changed/rebased candidate gets a new Candidate ID and fresh Core admission; a corrected request after final rejection gets a new Request ID. Exact ID issuance, uniqueness scope and storage representation remain owner/contract questions.

### 5.3 Commit and History lifecycle — unresolved critical contract

- Persistence must verify the receipt, exact fingerprint and expected base revision at the atomic commit boundary. The revision comparison and write must be one concurrency-safe operation.
- Two updates against the same base revision must not both overwrite one another; the loser receives REVISION_CONFLICT and must reload/rebase, construct a new candidate and obtain fresh Core admission.
- COMMIT_INDETERMINATE is not success or failure. Do not blindly retry. Reconcile the durable result for the same operation/candidate before retrying or reporting success. The authoritative lookup key, commit linearization point and durable proof mechanism remain OPEN.
- Command & History publishes one logical history entry only after Persistence confirms COMMITTED. Publication retry must be idempotent and must not execute the document mutation again. Correlate publication with the operation/request identity and committed revision.
- The approved session-only History lifetime means a process restart starts a new history session; it does not remove the need to handle a publication failure while the current session remains active. The project-owner policy for a committed document whose History publication remains unavailable is still OPEN. Do not label that state as an uncommitted save or silently report full success.

### 5.4 Engine notification and acknowledgement — recommended, not frozen

After durable commit, notify affected engines with the committed document ID, revision and operation identity; notifications must never precede or substitute for commit. Delivery should tolerate duplicate delivery, and engine consumers should apply a notification idempotently against the revision they have observed. Record delivery/acknowledgement separately from the durable document result. Exact recipient set, retry policy and acknowledgement persistence are OPEN; no outbox/event-store mechanism is selected.

### 5.5 E6 cross-store recovery sequence — policy direction, details OPEN

Recommended recoverable sequence:
1. E6 stages incoming bytes, validates type/size/readability and computes/verifies integrity hashes; assigns/retains stable AssetIds.
2. E6 makes bytes durably available in managed storage before a document reference can become accepted, while retaining an in-flight/staged state.
3. Candidate carries AssetIds, not paths as identity. E6 supplies an owner-grounded availability/integrity attestation; Core validates document reference closure without owning the asset registry.
4. Core admits the exact candidate. Persistence then commits the document revision and the corresponding durable asset-reference/catalog state under a coordinated commit boundary. Whether these database records share one SQLite transaction must be established by the owners, not assumed.
5. After confirmed commit, E6 finalizes lifecycle/reference state. On definitive rejection/rollback, compensate only after proving no live document or History reference needs the bytes.
6. On COMMIT_INDETERMINATE, retain staged/promoted bytes and prohibit orphan cleanup until the exact document/operation outcome is reconciled. Orphan cleanup must be reference-, History- and in-flight-aware; it must never race an unresolved commit.

Filesystem promotion and SQLite commit are not assumed to form one atomic transaction. A recoverable journal/saga may be evaluated by the owners, but no concrete mechanism is selected here.

### 5.6 Blocker disposition and bounded next decisions

No blocker is closed by this review:
- BLK-CH-G3-01 — OPEN / CRITICAL: durable commit-indeterminate reconciliation and proof.
- BLK-CH-G3-02 — OPEN / CRITICAL: post-commit History publication/deduplication and owner policy for unavailable History.
- BLK-CH-G3-03 — OPEN: enforceable receipt/exact-candidate binding at commit.
- BLK-CH-G3-04 — OPEN: E6 cross-store recovery and E1–E7 inverse/replay owner declarations.
- BLK-CH-G3-05 — OPEN / CRITICAL: operation identity, retry eligibility, idempotency and domain-aware rebase.

**Owner decisions still required:** (a) confirm or revise the proposed Operation ID ↔ Candidate ID distinction and retry identity rules; (b) decide the user-visible/session behavior when a document is durably committed but History publication cannot be restored; (c) confirm the E6/Persistence transaction boundary after the technical options are evidenced. Until then, these are recommendations, not approved contracts.

**Gate:** G3 remains PARTIAL / IN PROGRESS — BLOCKED; G4/G6 not started; Command & History remains PHASE HOLD; no implementation authorization.

---

### 5.7 Owner decision — identity separation APPROVED (2026-12-01)
The project owner explicitly approved the following identity separation as a binding architectural design decision:
- **Operation ID / Request ID:** identifies one logical operation and remains stable across eligible retries of that same operation.
- **Candidate ID:** identifies one immutable candidate snapshot/admission attempt.
- **Content fingerprint:** identifies the exact canonical candidate content; it is not an operation or candidate identity.
- **DocumentRevision:** identifies the durable persisted document state and remains Persistence-owned.

This approval settles the identity distinction only. It does not by itself settle ID formats/generation, uniqueness storage, retry eligibility in every failure class, receipt representation, API/payload freeze, schema/migration, implementation, or evidence. A changed/rebased candidate still requires a new Candidate ID and fresh Core admission; correction after final rejection still requires a new Request ID under the existing retry policy.

---

### Owner-approved policy — durable commit with pending History publication (2026-12-01)

The Project Owner approves the following policy for the case where Persistence has durably committed a document revision but Command & History cannot publish its corresponding History entry:

1. **Commit boundary:** successful durable Persistence commit means the document modification is committed. A later History-publication failure must not reclassify the document commit as failed or trigger rollback.
2. **Durable publication intent:** the obligation to publish the corresponding History entry must be recorded durably and atomically with the committed revision (the intended transaction boundary is the same SQLite transaction). The exact record/outbox representation remains to be designed.
3. **Retry semantics:** publication remains pending and recoverable; retry is idempotent and must not re-execute the document mutation or create duplicate History entries.
4. **Restart recovery:** pending publication is recovered after application restart and completed without replaying the original mutation.
5. **Consistency barrier:** while History is incomplete, reading/viewing the document remains available, but new document mutations and Undo/Redo are suspended until History is reconciled.
6. **User reporting:** report the document change as saved/committed while explicitly indicating that Undo/Redo history completion is pending; do not report the save as failed or imply the full operation lifecycle is complete.

This approval resolves the **owner-policy decision** for BLK-CH-G3-02. It does not by itself close the technical blocker: durable intent storage, atomicity, idempotent publication, restart recovery, and executable proof remain to be specified and verified. No API/schema freeze, implementation, migration, test execution, or gate transition is authorized by this decision.

## G3 Round 36 — Request Result Delivery / History Publication separation (2026-12-01)

**Project Owner decision: APPROVED — all six decisions.**

- Treat Request Result Delivery and History Publication as independent durable obligations with separate states, delivery identities, acknowledgements, retries and recovery.
- Persistence atomically records the final operation outcome and both delivery intents with the committed DocumentRevision; all required records commit together or none do.
- Each delivery has its own stable deduplication identity linked to the shared Operation ID. The delivery identity is not a new Operation ID and does not represent a second mutation.
- Dispatch alone is not completion. Each receiver's acceptance must be acknowledged and that acknowledgement durably recorded; duplicate delivery must not duplicate the effect.
- Recover each pending obligation independently after interruption/restart, without repeating document Commit, duplicating History entries, or losing the authoritative operation result.
- A confirmed Commit may be reported as saved while delivery remains pending, but the full lifecycle is not complete until required obligations are reconciled. The existing History-pending barrier remains: reads available; new mutations and Undo/Redo suspended.

**Semantic distinction:** Request Result Delivery returns the authoritative operation outcome to its requester. History Publication transfers the committed inverse/replay entry to Command & History. The obligations share an atomic origin and Operation ID but have distinct receivers and completion evidence.

**Evidence boundary:** Owner-approved policy only; no proof yet of atomic outbox persistence, delivery identity uniqueness, receiver deduplication, durable acknowledgement, or independent recovery. BLK-CH-G3-01/-02/-05 remain OPEN / CRITICAL; BLK-CH-G3-03/-04 remain OPEN. G3 remains PARTIAL / IN PROGRESS — NOT MET. No API/schema freeze, implementation, migration, test, CI/APK, or gate transition is authorized.


## 5.8 Project Owner approval — consolidated G3 Round 37 contract (2026-12-01)

**APPROVED — all eight decisions. This subsection is controlling over conflicting proposal/open-question wording in §§5.2–5.6.** It records design approval only; it does not freeze APIs/payloads or schemas, authorize implementation, or close evidence blockers.

1. **Identity:** the shared change gateway issues an opaque Operation ID at logical-operation start; each immutable candidate has an opaque Candidate ID. Both use at least 128 bits of random entropy, work offline, and are not derived from content fingerprints. Persistence enforces Operation ID uniqueness and rejects reuse against another candidate. Request Result Delivery and History Publication each have a separate stable delivery ID linked to the Operation ID and obligation type; retries reuse that ID.
2. **Core receipt:** only Core issues an opaque, integrity-protected receipt bound to the exact operation, candidate, document, canonical fingerprint, expected base revision, admission context and applicable validator/policy versions. It is valid only in that context and consumed once at Commit. Persistence verifies the exact candidate and rechecks fingerprint/context at the commit boundary; mismatch means rejection with no durable effect. Core decides admission; Persistence commits.
3. **Atomic commit:** one all-or-nothing Persistence transaction contains accepted document state, new DocumentRevision, final operation result, exact receipt consumption/record, and both durable delivery intents. Base-revision comparison and write are atomic.
4. **State/retry rules:** ACCEPTED commits only with the matching receipt; REJECTED is final; BLOCKED may resume only the same unchanged candidate and identities while context remains valid. COMMITTED returns its original result/revision without repeating mutation. Definitive NOT_COMMITTED can retry with the same identities only while candidate, receipt and context remain valid. REVISION_CONFLICT requires reload/rebase and fresh candidate/identities/Core admission. COMMIT_INDETERMINATE requires reconciliation by Operation ID before retry; never blind-retry. Missing operation record alone is not proof of non-commit unless ledger completeness and absence of the transaction are established. A later writer does not erase proof of an earlier Commit; return the original result/revision.
5. **Separate obligations:** Request Result Delivery and History Publication have independent stable IDs, receivers, states, durable acknowledgements, retries and recovery. They share Operation ID and atomic origin but are not interchangeable. Receiver acknowledgement must be durable and duplicate delivery must not duplicate effects.
6. **History order/lifetime:** publish committed History transitions in DocumentRevision order; durably acknowledge receiver acceptance before advancing the History transition/cursor. No Undo/Redo advancement before the correct transition is accepted. While History is pending, reads remain available, document is reported saved with pending History disclosed, and mutations/Undo/Redo are suspended. On restart, reconcile outstanding durable obligations but do not restore the prior session's Undo/Redo stack; History is session-scoped and the new session starts empty once reconciliation settles. Operation outcomes remain queryable by Operation ID. This supersedes earlier language suggesting restoration of a previous session stack.
7. **E6:** stage bytes durably and verify bytes/metadata/integrity/references before candidate acceptance. Persistence commits document and durable asset-reference/catalog state at Commit. E6 finalizes only after confirmed Commit, recovers by Operation ID, and compensates only after definitive proof of non-commit. Retain staged assets during indeterminate outcomes; cleanup only when no document, History, pending operation or delivery can reference them. SQLite atomicity does not imply filesystem atomicity; cross-store recovery must be implemented and proven.
8. **E1–E7:** previously approved engine owner decisions remain authoritative; no re-approval or seven-person delegation is required. Each engine provides inverse/replay consistent with its approved semantics; a compound user action is one History unit. Missing references/assets, invalid structure or conflicting semantics reject the whole restoration without partial state, dangling references or silent identity replacement. Undo/Redo success is not reported before Core admission, durable Commit and correct History Publication.

**Disposition:** all eight owner design questions are resolved. This does not constitute technical/runtime evidence. BLK-CH-G3-01/-02/-05 remain OPEN / CRITICAL; BLK-CH-G3-03/-04 remain OPEN; G3 remains PARTIAL / IN PROGRESS — NOT MET; Core/Persistence OPEN; Command & History PHASE HOLD. No implementation, API/schema freeze, migration, tests, CI/APK or gate transition is authorized. Next: reconcile the five blockers against source and existing DAC/OER evidence and reuse issues #17–#20 and #5–#11; do not create duplicate requests.


## 5.9 G3 Round 38 — source evidence and consolidated closure bundles (2026-12-01)

**Baseline:** branch `phase-2-engine-map`, HEAD `5155e976336a1abd603818fc06864851c58878ce`. Read-only inspection only.

### Source evidence adjudication

- `lib/data/exam_database.dart` (blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`): SQLite v2; the document table has no DocumentRevision, operation-result ledger, receipt-consumption or delivery-intent records. `ExamDatabase.save` uses replace semantics and has no receipt gate or revision CAS.
- Four production write paths directly invoke raw save: editor `exam_editor_page.dart:105` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`); new document `exam_home_page.dart:44` (blob `e175fc5f509b62f0be48d6c944d03f4b05e84544`); legacy import `legacy_import_service.dart:189` (blob `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`); backup restore `backup_service.dart:107` (blob `304d595c89871e8f42ba301863e8a103be9b3a55`). These paths do not show a Core admission hand-off.
- `exam_document.dart` (blob `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`) stores asset references as paths/content strings; no production AssetId model is present in the inspected source.
- Backup restore writes asset files before raw document save; no durable staging journal, post-Commit finalization, indeterminate retention or proven compensation is present in the inspected path.
- `test/exam_database_test.dart` (blob `ba6d2cb891d960a97018935f355ebd8c39875ae8`) proves only basic SQLite save/reopen/update/delete and explicitly expects same-ID row replacement. It does not prove CAS, receipt gating, operation reconciliation, delivery or History recovery.
- `test/engine_poc/assets_registry_poc_test.dart` (blob `5b8e223c536ba8b33e686df10e4e817eb674525f`) is an in-memory research PoC, explicitly not a production schema; it does not prove filesystem or Persistence integration.
- A recursive scan of all 19 production Dart files found no Operation ID, Candidate ID, DocumentRevision, AdmissionReceipt, AssetId registry, Undo/Redo or Command & History implementation. This is bounded to the inspected branch/source universe.

### Request status and owner decisions

Issues #17–#20 are OPEN with zero comments; their owner-design questions are answered by approved Rounds 35–37, while technical contracts and evidence remain outstanding. Issues #5–#11 are OPEN with one request/supplemental comment each. The Project Owner's E1–E7 semantic decisions are already approved in Rounds 28–34; no seven-person roster is a prerequisite to continue technical work. These issues remain evidence requests, not proof of implementation.

### Three combined evidence bundles

- **A — Admission/commit/reconciliation:** BLK-CH-G3-01/-03/-05. Core/Persistence contract plus bounded feasibility evidence for exact receipt/candidate binding, operation identity/uniqueness, atomic revision CAS, durable operation outcome lookup, later-writer reconciliation, retry matrix and removal of Core-bypass routes. Reconcile #17/#18 and the affected #19 contract.
- **B — Delivery/History:** BLK-CH-G3-02. Atomic durable creation of separate result and History obligations, stable delivery IDs, receiver deduplication and durable acknowledgements, revision ordering, restart recovery and no repeated Commit. Apply the approved fresh-empty-History-session rule after restart. Reconcile #19/#20.
- **C — E6 and E1–E7 inverse/replay:** BLK-CH-G3-04. Stable AssetId/managed references, stage/verify, post-Commit finalization, definitive-noncommit compensation, indeterminate retention, reference-aware cleanup, and crosswalk of approved E1–E7 semantics to atomic inverse/replay obligations. Reconcile #5–#11, especially #10.

**Phase boundary:** G3/Phase 2 needs complete technology-neutral contracts, ownership/failure semantics, bounded feasibility evidence for material uncertainty, and acceptance mapping. Production integration and full runtime/fault-injection/regression/device/output acceptance remain Phase 3 unless separately authorized. PoCs and authored tests are not production proof or executed evidence.

**Disposition unchanged:** BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; -03/-04 OPEN; G3 PARTIAL / IN PROGRESS — NOT MET; Core/Persistence OPEN; Command & History PHASE HOLD; no G4/G6. No source implementation or tests were changed/run. **Next: Bundle A** as the prerequisite contract/feasibility round; then B and C can be reconciled against that fixed admission/commit boundary.


## 5.10 Bundle A — draft admission / commit / reconciliation contract (G3 Round 39)

**Status: TECHNICAL CONTRACT DRAFT, derived from approved Rounds 35/37 and DAC-DC-001; not an API, payload or schema freeze.**

- The change gateway issues one opaque Operation ID per logical mutation; each immutable candidate has one opaque Candidate ID. Both use at least 128 bits of random entropy, are offline-capable and not content-derived. Core derives the canonical fingerprint under `exam-document-c14n-v1` / RFC 8785 / SHA-256. Persistence owns `DocumentRevision=(generationId, sequence)` and atomic compare-and-swap.
- Core alone issues the receipt, binding operation, candidate, document, schema, canonicalization/fingerprint, expected base revision, validator manifest/policy context. Persistence verifies exact candidate/context at Commit and consumes the receipt in the same atomic transaction as the accepted document write; rollback consumes nothing.
- Persistence resolves an existing Operation ID before writing. Same operation/same candidate returns or reconciles the existing result; same operation/different candidate is rejected. COMMITTED returns the original result/revision even after later writes. COMMIT_INDETERMINATE is reconciled by Operation ID; absence of a record alone is not NOT_COMMITTED without proof of ledger completeness/recovery.
- The successful Commit transaction is all-or-nothing across accepted document state, new revision, operation result, receipt consumption and both delivery intents. Update uses expected-revision CAS; create proves absence and assigns a fresh generation; delete/recreate uses a new generation.
- Core BLOCKED resumes only the same unchanged candidate/context; Core REJECTED is final; definitive NOT_COMMITTED may retry with the same identities and still-valid unconsumed receipt; REVISION_CONFLICT requires reload/rebase and fresh identities/admission; COMMIT_INDETERMINATE forbids blind retry.
- Retryable NOT_COMMITTED is an attempt outcome, not necessarily the terminal logical-operation result. The durable record must distinguish retry eligibility from terminal completion.

**Proposed non-commit delivery handling (not yet approved as a detailed receiver contract):** terminal non-commit outcomes may be recorded with a Request Result Delivery intent and no History Publication intent; BLOCKED, INDETERMINATE and retryable NOT_COMMITTED remain queryable non-final states. Reconcile this with Bundle B before treating it as settled.

**Feasibility cases defined (not authored/run):** duplicate same identity; ID reuse with changed candidate; receipt/context mismatch; receipt consumption rollback; concurrent same-base writers; crash before/during/after commit; later-writer reconciliation; incomplete-ledger indeterminate behavior; all four producer routes through admission; create/update/delete-recreate ABA protection.

**Still technically open:** ledger completeness/recovery and retention/compaction; terminal non-commit result-delivery semantics; actual Persistence transaction/linearization proof. BLK-CH-G3-01/-03/-05 remain OPEN / CRITICAL. No implementation, schema/API freeze, test authoring/execution or CI is authorized.

## G3 Round 40 — Bundle A delivery-edge decision (2026-12-01)

**Project Owner decision: APPROVED — both rules together.**

- Retryable `NOT_COMMITTED` remains non-final and queryable; retries preserve the same Operation ID and Candidate ID while the approved candidate, receipt and admission context remain valid. No final Request Result acknowledgement is sent while retry remains available.
- Final no-save outcomes (including Core rejection and revision conflict) use Request Result Delivery only. They create no History Publication because no document mutation was committed. A subsequent revision-conflict recovery is a new candidate/attempt after reload/rebase.
- `BLOCKED` remains non-final. `COMMIT_INDETERMINATE` remains non-final and requires authoritative reconciliation; blind retry remains prohibited.

**Edge impact:** the Persistence → Request Result Delivery edge must carry terminal non-commit results independently of History Publication. The Persistence → History Publication edge is created only for a committed document mutation. For a successful Commit, both delivery obligations remain distinct, durable, independently acknowledged and recoverable, with the shared atomic origin already approved in Round 36/37.

This resolves the owner-policy ambiguity only. Concrete edge payloads, durable ledger/outbox implementation, receiver deduplication/acknowledgement and crash-recovery proof remain unverified and are not frozen by this entry.

## G3 Round 41 — Bundle B delivery/recovery edge contract draft (2026-12-01)

**Status: PROPOSED FOR PROJECT OWNER REVIEW; no API/payload/schema freeze.**

- **Persistence → Request Result Delivery:** a separately durable obligation with its own immutable Delivery ID, Operation ID, result and acknowledgement state. Created for a successful Commit and for terminal no-save outcomes; not terminally acknowledged for retryable `NOT_COMMITTED`, `BLOCKED` or `COMMIT_INDETERMINATE`.
- **Persistence → History Publication:** a separate obligation created only for a successful committed document mutation, with its own immutable Delivery ID, Operation ID and committed DocumentRevision. No History Publication exists for a terminal no-save result.
- **Delivery → receiver:** receiver durably deduplicates by Delivery ID plus obligation type and records acceptance with the effect before acknowledging. A lost acknowledgement is recovered by resending the same ID; duplicate delivery returns the original acceptance without repeating the effect.
- **History Publication → Command & History:** per-document DocumentRevision order; no later transition may bypass an unresolved earlier one. Command & History durably accepts the transition before acknowledgement; sender persists the acknowledgement before advancing its publication cursor. A gap/conflict stops advancement and invokes authoritative reconciliation.
- **Restart/recovery:** each obligation recovers independently and never replays Commit. In the originating live session, pending History blocks new mutations and Undo/Redo while reads remain available. On restart, reconcile outstanding obligations, then initialize a new empty session History stack; retain Operation ID result lookup.

**Failure edges covered:** pre-Commit interruption; post-Commit/pre-dispatch; receiver acceptance/acknowledgement loss; one-of-two obligations pending; History revision gap; crash after acknowledgement persistence but before cursor advancement; restart with pending History; terminal no-save result. Required proofs remain outstanding: atomic outbox creation, receiver inbox/deduplication, durable acknowledgement, ordered cursor recovery and no duplicate effects. BLK-CH-G3-02 remains OPEN / CRITICAL.

## G3 Round 42 — Bundle B owner approval recorded (2026-12-01)

**Project Owner decision: APPROVED — all seven rules and the complete interruption matrix.** The Round 41 edge contract is approved as the technology-neutral policy direction.

The two Persistence-originated delivery edges remain separate: Request Result Delivery carries authoritative operation results (including terminal no-save outcomes); History Publication carries only committed document transitions. Each has a stable per-obligation Delivery ID. Receivers durably deduplicate and record acceptance with the effect before acknowledging. History transitions are accepted in per-document DocumentRevision order; the sender durably records acknowledgement before advancing the publication cursor. Gaps/conflicts block advancement and require reconciliation. Each obligation retries and recovers independently, never repeating Commit. Live-session History pending keeps reads available but blocks mutations and Undo/Redo; restart reconciles pending obligations and then starts a fresh empty History session. A lost acknowledgement is recovered by resending the same Delivery ID; no duplicate receiver effect is permitted.

The complete Round 41 interruption matrix is approved. Concrete payloads, storage/inbox/outbox representation, uniqueness constraints, receiver transaction boundaries, acknowledgement persistence and crash-recovery feasibility remain unproven. BLK-CH-G3-02 remains OPEN / CRITICAL; no API/schema freeze or implementation authorization follows from this approval.

## G3 Round 43 — Bundle B issue reconciliation (2026-12-01)

Existing owner issues #19 and #20 were updated with the Round 42 decisions; no duplicate issue was created. #19 now records the approved Command & History behavior and the remaining technical proof obligations for durable receiver acceptance, idempotency, acknowledgement/cursor recovery and revision-gap reconciliation. #20 now records the approved Project Owner policy for saved-document status, live-session suspension, restart reconciliation and an empty new-session History stack; it remains open only for technical evidence, not policy approval.

Comments: #19 `7312367024`; #20 `7312368110`. BLK-CH-G3-02 remains OPEN / CRITICAL. Bundle B owner-policy and existing-issue reconciliation are complete; technical feasibility and implementation evidence remain outstanding.

## G3 Round 44 — Bundle C asset and inverse/replay edge contract proposal (2026-12-01)

**Status: PROPOSED FOR PROJECT OWNER REVIEW; no API/schema/payload freeze.**

- **Consumer engine ↔ E6:** the consuming engine owns the semantic relation and its inverse/replay; E6 owns stable AssetId, exact managed bytes, integrity metadata, normalized reference records, retention and cleanup. The consumer supplies the requested relation delta; E6 resolves and verifies the exact resource. Core checks candidate graph/reference closure.
- **Producer/import/restore → E6:** bytes are durably staged and verified before the candidate may rely on them. E6 supplies a candidate-bound asset/reference validation report. Cancel/reject releases only resources proven safe to discard.
- **Core → Persistence with E6 contribution:** Core admits the exact candidate; Persistence commits that candidate and durable asset catalog/reference delta at the same logical Commit boundary. SQLite/filesystem atomicity is not assumed; cross-store recovery must be explicitly implemented and proven.
- **Persistence → E6 finalization/recovery:** E6 finalizes only after confirmed Commit, recovers idempotently by Operation ID, compensates only after definitive non-commit, and retains staged/old/new bytes through COMMIT_INDETERMINATE.
- **E6 → cleanup/GC:** no purge while any accepted document, History entry, pending operation, unresolved commit or delivery can reference the AssetId. Cleanup is idempotent and conservative.
- **Engine inverse/replay → Core/CH/Persistence:** E1–E7 prepare semantic contributions; a compound action is one History unit and one combined candidate. Core admits the exact restoration; Persistence confirms Commit; History cursor advances only after approved History Publication acknowledgement. Any unavailable participant/resource rejects the whole restoration with no partial state/cursor movement.

**Failure propagation:** missing/corrupt bytes, invalid references, stale anchors, changed graph/tree/constraints, or failed participant preparation reject before Commit. COMMIT_INDETERMINATE freezes cursor movement and preserves resources pending authoritative reconciliation. Post-Commit History failure does not roll back the document; Bundle B's pending-publication barrier applies.

**Evidence gap:** reference accounting, byte-integrity enforcement, cross-store crash recovery, exact inverse/replay semantics, compound all-or-nothing behavior and fault-injection remain unverified. BLK-CH-G3-04 remains OPEN.

## G3 Round 45 — Bundle C approval status (2026-12-01)

Project Owner approved all Round 44 Bundle C clauses C1–C6 without amendment. This is the accepted policy/contract baseline for the E6 asset lifecycle edges and E1–E7 inverse/replay orchestration.

The approval does not prove that any edge is implemented or crash-safe. Outstanding evidence remains: stable AssetId issuance/no-reassignment; exact-byte integrity and normalized reference accounting; staged-resource recovery across Core/Persistence/finalization; retention through live History reachability; semantic inverse/replay for each engine; and all-or-nothing cross-engine restoration under injected failures.

No API/schema/payload/storage freeze or implementation authorization follows from this approval. BLK-CH-G3-04 remains OPEN; G3 remains NOT MET.

## G3 Round 46 — consolidated five-blocker edge/evidence disposition (2026-12-01)

This audit supersedes earlier edge-ledger next actions that still awaited owner decisions for Bundles A/B/C. All three packages are now owner-approved; only enforceable contracts and technical evidence remain.

| Blocker | Edge(s) that must be proven | Required observable proof | Status |
|---|---|---|---|
| **-01 Persistence reconciliation** | Command & History → Persistence; Persistence → operation outcome lookup/reconciliation | Durable outcome lookup across restart/later revisions; commit linearization; committed vs definitive non-commit vs indeterminate; same Operation ID reconciliation without duplicate mutation. | OPEN / CRITICAL |
| **-02 History publication** | Persistence → Request Result Delivery Outbox and History Publication Outbox; sender ↔ receiver; receiver → sender acknowledgement; History receiver → publication cursor | Atomic obligation creation with Commit; independent stable delivery IDs; durable receiver dedup/acceptance before ack; sender ack persistence before cursor movement; ordered revisions; independent recovery and interruption matrix. | OPEN / CRITICAL |
| **-03 Core receipt** | Document Core → Persistence admission receipt | Receipt bound to exact immutable candidate, fingerprint/canonicalization context, operation identity and expected base revision; commit-time verification and no bypass/TOCTOU. | OPEN |
| **-04 E6 and engine inverse/replay** | E1–E7 consumers ↔ E6; engines → Core → Persistence → Command & History | Stable AssetId and exact bytes; normalized reference accounting; recoverable stage/finalize/compensate/GC; retention through live History; semantic inverse/replay; one-candidate/one-commit all-or-nothing compound actions. | OPEN |
| **-05 retry/idempotency** | Mutation entry → Core → Persistence; delivery retry → receiver | Offline Operation ID uniqueness; immutable Candidate ID; same-identity exact retry only; new identity after changed candidate/base; confirmed non-commit retry rules; duplicate suppression and revision-conflict rebase. | OPEN / CRITICAL |

**Dependency/efficiency note:** -01/-03/-05 share the same operation/candidate/receipt/revision state machine and should be evidenced together. -02 is a separate post-commit delivery/recovery proof. -04 is the asset and semantic inverse/replay proof. No owner-decision loop remains for A/B/C.

**Gate:** all five remain OPEN; G3 NOT MET. This is not implementation or test evidence and authorizes no API/schema freeze or production change.

## G3 Round 47 — combined -01/-03/-05 transition edge proposal (2026-12-01)

**Status: proposed contract behavior; no API/schema/payload freeze.**

1. **Mutation entry → Core:** issue Operation ID for the logical operation; freeze one immutable Candidate ID/content fingerprint/canonicalization context; Core admits or blocks/rejects that exact candidate.
2. **Core → Persistence:** admission receipt must bind the exact candidate, operation correlation and expected base DocumentRevision. Persistence verifies the receipt and base revision at the commit boundary; no raw-save bypass or candidate substitution.
3. **Persistence → mutation coordinator:** return/recover one authoritative durable outcome: COMMITTED with DocumentRevision; definitive NOT_COMMITTED; REVISION_CONFLICT; or COMMIT_INDETERMINATE. A missing lookup record is not definitive non-commit without a proven completeness/retention guarantee.
4. **Indeterminate recovery:** reconcile by Operation ID. If committed, recover the original result without replaying mutation; if definitive non-commit, apply retry eligibility; if unresolved, preserve indeterminate status and prohibit blind retry/compensation.
5. **Changed base/candidate → new admission:** reload/rebase creates a new Operation ID and Candidate ID and requires a fresh Core receipt, even if canonical content fingerprint happens to match.
6. **Confirmed Commit → Bundle B deliveries:** atomically create independent Request Result Delivery and History Publication obligations. Delivery retries never invoke document Commit again; History cursor follows durable receiver acceptance and sender acknowledgement.

**Outcome guardrails:** BLOCKED is non-final; Core REJECTED is final no-save; definitive NOT_COMMITTED is retryable only under the approved exact-identity/context rules; REVISION_CONFLICT requires reload/rebase/new identities; COMMIT_INDETERMINATE requires authoritative reconciliation first. No final outcome may be inferred from timeout or absence of a record without completeness proof.

**Evidence gap:** issuer uniqueness, receipt binding/no-bypass, Persistence linearization and lookup completeness, crash recovery, no-duplicate mutation, and cursor/barrier consequences remain unverified. BLK-CH-G3-01/-03/-05 remain OPEN.

## G3 Round 48 — approved combined -01/-03/-05 contract direction (2026-12-01)

**Project Owner decision: APPROVED without amendment.** Round 47's technology-neutral Operation/Core/Persistence transition model is now the controlling contract direction for BLK-CH-G3-01/-03/-05.

The approved edge rules require immutable operation/candidate identity; exact-candidate Core admission receipt binding; Persistence commit-time verification and authoritative outcome reconciliation; new identities and fresh admission after changed base/candidate; no blind retry or compensation while indeterminate; and no document Commit during delivery retry.

**Evidence status unchanged:** all three blockers remain OPEN. Approval is not proof of issuer uniqueness, receipt enforcement, Persistence durability/lookup completeness, crash safety, idempotency or History cursor recovery. No implementation or API/schema freeze is authorized.

## G3 Round 49 — dual-delivery recovery edge proposal for BLK-CH-G3-02 (2026-12-01)

**Status: proposed technology-neutral elaboration of approved Bundle B.**

- Persistence Commit → two durable obligations: document revision, operation result, Request Result Delivery and History Publication become durable atomically; terminal no-save creates Request Result Delivery only.
- Obligation store → sender: each obligation retains its own immutable Delivery ID/type/source Operation ID and DocumentRevision; retries reuse the same ID.
- Sender → receiver: receiver deduplicates by obligation type + Delivery ID and durably records acceptance/effect before acknowledgement.
- Lost acknowledgement: sender retries same identity; receiver returns original acceptance without duplicate effect.
- Sender acknowledgement → History cursor: sender persists acknowledgement before completion/cursor advancement. Cursor is the highest contiguous acknowledged revision.
- History ordering: N+1 cannot pass unresolved N; gaps stop cursor advancement and require recovery, not skipping.
- Restart: recover pending obligations and acknowledgements; reconcile before starting a new session with empty Undo/Redo. Pending History preserves the live-session mutation/Undo/Redo barrier while reads remain available.
- Delivery retry has no path to document Commit.

**Required evidence:** atomic Commit/outbox boundary, durable receiver inbox/dedup, effect-before-ack, sender-ack-before-cursor, ordered gap recovery, independent delivery progress, restart recovery, no-recommit and terminal no-save fixtures.

BLK-CH-G3-02 remains OPEN / CRITICAL. No production proof or implementation authorization is implied.


## G3 Round 50 — approved Bundle B dual-delivery recovery edge contract (2026-12-01)

**Project Owner decision: APPROVED without amendment.** The complete Round 49 dual-delivery interruption/recovery matrix is accepted as the controlling technology-neutral elaboration of Bundle B for BLK-CH-G3-02.

The approved edge behavior covers atomic durable Commit/outcome/two-obligation creation; independent immutable Delivery IDs; receiver deduplication by obligation type + Delivery ID with durable effect before acknowledgement; sender acknowledgement persistence before completion and History cursor advancement; contiguous revision ordering; independent obligation recovery; restart reconciliation and live-session mutation barriers; terminal no-save Request Result only; and prohibition of document Commit during delivery retry.

**Evidence status unchanged:** BLK-CH-G3-02 remains OPEN / CRITICAL until these behaviors are demonstrated by enforceable contracts and technical evidence. No technology, API/schema/storage design, implementation or test execution is authorized by this approval.


## G3 Round 51 — Bundle C evidence edges and proof matrix for BLK-CH-G3-04 (2026-12-01)

**Status: proposed verification package.** It operationalizes approved Bundle C (C1–C6) and approved E1–E7 semantic declarations; it does not reopen owner decisions or authorize implementation.

| Edge / proof lane | Observable evidence required | Required fault cases | Acceptance invariant |
|---|---|---|---|
| E6 AssetId issuer → durable asset catalog | Opaque stable IDs, uniqueness/no reassignment, exact-byte and metadata binding, restart/import/restore continuity | collision, ID reuse, missing/corrupt/altered bytes, metadata mismatch | Same asset always resolves to same identity and exact bytes; new content never inherits an old ID. |
| E1–E7 semantic references ↔ E6 reference catalog | Canonical reference ownership; share vs independent clone; durable add/remove/replace/restore accounting; complete reachability across document, History, operations and deliveries | double add/remove, stale/orphan ref, premature purge, clone/share confusion | Catalog agrees with canonical references; no reachable asset is purged. |
| E6 staging → Core candidate admission → Persistence Commit → E6 finalize | Candidate-bound reference report; staged-byte verification; durable cross-store recovery; idempotent finalization by Operation ID | interruption at every transition; definitive NOT_COMMITTED; COMMIT_INDETERMINATE; post-Commit finalize failure | Pre-Commit rejection leaves no durable document references; confirmed Commit retains required resources; indeterminate outcome preserves both old/new resources pending reconciliation. |
| E1/E2/E3/E4/E5/E7 → Command & History inverse/replay | Per-engine canonical before/after payload, stable identity restoration, deterministic replay and derived-state recomputation | stale/missing target, invalid graph/tree/constraint, unavailable resource, solver/branch conflict | Undo restores exact prior semantic state; Redo restores same accepted outcome and identities; failed replay has no partial mutation/cursor movement. |
| Compound E1–E7 participants → Core → Persistence → History | One logical action, one Candidate, one admission, one Commit, one History transition; participant prepare/abort trace | participant failure, stale cross-engine reference, Commit indeterminate, History pending | All participants prepare before admission; failure is all-or-nothing; success has one durable transition; indeterminate freezes cursor. |
| History reachability → E6 cleanup | Old/new byte availability throughout reachable History and pending work; safe cleanup proof after reachability ends | delete/replace with live History, restart, pending delivery, session discard | No premature purge; no permanent orphan after all protecting references end. |

### Required integrated fixtures
- E1 placement/transform of hosted E2/E3/E4/E5/E7 content, preserving the hosted engine's semantic state.
- E7 question/part + E2 text + E6 image attach/replace/remove/reorder, restoring all identities, source, marks, order, AssetIds and exact bytes.
- E5 accepted chemistry compound edit + E2 anchors + E7 membership as one history unit.
- E3 AST/matrix and E4 constrained geometry embedded in E7, restoring source/graph identities and recomputing derived results.
- E6 replacement/deletion while old and new assets remain reachable from Undo/Redo, followed by cleanup only after all reachability ends.
- Fault-injection sweep across participant preparation, Core admission, Persistence Commit, History publication, E6 finalization and cleanup.

**Evidence acceptance:** each result must be tied to a commit SHA, exact source/test path, environment, reproducible fixture, expected/actual canonical state, logs/artifacts and explicit pass/fail. Test definitions and prior in-memory PoCs are not execution or production evidence. The existing worksheet remains the traceability index, not proof.

**Gate:** BLK-CH-G3-04 remains OPEN until every applicable proof lane and integrated fixture is supported by admissible technical evidence. No requirement is promoted to Present/Verified by this plan. No API/schema/storage freeze, production change or test execution is authorized. G3 remains NOT MET.


## G3 Round 52 — Bundle C verification package owner approval (2026-12-01)

**Project Owner decision: APPROVED without amendment.** The Round 51 evidence package is accepted as the consolidated proof plan for BLK-CH-G3-04. It covers E6 asset identity/byte integrity, canonical reference accounting and reachability, cross-store recovery, per-engine E1–E7 inverse/replay, compound all-or-nothing transitions, and History-protected asset retention/cleanup, with integrated cross-engine and interruption fixtures.

Approval is not evidence of technical conformance and does not authorize implementation, API/schema/storage freeze or test execution. The evidence-quality requirements and existing worksheet traceability anchors remain controlling.

**Gate unchanged:** BLK-CH-G3-04 remains OPEN until source-backed implementation and admissible execution artifacts satisfy the package. G3 remains NOT MET; the other four blockers remain independently OPEN.


## G3 Round 53 — Bounded repository source and CI evidence audit (2026-12-01)

**Audit baseline:** branch `phase-2-engine-map`, commit `712d511f180816c805bf0c11fc559ba7e23b22ea`; recursive Git tree reports 140 entries and is not truncated. This is a read-only source inspection; no tests were launched by this audit and no production files were changed.

### Source-backed findings

| Proof lane / blocker | Status in reviewed production source | Evidence and interpretation |
|---|---|---|
| Command lifecycle, Operation/Candidate identity, command dispatch, History journal/cursor, Undo/Redo (BLK-CH-G3-01) | **ABSENT** | No production command/history/undo/redo module appears in the complete branch tree. `lib/features/editor/exam_editor_page.dart` keeps edits in local widget state and calls `ExamDatabase.instance.save(_document())` directly. |
| Durable dual delivery, outbox/inbox, Delivery IDs, deduplication, acknowledgements and History publication cursor (BLK-CH-G3-02) | **ABSENT** | `lib/data/exam_database.dart` defines only the `exams` table and CRUD methods; no delivery/outbox/inbox tables or durable acknowledgement/cursor mechanics are present in the reviewed source. |
| Core admission, immutable Candidate binding, receipt verification, DocumentRevision/CAS and authoritative commit reconciliation (BLK-CH-G3-03/-05) | **ABSENT / PARTIAL** | No production Document Core admission boundary, Candidate/receipt model, revision/CAS or indeterminate-commit reconciliation was found. SQLite document persistence itself is **PRESENT** as basic CRUD, but `save()` uses `ConflictAlgorithm.replace` and does not implement the approved admission/commit protocol. |
| Stable AssetId catalog, normalized reference accounting and cross-store stage/finalize/recovery (BLK-CH-G3-04) | **PARTIAL — PoC only** | `test/engine_poc/assets_registry_poc_test.dart` defines an in-memory `PoCAssetRegistry` with duplicate-ID rejection and JSON byte round-trip. Its own comments identify it as research-only, not production schema. Production `ExamElement` in `lib/models/exam_document.dart` stores asset paths in `content`; `ExamDatabase` has no asset catalog/reference tables. Backup/PDF restore code copies bytes to filesystem paths, but does not supply stable AssetIds, reference graph accounting, or cross-store recovery. |
| E1–E7 semantic inverse/replay and compound all-or-nothing behavior (BLK-CH-G3-04) | **ABSENT in production; limited isolated PoCs** | The production tree has a single editor/model path rather than implemented E1–E7 command participants. Existing canvas, text, math, geometry and question PoC tests are isolated experiments; no production inverse/replay participant, shared History transition, compound admission/commit, or cursor-atomicity implementation was found. |
| Producer bypasses | **PRESENT** | `lib/data/backup_service.dart` and `lib/data/legacy_import_service.dart` both call `ExamDatabase.instance.save(...)` directly. This confirms import/restore do not currently pass through a shared command/Core admission boundary. |

### CI evidence checked

- Workflow definition: `.github/workflows/flutter-ci.yml` runs `flutter analyze`, then `flutter test`, then release APK build.
- Run **#921**, ID `46659097612`, head SHA `712d511f180816c805bf0c11fc559ba7e23b22ea`: **FAILURE**. Job step `Analyze` failed; `Test`, `Build APK`, and upload were skipped. [Run #921](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46659097612)
- Run **#920**, ID `46659085204`, was **CANCELLED**. It is not a passing run.
- Therefore this audit has no passing CI/test-execution evidence for the audited commit. The failure's diagnostic log was not available through the read endpoint used in this pass; its cause is not inferred.

### G3 disposition

This pass supplies direct source evidence of major implementation gaps and producer bypasses. It does **not** close any blocker. BLK-CH-G3-01/-02/-03/-04/-05 remain **OPEN**; G3 remains **PARTIAL / IN PROGRESS — NOT MET**. Approved owner decisions and Rounds 45–52 are unchanged. No API/schema/storage freeze, implementation, test authoring/execution, CI rerun, or APK work was performed or authorized by this audit.

**Next shortest evidence step:** obtain the failed Analyze diagnostics for run #921, then map the existing source-level bypasses and missing production components to the smallest implementation/verification slices. Do not create another design round or reopen approved owner decisions.


## G3 Round 54 — Exact CI Analyze diagnostics extracted (2026-12-01)

Read-only extraction of workflow job logs for run #921 (run ID `46659097612`), job ID `142684795095`, commit `712d511f180816c805bf0c11fc559ba7e23b22ea`.

**Blocking analyzer errors (2):**
1. `poc/e5_renderer/lib/main.dart:3:8` — unresolved import `package:val_latex_flutter/val_latex_flutter.dart`.
2. `poc/e5_renderer/test/renderer_poc_test.dart:3:8` — same unresolved package import.

**Non-blocking analyzer infos:** 14 total, consisting of deprecated `package:flutter/material.dart` imports (new deprecation since Flutter 3.47), deprecated `withOpacity` uses, and two `prefer_initializing_formals` suggestions. These infos were emitted under `--no-fatal-infos`; the two unresolved imports caused exit code 1.

**Workflow consequence:** `Analyze` failed; `Test`, `Build APK`, and `Upload APK` were skipped. No test outcome can be inferred from this run. The workflow first runs `flutter create --platforms=android .` and then `flutter pub get`; dependency resolution succeeded, but the package import remained unresolved in the nested PoC project.

**Scope boundary:** This is a diagnosis only. No dependency/configuration change, test execution, CI rerun, APK build, or production modification was performed. Before any rerun, decide whether `poc/e5_renderer` is an intentionally isolated PoC requiring its own package configuration/dependency, or whether it should be excluded/structured differently for root-project analysis. Do not mask the errors or downgrade analyzer strictness without identifying the intended project boundary.

**Testing clarification:** The next CI run, once explicitly authorized and the analyzer issue is correctly resolved, should first establish a clean baseline: Analyze → existing Flutter test suite → APK build. That baseline does not prove G3. G3 verification requires dedicated tests for (a) Operation/Candidate identity and Core receipt binding; (b) commit linearization and indeterminate-commit reconciliation; (c) atomic creation and independent recovery of both delivery obligations with durable dedup/ack/cursor ordering; (d) AssetId/byte integrity, reference reachability, cross-store crash recovery; and (e) E1–E7 inverse/replay plus compound all-or-nothing and cursor stability. These are required future tests, not tests currently present or executed.

G3 blockers remain OPEN; G3 remains PARTIAL / IN PROGRESS — NOT MET.


---

## Five-system reconciliation — Round 2 edge adjudication (2026-12-02)

The controlling interpretation of the older edge inventory is now recorded in `PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md`, §12. Use that section where a generic edge label in this ledger could imply an authority transfer or mandatory direct interface.

Key corrections:
- SYS-PERS-OUT follows the owner-approved accepted-snapshot policy: output may use a stable Core-accepted candidate before durable save; Persistence revision is conditional on the selected saved snapshot.
- SYS-CORE-PF is a mediated accepted-state input to Page Flow and derived-layout return; Page Flow does not own canonical page identity/geometry or bypass Core admission for canonical changes.
- SYS-CH-PF is not an established unconditional direct interface. Derived preview/reflow is not a document mutation; explicit user-committed canonical changes remain under Command & History and Core.
- PF-E6 remains conditional/provisional. PF-E3/E4/E5 content extent inputs are conditional; do not infer universal direct adapters.
- E7/E2/E1 are the settled principal Page Flow ownership contributors. E7 owns question semantics, E2 text shaping/measurement, E1 page geometry/placement; Page Flow coordinates derived pagination.
- PDF & Print consumes one stable Core-accepted candidate/snapshot plus matching Page Flow, engine projections and E6 resources. A durable DocumentRevision is not a universal precondition.
- Engine payloads reach Persistence through Core-admitted candidates; no direct E1/E2/E3/E4/E5/E7 database edge.

No API, schema, direct call path, transaction mechanism or implementation sequence is frozen by this addendum. Existing row statuses remain evidence statuses; this interpretation does not convert target edges into production-verified integrations.

## Five-system reconciliation — Round 3 final map and carry-forward (2026-12-02)

Round 3 completes the bounded three-round reconciliation. The integrated architecture map consolidates all five shared systems and E1–E7, canonical-versus-derived state, canonical mutation/admission/commit/History lifecycle, conditional asset lifecycle, Page Flow and PDF/Print snapshot flow, and import/restore/copy boundaries.

A twelve-item carry-forward register assigns each remaining technical, evidence, acceptance and owner-decision obligation to its accountable owner(s) and prerequisite gate. Document Core remains the hard blocker for the integrated canonical mutation path; Command & History remains PHASE HOLD pending Core technical closure and separate authorization. Independent owner evidence lanes may be prepared without bypassing that blocker.

No ownerless critical dependency or additional architecture element was identified. Existing audit closures and technical dispositions are preserved unchanged. No contract, OER, interface/schema freeze, implementation sequence, code, test, build, migration, runtime or output verification was created or authorized.

**Round 3: COMPLETE — 3/3 = 100%.** Bounded architecture reconciliation CLOSED; all five systems' technical dispositions remain as previously recorded. See §13 of PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md and carry-forward register CF-01…CF-12.


## Project-owner decision — Backup/Restore package/container authority (2026-12-02)

**Decision status: APPROVED.** The prior open owner question for the outer archive/container format and package assembly is resolved by the project owner's explicit approval recorded in the Three-Level and Cross-Boundary Audit Plan §23 (R3D).

- **Persistence:** accountable owner of the outer technical container format/version, physical archive serialization/assembly, extraction and package-level technical integrity.
- **Command & History:** accountable owner of Backup/Restore operation lifecycle and workflow coordination; not the archive-format or package-assembly owner.
- **Document Core:** sole authority for validation and final admission/rejection of the reconstructed canonical document candidate; not the container-format owner.
- **E6:** retains AssetId, asset-domain manifest entries/semantics, metadata, bytes, integrity, references and asset lifecycle. No E6 ownership is transferred.

**Manifest boundary:** Persistence owns the outer container/envelope; E6 owns the asset-specific manifest contribution and its meaning. The exact future representation between these contributions remains an open interface/design obligation and is not frozen here.

**OWN-BR-01:** RESOLVED BY EXPLICIT PROJECT-OWNER DECISION. Backup/Restore remains a workflow across the existing owners, not a sixth shared system.

This decision allocates ownership only. It does not create a contract/API/schema, issue an OER, define a transaction/recovery protocol, authorize implementation or promote any technical evidence status.


## Three-level audit — R4A conceptual dependency-direction adjudication (2026-12-02)

**R4A result: COMPLETE — PASS AT CONCEPTUAL DIRECTION SCOPE.** The Three-Level and Cross-Boundary Audit Plan §24 records the item-level summary and findings XBD-DIR-01…06 and XBD-CYCLE-01.

The primary mutation path remains engine-owned intent → Command & History coordination → Document Core admission → Persistence durable commit → Command & History outcome/History publication. The returning Persistence outcome is an acknowledgement/publication edge, not a reverse write-authority edge.

The E6/Command & History/Persistence/Core asset path remains a coordinated multi-owner consistency path. Backup/Restore follows the R3D owner split: Persistence owns the outer container and package assembly; Command & History coordinates the workflow; E6 owns asset-domain manifest content and asset lifecycle; Document Core admits the reconstructed candidate.

Page Flow remains a derived consumer of one stable Core-accepted source plus owner-supplied inputs. A derived result re-enters Core only if a user explicitly accepts a canonical change through the normal mutation path. PDF & Print consumes matching snapshot-bound projections/resources; Persistence revision association remains optional when the accepted candidate is unsaved.

**Cycle finding:** no confirmed cycle exists in the approved conceptual authority/dependency graph. Apparent bidirectional edges are outcome acknowledgement, multi-owner reconciliation, conditional resource supply, or a new candidate requiring fresh Core admission. This does not prove production call-graph acyclicity; R4B continues detailed engine-edge inspection.

No interface, contract, schema, OER, implementation or production evidence was created or authorized.


## Three-level audit — R4B item-level shared-system ↔ engine edge adjudication (2026-12-02)

**R4B result: COMPLETE — PASS WITH NAMED CONDITIONAL / INTERFACE / EVIDENCE CARRY-FORWARDS.** The Three-Level and Cross-Boundary Audit Plan §25 records the family-by-family adjudication of CORE-E1…E7, CH-E1…E7, PERS-E6, PF-E1…E7 and OUT-E1…E7.

The edge-family review confirms:
- E1–E7 own domain payloads, semantics and validation; Core alone admits the complete document candidate.
- Engines provide operation intent and inverse/replay meaning; Command & History coordinates the logical operation and History lifecycle.
- Persistence consumes the exact Core-admitted candidate; E6 retains AssetId, asset bytes and lifecycle. No direct E1–E5/E7 database edge is authorized.
- Page Flow consumes E1/E2/E7 principal inputs and conditional E3/E4/E5/E6 inputs, while retaining derived layout/fragmentation authority only.
- PDF & Print consumes one stable Core-accepted snapshot, matching Page Flow and engine projections, and E6 resources; it owns output composition and artifact lifecycle.

No approved bypass or new ownerless critical edge was identified. PF-E6 direct-versus-mediated hand-off, E7 fragmentation policy, engine inverse/replay declarations, cross-store recovery, typed adapters and output proof remain open at their named owners. No edge was promoted to production-verified status.

R4 remains open for R4C reconciliation of historical/superseded edge wording and final edge-inventory completeness.


## Three-level audit — R4C historical edge supersession and closure (2026-12-02)

**R4 result: COMPLETE — PASS WITH NAMED INTERFACE / EVIDENCE CARRY-FORWARDS.** The Three-Level and Cross-Boundary Audit Plan §26 records the supersession crosswalk and closure checks.

The current controlling interpretation supersedes older edge wording that implied: a mandatory saved revision for all PDF output; a direct Persistence-to-Page Flow source path; an unconditional direct CH↔Page Flow interface; Page Flow authority over E1 canonical geometry; universal E3/E4/E5 pagination edges; a settled direct PF-E6 route; or direct engine-to-Persistence writes. Page Flow remains derived, PDF & Print consumes one stable Core-accepted snapshot, and each domain owner retains its own authority. Backup/Restore ownership is governed by the explicit R3D decision.

All specialist edge families and shared-system spine edges have been reviewed. No ownerless critical dependency or confirmed cycle in the approved conceptual authority graph remains. Conditional routes, interface maturity and production proof are preserved as open obligations with named owners. Historical text remains available for traceability and is not silently deleted or rewritten.

No production call-graph acyclicity, implementation readiness, technical closure or acceptance is claimed. No contract, API/schema freeze, OER, code, test, CI, build, migration or production change was authorized.
