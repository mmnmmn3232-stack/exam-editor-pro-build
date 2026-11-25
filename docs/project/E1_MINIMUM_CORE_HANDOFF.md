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
