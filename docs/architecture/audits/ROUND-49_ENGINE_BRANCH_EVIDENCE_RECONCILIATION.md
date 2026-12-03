# Round 49 — E1–E7 branch evidence reconciliation

**Date:** 2026-12-03  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Preflight HEAD:** `84ed3ca00485a7d2d658dd6f8b1b44046a6d54d1`  
**Disposition:** COMPLETE — source-evidence reconciliation only; no engine specification, implementation, or acceptance status changed.

## 1. Purpose and controlling distinction

Round 49 reconciles the branch-only evidence newly pinned in Round 48 against the seven-engine register. It does not reopen accepted specifications, repeat the completed three-level/cross-boundary audit, or claim production acceptance.

Three distinct statuses must remain separate:

1. **Specification / functional-audit status** — controlled by consolidated register §§54–55:
   - E1–E4: READY, owner-reviewed and approved specification baselines.
   - E5–E7: CLOSED at functional/specification-audit level.
2. **Four-axis implementation-evidence audit** — the evidence snapshots in §§19–25 ask what production code establishes, what tests are authored, what exact CI ran, and what user-facing acceptance exists. These records contain evidence gaps and are not transformed into a closure claim by §§54–55.
3. **Production implementation and acceptance** — remains independently open for all engines as applicable: integration, executable tests, exact-head CI, physical Android, PDF and print acceptance.

The three-level/cross-boundary planning deliverable is separately COMPLETE under its R7B disposition. Its final named reservations remain in force; Round 49 does not reopen it.

## 2. Evidence reconciliation by engine

| Engine | New Round 48 evidence relevant to this owner | What the evidence establishes | What it does not establish / disposition |
|---|---|---|---|
| **E1 — Page & Canvas** | SRC-NEW-131…136, SRC-NEW-151; existing workspace/camera sources SRC-NEW-111…118 | A separate `feature/e1-minimum-core` branch contains a transient viewport controller, page-local coordinate mapping, focal-zoom/pan tests, coordinate round-trip tests and PageCanvas tests. Run #34 passed Analyze, Test, Release APK build and artifact upload on exact commit `fb91be3670de059308895f881663fa6d9fd0a69e`. The coordinate source keeps persisted page-local logical points independent of viewport scale/translation. | Branch-local implementation is not the working-branch production path and has not been merged. Run #34 is branch-specific CI, not physical-device acceptance. The branch handoff explicitly retains physical Android acceptance as outstanding. E1 remains READY as a specification baseline; production implementation and Android/PDF/print evidence remain open. |
| **E2 — Text** | SRC-NEW-146…150, SRC-NEW-154/155; existing shared corpus sources SRC-OLD-071/072 and root-cause source SRC-OLD-070 | Separate branches add a letter-spacing style-capture diagnostic, a native Flutter text-corpus starter, a production-shaped BiDi wrapping reproduction test, and offset-probe data. The v1.2 Text Engine contract draft records a proposed renderer-neutral ownership boundary and distinguishes approved Arabic/English requirements from proposed inline formatting and technology research. Run #5 passed on its exact branch head; parity Run #6 failed at Test after Analyze passed. | The v1.2 contract is explicitly **not approved**. The corpus starter is not the complete shared 102-case corpus; no exact-head run was found for the letter-spacing diagnostic or corpus starter. The parity failure is not evidence that one specific test alone caused the run failure. E2 remains READY as an approved specification baseline; no package, API or implementation decision is authorized by these branch sources. |
| **E3 — Mathematics & Matrix** | No new E3-specific source pin was added by the Round 48 branch census. | Existing E3 specification and the earlier four-axis source/test/CI snapshot remain the controlling evidence. | No new branch-only E3 production integration, matrix lifecycle or physical/PDF acceptance evidence was established in this round. E3 remains READY as a specification baseline; CAS/library selection remains deferred. |
| **E4 — Geometry** | No new E4-specific source pin was added by the Round 48 branch census. | Existing E4 specification and the earlier four-axis source/test/CI snapshot remain the controlling evidence. | No new branch-only production drawing/editing integration or physical/PDF/print acceptance evidence was established in this round. E4 remains READY as a specification baseline. |
| **E5 — Chemistry** | No new E5-specific source pin was added by the Round 48 branch census. | Existing E5 functional/specification closure and isolated renderer-PoC evidence remain separately recorded in §§8.14.9–8.14.10 and §54. | The prior isolated renderer CI/APK result does not establish integration into the production editor, curriculum coverage, physical-device operation or PDF/print acceptance. E5 remains CLOSED at specification-audit level; implementation and acceptance remain open. |
| **E6 — Assets** | No new E6-specific production asset-lifecycle source pin was added by the Round 48 branch census. SRC-NEW-139/145 are SQLite diagnostic/integration evidence, not an E6 AssetId registry implementation. Existing owner-approved E6 source SRC-NEW-019 remains controlling. | The SQLite close/reopen test and diagnostic workflow establish only their declared database diagnostic scope. | They do not establish a production AssetId registry, managed import, path-to-ID migration, retention/deletion, or asset-integrity recovery. E6 remains CLOSED at specification-audit level; production asset lifecycle and device/restore acceptance remain open. |
| **E7 — Exam & Question** | SRC-NEW-130, SRC-NEW-137…144, SRC-NEW-153; shared Page Flow evidence SRC-NEW-137/138 | A grade investigation handoff narrows the known `sideLabelLeft` defect to a fallback branch; ordinary question-creation loss remains unproven. A branch-local whole-question pagination planner and tests exist. PR #2's exact head Run #198 passed Analyze, the complete test suite, APK build and artifact upload. Grade-grid, editor UI, pagination, delayed-save/close and viewport/geometry consistency tests are present on that branch. | Page Flow is a shared-system owner; its planner is not transferred into E7 ownership. PR #2 remains OPEN/DRAFT/UNMERGED and is not current-branch behavior. No physical Android or PDF/print acceptance is established. E7 remains CLOSED at functional/specification-audit level by the owner decision in §55; production integration and acceptance remain open. |

## 3. Cross-boundary findings

### 3.1 E1 ↔ E7 ↔ Page Flow

- Page/viewport transforms belong to E1; question identity, marks, labels and numbering belong to E7; whole-question placement/reflow belongs to the shared Page Flow system.
- The new `QuestionPageFlow` planner is branch-local evidence. Its max-page and max-questions-per-page behavior must be reconciled with the approved Page Flow contract and E7 requirements before any port.
- The grade-grid matrix remains the existing SRC-NEW-045 source; the new integration tests add evidence but do not create a second grade-grid requirement.
- The `sideLabelLeft` handoff narrows the defect claim: a fallback branch omission is evidenced, but the normal creation path is not proven to lose the value. No fix is authorized by this diagnostic.

### 3.2 E2 ↔ E1 ↔ PDF & Print

- Text layout returns renderer-neutral geometry under page-space constraints; E1 owns page placement and viewport presentation; PDF & Print owns output assembly and output fidelity.
- The branch-only Text contract and reproduction tests are research evidence. They do not authorize a library choice, a new schema, or a production renderer replacement.
- A successful Text branch CI run is not PDF/print parity acceptance; the failed parity-isolation run remains a failed evidence item, not a production defect verdict.

### 3.3 E1 ↔ Document Core / Persistence

- The E1 viewport controller explicitly models transient camera state; it is not canonical document state and is not serialized into `ExamDocument`.
- The page-coordinate helper formalizes the existing page-local logical coordinate convention and explicitly avoids rewriting schema-v1 values.
- These are consistent with the accepted separation of canonical document geometry from viewport state, but they are branch-local implementation evidence, not proof that the current branch's Document Core ingress/commit lifecycle is complete.
- The exceptional Core/G3 scope in SRC-NEW-129 remains open/draft/unmerged with no exact-head CI; Core remains OPEN and G3 NOT MET.

## 4. Exact branch, PR and CI evidence boundaries

- E1 minimum-core Run #34 / ID `45694447757`: SUCCESS on exact commit `fb91be3670de059308895f881663fa6d9fd0a69e`; Analyze, Test, Release APK build and artifact upload passed.
- SQLite diagnostic Run #1 / ID `45775519415`: SUCCESS on exact commit `e0161e4bbcd1845bdf8e456e7a573be25edb1299`; isolated SQLite close/reopen diagnostic only.
- PR #2 Run #198 / ID `45824714280`: SUCCESS on exact PR head `1b16ea901506bfaf7c35c567cef6df52904bac42`; PR #2 is still OPEN/DRAFT/UNMERGED, base `feature/e1-minimum-core`.
- Text Engine v1.2 Run #5 / ID `45608019567`: SUCCESS on exact branch commit `81f621169e7b6fc858f3e5a499a931a4a8501230`; contract remains a draft.
- TextPainter parity Run #6 / ID `45608027618`: FAILURE at Test; Analyze passed; Build skipped; no artifact.
- PR #22 remains OPEN/DRAFT/UNMERGED, head `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, base `g3-closeout-work-2026-12-01`; no exact-head push or pull_request run was found.
- Current working branch HEAD before this documentation update was `84ed3ca00485a7d2d658dd6f8b1b44046a6d54d1`. No workflow run is claimed for this documentation reconciliation; no tests or CI were manually dispatched.

## 5. Current disposition after Round 49

| Track | Status after this round |
|---|---|
| Seven engine specification / functional-audit status | Unchanged: E1–E4 READY; E5–E7 CLOSED, per §§54–55 |
| Per-engine four-axis evidence record (§§19–25) | Reconciled against newly pinned branch evidence; implementation/device/output gaps remain. This round does not declare all four-axis evidence gates passed. |
| Three-level and cross-boundary audit plan | COMPLETE at R7B; not reopened |
| Five shared-system bounded functional audits | CLOSED at declared audit scope; technical/system dispositions remain separately open where recorded in §56 |
| Phase 2 | OPEN |
| Phase 3 | NOT STARTED |
| Phase 2.5 | ABOLISHED |

## 6. Explicit non-actions

- No application source code or test file was changed.
- No test command was run; no CI was manually dispatched; no APK was built or downloaded.
- No workflow, dependency, API, schema, migration or database file was changed.
- No branch was merged or deleted; PR #2 and PR #22 remain draft and open.
- The legacy repository was not changed.
- No implementation authorization, L1/L2/L3 reallocation, Phase 2 closure, Phase 3 opening or Phase 2.5 revival occurred.
- No Source of Truth / Document Core authority decision was made by inference.

## 7. Next bounded action

Round 50 should address the separately requested **Source of Truth → Document Core authority and data-lineage distinction**. It must identify (a) the authoritative product/business facts and provenance, (b) the canonical committed document state, and (c) engine-owned semantic interpretation, without conflating these layers. Inspect both repositories and relevant branch history; preserve current accepted Core ownership decisions and keep implementation blocked until the applicable owner gates are satisfied.
