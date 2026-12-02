# Phase 2 — Three-Level Separation & Cross-System / Cross-Engine Boundary Audit

**Project:** Exam Editor Pro  
**Phase:** Phase 2  
**Status:** COMPLETE — the documentation-only audit/planning deliverable is closed with explicit owner decisions, interface carry-forwards and technical proof gates. No implementation or production acceptance is implied.  
**Branch:** `phase-2-engine-map`  
**Parent register:** [Phase 2 — Engines & Shared Systems Functional Audit Register](PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md)  
**Audit scope:** Five shared systems and seven engines (E1–E7).  
**Update rule:** This is a living audit plan. Update this document at the end of every audit round, preserve prior findings, record evidence and source references, and do not mark the plan complete until every required output and success condition is satisfied.

---

## Control record

### Entry-gate verification — 2026-12-02

The plan's mandatory entry condition is completion of the bounded audits for Page Flow and PDF & Print.

| Required predecessor | Authoritative record | Verified disposition | Gate |
|---|---|---|---|
| Page Flow bounded audit | Parent register §§25–26 and five-system controlling disposition §18.1 | Five rounds complete; 9/9 bounded closure conditions passed; audit CLOSED. Technical findings remain open. | PASS |
| PDF & Print bounded audit | Parent register §31 and five-system controlling disposition §18.1 | Five rounds complete; bounded functional audit CLOSED with open technical findings; technical/system closure NOT GRANTED. | PASS |

**Entry-gate result: PASS — 2/2 predecessor audits are closed at their declared bounded audit scope.** This authorizes opening this documentation-only cross-level and cross-boundary audit. It does not imply technical completion, production readiness, acceptance, or authorization of implementation.

**Status correction relative to the supplied historical plan text:** its closing snapshot stated 3/5 (60%) and listed Page Flow and PDF & Print as remaining. That snapshot was valid before their closure and is retained verbatim in §9 below as historical plan text. At this audit's actual opening, the controlling consolidated record is 5/5 bounded shared-system audits CLOSED (100%). The percentage measures audit-track closure only.

### Audit-round ledger

| Round | Scope | Status | Result / carry-forward |
|---|---|---|---|
| R0 | Entry gate, source baseline, scope and method setup | COMPLETE | Entry gate passed. Detailed cross-level and cross-boundary inspection has not yet been adjudicated. |
| R1 | Source inventory and traceability baseline across all 12 architectural owners | COMPLETE | 12/12 owner domains located; E6's standalone filename discrepancy was reconciled to the controlling owner-approved decision in Engine Map Research §46. |
| R2 | Vertical L1/L2/L3 placement audit | COMPLETE — PASS WITH TRACEABILITY RESERVATIONS | Domain-qualified allocation matrix covers all 12 owners; no confirmed misplacement requiring a level move. E7 cross-document Method D ratification remains a project-level carry-forward. |
| R3 | Horizontal ownership and authority audit | COMPLETE — PASS WITH DOCUMENTED BOUNDARIES | R3A–R3C plus owner-approved R3D completed; E5/E7 misattribution corrected; Persistence/Command & History/Document Core responsibilities for the backup container and workflow are assigned, with E6 asset authority preserved. Remaining interface and proof obligations carry into R4/R5; no contract or implementation was created. |
| R4 | Cross-system / cross-engine edges, dependency direction and cycle audit | COMPLETE — PASS WITH NAMED INTERFACE / EVIDENCE CARRY-FORWARDS | R4A–R4C complete. Primary lifecycle and all CORE/CH/PERS/PF/OUT edge families reviewed; apparent cycles classified; historical edge statements reconciled against controlling decisions. No ownerless critical dependency or confirmed conceptual authority cycle remains. Conditional routes and technical interfaces/evidence remain assigned to named owners. |
| R5 | Gaps, conflicts, omissions, leakage and deferred L3 evidence audit | COMPLETE — PASS WITH NAMED GATES / DEFERRED OBLIGATIONS | R5A–R5D complete. All identified gaps, conflicts, omissions, level-taxonomy distinctions and L3 proof obligations are classified with accountable owners, severity and prerequisite/later gates. No ownerless critical dependency or confirmed level misplacement remains. |
| R6 | Parallelization, prerequisites and level-transition gates | COMPLETE — PASS WITH DEPENDENCY-BOUND PARALLELISM | R6A–R6C complete. Owner-local parallel lanes, hard prerequisites, conditional dependencies and authority-collision safeguards are documented. No implementation sequence or execution authorization is implied. |
| R7 | Consolidated matrices, success-condition verification and final adjudication | COMPLETE — PASS WITH NAMED RESERVATIONS | R7A–R7B complete. All eight outputs assembled and all seven success conditions verified at audit/planning scope. The audit closes with explicit owner decisions and technical/interface/L3 gates retained; no technical closure or implementation authorization is implied. |

The round sequence is an audit-control structure, not an implementation sequence. Rounds may be refined only where doing so preserves every objective, required output and constraint in the approved plan. Any material change must be recorded with its reason and must not silently reduce scope.

---

## 1. Objective

Conduct a comprehensive architectural review to verify that the three levels (L1, L2 and L3) are correctly distributed across the five shared systems and seven engines, and that every decision, responsibility and future contract requirement is placed in the correct location.

The final purpose is to establish a reliable basis for distributing Phase 2 implementation work, enabling parallel execution without responsibility overlap or dependency violations.

## 2. Audit scope

### Five shared systems

1. Document Core
2. Command & History
3. Persistence
4. Page Flow
5. PDF & Print

### Seven engines

E1, E2, E3, E4, E5, E6 and E7.

The audit must inspect the substantive content of decisions, responsibilities, dependencies and boundaries in the authoritative records. Reviewing level headings alone is insufficient.

## 3. Audit axes

### Axis 1 — Vertical separation between levels

- Verify that L1 decisions genuinely belong to architectural foundations, ownership and boundary definition.
- Verify that L2 decisions belong to completion of functional and integration specifications and implementation readiness.
- Verify that L3 decisions belong to technical proof, production acceptance and operational maturity.
- Identify every decision placed at the wrong level.
- Identify foundational requirements incorrectly deferred to a later level.
- Identify implementation detail or production proof prematurely placed in a level that does not own it.

### Axis 2 — Horizontal ownership separation

- Identify the single owner of each responsibility and record approved shared exceptions.
- Detect duplicate or conflicting ownership across systems and engines.
- Ensure that engine responsibilities do not migrate into coordination systems, and vice versa.
- Ensure that data storage does not grant Persistence ownership of semantic meaning.
- Ensure that final document acceptance remains exclusively within Document Core authority.

### Axis 3 — Cross-system and cross-engine boundaries

- Review every integration point between two or more systems/engines.
- Identify the decision owner and each consuming party.
- Identify predecessor and successor dependencies.
- Detect unresolved interfaces and decisions.
- Identify work that can proceed in parallel and work that must wait.
- Prevent circular dependencies and responsibility transfer through integration interfaces.

### Axis 4 — Gap and leakage detection

- Detect decisions without a clear owner.
- Detect duplicated or conflicting decisions.
- Detect requirements omitted from level allocation.
- Detect decisions placed in L1 whose correct location is L2, or vice versa.
- Identify what must remain in L3 and must not be treated as complete merely because its requirements are documented.
- Classify each gap with its owner, level and impact.

## 4. Working method and mandatory decision matrix

Use one unified matrix for every decision or responsibility. Each record must contain all of the following fields:

| Field | Required content |
|---|---|
| Identifier | Stable decision/responsibility ID |
| Description | What must be decided, specified or proven |
| System/engine | Relevant owner domain |
| Current level | L1, L2 or L3 |
| Correct level | The level to which it belongs |
| Owner | Accountable decision/responsibility owner |
| Related parties | Affected systems and engines |
| Dependencies | What must be resolved first |
| Status | Correct, moved, missing, conflicting or unresolved |
| Reference | Authoritative document or approved decision |
| Follow-up action | Document, move, complete, or refer |

**Non-negotiable rule:** No decision may be moved and no ownership may be changed by assumption. Every correction must be supported by an approved reference or an explicit decision from the project owner.

Where the evidence does not support a conclusive placement or ownership judgment, record the item as unresolved; do not manufacture certainty.

## 5. Required outputs

1. Final matrix allocating L1, L2 and L3 decisions.
2. Unified ownership matrix for the five systems and seven engines.
3. Register of cross-system/cross-engine boundaries and dependencies.
4. Register of missing, conflicting and deferred decisions.
5. List of decisions that must be resolved before implementation.
6. Matrix of work that can safely proceed in parallel.
7. List of transition gates between levels.
8. Final judgment on the integrity of level separation and ownership boundaries.

Each output must be traceable to source records and audit findings. A summary without item-level traceability is insufficient.

## 6. Audit success conditions

The audit may not be declared complete until all of the following are verified:

- Every decision has a correct level.
- Every responsibility has a clear owner.
- No unapproved ownership overlap remains.
- No critical integration dependency remains unknown.
- Deferred decisions and their correct locations are identified.
- L1/L2 requirements are distinguished from L3 proof obligations.
- A Phase 2 implementation plan can be constructed without guessing ownership, dependency order or parallel work allocation.

If a condition cannot be met because an owner decision or evidence is unavailable, the audit must report the exact blocker and must not declare unconditional success.

## 7. Governing constraints

This track is audit and planning only.

The following are prohibited within this track:

- Creating or approving contracts.
- Issuing OER evidence requests.
- Modifying application code.
- Executing tests, CI or builds.
- Making production, database or migration changes.
- Declaring technical closure or production acceptance.
- Changing ownership of a system or engine without explicit approval from the project owner.

Only audit and planning documents may be updated. Previous decisions must be preserved and must not be weakened, silently superseded or bypassed.

## 8. Approved track order

The approved sequence is:

1. Complete the Page Flow audit.
2. Complete the PDF & Print audit.
3. Open the three-level separation and cross-system/cross-engine boundary audit.
4. Complete the matrices and the gap/dependency registers.
5. Issue a final judgment on the integrity of separation and allocation.
6. Only then proceed to preparing the complete Phase 2 execution plan.

The entry gate has now been verified as satisfied; the current audit is opened at step 3. Steps 4–6 remain future gates and must not be treated as complete.

## 9. Deferral decision and original supplied status snapshot

The original plan intentionally deferred this track until the two remaining shared-system audits were complete. Deferral did not cancel the track or waive any objective.

The following closing status lines are preserved as supplied historical text, not as the current status:

> Shared systems at the time of the original plan: 3/5 audit-closed — 60%.  
> Remaining systems at that time: Page Flow and PDF & Print.  
> Opening condition: completion of both remaining audits first.

**Current verified status at R0:** all five bounded shared-system audits are CLOSED (5/5, 100% audit-track closure). Page Flow and PDF & Print have both completed five audit rounds. Their technical/system obligations remain open as recorded in the parent register §18.1.

**Intended final result:** a Phase 2 execution plan distributed across levels, systems and engines, with explicit ownership boundaries and dependencies, enabling safe parallel work without overlap or rework.

---

## 10. Round-by-round update protocol

At the end of every round, update this document and the round ledger with:

1. Round number, date, scope and disposition.
2. Exact source documents/sections inspected, including version/commit where available.
3. Decisions and responsibilities reviewed, with stable matrix IDs.
4. Findings, supporting references and confidence/evidence classification.
5. Correct/current level and ownership assessment, without unauthorized changes.
6. Cross-boundary dependencies, blockers, cycles and parallelization consequences.
7. New, resolved and still-open gaps.
8. Changes to required outputs and success-condition status.
9. Next round's bounded scope and entry prerequisites.

Do not erase prior round records. Corrections must be appended or explicitly versioned so the audit trail remains reconstructable. The parent register must link to this living plan; this plan must link back to the parent register.

## 11. Audit authorization boundary

This document authorizes only the documentation-only audit and planning activity described above, following the verified entry gate. It does not authorize contracts, OER issuance, code changes, tests, CI, builds, migrations, production changes, technical closure, production acceptance, or changes to approved ownership.

**Opening disposition (R0):** entry gate passed; overall audit was OPEN and no final architectural judgment had yet been issued. This historical opening status is superseded by the final R7B disposition in §35.

## 12. R1 — Source inventory and traceability baseline (2026-12-02)

**Disposition: COMPLETE as a source-inventory round.** This round establishes where the current owner-domain records and cross-boundary sources are located. It does not yet adjudicate the correctness of each L1/L2/L3 allocation, ownership decision or integration edge; those are the subjects of R2–R5.

### 12.1 Controlling consolidated source

| Source | Branch | Blob SHA at inspection | Coverage / use |
|---|---|---|---|
| `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `phase-2-engine-map` | `230856a64a61b0b0653d371356e7d74afdaa7636` | Controlling consolidated register; seven engine records and integrated five-system audit in §56; current five-system disposition in §18.1; ownership/dependency map and CF-01…CF-12 in §§18.2–18.6. |
| `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `phase-2-engine-map` | `c63e634ac7b94c09553b404fa14ea1dbde64a621` | Specialist cross-system ↔ engine edge ledger; edge records for Core, Command & History, Persistence, Page Flow and PDF & Print. |
| `docs/architecture/PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md` | `phase-2-engine-map` | `0354b730e442b56075f0b21278830640ce0f3e8a` | Three-round reconciliation, source hierarchy, five-system ownership baseline and reconciled authority/policy decisions. |
| `docs/architecture/PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md` | `phase-2-engine-map` | `f1ebf3123fb4b51d9fd27a76b2818775211bbf03` | Cross-engine foundations and future compatibility obligations for E1–E7. |
| `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md` | `phase-2-engine-map` | `fb3a319732b93bed0c8ab76512c3df94273cc46a` | Engine map and technology research baseline; draft/research source, not a substitute for owner-approved decisions. |
| `docs/architecture/PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `phase-2-engine-map` | `f0e5b129fb36b86831089dc04b04559da2219208` | Core implementation-definition and dependency matrix. |
| `docs/architecture/PHASE-2_DOCUMENT_CORE_THREE_LEVEL_BOUNDARY_AND_CLOSURE_ADJUDICATION.md` | `phase-2-engine-map` | `d0a5446ace823494d59c57b4bd98e849996a6cf9` | Core-specific L1/L2/L3 boundary, decisions and unresolved items. |
| `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `phase-2-engine-map` | `db6db7f8a40399b40111ffcc25c6653da4a7215c` | Command & History authority, mandatory hold, audit and technical obligations. |
| `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md` | `phase-2-engine-map` | `0c05bbcf59b5ef512bd2175f55d78107f4e82e90` | Persistence authority, audit boundaries and production-conformance obligations. |
| `docs/architecture/PHASE-2_PAGE_FLOW_AUDIT_EXECUTION_PLAN.md` | `phase-2-engine-map` | `3c832f5f3707aa39b8e05ce6b04d22bb56281149` | Page Flow audit rounds, ownership baseline, findings and open integration requirements. |
| `docs/architecture/PHASE-2_PDF_PRINT_AUDIT_EXECUTION_PLAN.md` | `phase-2-engine-map` | `4b4bf36af2ffc81630908ec7ac8f65f148195480` | PDF & Print audit rounds, ownership baseline, findings and open output obligations. |
| `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `phase-2-engine-map` | `561d3886b851bf27df75300a8cf23fc81b6f763a` | Existing level/phase interpretation and scheduling constraints; must be reconciled, not silently overridden. |

### 12.2 Owner-domain coverage located

| Owner domain | Controlling location | Inventory result |
|---|---|---|
| E1 — Page & Canvas | Parent register §4 and supporting E1 evidence sections | Located |
| E2 — Text | Parent register §5 and supporting E2 evidence sections | Located |
| E3 — Mathematics & Matrix | Parent register §6 and supporting E3 evidence sections | Located |
| E4 — Geometry | Parent register §7 and supporting E4 evidence sections | Located |
| E5 — Chemistry | Parent register §8 and supporting E5 L1/L2/L3 traceability sections | Located |
| E6 — Assets | Parent register §9 and supporting E6 evidence/closure sections | Located; separate accepted-contract reference needs path resolution |
| E7 — Exam & Question | Parent register §§10 and 15, including owner-declared closure | Located |
| Document Core | Parent register §56 and Core specialist boundary/implementation-definition records | Located |
| Command & History | Parent register §56 and Command & History audit execution plan | Located |
| Persistence | Parent register §56 and Persistence audit execution plan | Located |
| Page Flow | Parent register §56 and Page Flow audit execution plan | Located |
| PDF & Print | Parent register §56 and PDF & Print audit execution plan | Located |

### 12.3 Traceability gaps and cautions carried forward

1. The consolidated register cites `PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md`, but that exact filename was not retrievable at the expected `docs/architecture/` path on this branch (GitHub returned 404). The controlling owner-approved E6 lifecycle decision is, however, present and verified in `PHASE-2_ENGINE_MAP_RESEARCH.md` §46 (2026-11-19), and the approved level allocation/closure is in parent §§9.11.9–9.11.12. Therefore this is a stale/separate-artifact path discrepancy, not a missing E6 owner decision. Do not recreate the missing filename or treat it as an additional authority.
2. `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` is now a historical pointer to the consolidated register, not an independent current engine source. Avoid treating the pointer and consolidated content as two separate authorities.
3. Research/draft documents and historical snapshots must be distinguished from owner-approved decisions and current controlling dispositions. The parent register's explicit source hierarchy and §18.1 control where an older progress snapshot conflicts with the latest disposition.
4. Source inventory is not content-level validation. No conclusion is made in R1 that all level placements, owners, edge dependencies or acceptance gates are correct.

### 12.4 R1 result and next round

- Owner domains located in the controlling register: **12/12** (E1–E7 plus five shared systems).
- Core cross-boundary sources inventoried: **12** listed records above.
- E6 traceability: standalone filename not found at the cited path, but the controlling owner-approved lifecycle decision is present in Engine Map Research §46; only the standalone path discrepancy remains.
- R1 completion: **PASS for inventory scope**.
- R2 entry: begin substantive vertical audit of the actual L1/L2/L3 content for all twelve owner domains, using the controlling register and owner-specific specialist records. Do not limit review to headings; record each material decision/responsibility in the unified matrix.

## 13. R2A — Vertical level-placement review: E1–E4 (2026-12-02)

**Disposition: SUBROUND COMPLETE; vertical audit R2 remains IN PROGRESS.** This pass inspected the actual level capability tables, completion criteria, acceptance-test sections, cross-engine boundaries and recorded phase/evidence statements for E1–E4 in the controlling register. It did not approve a reclassification, move a requirement, change ownership or infer implementation readiness.

### 13.1 Source basis

- Parent register §§4–7: E1–E4 level definitions, capability tables, acceptance tests, cross-engine boundaries, open decisions and audit dispositions.
- Parent register §1 governing rules: levels classify functional completeness, not implementation sequence; L1/L2 ordering remains undecided pending dependency audit; L3 planning assignment is Phase 3 while architectural requirements are considered in Phase 2.
- `PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md`, especially its official Level 1 / Level 2 clarification: a separate phase/timing interpretation exists and must be reconciled against engine-level functional classification rather than silently overridden.

### 13.2 E1 — Page & Canvas

- **Current recorded placement:** L1 minimum page/workspace, page-space geometry, transforms, camera, basic selection/interaction/rendering and shared mutation integration; L2 broader selection/transforms, gesture arbitration, accessibility, renderer separation, invalidation/culling and multi-page scene management; L3 advanced editing modes, rotation/group transforms and large-scene optimization.
- **Positive boundary evidence:** E1 explicitly excludes question semantics, text shaping, math/chemistry/geometry meaning, assets, canonical document acceptance, persistence and PDF output; its cross-engine table assigns those domains to their respective owners. L1 also explicitly prohibits direct Persistence writes or bypassing Document Core (§4.5; L1 table).
- **Placement concern:** the L1/L2 feature split is explicitly described as subject to owner review, and the timing/order of L1/L2 is intentionally undecided (§4.7). L2 includes performance/accessibility/renderer capabilities while L3 contains advanced optimization; the distinction may be coherent, but the approved target profiles and quantitative thresholds are not uniformly evidenced in this record.
- **Disposition:** **UNRESOLVED OWNER-APPROVAL / LEVEL-BOUNDARY VALIDATION**, not a proven misclassification. Preserve the existing split pending comparison with the approved roadmap and owner-approved requirements.

### 13.3 E2 — Text

- **Current recorded placement:** L1 editable canonical text source, Arabic/English and mixed-direction rendering, basic editing/caret/selection/IME, constrained layout, metrics, font resolution and legacy read/restore; L2 structured blocks/runs, richer bidi/diacritics/kashida, deterministic measurement, command integration, paste/formatting and semantic PDF source; L3 advanced range formatting, typography, rich clipboard, complex editing, long-document optimization and advanced font management.
- **Positive boundary evidence:** canonical text source and shaping remain E2-owned; E1 consumes metrics/renderable output; Command & History coordinates edits; Core retains final candidate acceptance; Persistence stores; PDF & Print owns output generation (§5.5 and integration subsections).
- **Placement concern A:** the entry calls its overall conclusion proposed and awaiting owner review (§5.7). Several requirements have mixed approval states; for example, partial text enlargement is approved but its feature implementation is classified Level 3 (§5.6). This needs explicit confirmation that the approved product requirement and the level assignment are compatible.
- **Placement concern B:** the E2 entry warns that the existing Phase 2 roadmap places research/contracts/PoC in Phase 2 and full production implementation of the complete Level 2 capability set in Phase 3 (§5.7). The implementation schedule separately labels Level 1 as Phase 2 legacy architectural impact review and Level 2 as Phase 3 functional implementation. The level taxonomy and delivery-phase mapping must be kept distinct and reconciled before execution planning.
- **Disposition:** **UNRESOLVED OWNER-APPROVAL / PHASE-MAPPING RECONCILIATION**. No feature is moved between levels in this pass.

### 13.4 E3 — Mathematics & Matrix

- **Current recorded placement:** L1 Foundation & Architecture; L2 Complete Current Capabilities; L3 Engineering Maturity & Future Readiness (§6.2–§6.4).
- **Positive boundary evidence:** the levels separate architectural/domain contracts and integration foundations from the complete current math/matrix editing and operation set, then from advanced symbolic domains, performance, numerical robustness, replaceability and extensibility. E3 retains math semantics; E1 owns page interaction/coordinates; E2 ordinary text; E7 question organization; Core acceptance; Command & History mutation lifecycle; Persistence durability; PDF & Print output (§6.5).
- **Phase/evidence boundary:** the record states Phase 2 includes requirements, contracts, technology evaluation, PoC design/execution and evidence review, while production implementation of complete L2 and L3 maturity belongs to Phase 3 (§6.8/§6.9). PoC and execution evidence are explicitly not established by merely listing acceptance criteria.
- **Disposition:** **PROVISIONALLY CONSISTENT WITH THE D-METHOD SHAPE**, subject to final cross-owner reconciliation; no L1/L2/L3 closure or technical proof is inferred.

### 13.5 E4 — Geometry

- **Current recorded placement:** owner-approved L1 Foundation & Architecture; L2 Complete Current Capabilities; L3 Engineering Maturity & Future Readiness (§7.2). Operational 3D is explicitly post-launch and requires a separate owner-approved plan.
- **Positive boundary evidence:** E4 owns geometric meaning, typed geometry, predicates and relations; E1 owns page-space/camera and generic interaction; E2 owns text source/shaping while E4 owns label anchors/relationships; E3 supplies shared math services where contracted; E6 owns external asset identity/lifecycle; E7 owns question identity/order; Core remains sole final document acceptance authority; PDF & Print owns output/page mapping (§7.5).
- **Placement concern:** the detailed acceptance-test specification is referenced in the geometry research document, not duplicated in the consolidated entry. Its existence and owner-approved status are recorded, but this R2A pass did not independently re-fetch that research file's complete test tables. That content-level cross-reference remains to be inspected during detailed matrix population.
- **Disposition:** **OWNER-APPROVED LEVEL BOUNDARIES LOCATED; DETAILED TRACEABILITY CROSS-CHECK PENDING**. No 3D or other future scope is promoted into L1/L2.

### 13.6 Cross-engine vertical findings from E1–E4

| Finding ID | Finding | Affected owner(s) | Level impact | Status | Required follow-up |
|---|---|---|---|---|---|
| VERT-E1E4-01 | Level naming and semantics are not expressed uniformly: E1/E2 use minimum/full-foundation/advanced capability tiers; E3/E4 use Foundation & Architecture / Complete Current Capabilities / Engineering Maturity & Future Readiness; shared systems use a different L1/L2/L3 formulation in §56. | E1–E4; cross-check E5–E7 and five systems | L1/L2/L3 | UNRESOLVED — candidate taxonomy inconsistency, not yet adjudicated | Compare all twelve owner definitions and governing D-method decision record before proposing harmonization. |
| VERT-E1E4-02 | E1/E2 level boundaries are not both explicitly owner-approved in their controlling engine entries, and L1/L2 timing is separately constrained by the implementation schedule. | E1, E2; project-level phase mapping | L1/L2 | UNRESOLVED | Resolve approval state and distinguish capability level from delivery phase; do not infer a new implementation order. |
| VERT-E1E4-03 | Acceptance criteria and test specifications are not execution evidence; E3 PoC/runtime evidence and E4 detailed test cross-reference remain outstanding. | E3, E4 | L1/L2/L3 evidence boundary | CORRECT DISTINCTION REQUIRED | Carry all proof obligations to their proper later evidence gates; do not mark levels technically complete. |
| VERT-E1E4-04 | E4's operational 3D scope is explicitly post-launch and separately governed. | E4 | L3 / post-launch boundary | CORRECTLY GUARDED | Preserve; no expansion of Phase 2 scope. |

### 13.7 R2A conclusion

R2A identifies no authorized basis to move a decision or change an owner. It does identify a material **cross-owner level-taxonomy consistency question** and an **E1/E2 approval/phase-mapping question** that must be resolved before final L1/L2/L3 allocation can be certified. E3/E4 provide the clearest current examples of the D-method structure, but that does not automatically make them a project-wide governing precedent.

**R2A result:** completed for E1–E4 content review; no level or ownership changes made; R2 overall remains open. The next subround must inspect E5–E7, including superseded historical material versus current controlling boundaries, then the five shared systems.

## 14. R2B — Vertical level-placement review: E5–E7 (2026-12-02)

**Disposition: SUBROUND COMPLETE; vertical audit R2 remains IN PROGRESS.** This pass inspected the controlling replacement E5 levels, E6 approved level allocation and closure record, and E7 three-level capability proposal together with the owner-declared functional/specification audit closure. Historical/superseded sections were treated as historical and not as current scope authority.

### 14.1 E5 — Chemistry

- **Controlling source:** parent register §8.0-K, explicitly titled replacement E5 L1/L2/L3 boundaries and owner-approved 2026-11-29. The replacement supersedes historical E5 level material wherever it conflicts.
- **L1:** integrated, safe and recoverable foundation: versioned typed chemical source, C1–C4 foundation, safe validation classifications, shared mutation lifecycle, Persistence/recovery, host/text/question integration, semantic output baseline and offline foundation.
- **L2:** complete approved F1–F4 release-one capability across supported Grades 1–9, including teacher-facing workflows, curriculum-aware validation and release-quality integration. The owner decision explicitly prohibits deferring any current-release chemistry function to L3.
- **L3:** production maturity (L3-P) including measured performance/scale, reliability/recovery, compatibility/migration, validation maturity, rendering/output fidelity, accessibility, observability and maintainability. Specialized operational structures/apparatus/advanced quantitative chemistry remain L3-A candidates requiring separate approval; they are not automatic scope.
- **Placement assessment:** **CONSISTENT WITH THE COMMON MATURITY INTENT**, with a strong explicit separation between minimum integrated foundation, complete current release, and production hardening. The L3-P vs L3-A distinction must remain visible; acceptance-test definitions are not execution evidence.
- **Owner/approval:** level boundaries and exit gates explicitly owner-approved (§8.0-K.6); closure remains specification-level only (§8.14.9 and §8.12 controls).

### 14.2 E6 — Assets

- **Controlling source:** parent register §9.11, especially the recommended L1/L2/L3 definitions, contract-to-level mapping, owner approval record §9.11.9 and closure §9.11.12. Earlier §9.6 is explicitly superseded by §9.11.
- **L1:** integrated managed-asset foundation: stable AssetId/catalog, common intake and validation, managed durable storage/staging, central resolution, typed references, mutation safety, minimum trash/restore/deletion/retention lifecycle, baseline backup/restore, offline behavior and ownership boundaries.
- **L2:** complete approved release-one teacher-facing asset workflows, including reference-safe editing and output integration. Optional external links are not a mandatory shipped feature unless separately selected.
- **L3:** production maturity for scale, fault recovery, compatibility, migration, integrity repair, lifecycle concurrency, output and supportability. Cloud sync, OCR, AI media processing and new media classes are separately governed candidates, not automatic commitments.
- **Placement assessment:** **CONSISTENT WITH THE COMMON MATURITY INTENT**. The explicit owner approval of L1/L2/L3 allocation and the 39-test traceability closure establish specification allocation, not implementation/test execution.
- **Traceability caveat:** the exact separately named accepted-contract file was not found at the expected path during R1. The consolidated register itself identifies the owner-approved lifecycle decision in `PHASE-2_ENGINE_MAP_RESEARCH.md` §46 as controlling; use that cited source and resolve the file-path discrepancy before relying on a separate artifact reference.

### 14.3 E7 — Exam & Question

- **Current three-level content:** §15.6 defines L1 as integrated exam/question foundation, L2 as complete release-one question authoring, and L3 as production maturity/future readiness. The capability split is substantively coherent: L1 establishes typed document/question identity, ordering, basic mixed content and safe round-trip; L2 completes teacher-facing workflows, question composition, marks/numbering, multi-image handling and integration; L3 hardens performance, recovery, migration, accessibility, diagnostics and extension seams.
- **Evidence/approval status:** the section is expressly titled a three-level capability proposal, and its acceptance-test specification is also marked proposed (§15.7). The owner-declared closure in §55 closes the E7 functional/specification audit, preserves existing decisions and product requirements, and separates implementation/evidence gates; it does not expressly state that the L1/L2/L3 allocation itself was individually approved.
- **Placement assessment:** **SUBSTANTIVELY PLAUSIBLE; APPROVAL TRACEABILITY UNRESOLVED**. Do not infer that owner closure of the functional audit automatically converted every proposed level boundary/test in §15.6–§15.7 into a separately approved allocation. Equally, do not reopen the closed E7 audit or alter its content without an explicit new owner decision. Record the exact approval question for the project-owner decision gate if it materially affects execution planning.
- **Boundary evidence:** E7 owns question identity, hierarchy/order, content structure and grading semantics; E1 owns page-space interaction; E2/E3/E4/E5 own their semantic content; E6 owns asset bytes/lifecycle while E7 owns question-to-asset relationships; Core alone admits canonical document state; Page Flow derives pagination; PDF & Print owns output composition.

### 14.4 R2B findings

| Finding ID | Finding | Affected owner(s) | Level impact | Status | Required follow-up |
|---|---|---|---|---|---|
| VERT-E5-01 | E5 replacement boundaries and exit gates are explicitly owner-approved; historical levels are superseded. | E5 | L1/L2/L3 | CONSISTENT / APPROVED | Preserve §8.0-K as controlling; never resurrect historical allocation. |
| VERT-E5-02 | L3-A chemistry extensions are candidates only, not release-one commitments or automatic L3-P requirements. | E5 | L3 | CORRECTLY SEPARATED | Retain separate owner-scope gate. |
| VERT-E6-01 | E6 L1/L2/L3 allocation is explicitly owner-approved and test-mapped; acceptance/closure is specification-level only. | E6 | L1/L2/L3 | CONSISTENT / APPROVED | Preserve §9.11.9 and §9.11.12; do not infer execution evidence. |
| VERT-E6-02 | The named standalone accepted-contract path is unresolved, although the controlling decision is cited in the engine-map research record. | E6 | Cross-level traceability | OPEN TRACEABILITY GAP | Resolve actual source path and reconcile citation; do not recreate or replace by assumption. |
| VERT-E7-01 | E7's level content is marked proposal; §55 closes the functional/specification audit but does not expressly record a separate L1/L2/L3 allocation approval. | E7 | L1/L2/L3 | UNRESOLVED APPROVAL TRACEABILITY | Preserve closed audit; identify whether existing explicit owner approval exists, otherwise list a narrow owner decision for the later decision gate. |
| VERT-E7-02 | E7 L1/L2/L3 scope has a clear foundation/current-release/maturity shape, with L3 future features constrained. | E7 | L1/L2/L3 | SUBSTANTIVELY COHERENT; NOT YET CERTIFIED | Cross-check against all shared-system interfaces and approved product requirements. |

### 14.5 R2B conclusion

E5 and E6 provide explicit owner-approved level allocations with clear separation of current-release scope from maturity or separately governed extensions. E7's substantive split appears coherent, but the record inspected does not provide an equally explicit approval statement for its level allocation; the audit closure decision must not be stretched beyond its recorded wording. No owner or level has been changed.

**R2B result:** completed for E5–E7 content review; R2 overall remains open pending the five shared-system review and a cross-owner taxonomy/approval reconciliation.

## 15. R2C — Vertical level-placement review: five shared systems (2026-12-02)

**Disposition: SUBROUND COMPLETE; vertical audit R2 remains IN PROGRESS.** This pass inspected the common shared-system level definitions, the CS-01…CS-04 requirement-level matrices, Document Core's detailed implementation-definition matrix, and the controlling technical dispositions for all five systems. The review distinguishes audit/planning closure from whether a technical level has actually been met.

### 15.1 Shared-system level model recorded in §56

The integrated shared-system register defines:

- **L1 — Architectural foundation:** scope/non-responsibilities, accountable owners, authoritative models/interfaces/events/invariants, state ownership, dependency direction, essential failure/integrity constraints and acceptance scenarios.
- **L2 — Complete functional specification and feasibility:** supported workflows/state transitions, cross-system integration, boundary/recovery/regression cases, evidenced dependency/parallelization, feasibility evidence where needed, requirement-to-acceptance/evidence mapping and explicit unresolved dispositions.
- **L3 — Production acceptance and operational maturity:** implementation conformance, passing automated/integration tests, device validation, PDF inspection, physical-print validation where applicable, performance/reliability/recovery/compatibility/regression thresholds and operational limitations.

The same register explicitly states that L3 is a Phase 3 implementation/verification gate and cannot be declared complete in a Phase 2 documentation audit merely because criteria are written down. The CS-01…CS-04 tables allocate individual L1/L2/L3 requirement rows and evidence expectations.

### 15.2 System-by-system placement and status

| System | Recorded L1/L2/L3 treatment | Current technical disposition | Vertical audit result |
|---|---|---|---|
| Document Core | L1 architectural admission/identity foundation; L2 complete cross-owner workflows, graph/typed payload integration, lifecycle and feasibility; L3 production conformance/evidence. Detailed Core matrix separates L1 foundation from L2 integration and labels several L3 domains proposal-only/conditional. | L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E are approved scope boundaries only and remain OPEN. | Level categories are coherent with the shared-system maturity model. Preserve the distinction between approved boundary/scope and unmet technical gates. |
| Command & History | CS-01 rows: L1 command/history ownership, operation/result/error/state-transition, history identity and undo/redo/failure semantics; L2 supported mutation coverage, compound workflows, cross-system behavior, resource/history limits and save/reopen/recovery; L3 production correctness, long sequences, failure/resource pressure and device evidence. | Functional audit CLOSED at planning level; implementation PHASE HOLD; IG-01…IG-08 remain OPEN; Core prerequisite and separate owner authorization remain. | The requirement taxonomy is sensible; row-level “Unverified” is not a reopened audit, nor is audit closure proof that L1/L2/L3 implementation is met. Keep the hold as a separate execution gate. |
| Persistence | CS-02 rows: L1 persisted model/serialization, identity/reference integrity, save/load result/error semantics, atomicity and version policy; L2 full component round-trip, recovery, lifecycle, cross-system consistency and compatibility; L3 durability/corruption/recovery/performance/storage/device evidence. | Formal audit review CLOSED for audit purposes only; production conformance NOT ESTABLISHED; executed acceptance evidence not provided/run; whole-document retention/purge policy remains undefined. | Level taxonomy is coherent; do not convert audit review closure or authored criteria into production conformance. Whole-document retention/purge is an explicit owner decision, not a Persistence semantic ownership transfer. |
| Page Flow | CS-03 and five-round findings: L1 page model/identity/order/ownership/content association/boundaries; L2 workflows, content flow, overflow, fragmentation/continuation and consistency with preview/persistence/output; L3 pagination stability, scale and device/PDF/print fidelity. | Bounded functional audit CLOSED; L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; PF-CF-01…09 remain OPEN and PF-E6 conditional/provisional. | Correctly separates architecture, complete integration specification and later production proof. Do not mistake the closed audit for any level being met. |
| PDF & Print | CS-04 and five-round findings: L1 accepted input snapshot/output boundary, page-box/coordinate/resource/print responsibilities; L2 document-to-PDF fidelity, pagination, RTL/fonts/assets/metadata and print hand-off workflows; L3 inspected PDF artifacts, physical-print evidence, performance and regression. | Bounded functional audit CLOSED; L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED technically. | Correctly separates ownership architecture, integrated output specification and independent output/print proof. No output acceptance is implied. |

### 15.3 Material vertical consistency issue

The shared-system level vocabulary is not identical to the engine vocabulary. Shared systems explicitly use L1 as architectural foundation, L2 as complete functional specification/feasibility and L3 as production acceptance/operational maturity. Several engines instead use L1 as a minimum integrated capability, L2 as complete current/release-one capability and L3 as engineering maturity/future readiness. The two formulations overlap in intent but are not definitionally identical: in particular, “L2” may mean a completed functional specification for a shared system but a complete functional capability set for an engine.

This is a **cross-owner taxonomy ambiguity**, not a license to rewrite either side. The approved D-method was not to be assumed as globally ratified merely because some engines use its wording. Before final allocation, the project must either:

1. explicitly confirm that L1/L2/L3 are intentionally domain-specific classifications and document the distinction in the final matrix; or
2. approve one common semantic definition and map every existing requirement to it without weakening approved scope.

No such harmonization is performed in this subround. The choice belongs to the project owner and must be captured as an explicit decision if it changes interpretation, level placement or execution readiness.

### 15.4 R2C findings

| Finding ID | Finding | Affected owner(s) | Level impact | Status | Required follow-up |
|---|---|---|---|---|---|
| VERT-SYS-01 | Shared-system L1/L2/L3 semantics are not definitionally identical to several engine L1/L2/L3 capability tiers. | All five systems; E1–E7 | L1/L2/L3 | CRITICAL TAXONOMY QUESTION — UNRESOLVED | Obtain explicit project-owner ruling: domain-specific levels vs one common taxonomy; then map without altering scope. |
| VERT-DC-01 | Core L1/L2 remain NOT MET; L3 is not assessable as approved scope. Approval of C-L2-A…E is scope-boundary approval only. | Document Core | L1/L2/L3 | CORRECTLY DISTINGUISHED | Preserve current statuses; no technical closure inferred. |
| VERT-CH-01 | Command & History's functional audit closure coexists with PHASE HOLD and open IG-01…IG-08. | Command & History | L1/L2 prerequisites and L3 proof | CORRECTLY DISTINGUISHED | Maintain Core prerequisite and separate owner authorization gate. |
| VERT-PER-01 | Persistence audit review closure does not establish production conformance; whole-document retention/purge remains undefined. | Persistence; Project Owner | L1/L2/L3 | CORRECTLY DISTINGUISHED; OWNER DECISION OPEN | Preserve Persistence data-storage ownership; route whole-document retention/purge to Project Owner. |
| VERT-PF-01 | Page Flow bounded audit is closed while L1 is partial, L2 unmet and L3 not assessable. | Page Flow | L1/L2/L3 | CORRECTLY DISTINGUISHED | Carry PF-CF-01…09 to their named future gates. |
| VERT-OUT-01 | PDF & Print bounded audit is closed while L1 is partial, L2 unmet and L3 not assessable. | PDF & Print | L1/L2/L3 | CORRECTLY DISTINGUISHED | Carry stable-snapshot, matching-projection, artifact and independent output acceptance obligations forward. |

### 15.5 R2C conclusion

The five shared systems consistently distinguish architectural foundations, complete functional/integration specification and production proof. Their current level statuses remain separate from bounded audit closure. The unresolved issue is the **cross-domain meaning of the level labels** when shared systems and engines are combined into one Phase 2 execution plan. Until the project owner decides whether the taxonomy is intentionally domain-specific or globally common, a single undifferentiated L1/L2/L3 matrix would risk false equivalence.

**R2C result:** completed for the five shared-system level records; no level or ownership changes made. R2 overall remains open pending an explicit cross-owner taxonomy ruling and detailed traceability of the remaining engine/system decisions.

## 16. R2D — Level taxonomy, approval hierarchy and phase mapping reconciliation (2026-12-02)

**Disposition: SUBROUND COMPLETE; R2 vertical review is substantially inspected but remains OPEN pending owner-level taxonomy disposition and detailed crosswalk completion.** This pass reconciled the level wording against the latest controlling engine-status rules, the owner-approved Phase 2 roadmap and the separate legacy Level 1/Level 2 checkpoint schedule.

### 16.1 Correction to R2A — E1/E2 approval status

R2A cited older E1/E2 passages that described their level split as subject to owner review. That wording is historical and is explicitly superseded by parent register §54.3, which states that E1–E4 are READY, their accepted specification baselines are to be preserved, and earlier OPEN/proposed/awaiting-owner-approval wording is historical status text rather than current authority.

**Corrected disposition:** E1 and E2 are not currently classified as awaiting initial owner approval. Their accepted specification baselines are READY. The remaining issue is not whether to reopen their approval, but whether the level semantics and their mapping to the owner-approved phase schedule are represented consistently across all owner domains. R2A finding VERT-E1E4-02 is therefore narrowed: remove the approval-pending implication; retain only the phase/level interpretation and cross-document traceability check.

### 16.2 Three distinct concepts that must not be conflated

The inspected records use the words “Level 1” and “Level 2” for more than one purpose:

1. **Engine functional maturity levels (L1/L2/L3):** capability allocations within E1–E7. Examples include E1 minimum/full foundation/advanced; E3/E4 Foundation & Architecture / Complete Current Capabilities / Engineering Maturity & Future Readiness; E5/E6 integrated foundation / complete release-one capability / production maturity; E7 integrated foundation / complete release-one authoring / production maturity.
2. **Shared-system engineering levels (L1/L2/L3):** §56 defines L1 as architectural foundation, L2 as complete functional specification and feasibility, and L3 as production acceptance and operational maturity.
3. **Legacy compatibility checkpoints named Level 1 and Level 2:** `PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` §“Official plan clarification — Level 1 and Level 2” defines Level 1 as the Phase 2 Legacy Architectural Impact Review and Level 2 as the Phase 3 Functional Implementation, Legacy Parity & Teacher Workflow Acceptance. These are roadmap checkpoints, **not** the engine/system L1/L2 maturity levels.

The same labels therefore cannot be interpreted without their taxonomy/domain qualifier. The final matrices must identify whether a row is an engine functional level, a shared-system engineering level, or a legacy compatibility checkpoint. No silent equivalence is permitted.

### 16.3 Owner-approved Phase 2 / Phase 3 mapping

The owner-approved baseline in `PHASE-2_ROADMAP_PROGRESS_AUDIT.md` (2026-11-24, controlling scope) states:

- E1: minimum real, integrated, testable implementation is required in Phase 2; this is the minimum E1 delivery, not full E1 completion.
- E2–E7: Phase 2 covers research, architecture/contracts, bounded PoCs, dependency/technology review and evidence; complete production implementation is assigned to Phase 3.
- The five shared systems, PDF & Print and cross-cutting architecture remain Phase 2 research/specification/integration-planning responsibilities as specified in the roadmap; production proof remains at later gates.

This approved phase mapping governs **when and what kind of work is delivered**. It does not automatically redefine the functional level of an engine. In particular, a capability listed under E2–E7 L1/L2 may require Phase 2 specification/PoC evidence while its complete production implementation remains Phase 3. E1 is the explicit exception for its approved minimum real Phase 2 implementation.

### 16.4 R2D findings

| Finding ID | Finding | Affected domains | Status | Required treatment |
|---|---|---|---|---|
| TAX-01 | Engine L1/L2/L3 and shared-system L1/L2/L3 have overlapping but non-identical definitions. | E1–E7; five systems | OPEN — requires explicit taxonomy interpretation | Preserve each approved source definition; present domain-qualified levels in the matrix. Ask for owner ruling only if one common semantic definition is required to produce an unambiguous execution plan. |
| TAX-02 | “Level 1 / Level 2” in the implementation schedule refers to legacy audit/implementation checkpoints, not the engine/system L1/L2/L3 maturity taxonomy. | Project roadmap; all owners | RESOLVED AS A DISTINCTION | Always label these as “Legacy Checkpoint L1/L2”; never mix them into the L1/L2/L3 allocation matrix. |
| TAX-03 | E1–E4 current approval status is READY/accepted; older proposed/open wording in their detailed entries is superseded by §54.3. | E1–E4 | RESOLVED BY CONTROLLING STATUS RULE | Correct the R2A implication; do not reopen or re-approve E1–E4. |
| PHASE-01 | Owner-approved roadmap requires minimum real E1 implementation in Phase 2, while full production implementation of E2–E7 is Phase 3; Phase 2 outputs for E2–E7 are research/contracts/PoCs/evidence. | E1–E7 | APPROVED BASELINE — MUST GOVERN | Map each level requirement to Phase 2 deliverable type vs Phase 3 implementation/proof without moving the requirement's functional level. |
| E7-APP-01 | E7 level allocation is expressed as a proposal in §15.6, while §55 closes the functional/specification audit without a separate explicit sentence approving each level boundary. | E7 | OPEN APPROVAL TRACEABILITY QUESTION | Search for an existing explicit owner decision before asking for any new decision; preserve the closed audit and do not infer approval solely from closure. |

### 16.5 Recommended audit representation (no owner decision imposed)

For the remaining rounds, use separate fields in the unified matrix:

- **Domain taxonomy:** Engine Functional Level / Shared-System Engineering Level / Legacy Checkpoint.
- **Level:** L1, L2 or L3 only within that taxonomy.
- **Functional scope status:** approved, proposed, superseded or unresolved.
- **Phase deliverable:** Phase 2 architecture/specification/PoC/minimum implementation, or Phase 3 production implementation/verification.
- **Evidence state:** specified, authored, executed, CI-verified, device/output-verified, owner-accepted.

This is a recording method, not a change to any approved requirement, level or ownership.

### 16.6 R2D conclusion

The previous concern that E1/E2 remain unapproved is corrected. The actual material issue is a **taxonomy collision** between engine capability levels and shared-system engineering-readiness levels, plus the need to keep the separately named legacy checkpoints distinct. The owner-approved Phase 2 roadmap supplies the implementation timing baseline and must be reflected without changing functional level allocation. E7's explicit level-approval traceability remains to be checked against prior owner decisions.

**R2D result:** reconciliation pass complete; R2 overall remains open pending E7 approval-source check and conversion of all twelve domains into an item-level vertical allocation matrix.

## 17. R2E — E7 Method D approval traceability correction (2026-12-02)

**Disposition: SUBROUND COMPLETE.** The prior-conversation decision record was checked because the current E7 section labels its three-level content a proposal and §55 closes the audit without restating every level boundary.

### 17.1 Recovered owner decision

The project owner accepted the three fixed Method D levels for **every engine, explicitly including E7**, in the 2026-11-29 conversation at approximately 17:24 (user decision: acceptance of the three fixed levels for all engines). The accepted framework is:

- **L1 — Foundation & Architecture**
- **L2 — Complete Current Capabilities**
- **L3 — Engineering Maturity & Future Readiness**

The E7 application of that framework was recorded as L1 architecture/models/contracts/interfaces/validation/foundation tests; L2 all required current-release operational functions; L3 engineering maturity, reliability, performance, compatibility, maintainability and future extensibility.

### 17.2 Qualification that remains binding

The recovered decision record also preserves the later/associated qualification that formal project-wide ratification of Method D remains conditional on a final consistency review against the approved roadmap, consolidated audit register and Phase 2 closure criteria. Therefore:

- It is incorrect to say E7 has no owner-approved level framework.
- It is also incorrect to claim the final cross-document Method D consistency ratification is already complete.
- E7's §15.6 detailed boundaries substantively map to Method D, but their “proposal” wording and test-specification status must be reconciled in the final traceability matrix; this audit will not silently rewrite §15.6 or alter E7's closed audit status.

### 17.3 Corrections to earlier findings

- VERT-E7-01 and E7-APP-01 are superseded to the extent they imply that no owner acceptance exists. Their corrected status is **OWNER-ACCEPTED FRAMEWORK; FORMAL CROSS-DOCUMENT RATIFICATION PENDING**.
- The remaining E7 task is traceability and consistency adjudication, not requesting the user to approve the three level names again.
- R2A's E1/E2 approval concern remains corrected by §16.1; E1–E4 are READY under §54.3.

### 17.4 R2E result

E7 is included in the accepted Method D framework. The final common-level consistency review remains a project-level gate affecting all twelve owner domains. No level content, owner or scope was changed.

## 18. R2F — Consolidated domain-level vertical allocation baseline (2026-12-02)

**Disposition: BASELINE ASSEMBLED; R2 remains OPEN for decision-level traceability and final cross-document consistency.** The following table consolidates the controlling level meanings for all twelve owner domains. It deliberately retains the domain qualifier rather than treating every occurrence of “L1/L2/L3” as one interchangeable taxonomy.

### 18.1 Seven engines — Method D functional maturity taxonomy

Method D is the accepted common engineering framework for the **seven engines**. Its three levels are L1 Foundation & Architecture, L2 Complete Current Capabilities, and L3 Engineering Maturity & Future Readiness. The user accepted this framework for all seven engines, including E7, on 2026-11-29. Formal cross-document consistency ratification remains a final gate, not a reason to re-ask for the framework's acceptance.

| Owner | L1 — Foundation & Architecture | L2 — Complete Current Capabilities | L3 — Engineering Maturity & Future Readiness | Phase mapping / controlling reference |
|---|---|---|---|---|
| E1 — Page & Canvas | Minimum integrated page/canvas foundation: page-space, camera, interaction, rendering and shared mutation boundary. | Complete foundational canvas/selection/transform/gesture/accessibility/rendering capabilities. | Advanced tools, complex transforms, large-scene performance and advanced interaction. | Minimum real integrated E1 implementation is required in Phase 2; full E1 completion remains distinct. Parent §§4 and 54.3; owner-approved roadmap §2. |
| E2 — Text | Minimum canonical text source, RTL/LTR editing/shaping, IME, constrained layout and stable metrics. | Complete current text model, structured blocks/runs, bidi/formatting, deterministic measurement, command and PDF semantic integration. | Advanced typography/rich editing, long-document optimization and advanced font management. | Phase 2 research/contracts/PoCs/evidence; full production implementation Phase 3. Parent §5 and owner-approved roadmap §3. |
| E3 — Mathematics & Matrix | Architecture, canonical math/matrix source, typed model, parser/editor/renderer boundaries, offline/persistence and integration contracts. | Complete approved current expression/matrix authoring, parsing, operations, validation, rendering and output integration. | Advanced domains/algorithms, numerical robustness, performance, replaceability and extensibility. | Phase 2 research/contracts/technology evaluation/PoCs/evidence; full production implementation Phase 3. Parent §6 and roadmap §3. |
| E4 — Geometry | 2D geometry architecture, typed model, coordinate/predicate and integration contracts. | Complete approved dynamic 2D educational geometry editor and construction capabilities. | Numerical/solver/performance/diagnostic/compatibility hardening; operational 3D remains separately governed post-launch scope. | Phase 2 research/specifications/evidence; full production implementation Phase 3. Parent §7 and roadmap's owner-approved E4 scope. |
| E5 — Chemistry | Minimum integrated, safe, recoverable typed chemistry foundation across C1–C4. | All approved F1–F4 release-one functionality across supported Grades 1–9; no current-release function may be deferred to L3. | L3-P production maturity; L3-A specialized extensions are separate candidates requiring approval. | Phase 2 research/contracts/PoCs/evidence; full production implementation Phase 3. Parent §8.0-K and §8.14.9. |
| E6 — Assets | Stable AssetId, managed intake/storage/resolution, reference and mutation safety, minimum portability/lifecycle. | Complete approved release-one teacher-facing asset workflows and integrations. | Scale, fault recovery, migration, compatibility, concurrency, integrity repair and supportability. | Phase 2 research/lifecycle contracts/PoCs/evidence; full production implementation Phase 3. Parent §9.11.9–§9.11.12. |
| E7 — Exam & Question | Typed Test/Exam and question identity, semantic order, safe mixed content, legacy adapter and Core/Persistence foundation. | Complete approved release-one question authoring, composition, marks/numbering, images, reflow, history and output workflows. | Performance, reliability/recovery, migration, accessibility, diagnostics and safe extension seams. | Phase 2 research/typed domain contracts/PoCs/evidence; full production implementation Phase 3. Parent §§15.6–15.8 and §55; Method D acceptance recorded in R2E. |

### 18.2 Five shared systems — engineering-readiness taxonomy

The five shared systems retain the separate L1/L2/L3 engineering-readiness definitions explicitly recorded in parent §56: L1 Architectural Foundation; L2 Complete Functional Specification & Feasibility; L3 Production Acceptance & Operational Maturity. These are not silently substituted with the engine functional-capability descriptions.

| Owner | L1 — Architectural Foundation | L2 — Complete Functional Specification & Feasibility | L3 — Production Acceptance & Operational Maturity | Current status / controlling reference |
|---|---|---|---|---|
| Document Core | Scope, authority, identity/graph foundation, owner declarations and canonical admission boundary. | Complete cross-owner workflows, typed payload/validator integration, lifecycle, recovery and feasible admission plan. | Production admission/no-bypass proof, exact candidate/receipt/Persistence binding, executable integration and owner acceptance. | L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE. Parent §56 and §18.1; Core companion records. |
| Command & History | Command/history ownership, operation/result/error semantics, identity, undo/redo and atomicity/failure rules. | Complete mutation coverage, compound workflows, integration, limits, lifecycle and recovery specification. | Executed long-sequence, failure, resource-pressure, device and recovery evidence. | Audit closed at planning level; implementation PHASE HOLD; IG-01…IG-08 OPEN. Parent §56 and §18.1. |
| Persistence | Persisted model/serialization, document/storage identity, save/load semantics, atomicity and version boundaries. | Complete round-trip, recovery, lifecycle, compatibility and cross-system consistency specification. | Durability, corruption resistance, recovery, performance, storage and device evidence. | Audit review closed for audit purposes; production conformance not established; retention/purge decision open. Parent §56 and §18.1. |
| Page Flow | Page model/identity/order, ownership, content association and page-boundary/overflow foundations. | Complete pagination, measurement, fragmentation/continuation, reflow, recovery and preview/persistence/output integration specification. | Measured scale, determinism, resource bounds, diagnostics, recovery and output consistency. | Audit closed; L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; PF-CF-01…09 OPEN. Parent §§25–26 and §18.1. |
| PDF & Print | Accepted input snapshot/output boundary, page boxes, resources, generation result and print hand-off ownership. | Complete source-to-output fidelity, page layout, typography, assets, artifact lifecycle, print/share and failure workflows. | Independently inspected PDFs, physical print, performance, reliability, platform and regression evidence. | Audit closed; L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED. Parent §31 and §18.1. |

### 18.3 Vertical allocation baseline ruling

1. The level labels are intentionally domain-qualified in this audit: **Engine Functional L1/L2/L3** versus **Shared-System Engineering L1/L2/L3**. The Method D framework was accepted for the seven engines; the five systems already have their own explicit engineering-readiness definition in §56. No evidence supports silently applying the engine capability tables to shared-system audit rows.
2. The separately named **Legacy Checkpoint L1/L2** remains outside both matrices. It refers to the Phase 2 legacy architectural-impact review and Phase 3 legacy parity/functional implementation checkpoints.
3. The approved roadmap phase mapping is a separate axis from level placement. Phase 2 deliverable type and Phase 3 implementation/verification must be recorded separately for each requirement.
4. The matrix above is an owner-domain baseline, not yet the final decision/responsibility-level matrix required by §4. Every material requirement/decision must still be traced to its source ID, current level, correct taxonomy/level, accountable owner, dependencies and follow-up action.

### 18.4 R2F carry-forward

- Preserve all existing approved level boundaries and the owner-approved Phase 2 roadmap.
- Do not rewrite E1/E2 old headings solely to normalize terminology; use the current approved status in §54.3 and map their substance to Method D.
- Keep E5 historical classifications and E6 initial §9.6 draft superseded; use E5 §8.0-K and E6 §9.11.
- Keep E7's Method D acceptance and its conditional final cross-document ratification distinct from the status wording in its earlier proposal section.
- Continue to R3 only after the item-level vertical traceability pass has either confirmed placement or recorded every unresolved owner decision.

**R2F result:** consolidated domain-level allocation baseline created. R2 is **not closed**; the decision-level matrix and final taxonomy/phase consistency checks remain outstanding.

## 19. R2G — Vertical decision-allocation matrix and adjudication (2026-12-02)

**Disposition: R2 COMPLETE — PASS WITH RECORDED TRACEABILITY RESERVATIONS.** This round consolidates the reviewed level content into a domain-qualified allocation matrix. It records the current correct level and the controlling requirement families/IDs. It does not change any level, owner, phase scope or implementation sequence.

### 19.1 Engine Functional Level matrix — E1–E7

| Owner | Level | Decisions / responsibility families assigned to this level | Controlling source / trace IDs | Placement adjudication |
|---|---|---|---|---|
| E1 | L1 — Foundation & Architecture | Minimum integrated page workspace; page-space geometry; coordinate transforms; camera/zoom/pan; basic hit testing/selection; interaction routing; move/resize; scene rendering; commit/cancel; multi-page presentation; Core/Command integration boundary. | Parent §4.2, L1 acceptance tests, §4.5 | Correct for minimum integrated foundation; READY baseline preserved. |
| E1 | L2 — Complete Current Capabilities | Multi-selection/marquee; transform handles/bounds; alignment/snapping/guides; z-order; lock; gesture arbitration; camera bounds; invalidation/culling; multi-page scene management; touch ergonomics/accessibility; renderer separation/cache invalidation. | Parent §4.3, L2 acceptance tests | Correct as completion of foundational E1 capability; Phase 2 minimum implementation is not expanded to full L2. |
| E1 | L3 — Engineering Maturity & Future Readiness | Lasso/advanced transforms; rotation/group transforms; advanced modes; large-scene optimization/spatial indexing/cache strategy. | Parent §4.4, L3 acceptance tests | Correct maturity/advanced scope; no promotion into Phase 2 minimum. |
| E2 | L1 — Foundation & Architecture | Canonical editable text source; Arabic/English/mixed-script direction and shaping; basic editing/caret/selection/IME; constrained layout/wrapping/metrics; font fallback; save/restore and legacy adapter. | Parent §5.2, §5.5 | Correct minimum text foundation; E1 consumes metrics but does not own text semantics. |
| E2 | L2 — Complete Current Capabilities | Structured blocks/runs; inline styles; advanced bidi/diacritics/kashida; deterministic measurement; command-integrated edits; selection formatting/clipboard/composition; Page Flow inputs; versioned text contract; renderer separation and semantic PDF source. | Parent §5.3, §5.5, REQ-TEXT-001…006 | Correct current-capability scope; approved partial text enlargement remains L3 per the existing allocation and must not be moved without a new decision. |
| E2 | L3 — Engineering Maturity & Future Readiness | Character/span enlargement; advanced rich editing/typography; rich clipboard; complex editing; long-document optimization; advanced font management. | Parent §5.4, §5.6 | Correct advanced/maturity allocation; full production implementation remains Phase 3. |
| E3 | L1 — Foundation & Architecture | Canonical expression/matrix model; parser/editor/renderer separation; typed operations/validation; offline/persistence boundaries; integration and technology-evaluation criteria. | Parent §6.2, §6.5–§6.9 | Correct foundation; Phase 2 architecture/PoC evidence is distinct from production implementation. |
| E3 | L2 — Complete Current Capabilities | Complete current math expression editing/parsing, simplification/factorization/solving, matrix authoring and operations, rendering/measurement, save/restore, PDF source and accessibility. | Parent §6.3, L2 criteria/tests | Correct complete-current-capability allocation; production implementation remains Phase 3. |
| E3 | L3 — Engineering Maturity & Future Readiness | Advanced symbolic domains/algorithms; large-expression/matrix performance; numerical robustness; CAS replaceability; advanced workflows/rendering/diagnostics/extensibility. | Parent §6.4, §6.9 | Correct maturity allocation; CAS/technology selection remains evidence-gated. |
| E4 | L1 — Foundation & Architecture | Typed 2D geometry model; construction/constraint/dependency architecture; measurement/unit/precision/tolerance; transformation/rendering/interaction contracts; validation; layer/group and cross-engine contracts. | Geometry Research §B; parent §7.2 | Correct and owner-approved. |
| E4 | L2 — Complete Current Capabilities | Complete dynamic 2D educational geometry: constructions, constraints/solving, dependent recomputation, measurements, transformations, vector rendering, interaction, snapping, validation, layers/groups and exam integration. | Geometry Research §C; parent §7.2 | Correct and owner-approved; dynamic construction is not deferred to L3. |
| E4 | L3 — Engineering Maturity & Future Readiness | Numerical/solver/recomputation robustness; performance; print fidelity; integrity/compatibility; diagnostics; non-operational 3D architectural foundation only. | Geometry Research §D; parent §7.2 | Correct and owner-approved; operational 3D remains post-launch/separately approved. |
| E5 | L1 — Foundation & Architecture | Integrated typed chemistry foundation: C1–C4 minimum, safe validation, mutation/history/Core integration, Persistence/recovery, host/text/question, output and offline baseline. | Parent §8.0-K.2; E5 L1 criteria/tests | Correct and explicitly owner-approved. |
| E5 | L2 — Complete Current Capabilities | All approved F1–F4 release-one chemistry functionality across supported Grades 1–9, teacher workflows and curriculum-aware validation. | Parent §8.0-K.3; E5 L2 criteria/tests | Correct and explicitly owner-approved; no current-release function may be deferred to L3. |
| E5 | L3 — Engineering Maturity & Future Readiness | L3-P production maturity and reliability; L3-A specialized chemistry extensions only after separate scope approval. | Parent §8.0-K.4, §8.12, §8.14.9 | Correct; L3-A is not an automatic release commitment. |
| E6 | L1 — Foundation & Architecture | Stable AssetId/catalog; intake/validation; managed storage/staging; resolver; references; mutation safety; basic lifecycle/deletion/retention; minimum portability/offline. | Parent §9.11.2, §9.11.5; L1 tests | Correct and explicitly owner-approved. |
| E6 | L2 — Complete Current Capabilities | Complete release-one teacher-facing asset workflows, full reference-safe operations and output integration. | Parent §9.11.3, §9.11.5; L2 tests | Correct and explicitly owner-approved; optional external links remain optional. |
| E6 | L3 — Engineering Maturity & Future Readiness | Scale, fault recovery, Android compatibility, migration, integrity repair, lifecycle concurrency, output maturity and supportability. | Parent §9.11.4, §9.11.5; L3 tests | Correct and explicitly owner-approved; cloud/OCR/AI/new media remain separately governed candidates. |
| E7 | L1 — Foundation & Architecture | Typed Test/Exam metadata; grade/subject/period/name validation; stable document/question/block identity; canonical question order; basic mixed-content question; legacy adapter; safe Core/Persistence/PDF baseline. | Parent §15.6 L1; E7-L1-T01…T13; Method D owner decision | Correct in substance; framework accepted for E7, formal cross-document ratification remains pending. |
| E7 | L2 — Complete Current Capabilities | Full Test/Exam lifecycle; question composition/edit/copy/move/reorder; multiple images; marks/totals; numbering; parent/part structure; reflow; undo/redo; save/restore; offline and output integration. | Parent §15.6 L2; E7-L2-T01…T23 | Correct in substance; no approved release-one workflow may be displaced to L3. |
| E7 | L3 — Engineering Maturity & Future Readiness | Large-document performance; failure recovery; migration; accessibility; integrity diagnostics; regression corpus; deterministic export; narrow extension seams. | Parent §15.6 L3; E7-L3-T01…T08 | Correct in substance; §15.6/§15.7 “proposal” labels need documentary reconciliation with the later Method D acceptance, not a new scope decision. |

### 19.2 Shared-System Engineering Level matrix — five systems

| Owner | Level | Decisions / responsibility families assigned to this level | Controlling source / trace IDs | Placement adjudication |
|---|---|---|---|---|
| Document Core | L1 | Scope/non-responsibilities; sole admission authority; Document/Page identity and graph boundary; candidate immutability/receipt foundation; owner validator declarations and invariant coordination. | Parent §56 shared-system level model; Core DC-L1-01…; §16 / DC-PLAN-01… | Correct as architecture/authority foundation. Technical L1 remains NOT MET. |
| Document Core | L2 | Complete typed owner payload/validator integration; graph/reference closure; create/load/save/import/restore/copy/delete workflows; recovery and cross-owner admission/commit integration. | Core DC-L2-01…; C-L2-A…E; parent §18.1 | Correct as functional specification/feasibility. Technical L2 remains NOT MET. |
| Document Core | L3 | Production admission/no-bypass proof; exact immutable candidate/receipt/revision binding; owner attestations; executable integrated evidence and Project Owner acceptance. | Core DC-L3-01…10 proposal-only/conditional; parent §18.1, CF-01…03 | Correct as production proof. L3 remains NOT ASSESSABLE AS APPROVED SCOPE. |
| Command & History | L1 | Command ownership, inputs/results/errors/state transitions, history identity/order/grouping, undo/redo and atomicity/failure semantics. | CS01-L1-001…005 | Correct. Row-level unverified status does not reopen the closed audit. |
| Command & History | L2 | Supported mutation coverage, compound workflows, Persistence/Page Flow/output integration, limits and save/reopen/recovery semantics. | CS01-L2-001…005; IG-01…08 | Correct. Implementation remains PHASE HOLD. |
| Command & History | L3 | Production long-sequence, failure/resource-pressure, device and recovery validation. | CS01-L3-001…002 | Correct; evidence remains unverified. |
| Persistence | L1 | Persisted model/serialization; document/storage identity and reference integrity; save/load semantics; atomicity; version policy. | CS02-L1-001…005 | Correct; storage ownership does not confer semantic ownership. |
| Persistence | L2 | Full component round-trip; interruption/invalid-data recovery; document lifecycle; cross-system consistency; compatibility behavior. | CS02-L2-001…005; P-01…P-09; S-01…S-08 | Correct; retention/purge of the whole document remains a Project Owner decision. |
| Persistence | L3 | Executed durability, corruption, recovery, performance, storage-limit and Android-target evidence. | CS02-L3-001…002 | Correct; production conformance not established. |
| Page Flow | L1 | Page model/identity/order, ownership boundary, content association/movement and page boundary/overflow foundations. | CS03-L1-001…004; Page Flow audit §25 | Correct; current technical result PARTIAL. |
| Page Flow | L2 | Page workflows, content flow, split/continuation, page breaks, preview/persistence/output consistency, edge cases and Command integration. | CS03-L2-001…005; PF-CF-01…09 | Correct; current technical result NOT MET. |
| Page Flow | L3 | Measured pagination stability/scale and Android/PDF/print fidelity evidence. | CS03-L3-001…002; PF-CF-08/09 | Correct; not assessable until approved quantitative criteria and evidence exist. |
| PDF & Print | L1 | Accepted snapshot/output boundary; page-size/orientation/margins/units/scaling; content/assets/fonts; artifact result/error/resource lifecycle; print hand-off boundary. | CS04-L1-001…005; PDF & Print §31.2 | Correct; current technical result PARTIAL. |
| PDF & Print | L2 | Document-to-PDF fidelity; pagination/clipping/overflow; RTL/fonts; asset embedding; metadata/file validity; print settings and hand-off. | CS04-L2-001…006; CF-07 | Correct; current technical result NOT MET. |
| PDF & Print | L3 | Independently inspected PDF artifacts, physical print, performance, resource cleanup and regression evidence. | CS04-L3-001…003; CF-11 | Correct; not assessable and NOT READY / NOT ACCEPTED. |

### 19.3 Vertical misplacement and gap adjudication

| Finding ID | Final disposition | Reason / carry-forward |
|---|---|---|
| VERT-E1E4-01 | **RESOLVED AS DOMAIN QUALIFICATION** | Method D applies to the seven engines; shared systems retain the separate engineering-readiness model in §56. Do not compare level names without taxonomy qualification. |
| VERT-E1E4-02 | **CORRECTED / NO APPROVAL BLOCKER** | E1–E4 are READY and their accepted baselines preserved by parent §54.3. Older proposal/open wording is historical. Phase mapping is a separate axis. |
| VERT-E3E4-03 | **RESOLVED** | E4's detailed owner-approved level/test specification is verified in Geometry Research §§B–F; E3's PoC and production evidence remain separate later gates. |
| VERT-E5-01 / VERT-E5-02 | **PASS / PRESERVE** | E5 §8.0-K is the owner-approved controlling allocation; L3-A candidates remain separately governed. |
| VERT-E6-01 | **PASS / PRESERVE** | E6 §9.11.9–§9.11.12 explicitly approve level allocation; controlling lifecycle decision exists in Engine Map Research §46. |
| VERT-E6-02 | **DOWNGRADED TO REFERENCE-PATH DISCREPANCY** | The standalone filename was not found, but the owner-approved decision is present in research §46 and the level approval in §9.11. No missing decision is inferred. |
| VERT-E7-01 / E7-APP-01 | **RESOLVED IN PRINCIPLE; RATIFICATION CARRY-FORWARD** | Method D was accepted for every engine including E7 on 2026-11-29; final cross-document consistency ratification remains pending. Reconcile stale “proposal” labels without reopening E7's closed audit. |
| VERT-SYS-01 | **RESOLVED BY DOMAIN-SPECIFIC TAXONOMY** | Shared-system L1/L2/L3 are engineering-readiness gates; Method D is the engine functional-maturity framework. Keep the taxonomies separate in all matrices. |
| VERT-DC-01, VERT-CH-01, VERT-PER-01, VERT-PF-01, VERT-OUT-01 | **PASS — CORRECTLY DISTINGUISHED** | Audit closure, specification approval, technical level status and production proof remain separate states. No L3 is complete by documentation alone. |

### 19.4 R2 final ruling

- The seven engines have a common Method D functional-maturity framework; the five shared systems have their own L1 architectural / L2 specification-and-feasibility / L3 production-proof framework.
- Legacy Checkpoint Level 1/Level 2 is a third, separate roadmap concept and is excluded from both matrices.
- The owner-approved roadmap determines the Phase 2 deliverable type and Phase 3 implementation timing; it does not silently move functional requirements between L1/L2/L3.
- No confirmed decision/responsibility misplacement requiring a level move was established in the reviewed controlling records.
- No level move, ownership change, contract creation, OER issuance, code/test/build work or production change was made.
- The remaining E7 Method D cross-document ratification and stale label reconciliation are retained as a project-level consistency gate; they do not reopen E7's closed functional audit.

**R2 result: COMPLETE — PASS WITH TRACEABILITY RESERVATIONS.** The vertical allocation is sufficiently classified to proceed to the horizontal ownership audit. The final item-level unified matrix will continue to be populated and cross-checked against the horizontal and edge ledgers; R2 closure does not mean the overall audit plan is complete.

## 20. R3A — Horizontal ownership baseline and contradiction scan (2026-12-02)

**Disposition: SUBROUND COMPLETE; R3 horizontal ownership audit remains IN PROGRESS.** This pass compared the controlling five-system owner map (§18.2), settled authority rules (§18.5), lifecycle/dependency direction (§18.3), the Shared-System ↔ Engine Integration Edge Ledger §§2–5, Page Flow's final ownership adjudication, E7's cross-engine matrix and the Document Core implementation-definition matrix. It distinguishes an actual ownership conflict from an obsolete prompt or an unresolved interface route.

### 20.1 Controlling ownership matrix — current authority allocation

| Owner | Sole / primary owned responsibility | Explicit exclusions / non-ownership | Consuming or coordinating parties | Ownership assessment |
|---|---|---|---|---|
| E1 — Page & Canvas | Canonical page-space geometry, page constraints and accepted placement semantics; viewport/camera/interaction and visual scene behavior within E1. | Whole-document admission; canonical Document/Page identity; pagination engine; persistence; semantic content owned by peer engines. | Core admission; Page Flow derived assignment/fragmentation; PDF projection; CH for accepted page mutations. | Clear. Page identity/order is Core; E1 owns page-space geometry/placement; Page Flow computes assignment. |
| E2 — Text | Text structure/source/semantics, shaping, RTL/bidi, editing and measurement. | Page identity/order, pagination, document admission, storage and PDF composition. | E1 consumes layout/metrics; Page Flow consumes measurements/break information; PDF & Print consumes semantic text projection; Core admits typed payload. | Clear. Rendering/measurement output does not transfer text semantics to consumers. |
| E3 — Mathematics & Matrix | Mathematical expression/matrix meaning, operations, validation and semantic source. | Generic page/canvas interaction; question semantics; document admission; persistence; PDF composition. | E1/Page Flow consume geometry/measurements; E7 consumes typed question content; Core admits; PDF & Print projects semantics. | Clear. WebView remains limited to specialized E3 editor surface; not an application/document authority. |
| E4 — Geometry | Educational geometry meaning, constructions, constraints, dependencies, measurements, transformations, validation and geometry rendering semantics. | E1 page/camera ownership; E2 text shaping; E3 general math services; E7 question semantics; Core admission; Persistence; PDF composition. | E1 coordinates/interaction; E2 labels; E3 shared math primitives where contracted; E6 optional external assets; E7 embedding; Core admission; PDF vector output. | Clear; owner-approved dependency matrix explicitly distinguishes service dependency from ownership transfer. |
| E5 — Chemistry | Chemical formula/equation/reaction meaning, typed source, chemistry validation and chemistry rendering semantics. | Exam/question identity and grading semantics; generic pagination; asset lifecycle; output composition; document admission and persistence. | E2 text/RTL host; E7 question composition; Page Flow measurements; Core admission; PDF semantic projection; Command & History mutation lifecycle. | Clear in controlling map; one contradictory E7-table cell is recorded below as a documentation defect. |
| E6 — Assets | AssetId identity, asset metadata/bytes/variants/integrity, registry/reference lifecycle, intake/resolution/deletion/retention. | Document admission, document database/revision, question semantics/order, page layout, PDF composition and whole-document storage. | Core validates document references; Persistence coordinates durable document state; CH coordinates compound asset mutations/history; E7 owns question-to-asset relations; PDF consumes resolved resources; Page Flow may need conditional intrinsic dimensions. | Clear for asset ownership; specific Page Flow resource route remains conditional, not an ownership transfer. |
| E7 — Exam & Question | Question/Part/Content Block identity, hierarchy, semantic membership/order, continuity and applicable grading semantics; question-owned asset relationships and numbering rules. | Page identity/order; text shaping; math/geometry/chemistry meaning; AssetId/bytes; pagination/fragmentation; persistence; final document admission; PDF composition. | E1 page placement; E2 text; E3/E4/E5 typed content; E6 AssetId resolver; Core graph/admission; Page Flow derived fragmentation; CH operations; PDF semantic projection. | Clear in controlling map and E7 requirements; one contradictory table cell incorrectly assigns this domain to E5. |
| Document Core | Document envelope/state; Core-owned Document/Page identity and canonical graph integrity; validation coordination; sole final admission/rejection of candidate document state. | Engine domain semantics; operation/history; durable commit; derived layout; rendering/output. | E1–E7 owner validators; CH operation context; Persistence exact-candidate commit; Page Flow stable source/identity; PDF accepted snapshot. | Clear and non-delegable. Core remains sole final document admission authority. |
| Command & History | Logical mutation lifecycle, operation coordination, command grouping, Undo/Redo/inverse-replay orchestration and durable History publication/recovery. | Candidate admission; durable document commit/revision; engine semantic meaning/inverse rules; automatic reflow calculation; rendering/output composition. | Engine-owned operation intents/inverse semantics; Core admission; Persistence commit outcome; E6 staging/retention/compensation; explicit user-committed Page Flow decisions. | Clear at authority level. Engine-specific inverse/replay declarations and cross-resource compensation remain open evidence/contract obligations, not owner reassignment. |
| Persistence | Durable document state; exact Core-admitted candidate commit; DocumentRevision/CAS; database/storage transactions, DB migration and durable recovery. | Admission authority; command meaning/history policy; engine semantics; AssetId identity/asset lifecycle; pagination; output rendering. | Core admission receipt/candidate; CH coordination and History publication outcome; E6 durable asset consistency; import/restore workflows. | Clear at core storage boundary. Backup/Restore archive/package authority needs one explicit owner ruling as below. |
| Page Flow | Cross-engine measurement aggregation; derived pagination, page assignment, fragmentation, continuation, overflow, reflow and layout diagnostics. | Canonical Document/Page identity/order; E1 page-space geometry; engine semantics; durable state/commit; command history; PDF renderer/print acceptance. | Core-accepted source and Page IDs; E1 geometry; E2–E5 measurements/constraints; E6 conditional resource metadata; E7 semantic question order/fragments; CH for explicit accepted user page decisions; PDF consumes layout. | Clear in final Page Flow adjudication; conditional E6 route and concrete interfaces remain open. Not an eighth engine. |
| PDF & Print | Output composition/projection; output page boxes/mapping; fonts/resources; artifact lifecycle; print/share hand-off mechanics; output fidelity acceptance. | Admission; durable save; engine semantic source; editor viewport/camera; pagination ownership; asset identity/lifecycle. | One stable Core-accepted snapshot; matching Page Flow projection; E1–E7 semantic projections; E6 resolved resources; Persistence revision when the selected snapshot is already saved; platform adapters. | Clear. Output success does not imply source admission/save or physical-print success. |

### 20.2 Confirmed authority rules — no transfer permitted

1. **Domain semantics remain with engines.** Consumers receive typed data/projections; they do not become semantic owners.
2. **Document Core alone admits/rejects the canonical candidate.** Engine validators remain domain-owned; Core performs document-wide envelope/identity/reference integrity and final admission.
3. **Persistence is a storage authority, not a semantic authority.** Persisting a typed payload does not grant Persistence ownership of its meaning, validation rules, identity semantics or lifecycle beyond durable storage responsibilities.
4. **Command & History coordinates operations, not domain meaning or final admission.** Each engine supplies the semantics and inverse/replay behavior of its own operations; CH coordinates the logical operation and History publication.
5. **Page Flow is derived orchestration, not a semantic owner.** It aggregates owner-supplied measurements and computes page assignment/fragments; it cannot mint canonical Page/Question identity, change semantic order, redefine geometry, or commit accepted state.
6. **PDF & Print is a consumer/output owner, not a source-of-truth owner.** It composes output from a stable accepted snapshot and matching projections; it cannot reconstruct canonical semantics from viewport pixels or take pagination ownership.
7. **E6/E7 asset split is explicit.** E6 owns AssetId and bytes/lifecycle; E7 owns the semantic question-to-asset relationship/order; Core validates document reference closure.
8. **Backup/Restore is a workflow spanning owners, not a sixth shared system.** This is explicitly confirmed in parent §18.2/§18.5; its package-level owner still needs clarification.

### 20.3 Confirmed documentation contradiction — E7 ownership misattributed to E5

**Finding ID: OWN-DOC-01 — CONFIRMED.** Parent register §15.8 currently contains this row:

> E5 Chemistry … “E5 owns exam/question semantics”

That statement is inconsistent with multiple controlling records:

- Parent §18.2 assigns E5 **chemistry domain meaning and validation** and E7 **Question/Part identity, hierarchy, order, continuity and grading semantics**.
- Parent §15.4 and §15.8 define E7 as the owner of question composition/identity/order; the other engines supply their respective typed semantic content.
- The E7 owner-approved requirements and Core implementation-definition matrix assign Question/Part/Content Block identity and semantic order to E7.
- E5's approved replacement scope §8.0-K is chemical domain functionality, not exam/question semantics.

**Correct ownership remains unchanged:** E7 owns exam/question semantics; E5 owns chemistry semantics. This is a documentation misattribution, not a new owner decision or a transfer. The row must be corrected to the controlling approved ownership statement, with a traceable documentation-only correction. No source file is changed in this subround pending completion of the contradiction scan.

### 20.4 Unresolved owner boundary — Backup/Restore package orchestration

**Finding ID: OWN-BR-01 — OPEN / PROJECT-OWNER DISPOSITION REQUIRED.** The records establish that Backup/Restore is a workflow spanning Command & History, Document Core, Persistence and E6, not a sixth shared system (parent §18.2/§18.5). They also establish distinct responsibilities:

- Command & History coordinates the canonical restore operation and its logical lifecycle.
- Document Core admits/rejects the reconstructed candidate and validates graph/reference integrity.
- Persistence owns durable document storage/commit and recovery; the consolidated carry-forward register assigns backup/restore and storage recovery obligations to Persistence (CF-05).
- E6 supplies the asset manifest/metadata/bytes, resolves restored AssetIds and owns asset integrity/lifecycle.

However, E6 §9.4 says “Shared Backup/Restore owns archive format, package orchestration and document recovery policy,” while the final owner map does not identify a distinct Backup/Restore owner and does not explicitly allocate the archive/container format and package assembly authority to one of the five systems. The Persistence plan establishes storage/restore/recovery responsibility but does not, in the inspected evidence, explicitly resolve the entire archive-format/package-orchestration ownership question.

**Disposition:** do not invent a sixth system or silently assign the whole workflow to Persistence, E6 or Command & History. The workflow's sub-responsibilities are mapped; the accountable owner for the versioned outer archive/container format and package assembly/orchestration requires an explicit Project Owner decision or a clearly cited existing owner decision. This is a critical ownership gap for backup/restore implementation planning.

### 20.5 Historical prompt distinguished from current ownership — Page Flow page identity

The initial CS-03 L1 prompt row in §56 says “Define page model, identity, ordering and structural invariants.” Read in isolation, that could appear to assign canonical Page identity/order to Page Flow. It is not the current controlling ownership decision:

- Parent §56 §6.3 explicitly says the initial Page Flow rows are historical prompts superseded by §25.
- Page Flow audit plan §3 and §7.1–§7.5 assigns canonical Document/Page identity and canonical page order to Document Core, page-space geometry/placement to E1, content-to-page assignment/fragmentation to Page Flow, semantic question order to E7, and output page boxes/rendering to PDF & Print.
- Page Flow Round 4 states no ownership contradiction remains in the intended architecture; remaining issues are owner declarations/interfaces/evidence.

**Disposition:** no active ownership conflict. Keep the historical row as a prompt/history record; use the later controlling ownership adjudication. Do not give Page Flow canonical Page ID or order authority.

### 20.6 R3A result and next scope

| Finding ID | Category | Current disposition | Next action |
|---|---|---|---|
| OWN-DOC-01 | Confirmed documentation contradiction | E5/E7 attribution conflict in E7 §15.8 | Complete the edge scan, then correct the erroneous E5 cell to match the approved ownership map; preserve history and record commit. |
| OWN-BR-01 | Critical ownership gap | Backup/Restore archive/container format and package orchestration accountable owner unresolved | Add to owner-decision register; seek existing explicit decision first, otherwise request a narrow Project Owner ruling before implementation planning. |
| OWN-PF-01 | Historical prompt, not active conflict | CS03-L1-001 is superseded by final Page Flow/Core ownership adjudication | No ownership change; retain historical status and cite controlling §25/§18.2. |
| OWN-CORE-01 | Authority check | Document Core sole final admission authority is consistent across sources | Preserve; do not delegate final admission to engines, CH, Persistence, Page Flow or PDF. |
| OWN-PERS-01 | Authority check | Persistence owns durability/revision/storage, not domain semantics | Preserve; verify all future matrices keep the same split. |
| OWN-E6E7-01 | Authority check | E6 owns asset identity/bytes/lifecycle; E7 owns question relation/order | Preserve; route E6-PF dimension input separately as an edge classification issue. |

**R3A result:** consolidated ownership baseline complete; one confirmed documentation misattribution and one critical Backup/Restore owner gap found. R3 remains OPEN pending review of all detailed edge records and a decision on OWN-BR-01. No ownership was changed.

## 21. R3B — Edge-by-edge ownership and authority reconciliation (2026-12-02)

**Disposition: SUBROUND COMPLETE; R3 remains OPEN because OWN-BR-01 still lacks an explicit owner disposition.** This pass inspected every edge family in the authoritative Shared-System ↔ Engine Integration Edge Ledger §§3–5 and compared it with the consolidated owner map. It distinguishes owner identity from interface maturity and evidence status.

### 21.1 Edge ownership matrix

| Edge family | Owning party / responsibility split | Consuming party / coordinator | Ownership disposition | Open matter (not an ownership transfer) |
|---|---|---|---|---|
| CORE-E1 | E1 owns page-space geometry, persisted placement semantics and E1 payload/identity; Core owns envelope, document/page graph and final candidate admission. | Document Core | CONSISTENT | E1 coordinate frame/unit/precision and complete typed payload/validator declaration remain provisional. |
| CORE-E2 | E2 owns canonical text source, TextBlock/TextRun semantics, direction/style/font metadata and text validation; Core owns document-wide envelope/graph admission. | Document Core | CONSISTENT | Final typed Core adapter/validator contract and integrated proof remain open. |
| CORE-E3 | E3 owns typed math/matrix source, identity, version and mathematical validity; Core owns envelope and whole-document admission. | Document Core | CONSISTENT | Exact typed payload/version/validator declaration remains owner contract work. |
| CORE-E4 | E4 owns typed geometry, relations, constraints, measurements and geometric meaning; Core owns envelope/graph integrity and final admission. | Document Core | CONSISTENT | Concrete Core typed adapter and execution remain open. |
| CORE-E5 | E5 owns chemical formula/equation/structure semantics and validation; Core owns document graph/admission; E7 owns question relationship. | Document Core | CONSISTENT | Typed round-trip, version/context binding and warning-vs-invalid handling evidence remain open. |
| CORE-E6 | E6 issues AssetId and owns bytes/metadata/variants/reference lifecycle; Core validates document graph/reference closure. | Core ↔ E6 | CONSISTENT | ID/catalog/transaction details, staged rollback, restore and missing/corrupt handling remain open. |
| CORE-E7 | E7 owns Question/Part/Content Block IDs, hierarchy, semantic order, marks/grade and question-to-fragment relationships; Core validates the whole graph and admits the candidate. | Document Core | CONSISTENT | Detailed typed graph/grade mapping and proof remain open. |
| CH-E1…E7 | Each engine owns its domain operation semantics and inverse/replay meaning; E6 additionally owns asset byte staging/retention side effects. | Command & History owns logical operation, grouping, preview/commit/cancel, Undo/Redo and History publication/recovery. Core admission and Persistence commit remain separate. | CONSISTENT | Engine-specific inverse/replay declarations and integrated proof remain open; G3 -04 remains open. |
| PERS-E6 | E6 owns AssetId/catalog/file bytes/variants/reference lifecycle; Persistence owns database transaction, document revision and durable document storage. | Persistence ↔ E6, coordinated with Core and CH | CONSISTENT | Cross-store stage/promote/compensate, commit-indeterminate reconciliation and crash recovery remain blocked/unverified. |
| PERS-E1/E2/E3/E4/E5/E7 | No direct engine-to-database edge. Engines provide versioned semantic payloads through a Core-admitted candidate. | Persistence consumes exact admitted candidate. | CONSISTENT — NO-DIRECT-EDGE RULE | Any direct engine database write is a bypass, not an intended integration. |
| PF-E1 | E1 owns canonical page-space geometry/placement; Page Flow owns page capacity, assignment and fragment orchestration. | Page Flow | CONSISTENT | Common coordinate frame/unit/precision and revision-bound stale-layout handling remain open. |
| PF-E2 | E2 owns shaping, text measurement and legal text breaks; Page Flow aggregates measurement/capacity. | Page Flow | CONSISTENT | Shared typed measurement protocol, units, async cancellation and cache invalidation remain open. |
| PF-E3 | E3 owns math/matrix semantics, bounds and atomicity constraints; Page Flow owns placement/aggregation. | Page Flow | CONSISTENT | Measurement/break adapter and atomicity rules remain open. |
| PF-E4 | E4 owns geometry meaning/bounds/constraints; Page Flow owns page capacity and derived fragment placement. | Page Flow | CONSISTENT | Common units and fragment policy remain open. |
| PF-E5 | E5 owns chemistry meaning/source and typed dimensions; E7 retains question semantics/order; Page Flow places/aggregates. | Page Flow | CONSISTENT | Unified measurement/break protocol and stale-result handling remain open. |
| PF-E6 | E6 owns AssetId/bytes/orientation/availability; Page Flow may consume intrinsic-dimension/resource metadata. | Page Flow via direct or mediated E6/E1/E7 route | CONDITIONAL / PROVISIONAL | Decide direct versus mediated resource hand-off; do not freeze an interface or guess dimensions for missing/corrupt assets. |
| PF-E7 | E7 owns semantic Question/Part/content identity/order; Page Flow owns visual fragmentation/continuation and fragment-to-semantic mapping. | Page Flow | CONSISTENT | Legal split/continuation policy and REQ-Q-005 remain unresolved/proposed. |
| OUT-E1 | E1 supplies canonical page geometry/placement; PDF & Print owns output page boxes, mapping and composition. | PDF & Print | CONSISTENT | Page units/boxes and independent semantic renderer remain open. |
| OUT-E2 | E2 supplies canonical text source/order/shaping/RTL/font requirements; PDF & Print owns page composition and font embedding. | PDF & Print | CONSISTENT | Final adapter, font licensing/embedding and selectable-text acceptance remain open. |
| OUT-E3 | E3 supplies canonical math/matrix semantics and renderer-neutral projection; PDF & Print owns output composition. | PDF & Print | CONSISTENT | Renderer-neutral projection and fidelity tolerance remain open. |
| OUT-E4 | E4 supplies typed vector geometry; PDF & Print owns output mapping/composition/print. | PDF & Print | CONSISTENT | Actual adapter and structural/visual proof remain open. |
| OUT-E5 | E5 supplies typed chemistry semantics/projection; PDF & Print owns page/output composition. | PDF & Print | CONSISTENT | Implementation, PDF/print tests and physical fidelity remain unverified. |
| OUT-E6 | E6 supplies resolved bytes/AssetId/integrity/orientation; PDF & Print owns embedding/composition and output lifecycle. | PDF & Print | CONSISTENT | Exact resolver and output proof remain open. |
| OUT-E7 | E7 supplies logical question/part order, marks, numbering and content membership; Page Flow supplies output page mapping; PDF & Print owns composition. | PDF & Print | CONSISTENT | Semantic graph/Page Flow integration and output proof remain open. |
| SYS-CORE-CH | CH owns operation context/orchestration; Core owns admission/receipt and canonical graph integrity. | CH ↔ Core | CONSISTENT | Exact receipt binding and operation-result association remain open. |
| SYS-CORE-PERS | Core owns admission/receipt; Persistence owns exact candidate commit/revision/CAS/recovery. | Core → Persistence; outcome reconciled back | CONSISTENT | Receipt verifier, CAS/transaction and indeterminate-commit recovery remain critical. |
| SYS-CH-PERS | CH owns logical operation and History publication; Persistence owns durable commit/outcome/revision. | CH ↔ Persistence | CONSISTENT | Durable commit / pending History publication / retry-idempotency evidence remains open. |
| SYS-CORE-PF | Core supplies accepted candidate and canonical Page identity/order; Page Flow returns derived layout/fragment references. | Core → Page Flow | CONSISTENT | Stable Page ID representation and exact revision binding remain open. |
| SYS-CH-PF | CH owns user operation lifecycle; Page Flow calculates proposed reflow and diagnostics. | CH ↔ Page Flow | CONSISTENT | Proposal payload and preview/commit/cancel/rollback boundary remain unverified. |
| SYS-PERS-PF | Persistence owns durable state/revision; Page Flow owns derived layout; Core defines canonical graph. | Persistence → Page Flow read context | CONSISTENT | Durable-versus-derived layout policy, revision binding and cache invalidation remain open. |
| SYS-PF-OUT | Page Flow owns page assignment/fragment/continuation projection; PDF & Print owns output composition. | Page Flow → PDF & Print | CONSISTENT | Exact accepted snapshot/page-box mapping and parity remain open. |
| SYS-PERS-OUT | Core defines accepted candidate; Persistence provides durable revision when snapshot is saved; PDF & Print selects/consumes the output snapshot. | Persistence/Core/PDF & Print, with CH for operation context | CONSISTENT | Saved-versus-unsaved snapshot selection policy and exact binding remain open. |
| SYS-PERS-E6 | E6 owns asset bytes/catalog/lifecycle; Persistence owns DB transaction/revision; CH coordinates compound mutation; Core admits references. | Persistence ↔ E6 | CONSISTENT | Cross-store atomicity/recovery remains open. |

### 21.2 Ownership versus interface/evidence status

The edge ledger contains numerous **PROVISIONAL**, **DOCUMENTED TARGET**, **UNVERIFIED** and **BLOCKED** labels. These do not automatically indicate ownerless responsibility or duplicate ownership. In the reviewed edge families:

- Most owner splits are explicit even where a concrete interface, typed adapter, inverse/replay declaration or production proof is missing.
- PF-E6 is the clearest conditional direct/mediated edge: the data owner is E6 and the consumer/coordinator is Page Flow, but the exact route is unresolved.
- PERS-E6 is a conditional cross-store edge with a settled ownership split (E6 files/catalog; Persistence DB/revision); transaction/recovery mechanics remain unproven.
- CH-E1…E7 have known semantic owners and a known coordinator; the missing engine declarations are contract/evidence obligations, not a transfer of domain meaning to CH.
- SYS-CH-PF, SYS-PERS-PF and SYS-PERS-OUT have named participants and known responsibility splits; their exact lifecycle/snapshot policies remain unresolved.

### 21.3 R3B findings

| Finding ID | Finding | Disposition |
|---|---|---|
| OWN-EDGE-01 | CORE-E1…E7 preserve engine semantic ownership and Core's sole admission authority. | PASS — no ownership overlap found. |
| OWN-EDGE-02 | CH-E1…E7 preserve engine-owned inverse/replay meaning and CH coordination. | PASS — owner split clear; declarations/proof remain open. |
| OWN-EDGE-03 | PERS-E6 and the no-direct-edge rule preserve Persistence storage authority without semantic ownership leakage. | PASS — no ownership transfer; cross-store protocol remains open. |
| OWN-EDGE-04 | PF-E1…E7 preserve E1 geometry, E2–E5 domain measurement, E6 asset identity, E7 semantics and Page Flow aggregation/fragmentation. | PASS with PF-E6 conditional route and PF-E7 legal split policy carried forward. |
| OWN-EDGE-05 | OUT-E1…E7 preserve engine semantic projections, E6 resource ownership, Page Flow layout and PDF & Print output ownership. | PASS — no source-of-truth or pagination ownership leakage found. |
| OWN-EDGE-06 | SYS-CORE-CH/PERS, SYS-CH-PERS, SYS-CORE-PF, SYS-CH-PF, SYS-PERS-PF, SYS-PF-OUT and SYS-PERS-OUT preserve distinct authority stages. | PASS — interface/snapshot decisions remain open but have named parties. |
| OWN-BR-01 | Backup/Restore archive format/package orchestration is described as owned by a “Shared Backup/Restore” actor but the final five-system owner map calls it a workflow spanning CH/Core/Persistence/E6; no explicit package-format owner decision was found. | OPEN — critical owner decision; blocks R3 closure. |
| OWN-DOC-01 | E7 §15.8 misattributes exam/question semantics to E5. | CONFIRMED documentation contradiction; correction is grounded in approved E5/E7 ownership records. |

### 21.4 R3B conclusion

The edge-by-edge audit confirms the architecture's main ownership boundaries are coherent. The open technical interfaces and proofs must not be mistaken for ownership changes. The only confirmed contradictory owner statement is the E5/E7 misattribution in E7 §15.8. The only critical potentially ownerless responsibility identified in this pass is the outer Backup/Restore package/archive authority. R3 cannot be closed until that narrow owner boundary is explicitly resolved or formally dispositioned as outside the Phase 2 execution scope with a named accountable owner and later gate.

**R3B result:** edge ownership review complete; R3 remains OPEN due OWN-BR-01. No ownership was changed and no contract/interface was frozen.

## 22. R3C — Approved-reference correction of E5/E7 misattribution (2026-12-02)

**Disposition: SUBROUND COMPLETE.** Following the full edge scan, the confirmed E7 §15.8 ownership misattribution was corrected in the controlling consolidated register using the already-approved ownership map. This is a documentation correction only; it does not change any owner or decision.

- **Corrected file:** `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`
- **Section:** §15.8, E5 Chemistry row.
- **Before:** “E5 owns exam/question semantics”.
- **After:** “E5 owns chemistry semantics; E7 owns exam/question semantics”.
- **Controlling basis:** parent §18.2 (E5 chemistry domain meaning; E7 Question/Part identity, hierarchy, order, continuity and grading semantics), parent §§8.0-K and 15.4/15.8, and the E7 owner-approved product requirements.
- **Commit:** `3602d0a81d071f332ccb9405bec161be280a0757`.
- **Verification requirement:** re-fetch the corrected row and compare against §18.2 before treating the documentation defect as closed.

**OWN-DOC-01 disposition:** CORRECTED BY APPROVED REFERENCE; no ownership transfer and no new approval required.

R3 remains OPEN solely because OWN-BR-01 (Backup/Restore archive/container format and package orchestration owner) is unresolved. No contract, API, schema or implementation was created.



## 23. R3D — Project-owner decision on Backup/Restore package and container ownership (2026-12-02)

**Disposition: COMPLETE — OWNER DECISION APPROVED; R3 HORIZONTAL OWNERSHIP AUDIT CLOSED.**

The project owner explicitly approved the proposed three-shared-system allocation. This resolves OWN-BR-01 without creating a sixth shared system, transferring asset ownership, or merging the participating authorities.

### 23.1 Approved ownership allocation

| Responsibility | Accountable owner | Boundary |
|---|---|---|
| Outer backup/restore container format, its technical version, physical archive serialization/assembly, extraction and package-level technical integrity | **Persistence** | Owns the technical container and package assembly only. It does not own document/engine semantics, Core admission, command meaning, or AssetId/asset lifecycle. |
| Backup/restore operation lifecycle, initiation, coordination, sequencing and operation status/history | **Command & History** | Coordinates the workflow. It does not own the archive format, package assembly, durable document commit or semantic admission. |
| Reconstructed document candidate validation and final admission/rejection, including document graph/reference closure | **Document Core** | Sole final admission authority. It does not own the outer archive format or durable storage mechanism. |
| Asset-specific manifest content, AssetId identity, asset metadata/bytes/variants/integrity/references and asset lifecycle | **E6 — unchanged existing owner** | Supplies and validates the asset-domain contribution. This decision does not move E6's asset authority to Persistence. |

### 23.2 Manifest and package boundary — mandatory distinction

The approved allocation distinguishes:
- **Outer container/envelope format and package assembly:** Persistence.
- **Asset-domain manifest entries and their meaning:** E6.
- **Canonical document meaning, identity and reference-graph admission:** Document Core.
- **Operation sequencing and lifecycle:** Command & History.

The E6 accepted contract's versioned asset manifest, managed original bytes, asset metadata and integrity requirements remain intact. This decision does not reassign E6's asset manifest semantics or lifecycle. The exact future representation and interface between the outer package envelope and owner-specific manifest contributions remain a later contract/design obligation; no schema, API, manifest format, interface or contract is created or frozen in this audit round.

### 23.3 Backup/Restore workflow boundary

Backup/Restore remains a cross-owner workflow, not a sixth shared system:
1. Command & History coordinates the requested operation and its lifecycle.
2. Persistence assembles or reads the technical outer container and handles durable package storage/technical recovery.
3. E6 contributes and validates asset-domain records and bytes while retaining AssetId and lifecycle authority.
4. Document Core validates and admits the reconstructed canonical document candidate before it can become accepted state.
5. Persistence commits only the exact Core-admitted candidate; Command & History reconciles the operation outcome and its history/publication obligations.

This is an authority allocation, not a frozen call graph, transaction protocol, or implementation sequence. Consistent snapshot acquisition, staging/promotion, cross-store compensation, crash/indeterminate recovery and restore atomicity remain technical obligations for later authorized specification and proof.

### 23.4 Findings and controls

| Finding ID | Final disposition | Evidence / follow-up |
|---|---|---|
| OWN-BR-01 | **RESOLVED BY EXPLICIT PROJECT-OWNER DECISION** | Persistence owns the outer technical container and package assembly; Command & History owns workflow coordination; Document Core owns candidate admission; E6 retains asset-domain manifest/metadata/bytes/lifecycle. |
| OWN-DOC-01 | **CORRECTED BY APPROVED REFERENCE** | E5 owns chemistry semantics; E7 owns exam/question semantics; correction recorded in R3C. |
| OWN-PF-01 | **NO ACTIVE CONFLICT** | Historical Page Flow identity prompt remains superseded by controlling Core/Page Flow ownership decisions. |
| OWN-PF-E6 | **OWNER SPLIT CLEAR; INTERFACE CONDITIONAL** | E6 remains resource owner; exact Page Flow hand-off remains for R4/R5, not an ownership gap. |
| E6 manifest boundary | **OWNER SPLIT CLARIFIED; INTERFACE OPEN** | Preserve E6's accepted asset manifest semantics; distinguish them from Persistence's outer container envelope. Resolve exact technical representation only in a separately authorized later contract/design phase. |

### 23.5 R3 final conclusion

- All twelve owner domains have an identified accountable owner for the reviewed horizontal responsibilities.
- No unapproved ownership overlap or ownerless critical Backup/Restore package responsibility remains in R3 scope.
- Persistence does not acquire semantic authority or E6 asset identity/lifecycle.
- Command & History remains the workflow coordinator, not package-format owner.
- Document Core remains the sole final admission authority.
- E6's accepted asset contract remains preserved.
- No API, schema, interface, contract, OER, code, test, CI, build, migration, production change or technical acceptance was created or authorized.

**R3 result: COMPLETE — PASS WITH DOCUMENTED INTERFACE / EVIDENCE CARRY-FORWARDS.** R4 may now begin with edge-by-edge dependency direction, cycle detection and cross-boundary prerequisites. R3 closure is an ownership-audit result only; it does not close any system technically or authorize implementation.


## 24. R4A — Primary dependency direction and apparent-cycle adjudication (2026-12-02)

**Disposition: SUBROUND COMPLETE; R4 CROSS-BOUNDARY AUDIT REMAINS IN PROGRESS.** This pass used the controlling dependency map in the parent register §18.3, the integrated reconciliation §§12.2–12.5 and §13.2, and the specialist edge ledger §§3–5 plus the approved Backup/Restore owner decision in §23/R3D. It is a conceptual architecture audit, not production call-graph verification.

### 24.1 Primary cross-system dependency matrix

| Edge / workflow | Direction and data crossing | Authority split | Dependency / disposition |
|---|---|---|---|
| Engine mutation intent → Command & History | E1–E7 submit domain-owned intent and validation contribution to Command & History | Each engine owns its semantic meaning and inverse/replay rules; Command & History owns logical operation coordination | Direction is consistent. Engine declarations and integrated proof remain open. |
| Command & History → Document Core | Command & History hands off operation context and immutable candidate for whole-document admission | Command & History coordinates; Core alone accepts/rejects the candidate | Core admission is a mandatory gate; no CH or engine bypass. Exact candidate/receipt binding remains open. |
| Document Core → Persistence | Core-admitted exact candidate and admission evidence are presented for durable commit | Core owns admission; Persistence owns durable commit, revision/CAS and storage recovery | Mandatory order. Persistence cannot substitute a different candidate or infer admission. Production proof remains open. |
| Persistence → Command & History | Durable commit outcome/revision and publication obligation return to Command & History | Persistence owns durable outcome; Command & History owns History publication/recovery | This is an outcome/acknowledgement edge, not a reverse authority transfer. Durable delivery and restart recovery proof remain open. |
| E6 ↔ Command & History ↔ Persistence, with Core admission | Asset staging/retention and asset references participate in compound operations; durable asset state is reconciled with document state | E6 owns AssetId/bytes/asset lifecycle; CH coordinates compound operation; Persistence owns durable document/storage transactions; Core admits document references | Cross-store atomicity, staging/promotion/compensation and crash recovery remain open. The multi-party coordination does not merge ownership. |
| Backup/Restore | CH coordinates operation → Persistence reads/assembles outer container → E6 contributes/validates asset-domain content → owner engines validate domain payloads → Core admits candidate → Persistence commits exact admitted candidate → CH reconciles outcome | R3D ownership allocation applies; no owner gains another party's authority | Direction is coherent. Snapshot consistency, staged restore, cross-store recovery and indeterminate outcomes remain technical obligations. |
| Core-accepted snapshot + E1/E2/E7 and conditional E3/E4/E5/E6 inputs → Page Flow | Canonical accepted source and owner-supplied measurements/resources flow into derived layout | Core owns canonical state; engines own semantics; Page Flow owns derived pagination/fragmentation | No direct Persistence-to-Page-Flow authority edge is inferred. PF-E6 and some adapters remain conditional/provisional. |
| Page Flow → PDF & Print; engine projections/E6 resources → PDF & Print | Derived layout, semantic projections and resolved resources converge on output composition | Page Flow owns layout; E1–E7 own semantic projections; E6 owns resources; PDF & Print owns output | Inputs must bind to one stable Core-accepted snapshot. Matching projection contracts and output proof remain open. |
| Persistence → PDF & Print | Optional durable revision association when selected snapshot is already saved | Persistence attests durable revision; PDF & Print owns output snapshot consumption | Not a universal prerequisite for output from a stable Core-accepted unsaved candidate. |

### 24.2 Apparent cycles versus actual dependency cycles

The reviewed conceptual graph contains **no confirmed architectural dependency cycle**. The following bidirectional or returning relationships are not cycles of ownership or authority:

1. **Persistence → Command & History after commit:** this is a durable outcome/publication acknowledgement. Command & History does not become the storage owner, and Persistence does not become the History owner.
2. **E6 / Command & History / Persistence / Core asset path:** this is coordinated multi-owner consistency across asset bytes, document references, operation lifecycle and durable storage. It is not permission for any party to bypass Core admission or absorb another party's domain.
3. **Page Flow → Core when a user accepts a canonical change:** derived reflow remains non-canonical. Only an explicit user-accepted change becomes a new candidate and re-enters the ordinary Command & History → Core admission path. Automatic reflow does not feed itself back as a canonical mutation.
4. **Platform output result → PDF & Print lifecycle:** the platform returns dispatch/capability outcomes; it does not acquire PDF composition or document-state authority.

These distinctions must remain explicit in later interface and sequence specifications. A bidirectional relationship in an edge table must not be interpreted as unrestricted mutual writes or a circular dependency.

### 24.3 Dependency invariants confirmed in this pass

- No E1–E7 engine has a direct canonical write path to Persistence; the Core-admitted candidate boundary remains mandatory.
- No Command & History path can bypass Document Core admission.
- No Persistence commit may precede or replace Core admission.
- No History publication/cursor advancement may be treated as the durable document commit itself.
- No asset reference becomes accepted merely because E6 has staged bytes; Core must admit the document reference graph.
- No Page Flow derived result becomes canonical without explicit user acceptance and Core admission.
- No PDF & Print operation may mix projections/resources from different snapshots or infer source semantics from viewport pixels.
- Backup/Restore is a workflow across existing owners, not an additional system.

### 24.4 R4A findings

| Finding ID | Finding | Disposition | Carry-forward |
|---|---|---|---|
| XBD-DIR-01 | Canonical mutation/admission/commit direction | CONSISTENT AT ARCHITECTURAL LEVEL | Exact receipt, immutable-candidate binding, CAS and commit-indeterminate proof remain open. |
| XBD-DIR-02 | Persistence outcome → Command & History publication | CONSISTENT; NOT A CYCLE | Delivery identity, durable publication and restart reconciliation evidence remain open. |
| XBD-DIR-03 | E6 cross-store asset path | OWNER SPLIT CLEAR; RECOVERY EDGE OPEN | Stage/promote/compensate, reference integrity and crash recovery remain open. |
| XBD-DIR-04 | Backup/Restore path after R3D | OWNER SPLIT RESOLVED; TECHNICAL SEQUENCE OPEN | Snapshot consistency, package/member validation, staged promotion, Core admission and exact Persistence commit remain to be specified/proven later. |
| XBD-DIR-05 | Page Flow derived input/output direction | CONSISTENT; CONDITIONAL EDGES RETAINED | PF-E6 route, typed measurements, revision binding and user-accepted canonical re-entry remain open. |
| XBD-DIR-06 | PDF & Print convergence and optional Persistence revision | CONSISTENT | Stable snapshot binding, matching projections/resources, renderer and output acceptance evidence remain open. |
| XBD-CYCLE-01 | Circular dependency search over the approved conceptual authority graph | NO CONFIRMED CYCLE | Continue detailed edge-by-edge review; this is not production call-graph proof. |

### 24.5 R4A conclusion and next scope

R4A establishes that the approved high-level authority/dependency graph is directionally coherent. The apparent returns in the mutation, asset and restore workflows are outcome/reconciliation or explicitly re-admitted new-candidate paths, not authority cycles. No dependency owner was changed and no edge was promoted to production-verified status.

**R4A result: COMPLETE — PASS AT CONCEPTUAL DIRECTION SCOPE.** R4 remains OPEN. Next: R4B — item-level review of all shared-system ↔ engine edges (CORE-E1…E7, CH-E1…E7, PERS-E6, PF-E1…E7 and OUT-E1…E7), including prerequisites, conditionality, consumers, unresolved interface ownership and any edge that could create a cycle or bypass.


## 25. R4B — Item-level shared-system ↔ engine edge adjudication (2026-12-02)

**Disposition: SUBROUND COMPLETE; R4 remains IN PROGRESS pending the final cross-source supersession and completeness check.** This pass inspected the complete specialist edge families CORE-E1…E7, CH-E1…E7, PERS-E6, PF-E1…E7 and OUT-E1…E7 in the Shared-System ↔ Engine Integration Edge Ledger §§3.1–3.5, together with its system spine §4, invariants §5, and the controlling integrated dependency adjudication in the Five Shared Systems Architecture Reconciliation §12.2–12.5. R3B's ownership matrix was used as the existing ownership baseline, not treated as a substitute for this direction audit.

### 25.1 Edge-family adjudication

| Edge family | Owner → consumer / coordinator direction | Dependency and authority result | Open edge details retained |
|---|---|---|---|
| CORE-E1…CORE-E7 | Each engine supplies its typed domain contribution and validation to Document Core; CORE-E6 is conditional and exchanges reference/availability information with E6. | **CONSISTENT.** Engines retain semantic validation; Core owns document-wide graph/reference checks and sole final admission. No engine becomes a second Core or storage authority. | Typed payload envelopes, validator declarations, applicability evidence, candidate/receipt binding and executable integrated proof. |
| CH-E1…CH-E7 | Each engine supplies its operation intent and domain inverse/replay meaning to Command & History; CH coordinates grouping, lifecycle and History publication. CH-E6 is a conditional asset side-effect coordination edge. | **CONSISTENT.** CH is the logical coordinator, not the owner of engine semantics. No reverse transfer of inverse/replay meaning to CH. | Engine inverse/replay declarations remain 0/7 in the latest recorded G3 review; compound E6 compensation remains blocked; Command & History remains PHASE HOLD. |
| PERS-E6 | E6 asset catalog/metadata/bytes ↔ Persistence durable document database/revision boundary, coordinated with Core and Command & History. | **CONSISTENT.** E6 owns AssetId and asset lifecycle; Persistence owns document/storage transaction and revision; Core admits references; CH coordinates compound operation. No direct engine-to-database edge exists for E1–E5/E7. | Stage/promote/compensate, manifest reconciliation, commit-indeterminate recovery, orphan/reference protection and crash consistency. |
| PF-E1 | E1 canonical page geometry/constraints ↔ Page Flow derived assignment/fragmentation. | **CONSISTENT.** E1 retains page-space meaning; Page Flow derives layout. | Coordinate frame, units, precision, revision binding and stale-result rejection. |
| PF-E2 | E2 text shaping/measurement/legal breaks → Page Flow. | **CONSISTENT.** E2 retains text/shaping semantics; Page Flow aggregates measurement. | Typed measurement units/protocol, async cancellation and cache invalidation. |
| PF-E3 | Conditional math/matrix bounds and atomicity constraints from E3 → Page Flow. | **CONSISTENT; CONDITIONAL.** E3 retains math/matrix meaning; Page Flow only consumes required extent/break constraints. | Exact adapter, atomicity and overflow policy. |
| PF-E4 | Conditional geometry bounds/anchors/constraints from E4 ↔ Page Flow. | **CONSISTENT; CONDITIONAL.** E4 retains construction/constraint meaning; Page Flow owns placement/fragment orchestration. | Units, label/attachment behavior and legal fragment policy. |
| PF-E5 | Conditional chemistry object dimensions/boundaries from E5 → Page Flow; E7 retains question order. | **CONSISTENT; CONDITIONAL.** E5 retains chemistry meaning; E7 retains question semantics; Page Flow only places/aggregates. | Measurement/break protocol, stale results and oversized-content diagnostics. |
| PF-E6 | Conditional asset intrinsic-dimension/orientation/availability data from E6 to Page Flow, potentially mediated by E1/E7. | **OWNER SPLIT CONSISTENT; ROUTE UNRESOLVED / PROVISIONAL.** E6 owns resource metadata/bytes; E7 owns question relation; E1 owns placement; Page Flow consumes only required layout input. | Direct versus mediated hand-off; missing/corrupt behavior; no interface freeze or guessed dimensions. |
| PF-E7 | E7 semantic question/part order and legal-flow constraints → Page Flow; Page Flow maps derived fragments back to stable E7 identities. | **CONSISTENT.** E7 owns Question/Part identity/order; Page Flow owns visual fragmentation and continuation projection. | REQ-Q-005 remains PROPOSED; split/continuation, minimum fragment and manual-break policy. |
| OUT-E1…OUT-E7 | E1–E7 provide owner-specific semantic/geometry projections and E6 conditionally supplies managed resources; Page Flow supplies the matching derived layout; all converge on PDF & Print. | **CONSISTENT.** PDF & Print owns output composition/artifact/print hand-off, not source semantics, asset identity, pagination or admission. | Renderer-neutral adapters, fonts/resources, page mapping, fidelity thresholds and independent artifact/physical-print evidence. |

### 25.2 Cross-family dependency order and bypass checks

1. **Canonical content:** E1–E7 domain contributions → Command & History operation coordination where a user mutation is intended → Document Core candidate admission → Persistence exact-candidate durable commit.
2. **Asset-affecting mutation:** E6 stages/retains asset resources under E6 authority; Command & History coordinates the compound logical operation; Core admits the document reference graph; Persistence and E6 reconcile their respective durable stores. No stage alone authorizes a canonical reference.
3. **Pagination:** Core-accepted canonical source plus E7/E2/E1 principal inputs and conditional E3/E4/E5/E6 inputs → Page Flow derived layout. Only an explicit user-accepted canonical change re-enters the mutation/admission path.
4. **Output:** one stable Core-accepted candidate/snapshot + matching Page Flow result + E1–E7 semantic projections + E6 resources → PDF & Print → platform adapter. Persistence revision is associated when the selected snapshot is already saved; it is not a universal prerequisite.
5. **Restore:** Persistence outer container decode/read + E6 asset-domain validation + E1–E7 semantic reconstruction/validation → Document Core admission → Persistence exact-candidate commit → Command & History operation outcome/publication reconciliation.

**No-bypass findings:** no approved edge permits engines to write directly to Persistence, CH to bypass Core, Page Flow to mutate canonical content through automatic reflow, PDF & Print to infer source semantics from viewport pixels, or E6 to publish document references without Core admission.

### 25.3 Edge status and evidence separation

The reviewed ledger mixes approved principles, approved specifications, documented targets, provisional edges and unverified implementation behavior. These statuses are not interchangeable:
- Owner direction may be settled while a typed adapter or interface remains provisional.
- A documented target is not a production call path.
- A conditional edge is not a universal dependency.
- Authored requirements or tests are not executed integration proof.
- A named owner and consumer do not imply that the edge is ready for implementation or contract freeze.

No edge was promoted to production-verified status in R4B.

### 25.4 R4B findings

| Finding ID | Finding | Disposition | Follow-up |
|---|---|---|---|
| XBD-EDGE-01 | CORE-E1…E7 authority and data direction | CONSISTENT | Carry typed payload, validator and admission proof gaps to R5. |
| XBD-EDGE-02 | CH-E1…E7 intent and inverse/replay direction | CONSISTENT; EVIDENCE BLOCKED | Carry 0/7 engine declarations, CH PHASE HOLD and G3 blockers to R5. |
| XBD-EDGE-03 | PERS-E6 cross-store direction | OWNER SPLIT CONSISTENT; RECOVERY OPEN | Carry cross-store atomicity/recovery and manifest-boundary interface to R5. |
| XBD-EDGE-04 | PF-E1…E7 input/derived-output direction | CONSISTENT; PF-E3/E4/E5/E6 CONDITIONAL AS APPLICABLE | Carry PF-E6 direct/mediated route and PF-E7 split policy to R5. |
| XBD-EDGE-05 | OUT-E1…E7 projection/resource direction | CONSISTENT | Carry renderer, snapshot, resource and independent output evidence to R5. |
| XBD-EDGE-06 | Direct-write/admission/reflow/output bypass scan | NO APPROVED BYPASS IDENTIFIED | Preserve no-bypass invariants; production route proof remains a later L3 obligation. |

### 25.5 R4B conclusion and next scope

The full specialist edge families have named semantic owners, consumers/coordinators and known prerequisite classes. The unresolved items are specific interface, conditionality, sequencing or evidence obligations; this pass found no new ownerless critical edge or authority cycle. Historical/legacy wording in the specialist ledger still needs a final controlling-source reconciliation before R4 can close.

**R4B result: COMPLETE — PASS WITH NAMED CONDITIONAL / INTERFACE / EVIDENCE CARRY-FORWARDS.** Next: R4C — reconcile stale or superseded edge statements against the controlling owner-approved dependency map, confirm no material edge is omitted, and issue the R4 closure disposition if all edge families remain accounted for.


## 26. R4C — Historical edge supersession, source consistency and R4 closure (2026-12-02)

**Disposition: COMPLETE — R4 CROSS-SYSTEM / CROSS-ENGINE EDGE AUDIT CLOSED WITH NAMED CARRY-FORWARDS.** This pass reconciled the older detailed Shared-System ↔ Engine Integration Edge Ledger §§2–5 against the controlling Five Shared Systems Architecture Reconciliation §12.2–12.5, the consolidated parent register §§18.2–18.6 and the project-owner-approved Backup/Restore allocation in R3D. Historical records are preserved; only their current controlling interpretation is corrected.

### 26.1 Supersession and interpretation crosswalk

| Historical / older edge statement | Current controlling interpretation | Authority / evidence |
|---|---|---|
| PDF & Print universally consumes a known accepted DocumentRevision (edge ledger §2.6 and related older rows) | PDF & Print consumes one stable Core-accepted candidate/snapshot. A durable Persistence revision is associated when that selected snapshot is already saved; it is not a universal prerequisite. | Reconciliation §12.2, §12.4.1 and §12.4.7; parent §18.3 |
| SYS-PERS-PF describes Persistence → Page Flow as the accepted-state read path | Page Flow consumes the Core-authorized accepted snapshot. Do not infer a direct Persistence → Page Flow data/authority edge; a saved revision may identify the snapshot but does not transfer canonical authority. | Reconciliation §12.2 accepted snapshot → Page Flow; parent §18.3; Core/Page Flow ownership map |
| SYS-CORE-PF describes layout/result references returning to Core | Page Flow returns a derived projection to consumers. It reaches Core admission again only if an explicit user-accepted change creates a new canonical candidate through the normal mutation path. | Reconciliation §12.4.2; parent §18.3 |
| SYS-CH-PF appears as an unconditional direct bidirectional interface | Command & History coordinates explicit user-committed page operations; Page Flow preview/reflow remains derived/transient. A direct protocol is not approved or production-verified. | Reconciliation §12.4.3; PF/CH owner boundaries |
| PF-E1 bidirectional label could imply Page Flow writes canonical page geometry | E1 owns canonical page-space geometry/placement; Page Flow owns derived assignment/fragmentation and cannot rewrite E1 semantics. | Reconciliation §12.4.6; parent §18.2 |
| PF-E3/PF-E4/PF-E5 may be read as universal direct edges | Their extent/constraint inputs are conditional on hosted content affecting pagination; E3/E4/E5 retain domain meaning. | Reconciliation §12.4.5 |
| PF-E6 may be read as a settled direct resource edge | Conditional/provisional. E6 owns asset metadata/bytes; E7 owns question relation; E1 owns placement. Direct versus mediated resource hand-off remains unresolved. | Reconciliation §12.4.4; PF-E6 edge record |
| PF-E7 fragmentation could imply Page Flow owns semantic question identity | E7 owns Question/Part identity/order/continuity; Page Flow owns visual fragmentation and maps fragments back to E7 identities. | Parent §18.2; edge ledger PF-E7; E7 approved scope |
| Engine-to-Persistence rows could imply direct engine database writes | E1–E7 payloads reach Persistence only through the Core-admitted candidate; direct engine database writes are a bypass, not an intended edge. | Reconciliation §12.4.8; parent §§18.2–18.3 |
| Transaction Consistency could imply Command & History owns every mechanism | Command & History coordinates the operation; Core, Persistence and E6 retain admission, storage and asset authorities respectively. | Reconciliation §12.4.9; parent §§18.2–18.5 |
| “Shared Backup/Restore” could be treated as a separate owner/system | Backup/Restore is a workflow across existing owners. R3D assigns the outer container/package assembly to Persistence, operation coordination to Command & History, candidate admission to Core, and asset-domain manifest/lifecycle to E6. | Owner-approved plan §23; parent §§9.4, 18.2 and 18.5 |

### 26.2 Completeness and cycle review

- All five shared-system ↔ engine families in the specialist ledger were covered: CORE-E1…E7, CH-E1…E7, PERS-E6, PF-E1…E7 and OUT-E1…E7.
- All shared-system spine edges were reviewed: SYS-CORE-CH, SYS-CORE-PERS, SYS-CH-PERS, SYS-CORE-PF, SYS-CH-PF, SYS-PERS-PF, SYS-PF-OUT, SYS-PERS-OUT and SYS-PERS-E6.
- Backup/Restore is separately accounted for after R3D; it is not omitted merely because it is a workflow rather than a new system.
- Every reviewed edge has a named owner and consumer/coordinator, or is explicitly conditional/provisional with the responsible owners named.
- No direct engine-to-Persistence write edge, CH-to-Core bypass, automatic Page Flow canonical write, PDF-to-source mutation, or E6-to-document-reference bypass is an approved path.
- No confirmed cycle exists in the approved conceptual authority/dependency graph. This is not a claim of production call-graph acyclicity; runtime verification remains outside this audit.

### 26.3 R4 final disposition

| R4 success check | Result |
|---|---|
| Every known integration point reviewed at architectural edge level | PASS |
| Owner and consumer/coordinator identified | PASS; conditional edges remain explicitly qualified |
| Dependency direction and predecessor/successor gates identified | PASS at conceptual architecture level |
| Historical contradictions reconciled to controlling sources | PASS; historical text preserved with supersession crosswalk |
| Circular authority/dependency path identified | None confirmed |
| Critical ownerless dependency remains | None identified |
| Unresolved interfaces and proof obligations retained with named owners | PASS |
| Production call paths or implementation readiness claimed | NO |

**R4 result: COMPLETE — PASS WITH NAMED INTERFACE / EVIDENCE CARRY-FORWARDS.** This closes the architecture-level edge inventory and direction audit only. R5 now begins: gaps, conflicts, omissions, level leakage and deferred L3 proof obligations. No technical implementation, contract freeze, OER, test, CI, build or production acceptance is authorized.


## 27. R5A — Cross-owner gap, omission and deferred-obligation baseline (2026-12-02)

**Disposition: SUBROUND COMPLETE; R5 REMAINS IN PROGRESS.** This pass consolidated the unresolved obligations and status distinctions in the controlling parent register §§18.1–18.6, the seven-engine status/approval rules §§54.1–54.3, the three-level allocation matrix §19.2 of this plan, R4A–R4C findings, and the specialist owner records referenced by those sources. This is a gap classification pass; it does not convert gaps into new requirements or authorize their implementation.

### 27.1 Cross-owner gap and omission register

| Gap ID | Owner / affected parties | Level / taxonomy | Gap or deferred obligation | Current status | Dependency / impact | Required later disposition |
|---|---|---|---|---|---|---|
| GAP-DC-01 | Document Core; E1–E7; Project Owner | Shared-System L1/L2/L3 | Core technical foundation and complete candidate admission/graph workflows are not technically closed. | L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE; C-L2-A…E OPEN; OER-DC-01…13 PREPARED, NOT ISSUED. | Blocks integrated canonical mutation path and Command & History transition. | Preserve Core closure gate and owner evidence/acceptance requirements; no bypass. |
| GAP-CH-01 | Command & History; E1–E7; Core; Persistence; E6 | Shared-System L1/L2/L3 | Production operation lifecycle, History, Undo/Redo, durable publication/recovery and engine inverse/replay declarations remain unproven. | PHASE HOLD; IG-01…IG-08 OPEN; latest recorded engine declaration count 0/7; G3 blockers remain. | Core technical closure and separate owner authorization are prerequisites; compound E6 operations depend on cross-store recovery. | Preserve hold; collect engine-owned declarations and later authorized execution evidence. |
| GAP-PER-01 | Persistence; Core; Command & History; E6 | Shared-System L1/L2/L3 | Exact candidate binding, CAS/transactions, commit reconciliation, backup/restore and storage recovery production conformance remain unestablished. | Production conformance NOT ESTABLISHED; P-01…P-09 and S-01…S-08 carry-forward obligations remain. | Depends on Core admission evidence; CH coordinates lifecycle; E6 retains asset-side authority. | Preserve Persistence's storage/container ownership and later proof obligations; do not infer technical completion from audit closure. |
| GAP-PF-01 | Page Flow; Core; E1–E7; E6; PDF & Print | Shared-System L1/L2/L3 | Complete derived pagination, fragmentation, continuation, reflow, integration and measurable acceptance remain open. | L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; PF-CF-01…09 OPEN; PF-E6 conditional/provisional. | Requires stable Core-accepted source and owner-specific inputs; PDF & Print consumes matching layout. | Resolve typed measurement/fragment interfaces and acceptance evidence under Page Flow ownership. |
| GAP-OUT-01 | PDF & Print; Core; Page Flow; E1–E7; E6; platform adapters | Shared-System L1/L2/L3 | Stable snapshot binding, semantic projection/rendering, resource/artifact lifecycle, renderer fidelity and platform/physical-print acceptance remain open. | L1 PARTIAL; L2 NOT MET; L3 NOT ASSESSABLE; NOT READY / NOT ACCEPTED. | Requires matching Core snapshot, Page Flow layout, engine projections and E6 resources. | Preserve PDF & Print output ownership and separate artifact, platform-dispatch and physical-print evidence. |
| GAP-MD-01 | Seven engines; project-wide roadmap | Engine Functional Maturity — Method D | Final cross-document consistency ratification of Method D remains a project-level carry-forward despite owner acceptance for E1–E7. | Framework accepted for all seven engines; formal consistency ratification remains pending. | Needed to ensure one coherent engine-level mapping without changing the shared-system taxonomy or phase schedule. | Complete consistency review against roadmap, parent register and Phase 2 closure criteria; do not ask owners to re-approve accepted level names. |
| GAP-E7-01 | E7 + Page Flow | Engine Method D; L2 capability detail | Legal question split/continuation policy and REQ-Q-005 remain proposed/open. | PROPOSED / OPEN. | Affects semantic identity continuity and derived fragment mapping; must not be solved by Page Flow taking E7 semantics. | Resolve under E7 semantic ownership with Page Flow as derived-layout consumer. |
| GAP-E6-MAN-01 | Persistence + E6; Core/CH as workflow parties | Cross-system L2 interface; L3 recovery proof | Exact representation between Persistence's outer package envelope and E6's asset-domain manifest contribution is not specified. | Owner split approved in R3D; interface representation remains OPEN and unfrozen. | Required for complete portable backup/restore and cross-store consistency; not an ownership gap. | Later authorized interface/contract definition preserving E6 manifest semantics and Persistence container ownership. |
| GAP-PF-E6-01 | E6 + Page Flow; E1/E7 as possible mediators | Cross-system L2 interface; L3 behavior proof | Direct versus mediated asset-dimension/availability hand-off remains unresolved. | CONDITIONAL / PROVISIONAL. | Incorrect direct edge could create coupling or guessed layout for missing/corrupt assets. | Owner review and explicit missing/corrupt behavior before any interface freeze. |
| GAP-RET-01 | Project Owner; Persistence/E6 advise | Project-level policy / later implementation gate | Whole-document retention/purge policy remains undefined. E6's 30-day asset trash policy does not define whole-document retention. | UNDEFINED — explicit Project Owner decision required. | Must be resolved before document-level retention/purge implementation; do not infer from asset lifecycle. | Separate owner decision; Persistence/E6 provide scoped advice only. |
| GAP-L3-EVID-01 | All five shared systems and E1–E7, each within own domain | L3 in each applicable taxonomy | Production proof, execution, CI/device/output/acceptance evidence must not be treated as complete merely because requirements or test plans are documented. | Evidence states remain distinct; multiple L3 scopes are NOT MET / NOT ASSESSABLE / UNVERIFIED. | Prevents false closure and premature implementation/production claims. | Maintain evidence-state matrix and owner-specific gates; no promotion without actual evidence. |

### 27.2 Omission and ownerless-dependency check

- The five shared systems and seven engines are all represented in the current owner matrix and level allocation baseline.
- The R3D decision resolves the previously critical Backup/Restore package/container ownership gap (OWN-BR-01); Persistence, Command & History and Document Core now have explicit boundaries, while E6 retains asset ownership.
- The remaining cross-boundary uncertainties identified in R4 are assigned to named owners (for example PF-E6 to E6/Page Flow with E1/E7 as possible mediators; package-manifest interface to Persistence/E6).
- The whole-document retention/purge policy is deliberately owner-reserved to the Project Owner, not ownerless.
- No sixth shared system, eighth engine or unassigned critical dependency is justified by the reviewed records.

**R5A result:** no new ownerless critical dependency or omitted owner domain found. The gaps above are named, scoped and traceable; their open status is preserved.

### 27.3 Next scope

R5B will inspect level leakage and evidence-state classification: distinguish engine Method D from shared-system engineering readiness and legacy checkpoints; verify that no L1/L2 prerequisite is incorrectly deferred to L3; and ensure L3 proof obligations are never marked complete by specification text, authored tests or audit closure alone.


## 28. R5B — Level leakage and taxonomy separation adjudication (2026-12-02)

**Disposition: SUBROUND COMPLETE; R5 REMAINS IN PROGRESS pending L3 evidence and final severity classification.** This pass reconciled the controlling taxonomy findings in R2D–R2F and the parent register's owner-approved Method D and phase mapping against the current status of all twelve owner domains.

### 28.1 Three taxonomies — no silent equivalence

| Taxonomy | Applies to | Meaning | Controlling rule |
|---|---|---|---|
| Engine Functional Maturity — Method D | E1–E7 | L1 Foundation & Architecture; L2 Complete Current Capabilities; L3 Engineering Maturity & Future Readiness | Common accepted framework for all seven engines. Formal cross-document consistency ratification remains a final carry-forward. |
| Shared-System Engineering Readiness | Document Core, Command & History, Persistence, Page Flow, PDF & Print | L1 architectural foundation/authority; L2 complete functional and integration specification/feasibility; L3 production acceptance and operational maturity | Remains a separate taxonomy. Do not map an engine capability tier to a shared-system readiness gate merely because the label is the same. |
| Legacy Checkpoint L1/L2 | Project implementation schedule | Phase 2 Legacy Architectural Impact Review and Phase 3 Functional Implementation / Legacy Parity / Teacher Workflow Acceptance checkpoints | Separate roadmap checkpoints; excluded from both L1/L2/L3 allocation matrices. |

**Adjudication:** the taxonomy collision is resolved by domain qualification, not by changing any accepted level or merging all three taxonomies into one undifferentiated scale. Legacy Checkpoint L1/L2 remains separately labelled.

### 28.2 Level placement and leakage checks

| Owner group | Correct level interpretation | Leakage check | Result |
|---|---|---|---|
| E1 — Page & Canvas | Method D L1 minimum integrated page/canvas foundation; L2 complete foundational canvas/selection/transform/gesture/accessibility/rendering capabilities; L3 advanced tools, scale and advanced interaction maturity. | Phase 2 minimum real E1 implementation is a phase-deliverable exception, not a change to the functional meaning of L1/L2/L3. | NO MISPLACEMENT ESTABLISHED. Preserve READY specification baseline; production proof remains separate. |
| E2 — Text | Method D L1 canonical text/RTL/IME/shaping/layout foundation; L2 complete current text editing/formatting/structure workflows; L3 robustness, compatibility, scale and maturity. | Do not defer required current text workflows to L3 merely because their implementation/evidence is later. | NO MISPLACEMENT ESTABLISHED. Preserve READY specification baseline. |
| E3 — Mathematics & Matrix | Method D L1 typed math/matrix architecture and core editor foundation; L2 complete current symbolic/matrix capabilities; L3 numerical/solver determinism, performance, compatibility and engineering maturity. | Technology/library selection and production proof remain separate gates; they do not justify moving current math/matrix capabilities out of L2. | NO MISPLACEMENT ESTABLISHED. Preserve READY baseline and deferred technology evaluation. |
| E4 — Geometry | Method D L1 construction/constraint foundation and architecture; L2 complete current geometry authoring, transformation and solution workflows; L3 robustness, performance, precision and compatibility maturity. | Solver/evidence details do not replace the complete current geometry capability scope. | NO MISPLACEMENT ESTABLISHED. Preserve READY baseline. |
| E5 — Chemistry | Method D L1 integrated chemistry foundation; L2 complete approved current chemistry authoring/validation workflows; L3 engineering maturity and separately governed extensions. | Approved L2 chemistry functionality must not be displaced into L3; L3-A candidates remain separately governed. | NO MISPLACEMENT ESTABLISHED. Preserve accepted §8.0-K allocation. |
| E6 — Assets | Method D L1 integrated safe asset foundation; L2 complete approved release-one teacher-facing asset workflows and required portability; L3 hardening, scale and separately governed extensions. | Required backup/restore portability and release-one asset behavior remain in L2; production proof is a later evidence gate, not a reason to demote capability. | NO MISPLACEMENT ESTABLISHED. Preserve accepted §9.11 allocation and R3D outer-container/E6-manifest boundary. |
| E7 — Exam & Question | Method D L1 integrated exam/question foundation; L2 complete current authoring, hierarchy, reorder, marks, assets, save/restore and output workflows; L3 scale, recovery, compatibility and future-readiness maturity. | Current question/part workflows cannot be deferred to L3; unresolved split/continuation rules remain a specific L2 scope/interface question, not permission to transfer semantics to Page Flow. | NO MISPLACEMENT ESTABLISHED. Preserve accepted framework and record REQ-Q-005 as open. |
| Document Core | Shared-System L1 architecture/authority/identity foundation; L2 complete functional workflows and integration feasibility; L3 production admission/no-bypass proof and owner acceptance. | L1/L2 are explicitly NOT MET; L3 is not assessable. Audit-definition closure must not be presented as technical level completion. | NO MISPLACEMENT ESTABLISHED. |
| Command & History | Shared-System L1 operation/history semantics and authority; L2 supported workflows and integration; L3 production stress/failure/recovery evidence. | PHASE HOLD and open IG blockers remain; L3 proof cannot substitute for missing Core prerequisite or L2 integration. | NO MISPLACEMENT ESTABLISHED. |
| Persistence | Shared-System L1 storage model/serialization/identity/atomicity foundations; L2 full round-trip, lifecycle and cross-system consistency; L3 executed durability/recovery/performance/platform proof. | Backup container ownership does not move semantic or asset ownership; audit closure is not production conformance. | NO MISPLACEMENT ESTABLISHED. |
| Page Flow | Shared-System L1 page model/boundaries/ownership foundation; L2 complete pagination/fragmentation/reflow workflows and integrations; L3 measurable stability/scale and Android/PDF/print fidelity. | L1 PARTIAL and L2 NOT MET remain visible; do not treat L3 as a bucket for unfinished L2 integration. | NO MISPLACEMENT ESTABLISHED. |
| PDF & Print | Shared-System L1 snapshot/output boundary and page/resource foundations; L2 complete semantic PDF/print workflows and fidelity; L3 independent output/platform/physical-print evidence and maturity. | L1 PARTIAL and L2 NOT MET remain visible; authored requirements do not establish L3 acceptance. | NO MISPLACEMENT ESTABLISHED. |

### 28.3 Phase mapping is a separate axis

The owner-approved roadmap mapping remains:
- E1: minimum real integrated implementation is required in Phase 2; this does not mean full E1 completion.
- E2–E7: Phase 2 covers research, architecture/specification, contracts when separately authorized, bounded PoCs and evidence; complete production implementation is assigned to Phase 3.
- Shared systems remain within their approved Phase 2 research/specification/integration-planning scope; production proof remains a later authorized gate.

This mapping controls **when and what type of deliverable** is expected. It does not change the functional level to which a capability belongs. No Phase 2/Phase 3 boundary was used to move an L1/L2 requirement into L3.

### 28.4 R5B findings

| Finding ID | Finding | Disposition |
|---|---|---|
| LEAK-TAX-01 | Engine Method D, shared-system engineering readiness and Legacy Checkpoint L1/L2 use similar labels but different semantics. | RESOLVED BY DOMAIN-QUALIFIED TAXONOMY; preserve separate matrices. |
| LEAK-MD-01 | Method D formal cross-document consistency ratification remains pending. | CARRY-FORWARD; do not reopen owner acceptance of the framework. |
| LEAK-PHASE-01 | Phase 2/Phase 3 deliverable mapping could be mistaken for level movement. | RESOLVED AS SEPARATE AXIS; no level changes. |
| LEAK-L1L2-01 | Foundational/current capabilities incorrectly deferred to L3. | NO CONFIRMED INSTANCE in reviewed controlling allocations. |
| LEAK-L3-01 | Production proof treated as complete from specification/audit closure. | NO SUCH PROMOTION PERMITTED; evidence review continues in R5C. |

**R5B result:** no confirmed level misplacement or L1/L2-to-L3 leakage was established in the controlling records. No level or ownership was moved. R5C will now classify L3 evidence obligations and their actual evidence states, without declaring technical acceptance.


## 29. R5C — L3 proof obligations and evidence-state adjudication (2026-12-02)

**Disposition: SUBROUND COMPLETE; R5 REMAINS IN PROGRESS pending final severity/prerequisite consolidation.** This pass compared the L3 allocation in the domain-qualified matrix §19.2, the current owner dispositions in parent §§18.1, 18.5, 18.6 and 54.1–54.3, and the owner-specific carry-forward records. It deliberately distinguishes specification evidence from execution and acceptance evidence.

### 29.1 Evidence-state vocabulary applied

The audit uses the following non-interchangeable states:
1. **Specified:** requirement, boundary, criterion or acceptance target is documented.
2. **Authored:** a test, fixture, procedure or evidence artifact has been created.
3. **Executed:** the relevant test or procedure has actually run against the identified implementation/baseline.
4. **CI-verified:** the required automated evidence passed in the relevant CI run.
5. **Device/output-verified:** the required Android/device, PDF artifact, platform dispatch or physical-print evidence was actually inspected and recorded.
6. **Owner-accepted:** the authorized owner accepted the required evidence for the stated scope.

A later state cannot be inferred from an earlier state. Audit closure, owner approval of a specification, an authored test, a successful build or a historical PoC does not by itself establish L3 production acceptance.

### 29.2 Owner-by-owner L3 evidence matrix

| Owner | L3 proof obligation / acceptance domain | Current evidence disposition | L3 completion ruling |
|---|---|---|---|
| E1 — Page & Canvas | Advanced interaction/tools, complex transforms, large-scene performance and advanced rendering/interaction maturity. | Accepted specification baseline is READY; production implementation/integration and separate test, Android, PDF and print evidence remain open. | NOT ESTABLISHED; no L3 acceptance inferred. |
| E2 — Text | Robustness, RTL/bidi and shaping fidelity, compatibility, performance/scale, and reliable editing/layout behavior. | Accepted specification baseline is READY; production implementation/integration and separate text/RTL, Android and output evidence remain open. | NOT ESTABLISHED; no L3 acceptance inferred. |
| E3 — Mathematics & Matrix | Deterministic symbolic/matrix behavior, precision/solver maturity, integrated authoring/model lifecycle, renderer/output fidelity and maintainability. | Accepted specification baseline is READY; integrated production authoring/model lifecycle, matrix behavior, renderer/output integration and execution/device/PDF evidence remain open. Technology selection remains a separate deferred evaluation. | NOT ESTABLISHED; no L3 acceptance inferred. |
| E4 — Geometry | Reliable construction/constraint behavior, precision, dependency integrity, transformations, performance and output/device fidelity. | Accepted specification baseline is READY; integrated production geometry behavior and separate test, Android, PDF and print evidence remain open. | NOT ESTABLISHED; no L3 acceptance inferred. |
| E5 — Chemistry | Engineering maturity, reliability, deterministic behavior, compatibility and separately governed extensions beyond complete current L2 capability. | Functional/specification audit CLOSED; implementation, curriculum coverage, technology evaluation, executable tests, CI, Android/device, PDF/print and production acceptance remain open. | NOT ESTABLISHED; audit closure is not production acceptance. |
| E6 — Assets | Production AssetId registry/lifecycle, managed storage/import, retention/deletion, backup/restore integrity, recovery, scale and device acceptance. | Functional/specification audit CLOSED; production registry/lifecycle, path migration, managed import, retention/deletion, backup/restore integrity, executable tests and runtime acceptance remain open. | NOT ESTABLISHED; accepted architecture contract is not execution proof. |
| E7 — Exam & Question | Large-document performance, failure recovery, migration/compatibility, accessibility, diagnostics, deterministic output and future extensibility. | Functional/specification audit CLOSED; production implementation, executable tests, CI, integration and Android/device/PDF/print acceptance remain open. | NOT ESTABLISHED; audit closure is not production acceptance. |
| Document Core | Production admission/no-bypass proof, exact candidate/receipt/revision binding, owner attestations, integrated evidence and Project Owner acceptance. | L3 is NOT ASSESSABLE AS APPROVED SCOPE; Core L1/L2 remain NOT MET and C-L2-A…E remain open. | NOT ASSESSABLE; do not claim L3 readiness or acceptance. |
| Command & History | Production long-sequence, failure/resource-pressure, device and recovery validation, including History publication/restart behavior. | PHASE HOLD; IG-01…IG-08 open; production implementation/conformance not established; engine inverse/replay declarations remain 0/7 in the latest recorded G3 review. | NOT ESTABLISHED / BLOCKED BY PREREQUISITES. |
| Persistence | Executed durability, corruption, recovery, performance, storage-limit and Android-target evidence, including backup/restore and commit-indeterminate recovery. | Production conformance NOT ESTABLISHED; executed acceptance evidence NOT PROVIDED/NOT RUN; formal audit closure is audit-only. | NOT ESTABLISHED. |
| Page Flow | Measured pagination stability/scale, deterministic fragmentation/reflow and Android/PDF/print fidelity. | L3 NOT ASSESSABLE; approved quantitative criteria and execution evidence are not established; PF-CF-01…09 remain open. | NOT ASSESSABLE. |
| PDF & Print | Independently inspected PDF artifacts, physical print, performance, resource cleanup, platform behavior and regression evidence. | L3 NOT ASSESSABLE; system remains NOT READY / NOT ACCEPTED; independent output/platform/print evidence remains open. | NOT ASSESSABLE / NOT ACCEPTED. |

### 29.3 Prohibited evidence promotions detected and ruled out

The audit explicitly rejects these invalid equivalences:
- E1–E4 READY specification baseline ≠ production implementation or L3 acceptance.
- E5–E7 functional/specification audit CLOSED ≠ implementation, CI, device, output or production acceptance.
- Document Core bounded audit closure ≠ Core technical L1/L2/L3 closure.
- Persistence formal audit closure ≠ production conformance.
- Page Flow / PDF & Print bounded audit closure ≠ technical L1/L2/L3 completion.
- Authored tests or acceptance criteria ≠ executed tests.
- CI analysis/build success ≠ Android behavior, PDF fidelity or physical-print acceptance.
- A successful PDF artifact ≠ successful platform dispatch or physical print.
- Asset backup package specification ≠ verified clean-destination restore, cross-store atomicity or crash recovery.

### 29.4 R5C findings

| Finding ID | Finding | Disposition |
|---|---|---|
| EVID-L3-01 | L3 proof obligations exist across the owner domains but evidence maturity differs by source and owner. | PRESERVE OWNER-SPECIFIC STATES; no global L3 pass. |
| EVID-L3-02 | Specification approval and bounded audit closure could be misreported as technical completion. | EXPLICITLY REJECTED; retain current owner statuses. |
| EVID-L3-03 | Executed/CI/device/output/owner-acceptance evidence is absent, open, unprovided or not assessable for the reviewed L3 scopes. | CARRY FORWARD TO NAMED OWNERS; do not invent evidence. |
| EVID-L3-04 | Command & History's L3 evidence is gated by Core technical closure and separate authorization. | BLOCKED / PHASE HOLD preserved. |
| EVID-L3-05 | Page Flow and PDF & Print L3 are not assessable because their required measurable criteria/integration and evidence are not established. | NOT ASSESSABLE preserved. |

**R5C result:** no L3 scope is promoted to complete by documentation alone. The evidence-state distinctions are explicit and traceable. R5D will classify severity, prerequisite gates and exact pre-implementation owner decisions, then adjudicate R5 closure.


## 30. R5D — Gap severity, pre-implementation decisions and gate classification (2026-12-02)

**Disposition: COMPLETE — R5 GAP / CONFLICT / OMISSION AUDIT CLOSED WITH NAMED GATES.** This pass consolidates R5A–R5C and the controlling carry-forward register CF-01…CF-12. Severity is assigned by architectural impact and prerequisite position, not by whether an implementation task is convenient to start.

### 30.1 Severity and prerequisite matrix

| Gate ID | Severity | Decision / prerequisite | Accountable owner(s) | Must be satisfied before | Current state |
|---|---|---|---|---|---|
| GATE-01 | CRITICAL — canonical authority | Document Core candidate admission, identity/reference closure, immutable candidate and admission evidence | Document Core; E1–E7 supply domain declarations; Project Owner acceptance | Any integrated canonical mutation path or durable acceptance | Core L1/L2 NOT MET; L3 NOT ASSESSABLE; C-L2-A…E OPEN |
| GATE-02 | CRITICAL — durable integrity | Persistence exact admitted-candidate binding, revision/CAS, atomic commit, read-back and indeterminate recovery | Persistence + Document Core; Command & History coordinates operation | Any production durable canonical commit | Production conformance NOT ESTABLISHED; executed acceptance evidence NOT PROVIDED/NOT RUN |
| GATE-03 | CRITICAL — operation lifecycle | Command & History operation lifecycle, History publication/recovery, engine inverse/replay declarations and compound operation handling | Command & History + E1–E7; Core/Persistence/E6 at their boundaries | Integrated mutations and Undo/Redo; only after Core technical closure and separate authorization | PHASE HOLD; IG-01…IG-08 OPEN; latest recorded engine declarations 0/7 |
| GATE-04 | HIGH — backup/restore integration | Outer container/asset-manifest representation, snapshot consistency, staged restore, promotion/compensation and exact Core/Persistence boundary | Persistence + E6 + Core + Command & History | Backup/Restore implementation and acceptance | Owner allocation approved in R3D; interface and technical recovery remain open |
| GATE-05 | HIGH — pagination integration | Typed measurement/break inputs, revision binding, overflow/fragment rules and conditional asset resource route | Page Flow + E1/E2/E3/E4/E5/E6/E7 as applicable | Integrated Page Flow implementation/acceptance | PF-CF-01…09 OPEN; PF-E6 conditional/provisional; L2 NOT MET |
| GATE-06 | HIGH — multi-page question behavior | Legal question/part split, continuation, minimum fragment and semantic identity mapping | E7 + Page Flow; Core for accepted graph | Multi-page question fragmentation and teacher-facing acceptance | REQ-Q-005 PROPOSED; split/continuation policy unresolved |
| GATE-07 | HIGH — output integration | One stable Core-accepted snapshot, matching Page Flow/engine projections, E6 resource resolution and artifact/print lifecycle | PDF & Print + Core + Page Flow + E1–E7 + E6 + platform adapters | Integrated PDF/Print output acceptance | NOT READY / NOT ACCEPTED; L2 NOT MET; L3 NOT ASSESSABLE |
| GATE-08 | OWNER POLICY — scoped prerequisite | Whole-document retention/purge policy; do not infer from E6's 30-day asset trash policy | Project Owner; Persistence/E6 advise within their scopes | Any whole-document retention/purge implementation | UNDEFINED |
| GATE-09 | PROJECT CONSISTENCY — final planning gate | Formal cross-document Method D consistency ratification and traceability reconciliation | Project Owner; preserve prior engine approvals | Final unified level matrix and final Phase 2 implementation plan | Framework accepted for E1–E7; formal cross-document consistency ratification pending |
| GATE-10 | LATER ACCEPTANCE — L3 proof | Executed tests, CI, device/output, recovery, performance and owner-acceptance evidence appropriate to each owner | Each system/engine owner; Project Owner acceptance where required | L3/production acceptance, not merely the start of architecture/specification work | NOT ESTABLISHED / NOT ASSESSABLE by owner-specific status; no blanket L3 pass |

### 30.2 Pre-implementation decisions versus later proof

**Must be resolved in architecture/specification before the affected implementation lane is authorized:**
- Core admission and exact candidate boundary.
- Persistence commit/reconciliation and the outer container/asset-manifest interface.
- Command & History coordination and its prerequisite/hold.
- Page Flow measurement/fragmentation policies, including conditional edges.
- E7 question split/continuation semantics before multi-page question implementation.
- PDF & Print stable snapshot and matching projection/resource rules.
- Whole-document retention/purge policy before implementing that policy.
- Final Method D cross-document consistency ratification before final unified level allocation is signed off.

**Must remain later L3/production proof and must not be falsely pulled into specification closure:**
- Executed integration and failure-injection evidence.
- CI results tied to the actual implementation revision.
- Android/device/provider evidence.
- Independently inspected PDF artifacts and physical-print evidence.
- Durability, corruption, recovery, performance, resource-limit and scale measurements.
- Owner acceptance of the required evidence.

The audit does not require every L3 execution test to pass before Phase 2 architecture planning can finish. It requires those proof obligations to be explicitly assigned and gated so they cannot be mistaken for completed work.

### 30.3 R5 final findings

- No confirmed decision/responsibility was found in a wrong L1/L2/L3 level requiring an unauthorized move.
- Engine Method D, shared-system engineering readiness and Legacy Checkpoint L1/L2 remain separate taxonomies.
- No approved current L1/L2 capability was found to have been silently deferred to L3.
- L3 production proof is not complete merely because its requirements, tests or audit records exist.
- All remaining critical/high/policy/consistency/later-proof gaps have named accountable owners and prerequisite gates.
- The former Backup/Restore ownerless gap is resolved by R3D; the remaining manifest interface is a named Persistence/E6 obligation.
- No sixth shared system, eighth engine or ownerless critical dependency is required.

**R5 result: COMPLETE — PASS WITH NAMED GATES / DEFERRED OBLIGATIONS.** R6 may proceed to safe parallelization, prerequisite ordering and level-transition gates. No contract, OER, code, tests, CI, build, migration, production change or technical acceptance is authorized.


## 31. R6A — Safe parallel work lanes and non-parallelizable boundaries (2026-12-02)

**Disposition: SUBROUND COMPLETE; R6 REMAINS IN PROGRESS pending prerequisite ordering and transition-gate adjudication.** This pass uses the owner map §§18.2–18.6, the approved phase mapping in R2D/R2F, the edge dependency decisions R4A–R4C, and the gap/prerequisite register R5D. It identifies architectural separability only; it does not authorize implementation, contract creation, OER issuance or testing.

### 31.1 Parallel work-lane matrix

| Lane ID | Owner / work domain | May proceed independently at planning/specification level | Must not proceed across this boundary without prerequisite |
|---|---|---|---|
| LANE-E1 | E1 — Page & Canvas | E1-owned page-space, canvas, interaction and minimum Phase 2 delivery definition; E1-owned tests/evidence planning. | Cannot redefine Core-owned Document/Page identity or Page Flow pagination; E1's minimum Phase 2 implementation remains a roadmap allocation, not authorized by this audit. |
| LANE-E2 | E2 — Text | Text source/model, RTL/bidi, shaping, editing and measurement definition within E2 ownership. | Page Flow/PDF adapters must wait for stable typed measurement and semantic projection boundaries; no direct Persistence writes. |
| LANE-E3 | E3 — Mathematics & Matrix | Math/matrix domain model, symbolic/matrix scope, validation and renderer-neutral projection research. | Page Flow and PDF integrations wait for typed extent/projection definitions; technology selection remains its own deferred evaluation gate. |
| LANE-E4 | E4 — Geometry | Geometry construction, constraints, dependency model, validation and vector projection definition. | Page Flow/PDF consume E4-owned projections; they cannot take geometry semantics or rewrite E1 page-space geometry. |
| LANE-E5 | E5 — Chemistry | Chemical source, formula/equation/reaction semantics, validation and output/measurement requirements. | Page Flow receives only applicable content extents; PDF consumes E5 projection; neither consumer owns chemistry semantics. |
| LANE-E6 | E6 — Assets | Asset identity/catalog, managed storage, integrity, reference/lifecycle and asset-domain backup contribution. | Cross-store durability/restore requires Persistence, Core and CH boundaries; outer container is Persistence-owned; E6 does not own whole-document retention. |
| LANE-E7 | E7 — Exam & Question | Question/Part identity, hierarchy, semantic order, marks, composition and owner-side multi-page policy definition. | Page Flow fragmentation must wait for E7 legal split/continuation policy; Core admission remains mandatory for canonical graph changes. |
| LANE-CORE | Document Core | Core-owned envelope, identity, graph/reference invariants, admission rules and owner-validator inventory can be specified in parallel with engine domain definitions. | No canonical candidate can be accepted through another owner; integrated producer routes and final admission proof are gated on the required owner contributions. |
| LANE-CH | Command & History | Existing operation/history requirements and owner boundary can be maintained as planning inputs; prerequisite and blocker inventory can be prepared. | Production integration remains PHASE HOLD until Core technical closure and separate Project Owner authorization. No command/History implementation or contract freeze is authorized here. |
| LANE-PERS | Persistence | Storage model, serialization/versioning, revision/CAS, durability and outer backup-container responsibilities can be specified within Persistence ownership. | Exact candidate commit depends on Core admission/receipt; asset durability requires E6; workflow sequencing is coordinated by CH. No direct engine database writes. |
| LANE-PF | Page Flow | Derived pagination model, measurement aggregation, overflow/reflow policy and acceptance criteria can be developed in parallel with engine-owned input definitions. | Integrated layout requires a stable Core-accepted source and applicable E1/E2/E7 inputs; E3/E4/E5/E6 remain conditional; explicit canonical page decisions route through CH/Core. |
| LANE-OUT | PDF & Print | Output policy, page boxes, artifact lifecycle, renderer/resource requirements and independent acceptance criteria can be specified in parallel with owner projection definitions. | Integrated output requires one stable Core-accepted snapshot, matching Page Flow result, relevant E1–E7 projections and E6 resources. Persistence revision is optional for an accepted unsaved candidate. |
| LANE-PLATFORM | UI / Android platform adapters | Capability inventory, permissions, print/share hand-off requirements and platform evidence planning can be prepared independently. | Platform dispatch occurs only after PDF & Print produces the artifact/request; platform result does not confer output composition or document authority. |

### 31.2 Safe parallelism rules

1. **Owner-local definition can proceed in parallel:** each engine may define its own semantic payload, validation, inverse/replay meaning and projection needs without waiting for another owner, provided it does not freeze a cross-owner interface.
2. **Core and owner definitions can be developed in parallel:** Core can define document-wide invariants while E1–E7 define domain contributions. Final integrated admission requires both sides to reconcile.
3. **Persistence and Core planning can proceed in parallel:** Persistence may define storage/revision responsibilities while Core defines admission. The exact durable commit gate cannot pass until candidate/receipt binding is established.
4. **Page Flow and engine measurement definition can proceed in parallel:** Page Flow may define aggregation/fragmentation needs while E1/E2/E7 and conditional E3/E4/E5/E6 owners define their inputs. Integration waits for typed owner contributions and Core-accepted source.
5. **PDF & Print and engine projection definition can proceed in parallel:** output policy and owner-specific projections can be specified independently. Final composition waits for matching snapshot, Page Flow and resources.
6. **E6 and Persistence can specify their own sides in parallel:** E6 owns asset semantics and manifest contribution; Persistence owns the outer package envelope and durable storage. Their technical boundary must be reconciled before backup/restore integration.
7. **Read-only derived/output lanes are not universally blocked by CH:** Page Flow calculation or PDF output from a stable accepted candidate need not be treated as a canonical mutation. Any user-accepted canonical page/content change must re-enter CH/Core admission.
8. **L3 acceptance planning can be prepared in parallel:** actual L3 execution and acceptance remain later owner-specific gates and cannot be promoted by authored plans.

### 31.3 Work that is not safely parallelizable

- Candidate admission and durable commit: Core admission precedes Persistence commit for the exact same immutable candidate.
- Command & History production mutation integration: waits for Core technical closure and separate authorization; Persistence outcome and History publication semantics must remain ordered.
- Asset/document compound mutation: E6 asset staging, Core reference admission, Persistence durable consistency and CH operation coordination must be treated as one cross-owner lifecycle.
- Backup/Restore acceptance: cannot be assembled from independently successful partial stores; outer package, E6 asset contribution, domain reconstruction, Core admission and Persistence commit must reconcile as one operation.
- Canonical page mutation: E1/Core/CH ownership boundaries must be honored; Page Flow's automatic derived reflow is not a substitute.
- Multi-page question fragmentation: E7 semantic split/continuation policy must precede Page Flow's derived fragment mapping.
- PDF/Print final acceptance: requires snapshot-consistent layout, engine projections and resources; output success cannot be used as save/admission proof.
- L3/production acceptance: cannot precede the actual implementation and execution evidence required by the relevant owner gate.

### 31.4 R6A result and next scope

The architecture supports substantial owner-local parallel planning/specification while retaining strict gates for canonical admission, durability, History, cross-store assets, derived pagination and output. Parallelism is conditional on preserving authority and snapshot boundaries; it is not permission to implement multiple lanes before their prerequisites.

**R6A result: COMPLETE — PARALLEL LANES IDENTIFIED; EXECUTION NOT AUTHORIZED.** R6B will order the prerequisite gates and define explicit transition conditions between L1/L2/L3 within each domain taxonomy.


## 32. R6B — Prerequisite order and level-transition gate definitions (2026-12-02)

**Disposition: SUBROUND COMPLETE; R6 REMAINS IN PROGRESS pending final parallelization/gate consistency review.** The gates below are architectural transition criteria, not a global waterfall schedule. Method D levels describe engine capability completeness; shared-system levels describe engineering readiness. Neither taxonomy is to be collapsed into the other, and level names alone do not impose an implementation order.

### 32.1 Level-transition gates — seven engines (Method D)

| Gate ID | Transition | Minimum evidence / exit condition | Owner and guard |
|---|---|---|---|
| ENG-G12 | L1 → L2: Foundation & Architecture to Complete Current Capabilities | Owner-approved domain model, identities, canonical source, validation responsibilities, invariants, typed boundaries, dependency map, failure/cancellation semantics and a feasible architecture baseline; no unresolved foundational ownership gap. | Each E1–E7 owner; peer consumers review only their boundary. |
| ENG-G23 | L2 → L3: Complete Current Capabilities to Engineering Maturity & Future Readiness | Every approved current/release capability is functionally complete and integrated; required workflows are not displaced into L3; measurable quality/reliability/performance/compatibility criteria and an evidence plan exist. | Each E1–E7 owner; Project Owner governs separately scoped extensions. |
| ENG-G3A | L3 acceptance | Implemented capability passes owner-specific executed tests, relevant CI, device/output/performance/recovery evidence and required owner acceptance. | Each engine owner; no specification or authored-test-only promotion. |

**Phase qualification:** E1's approved minimum real integrated implementation in Phase 2 is a phase-deliverable exception, not a redefinition of Method D. E2–E7 Phase 2 outputs remain research/architecture/specification/PoC/evidence; complete production implementation remains Phase 3. This phase mapping does not move functional requirements between Method D levels.

### 32.2 Level-transition gates — five shared systems (engineering readiness)

| Gate ID | Transition | Minimum evidence / exit condition | Owner and guard |
|---|---|---|---|
| SYS-G12 | L1 → L2: Architectural Foundation to Complete Functional Specification | Single accountable owner for each responsibility; canonical/derived and authority boundaries explicit; dependencies and no-bypass rules known; L1 foundation and critical design choices sufficiently defined to specify complete workflows. | Each shared-system owner; project-level ownership changes require explicit approval. |
| SYS-G23 | L2 → L3: Complete Specification/Feasibility to Production Proof | Complete current functional workflows and integrations specified; feasibility and measurable acceptance criteria established; critical prerequisites and failure/recovery paths assigned; no current capability silently deferred to L3. | Each shared-system owner; cross-system prerequisites honored. |
| SYS-G3A | L3 production acceptance | Actual implementation is tested and evidenced: executed tests, relevant CI, recovery/failure injection, Android/device, PDF artifact/print/platform evidence, performance/resource measurements and owner acceptance as applicable. | Each system owner and Project Owner acceptance authority; audit closure is not technical closure. |

### 32.3 Cross-system prerequisite gates — ordered by authority, not by team convenience

| Gate ID | Required predecessor / condition | Next permitted architectural state | Accountable owner(s) | Current disposition |
|---|---|---|---|---|
| XG-01 | Final cross-document Method D consistency review and preservation of separate shared-system/legacy taxonomies | Sign off the final domain-qualified L1/L2/L3 matrix | Project Owner; all 12 owner records are inputs | Pending final consistency ratification; accepted engine framework is not reopened. |
| XG-02 | Owner-local E1–E7 domain definitions and required typed validation/projection declarations | Reconcile complete Core candidate envelope and owner validation applicability | E1–E7 + Document Core | Specifications/evidence vary; no interface freeze authorized. |
| XG-03 | Document Core L1/L2 foundation and admission boundary, with owner contributions | Permit the integrated canonical mutation/admission path to proceed to Persistence boundary | Document Core + E1–E7; Project Owner acceptance | Core L1/L2 NOT MET; C-L2-A…E OPEN. |
| XG-04 | Exact Core-admitted immutable candidate and admission evidence bound to the same expected base revision | Permit Persistence exact-candidate durable commit and revision/recovery proof | Persistence + Document Core | Production conformance NOT ESTABLISHED. |
| XG-05 | Core technical closure plus separate Project Owner authorization; Persistence commit outcome semantics and engine-owned inverse/replay declarations reconciled | Permit Command & History production mutation/Undo/Redo integration | Command & History + Core + Persistence + E1–E7; E6 for asset side effects | PHASE HOLD; IG-01…IG-08 OPEN; no implementation authorization here. |
| XG-06 | E6 asset-domain manifest/content plus Persistence outer container boundary, consistent snapshot, Core reference admission and CH operation coordination | Permit integrated backup/restore round-trip and cross-store recovery work | Persistence + E6 + Core + Command & History | Ownership approved R3D; interface and technical recovery remain open. |
| XG-07 | Stable Core-accepted source plus E1/E2/E7 principal inputs and applicable E3/E4/E5/E6 inputs; owner-specific measurement/break policies | Permit integrated Page Flow derivation and acceptance | Page Flow + E1–E7/E6 as applicable; Core source authority | PF L2 NOT MET; PF-CF-01…09 OPEN; PF-E6 conditional. |
| XG-08 | One stable Core-accepted snapshot, matching Page Flow result, applicable E1–E7 projections and E6 resources | Permit integrated PDF & Print composition/output acceptance | PDF & Print + Core + Page Flow + E1–E7 + E6 | NOT READY / NOT ACCEPTED; L2 NOT MET. |
| XG-09 | Actual implementation and owner-specific measurable L3 criteria, with all applicable prerequisite gates passed | Permit L3 evidence execution and owner acceptance | Each owner; Project Owner where required | Later acceptance gate; not a Phase 2 documentation closure. |

### 32.4 Conditional and non-blocking dependencies

- Persistence revision is not a universal prerequisite for Page Flow preview or PDF output from a stable Core-accepted unsaved candidate. It is associated when the selected snapshot is already saved.
- E3/E4/E5 Page Flow inputs are conditional on hosted content affecting pagination; E6 Page Flow resource input remains conditional/provisional.
- Command & History is mandatory for canonical user mutations and explicit user-committed page operations, but not a universal prerequisite for read-only derived layout or output from an already accepted stable candidate.
- Whole-document retention/purge policy is a prerequisite only for implementing document-level retention/purge behavior; it does not redefine E6's asset trash policy.
- The E6/Persistence manifest interface is a prerequisite for backup/restore integration, not for unrelated engine-local work.
- L3 execution evidence is a later production-acceptance gate; it must be planned now but is not a prerequisite to complete Phase 2 architecture planning.

### 32.5 R6B result and next scope

The transition gates now distinguish owner-local level maturity from cross-system integration prerequisites. The order is dependency-driven: Core admission precedes Persistence commit; Command & History production integration remains held until Core technical closure and separate authorization; backup/restore, Page Flow and PDF & Print each have explicit owner-input gates; L3 proof follows actual implementation.

**R6B result: COMPLETE — PREREQUISITE AND LEVEL-TRANSITION GATES DEFINED.** R6C will test the parallel-work matrix against these gates, identify conflicts/unsafe concurrency, and finalize the parallelization output.


## 33. R6C — Parallelization conflict check and final R6 disposition (2026-12-02)

**Disposition: COMPLETE — R6 PARALLELIZATION AND GATE AUDIT CLOSED.** This pass cross-checked the R6A work-lane matrix against the R6B transition gates, the R4 dependency findings and the R5D severity register. It tests whether parallel work could create overlapping ownership, unsafe concurrency or a prerequisite bypass.

### 33.1 Ownership-collision safeguards for parallel lanes

| Boundary | Owner A | Owner B / consumer | Required separation |
|---|---|---|---|
| Canonical document model vs durable representation | Document Core owns logical document envelope, identity, graph and admission; engines own their typed semantic payloads. | Persistence owns durable encoding/serialization, revision, storage transactions and recovery. | Storage serialization cannot redefine canonical document meaning, identity or admission. Engine payload schema/meaning remains engine-owned. |
| Outer backup package vs asset manifest | Persistence owns outer container/envelope format/version and physical package assembly. | E6 owns asset-domain manifest entries/meaning, AssetId, bytes, metadata and lifecycle. | Do not merge outer archive version with asset-domain manifest semantics; future representation requires an explicit interface contract. |
| Page geometry vs pagination | E1 owns canonical page-space geometry and accepted placement. | Page Flow owns derived assignment, fragmentation and reflow. | Page Flow cannot rewrite E1 geometry or canonical Page identity/order. |
| Question semantics vs visual fragments | E7 owns Question/Part identity, hierarchy, order, continuity and grading semantics. | Page Flow owns derived visual fragments and continuation layout. | Fragment identity never replaces E7 semantic identity; E7 split policy precedes integrated fragmentation. |
| Domain semantics vs whole-document admission | E1–E7 own domain meaning and validation. | Document Core owns document-wide graph checks and final candidate admission. | Core does not implement engine semantics; engine PASS does not imply whole-document admission. |
| Operation coordination vs operation meaning | Command & History owns logical operation lifecycle and History semantics. | Each engine owns domain mutation/inverse/replay meaning; Core/Persistence/E6 retain their authorities. | CH does not absorb engine semantics, Core admission, durable commit or asset lifecycle. |
| Output composition vs source truth | E1–E7 own semantic projections; E6 owns resources; Page Flow owns layout. | PDF & Print owns output composition and artifact lifecycle. | Output cannot become a second source of truth or mutate the accepted document. |

### 33.2 Parallelization safety findings

- Owner-local architecture/specification and evidence planning can proceed in parallel across E1–E7 and the shared systems, subject to the approved Phase 2 deliverable types.
- E1's minimum Phase 2 integrated implementation remains separately constrained by the roadmap and cannot bypass Core admission or Persistence durability for canonical state.
- E2–E7 do not acquire Phase 2 production implementation authorization through this audit; their approved Phase 2 outputs remain research/specification/PoC/evidence as mapped.
- Core and Persistence can refine their respective foundations in parallel, but the durable commit gate is strictly downstream of Core's exact admission evidence.
- Command & History remains PHASE HOLD; no parallel lane can bypass Core technical closure or separate Project Owner authorization.
- E6 and Persistence can prepare owner-local backup/asset requirements in parallel, but end-to-end backup/restore integration is one coordinated cross-owner gate.
- Page Flow and PDF & Print can define their own policies in parallel with engine projections; integrated acceptance waits for matching snapshot-bound inputs.
- Read-only derived layout/output can be separated from canonical mutation work; explicit user-accepted canonical changes must use the CH → Core → Persistence authority path.
- Conditional dependencies are activated only when relevant content/resources exist; they must not be turned into universal blockers or silently omitted when applicable.

### 33.3 Final parallelization matrix

| Work class | Parallel status | Hard prerequisite / restriction |
|---|---|---|
| Engine-local domain architecture and validation definitions | PARALLEL across E1–E7 | No cross-owner contract freeze; preserve owner semantics. |
| Core logical model/admission foundation and engine domain definitions | PARALLEL during planning | Integrated admission requires owner contributions and Core's sole final decision. |
| Persistence storage/revision/outer-container definition and Core foundation | PARALLEL during planning | Commit only exact Core-admitted candidate; E6 asset contribution remains separate. |
| CH lifecycle planning and owner inverse/replay inventory | PARALLEL as audit/planning only | Production integration remains PHASE HOLD until Core technical closure and separate authorization. |
| E6 asset lifecycle and Persistence outer package planning | PARALLEL within each owner | Backup/restore integration waits for manifest/envelope boundary, consistent snapshot, Core admission and durable commit. |
| Page Flow policy and engine input definitions | PARALLEL during specification | Integrated layout waits for stable Core-accepted source and applicable E1/E2/E7 plus conditional inputs. |
| PDF & Print policy and engine projection definitions | PARALLEL during specification | Integrated output waits for one stable snapshot, matching Page Flow layout, semantic projections and resources. |
| Platform print/share capability inventory | PARALLEL during planning | Dispatch requires PDF & Print artifact/request; physical-print proof is separate. |
| Cross-store mutation, restore and recovery | NOT INDEPENDENTLY PARALLELIZABLE | Must honor coordinated E6/CH/Core/Persistence lifecycle and failure/compensation rules. |
| Core admission → Persistence commit | STRICT ORDER | Core admission and exact candidate binding precede durable commit. |
| L3 production acceptance | OWNER-GATED, NOT PARALLEL TO MISSING PREREQUISITES | Actual implementation, executed tests and owner-specific CI/device/output/recovery evidence required. |

### 33.4 R6 final conclusion

R6 confirms that the project can distribute owner-local definition and evidence-planning work in parallel, but cannot parallelize across canonical admission, durable commit, compound asset recovery, user-committed page mutations or snapshot-bound output in ways that bypass their authority gates. The matrix is dependency-bound, not a calendar schedule.

**R6 result: COMPLETE — PASS WITH DEPENDENCY-BOUND PARALLELISM.** R7 may now consolidate the final L1/L2/L3, ownership, edge, gap, decision, parallelization and transition-gate outputs, then verify every plan success condition. No implementation or verification work is authorized by this closure.


## 34. R7A — Consolidated output matrices and traceability index (2026-12-02)

**Disposition: SUBROUND COMPLETE; R7 REMAINS IN PROGRESS pending final success-condition verification and adjudication.** This pass consolidates, without rewriting or weakening owner-approved source specifications, the matrices and registers completed in R2–R6.

### 34.1 Final L1/L2/L3 allocation matrix — stable record IDs

The detailed responsibility-family content remains in §19.1 (seven engines) and §19.2 (five shared systems). The following stable allocation IDs identify every owner/taxonomy/level record. Each record's source IDs, placement adjudication and follow-up are supplied by the corresponding §19.1/§19.2 row and the linked owner/edge/gap records.

| Owner domain | L1 allocation ID | L2 allocation ID | L3 allocation ID | Taxonomy |
|---|---|---|---|---|
| E1 — Page & Canvas | ALLOC-E1-L1 | ALLOC-E1-L2 | ALLOC-E1-L3 | Engine Functional Maturity — Method D |
| E2 — Text | ALLOC-E2-L1 | ALLOC-E2-L2 | ALLOC-E2-L3 | Engine Functional Maturity — Method D |
| E3 — Mathematics & Matrix | ALLOC-E3-L1 | ALLOC-E3-L2 | ALLOC-E3-L3 | Engine Functional Maturity — Method D |
| E4 — Geometry | ALLOC-E4-L1 | ALLOC-E4-L2 | ALLOC-E4-L3 | Engine Functional Maturity — Method D |
| E5 — Chemistry | ALLOC-E5-L1 | ALLOC-E5-L2 | ALLOC-E5-L3 | Engine Functional Maturity — Method D |
| E6 — Assets | ALLOC-E6-L1 | ALLOC-E6-L2 | ALLOC-E6-L3 | Engine Functional Maturity — Method D |
| E7 — Exam & Question | ALLOC-E7-L1 | ALLOC-E7-L2 | ALLOC-E7-L3 | Engine Functional Maturity — Method D |
| Document Core | ALLOC-DC-L1 | ALLOC-DC-L2 | ALLOC-DC-L3 | Shared-System Engineering Readiness |
| Command & History | ALLOC-CH-L1 | ALLOC-CH-L2 | ALLOC-CH-L3 | Shared-System Engineering Readiness |
| Persistence | ALLOC-PER-L1 | ALLOC-PER-L2 | ALLOC-PER-L3 | Shared-System Engineering Readiness |
| Page Flow | ALLOC-PF-L1 | ALLOC-PF-L2 | ALLOC-PF-L3 | Shared-System Engineering Readiness |
| PDF & Print | ALLOC-PDF-L1 | ALLOC-PDF-L2 | ALLOC-PDF-L3 | Shared-System Engineering Readiness |

**Coverage:** 12 owner domains × 3 levels = **36 stable allocation records**. Legacy Checkpoint L1/L2 is intentionally excluded because it is a separate roadmap taxonomy.

### 34.2 Required field coverage for each allocation record

| Required matrix field | Controlling location |
|---|---|
| Stable identifier | §34.1 ALLOC crosswalk, mapped to the detailed row in §19.1 or §19.2 |
| Description / responsibility family | §19.1 engine matrix or §19.2 shared-system matrix |
| System/engine and accountable owner | §19.1/§19.2 and horizontal owner matrix §20.1 |
| Current level and correct level | Domain-qualified allocation in §19.1/§19.2; vertical adjudication §§19.3–19.4 and R5B §28 |
| Related parties | Horizontal ownership matrix §20.1 and edge matrix §21.1 / R4 |
| Dependencies / predecessor gates | R4 §§24–26 and transition-gate matrix §32.3 |
| Status | Placement adjudication §§19.3–19.4; gap/evidence registers §§27–30 |
| Authoritative reference | Trace IDs in §19.1/§19.2 plus parent register and owner-specific source records |
| Follow-up action | Gap register §27, severity/gate matrix §30 and parallelization/gates §§31–33 |

No source-level responsibility is silently replaced by a summary label. The stable IDs are an index to the source-backed responsibility families and their trace records.

### 34.3 Eight required outputs — final consolidation index

| Required output | Final controlling record(s) | Consolidation status |
|---|---|---|
| 1. Final L1/L2/L3 allocation matrix | §§19.1–19.4, §28, §34.1–34.2 | ASSEMBLED — 36 stable allocation IDs across 12 owners and two domain-qualified taxonomies |
| 2. Unified ownership matrix | §20.1, R3D §23, parent §18.2 and §9.4 | ASSEMBLED — 12 owner domains; Backup/Restore split explicitly approved |
| 3. Cross-system/cross-engine boundary and dependency register | §21.1, R4A–R4C §§24–26, specialist edge ledger §§3–5, parent §18.3 | ASSEMBLED — all edge families and shared-system spine reviewed |
| 4. Missing/conflicting/deferred decision register | R3D §23.4, R5A §27, R5C §29, R5D §30, parent CF-01…CF-12 | ASSEMBLED — named owners, severity and gates |
| 5. Decisions required before implementation | R5D §30.1–30.2 and R6B §32.3 | ASSEMBLED — critical/high/policy/consistency gates separated from later L3 proof |
| 6. Safe parallel-work matrix | R6A §31.1–31.4 and R6C §33.1–33.3 | ASSEMBLED — owner-local parallelism with explicit non-parallelizable boundaries |
| 7. Level-transition gates | R6B §32.1–32.4 | ASSEMBLED — Method D and shared-system gates kept separate |
| 8. Final judgment on separation and ownership | R7B pending | NOT YET ISSUED |

### 34.4 Open decisions retained rather than silently resolved

- Formal cross-document Method D consistency ratification remains a Project Owner gate. The framework is accepted for E1–E7 and the consistency review has found no level misplacement; the domain-qualified matrix remains usable without merging taxonomies.
- Whole-document retention/purge remains a separate Project Owner policy decision.
- Persistence/E6 outer-container versus asset-manifest representation remains an unfrozen future interface obligation.
- PF-E6 direct-versus-mediated resource hand-off remains conditional/provisional.
- E7 question split/continuation policy (REQ-Q-005) remains proposed/open.
- Engine inverse/replay declarations and L3 execution evidence remain owner-specific open obligations.
- None of these open items is an unowned responsibility; each has a named owner and gate in §§27–32.

**R7A result: COMPLETE — ALL EIGHT OUTPUTS INDEXED; FINAL JUDGMENT RESERVED FOR R7B.**


## 35. R7B — Final success-condition verification and audit adjudication (2026-12-02)

**Disposition: COMPLETE — FINAL AUDIT/PLANNING DELIVERABLE CLOSED WITH NAMED RESERVATIONS.**

This final round verifies the seven success conditions in §6 against the completed R0–R7 work and the eight required outputs. The ruling applies only to architectural classification, ownership, dependency planning and evidence-gate mapping.

### 35.1 Success-condition verification

| Success condition | Evidence reviewed | Result |
|---|---|---|
| Every decision has a correct level | Domain-qualified allocation matrix §§19.1–19.4, R5B §28, stable allocation index §34.1 | **PASS WITH TAXONOMY QUALIFICATION.** All 12 owner domains have L1/L2/L3 allocation records. Engine Method D, shared-system engineering readiness and Legacy Checkpoint L1/L2 remain separate. No confirmed misplacement requiring a level move was found. Formal cross-document Method D ratification remains a named Project Owner gate. |
| Every responsibility has a clear owner | Horizontal matrix §20.1, R3D §23, parent §§9.4 and 18.2 | **PASS.** All 12 architectural owner domains are represented. Backup/Restore package ownership was explicitly resolved; E6 asset authority and Core/CH/Persistence boundaries remain intact. |
| No unapproved ownership overlap remains | R3A–R3D §§20–23, R4B/R4C §§25–26, parent §18.2 | **PASS.** No unapproved duplicate ownership was identified. Shared workflows are distinguished from shared ownership. |
| No critical integration dependency remains unknown | R4A–R4C §§24–26, edge ledger §§3–5, parent §18.3 and CF-01…CF-12 | **PASS AT ARCHITECTURAL OWNER/DEPENDENCY SCOPE.** Critical dependency direction and accountable owners are identified. Exact interfaces, conditional routes and production behavior remain explicitly open and assigned; no ownerless critical dependency remains. |
| Deferred decisions and their correct locations are identified | R5A/R5D §§27 and 30; R3D §23.4; R4C §26.1 | **PASS.** Method D ratification, whole-document retention/purge, Persistence/E6 manifest interface, PF-E6 route, E7 split policy, inverse/replay declarations and L3 proof remain named carry-forwards with owners/gates. |
| L1/L2 requirements are distinguished from L3 proof obligations | R5B/R5C §§28–29; R6B §32 | **PASS.** Specification, authored evidence, execution, CI, device/output verification and owner acceptance are not conflated. No L3 completion is inferred from documentation or audit closure. |
| A Phase 2 execution plan can be constructed without guessing ownership, dependency order or parallel work allocation | R5D §30; R6A–R6C §§31–33; R7A §34 | **PASS WITH EXPLICIT PREREQUISITES.** The execution plan can be constructed using named owners, stable allocation IDs, dependency-bound work lanes and transition gates. It must preserve the outstanding Project Owner and technical/interface gates; it cannot represent them as already resolved. |

### 35.2 Final architectural judgment

**Vertical separation:** PASS WITH DOMAIN QUALIFICATION. The seven engines use Method D functional maturity; the five shared systems use engineering-readiness levels; Legacy Checkpoint L1/L2 is separate. No confirmed level misplacement or L1/L2-to-L3 leakage was established.

**Horizontal ownership:** PASS. The five shared systems and seven engines retain distinct authorities. The Backup/Restore owner gap is resolved by the explicit R3D decision:
- Persistence — outer technical container format/version and package assembly.
- Command & History — operation lifecycle and workflow coordination.
- Document Core — sole final admission/rejection of the reconstructed canonical candidate.
- E6 — asset-domain manifest, AssetId, metadata, bytes, integrity, references and lifecycle.

**Cross-boundary integrity:** PASS AT ARCHITECTURAL LEVEL. The reviewed dependency graph has no confirmed conceptual authority cycle, no approved direct engine-to-Persistence write, no CH/Core admission bypass, no automatic Page Flow canonical write, and no PDF/E6 source-of-truth leakage. Production call-graph acyclicity is not claimed.

**Gap and evidence control:** PASS WITH NAMED CARRY-FORWARDS. No ownerless critical dependency remains. Open interfaces and L3 proof obligations retain explicit owners, severity and gates.

**Parallelization:** PASS WITH DEPENDENCY-BOUND PARALLELISM. Owner-local planning can proceed in parallel; canonical admission, durable commit, CH production integration, cross-store restore, integrated pagination and output acceptance remain gated as specified.

### 35.3 Reservations that remain open after audit closure

The following are not silently closed by this audit:
1. Formal cross-document Method D consistency ratification — Project Owner gate.
2. Whole-document retention/purge policy — Project Owner decision.
3. Outer Persistence container / E6 asset-manifest representation — Persistence + E6 interface obligation.
4. PF-E6 direct-versus-mediated resource route — E6 + Page Flow, with E1/E7 as applicable.
5. E7 question split/continuation policy (REQ-Q-005) — E7 + Page Flow.
6. Engine-specific inverse/replay declarations and Command & History technical gates — E1–E7 + Command & History.
7. All owner-specific L3 execution, CI, device/output, recovery and acceptance evidence — each responsible owner.

These reservations do not invalidate the audit result because each has a known owner, correct architectural location and explicit later gate. They must be carried into the Phase 2 execution plan and must not be represented as completed.

### 35.4 Compliance with governing constraints

The audit was conducted as documentation-only planning:
- No API, schema, technical contract or interface was created or frozen.
- No OER was issued.
- No application code was changed.
- No test, CI, build or APK was executed.
- No database, migration or production state was changed.
- No technical closure or production acceptance was declared.
- No ownership was changed without explicit Project Owner approval; R3D records the user's explicit approval.
- Historical decisions and source records were preserved, and controlling interpretations were added as traceable updates.

### 35.5 Final disposition and next authorized planning step

**Overall audit status: COMPLETE — PASS WITH NAMED OWNER DECISIONS / TECHNICAL GATES.**

The eight required outputs are assembled and traceable. The seven success conditions are verified at the stated audit/planning scope. The final result is sufficient to proceed to the separate task of preparing the complete Phase 2 execution plan, provided that plan carries forward all open owner decisions, technical prerequisites, level gates and parallelization constraints.

**This closure completes the audit/planning track only. It does not authorize implementation, contracts, OER issuance, tests, CI, builds, migrations, production changes, technical closure or production acceptance.**
