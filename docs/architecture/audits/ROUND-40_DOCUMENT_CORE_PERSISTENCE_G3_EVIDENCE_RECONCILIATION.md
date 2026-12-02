# ROUND-40 — Document Core / Persistence / G3 authority and evidence-boundary reconciliation

**Project:** Exam Editor Pro  
**Target inventory:** Phase 2–3 Comprehensive Decision & Feature Inventory  
**Round:** 40  
**Date:** 2026-12-03  
**Status:** Completed bounded source-pin and cross-document authority reconciliation; inventory remains open  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `phase-2-engine-map` (except SRC-NEW-045, pinned to exact PR #2 head)

## 1. Scope and method

This round re-fetched seven primary build-repository source objects and checked their blob SHA values against the inventory ledger. It then reconciled their current dispositions across Document Core, Persistence, the consolidated engines/shared-systems register, the G3 inverse/replay worksheet, the font inventory and the owner-approved grade-grid acceptance matrix.

The audit is bounded to these source objects. It does not recursively re-fetch every linked source, re-run CI, inspect every production route, or adjudicate the entire semantic candidate pool.

## 2. Exact source-pin results

**7/7 source pins matched the recorded blob SHA.**

| Source ID | Ref | Path | Returned blob SHA | Result |
|---|---|---|---|---|
| SRC-NEW-013 | `phase-2-engine-map` | `docs/architecture/PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `f0e5b129fb36b86831089dc04b04559da2219208` | MATCH |
| SRC-NEW-014 | `phase-2-engine-map` | `docs/architecture/PHASE-2_DOCUMENT_CORE_THREE_LEVEL_BOUNDARY_AND_CLOSURE_ADJUDICATION.md` | `d0a5446ace823494d59c57b4bd98e849996a6cf9` | MATCH |
| SRC-NEW-067 | `phase-2-engine-map` | `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `fad9d8e21d58418df06087683ca045885ad5de95` | MATCH |
| SRC-NEW-087 | `phase-2-engine-map` | `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md` | `0c05bbcf59b5ef512bd2175f55d78107f4e82e90` | MATCH |
| SRC-NEW-104 | `phase-2-engine-map` | `docs/architecture/PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md` | `4a1764f211481951f73dbaf1831a1a1ceffd8916` | MATCH |
| SRC-NEW-106 | `phase-2-engine-map` | `FONT-INVENTORY.md` | `a81727fc1c0c0fbeb834708e10b6abf2986efa32` | MATCH |
| SRC-NEW-045 | PR #2 exact head `1b16ea901506bfaf7c35c567cef6df52904bac42` | `docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md` | `274399d4c939f25b643c259b48ad95737973e5b8` | MATCH |

**Important source-record distinction:** SRC-NEW-068 is the pointer-only former standalone seven-engine register. SRC-NEW-067 is the current consolidated 10,903-line register: seven-engine audit §§1–55 and five-shared-system audit §56. Do not cite the pointer file as though it contains the detailed audit.

## 3. Document Core — planning handoff is complete; technical levels are not

SRC-NEW-013 and SRC-NEW-014 are consistent and must be read together.

### 3.1 Implementation-definition matrix (SRC-NEW-013)

The matrix is explicitly a final execution-planning handoff, not a new product approval, physical schema, API specification, implementation authorization or production-acceptance declaration.

Key controls:
- The 44 criteria are 14 L1 + 20 L2 + 10 L3 proposal-only domains. The historical 38-family-to-44-criterion mapping remains NOT ESTABLISHED; no missing work packages may be inferred.
- Requirements states are preserved exactly: REQ-DATA-001…004 PROPOSED; REQ-DATA-005 APPROVED + VERIFY; REQ-DATA-006 APPROVED — PLANNED; REQ-LEGACY-001/002/004 APPROVED; REQ-LEGACY-003 PROPOSED.
- C-L2-A…E are approved scope boundaries only and remain OPEN; they are not five additional Core deliverables.
- Core's logical envelope, sole admission authority, candidate receipt/fingerprint handshake, identity/graph integrity, schema/version policy, typed payload integration and lifecycle hand-offs are defined at planning level.
- Core, Persistence, Command & History, E1–E7, E6, Page Flow and Backup Restore retain distinct ownership. The matrix explicitly forbids using planning completion to infer a physical schema/API or implementation authorization.
- The audit is sufficient for execution planning; further Core audit expansion is stopped absent material new evidence. This is not technical closure.

### 3.2 Independent three-level adjudication (SRC-NEW-014)

The six-round planning deliverable is COMPLETE (6/6), but its technical dispositions are:
- Document Core: **OPEN — NOT CLOSED**.
- L1: **NOT MET**.
- L2: **NOT MET**.
- L3: **NOT ASSESSABLE AS APPROVED SCOPE** (proposal-only; no inferred release obligation).
- C-L2-A…E: **OPEN**.
- OER-DC-01…13: PREPARED — NOT ISSUED.
- Physical contract/API/schema details: NOT ESTABLISHED / DEFERRED.
- Executed test, CI, device, restore, PDF and print evidence: NOT PERFORMED / NOT EVIDENCED in that adjudication.
- Command & History remains PHASE HOLD.

The 38-to-44 historical mapping remains a bounded traceability exception, not permission to invent criteria or expand scope.

**Interpretation:** “Core audit complete for execution planning” and “Core technical L1/L2 complete” are different statements. Only the former is true.

## 4. Persistence — G6 audit closure is not production conformance

SRC-NEW-087's final G6 disposition is explicit:

- G0–G5 retain their bounded, separately recorded dispositions.
- G6 is **CLOSED FOR AUDIT PURPOSES ONLY**, with 9/9 formal audit criteria passing within the declared evidence boundary.
- Persistence production conformance: **NOT ESTABLISHED**.
- Executed acceptance evidence: **NOT PROVIDED / NOT RUN** under the current authorization.
- Production integration, crash recovery, migration, asset consistency, Command & History delivery, Page Flow/PDF snapshot binding and runtime acceptance remain carry-forward obligations.
- The whole-document retention/purge policy is **UNDEFINED** and requires a Project Owner decision before document-level retention/purge behavior is designed or implemented.
- The E6 30-day asset-trash policy is limited to E6-managed assets and must not be extended by inference to whole exam documents.
- G6 closure does not close Persistence implementation, any L1/L2/L3 level, Document Core, any engine, or any other shared system; it authorizes no schema, API, transaction protocol, implementation, tests, CI, APK, restore, PDF or print operation.

G4's audit exit likewise means every category has an owner and a later gate or justified deferral; it does not mean the production system has passed those behaviors.

## 5. G3 inverse/replay — distinguish project-owner decisions from engine-owner attestations

SRC-NEW-104 contains an important chronology that must not be flattened into a single “approved” status.

### 5.1 Owner-approved semantic decisions now recorded

Later G3 sections record project-owner approval for:
- E1 Page & Canvas inverse/replay semantics (Round 28).
- E2 Text semantics (Round 29).
- E3 Mathematics & Matrix (Round 30).
- E4 Geometry (Round 31).
- E5 Chemistry (Round 32).
- E6 Assets (Round 33).
- E7 Exam & Question (Round 34).
- Shared operation identity, retry and reconciliation semantics (Round 35).

These approvals establish project-level semantic direction within their stated boundaries. They are not engine-owner runtime attestations, executable inverse/replay contracts, implementation evidence or test execution.

### 5.2 Engine-owner declaration intake remains a separate gate

The worksheet's owner-response ledger and final Round 35 disposition continue to distinguish the requested engine-owner declarations from project-owner approvals. The recorded E1–E7 declaration intake remains **0/7 received** in the worksheet's defined sense.

The following shared blockers remain **OPEN / CRITICAL**:
- **BLK-CH-G3-01:** durable post-commit History Publication/recovery.
- **BLK-CH-G3-05:** Project Owner policy for unavailable History after a document commit.

Other G3 blockers remain under their recorded statuses. G3 remains **PARTIAL / IN PROGRESS — NOT MET**. The worksheet does not claim runtime Undo/Redo verification, production inverse/replay, test execution, or authorization to freeze API/payload/schema or implement.

### 5.3 Critical semantic boundary

- Engine inverse/replay creates a candidate semantic transformation.
- Document Core alone decides final ACCEPTED/REJECTED/BLOCKED admission.
- Persistence alone establishes COMMITTED / proven NOT COMMITTED / COMMIT_INDETERMINATE and durable revision.
- Command & History coordinates operation lifecycle and publication; it must not advance the history cursor before the exact Core-admitted candidate is durably committed and publication obligations are reconciled.
- E6 owns asset identity/bytes/availability; it does not invent the owning engine's semantic inverse.

Owner approval of desired outcomes does not prove this chain exists in production.

## 6. Consolidated audit register — authority and scope confirmation

SRC-NEW-067 confirms the approved architecture remains **seven functional engines plus five separate shared systems**. The five shared systems are not E8–E12 and must not be merged into the seven-engine count.

The register's §18.9 reports the documentation-only three-level/cross-boundary audit as closed after its eight outputs and 36 stable allocation IDs were indexed. Its own authorization boundary expressly says:
- technical closure is not claimed;
- no contract, interface/schema freeze, implementation, tests, builds, migration or verification authorization was granted;
- detailed system and engine audit records remain specialist sources;
- a documentation merge/audit close is not production acceptance.

The §19 per-engine four-axis audit requires separate evidence for production code, authored tests, exact executed CI/test runs, and user-facing acceptance on a named platform. A test definition or isolated PoC must not be promoted into production acceptance. This distinction is mandatory when later distributing inventory items across L1/L2/L3.

## 7. Font provenance and grade-grid source boundaries

### 7.1 SRC-NEW-106 — font inventory

The source inventories 12 TTF files extracted from the decompiled APK and records the Noto Kufi Arabic header-font match to the current Flutter family registration.

This proves file provenance and the recorded family match only. It does **not** establish licensing/redistribution rights, embedding permissions, or final typography acceptance. The earlier Round 38 licensing caveat remains active. Do not copy the font inventory into a “licensed/approved” asset state.

### 7.2 SRC-NEW-045 — owner-approved 12-item grade-grid matrix

The exact PR #2 head copy matches the recorded SHA. Its owner-attributed 12-item acceptance text and six-row physical-capacity clarification remain valid as requirement/acceptance authority within their scope, separately from PR merge/implementation state.

The matrix's own final section records a successful historical CI run with 87 tests, analyzer, isolated SQLite close/reopen diagnostic and debug APK build; no artifact was uploaded. It explicitly does **not** establish physical printer output. This historical CI result belongs to the exact recorded head/run and must not be presented as a current branch-head CI result.

The matrix controls the six normal physical template rows, seven as a theoretical Page Flow maximum, no displacement of real questions, and separation of local subtotal from whole-exam total. It does not resolve unrelated grade-entry UI location, protected handwriting-box changes, global page-count cap, or other separately open template conflicts.

## 8. Reconciliation outcome

- Seven source pins verified: 7/7 exact SHA matches.
- SRC-NEW-067 is the current consolidated register; SRC-NEW-068 is only a supersession pointer.
- Document Core's planning handoff is complete, but Core L1/L2 remain NOT MET and L3 remains proposal-only/not assessable.
- Persistence G6 and G4 closures are audit-scope closures only; production conformance and executed acceptance remain unestablished.
- Project-owner approval of E1–E7 semantic decisions does not equal receipt of the worksheet's engine-owner attestations; G3 remains NOT MET with two critical shared blockers.
- Font files are inventoried but licensing is not cleared.
- Grade-grid acceptance source is verified at the exact PR #2 head; its historical CI does not prove physical printing or current branch status.
- No new INV/SRC IDs, level allocation, schema/API freeze, implementation, test execution, merge, APK distribution or phase transition is authorized by this audit.

## 9. Remaining work

1. Continue source-pin and status refresh for the remaining SRC-OLD/SRC-NEW records, especially current shared-system registers and their linked specialist evidence.
2. Keep the final omission/supersession sweep open before any L1/L2/L3 allocation.
3. Preserve the whole-document retention/purge decision as an explicit owner-decision dependency; do not infer it from the E6 asset trash policy.
4. Keep G3's two critical blockers and 0/7 engine-owner declaration intake visible until their exact evidence gates are met.
5. Do not translate audit closure into technical maturity or production acceptance.

## 10. Progress

This round adds verified source coverage and resolves several common status conflations, but does not close the source census or semantic omission sweep.

- **R0:** 91% — IN PROGRESS (unchanged)
- **R1:** 99% — IN PROGRESS (unchanged)
- **R2:** 99% — IN PROGRESS (unchanged)
- **Overall inventory:** 85% — IN PROGRESS (unchanged)

Progress measures source coverage and reconciliation only. It does not represent implementation, level completion, technical closure, Phase 2 closure, merge approval or handset/print acceptance.
