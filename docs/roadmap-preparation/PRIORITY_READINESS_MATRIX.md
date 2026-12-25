# NOON — Priority & Readiness Matrix

- Stage: H — Priority & Readiness Matrix
- Status: READY FOR CLOSURE-GATE REVIEW — awaiting Project Owner approval
- Date: 2026-12-26
- Method: `NOON_ROADMAP_PREPARATION.md` §H, blob `8d60c13f260fc53ca032660fd59e968f7aa42bbc`
- F baseline: `WORK_PACKAGE_REGISTER.md`, blob `6f3d854e96df096f909dbc4eb66855e49eff537e`
- G inputs: Dependency Map `d3127382cef34918f520541029174cd9243d0336`; Integration/Early Validation Map `2934e4c80d94355c4556f99c7ac484a8c65ffe5c`; Critical Path/Parallel Work Analysis `72274241dbed9eea693e15d9f32182e7d429883d`.
- Architecture authority: approved V5, blob `cabce9176060b4799c65f2238844fc544d2251cb`.
- This is planning analysis only: no execution order, phase allocation, implementation authorization or Phase 4 decision is made.

## 1. Rules and interpretation

§H requires evaluation of functional value, downstream capabilities, architecture/data/recovery risk, rework risk, prerequisite/contract readiness, parallelism, F size/confidence, required resources, constraints, verifiability/acceptance and structural critical-path impact.

- **P0:** critical foundation/high-consequence risk or explicit mandatory release gate. Conditional release gates must be labeled.
- **P1:** high functional/integration value or significant rework prevention.
- **P2:** valuable but bounded work whose full scope can wait for evidence/prerequisites.
- **P3:** later governance decision with no current downstream-stage authorization.
- **Ready:** essential prerequisites and evidence for the full WP are established.
- **Partially Ready:** bounded slices can be considered for a controlled start, but the full WP has unmet conditions.
- **Not Ready:** a foundational feasibility, contract, security or evidence condition prevents reliable start of the intended WP scope.

**No full WP currently Ready.** This does not mean no bounded work can start conditionally; §4 identifies such slices. High priority never implies readiness.

Sizes/confidence below retain F's original estimates. Size is relative effort, not duration/person-days. Confidence qualifies the estimate. No F estimate is changed in this round; sub-work splits clarify readiness, not invented effort. G's critical path is structural, not a time-based schedule.

## 2. Unified matrix — all 22 Work Packages

| WP | Preliminary priority and concise rationale | Readiness | Size & confidence (F) | G parallel group / opportunity | Structural critical-path delay impact | Constraints / pending decisions | Specific, verifiable un-readiness condition |
|---|---|---|---|---|---|---|---|
| **E1-WP-001 — Page & Canvas** | **P0.** Page-space and transforms underpin content, interaction, pagination and output; errors propagate widely. | **Partially Ready** — E1-min is not E1-full. | **M; medium.** | **G4 Engine foundations**; parallel with E2/E4/E6/E7-001 and shared contracts. | High; page geometry is an upstream foundation for accepted workflows/output. | Bounded prior evidence does not prove production integration, Android/PDF acceptance or full E1. | Prove E1-min coordinate/transform/selection invariants; separately prove E1-full Core/Persistence integration, Android behavior and output geometry fidelity. |
| **E2-WP-001 — Text model, shaping & measurement** | **P0.** Core exam content; measurement/BiDi errors propagate into Page Flow and PDF. | **Partially Ready.** | **L; medium.** | **G4**; parallel with engine foundations; early contract with PF/PDF. | High; text measurement feeds pagination and final output. | Arabic shaping, fonts, BiDi, framework-neutral contracts and Flutter/PDF equivalence need evidence. | Pass representative Arabic/English/mixed corpus for shaping, measurement, edit/save/restore and editor/PF/PDF comparison; record tolerances and gaps. |
| **E3-WP-001 — Mathematics & Matrix** | **P1 Gate / P2 Full.** Early feasibility reduces technology/scope risk; full value depends on proof. | **Not Ready** full WP. **E3 Gate: Partially Ready; E3 Full: Not Ready.** | **L–XL; low.** | **G3 E3/E5 feasibility gates**; independent parallel PoCs. | Near-critical; late infeasibility may force parser/renderer redesign, but gate does not block unrelated engines. | Parser/renderer, corpus, offline, performance, Android/PDF proof incomplete; CAS deferred, WebView not mandatory. | Gate PoC proves editable structured source, parser/renderer, matrices, validation, round-trip, offline, device/performance and PDF; record go/no-go before Full. |
| **E4-WP-001 — Geometry semantics** | **P1.** Enables semantic geometry/constraints and prevents E1 Canvas ownership drift. | **Partially Ready.** | **M; low-to-medium.** | **G4**; parallel with E1/E2/E6/E7-001 after coordinate contracts. | Medium; specialized editing/output depends on semantic correctness. | E1 owns coordinate transforms; 3D deferred (MS-065). | Define supported 2D shapes/relations/constraints; test properties, validation, resize, save/restore and output. |
| **E5-WP-001 — Chemistry** | **P1 Gate / P2 Full.** Curriculum and renderer feasibility must precede full Release One commitment. | **Not Ready** full WP. **E5 Gate: Partially Ready; E5 Full: Not Ready.** | **L; low.** | **G3**; independent of E3 Gate and parallelizable. | Near-critical; late curriculum/renderer failure causes scope/technology rework; gate does not block generic foundations. | Approved C1–C4/F1–F4; curriculum and renderer proof incomplete; JSME/WebView not mandatory. | Gate validates representative curriculum, structured formula/equation semantics, renderer, validation, round-trip, offline/device and PDF; records explicit go/no-go within approved scope. |
| **E6-WP-001 — Asset identity & lifecycle** | **P0.** References span questions, import, persistence and output; failure risks data loss/broken links. | **Partially Ready.** | **L; medium-low.** | **G4**; parallel with Core/Persistence/PDF Import; early identity/recovery contracts. | High; asset identity is a convergence dependency for import, restore and exact-snapshot output. | E6 owns asset semantics; Persistence storage mechanics; PDF import extraction. No assumed global DB/filesystem atomicity. | Prove path-independent identity, reference integrity, safe deletion/retention, integrity checks and missing/corrupt/moved-asset recovery. |
| **E7-WP-001 — Question model & builder** | **P0.** Logical identity underpins grades, movement, continuation and table containment; rework propagates. | **Partially Ready.** | **L; medium-low.** | **G4**; parallel with E1/E2/E6/Core; feeds G6. | High; identity is upstream of E7-002 and partially preferred for E7-003. | E7 owns question identity; E2 text semantics. Preserve G-approved partial/preferred and integration links to E7-002/E7-003. | Prove identity/structure through create, edit, insert, move, version, save and restore; preserve grade/table references. |
| **E7-WP-002 — Exam management & Grade Grid** | **P1.** Direct teacher value; depends on question identity, grades and pagination. | **Partially Ready.** | **L; low-to-medium.** | **G6 Workflow/PF/PDF/table/template/teacher**; metadata/UI can progress while contracts integrate. | Medium-high; identity and page/grade rules affect workflow acceptance. | **MS-040** grade-row catalog; **MS-072** fourth-page/21-question cap; **MS-073** grade-entry/blank-template issue. Local only. | Prove metadata/grade associations survive save/restore; validate supported rows/aggregates; settle MS-040/072/073 before locking affected behavior; test multi-page identity. |
| **E7-WP-003 — Tables, controls & previews** | **P1.** Provides table editing/previews; containment and preview/output mismatch risk rework. | **Partially Ready.** | **M; medium-low.** | **G6**; table UI parallel with E7-001 contract; preview integration with PF/PDF/TPL. | Medium; table containment and final-output consistency are convergence points; unrelated controls can proceed. | **MS-071** numeric aggregation. E7-001 → E7-003 is integration, not blanket predecessor gate. | Prove rows/columns/cell modes/controls/previews and table-in-question containment; match preview to final output; settle MS-071 only before aggregation. |
| **TCH-WP-001 — Teacher editing operations** | **P1.** Direct workflow value; must preserve asset/question/text ownership and reversibility. | **Partially Ready.** | **L; low.** | **G6**; individual slices parallel with E2/E6/E7; integration with Core/CH/Persistence. | Medium; late workflow failures delay teacher acceptance/LEG parity. | Exactly three F-recorded operations; do not take over engine semantics. | Separately prove image edit, whole-question move and text zoom preserve identity/references, accepted save/restore and required Undo/Redo. |
| **SYS-DC-WP-001 — Document Core** | **P0.** Authoritative acceptance boundary; ambiguity risks multiple sources of truth and broad data rework. | **Partially Ready.** | **XL; low.** | **G5 Shared-system foundations**; parallel with CH/Persistence after lifecycle contracts. | Very high; central acceptance bottleneck for complete document workflows. | Core owns validation/acceptance, not engine rules, storage or History; specs are not production acceptance. | Vertical slice proves candidate identity → validation → accept/reject → immutable accepted snapshot; invalid candidates rejected and no engine bypasses Core. |
| **SYS-CH-WP-001 — Command & History** | **P1.** Reversible changes protect editing and coordinate accepted changes; ambiguity propagates. | **Not Ready.** | **L; low.** | **G5**; parallel with Core/Persistence after lifecycle contracts. | High; affects editing workflows and Core/Persistence convergence. | Production status remains hold; IG-01–IG-08 not evidenced closed. CH owns lifecycle/history, not acceptance or durable storage. | Close and evidence IG-01–IG-08; test execute/reject/cancel/undo/redo, accepted-state publication, ordering and crash/recovery with Core/Persistence. |
| **SYS-PER-WP-001 — Persistence** | **P0.** Durable exam data/recovery are high-consequence; failures lose work or desynchronize assets. | **Partially Ready.** | **XL; low.** | **G5**; parallel with Core/CH/E6; early joint recovery contracts. | Very high; durable commit/recovery are central to accepted-state proof. | Revision/CAS, transactions, backup/restore, asset consistency and license-independent data. MS-068 affects licensing Offline Grace only. | Test crashes at acceptance/commit/history boundaries; prove revision consistency, backup/restore, asset reconciliation and data access independent of entitlement; no assumed global transaction. |
| **SYS-PF-WP-001 — Page Flow** | **P0.** Converges text measurement, page geometry and question semantics; pagination defects propagate to output. | **Partially Ready.** | **L; medium-low.** | **G6**; generic pagination parallel with E1/E2/E7; early PDF/specialized-engine integration. | Very high; content/measurement/output convergence point. | **PF-CF-01–09; PF-E6 (conditional)**. MS-072 applies only to global fourth-page/21-question cap. | Close PF-CF-01–09 and conditionally verify PF-E6 against its trigger/evidence; prove overflow, continuation, reflow and identity/order/content preservation; resolve MS-072 only before enforcing global cap. |
| **SYS-PDF-WP-001 — PDF import/output/print** | **P1.** Essential import/export/print; exact accepted snapshot/resource consistency is high risk. | **Partially Ready.** **PDF Import** is bounded parsing/extraction; **PDF Output/Print** not ready for acceptance pending Core/PF/text/geometry/assets. | **XL; low.** | **G6**; Import parallel with E6/Persistence/Core; renderer work parallel, acceptance converges with PF/E1/E2/E6/TPL. | High; output is downstream convergence; durable import is near-critical. | Import and Output are separate, not assumed serial. MS-073 affects only relevant grade/blank-template behavior; device/printer proof needed. | Import: prove parse/extract → E6 identity → Core acceptance → durable restore. Output: prove exact snapshot/resource identity, A4/PF/text/template fidelity, Android handoff and physical print comparison. |
| **TPL-WP-001 — Protected template & page settings** | **P1.** Protects school-paper consistency; theme/template conflation causes visual rework. | **Partially Ready.** | **L; medium.** | **G6**; parallel with UI/PF/PDF; joint non-interference tests. | Medium-high; geometry/settings affect pagination and final paper, not unrelated engines. | **MS-046** constrained header editing; **MS-073** blank handwriting template. App theme remains separate. | Prove geometry/positions and global settings across pages, save/restore and PDF/print; resolve MS-046/073 only for affected behaviors. |
| **LEG-WP-001 — Legacy impact & parity** | **P1 L1 / P2 L2.** L1 finds adaptation/rework early; broad parity requires target workflows and evidence. | **Partially Ready** overall. **LEG-L1 Partially Ready; LEG-L2 Not Ready** for parity acceptance. | **XL; low.** | **G7 Legacy/governance**; L1, available L2 cases and evidence-matrix prep can overlap; L1 is not blanket prerequisite for every L2. | High near exit; L2 and owner evidence converge across many WPs. | Multi-owner scope; do not copy legacy implementation or violate V5; do not repeat parity work without a gap. | L1 maps impact/adaptation. L2 requires comparable baseline/target scenario, expected behavior, evidence, uncovered cases and teacher acceptance per available workflow. |
| **INF-REL-WP-001 — Remote release/update** | **P0 (مشروط: بوابة قبل أول APK عام؛ مستقل عن بوابة GOV-WP-002 لدخول Phase 3).** Mandatory public-release gate; signing/policy/install failure blocks distribution and risks data. | **Not Ready.** | **L; low-to-medium.** | **G2 Remote Release & Update**; independent of UI/engine gates; service and Android client can parallelize. | Separate release-critical path; delay blocks first public APK, not Phase 3 entry or unrelated engines. | Hosting/service owner, credentials, signing-key custody/continuity, APK integrity, installer consent, recovery/device coverage. Not licensing. | Prove secure policy, package/hash/signature identity, key continuity/recovery, consent, official installer handoff, post-install version and failure recovery/data preservation on supported devices. |
| **INF-LIC-WP-001 — License Center** | **P2.** Commercial/admin capability; should not block foundational editing; entitlement must not own/delete exam data. | **Not Ready.** | **XL; low.** | No dedicated G group; separate service stream coordinated with Persistence/G7 evidence. | Not on core accepted-document path; may become commercial-launch dependency if later authorized. | **MS-068** Offline Grace; CSPRNG/HMAC, rate limits, Keystore/device identity, key rotation, audit, secrets and hosting. | Prove activation/redemption, entitlement lifecycle, key rotation/audit, offline policy/dashboard; settle MS-068 before duration lock; prove expiry never deletes/corrupts exam data. |
| **GOV-WP-001 — Phase 2 exit evidence** | **P1.** Required for credible exit; evidence collection cannot substitute for implementation/acceptance. | **Not Ready for exit decision.** | **M; low-to-medium.** | **G7**; evidence matrix/collection runs alongside WPs; final assessment depends on evidence. | Very high at exit; evidence convergence may delay gate after individual work completes. | Needs direct evidence for Core/CH/Persistence, engines, E3/E5 gates, PDF, LEG and teacher acceptance. | Link each criterion to owner WP, artifact/test, date/version, exact coverage, gaps and acceptance; reject documentation-only or single-device overclaims. |
| **GOV-WP-002 — Phase 3 entry / paid-launch separation** | **P3.** Future owner-controlled governance; no present authorization or complete Phase 2 evidence. | **Partially Ready** for gate definition; not ready for gate decision. | **M; medium.** | **G7**; criteria prep parallel with GOV-001; decision depends on later evidence/owner approval. | Not a current implementation predecessor; downstream transition gate. | Requires Phase 2 exit evidence and explicit owner approval. Paid launch and INF-REL gate remain separate. | Present complete Phase 2 evidence and separate entry/paid-launch assessments; obtain explicit owner decision before Phase 3. |
| **UI-WP-001 — Central Theme, Settings & navigation** | **P0.** Owner-directed UI-first priority and direct teacher value; ownership errors can contaminate template/PDF. | **Partially Ready.** | **M; medium.** | **G1 UI-first**; independent of engine feasibility/shared-system streams within scope. | Not a core document-data predecessor; early delivery reduces user-facing friction; non-interference integration with TPL/PDF required. | Do not absorb paper-format, question-management or editor controls; preserve agreed navigation/order and ownership. No new device validation claimed. | Prove Light/Dark/System, central theme, Settings/navigation and no duplicate controls; theme changes must not mutate document geometry, protected template or PDF across supported Android configurations. |

## 3. Five sub-work boundaries

These remain slices within the 22 existing WPs, not additional WPs or phase assignments.

| Parent WP | Slice | Readiness | Boundary / acceptance |
|---|---|---|---|
| E1-WP-001 | **E1-min** | Partially Ready | Bounded page/canvas minimum; prove geometry and interaction. Does not prove production integration. |
| E1-WP-001 | **E1-full** | Not Ready | Broader engine and production integration; needs Core/Persistence and Android/output evidence beyond minimum. |
| E3-WP-001 | **E3 Gate** | Partially Ready | Independent bounded feasibility PoC and explicit go/no-go. |
| E3-WP-001 | **E3 Full** | Not Ready | Full mathematics/matrix capability only after gate evidence and scope decision. |
| E5-WP-001 | **E5 Gate** | Partially Ready | Independent curriculum/renderer feasibility within approved C1–C4/F1–F4. |
| E5-WP-001 | **E5 Full** | Not Ready | Full Release One capability only after gate evidence and scope decision. |
| LEG-WP-001 | **LEG-L1** | Partially Ready | Architectural impact/adaptation assessment; no implementation/parity claim. |
| LEG-WP-001 | **LEG-L2** | Not Ready | Comparable functional parity and teacher acceptance, incrementally by available target workflow. |
| SYS-PDF-WP-001 | **PDF Import** | Partially Ready | Parsing/extraction may start separately; acceptance requires E6 identity and Core/Persistence. |
| SYS-PDF-WP-001 | **PDF Output/Print** | Not Ready for acceptance | Acceptance needs exact accepted snapshot/resource identity, PF/text/template fidelity, Android handoff and printer evidence. |

## 4. Bounded slices that may be considered for conditional start

**No full WP currently Ready.** Following a separate execution authorization and resource confirmation, bounded candidates are:
1. UI-WP-001 central theme/settings/navigation only.
2. E1-min validation/completion, without claiming E1-full.
3. E3 Gate and E5 Gate as independent PoCs.
4. LEG-L1 and independent L2 scenarios whose target behavior exists.
5. PDF Import parsing/extraction, with E6/Core/Persistence acceptance retained.
6. Early contract/vertical-slice work across Core, CH and Persistence; not production acceptance.
7. Generic Page Flow work not dependent on MS-072's global cap.

These are not an execution order, authorization or evidence that resources are available.

## 5. Six pending decisions — localized impact

All remain **Pending Decision**; none is inferred or a blanket blocker.

| Decision | Affected WP slice(s) | Exact unresolved condition | Not blocked |
|---|---|---|---|
| **MS-040** | E7-WP-002 | Final grade-row catalog/range before locking affected grid catalog. | Other exam metadata and unrelated E7 workflows. |
| **MS-046** | TPL-WP-001 | Whether constrained header text/font/size editing is included, before that slice. | General protected-template/page settings. |
| **MS-068** | INF-LIC-WP-001 | Offline Grace duration before fixing duration policy. | Other licensing security/admin; Persistence remains license-independent. |
| **MS-071** | E7-WP-003 | Numeric aggregation semantics before implementing aggregation. | Table structure, cell modes, controls and unrelated previews. |
| **MS-072** | E7-WP-002; SYS-PF-WP-001 | Fourth-page/21-question global cap before enforcing it. | Generic pagination and supported multi-page workflows. |
| **MS-073** | E7-WP-002; TPL-WP-001; SYS-PDF-WP-001 | Grade-entry location and blank-handwriting-template conflict are distinct questions; settle affected behaviors separately. | Unrelated exam/template/PDF workflows and UI-WP-001. |

## 6. Resource and execution-capacity gaps requiring owner confirmation

G's parallel groups are opportunities, not proof of concurrency. No headcount, assignment, calendar or access is assumed.

| Resource / capability | Affected WPs | Owner confirmation required |
|---|---|---|
| Flutter engineers, UI/RTL design review | UI, E1, E7, TCH, TPL | Named capacity, experience, availability and acceptance owner. |
| Document/domain architecture and data/recovery engineering | Core, CH, Persistence, E6, E7 | Accountable owners for acceptance, command lifecycle, storage, migration and recovery. |
| Arabic text/Unicode/BiDi/typography expertise | E2, PF, PDF | Specialist review, corpus and font/test data. |
| Mathematics and chemistry reviewers | E3, E5 | Curriculum reviewers, representative cases and parser/renderer expertise. |
| Android test-device coverage (representative teacher phones) | UI, E1, E3, E5, PDF, INF-REL | Actual devices/OS/OEM coverage, availability and test owner; Run #1967 is not broad coverage. |
| Physical printer and paper test setup | PDF, TPL, PF | Printer access, A4/paper settings, test cases and acceptance owner. |
| Hosting/backend environments and operations | INF-REL, INF-LIC | Service owner, environment, budget, monitoring, backups, incident response and credentials. |
| Signing keys and release security | INF-REL | Custodian, protected backup, continuity/rotation procedure, access policy and recovery drill. |
| Security/cryptography expertise | INF-REL, INF-LIC | Named reviewer/operator for keys, policy integrity, audit, rate limiting and secret isolation. |
| Teacher/user acceptance capacity | E7, TCH, TPL, LEG | Representative teachers, scenarios, review windows and acceptance criteria. |
| Actual team concurrency | All groups | Named people, allocation, calendars, competing commitments and feasible number of parallel streams. |

## 7. Reassessment and estimate rules

1. Reassess priorities when dependencies, evidence, risks, constraints, owner decisions or release objectives change.
2. Revisit F size/confidence only when new scope, feasibility, integration or resource evidence materially changes the estimate; preserve F baseline and record the reason for any later revision.
3. Size is relative effort, **not duration**. No person-days, dates or schedule are inferred.
4. G's critical path is **structural, not a time-based schedule**. A duration-loaded path requires validated estimates, assigned resources and calendars, which are unavailable.
5. Parallel groups show potential concurrency only, not actual staffing/device/service availability.
6. High priority does not imply Ready; a startable slice does not make its parent WP Ready.
7. Pending decisions remain local to their recorded slices.
8. No WP is assigned to Phase 2/3/4; Phase 4 is neither defined nor approved.

## 8. Stage H gate self-check

| §H criterion | Result | Evidence / limitation |
|---|---|---|
| All 22 WPs have reasoned preliminary priorities | **Pass** | Matrix states value, downstream capability, architecture/data/rework or release/critical-path rationale. |
| Priority separated from readiness | **Pass** | Separate columns; no full WP classified Ready. |
| No Ready without essential prerequisites | **Pass** | All 22 are Partially Ready or Not Ready; slices are separated from parent status. |
| Every non-ready WP has a verifiable condition | **Pass** | Row-level conditions and explicit gate-dependent slices. |
| F sizes/confidence reviewed without unsupported changes | **Pass** | F estimates retained; five boundaries clarify readiness without invented sizes. |
| G parallelism applied without assuming capacity | **Pass** | Seven groups applied; INF-LIC has no dedicated G group; capacity remains unverified. |
| Structural critical-path impact addressed | **Pass** | Each row identifies structural delay impact; no time schedule claimed. |
| Six pending decisions remain localized | **Pass** | MS-040/046/068/071/072/073 mapped only to affected slices. |
| Resource/capacity gaps identified | **Pass with documented information gap** | Required categories listed; named staff, Android devices, printer, hosting and signing-key access unverified. |
| Reassessment and estimation limits explicit | **Pass** | Reassessment rule; relative size and structural-path caveats. |
| No final phase allocation, Phase 4 or implementation inferred | **Pass** | Explicit non-decision boundary. |

**Stage H submission:** READY FOR CLOSURE-GATE REVIEW — awaiting Project Owner approval. This self-check is the preparation-stage assessment, not owner closure approval. Do not begin Stage I, create final phase distribution, define/approve Phase 4 or start implementation without separate explicit authorization.
