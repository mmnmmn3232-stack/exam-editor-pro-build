# Route Snapshotting Investigation Progress Log

- Status: **Opened — Phase 0 not yet executed**
- Working branch: `investigation/route-snapshotting-flutter-3.50.3`
- Frozen production branch: `feature/purple-template-programmatic`
- Frozen baseline commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`
- Frozen baseline run: [Run #1967](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396762311)

> This is the chronological evidence log for the investigation. Update it after each completed action. Do not mark a phase complete without attaching the relevant commit, command output, workflow run, measurements, or review decision.

## 1. Starting point — 2026-12-15

### Confirmed facts

- [x] Dedicated investigation branch created: `investigation/route-snapshotting-flutter-3.50.3`.
- [x] Branch creation was verified through GitHub.
- [x] Its HEAD was verified as `217a9cb4169d6d64522e8ecfdbcd16417408a039`, matching the frozen production baseline.
- [x] Frozen production branch remains `feature/purple-template-programmatic`.
- [x] Frozen production fallback is selective `allowSnapshotting: false` on the routes previously identified as affected.
- [x] User tested the production build and confirmed the primary delayed-image problem disappeared.
- [x] No merge, cherry-pick, or production-branch modification was performed to create the investigation branch.

### Not yet verified

- [ ] Exact Flutter 3.50.3 framework revision used by the baseline build.
- [ ] Exact Dart and engine revisions.
- [ ] Reproduction of the original symptom under a controlled, instrumented test.
- [ ] Source-level root cause in Flutter 3.50.3.
- [ ] Any candidate root-cause fix.
- [ ] Comparative performance and memory measurements.
- [ ] Final release APK from a root-cause candidate.

### Initial repository/CI observation

The current `.github/workflows/flutter-ci.yml` contains an explicit push branch allowlist and does not currently list `investigation/route-snapshotting-flutter-3.50.3`. The workflow also declares `workflow_dispatch`. A push to this branch must not be assumed to start CI; confirm manual dispatch capability or review a narrowly scoped CI trigger change before the final candidate build.

The workflow currently includes dependency resolution, `flutter analyze`, `flutter test`, `flutter build apk --release`, and an APK artifact upload step. Verify actual workflow execution and repository artifact policy at build time.

## 2. Phase status

| Phase | Description | Status | Evidence / exit record |
|---|---|---|---|
| 0 | Exact baseline and SDK pinning | Not started | Pending |
| 1 | Reproduction and instrumentation | Not started | Pending |
| 2 | Flutter 3.50.3 source inspection | Not started | Pending |
| 3 | Candidate evaluation | Not started | Pending |
| 4 | Controlled implementation | Not started | Pending |
| 5 | Functional/performance/memory validation | Not started | Pending |
| 6 | Final CI, APK, and runtime validation | Not started | Pending |

## 3. Decision log

| ID | Decision | Status | Notes |
|---|---|---|---|
| D-001 | Keep the selective Snapshotting-disable fallback as the production safety net | Approved | Do not modify frozen production branch |
| D-002 | Conduct root-cause investigation on a dedicated branch created from the production baseline | Executed | Branch creation verified |
| D-003 | Do not adopt a candidate until functional, performance, memory, and release evidence is reviewed | Required gate | No candidate approved yet |

## 4. Experiment register

Add one subsection per experiment. Never overwrite a failed result; append a new entry so the reasoning remains auditable.

### Experiment template

- Experiment ID:
- Date:
- Candidate commit:
- Flutter framework / engine revision:
- Hypothesis:
- Controlled variables:
- Changed variables:
- Device and OS:
- Build mode:
- Exact steps:
- Expected observation:
- Actual observation:
- Image correctness:
- Frame-time / jank measurements:
- Memory measurements:
- Logs, traces, screenshots, or recordings:
- Regression test results:
- Conclusion: supported / rejected / inconclusive
- Next action:
- Reviewer / approval:

## 5. Candidate register

| Candidate | Mechanism | Commit | Functional result | Performance/memory result | Decision |
|---|---|---|---|---|---|
| A | Frozen production fallback: selective Snapshotting disablement | `217a9cb4169d6d64522e8ecfdbcd16417408a039` | User reports primary issue resolved | Not yet comparatively measured | Retained fallback |
| B | Root-cause candidate | Not created | Not tested | Not measured | Pending |

## 6. Device and measurement record

### Known device

- Device: Samsung Galaxy S21 FE (US Snapdragon variant)
- SoC: Snapdragon 888 (as reported)
- RAM: 6 GB
- Android: 16 / One UI 8 (as reported)

### Additional coverage

- Lower-tier Android device: Not yet identified / tested.
- Measurement tooling and repeat counts: To be specified in Phase 0 before candidate comparison.
- Numerical performance and memory thresholds: Not yet set; establish them from baseline measurements before judging candidates.

## 7. Current next action

**Execute Phase 0 only.** Verify the exact Flutter SDK/framework/engine revision, confirm the investigation branch still points to the intended baseline, inventory the affected routes and image providers, and record reproducible baseline scenarios.

Do not implement a speculative fix or change CI at this stage.

## 8. Append-only session updates

Add dated updates below. Each update must state what was actually inspected or changed, its evidence, and whether the frozen production branch remained untouched.

### Session 0 — Documentation and branch initialization

- Date: 2026-12-15
- Action: Created this progress log and the investigation plan on the dedicated investigation branch.
- Starting commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`.
- Code changes: None authorized or made by this documentation step.
- Production branch: Remains frozen and untouched.
- Result: Investigation is formally tracked; technical investigation has not yet begun.
