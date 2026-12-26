# NOON — Execution Roadmap for Phases 2–4
## V1.1 — Owner Approved Planning Baseline

- **Status:** `V1.1 — Owner Approved Planning Baseline` (planning approval only; not an implementation authorization).
- **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`
- **Branch:** `docs/noon-roadmap-v1`
- **Base branch:** `docs/roadmap-preparation-package`
- **Protected baseline:** frozen production `Run #1967` remains untouched; original repository `Xhdkxnnd/exam-editor-pro` is protected and is not a target of this roadmap branch.
- **Scope:** Seven engines (E1–E7), five shared systems, teacher-facing work, template, legacy checkpoints, infrastructure, governance and UI.
- **Phase model:** Proposed Phase 2 = Waves 1–4; proposed Phase 3 = Wave 5; Phase 4 remains open and unapproved.
- **Time/resource policy:** No dates, durations, staffing assumptions or capacity promises are assigned.

> This document converts the completed A–J planning inputs into a proposed dependency-constrained execution order. It does not alter V5, the functional audit register, the A–J outputs, V0.3, source code, tests, CI or Run #1967. Every implementation and acceptance gate remains subject to separate authorization and evidence.

---

## 1. Authority, source lineage and interpretation

### 1.1 Authority order

1. **V5 architecture** is the architectural authority for ownership, boundaries and canonical document behavior.
2. **Functional Audit Register (FAR)** is the functional source for component capabilities, L1/L2/L3 classifications, open implementation evidence and system constraints.
3. **A–J preparation package** supplies the approved scope, 22 Work Packages, dependency relationships, readiness constraints, localized pending decisions and preparation closure.
4. **V0.3** is an unapproved technical input only. It is reconciled below; it does not supersede any source above.
5. **This V1.1** is the Project Owner-approved planning baseline for the proposed wave/phase placement only. It does not authorize implementation, scope changes, code/tests/CI/build/APK, PRs or merges.

### 1.2 Source pins inspected for this draft

| Source | Branch / location | Blob SHA | Use in this roadmap |
|---|---|---|---|
| V5 master architecture | `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` | `cabce9176060b4799c65f2238844fc544d2251cb` | Architectural ownership and boundaries |
| Functional Audit Register | `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `9b03b6507059254298ce3b4666e7192ed2a541d5` | 36 component-level L1/L2/L3 slices; REQ-TEXT-005; IG-01…IG-08; §14.7 crosswalk |
| Master Scope Register | `docs/roadmap-preparation-package:docs/roadmap-preparation/MASTER_SCOPE_REGISTER.md` | `e02309f1b19db947a5b0fc465df03b4122423512` | 88 consolidated records and six Pending Decisions |
| Work Package Register | `docs/roadmap-preparation-package:docs/roadmap-preparation/WORK_PACKAGE_REGISTER.md` | `6f3d854e96df096f909dbc4eb66855e49eff537e` | All 22 WPs and their boundaries |
| Dependency Map | `docs/roadmap-preparation-package:docs/roadmap-preparation/DEPENDENCY_MAP.md` | `d3127382cef34918f520541029174cd9243d0336` | Mandatory/partial/coordination/integration/external relationships |
| Integration Dependency Early Validation Map | `docs/roadmap-preparation-package:docs/roadmap-preparation/INTEGRATION_DEPENDENCY_EARLY_VALIDATION_MAP.md` | `2934e4c80d94355c4556f99c7ac484a8c65ffe5c` | Early contracts, IG questions, validation and integration boundaries |
| Priority & Readiness Matrix | `docs/roadmap-preparation-package:docs/roadmap-preparation/PRIORITY_READINESS_MATRIX.md` | `cf4279219c3eb9f0f2b053cfc02d14ef812f9676` | Relative sizing, priority, readiness and resource uncertainty |
| Phase Structuring Inputs & Constraints | `docs/roadmap-preparation-package:docs/roadmap-preparation/PHASE_STRUCTURING_INPUTS_CONSTRAINTS_ANALYSIS.md` | `c9724c386c9482a9e04a29d3d5d7fdf77f601366` | Phase boundary constraints and Phase 4 candidates |
| A–J Readiness Report (Stage J, Round 163) | `docs/roadmap-preparation-package:docs/roadmap-preparation/ROADMAP_PREPARATION_READINESS_REPORT.md` | `cd7e09f18b80cd8cd21eb7e4dee027d6782f4b18` | Readiness and §9 exception baseline |
| A–J Progress Register | `docs/roadmap-preparation-package:docs/roadmap-preparation/NOON_ROADMAP_PREPARATION_PROGRESS.md` | `2d592222f26c5f75e901443c42320591e7ca849b` | Stage closure and Round 010 disambiguation |
| Approved preparation methodology | `docs/roadmap-preparation-package:docs/roadmap-preparation/NOON_ROADMAP_PREPARATION.md` | `8d60c13f260fc53ca032660fd59e968f7aa42bbc` | Governs the A–J preparation method; immutable input to this roadmap; methodology is not modified |
| V0.3 execution roadmap | `docs/noon-dependency-priority-matrix-v0.3:docs/architecture/NOON_PHASE_2_TO_4_COMPREHENSIVE_EXECUTION_ROADMAP.md` | `cfbdb81fb72c0b5fad41e24df8d9c7a1ba39edb5` | Technical candidate reconciliation only |

**A–J state:** Stage J was owner-closed in Progress Register Round 164 as `CLOSED — Ready with Exceptions`; A–J is `COMPLETE — Ready with Exceptions`. This closes preparation only. It does not itself approve this roadmap, a final phase allocation, Phase 4, or implementation.

### 1.3 Rules for reading the roadmap

- L1/L2/L3 describe capability maturity. They do **not** create a universal level-by-level serial sequence.
- Only a relationship classified as mandatory creates a strict predecessor barrier. Partial dependencies, coordination and integration permit bounded parallel work under explicit contracts.
- A design/contract activity may start before its implementation gate. A contract being drafted is not proof that its prerequisite is implemented or accepted.
- Component levels remain assigned to their existing WPs. Sub-slices are not additional WPs.
- No full WP is treated as Ready merely because its planning decomposition is complete.
- Phase 2/3 placement below is a proposed baseline for owner review, not a source fact or an approved final allocation.

---

## 2. V0.3 reconciliation

The V0.3 source is explicitly a draft and its header does not confer approval. The judgment column is populated for every reconciled item.

| V0.3 item / claim | Reconciliation against controlling sources | Judgment |
|---|---|---|
| VS-01 — create an exam document, save and restore it | Retain as a proposed vertical proof slice across E7, Core, CH and Persistence. Its acceptance must prove stable identity, admission and durable restore; it is not a new WP. | **يُحتفظ به كمدخل** |
| VS-02 — create/edit/move a text question with stable identity and order | Retain as a proposed vertical proof slice building on VS-01 and involving E7, E2, E1, Core, CH and Persistence. Contract preparation can proceed early; acceptance depends on VS-01 and real integration. | **يُحتفظ به كمدخل** |
| V0.3 line 640 — “لا Legacy Feature Parity، ولا Dynamic Grade Grid” | A–J retains `Grade Grid` within `E7-WP-002`, while V0.3 explicitly excludes Dynamic Grade Grid unless the owner requests it. Keep the conflict visible: inclusion of Grade Grid in the WP does not by itself decide the intended dynamic behavior or approve its full scope. **Owner decision remains pending.** | **يُحتفظ به كمدخل — تعارض قرار مالك معلّق** |
| VS-03…VS-07 | Retain only as useful candidate scenarios where they support the approved WP and evidence scope. They are not added as WPs or automatically treated as approved release commitments by this roadmap. | **يُحتفظ به كمدخل** |
| Core Admission × Persistence Commit × History State | Retain the behavioral separation: Core is admission authority; Persistence commits accepted state; CH owns operation/history lifecycle. Do not freeze API, schema, storage protocol or implementation details from the matrix alone. | **يُحتفظ به كمدخل** |
| IG-01…IG-08 | Retain as mandatory, open, non-bypassable implementation gates. IG-08 is specifically a Wave 0 exit condition before API/schema/storage freeze or implementation merge; IG-01…IG-07 remain implementation/acceptance gates for the integrated CH lifecycle. | **يُحتفظ به كمدخل** |
| IF-01 / IF-02 behavioral interface concepts | Retain behavioral contract intent where consistent with V5/FAR; do not adopt draft API or schema as frozen design. | **يُحتفظ به كمدخل** |
| V0.3 §6.2 — cancel Legacy Feature Parity entirely, with no L1/L2 checkpoints | Conflicts with the A–J-approved `LEG-WP-001` and its bounded `LEG-L1/LEG-L2` sub-slices. Preserve the conflict as an explicit owner decision. This V1 keeps the bounded A–J scope pending owner direction; it does not expand it to comprehensive legacy cloning. | **يُصحّح — تعارض قرار مالك ظاهر** |
| V0.3 Phase 4 integration / implicit phase allocation | Stage I explicitly leaves Phase 4 undefined and unapproved. Deferred candidates are not automatic Phase 4 assignments. | **يُرفض** |
| V0.3 V5 source pin that differs from the owner-designated V5 | Use only the V5 blob pinned in §1.2. The V0.3 pin is not an alternative authority. | **يُرفض** |
| Historical pre-V5 references or pending-approval wording | Do not use as current architectural authority. V5 is the approved architecture. | **يُرفض** |
| Round 010 reference in prior discussion | `Round 010` means the A–J Progress Register round in `NOON_ROADMAP_PREPARATION_PROGRESS.md`, not V0.3's internal Round 10/IG-01. | **يُصحّح** |

**Legacy owner decision:** retain `LEG-WP-001` with bounded L1/L2 as recorded in A–J, while keeping the contradiction with V0.3 §6.2 visible. This is the owner direction supplied for this draft; no comprehensive legacy parity obligation is inferred.

---

## 3. Component × L1/L2/L3 × WP matrix — 36 slices

The following is the 36-slice crosswalk: seven engines × three levels (21), plus five shared systems × three levels (15). Each level remains within the WP listed. A level's placement in a wave is defined in §4, not inferred merely from its L-number.

| Component | L1 slice | WP | L2 slice | WP | L3 slice | WP |
|---|---|---|---|---|---|---|
| E1 Page & Canvas | E1-L1 — minimum page/canvas capability and integrated production baseline | E1-WP-001 | E1-L2 — complete foundational page/canvas behavior and cross-engine integration | E1-WP-001 | E1-L3 — advanced editing/large-scene maturity | E1-WP-001 |
| E2 Text | E2-L1 — canonical editable text, RTL/LTR shaping and minimum integrated measurement | E2-WP-001 | E2-L2 — foundational shaping, deterministic measurement/layout and cross-engine contracts | E2-WP-001 | E2-L3 — advanced range formatting and optimization, including REQ-TEXT-005 | E2-WP-001 / TCH-WP-001 |
| E3 Mathematics & Matrix | E3-L1 — integrated structured math/matrix foundation after feasibility gate | E3-WP-001 | E3-L2 — approved full foundational math/matrix capability | E3-WP-001 | E3-L3 — production maturity within approved scope; CAS is not implied | E3-WP-001 |
| E4 Geometry | E4-L1 — supported 2D semantic objects and constraints foundation | E4-WP-001 | E4-L2 — dynamic relationships, constraints, validation and integration | E4-WP-001 | E4-L3 — approved engineering maturity; 3D is not implied | E4-WP-001 |
| E5 Chemistry | E5-L1 — integrated C1–C4/F1–F4 release-one foundation after gate | E5-WP-001 | E5-L2 — complete approved release-one functions and integration | E5-WP-001 | E5-L3 — production maturity for approved C1–C4; L3-A extensions excluded absent approval | E5-WP-001 |
| E6 Assets | E6-L1 — stable asset identity, metadata and references | E6-WP-001 | E6-L2 — lifecycle, integrity, retention, restore and recovery integration | E6-WP-001 | E6-L3 — lifecycle maturity and resilience | E6-WP-001 |
| E7 Exam & Question | E7-L1 — question/exam model, identity, builder and insertion foundation | E7-WP-001 | E7-L2 — exam management, Grade Grid, tables and cross-page behavior | E7-WP-001/002/003 | E7-L3 — advanced model and workflow maturity | E7-WP-001/002/003 |
| Document Core | Core-L1 — canonical identity, candidate validation and admission authority | SYS-DC-WP-001 | Core-L2 — integrated validation, compatibility and invariants | SYS-DC-WP-001 | Core-L3 — maturity, compatibility and expanded verification | SYS-DC-WP-001 |
| Command & History | CH-L1 — operation lifecycle and durable History integration | SYS-CH-WP-001 | CH-L2 — reversible compound operations, replay/recovery and session behavior | SYS-CH-WP-001 | CH-L3 — advanced lifecycle maturity | SYS-CH-WP-001 |
| Persistence | Persistence-L1 — accepted-state durability and restore baseline | SYS-PER-WP-001 | Persistence-L2 — transactions, CAS, backup/restore and recovery | SYS-PER-WP-001 | Persistence-L3 — resilience, scale and compatibility maturity | SYS-PER-WP-001 |
| Page Flow | PF-L1 — foundational pagination and page distribution | SYS-PF-WP-001 | PF-L2 — long-question continuation, reflow and cross-engine integration | SYS-PF-WP-001 | PF-L3 — advanced pagination maturity | SYS-PF-WP-001 |
| PDF & Print | PDF-L1 — separated import/output contracts and minimum accepted-snapshot path | SYS-PDF-WP-001 | PDF-L2 — output/print fidelity, handoff and full integration | SYS-PDF-WP-001 | PDF-L3 — advanced output/print maturity | SYS-PDF-WP-001 |

### 3.1 Eight additional sub-slices and independent proof/gate items

These eight items are tracked in addition to the 36 Component × Level cells. They do not create extra Work Packages.

| # | Additional item | Owning WP / participants | Wave placement |
|---:|---|---|---|
| 1 | E1-min — bounded minimum page/canvas slice | E1-WP-001 | Wave 1; prerequisite evidence for E1-L1 production integration |
| 2 | E3 Gate — feasibility/curriculum/technology gate | E3-WP-001 | Wave 1; mandatory before E3 Full |
| 3 | E5 Gate — curriculum and renderer feasibility gate | E5-WP-001 | Wave 1; mandatory before E5 Full |
| 4 | LEG-L1 — bounded legacy impact checkpoint | LEG-WP-001 | Wave 1; bounded L1/L2 scope retained, with V0.3 §6.2 conflict visible |
| 5 | PDF Import — parse/extract and durable import path | SYS-PDF-WP-001 | Analysis in Wave 1; integrated durable import in Wave 2 |
| 6 | VS-01 — create, admit, save and restore exam document | E7-WP-001 + SYS-DC/CH/PER | Contract preparation Wave 0; integrated proof Wave 2 |
| 7 | VS-02 — create/edit/move text question with stable identity | E7-WP-001 + E1/E2 + SYS-DC/CH/PER | Contract preparation Wave 0; integrated proof after VS-01 in Wave 2 |
| 8 | INF-REL-WP-001 — first public APK release gate | INF-REL-WP-001 | Contract Wave 0; implementation/device validation Waves 1–2; mandatory before first public APK |

**Cross-WP feature classification:** `REQ-TEXT-005` (partial text enlargement) is not an extra one of the 36 engine/system slices. FAR line 405 classifies its contract and acceptance implications as early preparation, but feature implementation as **Level 3**. Therefore its contract is prepared in Wave 0; feature implementation belongs in Wave 5 under E2-L3 / TCH-WP-001. It must not be implemented in Wave 2 or Wave 3 merely because the TCH interface work starts earlier.

---

## 4. Execution Waves & Strict Order

### 4.1 Wave overview

| Wave | Proposed phase | Functional/architectural exit outcome |
|---|---|---|
| Wave 0 — contracts and ownership gates | Pre-execution foundation | Cross-owner contracts reconciled; IG-08 passed before any API/schema/storage freeze or Wave 1/2 implementation merge; early test/evidence plans ready |
| Wave 1 — independent foundations and feasibility gates | Phase 2 | Minimum component foundations, Core/Persistence foundation work, E3/E5 gates, UI-first and release-gate work underway |
| Wave 2 — first integrated document lifecycle | Phase 2 | E1 L1 production baseline, CH starts only after Core-L1 technical closure, VS-01 and initial VS-02 integration, PDF Import durable path |
| Wave 3 — foundational capability completion | Phase 2 | Distinct E1-L2 and other approved L2 foundational slices; Page Flow, table, template and PDF output integration |
| Wave 4 — integrated acceptance and Phase 2 exit | Phase 2 | Android/PDF/Print and system integration evidence; all applicable exit criteria mapped; GOV-WP-001 decision package complete |
| Wave 5 — engineering maturity and Phase 3 work | Phase 3 | L3 capabilities, advanced maturity, commercial License Center work and L3-only teacher feature implementation |

### 4.2 Wave 0 — contracts, ownership and pre-freeze gate

**Work prepared in this wave:**

- Core/Persistence/CH: canonical document identity, revision, candidate/admission, commit receipt, History delivery, recovery and ownership contracts.
- E1/E2/E7/Page Flow: page-space, text source/measurement, question identity/order and pagination contracts.
- E6/Persistence/PDF Import: AssetId, reference, staging, commit/compensation and restore contracts.
- E3 Gate and E5 Gate: representative corpus, feasibility questions, PoC protocol and exit criteria.
- VS-01 and VS-02: domain-preparation contracts and test plans. VS-02 preparation may proceed in parallel, but its integrated acceptance is downstream of VS-01.
- UI-WP-001: theme/settings/navigation boundaries.
- INF-REL-WP-001: secure release policy, signing continuity and Android handoff requirements.
- INF-LIC-WP-001: entitlement, security, admin and Persistence-separation contracts.
- REQ-TEXT-005: contract and acceptance implications only; no feature implementation.
- TCH-WP-001: prepare contracts for image edit, question movement and text-range operation without implementing the L3 text-enlargement feature.
- TPL-WP-001: prepare the protected-template/page-geometry contract in Wave 0; general settings implementation remains in Wave 1.
- PF-CF-01…PF-CF-09: carry all nine FAR obligations as **OPEN** contractual/verification inputs. Wave 0 identifies owners and required evidence; Wave 3 revisits applicable integration/verification inputs. These are not issued contracts, closed obligations or implementation authorization.
- PF-E6 remains **CONDITIONAL / PROVISIONAL**. `REQ-Q-005` remains **PROPOSED** only; no split/continuation policy is approved by implication.
- Text requirement status: `REQ-TEXT-006` is **Approved — verify**; `REQ-TEXT-003` and `REQ-TEXT-004` remain **Proposed** and must not be promoted to approved requirements.
- Stage G §3 contract questions 1–7 remain open for their owners: PDF behavior during `COMMIT_INDETERMINATE`; crash between acceptance and durable persistence; interruption between Commit/result delivery/History publication; DB/filesystem non-atomicity and recovery; exact snapshot/resource identity; Arabic/English/mixed-text measurement tolerance and corpus across editor/PF/PDF; and question continuation identity/order/content invariants. No technical answer is inferred here.

| FAR carry-forward | Accountable owners / open input | Wave 0 / Wave 3 handling |
|---|---|---|
| PF-CF-01 | Core + E1 + Page Flow + PDF & Print — stable Page identity/reference, geometry frame/units/precision, page-box/margin/mixed-size mapping | W0 ownership/contract inputs; W3 applicable integration verification; **OPEN** |
| PF-CF-02 | E2–E5 + Page Flow — typed measurements, legal break/atomicity declarations, common units/adapters, revision binding | W0 identify measurement/break owners; W3 validate against available engine integrations; **OPEN** |
| PF-CF-03 | E6 + E7 + Page Flow (+ E1 if mediated) — PF-E6 resource dimension/availability route and missing/corrupt/orientation behavior | W0 identify direct/mediated route question; W3 conditional integration review; **OPEN**; PF-E6 remains CONDITIONAL / PROVISIONAL |
| PF-CF-04 | E7 + E2–E5 + Core + Page Flow — legal fragmentation, semantic mapping, continuation and no-loss/no-duplication; `REQ-Q-005` | W0 owner question; W3 review only; **OPEN**; `REQ-Q-005` remains PROPOSED |
| PF-CF-05 | Command & History + Page Flow + Core — reflow proposal, preview/commit/cancel/undo and failure/rollback/admission lifecycle | W0 ownership/lifecycle input; W3 applicable integration verification; **OPEN** |
| PF-CF-06 | Core + Persistence + Page Flow — durable vs derived layout, accepted revision binding and cache invalidation | W0 ownership/contract input; W3 applicable persistence/revision verification; **OPEN** |
| PF-CF-07 | Page Flow + Persistence + PDF & Print + E1–E7 — exact snapshot/revision and page-layout/semantic/resource hand-off/parity | W0 output contract question; W3 integrated output verification planning; **OPEN** |
| PF-CF-08 | Page Flow owner + project owner + output/device stakeholders — quantitative L3 performance, determinism, resources, diagnostics and device/printer thresholds | W0 identify owners/unknown thresholds; W3 carry into later L3 acceptance definition; **OPEN** |
| PF-CF-09 | All relevant owners — separately authorized source/test/failure/recovery/fragmentation/revision/PDF/print verification | W0 define evidence owners; W3 identify available verification inputs; **OPEN** |

**Wave 0 exit gate — IG-08:**

IG-08 is an explicit Wave 0 exit gate. Before any API/schema/storage freeze or implementation merge in Wave 1/2, cross-owner reconciliation must resolve the concrete Core/Persistence/E6/engine interfaces, including:
- candidate and exact admission receipt;
- revision/CAS and commit linearization;
- AssetId/reference staging, commit/finalization and compensation;
- question identity and inverse/replay contribution;
- page identity and fragment/overflow semantics;
- PDF Import/Output snapshot and resource contracts;
- deletion and multi-document restore lifecycle boundaries.

**Evidence:** signed-off interface/ownership reconciliation, identified open questions and owners, contract test cases, and a recorded pass/fail decision for IG-08. A draft contract or a CI run that does not exercise the reconciled boundaries is not an IG-08 pass.

**Parallel work:** UI-WP-001, INF-REL-WP-001, INF-LIC-WP-001 contract work, E3/E5 gate design and engine/system contract preparation may proceed concurrently. The seven Stage G §3 questions above remain assigned to their owners; they are not answered by IG-08 or by this roadmap. No production implementation is implied by this wave.

### 4.3 Wave 1 — independent foundations and feasibility gates (Phase 2)

| Slice / package started | WP | Entry gate |
|---|---|---|
| E1-min / E1-L1 minimum | E1-WP-001 | Page-space and coordinate ownership contract; IG-08 passed before implementation merge |
| E2-L1 | E2-WP-001 | Canonical text, BiDi and measurement contract |
| E4-L1 | E4-WP-001 | E1 coordinate contract and geometry ownership |
| E6-L1 | E6-WP-001 | Asset identity/reference contract; storage mechanism remains Persistence-owned |
| E7-L1 | E7-WP-001 | Question/exam identity and insertion contracts |
| Core-L1 | SYS-DC-WP-001 | Admission/candidate contract and producer ownership reconciliation |
| Persistence-L1 foundation | SYS-PER-WP-001 | Accepted-state and revision/restore contract; storage mechanics can be built in parallel with Core |
| E3 Gate | E3-WP-001 | Representative corpus and bounded PoC criteria |
| E5 Gate | E5-WP-001 | Approved C1–C4/F1–F4 boundaries, curriculum corpus plan and bounded renderer feasibility criteria |
| PF-L1 general rules | SYS-PF-WP-001 | Page geometry contract; text/question-specific acceptance waits for E2/E7 contracts |
| PDF Import analysis/extraction | SYS-PDF-WP-001 | File-selection/parsing contract; permanent document acceptance waits for E6/Persistence/Core integration |
| LEG-L1 impact checkpoint | LEG-WP-001 | Bounded legacy workflow inventory and owner direction to retain A–J L1/L2; no comprehensive parity |
| LEG-L2 available-scenario work may start in parallel | LEG-WP-001 | Start only scenarios whose feature/system inputs exist; L1 closure is not a blanket prerequisite; complete evidence in W3/W4 as dependencies arrive |
| UI-WP-001 implementation | UI-WP-001 | Theme/settings/navigation contract; no ownership of paper/template |
| INF-REL-WP-001 implementation | INF-REL-WP-001 | Release identity/signing and Android official-installer requirements |
| TPL general settings | TPL-WP-001 | E1 page geometry and protected-template boundary |

**Parallelism:** E3 Gate and E5 Gate run independently. E1/E2/E4/E6/E7, Core and Persistence foundations can proceed in parallel after their own contracts. UI and INF-REL do not block the document core. PDF parsing can start before the E6 lifecycle is complete.

**Exit evidence:**
- **PoC/CI:** engine unit/contract tests, parser/renderer feasibility tests, serialization and model validation. E3/E5 Gate outcomes must be explicit pass/fail/blocked with corpus and limitations.
- **Android:** minimum page/text/interaction and UI behavior on representative physical devices; CI is not device evidence.
- **PDF/Print:** PDF parsing/extraction evidence only; not final output or print acceptance.
- **Core/Persistence:** do not claim accepted-state durability until actual save/restore and admission integration evidence exists.

### 4.4 Wave 2 — first integrated document lifecycle (Phase 2)

| Slice / package executed or integrated | WP | Entry gate |
|---|---|---|
| E1-L1 production integration (`E1-L1 prod`) | E1-WP-001 | E1-min passed; Core/Persistence contracts and relevant producer boundaries reconciled |
| CH-L1 implementation start (conditional) | SYS-CH-WP-001 | Starts in W2 only after **Core-L1 is technically closed in implementation**, the Persistence commit/receipt contract exists, and separate explicit owner authorization is given. If any condition is unmet, CH-L1 remains on hold and slips to a later wave; no simultaneous completion is assumed. |
| Persistence-L1 accepted-state round-trip | SYS-PER-WP-001 | Core admission receipt and revision/commit contract implemented for the tested path |
| E3-L1 integrated foundation / Full Engine start | E3-WP-001 | E3 Gate passed and explicit feasibility decision to proceed |
| E5-L1 integrated foundation / Full Engine start | E5-WP-001 | E5 Gate passed and curriculum/renderer feasibility accepted |
| VS-01 — create, identify, admit, save and restore exam document | E7-WP-001 + SYS-DC/CH/PER | Core-L1, Persistence-L1 and authorized CH lifecycle integrated; exact round-trip identity proof |
| VS-02 integration start — text question create/edit/move | E7-WP-001 + E2/E1 + Core/CH/PER | VS-01 accepted for its document identity/restore baseline; question identity and text/page contracts available |
| PDF Import durable integration | SYS-PDF-WP-001 + E6/PER/Core | E6 AssetId/reference contract; Persistence commit/restore; Core admission for imported document |
| E6 bounded asset lifecycle integration | E6-WP-001 + SYS-PER-WP-001 + SYS-DC-WP-001 | E6 identity/reference and staging contracts; integrate the specific imported/edited asset path with Persistence and Core; this is not a claim that E6-L2 is complete |
| E7-WP-002 independent exam-management functions | E7-WP-002 | Exam metadata contracts; grade/question linkage waits for E7-L1 identity; MS-040/072/073 remain local holds |
| TCH image-edit and question-move paths | TCH-WP-001 | Image operation follows E6 identity/reference contract; question movement follows E7 identity contract |
| TCH text-range contract validation | TCH-WP-001 | E2 text-range contract only; **no REQ-TEXT-005 feature implementation in this wave** |
| INF-REL device validation | INF-REL-WP-001 | Release workflow ready for physical-device install/update/failure-recovery tests |

**Parallelism:** E3-L1 and E5-L1 may proceed in parallel after their own gates. Persistence and CH can develop in parallel only within their contracts; CH implementation itself cannot precede Core-L1 technical closure. VS-02 contract preparation and component tests may precede VS-01 acceptance, but VS-02 integrated acceptance may not.

**Exit evidence:**
- **PoC/CI:** candidate accept/reject, commit receipt/revision, deduplication, round-trip and identity tests; explicit results for each integrated vertical slice.
- **Android:** create/edit/move/save/reopen on physical Android devices, with state and identity preserved.
- **PDF:** imported PDF pages become E6-managed assets, are admitted by Core, durably stored and restored with references intact. This does not prove PDF Output or Print.
- **No bypass:** CH must not write canonical document state outside Core admission; Persistence must not commit rejected candidates.

### 4.5 Wave 3 — foundational L2 and output integration (Phase 2)

| Slice / package | WP | Entry gate |
|---|---|---|
| E1-L2 — complete foundational page/canvas capability | E1-WP-001 | E1-L1 production baseline accepted. This is distinct from E1-min and E1-L1 prod. |
| E2-L2 | E2-WP-001 | E2-L1 baseline and shaping/measurement contracts |
| E3-L2 | E3-WP-001 | E3 Gate passed; E3-L1 integrated baseline stable |
| E4-L2 | E4-WP-001 | E4-L1 semantic baseline and E1 coordinate contract |
| E5-L2 | E5-WP-001 | E5 Gate passed; C1–C4/F1–F4 release-one baseline stable |
| E6-L2 | E6-WP-001 | E6-L1 identity and Persistence/restore contract |
| E7-L2 foundations | E7-WP-001/002/003 | E7-L1 identity; MS decisions block only affected behavior |
| Core-L2 | SYS-DC-WP-001 | Core-L1 accepted; producer coverage and compatibility requirements |
| Persistence-L2 | SYS-PER-WP-001 | Persistence-L1 and Core admission/receipt integration |
| PF-L2 | SYS-PF-WP-001 | E1 geometry, E2 measurement and E7 question identity contracts; specialist content integrates conditionally |
| PDF Output development | SYS-PDF-WP-001 | Accepted-snapshot and resource contracts; output engine development may run in parallel with Page Flow |
| E7-WP-003 table editor and previews | E7-WP-003 | Table/question containment contract; PDF preview contract; MS-071 only blocks numeric aggregation meaning |
| TPL multi-page settings and protected template | TPL-WP-001 | E1 geometry and PF contracts; MS-046/MS-073 only block their specific header/blank-template decisions |
| LEG-L2 bounded workflow parity evidence | LEG-WP-001 | May start in parallel with L1 from W1 for available scenarios; L1 is not a blanket predecessor. Complete scenario evidence in W3/W4 as relevant feature, Persistence and PDF/Print evidence becomes available. |
| TCH image editing and question movement completion | TCH-WP-001 | E6/E7 identity and Core/CH contracts as applicable |
| GOV-WP-001 evidence dossier preparation | GOV-WP-001 | Phase 2 exit criteria mapped to versioned evidence; evidence collection may begin before all work completes |

**REQ-TEXT-005:** no implementation in Wave 3. Its contract and acceptance implications were prepared in Wave 0; feature implementation is Level 3 and is placed in Wave 5 only.

**Parallelism:** L2 engine work can proceed in parallel under agreed contracts. Page Flow's general rules do not wait for full E2/E7 completion, but text and question continuation acceptance requires their relevant contracts. PDF Output development can proceed in parallel; final acceptance cannot.

**Exit evidence:**
- **PoC/CI:** cross-engine semantics, layout, table containment, transaction/failure/recovery and regression suites.
- **Android:** multi-page editing, text shaping, question/table operations and asset lifecycle on physical devices.
- **PDF:** accepted snapshot, correct page geometry, text shaping, assets and page order; comparison against the same accepted document state.
- **Print:** physical print comparison remains a separate later acceptance gate; PDF generation alone is not print proof.

### 4.6 Wave 4 — integrated acceptance and Phase 2 exit (Phase 2)

**Scope:**

- Complete acceptance of applicable E1–E7 L1/L2 slices and five shared-system L1/L2 slices.
- Complete CH-L1 integration only after Core-L1 and all relevant IG gates are implemented and evidenced; continue CH-L2 acceptance where its scope is required for Phase 2 exit.
- Complete PDF Import/Output and print acceptance as distinct evidence tracks.
- Complete TCH-WP-001's approved non-L3 operations; keep REQ-TEXT-005 out of Phase 2 implementation.
- Complete bounded LEG-L1/L2 evidence only within the owner-approved scope; available LEG-L2 scenarios may have started in parallel from W1, while required exit evidence is completed in W3/W4.
- GOV-WP-001 exit evidence must include the E3 Gate and E5 Gate results (mandatory inputs) and the required bounded LEG-L2 parity/teacher-acceptance evidence; preparation of the evidence matrix may proceed in parallel, but the relevant exit assessment cannot be closed without its required evidence.
- Complete TPL, E7-WP-002/003 and PF acceptance subject to the six localized pending decisions.
- Complete GOV-WP-001's Phase 2 exit evidence package.
- GOV-WP-002 remains a separate governance decision: Phase 3 entry requires Phase 2 closure and explicit owner authorization.

**Entry gate:** the Wave 3 foundational outputs exist with traceable tests; unresolved gaps are explicit. No component is considered accepted merely because its specification or CI tests exist.

**Exit gate and evidence:**
1. **PoC/CI:** required deterministic unit, contract, integration, fault-injection, restart, deduplication, recovery and compatibility suites, linked to exact source revisions and runs.
2. **Android:** real-device workflows, persistence/reopen, lifecycle and release/update tests on the supported device set.
3. **PDF:** output comparison against accepted snapshots and resources, including Arabic/English/mixed text, page geometry, templates, images and pagination.
4. **Print:** physical printed samples and comparison for page size, margins, pagination, typography, tables, images and protected template. PDF bytes or Android print handoff alone are insufficient.
5. **Governance:** GOV-WP-001 evidence dossier, explicit gaps/exceptions and owner decision. A green CI run, a PoC, or a planning document cannot substitute for Android/PDF/Print evidence.

### 4.7 Wave 5 — engineering maturity and Phase 3 work

| Slice / package | WP | Entry gate |
|---|---|---|
| E1-L3 | E1-WP-001 | E1-L2 baseline accepted; architectural compatibility preserved from Phase 2 |
| E2-L3, including REQ-TEXT-005 partial text enlargement | E2-WP-001; TCH-WP-001 | E2-L2 text contracts accepted; REQ-TEXT-005 contract prepared in Wave 0; implementation only here |
| E3-L3 | E3-WP-001 | E3-L2 accepted; CAS remains excluded unless separately approved |
| E4-L3 | E4-WP-001 | E4-L2 accepted; 3D remains excluded unless separately approved |
| E5-L3 (L3-P only) | E5-WP-001 | Approved C1–C4 L2 behavior accepted; L3-A specialist extensions are not implicit gates |
| E6-L3 | E6-WP-001 | E6-L2 lifecycle/recovery accepted |
| E7-L3 | E7-WP-001/002/003 | E7-L2 model and workflow accepted |
| Core-L3 | SYS-DC-WP-001 | Core-L2 accepted |
| CH-L3 | SYS-CH-WP-001 | CH-L2 accepted and IG-01…IG-08 implementation evidence closed |
| Persistence-L3 | SYS-PER-WP-001 | Persistence-L2 recovery/transaction baseline accepted |
| PF-L3 | SYS-PF-WP-001 | PF-L2 accepted |
| PDF-L3 | SYS-PDF-WP-001 | PDF-L2 output/print acceptance established |
| INF-LIC-WP-001 — License Center implementation and commercial readiness | INF-LIC-WP-001 | Limited entitlement/data-separation proof is required in W2/W3 through a bounded entitlement transition; full License Center/admin/commercial implementation remains W5. Persistence remains independent; MS-068 and supporting MS-069 constraints remain visible. |
| GOV-WP-002 — Phase 3 entry and paid-launch decisions | GOV-WP-002 | Phase 3 entry requires Phase 2 exit and explicit owner authorization; paid-launch readiness is a separate assessment requiring INF-LIC evidence and the partial/preferred INF-REL release/update evidence. INF-REL is not a Phase 3 entry prerequisite. |
| INF-REL-WP-001 continued release maturity | INF-REL-WP-001 | First-public-APK gate remains independently mandatory; its release/update evidence is also a partial/preferred input to paid-launch readiness, without becoming a Phase 3 entry gate or replacing GOV-WP-002 |

**Parallelism:** L3 work proceeds per component after its own L2 baseline. INF-LIC-WP-001 may be developed as a parallel commercial/admin workstream, but it does not control exam-data durability. GOV-WP-002 remains a governance gate, not an implementation package dependency for unrelated Phase 3 work.

**Exit evidence:**
- **PoC/CI:** maturity, scale, compatibility, migration, fault-injection and security suites with reproducible fixtures.
- **Android:** measured device behavior on named supported devices, not assumed capacity.
- **PDF/Print:** advanced output/print evidence beyond the Wave 4 baseline.
- **Commercial:** licensing security, entitlement integrity, auditability and expiry behavior; exam data remains available independent of entitlement state.

---

## 5. Coverage of all 22 Work Packages

The table is a coverage index. A WP may span waves; it is counted once. Sub-slices and vertical scenarios do not increase the WP count.

| # | Work Package | Wave coverage | Phase proposal |
|---:|---|---|---|
| 1 | E1-WP-001 — Page & Canvas | W0 contracts; W1 E1-min; W2 E1-L1 prod; W3 E1-L2; W5 E1-L3 | P2 + P3 |
| 2 | E2-WP-001 — Text | W0 contracts; W1 L1; W3 L2; W5 L3 | P2 + P3 |
| 3 | E3-WP-001 — Mathematics & Matrix | W0 gate/engine contracts; W1 Gate; W2/W3 Full L1/L2; W5 L3 | P2 + P3 |
| 4 | E4-WP-001 — Geometry | W1 L1; W3 L2; W5 L3 | P2 + P3 |
| 5 | E5-WP-001 — Chemistry | W0 gate/engine contracts; W1 Gate; W2/W3 Full L1/L2; W5 L3-P | P2 + P3 |
| 6 | E6-WP-001 — Assets | W0 identity/reference/staging contracts; W1 L1; W2 bounded lifecycle integration; W3 L2; W5 L3 | P2 + P3 |
| 7 | E7-WP-001 — Question model/builder/identity | W0 identity/order contracts; W1 L1; W2 VS-01/02; W3 L2; W5 L3 | P2 + P3 |
| 8 | E7-WP-002 — Exam management/Grade Grid | W2 independent scope; W3/W4 integrated acceptance; W5 maturity if required | P2 + P3 |
| 9 | E7-WP-003 — Tables/previews | W3 build; W4 acceptance; W5 maturity if required | P2 + P3 |
| 10 | TCH-WP-001 — Teacher-facing operations | W0 contracts; W2/W3 image/move; W5 REQ-TEXT-005 | P2 + P3 |
| 11 | SYS-DC-WP-001 — Document Core | W0 contracts/IG-08; W1 L1; W3 L2; W5 L3 | P2 + P3 |
| 12 | SYS-CH-WP-001 — Command & History | W0 contracts; W2 conditional start only after technical Core-L1 closure + separate owner authorization (otherwise later wave); W4 integrated gate; W5 L3 | P2 + P3 |
| 13 | SYS-PER-WP-001 — Persistence | W0 contracts; W1 L1; W3 L2; W5 L3 | P2 + P3 |
| 14 | SYS-PF-WP-001 — Page Flow | W0 contracts; W1 general L1; W2/3 integrated L1/L2; W5 L3 | P2 + P3 |
| 15 | SYS-PDF-WP-001 — PDF & Print | W0 contracts; W1 Import analysis; W2 Import integration; W3 Output build; W4 Output/Print acceptance; W5 L3 | P2 + P3 |
| 16 | TPL-WP-001 — Protected template/page settings | W0 protected-template/page-geometry contracts; W1 general settings; W3 multi-page integration; W4 acceptance | P2 |
| 17 | LEG-WP-001 — Legacy checkpoints | W1 L1 and parallel start of available L2 scenarios; W3/W4 bounded L2 evidence completion; W5 only if owner authorizes further maturity | P2 + P3 (bounded) |
| 18 | INF-REL-WP-001 — Remote release/update | W0 contracts; W1/W2 build and device validation; gate before first public APK; continued maturity W5 | P2 + P3 |
| 19 | INF-LIC-WP-001 — License Center | W0 contracts; W2/W3 bounded INF-LIC ↔ Persistence separation proof; W5 implementation/commercial readiness | P3 |
| 20 | GOV-WP-001 — Phase 2 exit governance | W3 evidence preparation; W4 Phase 2 exit package | P2 |
| 21 | GOV-WP-002 — Phase 3 entry/paid launch | W4 boundary decision; W5 Phase 3/paid-launch governance | P2 boundary + P3 governance |
| 22 | UI-WP-001 — Theme/settings/navigation | W0 contracts; W1 implementation; W2/W4 device acceptance as needed | P2 |

**Coverage result:** 22/22 Work Packages are explicitly placed. This is a roadmap coverage statement, not a readiness or completion claim.

---

## 6. No-Preemption Dependency Check

| Sensitive relationship | Mandatory / partial / integration classification | Strict placement rule | Check |
|---|---|---|---|
| IG-08 | Mandatory pre-freeze cross-owner reconciliation | Wave 0 exit before API/schema/storage freeze or implementation merge in Wave 1/2 | No early freeze/merge permitted |
| Core-L1 → CH implementation | CH remains PHASE HOLD until Core technical L1 closure and separate owner authorization | CH contracts W0; W2 start only after technical Core-L1 closure, Persistence commit/receipt contract and separate owner authorization; otherwise defer beyond W2 | No CH implementation pre-emption |
| Core admission ↔ Persistence commit | Partial dependency plus integration | Contracts W0; Persistence foundation and Core can proceed in parallel; accepted-state commit proof follows actual Core receipt | No false serial dependency; no premature acceptance |
| Persistence ↔ CH History delivery | Integration | Define commit/history contract W0; test real durable delivery and acknowledgement before CH acceptance | No CH acceptance on non-durable history |
| IG-01…IG-07 | Mandatory implementation/acceptance gates | Implement and evidence each before integrated CH lifecycle acceptance in W4 | No gate bypass |
| E1-min → E1-L1 prod → E1-L2 | E1-min to production integration is mandatory; E1-L1 prod is distinct from L2 | W1 → W2 → W3 | No duplicated E1-full label or level ambiguity |
| E3 Gate → E3 Full | Mandatory | W1 Gate before W2/W3 Full | No Full before Gate |
| E5 Gate → E5 Full | Mandatory | W1 Gate before W2/W3 Full | No Full before Gate |
| E1/E2 → Page Flow | Integration/partial | General PF can start W1; text-specific acceptance waits for E2 measurement; page geometry contract from E1 | No unnecessary global wait |
| E7-L1 → PF question continuation | Partial | General PF W1; question-continuation acceptance after E7 identity | No question identity assumption |
| Core-L1 → PDF Output | Mandatory for final output acceptance | PDF development can start W1/W3; final accepted-snapshot output after Core-L1 | No premature final output acceptance |
| PF ↔ PDF Output | Integration | Develop in parallel; final multi-page output jointly validated in W4 | No mismatch accepted |
| E6 ↔ Persistence | Integration | Asset identity and storage developed in parallel; joint restore/recovery evidence required | No false E6-before-Persistence serial rule |
| PDF Import ↔ E6/Persistence/Core | Coordination/integration | Parse/extract early; durable import accepted only after E6 identity, Persistence durability and Core admission | No permanent import pre-emption |
| E7-L1 → E7-WP-002 grade linkage | Partial | Independent exam metadata may start W2; grade-to-question identity acceptance waits for E7-L1 | No overblocking of WP-002 |
| E7-WP-001 ↔ E7-WP-003 | Integration | Table editor can be built in W3; acceptance requires semantic containment in question model | No detached-table acceptance |
| E7 / E2 / E6 → TCH | Partial by feature | Question movement follows E7; text contract follows E2; image edit follows E6; REQ-TEXT-005 implementation W5 | No single blanket TCH predecessor |
| GOV-WP-001 → GOV-WP-002 | Mandatory | Phase 3 entry only after Phase 2 exit and explicit owner approval | No early Phase 3 entry |
| INF-REL → first public APK | Mandatory | First public APK only after INF-REL gate evidence | Independent of Phase 3 and INF-LIC |
| E3-WP-001 / Gate → GOV-WP-001 | Mandatory | E3 Gate result is required Phase 2 exit evidence; evidence matrix preparation may proceed in parallel | No GOV-WP-001 exit without E3 Gate result |
| E5-WP-001 / Gate → GOV-WP-001 | Mandatory | E5 Gate/curriculum result is required Phase 2 exit evidence; independent of E3 | No GOV-WP-001 exit without E5 Gate result |
| LEG-WP-001 / L2 → GOV-WP-001 | Partial / preferred | Required bounded parity/teacher-acceptance evidence feeds exit; collect unrelated governance evidence in parallel and close only after required evidence exists | No blanket L2 serial block on evidence preparation |
| INF-REL-WP-001 → GOV-WP-002 / Paid launch | Partial / preferred | Secure release/update evidence informs paid-launch readiness only; it is not a Phase 3 entry prerequisite and remains separate from the first-public-APK gate | No conflation of paid launch, Phase 3 entry and first APK |
| INF-LIC ↔ Persistence | Integration with strict data ownership separation | Prove separation early in W2/W3 through a bounded entitlement transition; full License Center/admin/commercial work remains W5. MS-068 is not resolved by this proof. | No entitlement dependency over exam durability |

### 6.1 IG-01…IG-08 register and timing

| Gate | Required proof | Timing |
|---|---|---|
| IG-01 | Exact Core/Persistence candidate-receipt binding, revision/CAS, commit linearization and authoritative Operation-ID reconciliation | Contract in W0; implementation evidence before integrated CH acceptance |
| IG-02 | Durable independent Request Result/History delivery, stable Delivery IDs, receiver deduplication, effect-before-ack, sender acknowledgement and contiguous cursor | Contract in W0; implementation evidence before CH acceptance |
| IG-03 | Restart reconciliation, no duplicate commit/effect, no blind retry, live-session barrier and new empty History session | Contract/test design W0; runtime proof before CH acceptance |
| IG-04 | E6 verified staging, AssetId/reference integrity, cross-store commit/finalization, compensation/recovery, retention and safe purge | Asset contracts W0; integration and failure proof before CH acceptance |
| IG-05 | E1–E7 engine-owned inverse/replay/recompute contributions and stable semantic identity/relationships | Contracts W0; relevant engine contribution evidence before CH acceptance |
| IG-06 | Compound all-or-nothing candidate admission and cursor advancement only after durable contiguous acknowledgement | Contract W0; integrated proof before CH acceptance |
| IG-07 | Deterministic automated acceptance, fault injection, restart/resource tests and producer no-bypass proof | Test design W0; executed CI/integration evidence before CH acceptance |
| IG-08 | Cross-owner reconciliation of concrete Core/Persistence/E6/engine interfaces | **Wave 0 exit gate, before any API/schema/storage freeze or implementation merge in W1/W2** |

**Current baseline:** FAR records IG-01…IG-08 as OPEN and non-bypassable; Core L1/L2 are not met, CH implementation is PHASE HOLD, and Persistence production conformance is not established. This roadmap does not change those states.

The seven Stage G §3 questions listed in §4.2 remain unresolved owner-assigned questions; their presence here is traceability, not an approved technical contract or a substitute for IG-08.

---

## 7. Independent paths and gates

### 7.1 UI-WP-001 — UI-first

- Starts in Wave 0 contract preparation and Wave 1 implementation.
- Scope: central theme system, the three independent modes (Automatic follows device; Dark forces dark; Light forces light), Settings page, bottom navigation and ownership of settings controls.
- The app theme must not change paper geometry, school template, document content, PDF or print output.
- No duplicate paper-format, question-management or editor controls are introduced into Settings.
- UI-WP-001 is parallel to Core and does not block or own the document core.

### 7.2 INF-REL-WP-001 — first public APK gate

- Starts in Wave 0 and is implemented/tested in parallel with Phase 2 work.
- Mandatory before the **first public APK**: release policy integrity, package/hash/signature identity, signing-key continuity, Android user-consent installer handoff, post-install version verification and failure recovery/data preservation.
- It is **not** GOV-WP-002, not Phase 3 entry and not INF-LIC-WP-001.
- CI or a successful download is not proof of Android install/update/recovery behavior.

### 7.3 INF-LIC-WP-001 — commercial/admin path

- Contract and ownership preparation starts in Wave 0; substantive License Center implementation is placed in Wave 5 as a separate Phase 3 commercial/admin workstream.
- Owns Trial/Base/Pro entitlement, code generation/redemption, device/key administration, security and audit.
- Persistence remains the authority for durable exam data. Expiry or entitlement changes must never delete or corrupt exam documents.
- A bounded entitlement transition must prove this separation in W2/W3; do not wait for the full License Center, and do not infer that commercial/admin work is complete.
- MS-068 blocks only approval of Offline Grace duration; MS-069 records that revocation is not immediate on disconnected devices and clock tampering cannot be prevented absolutely.
- Paid-launch readiness is separate from Phase 3 entry and first public APK release.

---

## 8. Phase proposal and Phase 4 boundary

### 8.1 Proposed Phase 2 baseline

- Wave 1: foundational components, contracts in use, feasibility gates and independent UI/release work.
- Wave 2: first integrated document lifecycle and bounded vertical proofs.
- Wave 3: foundational L2 completion and cross-engine/PF/PDF/template integration.
- Wave 4: Android/PDF/Print/system acceptance and Phase 2 exit evidence.

This allocation is the **V1.1 Owner Approved Planning Baseline** as a planning decision only, not a historical fact or implementation authorization. It is consistent with the structural goal of establishing foundational capability and proving integrated release scope before Phase 3.

### 8.2 Proposed Phase 3 baseline

- Wave 5: L3 engineering maturity, approved advanced capability work, REQ-TEXT-005 implementation, License Center implementation and Phase 3 governance.
- Entry is conditional on Phase 2 exit and explicit owner approval through GOV-WP-002.
- INF-REL first-public-APK gate remains independent.
- Paid-launch readiness remains a separate GOV-WP-002 decision.

### 8.3 Phase 4 — open, undefined and unapproved

No Wave 6 or Phase 4 commitment is created by V1.1. The following remain deferred candidates only:

| Deferred record | Current disposition | Phase 4 treatment |
|---|---|---|
| MS-062 — CAS for E3 | Deferred; not current commitment | Not automatically Phase 4 |
| MS-064 — mandatory JSME/WebView for Chemistry | Deferred; neither is mandatory for Release One | Not automatically Phase 4 |
| MS-065 — 3D geometry editing | Deferred; outside current E4 commitment | Not automatically Phase 4 |

Each candidate may later be cancelled, remain deferred, enter a later release, or be assigned through a separate owner decision. Phase 4 scope, timing, governance and approval remain unresolved.

---

## 9. Pending Decisions — localized scope only

All six decisions remain `Pending Decision`. No decision is silently resolved by this roadmap.

| Decision | Affected WP/slice only | What remains blocked | Work that may continue |
|---|---|---|---|
| MS-040 — grade-row/grade catalog | E7-WP-002 | Locking authoritative catalog/range and affected grid rows | Other exam metadata and unrelated management functions |
| MS-046 — constrained header editing | TPL-WP-001 | Approval of exact editable header fields and template-owner consent | General protected-template and page-setting work |
| MS-068 — Offline Grace duration | INF-LIC-WP-001 | Locking the grace duration; 30 days is an initial proposal only, not approved policy. Supporting MS-069 records that revocation is not immediate on disconnected devices and clock tampering cannot be prevented absolutely. | Other license security/admin work and license-independent Persistence; no duration is hard-coded before owner decision |
| MS-071 — numeric-column aggregation | E7-WP-003 | Selecting sum/average/other approved aggregation semantics | Table structure, cell modes, controls and previews |
| MS-072 — fourth page / 21-question cap | E7-WP-002; SYS-PF-WP-001 | Deciding whether a fourth page is prohibited and whether 21 is a global cap | Generic pagination and supported multi-page workflows |
| MS-073 — grade-entry UI / blank template | E7-WP-002; TPL-WP-001; SYS-PDF-WP-001 | Two distinct decisions: grade-entry location; blank-template preservation | Unrelated exam, template, PDF and UI work |

No pending decision blocks E1, E2, E3, E4, E5, E6, UI-WP-001 or INF-REL-WP-001. Their impact must not be widened beyond the listed slices.

---

## 10. Evidence model and acceptance boundaries

| Evidence class | What it can establish | What it cannot establish by itself |
|---|---|---|
| Specification / contract review | Ownership, behavior, invariants and intended interfaces | Implementation, runtime correctness or acceptance |
| PoC | Bounded technical feasibility under stated corpus/conditions | Full engine completion, production integration or release readiness |
| Unit / widget / contract tests | Deterministic local behavior and interface conformance within coverage | Android lifecycle/device behavior, PDF fidelity or physical print fidelity |
| CI / integration tests | Reproducible automated build/test evidence for the exercised revision and paths | Unexercised runtime paths, physical-device acceptance or printed output |
| Android physical-device tests | Install/update, lifecycle, interaction, performance and persistence on named devices | PDF visual fidelity or physical print correctness |
| PDF comparison | Output matches the accepted snapshot and expected page/text/resource geometry for tested cases | Physical printer output |
| Physical Print evidence | Printed page dimensions, pagination, margins, text, assets and template behavior for tested printers | Universal behavior on untested printer/device combinations |
| Governance evidence | Traceable coverage, exceptions, owner decisions and exit assessment | A substitute for technical evidence or owner authorization |

### 10.1 Minimum traceability for an acceptance claim

Every acceptance claim must identify:
- exact WP and component slice;
- source revision/commit and test run where applicable;
- test corpus, fixture and coverage boundaries;
- result (pass/fail/blocked/not run), not just test existence;
- whether evidence is PoC, CI, Android, PDF or physical Print;
- remaining defects, exceptions and owner decisions.

### 10.2 Resources and capacity

The roadmap assigns no dates, durations, staffing quantities or throughput commitments. The following remain unconfirmed constraints, not assumed available capacity:
- representative Android test-device coverage;
- physical printer access and print-validation capacity;
- hosting/backend/service ownership;
- signing-key custody and continuity;
- specialist capacity across text, mathematics, chemistry and PDF;
- team staffing and parallel-work capacity.

Relative F sizes (S/M/L/XL/Unresolved) remain estimates, not durations. Any capacity-based replanning must be explicit and evidence-backed. A lack of resource confirmation affects schedule confidence; it does not change architectural ownership or mandatory dependencies.

---

### 10.3 Stage J / Round 163 exceptions carried forward

The following exceptions from the Stage J readiness report §9 remain visible in this roadmap. They are not waived by roadmap preparation or by this proposed wave allocation.

| Carried-forward exception | Current limitation | Planning constraint |
|---|---|---|
| Original YouTube Sources 01–03 URLs/identities unavailable | The source feature sets were reconciled indirectly; the original media cannot be claimed as directly re-reviewed. | If original identities become available, compare them with mapped features before changing scope; do not infer unseen content. |
| External/issue attachments not opened | Some external attachments were inaccessible or not inspected. | Do not infer attachment contents from issue titles or neighboring records; reassess affected scope only if later evidence proves material. |
| Historical source freshness / no new exhaustive repository census | Historical snapshots have bounded dates; no fresh exhaustive semantic census of all historical refs, PRs, issues and attachments was performed. | Revalidate current code and evidence before detailed scheduling or acceptance; do not derive current completion or duration from historical snapshots. |
| No new implementation/device/CI/PDF/Print acceptance | Stage J performed no new execution, device, CI, PDF or physical-print acceptance; Run #1967 is historical bounded evidence only. | No production conformance or new runtime acceptance is claimed; retain separate PoC/CI/Android/PDF/Print gates. |
| No local Git Fetch | No local Git working copy was available; source identity was verified through GitHub refs and exact blobs. | Recheck live refs before relying on this snapshot; do not claim local remote-tracking refs were refreshed. |
| Unconfirmed resources and capacity | Device coverage, printer access, hosting/service ownership, signing-key custody, specialist availability and team capacity remain unconfirmed. | No dates, staffing commitments or throughput promises; preserve resource uncertainty in later scheduling. |

---

## 11. Owner approval boundary and change control

The Project Owner approved V1.1 on 2026-12-26 as `Owner Approved Planning Baseline` only, at roadmap commit `aed40b8a6946bb2e964db3dc2e528c76613ce874` and roadmap blob `3265e615579c91f611a79ea1aa3dc94fb65ce768`. This approval is limited to the planning baseline. The following remain expressly unresolved and unchanged:
1. The six pending decisions MS-040, MS-046, MS-068 (with supporting MS-069), MS-071, MS-072 and MS-073;
2. The LEG-WP-001 / V0.3 §6.2 conflict and the Dynamic Grade Grid / V0.3 line 640 conflict;
3. PF-CF-01…PF-CF-09, PF-E6, IG-01…IG-08 and the seven Stage G §3 contract questions;
4. Stage J §9 carried-forward exceptions;
5. Phase 4 and MS-062/064/065 remain open and unapproved;
6. CH-L1 remains `PHASE HOLD` until Core-L1 is technically closed and separate authorization is granted;
7. No implementation, code, tests, CI, build/APK, PR, merge or production change is authorized by this planning approval.





No code, test, CI, build, APK, device, merge or production change is authorized by this document. Any implementation action requires its own explicit authorization and applicable prerequisite gates.

**Change-control rule:** future roadmap revisions update this roadmap and the independent Change Register only. They must not rewrite `NOON_ROADMAP_PREPARATION_PROGRESS.md`, the approved A–J outputs, V5, the functional audit register or any protected source. Every revision must record source pins, rationale, affected WPs/slices, dependency impact, pending decisions, owner authorization and evidence. No revision may silently change a frozen baseline or claim an acceptance state without evidence.
