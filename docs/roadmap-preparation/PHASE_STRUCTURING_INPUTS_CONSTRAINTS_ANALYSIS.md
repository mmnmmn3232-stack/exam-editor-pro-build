# Phase Structuring Inputs & Constraints Analysis

**Stage I — Final output for Project Owner closure-gate review**  
**Status:** Submitted; Stage I is not yet closed.  
**Preparation branch:** `docs/roadmap-preparation-package`  
**Governing methodology:** `NOON_ROADMAP_PREPARATION.md` §I (immutable).

## 1. Purpose and governing principle

This analysis consolidates the inputs and constraints required for the later comprehensive structuring of Phase 2 and Phase 3, and records possible future needs that may warrant a separately defined Phase 4.

Historical phase placement is informative, not binding. Phase boundaries must be derived from functional and architectural outcomes, ownership, dependencies, maturity, integration evidence, acceptance needs and demonstrated execution capacity—not inferred from engine or component names.

This document is an analysis input, not a roadmap, implementation sequence, final phase allocation, or approval of Phase 4.

## 2. Historical Phase 2 and Phase 3 placement — reference only

### 2.1 Historical Phase 2 intent

The historical extraction describes Phase 2 as predominantly foundational: establishing boundaries, contracts, feasibility and selected limited production slices.

| Area | Historical intent |
|---|---|
| E1 — Page & Canvas | Minimum usable page/canvas foundation, coordinate model and core interaction |
| E2 — Text | Text model, shaping, measurement and foundational contracts |
| E3 — Mathematics & Matrix | Contracts, prototype and feasibility gate |
| E4 — Geometry | Dynamic 2D model, constraints and validation foundation |
| E5 — Chemistry | Release One scope, scientific/technical feasibility and gate |
| E6 — Assets | Identity, references, lifecycle and recovery contracts |
| E7 — Exam & Question | Question/exam identity, relationships and semantic model |
| Five shared systems | Architectural ownership and integration contracts |
| Remote Release | Release-control gate before the first public APK |
| Legacy | Level 1 architectural checkpoint |
| Teacher features / source-derived capabilities | Architectural preparation and scoped foundations |
| Future compatibility | Compatibility, migration and identity foundations |
| Phase 2 exit | Evidence and governance gate |

This is historical intent, not evidence that every foundational item is complete or that the old allocation remains optimal.

### 2.2 Historical Phase 3 intent

The historical extraction describes Phase 3 as including fuller production capability, integration and teacher-facing functionality.

| Area | Historical intent |
|---|---|
| E1–E7 | Production completion of the seven engines, subject to their respective scope and feasibility decisions |
| Document Core | Accepted document state and immutable snapshots |
| Command & History | Command lifecycle, undo/redo and reversible operations |
| Persistence | Durable save, restore and recovery |
| Page Flow | Pagination and continuation of long questions |
| PDF & Print | PDF import/output, printing and external handoff |
| Exam / Question / Grade Grid | Exam management, question workflows and grade-grid capability |
| Teacher features and source-derived capabilities | Implementation of approved user-facing scope |
| Legacy | Level 2 parity and teacher acceptance checkpoints |
| License Center | Entitlement, licensing and administration capabilities |
| Phase 3 entry | Separate governance gate requiring Phase 2 exit and explicit owner approval |

The historical allocation does not settle the future phase boundary or establish present implementation status.

### 2.3 V5 ownership constraints

V5 governs architectural ownership and contracts, not historical phase placement:

- E1–E7 remain specialized engines with their own semantic responsibilities.
- The five shared systems remain cross-cutting systems; they are not extra engines.
- Document Core owns acceptance of the canonical document state and snapshot authority, not engine-specific semantics.
- Command & History owns command lifecycle and history semantics.
- Persistence owns durable storage and recovery mechanisms, not domain ownership.
- Page Flow owns pagination and content continuation.
- PDF & Print owns PDF import/output and printing, not a separate eighth engine.
- E6 owns asset identity, references and lifecycle semantics; Persistence owns physical storage mechanisms.
- UI and Presentation must not absorb editor, question-management, paper-format or engine responsibilities owned elsewhere.

These boundaries remain constraints regardless of how work is later grouped into phases.

## 3. Cross-phase relationships and possible boundary-crossing slices

The following relationships may require coordinated work across phase boundaries:

| Relationship | Why it matters | Structuring consideration |
|---|---|---|
| E1 ↔ E2 | Page geometry, coordinates and text measurement/shaping interact | Prove coordinate and measurement contracts early |
| E1 ↔ E4 | Geometry uses page-space coordinates | Preserve E1 ownership of general page transforms |
| E2 ↔ Page Flow | Text shaping, direction and measurement affect pagination | Validate Arabic, English and mixed-direction cases |
| E6 ↔ E7 | Questions may reference assets | Preserve identity and references through save/restore |
| E7 ↔ Grade Grid / tables | Question identity and containment affect grading and previews | Prove stable identity and ownership boundaries |
| E3/E5 ↔ Core, Persistence and PDF | Specialized content must be accepted, saved and rendered/exported | Prove shared contracts before full integration |
| Core ↔ Command ↔ Persistence | Accepted changes must remain reversible and durable | Validate the lifecycle as a connected contract |
| Page Flow ↔ PDF & Print | Pagination must agree with final output | Compare accepted document layout with generated output |

Five existing sub-work boundaries are specifically retained as **candidates for possible cross-phase slicing** during comprehensive roadmap construction:

1. **E1-min / E1-full**
2. **E3 Gate / E3 Full**
3. **E5 Gate / E5 Full**
4. **LEG-L1 / LEG-L2**
5. **PDF Import / PDF Output**

Their inclusion here does not assign either side to Phase 2 or Phase 3. It records that a gate, foundation, import capability or limited parity checkpoint may mature separately from its fuller capability, subject to later dependency and acceptance analysis.

## 4. Overlap between Work Packages and shared components

Several Work Packages touch the same shared component without transferring architectural ownership:

1. **Document Core:** multiple engines submit candidate document changes; Core retains acceptance authority.
2. **Persistence:** multiple engines and systems require durable state; Persistence owns storage/recovery mechanisms, not their semantic models.
3. **Page Flow:** interacts with E1, E2, E7 and specialized content, while retaining pagination ownership.
4. **PDF & Print:** consumes accepted document state, page layout, text and asset references; it does not own those domains.
5. **E6:** intersects with import, questions, persistence and output, while retaining asset identity and lifecycle semantics.
6. **TPL-WP-001:** intersects with page settings, templates, PDF and print; application theme settings must not silently alter paper geometry.
7. **UI-WP-001:** intersects with application navigation, theme and preferences; it must not duplicate paper-format, question-management or editor controls owned by other areas.

A cross-package outcome may need its own integration evidence. Completion of each participating package in isolation does not prove that the combined outcome works.

## 5. Parallel work, bottlenecks and constraints

### 5.1 Recorded parallel-work groups

The Stage G analysis identifies seven structural groups of work that may progress in parallel when their contracts and boundaries are respected:

| Group | Areas | Condition |
|---|---|---|
| 1 | UI-first work | Keep scope within theme, settings and application navigation |
| 2 | Remote Release | Release contracts can be prepared independently of editor feature implementation |
| 3 | E3 and E5 feasibility gates | Separate, evidence-based feasibility decisions |
| 4 | Engine foundations | Engine models can progress alongside shared-system contract work |
| 5 | Core, Command and Persistence | Establish connected lifecycle contracts and ownership |
| 6 | Page Flow, PDF, tables, templates and teacher features | Coordinate integration boundaries and shared identity |
| 7 | Legacy and governance | Gather evidence and evaluate parity progressively |

These are parallel-work groupings, not proposed phases or a final execution order.

### 5.2 Potential bottlenecks

| Bottleneck | Potential consequence |
|---|---|
| Unsettled Core acceptance contract | No reliable shared accepted-document lifecycle |
| Unclear Command/History/Persistence interaction | Data inconsistency, loss or unreliable undo/redo |
| Unstable text measurement | Downstream pagination and PDF rework |
| Incomplete question identity | Impact on grading, tables, movement and continuation |
| Incomplete asset contracts | Import, restore and output integrity risks |
| E3/E5 feasibility uncertainty | Late technology or scope changes |
| Physical print acceptance gap | Defects not visible in preview or CI |
| Unconfirmed test resources | Delayed evidence on representative teacher devices |

A bottleneck identifies a risk to a claimed integrated outcome; it does not automatically mean all dependent work must stop.

## 6. Early integrations and contracts to prove

| Contract / integration | Early evidence to seek | What it does not prove |
|---|---|---|
| Candidate → Core Acceptance | Accept/reject behavior and immutable accepted snapshot | Full engine completion |
| Core ↔ Command & History | Accepted change, command lifecycle, undo/redo and history consistency | Complete persistence/recovery |
| Core ↔ Persistence | Save and restore an accepted revision with stable identity | Every corruption/device-loss case |
| E6 ↔ Persistence | Asset identity and references survive save/restore | Full asset lifecycle completion |
| E1 ↔ E2 | Page coordinates agree with text measurement and shaping | All pagination cases |
| E2 ↔ Page Flow | Direction, measurement and content splitting | Final PDF fidelity |
| E7 ↔ Page Flow | Question identity, order and continuation remain stable | All Grade Grid behavior |
| PDF ↔ Core/Page Flow/E6 | Output corresponds to accepted snapshot, layout and asset references | Physical printer acceptance |
| PDF Import ↔ E6/Persistence/Core | Imported pages/assets retain identity and can be accepted and restored | Full PDF editing capability |
| Template ↔ PDF/UI | Paper geometry remains independent of application theme | Every template/print case |

Illustrative early contract scenarios include: create a question with text and an image and restore it without losing identity; edit/undo/redo and verify persisted consistency; paginate a long Arabic question; export a PDF from an accepted snapshot; import PDF pages and restore their assets; and verify a table embedded in a question across preview and output.

These are proposed evidence scenarios, not implementation tasks or formally approved acceptance criteria.

## 7. Candidate phase-boundary, maturity and readiness considerations

No criterion in this section is adopted as a final gate. These are possible lenses for later roadmap construction.

### 7.1 Boundary considerations

- Group work around verifiable functional and architectural outcomes.
- Preserve V5 ownership and avoid duplicate responsibilities.
- Identify dependencies that require early proof before dependent investment becomes expensive.
- Distinguish mandatory dependencies from coordination, integration and external dependencies.
- Avoid leaving all cross-system integration until the end of a phase.
- Consider whether a bounded slice can deliver independent value and evidence without implying full component completion.

### 7.2 Candidate maturity levels

A possible maturity vocabulary for later evaluation is:

1. **Defined:** scope, owner and problem are known.
2. **Designed:** model, contract and constraints are documented.
3. **Proven:** critical assumptions have suitable prototype/test evidence.
4. **Integrated:** the slice works across its required shared contracts.
5. **Verified:** evidence covers the required behavior and target environments.
6. **Accepted:** authorized reviewers accept the result against agreed criteria.

This is a candidate vocabulary, not an approved project-wide maturity model.

### 7.3 Candidate entry, exit and acceptance considerations

Possible entry considerations:
- Clear ownership and bounded scope.
- Known prerequisite contracts and dependencies.
- Critical risks recorded.
- Required resources confirmed, or uncertainty explicitly recorded and accepted for planning.

Possible exit considerations:
- Intended outcome demonstrated.
- Required contracts stable enough for dependent work.
- Evidence supports the exact completion claim.
- Remaining limitations and exceptions recorded.
- No unclassified mandatory dependency undermines the next intended outcome.

Possible acceptance considerations:
- Observable result and repeatable verification.
- Evidence appropriate to the claim.
- Explicit statement of what the evidence does not establish.
- Owner approval where governance requires it.

None of these is a final entry/exit/acceptance gate at this stage.

## 8. Independent governance and release gates

### 8.1 INF-REL-WP-001 — before the first public APK

This is a mandatory release-control gate before the first public APK. It concerns secure release/update controls, signing continuity, package integrity, installation/update behavior and recovery protections.

It is independent of Phase 3 entry. Passing it does not open Phase 3, and Phase 3 entry does not replace it.

### 8.2 GOV-WP-002 — Phase 3 entry

This is the governance gate for Phase 3 entry, requiring the applicable Phase 2 exit evidence and explicit Project Owner authorization. It is not equivalent to public APK release readiness.

### 8.3 Paid-launch readiness and INF-LIC-WP-001

Paid-launch readiness remains a separate governance concern. The License Center / entitlement scope under INF-LIC-WP-001 must not be conflated with the first public APK gate or the Phase 3 entry gate. Success at either of those gates does not automatically establish paid-launch readiness.

## 9. Potential future needs that may warrant Phase 4 consideration

No Phase 4 scope, definition, timing or approval is established here. The following deferred items are retained as candidates for later assessment, with their Work Package Register identifiers:

| Register ID | Deferred area | Recorded position | Stage I treatment |
|---|---|---|---|
| **MS-062** | CAS capability for E3 | Deferred; not a current commitment | Candidate for future reassessment, not automatically Phase 4 |
| **MS-064** | Mandatory JSME / WebView technology for Chemistry | Deferred; neither is mandatory for Release One | Candidate for future reassessment; no technology commitment |
| **MS-065** | Three-dimensional geometry editing | Deferred; outside current E4 commitment | Candidate for future reassessment, not automatically Phase 4 |

Other future capability needs may emerge after real-world use, compatibility expansion, operational scaling or maintenance experience. They are not sufficiently specified to define a phase or scope now.

A deferred item may later be cancelled, remain deferred, be included in a later release, or be assigned through a separate owner decision. Deferral alone does not imply Phase 4.

Governance decisions already recorded must be respected (including the **INF-REL-WP-001** gate before the first public APK and the separation of paid-launch readiness under **INF-LIC-WP-001**), while historical phase placements remain non-binding references.

## 10. Matters that can be established now

The following can be carried forward as established constraints or documented facts:

1. V5 is the governing architectural ownership reference.
2. Historical Phase 2/3 placement is informative, not binding.
3. Cross-engine and shared-system integrations exist and cannot be validated by package completion in isolation.
4. Some shared contracts have high early-validation value because late discovery could cause broad rework.
5. Parallel work is structurally possible where ownership and contracts are respected.
6. INF-REL-WP-001 is a separate mandatory gate before the first public APK.
7. GOV-WP-002 is a separate Phase 3 entry gate.
8. Paid-launch readiness remains separate and includes the License Center/entitlement governance concerns.
9. MS-062, MS-064 and MS-065 are deferred items, not approved Phase 4 scope.
10. The accepted Stage H matrix records no full Work Package currently Ready, while identifying bounded slices that may be conditionally startable.

## 11. Matters to keep open for comprehensive roadmap construction

The following must remain unresolved in Stage I:

- Final assignment of any WP or sub-work slice to Phase 2 or Phase 3.
- Whether a given package or sub-slice crosses a phase boundary.
- How integrated outcomes should be grouped across engines and shared systems.
- Final execution order, timing, duration and resource loading.
- Formal deliverables for each phase.
- Final entry, exit and acceptance criteria.
- Whether deferred items belong in a later phase, release or separate initiative.
- Whether Phase 4 is needed, and if so its scope, timing and governance.
- Reprioritization based on new dependency, evidence, resource or capacity information.

In particular, the five sub-work boundaries **E1-min/E1-full**, **E3 Gate/Full**, **E5 Gate/Full**, **LEG-L1/LEG-L2**, and **PDF Import/Output** remain candidates for possible cross-phase treatment during comprehensive roadmap construction. No side of any boundary is assigned to a phase here.

## 12. Owner decisions and unconfirmed capacity

### 12.1 Six pending decisions

The following Master Scope Register items remain unresolved and must retain their localized effects:

| ID | Status |
|---|---|
| MS-040 | Pending Decision |
| MS-046 | Pending Decision |
| MS-068 | Pending Decision |
| MS-071 | Pending Decision |
| MS-072 | Pending Decision |
| MS-073 | Pending Decision |

Stage I does not infer or resolve any of these decisions, nor extend their impact to unaffected Work Packages.

### 12.2 Resources and execution capacity

The following remain unconfirmed where recorded:

- Developer count, allocation and actual availability.
- Sufficient Android test devices and representative device coverage.
- Physical printer availability and print-validation capacity.
- Hosting/backend services and operational ownership.
- Signing-key custody and continuity of access.
- Specialist capacity across text, mathematics, chemistry and PDF.
- Teacher availability for realistic workflow acceptance.

No definitive schedule or execution-capacity claim should be based on assumed availability of these resources.

## 13. Risk and constraint register

| ID | Risk / constraint | Potential effect |
|---|---|---|
| I-01 | Boundaries inferred from engine names | Artificial separation and late integration |
| I-02 | Shared contracts deferred | Rework across engines and systems |
| I-03 | Prototype success treated as completion | Premature technology or scope commitment |
| I-04 | Core/Command/Persistence not proven together | Document and data-integrity risk |
| I-05 | E2/Page Flow/PDF validation delayed | Measurement, pagination and output mismatch |
| I-06 | Resource availability assumed | Unrealistic schedule and readiness claims |
| I-07 | Release and phase gates conflated | Release or phase transition without its own evidence |
| I-08 | Deferred items automatically assigned to Phase 4 | Unapproved scope expansion |
| I-09 | Historical evidence treated as current | Planning based on stale implementation classifications |
| I-10 | Entire work graph forced into a serial sequence | Lost parallelism and avoidable delay |

## 14. §I boundary self-check

| Required boundary | Result |
|---|---|
| Historical Phase 2/3 study remains non-binding | Satisfied |
| Cross-phase dependencies and shared-system overlaps analyzed | Satisfied |
| Parallel work, bottlenecks and early contracts considered | Satisfied |
| Candidate boundaries and maturity/readiness considerations recorded without adoption | Satisfied |
| Entry/exit/acceptance considerations remain provisional | Satisfied |
| INF-REL, GOV-WP-002 and paid-launch separation maintained | Satisfied |
| Potential Phase 4 needs recorded without definition or approval | Satisfied |
| Resolved-now vs open-later vs owner-decision matters separated | Satisfied |
| Six pending decisions and resource uncertainty preserved | Satisfied |

Explicit non-actions:
- No final redistribution to Phase 2 or Phase 3.
- No final phase deliverables or acceptance gates adopted.
- No Phase 4 definition or approval.
- No final execution order or schedule adopted.
- No miniature or alternative roadmap created.
- No implementation, code, test, CI, build, APK or device work performed by this Stage I analysis.

## 15. Source basis and evidence limits

This analysis is based on the following approved or accepted documents and recorded blob identities:

| Source | Blob SHA |
|---|---|
| `NOON_ROADMAP_PREPARATION.md` (§I) | `8d60c13f260fc53ca032660fd59e968f7aa42bbc` |
| `EXISTING_PHASE_SCOPE_EXTRACTION.md` | `4633a95bf8c775e485587553ebd3da7a804ab305` |
| Approved V5 architecture | `cabce9176060b4799c65f2238844fc544d2251cb` |
| `WORK_PACKAGE_REGISTER.md` | `6f3d854e96df096f909dbc4eb66855e49eff537e` |
| `DEPENDENCY_MAP.md` | `d3127382cef34918f520541029174cd9243d0336` |
| `INTEGRATION_DEPENDENCY_EARLY_VALIDATION_MAP.md` | `2934e4c80d94355c4556f99c7ac484a8c65ffe5c` |
| `CRITICAL_PATH_PARALLEL_WORK_ANALYSIS.md` | `72274241dbed9eea693e15d9f32182e7d429883d` |
| `PRIORITY_READINESS_MATRIX.md` | `cf4279219c3eb9f0f2b053cfc02d14ef812f9676` |

This is planning analysis based on the documented scope and evidence limits. It does not establish current source-code implementation status, live integration, resource availability, technical acceptance, release readiness or a final schedule. Historical implementation classifications have not been refreshed by a new source audit.

**Stage I disposition:** Final output prepared and submitted for Project Owner closure-gate review. Stage I remains open pending approval. Stage J remains blocked.
