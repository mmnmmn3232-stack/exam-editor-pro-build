# E1 Minimum Core — Handoff & Continuity

Snapshot: 2026-11-25  
Repository: `mmnmmn3232-stack/exam-editor-pro-build`  
Working branch: `feature/e1-minimum-core`  
Status: **E1 minimum-core acceptance NOT YET VERIFIED.**

## Imported handoff from the prior repository

The owner supplied the following historical checkpoint: commit `4888ac8`; CI run `#876` reported successful for analyzer, tests and APK build; not merged to main; APK artifact upload was disabled. These are imported historical claims, not evidence of a run or PR in this build repository.

## Live state verified in this repository

- Working branch: `feature/e1-minimum-core`.
- E1 implementation checkpoint `4888ac8daf88235bec0251e78ddba974ab9b9f89` exists in this repository and is an ancestor of the E1 branch history.
- The branch contains E1 source files, `E1_MINIMUM_CORE_CONTRACT.md`, and authored coordinate/viewport/canvas tests.
- The latest implementation verification run inspected is Run #9, ID `45649054897`, testing code commit `30980988488c6592e9df8f68934a601ce4a1a4b7`.
- In Run #9, dependency resolution, `flutter analyze`, and `flutter test` completed successfully. At the last live inspection, release APK build was still in progress and artifact upload was pending. Therefore the complete CI run is not yet confirmed successful.
- CI was updated on this branch to trigger on pushes to `feature/e1-minimum-core`; `main` was not changed.
- The prior repository's PR #29 is not a live pull request in this build repository. Do not infer PR status or merge state from the old repository.
- The branch and `main` have diverged; no merge is authorized by this handoff.

## E1 minimum-core acceptance boundary

The controlling contract is `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md`. The minimum core covers page-local coordinates, page/viewport transforms, transient zoom/pan, page-space hit testing, single-element selection, movement/resize and the stable host integration boundary. Schema-v1 and legacy coordinates must remain unchanged.

Before E2 integration, verify with evidence against the exact commit:
1. Coordinate and viewport unit tests pass.
2. Widget tests for selection, movement, resize and pinch pass.
3. Analyzer and Android build pass on this branch.
4. Physical Android checks confirm pinch focal stability, one-finger pan, movement and resize.
5. Zoom/pan do not mutate canonical document coordinates.
6. The host/document adapter supports the agreed E2 insertion/editing boundary.

Authored tests are not passing evidence. Passing this minimum gate does not mean all future E1 capabilities are complete.

## Owner-approved E1-to-E2 transition decision

After branch CI succeeds, the owner requires this sequence:

1. **Freeze and record E1 core test results** against the exact tested commit, including coordinate/viewport unit tests and relevant widget tests. Authored tests alone are not evidence.
2. **Verify PDF export regression safety** after the page presentation/rendering change. Check page geometry, content placement, pagination and exported output. APK build success does not prove PDF correctness.
3. **Run physical Android interaction tests** for touch, pinch zoom, pan, element movement and resize. Record device/OS and results; verify pinch focal stability and that transient viewport transforms never mutate canonical document coordinates.
4. **Approve and freeze the E1 integration interface**, including the host/document adapter and coordinate contract, so E2 can insert, display, select and edit text without inheriting coordinate or transform defects.
5. **Begin E2 (Text Engine) integration only after steps 1–4 are evidenced and the interface is explicitly approved.**
6. **Return later to E1 extended capabilities and expanded tests.** Track them as follow-up work; do not claim they are complete, and do not make them a blocker to E2 after the minimum acceptance gate passes.

### Engineering acceptance principle

E1 minimum-core is not ready merely because code has been added or static analysis, automated tests and APK compilation pass. It must demonstrate that downstream E2 can rely on stable page-space coordinates, viewport transforms, PDF output, Android interaction behavior and an approved integration contract.

## Next execution sequence

1. Complete branch CI: analyzer, automated tests, release APK build and APK artifact upload. If CI fails, inspect logs, fix on this branch and rerun.
2. After CI succeeds, execute and record the six owner-approved transition steps above in order.
3. Do not start E2 before E1 test evidence, PDF regression checks, physical Android checks and integration-interface approval are complete.
4. After E2 integration begins, track E1 extended capabilities and expanded tests as follow-up work.

## Controls

- No merge to `main` without explicit owner approval.
- Preserve the approved header and grade-grid template exactly; no visual/geometric changes without prior approval.
- Do not claim CI, device, PDF, print or acceptance success without direct evidence.
- This handoff applies only to the build repository; keep the original repository separate.

## Links

- [E1 branch](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/tree/feature/e1-minimum-core)
- [E1 contract](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/feature/e1-minimum-core/docs/architecture/E1_MINIMUM_CORE_CONTRACT.md)
- [Imported commit 4888ac8](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/4888ac8daf88235bec0251e78ddba974ab9b9f89)
- [Current branch head](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/0ee86efa8e65c2b3dc03b82e57d2605eec83536f)
- [Actions](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions)


## Handoff checkpoint — grade-grid integration-test cleanup (2026-11-26)

**Active working branch:** `fix/e1-grade-grid-12-requirements`  
**Code/test commit at checkpoint:** `2b6b80ef12a69dc6f8f88d4ddbb18365a2536dac`  
**Verified CI run:** [Run 45799729369](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45799729369)

### Verified outcome

- The `verify` job completed successfully.
- Flutter analyze passed.
- The executed test suite completed with **82 tests passed**.
- Android debug APK compilation succeeded (`build/app/outputs/flutter-apk/app-debug.apk`).
- The isolated SQLite diagnostic job succeeded.
- The run's artifact listing returned **no uploaded artifacts**. The APK was built inside the runner, but a downloadable artifact was not published by this run.
- The first acceptance item was excluded from the executed test group. Therefore this run does **not** establish completion of all twelve acceptance requirements.

### Root cause established for the two UI-test cleanup failures

The failing cleanup was waiting only 350 ms after `Navigator.pop()`, while the route's reverse transition duration is 450 ms. Runtime diagnostics recorded the route in `reverse` state after 350 ms and still mounted; after an additional pump/wait the animation reached `dismissed` and the editor route count became zero. The evidence identifies an insufficient test teardown wait, not a production persistence or editor-navigation defect.

The source navigation flow also closes the question manager before pushing the question editor. After saving, navigation returns to `ExamEditorPage`; the extra `tester.pageBack()` in the affected test incorrectly backed out of the editor page and caused a later template lookup to fail. That redundant test navigation was removed.

### Scope and integrity

- Changes in this diagnostic sequence are confined to `test/integration/exam_editor_ui_integration_test.dart`.
- No production source was changed.
- No acceptance requirement was removed or rewritten.
- The test suite's 82 passing tests and successful APK compilation are evidence for this run only; they are not proof that all twelve requirements have passed.
- No merge or final acceptance approval is recorded.

### Next actions

1. Inspect the workflow and test selection to establish why acceptance item 1 is excluded, then ensure the required comprehensive acceptance coverage is executed without weakening or skipping requirements.
2. Inspect the workflow's APK upload configuration and publish a downloadable APK artifact when the required CI run is repeated. Do not infer artifact publication from successful compilation.
3. Run the complete required CI suite on the resulting commit and verify the exact run, test selection, build, and artifact listing.
4. Only then assess final acceptance. Until those checks pass, status remains **partially verified — not fully accepted**.

### Documentation integrity note

The files `PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` and `PROJECT_AUDIT_REGISTER.md` currently contain imported records identifying a different repository (`Xhdkxnnd/exam-editor-pro`). They were not edited as part of this checkpoint and must not be treated as the authoritative current-build handoff without a separate reconciliation. This file is the build-repository-specific E1 handoff; this checkpoint records the active grade-grid test investigation without changing the E1 acceptance boundary.


## Handoff checkpoint — complete test selection enabled (2026-11-26)

**Active working branch:** `fix/e1-grade-grid-12-requirements`  
**CI configuration commit:** `25fefc4fd1a806a165def03914c26c017b5feb64`  
**Verified CI run:** [Run 45801890154](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45801890154)

### Verified outcome

- The workflow run completed with overall conclusion **success**.
- The `verify` job succeeded: dependency resolution, Flutter analyze, the complete test-suite step, and Android debug APK build all passed.
- The test step is explicitly named **Run the complete test suite (all acceptance tags included)**. The previous `--exclude-tags=acceptance-item-1` argument was removed; the command now runs `flutter test --reporter expanded --timeout 90s --concurrency=1` under an 8-minute process timeout.
- The test log ends with **`00:48 +83: All tests passed!`** — 83 tests passed in this run.
- The isolated SQLite diagnostic job also succeeded. Its log confirms the pending database write was released, close completed, the database reopened, and the saved document was found.
- Android debug APK compilation succeeded; the log confirms `Built build/app/outputs/flutter-apk/app-debug.apk`.
- The run's artifact listing is empty (**no uploaded APK artifact**). Successful compilation does not make the APK downloadable from the Actions run.
- The earlier 82-test run excluded acceptance item 1; this new run does not exclude that tag.

### Acceptance boundary — not yet closed

This is strong evidence that the current full Flutter test suite, with all acceptance tags included, passes. It is **not by itself proof that all twelve acceptance requirements are fully implemented and adequately covered**. The count of 83 passing tests does not establish a one-to-one mapping to the twelve requirements. Keep final acceptance status open until the requirements-to-tests coverage is checked against the controlling acceptance document and any required manual/device checks are completed.

### Next actions

1. Reconcile each of the twelve acceptance requirements against the actual tests executed; identify any requirement without direct, meaningful coverage.
2. If a downloadable APK is required, add/verify an explicit artifact-upload step in CI and confirm a non-empty artifact listing on a subsequent run.
3. Continue the acceptance investigation without modifying production code or weakening the twelve requirements unless separately authorized.
4. Do not merge or declare all twelve requirements accepted solely on the basis of this successful CI run.


## Handoff checkpoint — twelve-item evidence audit (2026-11-26)

**Audited code commit:** `25fefc4fd1a806a165def03914c26c017b5feb64`  
**Test evidence:** [Run 45801890154](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45801890154) — 83 tests passed with all acceptance tags included.  
**Audit record:** `docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md`

### Audit disposition

- Items 1–7: direct automated evidence is present in the successful run.
- Item 8: real UI evidence covers deletion, reorder across pages, and reflow/movement caused by editing; determine whether a separate manual move action exists and needs its own test.
- Items 9–12 remain open:
  - Item 9: no real editor integration test yet proves every segment of a multi-segment logical question remains on one page after reflow while preserving content, ID and grade.
  - Item 10: SQLite close/reopen is tested, and legacy value parsing is tested, but the full legacy `questionGrades` to stable-ID migration through editor save and database reopen is not.
  - Item 11: totals are tested for one, two and three pages, but the final-page/seven-question boundary needs an explicit test proving all seven question cells and the overall-total cell remain intact. The absence of a local subtotal slot when all seven are occupied is not classified as a defect because the approved rule only places that subtotal in a next question slot when one is available.
  - Item 12: coordinate/RTL geometry tests exist, but visual comparison across viewport/zoom sizes and checks of preview, PDF export and printing remain outstanding.
- The audit did not modify production code or relax any requirement.
- Do not declare all twelve requirements accepted or merge PR #2 on this evidence alone.

### APK artifact control — owner instruction

APK Artifact upload is **explicitly on hold** until all twelve acceptance requirements have completed their tests and the acceptance audit is closed. Keep the workflow without an upload step during this hold. APK compilation may remain as a CI build check, but do not publish an artifact or describe the APK as downloadable. Revisit artifact upload only after acceptance closure and explicit authorization.

### Next execution

1. Close item 9 with a real editor integration test for a multi-segment logical question across reflow.
2. Close item 10 with an end-to-end legacy `questionGrades` migration, save, close, reopen and identity/value verification.
3. Close item 11 with a seven-question final-page regression test that preserves all question cells and the overall total.
4. Complete item 12 visual, preview, PDF and print verification; resolve item 8's separate-move scope if applicable.
5. Run the required full CI on the resulting code commit and re-audit before acceptance.


## Handoff checkpoint — acceptance item 9 closed by editor integration evidence (2026-11-26)

**Active branch:** `fix/e1-grade-grid-12-requirements`  
**Production fix commit:** [`344533aeda9e9ff189b11cd985c809a9af68bf3b`](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/344533aeda9e9ff189b11cd985c809a9af68bf3b)  
**Verified CI:** [Run 45810285576](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45810285576)

### Root cause and correction

The reorder path preserved the original question segments but bypassed remeasurement after the ordinal label changed. The page-flow planner therefore received stale segment heights. The production fix remeasures each segment after reorder, applies the new ordinal label to the first segment only, and passes the updated measurements into page flow while retaining segment identity, content, formatting, and grade metadata.

### Verified evidence

- The editor integration test exercises a multi-segment logical question through reflow, save, database close, and reopen.
- It verifies both original segments remain on one physical page, with original IDs and content, `segmentIndex=[0,1]`, `segmentCount=[2,2]`, and grade 8 retained on the first segment only.
- The grade grid exposes the logical question once with grade 8.
- Reorder diagnostics record two pages: `[q5,q1,q2]` and `[q3,q4]`.
- Run 45810285576 succeeded: Flutter analyze, **84 tests**, isolated SQLite close/reopen diagnostic, and Android APK build.
- No APK Artifact was uploaded, in accordance with the owner's hold instruction.

### Acceptance disposition

**Item 9 is closed for its defined automated acceptance scope** on the direct editor integration evidence above. This does not close the twelve-item package.

- Item 8 remains conditional on determining whether a separate manual move action exists and testing it if present.
- Item 10 remains open pending end-to-end legacy `questionGrades` migration through editor save and database reopen.
- Item 11 remains open pending the seven-question final-page regression proving all seven question cells and the overall total remain intact.
- Item 12 remains open pending visual comparison across viewport/zoom sizes and preview, PDF export, and print verification.

**Package status:** not fully accepted. No merge or APK Artifact publication is authorized by this checkpoint. Continue with items 10–12 (and resolve item 8's scope) against the acceptance matrix; do not weaken tests or requirements.


## Handoff checkpoint — grade-grid acceptance reconciliation (2026-11-26)

The controlling grade-grid acceptance matrix is `docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md`. Its latest reconciliation is based on code/test commit `aa184b37ca120bec44f57cb8791918d9ea6f327e` and successful CI [Run 45815007921](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45815007921).

- Full CI passed: Flutter analyze, all **86 tests** with all acceptance tags included, isolated SQLite close/reopen diagnostic, and Android debug APK compilation.
- The test-only cleanup correction did not modify production code or acceptance requirements.
- Acceptance items **1–7** have direct automated evidence in the current test suite.
- Item **8** is closed for the current product scope: inspection of the question manager found drag-reordering and deletion, but no separate move-to-page command; actual cross-page reorder and automatic reflow are covered by UI integration tests.
- Item **9** remains closed by the real multi-segment editor integration test recorded in the acceptance matrix.
- Item **10** is now closed by the end-to-end legacy `questionGrades` SQLite migration test: legacy data is seeded, the editor migration/save runs, the same database file is closed and reopened, stable IDs and grades are verified, fractional values are rejected, and unmatched trailing legacy data is preserved.
- Item **11** is closed under the owner's clarified real-template scope: the writing area practically fits six question rows; the existing six-question final-page test verifies the six question cells and separate subtotal/overall-total cells. A seventh question is not guaranteed a writing row in this template; if handled exceptionally by the teacher, its mark may be entered manually in the upper area. No subtotal/overall-total label may displace an actual question. Item **12** remains open for visual reference comparison at different viewport/zoom sizes and verification of preview, PDF export, and printing.
- No APK Artifact was uploaded. Artifact publication remains on hold until all twelve requirements are accepted and the owner explicitly authorizes it.
- No merge or final acceptance is authorized by this checkpoint.

**Package status: not fully accepted.** Continue with items 11 and 12, then run the full CI and reconcile the acceptance matrix again before any closure decision.


## Handoff checkpoint — owner clarification closes acceptance item 11 (2026-11-26)

The owner reviewed the actual exam-template screenshot and clarified the practical page-capacity rule:

- The writing area fits six question rows in the approved template.
- The existing final-page/six-question grade-grid test covers six question cells, the page subtotal, and the exam-wide total in separate cells.
- The planner's theoretical maximum of seven does not mean the physical template guarantees seven writing rows. If a seventh question is exceptionally present, the teacher may enter its mark manually in the upper area; the application is not required to guarantee a seventh grade-grid cell for that exceptional case.
- Aggregate labels/values must never displace or replace an actual question cell.

**Disposition:** Item 11 is closed under the owner's clarified real-template scope. No synthetic seven-question final-page test is required. Item 12 remains open for visual comparison across viewport/zoom sizes and verification of preview, PDF export, and printing. This is an acceptance-scope clarification; it does not modify production code or weaken the existing six-question final-page test.


## Handoff checkpoint — grade-grid acceptance items 11 and 12 closed (2026-11-26)

**Verified code/test commit:** `f1c2106db4546ff0d1ec817bcc549381cfd9e254`  
**Production viewport-fit fix:** `9abcd78ba88583da6a237f0d28027d62455b6fb2`  
**Successful full CI:** [Run 45819757231](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45819757231)

### Item 12 evidence

- The owner supplied a live editor screenshot showing the complete A4 exam page in the phone preview.
- Existing geometry tests preserve the 595 × 842 A4 coordinate space, RTL grade-grid order, and measured grid cell coordinates.
- New test `test/exam_paper_visual_consistency_test.dart` renders the actual exam template, six question rows, side panels, ordinal labels, IDs and grades at four viewport sizes: 320 × 640, 393 × 873, 800 × 1100, and 900 × 1600.
- The test verifies viewport-specific scale and centering, unchanged 595 × 842 page bounds, and unchanged question/grid data after zoom.
- The test exposed and drove a production correction in `PageCanvas`: the A4 page now recalculates fit when viewport dimensions change, and when fit-to-viewport is re-enabled. The template artwork and its cell geometry were not changed.
- Preview and export use the same page `RepaintBoundary`. `_exportPdf` captures every page at approximately 2480 pixels wide, places it on `PdfPageFormat.a4`, and saves the resulting PDF.
- The print action passes the exact same generated PDF byte sequence to `Printing.layoutPdf`; there is no separate print-only rendering path.

### CI result

- Run 45819757231 completed with conclusion `success`.
- Flutter analyze passed.
- The complete test suite passed: **87 tests**, ending with `All tests passed!`.
- The isolated SQLite close/reopen diagnostic passed.
- Android debug APK build passed.
- No APK Artifact was uploaded; artifact publication remains disabled as previously instructed.

### Acceptance disposition

- Item 11 is closed under the owner's clarified six-row physical template capacity.
- Item 12 is closed for the application's preview, A4 geometry, viewport/zoom behavior, PDF generation, and print-submission path.
- **Physical paper output from a specific printer was not exercised**; that depends on the operating system's print dialog, selected driver, and printer hardware. The app submits the same verified PDF bytes used for export.
- **All twelve acceptance items are now closed on this branch.** This does not merge the branch or authorize APK publication. No merge or Artifact upload has been performed.

