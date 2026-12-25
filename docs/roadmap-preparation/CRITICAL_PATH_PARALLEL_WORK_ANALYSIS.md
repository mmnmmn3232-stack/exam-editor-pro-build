# Critical Path & Parallel Work Analysis — NOON Roadmap Preparation (Stage G)

- **Status:** Owner-approved Stage G output; planning analysis only.
- **Controlling method:** `NOON_ROADMAP_PREPARATION.md` §G, blob `8d60c13f260fc53ca032660fd59e968f7aa42bbc`.
- **Work-package baseline:** 22 WPs, `WORK_PACKAGE_REGISTER.md` blob `6f3d854e96df096f909dbc4eb66855e49eff537e`.
- **Architecture authority:** Approved V5, blob `cabce9176060b4799c65f2238844fc544d2251cb`.
- **Important limitation:** No duration/resource-loaded schedule or final phase allocation is produced. The “critical path” below is a structural candidate based on dependency and evidence convergence, not a calculated time-based critical path.

## 1. Structural critical path candidate

The most consequential chain for demonstrating a complete, accepted document workflow is:

1. **Canonical content and page foundations:** E1-min, E2, E6 and E7-WP-001 establish page-space, text semantics/measurement, asset identity/references and logical question identity. E1-full remains a broader production-integration boundary; it must not be confused with the minimum foundation.
2. **Acceptance and distribution contracts:** SYS-DC-WP-001 establishes the authoritative candidate acceptance boundary; SYS-PF-WP-001 establishes page distribution using the relevant E1/E2/E7 contracts and specialized content interfaces as needed.
3. **Durability and reversible change:** SYS-PER-WP-001 and SYS-CH-WP-001 establish accepted-state persistence, recovery and consistent command/history behavior. These systems form a parallel, tightly integrated branch rather than a simple sequence after Core.
4. **Final output:** SYS-PDF-WP-001 / Output consumes one accepted, stable snapshot and matching Page Flow, geometry, text and asset references. PDF output development can start earlier; acceptance of the complete output path requires these contracts.
5. **Parity and evidence convergence:** LEG-WP-001 / L2 provides functional comparison and teacher acceptance; GOV-WP-001 assembles Phase 2 exit evidence, including E3/E5 feasibility gates and the relevant engine/system results.
6. **Separate governance decision:** GOV-WP-002 keeps Phase 3 entry (Phase 2 closure plus explicit owner approval) separate from paid-launch readiness.

This is not a mandated total order. Each numbered item contains work that can overlap with the others. The chain identifies where missing proof can prevent a complete end-to-end acceptance claim.

### Parallel branch: persistence and reversible changes

`SYS-DC-WP-001`, `SYS-CH-WP-001`, `SYS-PER-WP-001` and `E6-WP-001` require early shared contracts for candidate identity, acceptance, Commit, asset references, History publication and recovery. Their development can proceed concurrently. A complete save/restore/undo claim requires the relevant joint proof; it does not require one entire WP to finish before another starts.

### Separate release-critical path

`INF-REL-WP-001` is an **independent mandatory gate before the first public APK**. It covers secure release policy, signing continuity, APK integrity checks, Android installer handoff, post-install verification and failure recovery/data preservation. It is not the Phase 3 entry gate, does not substitute for GOV-WP-002, and is not made dependent on completing E3/E5 or UI-WP-001. Passing the Phase 3 entry gate does not waive the first-public-APK release gate; passing the release gate does not open Phase 3.

## 2. Near-critical paths

| Path / WP slice | Why it is near-critical | Risk control / parallelism |
|---|---|---|
| E3-WP-001 Gate → E3 full engine | Feasibility may change the viable parser/renderer, scope or technical approach. | Run the bounded gate early and independently; do not block other engines. |
| E5-WP-001 Gate → E5 full engine | Curriculum coverage and renderer feasibility can change the Release One boundary. | Run independently and in parallel with E3 Gate; do not infer one gate from the other. |
| PDF Import → E6 → Persistence → Core acceptance | Extracting pages alone does not produce a durable, accepted document with stable assets. | Develop parsing/extraction in parallel; validate the full durable-import path at integration. |
| SYS-CH + SYS-PER + Core | Commit/History/recovery ambiguity can affect many editing workflows. | Define lifecycle and failure-state contracts early; prove bounded success, rejection, cancellation and recovery cases. |
| E2 → Page Flow → PDF output | Measurement or direction mismatch can propagate into pagination and final output. | Establish a representative Arabic/English/mixed corpus and measurement contract early. |
| E7-WP-001 → E7-WP-002 / E7-WP-003 | Logical question identity and table containment affect grades, question movement and previews. | Prove identity/containment slices early; do not block unrelated exam-management or table UI work. |
| LEG-L1 / L2 → GOV-WP-001 | L2 spans many behaviors and GOV evidence converges from multiple owners. | Start L1 and evidence-matrix preparation early; execute L2 incrementally by available comparable workflow. |
| INF-REL-WP-001 | Signing continuity, policy integrity and Android install/recovery behavior can block public release. | Run as an independent stream with device evidence; do not tie it to Phase 3 entry. |
| GOV-WP-001 | Exit evidence depends on many independent WPs and evidence owners. | Maintain traceability and collect evidence progressively; documentation alone is not acceptance. |

## 3. Seven potential parallel-work groups

These are analytical groupings of work that may overlap. They are not a phase distribution, release sequence or authorization to start implementation.

### Group 1 — UI-first

- **WP:** UI-WP-001.
- **Parallel opportunity:** Can proceed independently of E1–E7 and the shared systems when limited to central theme, Settings ownership, navigation and application preferences.
- **Boundary:** Must not absorb editor, question, paper-format or template controls owned elsewhere. Light/Dark/System must not mutate document semantics, protected template geometry or PDF output.
- **Integration checkpoint:** Joint non-interference validation with TPL-WP-001 and SYS-PDF-WP-001.

### Group 2 — Remote Release & Update

- **WP:** INF-REL-WP-001.
- **Parallel opportunity:** Independent of UI-first and engine feasibility work; service policy, signing/release governance and Android client workflow can be developed in parallel behind stable contracts.
- **Boundary:** Mandatory gate before first public APK. Not a Phase 3 entry condition and not a substitute for GOV-WP-002.
- **Integration checkpoint:** Signed package/hash/package identity verification, official installer consent, post-install version check and failure recovery/data preservation on supported devices.

### Group 3 — Mathematics and Chemistry feasibility gates

- **WPs:** E3-WP-001 / Gate; E5-WP-001 / Gate.
- **Parallel opportunity:** The two gates are independent and may run simultaneously.
- **Boundary:** Gate proof is distinct from full engine delivery. A successful E3 gate does not prove E5 feasibility, and vice versa.
- **Integration checkpoint:** Separate bounded PoCs/corpora and explicit decisions before committing to each full engine scope. Neither gate blocks E1/E2/E4/E6/E7 or generic Page Flow.

### Group 4 — Engine foundations

- **WPs:** E1-WP-001 (E1-min and E1-full boundary), E2-WP-001, E4-WP-001, E6-WP-001, E7-WP-001.
- **Parallel opportunity:** Each domain can establish its own semantic model and tests while Core/CH/Persistence contracts are being defined.
- **Boundary:** E1-min does not prove E1-full; E7 owns question identity; E6 owns asset identity; E2 owns text shaping/measurement; E4 owns geometry semantics. No ownership is transferred to the UI or PDF system.
- **Integration checkpoint:** Cross-domain contracts for document acceptance, persistence, text measurement, asset references and question identity.

### Group 5 — Shared-system foundations

- **WPs:** SYS-DC-WP-001, SYS-CH-WP-001, SYS-PER-WP-001.
- **Parallel opportunity:** Core acceptance, command lifecycle and persistence mechanisms can be developed concurrently after their boundary contracts are made explicit.
- **Boundary:** Core owns acceptance, CH owns command/history lifecycle, Persistence owns durable storage/recovery. Do not conflate acceptance with Commit or history publication.
- **Integration checkpoint:** One bounded vertical slice covering accepted change, durable Commit, History publication, restore and failure handling.

### Group 6 — Workflow, pagination, PDF, table and template

- **WPs:** SYS-PF-WP-001, SYS-PDF-WP-001 (Import distinct from Output), E7-WP-002, E7-WP-003, TPL-WP-001, TCH-WP-001.
- **Parallel opportunity:** Build general pagination, import parsing, output renderer, exam management, table editing, template settings and teacher workflows concurrently where interfaces are stable.
- **Boundary:** E7-WP-001 logical identity informs E7-WP-002 and E7-WP-003; the latter depends partially on identity and integrates table containment. PDF Import and Output are separate sub-work boundaries, not a serial dependency.
- **Integration checkpoint:** Multi-page question identity, table-in-question containment, preview/final output consistency, template preservation, asset import/restore and reversible teacher operations.

### Group 7 — Legacy and governance evidence

- **WPs:** LEG-WP-001 (L1 and L2 sub-boundaries), GOV-WP-001 and GOV-WP-002.
- **Parallel opportunity:** L1 architectural impact review, available L2 parity scenarios, GOV-WP-001 evidence-matrix preparation and GOV-WP-002 gate definition can overlap.
- **Boundary:** L1 completion is not a blanket prerequisite to starting L2. GOV-WP-001 collects evidence; it does not implement or close Phase 2. GOV-WP-002 keeps Phase 3 entry separate from paid-launch readiness.
- **Integration checkpoint:** Each parity claim has an owning WP, comparable workflow, evidence and uncovered-case statement; gate decisions remain explicit owner decisions.

## 4. Main bottlenecks

1. **Document Core acceptance authority:** A central boundary used by all engines. Ambiguous candidate identity, validation scope or acceptance semantics can propagate across many workflows.
2. **Persistence and recovery:** Revision/CAS, durable Commit, backup/restore and consistency between database records and external assets are broad cross-system risks.
3. **E6 asset identity/lifecycle:** Asset identity and references cross questions, PDF import, persistence, recovery and output. Incorrect ownership or deletion behavior causes wide rework.
4. **E2 text measurement:** Arabic/English/mixed-direction shaping and measurement influence editing, pagination and PDF output. Editor-only proof is insufficient.
5. **Page Flow:** Integrates measurement and content semantics from several engines. It can become a convergence bottleneck if each owner does not provide stable layout contracts.
6. **E3/E5 feasibility:** Full engine commitment is exposed to unresolved feasibility/curriculum evidence; the gates should be early and independent.
7. **E7 question identity and pending decisions:** MS-040/071/072/073 affect limited slices of exam/grade/table/page behavior. Treating them as global blockers would unnecessarily stall unrelated work.
8. **PDF workflow breadth:** Import, output, print and external handoff have different owners, platform dependencies and evidence. Combining them into one undifferentiated sequence hides parallelism.
9. **INF-REL release integrity:** Signing-key continuity, secure policy and Android install/recovery evidence can block first public APK independently of feature readiness.
10. **LEG-L2 and GOV-WP-001 evidence convergence:** Broad parity and owner-acceptance evidence depend on multiple owners. Late evidence planning increases the risk of missing proof at the gate.

## 5. Pending decisions and localized impact

| Decision | Affected WP slice | What remains open | What is not blocked |
|---|---|---|---|
| MS-040 | E7-WP-002 | Final grade-row catalog/range. | Other exam-management behavior and other E7 work. |
| MS-046 | TPL-WP-001 | Candidate header-field editing scope. | General template/page settings and E1 foundation. |
| MS-068 | INF-LIC-WP-001 | Offline Grace duration. | Other licensing security and administration work. |
| MS-071 | E7-WP-003 | Numeric aggregation semantics. | Table editing, cell modes, controls and previews that do not depend on aggregation. |
| MS-072 | E7-WP-002; SYS-PF-WP-001 | Fourth-page/21-question global limit. | Generic pagination and supported multi-page workflows. |
| MS-073 | E7-WP-002; TPL-WP-001; SYS-PDF-WP-001 | Grade-entry location and blank handwriting template conflict, as distinct questions. | UI-WP-001 and unrelated editor/application settings. |

No pending decision is resolved by this analysis. None of the six decisions is a blanket blocker for all 22 WPs.

## 6. Limits and non-decisions

- No duration-based critical path is calculated: reliable WP durations, resource assignments and calendars are not available in the approved F register.
- No final priority, readiness re-ranking, resource allocation or implementation order is produced; those belong to Stage H or later authorized planning.
- No WP is assigned to Phase 2, Phase 3 or Phase 4.
- No Phase 4 scope is proposed or approved; no blanket “integration in Phase 4” assumption is made.
- No assumption that Phase 2 is foundation-only or Phase 3 is feature-only is made.
- INF-REL is a mandatory pre-first-public-APK gate, independent of the GOV-WP-002 Phase 3 entry gate.
- Parallel groups express opportunity, not guaranteed resource availability or simultaneous execution capacity.
- This is planning evidence only; it does not establish implementation, test, CI, device, PDF/print or production acceptance.

## 7. Stage G gate self-check

| §G gate criterion | Result in this analysis |
|---|---|
| Every mandatory dependency has a necessity rationale | Recorded in Dependency Map; mandatory links are limited to E1-min/full, E3/E5 gate/full, and explicit gate/evidence boundaries. |
| Non-mandatory relationships are separately classified | Partial/preferred, coordination and integration are explicit separate labels; they do not force full predecessor completion. |
| Necessary early integrations are identified | Recorded in Integration Dependency & Early Validation Map, including Core/CH/Persistence/E1/E2/E6/PF/PDF boundaries. |
| No order is imposed solely due to an older phase or coordination/integration | Explicitly guarded throughout the maps. |
| External dependencies are localized | Six pending decisions map only to affected WP slices; Android platform dependency maps to INF-REL. |
| Parallel work and bottlenecks are identified | Seven parallel groups and ten bottlenecks are recorded. |
| Critical and near-critical paths are identified with limits | Structural candidate and near-critical paths are recorded; no unsupported duration-based claim. |

**Gate submission:** Stage G outputs are ready for owner closure-gate review. This self-check is an analytical assessment, not the Project Owner's closure approval. Stage H remains blocked pending explicit owner approval of G closure.
