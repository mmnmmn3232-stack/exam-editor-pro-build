# PHASE 2 — Page Flow Functional Audit Execution Plan

> **Document class:** Bounded functional-audit and engineering-readiness record  
> **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
> **Branch:** `phase-2-engine-map`  
> **System:** CS-03 — Page Flow  
> **Status:** OPEN — Round 1 baseline discovery recorded; audit/planning only  
> **Date opened:** 2026-12-02

## 1. Purpose and boundary

Determine Page Flow's actual responsibility, non-responsibilities, L1/L2/L3 maturity requirements, source-backed state, cross-system/engine dependencies, acceptance evidence, and closure conditions.

This is not an implementation authorization. No contracts are frozen or issued; no OER is issued; no code, schema, migration, test, CI, build, APK, runtime/device, PDF, or physical-print work is authorized. L3 remains a future production-acceptance layer and is not to be declared complete by this audit.

## 2. Audit method and rounds

The bounded audit is planned in five rounds:

1. **Baseline discovery and scope** — inspect authoritative architecture records, current source paths, existing tests/fixtures, and distinguish design intent from implementation evidence.
2. **Ownership and L1 foundation** — establish Page Flow's authority, exclusions, canonical page/layout inputs, invariants, and accountable owners.
3. **L2 functional workflows** — map measurement, pagination, fragmentation, continuation, overflow, reflow, invalidation, preview/commit/cancel, and recovery scenarios.
4. **Cross-system and engine reconciliation** — reconcile Core, E1–E7, Command & History, Persistence, and PDF & Print edges; identify unresolved/conditional edges and parallelization constraints.
5. **Evidence adjudication and audit disposition** — reconcile requirements, evidence grades, blockers, acceptance criteria, L1/L2/L3 verdicts, and exact carry-forward conditions.

Each round must update this record and the five-system register. Completion of the five audit rounds is not technical closure or production acceptance.

## 3. Authoritative ownership baseline

- **Page Flow owns:** page-capacity interpretation, measurement aggregation, pagination, page-bound fragmentation, continuation mapping, reflow orchestration, and layout/overflow diagnostics.
- **Document Core owns:** canonical Document/Page identity and order, document graph integrity, and final candidate admission.
- **E1 owns:** page-space geometry/placement and viewport/camera transforms and visual interaction; Page Flow must not absorb E1's transform or interaction authority.
- **E2–E5 own:** their respective text shaping/measurement and domain-specific typed content/geometry semantics and constraints.
- **E6 owns:** asset identity, bytes, metadata and lifecycle. Whether intrinsic asset dimensions reach Page Flow directly or through E1/E7 remains conditional and unresolved.
- **E7 owns:** logical Question/Part/content identity, hierarchy and semantic order. Page Flow fragments must reference these identities and never replace them.
- **Command & History owns:** logical mutation lifecycle, grouping, undo/redo and operation semantics; Page Flow does not persist or independently publish accepted mutations.
- **Persistence owns:** durable accepted-state storage, revisions, transactions and recovery; transient measurements/layout caches must not be mistaken for canonical persisted semantic state.
- **PDF & Print owns:** canonical output composition/rendering and print handoff; it consumes revision-bound Page Flow output and must not redefine pagination policy.

## 4. Round 1 — baseline discovery (2026-12-02)

### 4.1 Source and record inventory

Inspected on the active branch:
- `docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md`, §5 (PF-PLAN-01…04).
- `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`, §3.4, §4, §6 and §7.
- `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`, CS-03 initial disposition.
- `lib/features/editor/exam_editor_page.dart`, including question segmentation and reflow logic.
- `lib/models/exam_document.dart`, ExamPage/ExamElement representation.
- `lib/features/editor/question_layout.dart`.
- `test/question_layout_test.dart`.
- `test/exam_document_test.dart`.

### 4.2 Direct source observations

1. `_buildQuestionSegments()` measures a complete logical question and returns exactly one segment (`segmentIndex=0`, `segmentCount=1`). If the question exceeds the available single-page height, it throws a StateError rather than fragmenting the question.
2. The current editor reflow orders logical questions, moves whole questions between pages, and is bounded by a three-page limit. It displays an error and returns before replacing the page list when the limit is exceeded.
3. The reflow path rebuilds page element lists, updates editor state, marks the document dirty, and calls `_save(quiet: true)`. Its current location is editor mutation logic, not a demonstrated independent Page Flow service.
4. `ExamPage` stores width, height, imported-PDF flag and elements. `ExamElement` includes `questionGroupId`, `segmentIndex`, and `segmentCount`; these fields can represent fragment relationships but do not prove that a general fragmentation algorithm exists.
5. `test/question_layout_test.dart` checks text-height measurement, wrapping, and style-sensitive measurement. It does not establish multi-page fragmentation, cross-engine measurement, overflow policy, reflow recovery, or integration behavior.
6. `test/exam_document_test.dart` includes a two-fragment logical-question round-trip fixture. This proves serialization preservation for a prepared fixture only; it does not prove that editor reflow generates, validates, or maintains such fragments.

### 4.3 Existing architectural findings — not yet final adjudications

- PF-PLAN-01: page geometry, units, coordinate frames, margins, presets and editor/flow/PDF mapping are not fully reconciled.
- PF-PLAN-02: no shared typed cross-engine measurement/break protocol is evidenced; engine measurement semantics must remain engine-owned.
- PF-PLAN-03: robust fragmentation, continuation, legal split rules and general overflow policy are not established. REQ-Q-005 remains PROPOSED and is not promoted to an approved requirement by this audit.
- PF-PLAN-04: revision-bound reflow, invalidation, stale-result rejection, preview/commit/cancel, rollback and recovery contracts remain unresolved.
- PF-E1…PF-E5 and PF-E7 are documented target edges with unresolved contract details. PF-E6 remains conditional/provisional pending owner confirmation.
- SYS-CORE-PF, SYS-CH-PF, SYS-PERS-PF and SYS-PF-OUT have documented target relationships, but exact interfaces and durable-versus-derived layout decisions remain open.

### 4.4 Preliminary maturity position

| Level | Preliminary position | Basis |
|---|---|---|
| L1 | PARTIAL | Basic question measurement and whole-question reflow exist; canonical page geometry, owner contracts and shared invariants remain incomplete. |
| L2 | NOT MET | General typed cross-engine flow, fragmentation/continuation, deterministic overflow and integrated reflow lifecycle are not established. |
| L3 | NOT ASSESSABLE AS APPROVED SCOPE | Approved production scope and measurable scale/performance/device/output criteria are not yet defined. |

These are baseline positions subject to the remaining audit rounds. No test was executed in this audit.

## 5. Initial risk and gap register

| ID | Gap / uncertainty | Primary owner(s) | Why it matters | Status |
|---|---|---|---|---|
| PF-GAP-01 | Canonical page units, precision, dimensions, margins and mixed-size policy | Core + E1 + Page Flow + PDF & Print | Prevents geometry drift between editor, flow and output | OPEN |
| PF-GAP-02 | Typed measurement and legal-break protocol | E2–E6 + Page Flow | Page Flow cannot infer semantic size or legal split rules | OPEN |
| PF-GAP-03 | Fragment identity and semantic mapping | Page Flow + E7 + Core + E1 | Prevents lost/duplicated content or identity substitution | OPEN |
| PF-GAP-04 | Overflow and oversized atomic-content policy | Page Flow + relevant engine owners | Current path rejects over-height questions; general behavior is undefined | OPEN |
| PF-GAP-05 | Revision-bound reflow, invalidation and stale async result handling | Page Flow + E1–E7 + Core | Prevents stale layout from replacing newer content | OPEN |
| PF-GAP-06 | Preview/commit/cancel, undo/redo and recovery boundary | Page Flow + Command & History + Core + Persistence | Prevents partial or unaccepted layout mutations | OPEN |
| PF-GAP-07 | Durable page/layout state versus derived/transient cache | Core + Persistence + Page Flow | Prevents persisting derived state as canonical source without policy | OPEN |
| PF-GAP-08 | Revision-bound Page Flow output consumed by PDF & Print | Page Flow + PDF & Print + Persistence + Core | Prevents output/layout mismatch | OPEN |
| PF-GAP-09 | Conditional asset intrinsic-dimension handoff | E6 + Page Flow + E1/E7 | Avoids inventing an unapproved direct edge | CONDITIONAL |

## 6. Round 1 disposition

**Round 1 complete — baseline discovery only.** Page Flow's current production path is specialized question-only reflow, not a general cross-engine pagination service. Existing fragment fields and a serialization fixture must not be mistaken for operational fragmentation.

No owner boundary is changed. No proposed requirement is promoted. No contract/API/schema is frozen. No implementation or test work is authorized.

**Next:** Round 2 — ownership and L1 foundation, with explicit reconciliation of page identity/order (Core), page-space geometry (E1), measurement semantics (E2–E6), and semantic question/content identity/order (E7).
