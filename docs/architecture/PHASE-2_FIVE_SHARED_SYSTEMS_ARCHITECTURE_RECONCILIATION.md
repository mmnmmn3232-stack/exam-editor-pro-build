# Phase 2 — Five Shared Systems Architecture Reconciliation

**Document type:** Cross-document architecture reconciliation and dependency adjudication  
**Date:** 2026-12-02  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Status:** Rounds 1–3 COMPLETE — bounded documentation-only architecture reconciliation CLOSED; no technical closure or implementation authorization  
**Scope:** Document Core, Command & History, Persistence, Page Flow, PDF & Print, with E1–E7 as separately owned semantic/engine dependencies.

---

## 1. Purpose and governing limits

This document consolidates the five shared systems into one coherent architectural view after their bounded audit/planning records have been completed or brought to their recorded stopping point. It checks cross-document consistency, ownership, authority, dependency direction, conditional edges, prerequisites and unresolved obligations.

It is **not**:
- a sixth functional audit of any system;
- a reopening of a bounded audit merely because technical gaps remain;
- G3 or any implementation/execution phase;
- an API, schema, command envelope, transaction protocol, renderer contract or OER;
- approval to freeze interfaces, requirements, priorities or implementation order.

**Hard boundary:** no contracts, no OER issuance, no interface freeze, no code, no tests, no CI/build/APK, no migrations, no database/user-data operations, no runtime/device checks, no PDF generation/inspection or physical printing.

Existing owner decisions and approved boundaries remain controlling. This reconciliation may identify stale snapshots or ambiguity in how records are read; it does not silently amend an owner decision.

## 2. Three-round method

| Round | Question | Deliverable | Status |
|---|---|---|---|
| 1 | Do the five systems' controlling ownership, authority and current dispositions agree across the existing records? | Source hierarchy, reconciled status baseline, stale-snapshot/conflict register | **COMPLETE** |
| 2 | Are all cross-system dependency edges correctly directed, owned, conditional where necessary, and free of authority transfer or ownerless critical dependency? | Integrated edge matrix and dependency graph, with prerequisites and parallelizable areas | **COMPLETE** |
| 3 | Can the consolidated architecture be stated without unresolved ownership conflict, and can every technical obligation be assigned to a later gate without implying execution authorization? | Final architecture map, carry-forward register and bounded reconciliation disposition | **COMPLETE** |

The rounds are deliberately limited to three. If a material contradiction is found that cannot be settled from existing authoritative decisions, record it as unresolved and identify the decision owner; do not expand this work into contract design.

## 3. Source hierarchy and controlling records

Use the latest explicit controlling disposition in each record, not an earlier intermediate status copied forward.

| Source | Controlling use |
|---|---|
| `PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md` | User-approved G2 ownership/architecture closure; primary ownership boundaries and cross-cutting classification |
| `UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md`, Review Entry 15 | Closed engine/shared-system classification and placement of Page Flow and Transaction Consistency |
| `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` | Approved Core final-admission authority principle; does not close Core or approve detailed API |
| `PHASE-2_DOCUMENT_CORE_THREE_LEVEL_BOUNDARY_AND_CLOSURE_ADJUDICATION.md` and Core Round 8 assessment | Core L1/L2/L3 verdicts, C-L2-A…E scope boundaries, open evidence and no-Round-9 limit |
| `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | Four-system work-package definitions, target lifecycle, dependencies and evidence ledger; historical status statements must be reconciled with later system-specific closures |
| `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md`, G6 Round 16–17 | Controlling Command & History audit-planning closure; implementation PHASE HOLD and IG-01…IG-08 remain open |
| `PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md`, §§29–36 | Approved canonical/derived Page Flow classification, approved output snapshot policy, and Persistence G6 audit-only closure |
| `PHASE-2_PAGE_FLOW_AUDIT_EXECUTION_PLAN.md`, Round 5 / §10.6 | Page Flow bounded audit closure and L1/L2/L3 technical disposition |
| `PHASE-2_PDF_PRINT_AUDIT_EXECUTION_PLAN.md`, Round 5 / §12.6 | PDF & Print bounded audit closure and L1/L2/L3 technical disposition |
| `PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | Detailed cross-engine/shared-system edges and approved owner decisions; use latest explicit addenda, preserve implementation gaps |
| `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | Consolidated source findings and audit dispositions; historical sections remain chronological |

The four-system matrix is not discarded: its ownership and work-package definitions remain useful. Its earlier technical-status table and pre-closure statements are historical snapshots, not controlling updates to later Round 16–17 Command & History, Page Flow Round 5, Persistence G6, or PDF & Print Round 5 dispositions.

## 4. Reconciled five-system ownership baseline

| System | Sole accountable architectural responsibility | Must not absorb |
|---|---|---|
| **Document Core** | Authoritative document envelope/state, document and Core-owned identities, canonical page identity/order, graph/reference integrity, validation coordination and sole final admission decision | Domain meaning/validation owned by E1–E7; command/history lifecycle; durable commit/revision; Page Flow-derived pagination; output rendering |
| **Command & History** | Mutation-operation coordination, command lifecycle, preview/commit/cancel orchestration, Undo/Redo/history semantics, grouping/replay and publication lifecycle | Core admission, Persistence commit/revision, engine semantic meaning/inverses, Page Flow pagination, PDF rendering |
| **Persistence** | Durable storage, database transactions/commit, durable DocumentRevision/CAS, physical DB schema migration, backup/restore durability and storage recovery | Candidate validity/admission, command meaning/history semantics, E6 asset identity/meaning, engine payload semantics, pagination, PDF fidelity |
| **Page Flow** | Cross-engine measurement aggregation and page-capacity orchestration, pagination, fragmentation/continuation, overflow and derived layout/reflow | Document/Page identity and canonical order, E1 coordinate semantics, E2 text shaping/measurement semantics, E3–E5 domain meaning, E7 question identity/order, durable canonical state, PDF rendering |
| **PDF & Print** | Canonical output composition/projection, output renderer strategy, page boxes, output resource/font handling, artifact lifecycle, print/share hand-off and output-fidelity acceptance | Source document admission, durable revision ownership, editor viewport/camera, page-flow decisions, engine semantic source models and asset identity/lifecycle |

**Separate engine ownership:** E1–E7 remain seven engines, not additional shared systems. Each engine owns its own domain semantics and validation/inverse/replay declarations. Page Flow and PDF & Print consume engine-owned meaning; they do not become alternate semantic owners.

**Cross-cutting classifications retained:** Transaction Consistency is coordinated through Command & History while Core, Persistence and E6 retain their respective acceptance, storage and asset authorities. Backup/Restore is a workflow spanning Command & History, Core, Persistence and E6. Coordinate/unit conventions are shared agreements among their owners, not a new engine or owner.

## 5. Reconciled authority and policy decisions

### 5.1 Document Core admission

The project-owner-approved principle is that Document Core coordinates and is the **sole authority for the final document-admission decision**. E1–E7 retain ownership of their applicable domain validation rules. Persistence must not store a candidate as accepted unless it is bound to a valid admission decision for that exact immutable/versioned candidate. Persistence remains responsible for storage integrity, transaction and technical consistency.

This is an approved architectural principle only. Core remains OPEN; C-L2-A…E are **APPROVED — SCOPE BOUNDARY ONLY** and remain OPEN pending evidence. Core L1 and L2 are NOT MET; L3 is NOT ASSESSABLE AS APPROVED SCOPE.

### 5.2 Command & History policies

The latest controlling owner-approved policy states:
- Canonical persisted document mutations must pass through the governed Command & History path; no silent producer bypass is permitted.
- Per-open-document-session in-memory history is approved. Save preserves current session history; close discards it; reopen starts a new history session. Persisted history/process-restart restoration is not an L1 requirement.
- Persistence durable commit and Command & History History publication are distinct obligations. A successful durable commit remains successful if History publication is unavailable; do not roll back or re-run the mutation. Keep publication pending durably, retry idempotently and recover after restart. While pending, reads may continue but new document mutations and Undo/Redo are suspended.
- These are policy/architecture decisions, not proof that the corresponding mechanisms exist in production.

Command & History's bounded functional audit is CLOSED at the audit/planning level (G6 Round 17). Its implementation remains **PHASE HOLD**, pending Document Core technical closure and separate explicit authorization. IG-01…IG-08 remain mandatory and OPEN.

### 5.3 Persistence and Page Flow classification

The project owner approved this canonical/derived distinction:
- Document/Page identity and explicit page order are canonical accepted document data and are persisted.
- Page geometry/placement that represent accepted user choices are canonical accepted data; E1 owns their semantics, Core admits them and Persistence stores them.
- Pagination, fragmentation and reflow results are derived and recomputable from accepted source state plus applicable configuration.
- Temporary layout/preview results are transient and do not mutate accepted canonical state.
- Any retained layout cache must be bound to the exact source DocumentRevision and relevant layout/configuration version.

Page Flow owns derived layout/reflow. It does not mint or replace semantic Page, Question or Part identities.

### 5.4 Accepted-state output snapshot policy

The project owner approved that preview, PDF export and print may use the current **Document Core-accepted candidate**, even before it becomes a durable Persistence revision, provided the output operation selects and holds one stable snapshot.

The selected snapshot identity/version, Page Flow layout and E1–E7 semantic/render projections must all correspond to that same snapshot and applicable layout/configuration version. Output completion does not prove durable save completion. Output must not consume rejected, cancelled, stale, superseded or moving editor/widget state.

The policy is approved; concrete snapshot identity/binding, stale-result enforcement and implementation evidence remain open.

### 5.5 Asset and restore boundaries

- E6 alone owns AssetId, asset metadata/bytes/variants, references, integrity and asset lifecycle.
- Core owns document-level reference/graph integrity and final admission.
- Persistence owns durable document/database state.
- Command & History coordinates compound operation lifecycle where applicable.
- Restore/copy/remap must preserve or regenerate identities according to the approved owner rules; E6 alone decides asset share-versus-copy.
- Cross-store staging, promotion, compensation and crash recovery remain technical obligations; ownership clarity does not prove their implementation.
- Whole-document retention/purge policy remains **UNDEFINED — Project Owner decision required before implementation**. Do not extend E6's asset-trash retention rule to whole documents.

## 6. Reconciled current dispositions — audit closure versus technical state

| System | Bounded audit/planning disposition | Technical disposition | Explicit hold/carry-forward |
|---|---|---|---|
| **Document Core** | Six-round three-level boundary/planning deliverable COMPLETE; prior eight-round closure assessment remains final and has no Round 9 | **OPEN / NOT CLOSED**; L1 NOT MET, L2 NOT MET, L3 NOT ASSESSABLE AS APPROVED SCOPE | C-L2-A…E OPEN; OER-DC-01…13 PREPARED — NOT ISSUED; owner evidence/acceptance and implementation proof absent |
| **Command & History** | Functional audit CLOSED at Phase 2 audit/planning level (G6 Round 17); all 16 sub-gates audit-closed | Production implementation/conformance NOT ESTABLISHED | **PHASE HOLD**; IG-01…IG-08 mandatory and OPEN; Core prerequisite and separate authorization remain |
| **Persistence** | G6 formal review CLOSED for audit purposes only; nine criteria PASS within declared evidence boundary | Production conformance NOT ESTABLISHED; executed acceptance evidence NOT PROVIDED/NOT RUN | Existing P-01…P-09, S-01…S-08 and G5/IG technical obligations remain with owners; whole-document retention/purge policy undefined |
| **Page Flow** | Five-round bounded functional audit CLOSED | L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; production conformance NOT ESTABLISHED | PF-CF-01…PF-CF-09 OPEN; PF-E6 CONDITIONAL / PROVISIONAL |
| **PDF & Print** | Five-round bounded functional audit CLOSED | L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED | Output snapshot binding, authoritative Page Flow/engine inputs, managed assets, renderer/artifact/print lifecycle and measurable acceptance remain open |

**Interpretation rule:** “Audit CLOSED” means the bounded audit question has been adjudicated and its remaining obligations have owners/routes. It does not mean implementation, runtime behavior, production conformance, L1/L2/L3 technical closure or output acceptance is complete.

## 7. Round 1 — baseline and authority reconciliation

### 7.1 Reconciled findings

1. The five shared systems have distinct primary responsibilities; no additional engine/system or competing semantic owner is justified by the reviewed controlling map.
2. The three most important authority boundaries are consistent:
   - Core admission versus Persistence durability;
   - Persistence commit versus Command & History publication;
   - E6 asset lifecycle versus Core graph integrity and Persistence storage.
3. Page Flow is a derived cross-engine capability, not a semantic source of truth or a separate content engine.
4. PDF & Print is a shared output system, not an editor screenshot/export helper and not an alternative semantic owner.
5. The approved output policy intentionally permits output from a Core-accepted but not-yet-durable candidate; it requires stable snapshot binding and must not be rewritten as “Persistence revision always required before export.”
6. The approved History policy intentionally separates durable document commit from History publication; commit success must not be rolled back or replayed because publication failed.
7. Technical gaps remain substantial, but the reviewed records assign them to named owners and later gates. No new ownerless critical dependency was identified in this round.

### 7.2 Historical snapshots and apparent conflicts resolved

| Historical statement | Later controlling record | Reconciled reading |
|---|---|---|
| Four-system matrix describes Command & History as L1/L2 NOT MET and all four systems OPEN | Command & History G6 Round 16–17 | The old table is a production/source-audit snapshot. The later record closes the bounded audit specification only; implementation remains PHASE HOLD and unproven. Do not rewrite the old source findings as production PASS. |
| Page Flow plan tail says PDF & Print is NOT OPENED and four of five tracks are closed | Page Flow Round 5 and PDF & Print Round 5 | This was true before PDF & Print audit began. It is superseded as a project-progress snapshot; both bounded audits are now closed. |
| Persistence G5 Round 5 says G5 IN PROGRESS | Persistence §§32–36, especially G6 Round 3 | Later final cross-register review closes Persistence G6 for audit purposes only. Earlier round status remains historical. |
| Core decision brief presents C-L2-A…E for owner disposition | Core admission authority decision and Core three-level final adjudication | The admission authority principle is approved; C-L2-A…E are approved as scope boundaries only, remain OPEN pending evidence, and do not close Core. |
| PDF & Print Round 5 says bounded audit CLOSED | Same Round 5 §12.6 | This closes only the five-round audit, not technical readiness or production acceptance. |

No historical finding is deleted. Supersession applies only to the status/progress question explicitly updated by the later controlling record.

### 7.3 Round 1 exit result

- Five-system ownership baseline: **RECONCILED**.
- Authority principles: **RECONCILED**.
- Current audit versus technical dispositions: **RECONCILED**.
- Historical status conflicts: **CLASSIFIED / SUPERSESSION RULE RECORDED**.
- New technical decisions, contracts, OERs or implementation approvals: **NONE**.
- Unresolved implementation dependencies: carried forward to Round 2; not misclassified as ownership conflicts.

**Round 1: COMPLETE.**

## 8. Round 2 input — dependency adjudication scope

Round 2 must trace only the material edges needed for the integrated lifecycle, including:
- Producer/engine mutation → Command & History → Core admission → Persistence commit → History publication/reconciliation.
- Core accepted candidate → Page Flow derived layout, with E1–E7 owner-produced measurements/semantic projections.
- Core accepted candidate + matching Page Flow layout/projections → PDF & Print output snapshot and print/share lifecycle.
- E6 staging/integrity/finalization/recovery across Core, Persistence and Command & History.
- Backup/restore/copy/remap across producer, Core, E6, Persistence and Command & History.
- Canonical versus derived state and revision/configuration invalidation.
- Conditional dependencies and paths that may proceed in parallel without violating authority.

For every edge, Round 2 must state: source/decision basis, producer, consumer, accountable owner, data/authority direction, prerequisite, evidence status, conditionality, failure boundary and unresolved resolution gate. Do not fabricate a direct write edge where the approved architecture says none exists.

## 9. Round 3 input — final map and carry-forward adjudication

Round 3 will:
1. Consolidate the edge matrix into one lifecycle/dependency map.
2. Check that every critical edge has an accountable owner and a resolution route.
3. Separate architecture decisions already approved from details still deferred.
4. Identify any true ownership contradiction or ownerless obligation; do not label mere implementation absence as ownership ambiguity.
5. Preserve all system-specific audit closures and technical OPEN/NOT MET/NOT ASSESSABLE statuses.
6. State exactly what remains blocked by Document Core and why Command & History stays on PHASE HOLD.
7. Issue a bounded reconciliation disposition without authorizing G3, implementation or verification.

## 10. Round 1 source-backed limitations

This round reused the latest controlling documents and recorded source findings. It did not reopen every source-code path or revalidate every source commit. No claim is made that any target lifecycle is implemented or runtime-proven. Existing authored tests, historical CI runs and PoCs are not promoted to current passing evidence. Where exact technical mechanism, numeric threshold, supported scope or owner decision remains open, it stays open.

## 11. Authorization and change boundary

Documentation-only architecture reconciliation. No contracts, APIs, schemas, OERs, issues, tasks, implementation order, code, tests, CI, builds, APKs, migrations, database/user-data operations, runtime/device checks, PDF generation/inspection, printer dialogs or physical printing were created, executed or authorized.

**Progress: 1/3 reconciliation rounds = 33%.**


## 12. Round 2 — integrated dependency-edge adjudication (2026-12-02)

### 12.1 Adjudication rule

Each relationship is classified separately along four axes:
1. **Semantic/data owner** — authority over meaning and canonical source.
2. **Coordinator/decision authority** — authority to orchestrate a lifecycle or accept a whole-document candidate.
3. **Consumer** — may read/measure/project/derive, without acquiring write or semantic authority.
4. **Evidence maturity** — architectural placement can be settled while exact interface, implementation and runtime behavior remain open.

A directed dependency is not automatically a direct call. A mediated edge must not be implemented as an unauthorized bypass. A derived projection does not become canonical merely because another system consumes it.

### 12.2 Reconciled dependency matrix

| Edge / lifecycle | Correct direction and classification | Owner / authority boundary | Prerequisite, conditionality and status |
|---|---|---|---|
| Engine mutation intent → Command & History | E1–E7 → Command & History; intent/lifecycle input | Each engine owns domain meaning and inverse/replay semantics; Command & History coordinates logical operation | Applies to canonical user-intended mutations. Camera, selection, caret/IME composition, previews and unaccepted suggestions remain transient. Owner declarations/evidence remain open. |
| Engine domain validation + candidate → Document Core | E1–E7 → Core; domain evidence and typed candidate contribution | Engine validates its domain; Core validates document-wide structure, identity and reference integrity and alone admits/rejects the complete candidate | Core's final decision is singular. An engine PASS is not document admission. Exact applicability/evidence binding remains open. |
| Command & History → Document Core | Command & History → Core; operation context and immutable candidate hand-off | Command & History coordinates; Core decides admission | No Command & History bypass around Core. Operation ID, Candidate ID and content fingerprint are distinct; changed candidate requires fresh candidate identity/admission. Principle approved; enforcement unproven. |
| Document Core → Persistence | Core-admitted exact immutable candidate + admission evidence → Persistence | Core owns admission; Persistence independently verifies the required binding and owns durable commit/revision | Persistence cannot accept a different/stale candidate or infer admission. CAS/commit outcome/reconciliation proof remains open. |
| Persistence → Command & History | Persistence commit outcome/revision + durable publication obligation → Command & History | Persistence owns durable outcome; Command & History owns History semantics/publication | Commit success remains success if History publication is pending. Durable intent, independent delivery, idempotency and restart recovery are owner-approved policy but technically open. |
| E6 ↔ Command & History | Conditional asset operation/staging/reference lifecycle ↔ coordinator | E6 owns AssetId, bytes, metadata and asset lifecycle; Command & History coordinates compound logical operation/history | Applies only to asset-affecting operations. History reachability protects bytes; exact cross-resource recovery remains open. |
| E6 ↔ Persistence | Conditional cross-store asset catalog/metadata/bytes edge | E6 owns asset domain and bytes; Persistence owns document DB transaction/revision; Command & History coordinates end-to-end consistency; Core gates document reference admission | No ownership merger. Stage/verify/finalize/compensation and crash recovery remain open. E6 participation is conditional on assets. |
| Accepted document snapshot → Page Flow | Core-authorized accepted snapshot (or explicitly selected stable accepted candidate) → Page Flow; mediated read/consume edge | Core owns canonical document/page identity and acceptance; Page Flow derives pagination/layout | Do not imply direct Persistence-to-Page-Flow access or a Page Flow writer. Durable revision is one possible snapshot identity, not mandatory for preview/output. |
| E7 + E2 + E1 → Page Flow | E7 semantic flow rules, E2 text shaping/measurement, E1 page geometry/constraints → Page Flow; principal coordinated inputs | E7 owns question identity/group/order/continuity; E2 owns text shaping/measurement; E1 owns page frame/bounds/placement; Page Flow coordinates | This is the settled Page Flow ownership split (Engine Map Review 15). Page Flow cannot rewrite source semantics, text measurements or canonical page geometry. |
| E3/E4/E5 → Page Flow | Conditional content-extent/constraint inputs when their hosted content affects pagination; exact mediation/interface not established | E3/E4/E5 retain math/geometry/chemistry semantics; Page Flow only consumes needed layout constraints | Do not infer one universal direct edge for all content. Typed measurement and split/atomicity policies remain open. |
| E6 → Page Flow | Conditional resource-dimension/availability input, preferably mediated through the owning page/content projection unless owner review establishes otherwise | E6 owns bytes/metadata; E7 owns semantic asset relationship; E1 owns page placement | PF-E6 remains PROVISIONAL. No guessed dimensions or silent missing/corrupt asset behavior. Do not freeze a direct edge. |
| Page Flow → consumer / Document Core | Page Flow → output/layout consumers as a derived projection; to Core only when a user action changes canonical document state and requires admission | Page Flow owns orchestration/derived layout, not semantic identity or final acceptance; Core accepts any changed canonical candidate | Automatic reflow/cache does not itself become a document mutation. Explicit user-accepted page breaks/placements may be canonical E1/Core data. Fragment identity remains derived and maps back to E7 IDs. |
| Core-accepted snapshot + matching Page Flow + E1–E7 projections + E6 resources → PDF & Print | Inputs converge on PDF & Print; accepted candidate may be unsaved but stable | Core acceptance is the admission prerequisite; E1–E7 own semantic projections; Page Flow owns derived pagination; E6 owns asset bytes; PDF & Print owns composition/output | Snapshot must be one stable exact candidate and all projections must match it. Viewport/screenshots are excluded as canonical source. Output may proceed before Persistence durable save under approved policy. |
| Persistence → PDF & Print | Optional durable revision association for an output based on saved state; not a universal prerequisite | Persistence attests durable revision only; it does not authorize document admission or select semantic meaning | If output is requested from a saved revision, bind it. If output is from current Core-accepted candidate, do not block solely because no durable revision exists. SYS-PERS-OUT's earlier “snapshot unresolved” wording is superseded by approved Persistence §30 policy. |
| PDF & Print → platform print/share adapter | Composed artifact/output request → platform adapter; execution outcome returns to user/output lifecycle | PDF & Print owns artifact and output policy; platform adapter owns platform capability/dispatch outcome | PDF creation success is not proof of printer dispatch or physical print. Physical evidence remains separate and not assessed here. |
| Backup/restore/import → E1–E7/E6 → Core → Persistence | Workflow transforms source into candidate; domain owners validate; E6 validates assets; Core accepts complete candidate; Persistence commits accepted result | Workflow/importer owns decoding/mapping only; domain owners retain semantics; Core alone admits; Persistence alone commits | Restore/import cannot bypass admission or directly make reconstructed state canonical. Cross-store asset recovery remains open. |

### 12.3 Dependency graph — authoritative conceptual direction

```text
Canonical mutation:
E1–E7 intent/domain validation
          ↓
Command & History (logical operation coordination)
          ↓
Document Core (whole-candidate admission)
          ↓
Persistence (exact admitted candidate commit / DocumentRevision)
          ↓
Command & History (durable result + History publication/recovery)

Conditional asset side path:
E6 (AssetId / bytes / metadata / stage)
   ↔ Command & History (compound operation coordination)
   ↔ Persistence (durable document/resource consistency)
   ↑ Document Core gates document-reference admission

Layout and output:
Core-accepted stable snapshot
   + E7 question semantics
   + E2 text measurement
   + E1 page constraints
   + conditional E3/E4/E5 extents and E6 resources
          ↓
       Page Flow (derived pagination / fragmentation / reflow)
          ↓
PDF & Print composition ← matching E1–E7 projections + E6 managed resources
          ↓
PDF artifact / platform print-share dispatch
```

The diagram expresses dependency and authority direction, not synchronous call order or an approved transaction algorithm. Asset side effects are coordinated across owners; they do not form an alternate document-admission route.

### 12.4 Material edge corrections against the older integration ledger

The earlier edge ledger remains the historical detailed inventory. Its generic rows require the following controlling interpretation:

1. **SYS-PERS-OUT:** no longer “snapshot choice unresolved.” The approved owner policy permits a stable Core-accepted candidate before durable save. Persistence revision binding is conditional on exporting a saved revision, not a mandatory export prerequisite.
2. **SYS-CORE-PF:** not a Core-owned Page Flow command path. Core supplies accepted canonical identity/state; Page Flow consumes it and produces derived layout. A derived result returns to Core admission only if it is converted into a canonical document mutation.
3. **SYS-CH-PF:** not established as an unconditional direct interface. Command & History coordinates user-committed logical page operations; Page Flow preview/reflow is derived and transient until an explicit canonical change is proposed. Direct protocol remains unverified.
4. **PF-E6:** remains conditional/provisional. Asset dimension/availability may be mediated; no direct edge is approved.
5. **PF-E3/PF-E4/PF-E5:** content extent may be required conditionally, but the settled principal Page Flow ownership split is E7/E2/E1. Do not infer universal direct adapters or split rules from the fact that those engines can appear in questions.
6. **PF-E1:** E1 owns canonical page-space geometry and placement; Page Flow coordinates derived page assignment/fragmentation. A bidirectional table label must not imply Page Flow can rewrite E1's canonical geometry.
7. **PDF & Print input:** replace “known accepted document revision” as a universal prerequisite with “one stable Core-accepted candidate/snapshot.” A durable DocumentRevision is attached when the chosen snapshot is already committed; otherwise the accepted candidate identity governs.
8. **Engine → Persistence:** E1/E2/E3/E4/E5/E7 remain mediated through Core-admitted candidate; no direct engine database edge.
9. **Transaction Consistency:** Command & History owns coordination, not all mechanisms or domain responsibilities. E6, Persistence and Core retain their asset, storage and admission authorities.

These are reconciliations of already-approved policy and Review Entry 15 ownership decisions. They do not approve new interfaces or implementation.

### 12.5 Conditionality, parallelism and non-parallelizable gates

**Conditional edges:** E6 edges apply only where assets are referenced or modified; E3/E4/E5 layout inputs apply only to content that affects pagination; PF-E6 remains unresolved; durable Persistence revision is optional for output from an accepted unsaved candidate.

**Work that is architecturally separable:** E1–E7 can prepare domain validation/projection/measurement evidence within their own ownership; E6 can establish asset integrity evidence; PDF & Print can establish output policy/fidelity requirements; Page Flow can establish derived layout requirements. These are parallel evidence lanes, not permission to freeze independent contracts.

**Gates that cannot be bypassed or reordered semantically:**
- No canonical mutation becomes accepted without Document Core.
- No durable document state is committed without the exact Core-admitted candidate binding.
- History publication/recovery follows the Persistence durable outcome and cannot re-run the mutation.
- No Page Flow result may overwrite engine semantics or E1 canonical page geometry.
- No output may consume a rejected, cancelled, stale or moving candidate; it must bind to one stable Core-accepted snapshot and matching projections.
- Asset references cannot be treated as durable/valid until E6 integrity and Core reference admission are satisfied under the applicable operation policy.

This is dependency ordering, not a project implementation schedule.

### 12.6 Round 2 adjudication

- Principal authority/data directions: **RECONCILED**.
- Conditional versus mandatory edges: **CLASSIFIED**.
- Mediated versus direct edges: **CLASSIFIED**.
- Historical ledger conflicts with later owner decisions: **RESOLVED BY CONTROLLING INTERPRETATION**.
- Unverified interface and runtime behavior: **RETAINED OPEN**, not promoted to confirmed.
- Ownerless critical dependency: **NONE IDENTIFIED** in the reviewed architecture; technical obligations remain assigned to named owners.
- New standalone system/engine required: **NO**.
- New owner decision, contract, OER, API/schema freeze, implementation or verification: **NONE**.

**Round 2: COMPLETE.**

## 13. Round 3 — final integrated architecture map and carry-forward register

### 13.1 Consolidated ownership map

| Owner | Owns | Consumes / coordinates with | Explicitly does not own |
|---|---|---|---|
| E1 | Canonical page-space geometry, page constraints and accepted placement semantics | Core admission; Page Flow derived assignment/fragmentation; PDF projection | Whole-document admission, pagination engine, persistence |
| E2 | Text structure/semantics, shaping and measurement | Page Flow measurement; PDF semantic/render projection | Page identity/order, page pagination, document admission |
| E3 | Mathematical domain meaning and validation | Conditional Page Flow extent/atomicity inputs; PDF projection | Generic layout orchestration, canonical page state |
| E4 | Geometry/vector domain meaning and validation | Conditional Page Flow extents; PDF projection | E1 page-space ownership, generic pagination |
| E5 | Chemistry domain meaning and validation | Conditional Page Flow extents; PDF projection | Generic pagination, asset lifecycle, output composition |
| E6 | Asset identity, metadata, bytes, variants, integrity, references and asset lifecycle | Core graph/reference admission; Persistence durability; Command & History compound coordination; output resource resolution | Document admission, document database/revision, page layout |
| E7 | Question/Part identity, hierarchy, order, continuity and applicable grading semantics | Page Flow question-level inputs; Core candidate admission; PDF projection | Page identity, text shaping, pagination, persistence |
| Document Core | Document envelope/state, Core-owned Document/Page identity and canonical graph integrity; validation coordination; sole final candidate admission | E1–E7 owner validations; Command & History operation context; Persistence exact-candidate commit | Engine domain rules, history, durable commit, derived layout, rendering |
| Command & History | Logical mutation lifecycle, operation coordination, Undo/Redo/history semantics and durable History publication/recovery | Core admission; Persistence commit outcome; E6 compound lifecycle; explicit user-committed Page Flow decisions | Candidate admission, durable document commit, engine semantics, automatic reflow, rendering |
| Persistence | Durable document state, exact admitted-candidate commit, DocumentRevision/CAS, storage transactions and recovery | Core admission decision/candidate binding; Command & History coordination; E6 durable asset consistency | Admission authority, command meaning/history policy, asset identity, pagination |
| Page Flow | Cross-engine measurement aggregation; derived pagination, fragmentation, continuation, overflow and reflow | Core-accepted source; principal E7/E2/E1 inputs; conditional E3/E4/E5/E6 inputs | Canonical identities/order, E1 geometry semantics, engine meaning, durable state |
| PDF & Print | Output composition, page boxes, renderer/resources, artifact lifecycle, print/share hand-off and output fidelity | One stable Core-accepted snapshot; matching Page Flow and E1–E7 projections; E6 resources; optional Persistence revision association | Admission, durable save, source semantics, editor viewport, pagination ownership |
| UI / platform adapters | User initiation/presentation and platform dispatch/capability outcomes | Command & History for mutations; PDF & Print for output hand-off | Canonical state, admission, semantic rendering authority |

### 13.2 Unified lifecycle and dependency map

**Canonical document mutation**
~~~text
E1–E7 intent and domain-owned validation
                 ↓
Command & History — logical operation coordination
                 ↓
Document Core — whole-candidate admission
                 ↓
Persistence — exact admitted candidate durable commit / DocumentRevision
                 ↓
Command & History — History publication, pending delivery and recovery
~~~

The ordering expresses authority dependencies, not a frozen call graph or transaction protocol. E1–E7 do not write directly to Persistence. A successful Persistence commit remains successful if History publication fails; the pending publication is retried/recovered idempotently, without rollback or mutation replay. While publication is pending, reads may continue while new mutations and Undo/Redo are suspended.

**Asset lifecycle side path**
~~~text
E6 asset identity / bytes / metadata / staging / integrity
       ↕ Command & History compound-operation coordination
       ↕ Persistence durable storage consistency
       ↕ Document Core document-reference graph admission
~~~
Each owner retains its own authority. The cross-store lifecycle, compensation and crash-recovery mechanisms remain technical carry-forward obligations; this conceptual side path is not an alternate admission or storage authority.

**Layout and output**
~~~text
One stable Document Core-accepted candidate/snapshot
       + E7 question semantics
       + E2 text shaping/measurement
       + E1 page geometry/constraints
       + conditional E3/E4/E5 content extents
       + conditional E6 resource dimensions/availability
                         ↓
                 Page Flow (derived layout)
                         ↓
PDF & Print composition ← matching E1–E7 projections + E6 managed resources
                         ↓
             artifact → platform print/share hand-off
~~~
A durable Persistence revision is associated when the selected snapshot is already saved; it is not a universal prerequisite for output. An accepted unsaved candidate is eligible only when one stable snapshot is selected and every dependent layout/projection/resource is bound to that same snapshot and applicable configuration. Output success is not save success.

**Import / restore / copy**
~~~text
Source decode and mapping → owner-specific E1–E7/E6 validation and reconstruction
                         → Document Core candidate admission
                         → Persistence exact-candidate commit
                         ↔ Command & History operation/publication lifecycle
~~~
No import/restore route may bypass Core admission or directly make reconstructed state canonical. Identity remap, E6 asset copy/share, and cross-store recovery remain governed by their respective owners.

### 13.3 Canonical versus derived state

| State | Classification | Authority / rule |
|---|---|---|
| Document and Page identity; canonical graph/reference relationships | Canonical | Document Core |
| Question/Part identity, hierarchy, semantic order and continuity | Canonical domain state | E7; integrated into Core-admitted candidate |
| Accepted page geometry/placement choices | Canonical when explicitly accepted | E1 semantics; Core admission; Persistence durability |
| Engine-specific content and semantic payloads | Canonical domain state | Respective E1–E7 owner; admitted through Core |
| Asset identity, metadata, bytes, variants and lifecycle | Canonical resource state | E6; document references additionally admitted by Core |
| Durable document revision and storage state | Durable record | Persistence |
| Command operation/history publication state | Operation/history state | Command & History |
| Pagination, fragmentation, continuation, reflow and temporary preview layout | Derived/recomputable | Page Flow |
| Layout cache | Derived cache | Must bind exact source revision and relevant layout/configuration version |
| PDF artifact and print/share outcome | Output artifact/operation | PDF & Print and platform adapter; never substitutes for source admission or save |

### 13.4 Decision ledger — settled versus deferred

**Already settled (do not reopen in this reconciliation):**
1. Five shared systems and E1–E7 remain the architecture; no sixth shared system or eighth engine is required by this review.
2. Document Core is sole final admission authority; E1–E7 retain domain validation.
3. Persistence commits only the exact immutable/versioned candidate bound to valid Core admission.
4. Command & History coordinates canonical mutations; Persistence commit and History publication are separate outcomes with idempotent pending publication/recovery.
5. Session history is in-memory per open-document session; save preserves it, close discards it, reopen begins a new session.
6. Page identity/order and accepted user-chosen page geometry/placement are canonical; pagination/reflow/fragmentation are derived.
7. Page Flow's principal contributors are E7/E2/E1; E3/E4/E5 are conditional content-extent inputs; PF-E6 remains conditional/provisional.
8. PDF/Print may use a stable Core-accepted unsaved candidate; matching projections/layout/resources must share that snapshot; durable revision is optional unless the chosen snapshot is already saved.
9. E6 owns asset identity and lifecycle; Core owns document graph/reference admission; Persistence owns durable document storage.
10. Whole-document retention/purge policy remains undefined and requires a separate Project Owner decision before implementation.

**Deferred to later, separately authorized gates:**
- Document Core technical closure: candidate-bound admission evidence, owner attestations, production route/no-bypass proof, identity/relationship and serialization/evolution evidence, authentic legacy corpus, exact receipt and Persistence binding/recovery evidence, and Project Owner acceptance.
- Command & History: remains PHASE HOLD until Core technical closure and separate authorization; IG-01…IG-08 remain OPEN.
- Persistence: production conformance and executed evidence remain unestablished; revision/CAS, commit/reconciliation, backup/restore and storage recovery obligations remain with Persistence.
- Page Flow: PF-CF-01…09, L2 integration, measurable L3 acceptance/evidence and PF-E6 resolution remain open.
- PDF & Print: stable snapshot binding enforcement, matching upstream hand-offs, renderer/resource/artifact lifecycle, measurable acceptance and independent output/platform/print evidence remain open.
- Cross-system asset staging/promotion/compensation/crash recovery; restore/copy/remap; output diagnostics/resource limits; platform support and acceptance baselines remain assigned to their named owners.
- Whole-document retention/purge decision remains with Project Owner.

### 13.5 Carry-forward register — no execution authorization

| ID | Carry-forward obligation | Accountable owner(s) | Required gate / dependency | Current disposition |
|---|---|---|---|---|
| CF-01 | Close Core L1/L2/L3 within the approved scope; complete C-L2-A…E evidence and integrated admission decision proof | Document Core; E1–E7 and shared-system evidence owners; Project Owner acceptance | Core closure gate; owner evidence and acceptance | OPEN; Core NOT CLOSED |
| CF-02 | Prove every canonical producer route is mediated and no direct Persistence bypass remains | Document Core + producer owners; Persistence validates commit boundary; Command & History owns mutation path | Core/Command integration gate | OPEN; no transition authorized |
| CF-03 | Prove exact candidate immutability/version/fingerprint, admission receipt binding, Persistence commit/CAS/read-back/recovery | Document Core + Persistence | Core admission before durable commit | OPEN |
| CF-04 | Establish Command & History operation lifecycle, session history, Undo/Redo, durable History publication/recovery and E1–E7 inverse/replay | Command & History + engine owners; Persistence/Core/E6 for their boundaries | After Core technical closure and separate Project Owner authorization | PHASE HOLD; IG-01…IG-08 OPEN |
| CF-05 | Establish Persistence production conformance: exact revision/CAS, transaction integrity, backup/restore and crash/indeterminate recovery evidence | Persistence; Core and E6 at their authority boundaries | Exact Core-admitted candidate; separately authorized verification | NOT ESTABLISHED |
| CF-06 | Resolve Page Flow integration/evidence, conditional E3/E4/E5 extent rules, PF-E6 behavior, cache invalidation and measurable acceptance | Page Flow + E1/E2/E3/E4/E5/E6/E7 as applicable | Stable accepted source; owner-specific inputs; Core admission for canonical changes | PF-CF-01…09 OPEN; PF-E6 provisional |
| CF-07 | Establish PDF & Print stable snapshot binding, matching layout/semantic/resource projections, artifact lifecycle, renderer fidelity and platform/print acceptance | PDF & Print + Core, Persistence, Page Flow, E1–E7, E6 and platform adapters | Stable Core-accepted candidate; matching projections; approved output baseline | NOT READY / NOT ACCEPTED |
| CF-08 | Complete E6 cross-store asset lifecycle, integrity/reference accounting, compensation and crash recovery | E6 + Persistence + Core + Command & History | Owner-specific asset rules; Core reference admission; durable storage coordination | OPEN / evidence incomplete |
| CF-09 | Define import/restore/copy/remap identity rules and prove all routes use admission and coordinated durability | Producer/import owners + E1–E7/E6 + Core + Persistence + Command & History | Core admission and applicable asset lifecycle | OPEN |
| CF-10 | Decide whole-document retention/purge policy | Project Owner; Persistence/E6 advise within their own scopes | Explicit owner decision before implementation | UNDEFINED |
| CF-11 | Approve output formats/platforms, measurable quality/resource limits, diagnostics and independent acceptance baseline | Project Owner / product acceptance authority + PDF & Print + platform owners | Before output acceptance/production sign-off | OPEN |
| CF-12 | Convert approved architecture into contracts/OER/interfaces/schemas and an implementation/verification sequence | Project Owner and named system/engine owners | Separate future authorization; Core/other prerequisite gates honored | NOT STARTED / NOT AUTHORIZED |

The register assigns ownership and sequencing constraints only. It does not create tasks/issues, issue OERs, approve contracts, freeze interfaces/schemas, set deadlines, or authorize implementation, testing or verification.

### 13.6 Blockers and parallelizable lanes

**Hard architectural blocker:** Document Core remains OPEN / NOT CLOSED (L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE). Consequently, the canonical mutation/admission/commit path is not eligible for an implementation-ready integrated hand-off. Command & History remains PHASE HOLD until Core technical closure and separate owner authorization.

**Independent evidence/design lanes that may be prepared without bypassing the blocker:** E1–E7 may clarify their own semantics, validation and projection evidence; E6 may prepare its asset-integrity evidence; Persistence may document its storage/recovery evidence; Page Flow may refine derived-layout requirements; PDF & Print may define output acceptance needs. These lanes do not authorize interface freeze, integration implementation or production claims.

**No critical ownerless obligation identified.** Where multiple owners appear, the table preserves each authority boundary; coordination does not transfer ownership.

### 13.7 Round 3 bounded disposition

- One consolidated five-system/E1–E7 ownership map: **ISSUED**.
- Canonical/derived state boundary: **RECONCILED**.
- Mutation, asset, layout/output and restore lifecycle dependencies: **CONSOLIDATED**.
- Settled decisions separated from deferred design/evidence: **RECORDED**.
- Named carry-forward obligations and gates: **ASSIGNED**.
- Ownerless critical dependency or new architecture element: **NONE IDENTIFIED**.
- Existing system audit and technical dispositions: **PRESERVED UNCHANGED**.
- Contracts, OERs, API/schema/interface freeze, implementation order, code, tests or verification authorization: **NONE**.

**Round 3: COMPLETE — 3/3 = 100%. Five-system architecture reconciliation is CLOSED within its bounded documentation-only scope.** This is not technical/system closure, production readiness, acceptance, G3 commencement or implementation authorization.
