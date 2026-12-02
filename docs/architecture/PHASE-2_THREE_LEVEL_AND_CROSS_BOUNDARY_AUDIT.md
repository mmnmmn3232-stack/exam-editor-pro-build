# Phase 2 — Three-Level Separation & Cross-System / Engine Boundary Audit

**Project:** Exam Editor Pro  
**Phase:** Phase 2  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map`  
**Status:** OPEN — documentation-only audit and planning  
**Opened:** 2026-12-02  
**Entry condition:** SATISFIED — Page Flow and PDF & Print bounded functional audits are both closed (five rounds each).  
**Audit round:** Round 1 — controlling baseline and level-taxonomy reconciliation  
**Controlling source:** `PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`, especially §§18.1–18.6, §56, and engine sections §§4–10/§15.  
**Purpose:** Execute the owner-approved review of L1/L2/L3 placement, single-owner responsibility, and cross-system/engine boundaries before the Phase 2 implementation plan is assembled.

---

## 1. Authorization, scope, and hard limits

This audit covers exactly five shared systems — Document Core, Command & History, Persistence, Page Flow, PDF & Print — and seven engines — E1 through E7.

It is a documentation and planning activity only. It may inspect existing source records and reconcile existing decisions. It may update audit/planning documents. It does **not** authorize:
- creating, approving, freezing, or issuing contracts, APIs, schemas, OERs, or interface definitions;
- issuing evidence requests;
- application code changes, tests, CI, builds, APKs, migrations, database operations, runtime/device verification, PDF generation/inspection, or physical printing;
- technical closure, production readiness, or production acceptance;
- any change to an owner-approved responsibility, product scope, or phase boundary without the required explicit owner decision.

A bounded audit closure is not technical completion. A specified test is not an executed test. A documented L3 criterion is not L3 evidence.

## 2. Entry-gate verification

| Required predecessor | Controlling record | Result |
|---|---|---|
| Page Flow bounded audit | Unified register §56, CS-03 closure record and adequacy challenge; current disposition in §18.1 | **PASS — CLOSED**, five rounds; 9/9 bounded closure conditions passed. Technical status remains L1 PARTIAL / L2 NOT MET / L3 NOT ASSESSABLE; PF-CF-01…09 remain open. |
| PDF & Print bounded audit | Unified register §56, CS-04 Round 5; current disposition in §18.1 | **PASS — CLOSED**, five rounds. Technical status remains L1 PARTIAL / L2 NOT MET / L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED technically. |

**Entry decision: OPEN THIS AUDIT.** Both predecessor audit tracks have reached their declared bounded stopping point. Their unresolved technical findings are carried forward; they do not invalidate the entry gate and are not re-audited here.

## 3. Controlling source hierarchy

1. Explicit Project Owner decisions and owner-approved decisions in their controlling records.
2. The consolidated current status and ownership/dependency map in the unified register §18.1–§18.6.
3. Current owner-approved engine specifications and system-specific audit plans.
4. Detailed integration edge ledger and specialist audit evidence.
5. Historical/proposed material, only where not superseded and only with its status preserved.

A proposal, draft, recommendation, historical snapshot, or test specification must never be promoted to an approved decision by repetition or incorporation. E5's current redesign authority in §8.0 and replacement level boundaries in §8.0-K control over superseded E5 history. The specialist system and engine records remain valid detailed sources within their stated scope.

## 4. Audit method and classification rules

Every material decision/responsibility/edge will be recorded with:
- stable audit ID;
- statement of the decision or responsibility;
- owner (one accountable authority);
- current level and proposed correct level;
- related systems/engines and consuming parties;
- prerequisite and downstream dependency;
- status: CORRECT, MOVE, MISSING, CONFLICTED, or UNRESOLVED;
- authority/source reference;
- required next action and gate.

The following distinctions are mandatory:
- **Level placement** is separate from **level completion**.
- **Owner** is separate from **consumer**, **coordinator**, and **evidence contributor**.
- **Domain validation** is separate from **whole-document admission**.
- **Canonical state** is separate from **derived layout/cache** and **output artifact**.
- **Audit/planning closure** is separate from implementation, executed evidence, technical closure, and production acceptance.
- An integration edge does not transfer ownership.
- A dependency does not imply serial execution unless the dependency is genuinely blocking.

No reclassification or owner transfer is applied merely because an audit row recommends it. A disputed or owner-controlled change remains UNRESOLVED pending explicit decision.

## 5. Round 1 — baseline and initial level-taxonomy findings

### 5.1 Critical cross-track taxonomy finding

The records currently use the same L1/L2/L3 labels with materially different meanings:

| Source family | L1 | L2 | L3 |
|---|---|---|---|
| Shared-system maturity model (§56, §4) | Architectural foundation and ownership | Complete functional specification, integration workflows, feasibility and Phase 2 engineering readiness | Implementation conformance, executed tests, device/PDF/print evidence, production acceptance and operational maturity |
| Method D engine model | Foundation & Architecture | Complete Current Capabilities | Engineering Maturity & Future Readiness |
| Several engine-specific records | Minimum/integrated foundation | Complete operational release capability (for example E4 dynamic 2D; E5 release-one F1–F4) | Production hardening and/or separately governed future extensions |
| Project-wide governing rules (§1) | Functional foundation | Functional completeness (not implementation order) | Capabilities planned for Phase 3, with architecture prepared during Phase 2 |

**Finding AUD-TAX-001 — CROSS-TRACK SEMANTIC MISMATCH / P1.** The level labels are not yet shown to be semantically aligned across the project. The shared-system model defines L2 as specification/feasibility readiness and L3 as implementation conformance/production acceptance; Method D and several approved engine baselines use L2 for complete current/release capability and L3 for engineering maturity/future readiness. This finding does **not** invalidate or reopen the owner-approved E1–E6 level specifications. It requires a crosswalk that preserves each approved capability allocation while making explicit which parts are Phase 2 definition/feasibility work and which implementation/evidence belongs to Phase 3 or a later release. E7's §15.6 level proposal must be checked separately for explicit approval provenance.

**Required treatment:** preserve all owner-approved per-engine/system scopes as written; do not silently rewrite them to force identical labels. The audit must build a crosswalk that distinguishes (a) the level's *capability/maturity meaning*, (b) when its requirements and acceptance methods are specified, and (c) the project phase in which implementation and evidence are authorized. A project-wide normalization recommendation and any owner decision it requires must be recorded before final matrices or execution waves are declared authoritative.

**Current owner:** Project Owner for project-wide level semantics and phase boundary; each engine/system owner remains responsible for its own scope allocation.  
**Affected:** all 12 audited owners.  
**Gate:** must be resolved or explicitly owner-dispositioned before the final level matrix and Phase 2 execution plan can be approved.

### 5.2 Initial per-owner level and authority baseline

| ID | Owner | Controlling level/source position | Initial audit status | Main issue to verify |
|---|---|---|---|---|
| OWN-E1 | E1 — Page & Canvas | §4.2–§4.4 read under §54.1–§54.3 | **READY — OWNER-REVIEWED AND APPROVED BASELINE** | Preserve the accepted three-level specification. Older proposed/open wording in §§4 and 37–38 is superseded as a current-status label. Audit only its cross-project level/phase mapping; do not reopen E1 scope. |
| OWN-E2 | E2 — Text | §5.2–§5.4 read under §54.1–§54.3; §5.8 owner decisions; Phase 2 roadmap | **READY — OWNER-REVIEWED AND APPROVED BASELINE** | Preserve the accepted three-level specification and the separately approved TextBlock/TextRun concept, 11 PoC capabilities and comparative validation policy. Reconcile only how the accepted capability levels map to Phase 2 preparation versus Phase 3 production implementation; do not reopen E2 scope or approvals. |
| OWN-E3 | E3 — Mathematics & Matrix | §6.2–§6.4 and §54.1–§54.3; Method D | **READY — OWNER-REVIEWED AND APPROVED THREE-LEVEL BASELINE** | Preserve accepted scope and levels. The remaining audit is cross-project taxonomy/phase mapping, not re-approval of E3. CAS/library selection remains deferred to technology evaluation; WebView remains confined to the specialist mathematics editor surface. |
| OWN-E4 | E4 — Geometry | §7.2–§7.4; owner-approved L1/L2/L3 | **APPROVED SCOPE / VERIFY CROSSWALK** | L1 architecture/contracts; L2 complete dynamic 2D release capability; L3 hardening and non-operational 3D foundation only. Confirm its meaning against project-wide level taxonomy without changing approved scope. |
| OWN-E5 | E5 — Chemistry | §8.0-K.2–K.4; owner-approved replacement levels | **APPROVED SCOPE / VERIFY CROSSWALK** | L1 integrated C1–C4 foundation; L2 all approved F1–F4 release-one capability; L3 production maturity and separately approved extensions. Superseded C1–C6/legacy level material must not leak into current allocation. |
| OWN-E6 | E6 — Assets | §9.11; owner-approved L1/L2/L3 and traceability | **APPROVED SCOPE / VERIFY CROSSWALK** | L1 safe, recoverable managed-asset foundation; L2 complete release-one asset lifecycle; L3 hardening/scale/compatibility. Reconcile all cross-store ownership without moving AssetId/lifecycle from E6. |
| OWN-E7 | E7 — Exam & Question | §15.6; three-level capability proposal | **PROPOSED — OWNER APPROVAL NOT ESTABLISHED IN THE CITED SECTION** | L1/L2/L3 are explicitly proposed and cumulative; verify later owner approval or retain as proposal. Preserve E7 semantic ownership and Core admission authority. |
| OWN-DC | Document Core | §56 §16, §18.1; companion three-level adjudication and final implementation-definition matrix | **PLANNING DEFINITION COMPLETE; TECHNICAL L1/L2 NOT MET; L3 NOT ASSESSABLE** | Core's L1/L2 boundaries, C-L2-A…E, admission authority, field/identity declarations, and L3 proposal-only domains; do not mistake planning closure for technical closure. |
| OWN-CH | Command & History | §56 CS-01/G6; command/history and cross-system records | **BOUNDED AUDIT CLOSED; IMPLEMENTATION PHASE HOLD** | Logical mutation/operation lifecycle, Undo/Redo, session history and durable History publication/recovery; Core admission and Persistence commit remain external authorities. |
| OWN-PER | Persistence | §56 CS-02/G6; persistence audit plan and §18.1 | **FORMAL REVIEW CLOSED FOR AUDIT; PRODUCTION CONFORMANCE NOT ESTABLISHED** | Durable exact-candidate commit, revision/CAS, transactions, backup/restore and recovery; no ownership of semantic meaning, admission, AssetId, or pagination. |
| OWN-PF | Page Flow | §56 CS-03 and §18.1 | **BOUNDED AUDIT CLOSED; L1 PARTIAL / L2 NOT MET / L3 NOT ASSESSABLE** | Derived pagination/reflow/fragmentation; PF-CF-01…09 remain open; PF-E6 remains conditional/provisional. |
| OWN-OUT | PDF & Print | §56 CS-04 and §18.1 | **BOUNDED AUDIT CLOSED; L1 PARTIAL / L2 NOT MET / L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED** | Output composition, page boxes, resources, artifact lifecycle, print/share and measurable acceptance; consume a stable Core-accepted snapshot and matching upstream projections. |

### 5.3 Cross-owner ownership baseline

The following owner map is already controlling in §18.2 and is **carried forward, not re-approved or reallocated** by this audit:

| Owner | Sole authority / responsibility | Explicit non-ownership boundary |
|---|---|---|
| E1 | Canonical page-space geometry, page constraints and accepted placement semantics | Whole-document admission, pagination engine, persistence |
| E2 | Text structure/semantics, shaping and measurement | Page identity/order, pagination, document admission |
| E3 | Mathematical domain meaning and validation | Generic layout orchestration, canonical page state |
| E4 | Geometry/vector domain meaning and validation | E1 page-space ownership, generic pagination |
| E5 | Chemistry domain meaning and validation | Generic pagination, asset lifecycle, output composition |
| E6 | Asset identity, metadata, bytes, variants, integrity, references and asset lifecycle | Document admission, document database/revision, page layout |
| E7 | Question/Part identity, hierarchy, order, continuity and applicable grading semantics | Page identity, text shaping, pagination, persistence |
| Document Core | Document envelope/state, Core-owned Document/Page identity, canonical graph integrity, validation coordination and sole final candidate admission | Engine domain rules, history, durable commit, derived layout, rendering |
| Command & History | Logical mutation lifecycle, operation coordination, Undo/Redo/history semantics and durable History publication/recovery | Candidate admission, durable document commit, engine semantics, automatic reflow, rendering |
| Persistence | Durable document state, exact admitted-candidate commit, DocumentRevision/CAS, storage transactions and recovery | Admission authority, command meaning/history policy, asset identity, pagination |
| Page Flow | Cross-engine measurement aggregation; derived pagination, fragmentation, continuation, overflow and reflow | Canonical identities/order, E1 geometry semantics, engine meaning, durable state |
| PDF & Print | Output composition, page boxes, renderer/resources, artifact lifecycle, print/share hand-off and output fidelity | Admission, durable save, source semantics, editor viewport, pagination ownership |

**Invariant:** every row in subsequent matrices must identify exactly one accountable owner. Other parties are consumers, coordinators, prerequisite owners, or evidence contributors. Multiple parties do not become co-owners merely by participating in an edge.

### 5.4 Initial vertical-separation findings

| ID | Finding | Current classification | Owner / affected parties | Required action |
|---|---|---|---|---|
| AUD-V-001 | Earlier E1 text describes its L1/L2 split as proposed, but §54.1–§54.3 later records E1 as READY with an owner-reviewed and approved three-level baseline and explicitly supersedes the older status labels. | CORRECTED — APPROVED BASELINE | E1; Project Owner | Preserve E1 unchanged. Map its accepted levels to the project-wide Phase 2/Phase 3 boundary; no re-approval or scope rewrite. |
| AUD-V-002 | Earlier E2 text describes its levels as proposed, but §54.1–§54.3 later records E2 as READY with an owner-reviewed and approved three-level baseline. The roadmap still assigns Phase 2 research/contracts/PoC and Phase 3 production implementation. | CORRECTED — APPROVED BASELINE; PHASE CROSSWALK OPEN | E2; Project Owner; E1; PDF & Print | Preserve E2 unchanged. Reconcile accepted capabilities with the project phase boundary and distinguish approved PoC criteria from production acceptance. |
| AUD-V-003 | §54.1–§54.3 records E3 as READY with an owner-reviewed and approved three-level baseline. The cross-project meaning/phase mapping still requires reconciliation. | APPROVED BASELINE; CROSSWALK OPEN | E3; Project Owner; all owners | Preserve E3's approved levels; verify only cross-project taxonomy/phase consistency. Do not reopen CAS selection. |
| AUD-V-004 | E4 L2 includes complete operational dynamic 2D capabilities, while E4 L1 is architecture/contracts and L3 is maturity/hardening. | CORRECT WITH TAXONOMY CROSSWALK REQUIRED | E4; E1/E2/E7; shared systems | Preserve approved E4 scope; distinguish Phase 2 specification/evidence planning from Phase 3 operational implementation and later L3 acceptance. |
| AUD-V-005 | E5's current approved replacement levels are clear, but extensive historical/superseded level material remains in the same register. | CORRECT WITH SUPERSESSION CONTROL | E5; E1/E2/E6/E7; shared systems | Use only §8.0-K as current allocation; keep historical material visibly superseded and out of active matrices. |
| AUD-V-006 | E6's owner-approved L1/L2/L3 decomposition is detailed; cross-store staging, promotion, compensation and recovery remain implementation/evidence obligations across E6, Persistence, Core and Command & History. | CORRECT WITH OPEN INTEGRATION GAPS | E6; Core; Persistence; Command & History | Preserve E6 asset authority; classify shared lifecycle proof at the correct level and owner-specific gates. |
| AUD-V-007 | E7's §15.6 level allocation is labelled proposed for owner approval. §55 closes the E7 functional/specification audit but expressly preserves existing approved decisions and does not itself explicitly approve the proposed L1/L2/L3 allocation. | UNRESOLVED — APPROVAL PROVENANCE CHECK | E7; Project Owner; Core; E2; E6; Page Flow; PDF & Print | Search controlling owner-decision records for explicit level approval. Until found, retain the level allocation as proposed; audit closure alone is not level approval. |
| AUD-V-008 | Document Core L3 domains are proposal-only/conditional; L3 cannot be treated as accepted scope or complete because a planning matrix exists. | CORRECT / OPEN SCOPE | Document Core; Project Owner | Preserve L3 NOT ASSESSABLE until scope and measurable acceptance are approved; keep technical L1/L2 NOT MET. |
| AUD-V-009 | Page Flow L1 PARTIAL, L2 NOT MET, L3 NOT ASSESSABLE are technical maturity findings, not failures of its now-closed bounded audit. | CORRECT / CARRY FORWARD | Page Flow; E1/E2/E3/E4/E5/E6/E7; Core; Command & History; Persistence; PDF & Print | Carry PF-CF-01…09 and PF-E6 provisional state into the dependency matrix. |
| AUD-V-010 | PDF & Print L1 PARTIAL, L2 NOT MET, L3 NOT ASSESSABLE and NOT READY / NOT ACCEPTED are technical findings, not a reason to reopen its bounded audit. | CORRECT / CARRY FORWARD | PDF & Print; Core; Persistence; Page Flow; E1–E7; E6; platform adapters | Carry CF-07 and output acceptance obligations forward; do not claim production readiness. |

### 5.5 Initial horizontal-ownership findings

| ID | Boundary / invariant | Controlling owner | Consumers / related parties | Audit status |
|---|---|---|---|---|
| OWN-BND-001 | Domain payload meaning and validation | Respective E1–E7 engine | Core admission; Page Flow and PDF consume relevant projections | SETTLED |
| OWN-BND-002 | Whole-document candidate admission / ACCEPTED or REJECTED | Document Core only | E1–E7 validators; Command & History; Persistence | SETTLED — non-transferable |
| OWN-BND-003 | Logical mutation, reversible operation, Undo/Redo and History publication | Command & History | Engines, Core, Persistence, E6 | SETTLED — does not admit or durably commit the document |
| OWN-BND-004 | Durable document state, revision/CAS, storage transaction and recovery | Persistence | Core, Command & History, E6 | SETTLED — no semantic ownership |
| OWN-BND-005 | Asset identity/bytes/metadata/reference lifecycle | E6 | Core graph admission; Persistence durability; Command & History coordination; PDF resource resolution | SETTLED — Core owns document reference admission, not AssetId |
| OWN-BND-006 | Document/Page identity and canonical document graph | Document Core | E1, E7, E6, Page Flow, Persistence | SETTLED |
| OWN-BND-007 | Question/Part/content identity, semantic hierarchy/order and grading meaning | E7 | Core admission; Page Flow; PDF & Print | SETTLED |
| OWN-BND-008 | Canonical page geometry/placement semantics | E1 | Core admission; Page Flow; PDF & Print | SETTLED |
| OWN-BND-009 | Derived pagination, fragmentation, continuation, overflow and reflow | Page Flow | E1/E2/E7 and conditional E3/E4/E5/E6; PDF & Print | SETTLED — exact integration contracts remain open |
| OWN-BND-010 | Output composition, renderer/resources, artifact lifecycle, print/share and fidelity acceptance | PDF & Print | Core, Persistence (when saved revision), Page Flow, E1–E7, E6, platform adapters | SETTLED |
| OWN-BND-011 | Canonical versus derived state classification | Relevant canonical owner; Page Flow owns derived layout; Persistence owns durability | Core, E1, E7, E6, PDF & Print | SETTLED |
| OWN-BND-012 | Whole-document retention/purge policy | Project Owner | Persistence and E6 advise within their scopes | UNRESOLVED — CF-10 |

### 5.6 Initial cross-boundary dependency register

The following are architecture/dependency edges, not approved API contracts or frozen call sequences.

| ID | Producer / authority | Consumer / related owner | Dependency / hand-off | Status / gate |
|---|---|---|---|---|
| EDGE-001 | E1–E7 domain owners | Document Core | Typed payloads and domain validation declarations consumed for whole-document admission | Core L1/L2 gate; owner declarations and proof remain open |
| EDGE-002 | Document Core | Persistence | Exact immutable admitted candidate and admission binding for durable commit | Critical; Core admission precedes Persistence commit |
| EDGE-003 | Persistence | Command & History | Commit outcome/revision for History publication/reconciliation | Critical; commit and History publication remain distinct outcomes |
| EDGE-004 | Command & History | E1–E7 producers | Logical mutation lifecycle, preview/commit/cancel, inverse/replay and mutation coordination | C&H PHASE HOLD until Core technical closure and separate authorization |
| EDGE-005 | E6 | Document Core | Asset references/graph closure; Core validates document-reference integrity | Asset identity stays E6-owned |
| EDGE-006 | E6 | Persistence | Durable bytes and cross-store consistency | Staging/promotion/compensation/recovery proof open |
| EDGE-007 | E6 | Command & History | Compound asset operation coordination and safe undo/redo retention | Cross-store lifecycle gate open |
| EDGE-008 | Document Core | Page Flow | Stable Core-owned Document/Page identity and accepted source snapshot | Stable Page ID representation and exact hand-off proof open |
| EDGE-009 | E1 | Page Flow | Canonical page-space geometry, page constraints, units/frame/precision | Direct target edge; contract details open |
| EDGE-010 | E2 | Page Flow | Typed text measurement, shaping and break-relevant constraints | Direct target edge; shared measurement adapter open |
| EDGE-011 | E3/E4/E5 | Page Flow | Conditional content extents/atomicity and legal-break inputs | Conditional on content; each engine retains domain meaning |
| EDGE-012 | E6 (route unresolved) | Page Flow | Resource dimensions/availability projection | CONDITIONAL / PROVISIONAL; direct versus E1/E7-mediated route unresolved |
| EDGE-013 | E7 | Page Flow | Question/Part identity, semantic order, continuity and legal fragmentation constraints | Direct semantic edge; REQ-Q-005 remains PROPOSED; split policy open |
| EDGE-014 | Page Flow | Command & History + Document Core | Reflow proposal, preview/commit/cancel; Command & History owns operation lifecycle and Core admits canonical user-committed changes | Proposal/rollback hand-off open |
| EDGE-015 | Page Flow | Persistence | Derived layout/cache invalidation and optional durable-layout policy | Derived by default; durable-versus-derived details/cache binding open |
| EDGE-016 | Page Flow | PDF & Print | Layout/fragment projection for the exact accepted snapshot | Revision-bound layout hand-off open |
| EDGE-017 | Document Core | PDF & Print | One stable Core-accepted candidate/snapshot | Required output source; no admission transfer |
| EDGE-018 | E1–E7 | PDF & Print | Matching semantic/render projections for that same snapshot | Owner-specific adapters/projections open |
| EDGE-019 | E6 | PDF & Print | Managed resource resolution and missing/corrupt-resource behavior | E6 retains asset authority; output resolver/lifecycle open |
| EDGE-020 | Persistence | PDF & Print | Durable revision association when the selected accepted snapshot is already saved | Conditional, not universal prerequisite; output success is not save success |
| EDGE-021 | PDF & Print | Platform adapters | Artifact publication and print/share dispatch/outcomes | Platform support, cancellation, media/scaling and acceptance baseline open |
| EDGE-022 | Import/restore producers | E1–E7/E6, Document Core, Persistence, Command & History | Owner-specific reconstruction/validation → Core admission → exact-candidate commit with coordinated operation lifecycle | No bypass permitted; identity remap and cross-store recovery open |

### 5.7 Canonical / derived / durable / output boundary

| State | Classification | Owner |
|---|---|---|
| Document and Page identity; canonical graph/reference relationships | Canonical | Document Core |
| Question/Part identity, hierarchy, semantic order and continuity | Canonical domain state | E7 |
| Accepted page geometry and placement choices | Canonical when explicitly accepted | E1, subject to Core admission and Persistence durability |
| Engine-specific semantic payload | Canonical domain state | Respective E1–E7 owner |
| Asset identity, metadata, bytes, variants and lifecycle | Canonical resource state | E6 |
| Durable document revision/storage state | Durable record | Persistence |
| Operation/history publication state | Operation/history state | Command & History |
| Pagination, fragmentation, continuation, reflow and temporary preview | Derived/recomputable | Page Flow |
| Layout cache | Derived cache bound to exact source/configuration | Page Flow, with Persistence only if an explicit durable policy is approved |
| PDF artifact and print/share outcome | Output artifact/operation | PDF & Print and platform adapter |

## 6. Round 1 preliminary disposition

### 6.1 What is established

- Entry gate is satisfied; this audit is open.
- The current five-system status and carry-forward obligations are taken from §18.1–§18.6.
- The controlling ownership split and canonical/derived state boundaries are identified without transferring ownership.
- The principal mutation, asset, pagination and output dependency directions are inventoried.
- The current technical maturity states of the five systems are explicitly preserved.
- The E1/E2/E7 proposed-status caveats and the E3 Method D consistency caveat are exposed rather than silently promoted.

### 6.2 What remains unresolved

1. Project-wide L1/L2/L3 taxonomy and its relationship to Phase 2 versus Phase 3.
2. Final approved level allocation for E1 and E2; final project-wide consistency disposition for E3 Method D.
3. Whether E7 §15.6 has a later explicit owner approval; otherwise it remains proposed.
4. A full requirement/decision-level mapping for all 12 owners, including all owner-approved exceptions and supersession references.
5. Complete edge-by-edge reconciliation against the specialist integration ledger and system-specific plans.
6. Owner and gate disposition for every open cross-boundary decision, including PF-E6, stable Page ID, E1 coordinate contract, E2–E5 measurement/break adapters, Page Flow proposal/rollback, Persistence derived-layout policy, and PDF accepted-snapshot/projection mapping.
7. The whole-document retention/purge decision (CF-10), which remains with the Project Owner.
8. A complete dependency-aware parallelization matrix and level-transition gates.

### 6.3 Next bounded action

**Round 2 — owner-by-owner vertical allocation audit.** Reconcile each owner's L1/L2/L3 requirements and decision records against the controlling taxonomy, phase boundary, approval provenance, and supersession rules. Preserve E1–E6 approved baselines and reconcile their cross-project level/phase mapping without reopening them; resolve E7's level-approval provenance; then audit the five shared systems' detailed level allocations against the same taxonomy. Do not re-open their bounded functional audits. Do not create contracts or execute tests.

### 6.4 Round 1 status

**ROUND 1 COMPLETE — BASELINE ESTABLISHED; FULL AUDIT OPEN.**  
This is not a final judgment on level correctness, no ownership changes are made, and no implementation or production acceptance is authorized.
