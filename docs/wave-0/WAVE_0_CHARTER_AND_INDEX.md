# Wave 0 — Charter & Index

## 1. Document control

| Field | Value |
|---|---|
| Status | CLOSED — PASSED: Contractual Reconciliation Baseline (Wave 0 Closed); no implementation authorization |
| Planning authority | `V1.1 — Owner Approved Planning Baseline` |
| Base branch / commit | `docs/noon-roadmap-v1` / `49b3a7d2fea105462a0fd02b789bb92774307a45` |
| V1.1 roadmap blob | `a043016927b355751b1af51f8fa7ee6907977ba6` |
| V1.1 change-register blob | `e45a53ae5d294d96ced7ebac67420ec7b96c21f7` |
| V5 source pin | `fix/v5-master-architecture-review:docs/architecture/NOON_MASTER_ARCHITECTURE_V5_INDEPENDENT_SOURCE.md` — `cabce9176060b4799c65f2238844fc544d2251cb` |
| FAR source pin | `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` — `9b03b6507059254298ce3b4666e7192ed2a541d5` |
| Stage G source pin | `docs/roadmap-preparation-package:docs/roadmap-preparation/INTEGRATION_DEPENDENCY_EARLY_VALIDATION_MAP.md` — `2934e4c80d94355c4556f99c7ac484a8c65ffe5c` |

This charter is derived from V1.1 only. V5 supplies architectural ownership; FAR and Stage G supply the pinned functional and contractual inputs explicitly carried forward by V1.1. This document does not supersede or amend any of them.

## 2. Purpose and hard boundary

Wave 0 prepares and reconciles cross-owner behavioral contracts, identifies unresolved decisions and assigns the evidence needed to decide them. It is documentation and contract preparation only.

**Not authorized in Wave 0:** implementation, source-code changes, API/schema/storage freeze, migrations, tests or test execution, CI, builds/APK, device execution, PRs, merges, or production changes. No class names, concrete API signatures, schema fields, storage technology, transaction protocol, or implementation sequence are selected by this charter.

The IG-08 register remains a reconciliation instrument, not an API, frozen schema, implementation specification or stand-alone pass certificate. The owner closure decision is recorded separately in `IG-08_CLOSURE_DECISION_RECORD.md`. Closure applies only to the Wave 0 / IG-08 contractual reconciliation baseline; it does not pass implementation or test gates.

## 3. Workstreams

### Workstream 1 — Critical path: Core ↔ Persistence ↔ Command & History ↔ E6

**Purpose:** reconcile the behavioral boundaries needed for a coherent accepted-document lifecycle and for the IG-08 pre-freeze gate.

Coverage:
- IG-08's seven concrete boundaries listed in §4.2 of the approved V1.1 roadmap.
- Inputs from IG-01…IG-07, retained as separate mandatory, OPEN, non-bypassable implementation/acceptance gates.
- The seven unresolved questions in Stage G §3: uncertain commit/PDF behavior; crash between acceptance and durable persistence; interruption among Commit, result delivery and History publication; database/filesystem non-atomicity and recovery; exact snapshot/resource identity; Arabic/English/mixed-text measurement tolerance and corpus; and question continuation identity/order/content invariants.
- Ownership separation: Document Core owns final candidate acceptance; Persistence owns durable storage, revisions and recovery; Command & History owns operation/history lifecycle and coordination; E6 owns asset identity and lifecycle semantics. Each engine retains its own domain semantics and inverse/replay contribution.

**Boundary:** CH-L1 remains `PHASE HOLD` until Core-L1 is technically closed in implementation and separate explicit owner authorization is granted. Contract preparation does not lift that hold.

### Workstream 2 — Engines and Page Flow: E1 / E2 / E7 / Page Flow

**Purpose:** prepare the cross-engine contracts needed for page geometry, text measurement, question semantics, pagination, continuation and output hand-off without deciding unresolved behavior by implication.

Carry-forward status is fixed:
- `PF-CF-01…PF-CF-09`: **OPEN**.
- `PF-E6`: **CONDITIONAL / PROVISIONAL**; no direct or mediated resource route is approved here.
- `REQ-Q-005`: **PROPOSED** only; no question-splitting or teacher-directed movement policy is approved by this charter.
- `REQ-TEXT-005`: contract and acceptance implications only in Wave 0; feature implementation remains Level 3 in Wave 5.
- `REQ-TEXT-006`: **Approved — verify**.
- `REQ-TEXT-003` and `REQ-TEXT-004`: **Proposed**.

V5 ownership remains distinct: E1 owns page/canvas coordinates and workspace geometry; E2 owns text shaping and measurement; E7 owns question identity, hierarchy and semantic order; Page Flow owns visual distribution, overflow and continuation while preserving owner-issued semantics. PDF & Print owns final output and printing. A coordinating system does not acquire another owner's semantics.

### Workstream 3 — Independent parallel preparation

These contract/design activities may proceed concurrently with Workstreams 1 and 2; they do not bypass IG-08 or imply implementation authorization.

- **E3 Gate:** define the representative mathematics/matrix corpus, bounded feasibility questions, proof-of-concept protocol and explicit gate exit evidence. No decision to proceed to the full engine is implied.
- **E5 Gate:** define the approved C1–C4 / F1–F4 boundaries, curriculum corpus plan, renderer feasibility questions and explicit gate exit evidence. No decision to proceed to the full engine is implied.
- **UI-WP-001:** prepare theme, settings and application-navigation ownership contracts. Keep application theme separate from paper/template geometry and PDF semantics.
- **INF-REL-WP-001:** prepare secure release/update policy, signing continuity and Android official-installer hand-off contracts. Its gate remains independent and mandatory before the first public APK.
- **TPL-WP-001:** prepare protected-template and page-geometry boundaries, including separation from application theme.
- **INF-LIC ↔ Persistence:** prepare a bounded early proof of entitlement/data separation for W2/W3. Persistence remains responsible for exam-data durability; License Center owns entitlement. The early proof does not wait for full License Center implementation and does not resolve MS-068 or MS-069.

## 4. IG-08 gate

### 4.1 Entry criteria

Wave 0 work may begin from the approved V1.1 planning baseline and the live source pins recorded above. Before any individual contract is treated as ready for owner decision, it must:
1. identify the relevant V5 responsibility owner(s), consumers and cross-boundary hand-offs;
2. cite the governing V1.1/FAR/Stage G source pin and exact section or requirement;
3. state the decision still required without presupposing its answer;
4. describe material failure/recovery cases and the evidence needed to distinguish outcomes;
5. preserve all pending decisions, conditional/proposed statuses and explicit holds.

### 4.2 Seven pre-freeze boundaries

IG-08 must reconcile all seven boundaries from V1.1 §4.2:
1. candidate and exact admission receipt;
2. revision/CAS and commit linearization;
3. AssetId/reference staging, commit/finalization and compensation;
4. question identity and inverse/replay contribution;
5. page identity and fragment/overflow semantics;
6. PDF Import/Output snapshot and resource contracts;
7. deletion and multi-document restore lifecycle boundaries.

### 4.3 Exit criteria — no implied pass

IG-08 may be submitted for an explicit pass/fail decision only after all applicable cross-owner reconciliation is documented, including:
- signed-off interface/ownership reconciliation by the accountable owners;
- a traceable disposition for every boundary and each of the seven Stage G questions, including unresolved items explicitly retained with an owner and next decision/evidence;
- contract test cases and required failure/recovery evidence defined (not necessarily executed in Wave 0);
- identified producer, consumer and no-bypass boundaries;
- an explicit recorded IG-08 pass/fail decision.

A draft, unsigned table, proposed interface, or CI result that does not exercise reconciled boundaries is not evidence of implementation/test acceptance. The Project Owner's explicit closure decision is recorded in `IG-08_CLOSURE_DECISION_RECORD.md` as **PASSED — Contractual Reconciliation Baseline (Wave 0 Closed)**. This contractual closure does not itself authorize API/schema/storage freeze, implementation merge, or execution work; those require their own applicable evidence and explicit authorization.

IG-01…IG-07 remain separate OPEN implementation/acceptance gates even after any future IG-08 pass. IG-08 does not close them.

## 5. Practical resource attestation — owner-reported operating model; final confirmation pending

**Current operating model (owner-reported):** one owner manages the project from an Android phone; there is no project team and no local computer. Builds and automated tests run in the cloud through GitHub Actions CI, with APK extraction performed in the cloud. The owner's physical Android phone is the initial device for hands-on testing; multi-device coverage is not currently attested.

The table records the actual operating model stated by the owner. It does not imply that pending infrastructure, custody, specialist support or physical equipment already exists. Final owner confirmation remains **Pending** for every item requiring setup, access evidence or a readiness decision.

| Resource class | Specific resource / model / capability | Named accountable contact | Availability / access evidence | Constraints / lead time | Owner confirmation |
|---|---|---|---|---|---|
| Project operating model | Single owner operating from an Android phone; no team and no local computer | Project owner | Owner-reported operating arrangement | Single-owner capacity; no local workstation | Pending |
| Build and automated-test infrastructure | Cloud execution through GitHub Actions CI; APK extraction is cloud-based | Project owner | Owner-reported current workflow | Workflow permissions, quotas and artifact retention must be verified when needed | Pending |
| Physical Android test devices | Owner's Android phone for initial physical-device testing | Project owner | Owner-reported availability of the initial test phone | Multi-device/device-matrix coverage: Pending | Pending |
| Real printer(s) and consumables | No locally confirmed physical printer. Proposed Wave 4 alternative: print the PDF at a print shop/library | Project owner | Local printer availability not confirmed; alternative is proposed only | Print-shop/library access, cost and scheduling: Pending | Pending |
| Hosting / distribution service owner | Not confirmed | Pending | Pending | Hosting, distribution access and operational ownership: Pending | Pending |
| Signing-key custodian and controlled signing access | Not confirmed | Pending | Key existence, custody, backup and controlled access not attested | Signing-key continuity and recovery readiness: Pending | Pending |
| Specialized mathematics / matrix expertise | Not confirmed | Pending | Pending | Availability and engagement: Pending | Pending |
| Specialized chemistry / curriculum / renderer expertise | Not confirmed | Pending | Pending | Availability and engagement: Pending | Pending |
| Arabic / English typography and text-measurement expertise | Not confirmed | Pending | Pending | Availability and engagement: Pending | Pending |
| PDF / print validation expertise | Not confirmed | Pending | Pending | Availability and engagement: Pending | Pending |
| Android release / security expertise | Not confirmed | Pending | Pending | Availability and engagement: Pending | Pending |

## 6. Explicitly open — not decided by Wave 0

The following remain open and must not be silently resolved in these documents:
- `MS-040`, `MS-046`, `MS-068` (including supporting `MS-069`), `MS-071`, `MS-072`, and `MS-073`.
- The conflict between `LEG-WP-001` bounded L1/L2 and `V0.3 §6.2`.
- The `Dynamic Grade Grid` conflict with `V0.3` line 640.
- `Phase 4`, including `MS-062`, `MS-064`, and `MS-065`.
- All Stage J §9 exceptions.
- `PF-CF-01…PF-CF-09`, `PF-E6`, `REQ-Q-005`, and the text requirement statuses stated in Workstream 2.
- `IG-08`: **PASSED — Contractual Reconciliation Baseline (Wave 0 Closed)** only; this does not close `IG-01…IG-07` or any implementation/acceptance gate.

No owner decision, V0.3 conflict, Phase 4 allocation, or Stage J exception is resolved by recording it here.

## 7. Index

| Artifact | Purpose | State |
|---|---|---|
| `WAVE_0_CHARTER_AND_INDEX.md` | Scope, three workstreams, entry/exit gate, resource attestation and preserved open decisions | This charter |
| `IG-08_CONTRACT_RECONCILIATION_REGISTER.md` | Row-level owner reconciliation and evidence register | Wave 0 / IG-08 contractual baseline PASSED by owner; 14 engineering-decided rows retain gate-evidence status; 16 rows remain OPEN and mapped to unexecuted test plan |
| `IG-08_BATCH_1_ENGINEERING_DECISIONS.md` | Seven Batch 1 behavioral contract decisions; test/gate evidence pending | Engineering decisions retained; no implementation/test gate pass implied |
| `IG-08_BATCH_2_ENGINEERING_DECISIONS.md` | Seven Batch 2 behavioral contract decisions; test/gate evidence pending | Engineering decisions retained; no implementation/test gate pass implied |
| `IG-01_07_AND_PF_CF_TRACEABILITY_TEST_PLAN.md` | Traceability and planned contract cases for IG-01…IG-07 and PF-CF-01…09 | 16 rows mapped; tests not executed; no Pass claimed |
| `WAVE_0_WORKSTREAM_3_INDEPENDENT_CONTRACTS.md` | Independent behavioral boundaries, PoC gates, exit evidence and single-owner branch strategy for Workstream 3 | Contract preparation recorded; no PoC/tests executed |

| `IG-08_CLOSURE_DECISION_RECORD.md` | Explicit owner decision, closure baseline HEAD, remaining open gates, unresolved decisions and authorization limits | PASSED — Contractual Reconciliation Baseline (Wave 0 Closed); no Wave 1 authorization |

---
**Wave 0 status:** **CLOSED — PASSED: Contractual Reconciliation Baseline (Wave 0 Closed).** Implementation and test gates remain separately open.
