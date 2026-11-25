# E1 Minimum Core — Handoff & Continuity

Snapshot: 2026-11-25  
Repository: `mmnmmn3232-stack/exam-editor-pro-build`  
Working branch: `feature/e1-minimum-core`  
Status: **E1 minimum-core acceptance NOT YET VERIFIED.**

## Imported handoff from the prior repository

The owner supplied the following historical checkpoint: commit `4888ac8`; CI run `#876` reported successful for analyzer, tests and APK build; not merged to main; APK artifact upload was disabled. These are imported historical claims, not evidence of a run or PR in this build repository.

## Live state verified in this repository

- Branch `feature/e1-minimum-core` exists at `0ee86efa8e65c2b3dc03b82e57d2605eec83536f`.
- Commit `4888ac8daf88235bec0251e78ddba974ab9b9f89` exists and is an ancestor of the current branch head.
- E1 source files, `E1_MINIMUM_CORE_CONTRACT.md`, and authored coordinate/viewport/canvas tests exist on the branch.
- The latest commit after 4888ac8 records grading-package authorization in the Phase 3 roadmap; it is documentation-only.
- Branch comparison: 42 commits ahead and 9 behind `main`; histories are diverged. This does not authorize a merge.
- PR #29 is absent from this repository (404); the repository currently has no PRs.
- No Actions run, commit status, or check run is associated with this E1 branch/head. The latest observed Actions run is on `main`, not this branch.
- CI push trigger currently includes only `main`; pushes to this E1 branch do not trigger it.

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

## Next execution sequence

1. Enable CI for this branch without modifying or merging into `main`.
2. Run analyzer, tests and release APK build against the exact branch head.
3. If CI fails, inspect logs, fix on this branch and rerun.
4. Complete physical Android checks and record device/environment and observed behavior.
5. Verify every E1 exit criterion. Do not start E2 before this gate is evidenced.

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
