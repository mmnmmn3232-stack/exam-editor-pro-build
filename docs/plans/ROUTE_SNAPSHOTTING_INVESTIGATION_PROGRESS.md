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

- [x] Flutter 3.50.3 framework revision identified: `493b58a7f990b9f69491a0116208c713946ece77`.
- [x] Engine revision identified from Flutter 3.50.3 `bin/internal/engine.version`: `95122026668d749d712dbdb069255e7385e5029f`.
- [x] Dart SDK identified as 3.14.3; Dart source revision from Flutter 3.50.3 `DEPS`: `a1c36d80a694895d4174b7229251261d7d524d2d`.
- [ ] Exact tap-by-tap reproduction sequence and route-specific trigger; to be established in Phase 1.
- [ ] Reproduction of the original symptom under a controlled, instrumented test.
- [ ] Source-level root cause in Flutter 3.50.3.
- [ ] Any candidate root-cause fix.
- [ ] Comparative performance and memory measurements.
- [ ] Final release APK from a root-cause candidate.

### Initial repository/CI observation

The current `.github/workflows/flutter-ci.yml` contains an explicit push branch allowlist and does not currently list `investigation/route-snapshotting-flutter-3.50.3`. The workflow also declares `workflow_dispatch`. A push to this branch must not be assumed to start CI; confirm manual dispatch capability or review a narrowly scoped CI trigger change before the final candidate build. The workflow requests `channel: stable` without pinning `flutter-version`; Run #1967 is proven to have used 3.50.3, but future runs could resolve a newer stable version.

The workflow currently includes dependency resolution, `flutter analyze`, `flutter test`, `flutter build apk --release`, and an APK artifact upload step. Verify actual workflow execution and repository artifact policy at build time.

## 2. Phase status

| Phase | Description | Status | Evidence / exit record |
|---|---|---|---|
| 0 | Exact baseline, SDK identity, route and image-source inventory | **Complete** | Run #1967 logs, Flutter 3.50.3 tag/DEPS/engine.version, baseline source inventory; details appended in Session 1 |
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


### Session 1 — Phase 0 baseline and SDK verification

- Date: 2026-12-15
- Working branch checked: `investigation/route-snapshotting-flutter-3.50.3`, HEAD before this documentation update: `8f7df01da25d876ec7e23cb430978fb921f06cf9`.
- Frozen production branch checked independently: `feature/purple-template-programmatic` still points to `217a9cb4169d6d64522e8ecfdbcd16417408a039`.
- Baseline run checked: Run #1967 / `49396762311`; job `verify` completed successfully. Steps included dependency resolution, analyze, tests (73 passed), release APK build, and artifact upload.
- SDK evidence from the run log: Flutter action setup requested `3.50.3`; installed path was `stable-3.50.3-x64`; cache key contained framework SHA `493b58a7f990b9f69491a0116208c713946ece77`.
- SDK source identity cross-checked against Flutter tag `3.50.3`: framework SHA `493b58a7f990b9f69491a0116208c713946ece77`; engine SHA `95122026668d749d712dbdb069255e7385e5029f`; Dart 3.14.3; Dart source SHA `a1c36d80a694895d4174b7229251261d7d524d2d`.
- Repository inspection covered `pubspec.yaml`, `.github/workflows/flutter-ci.yml`, app navigation, exam navigation, editor routes, home image assets, editor file images, and template logo providers.
- Route observations: initial home route, Exams/Tests list routes, and editor-entry routes explicitly disable Snapshotting. The Home-to-upload-PDF list route and nested question/editor-settings routes do not explicitly override the framework default.
- Image-source observations: home artwork uses asset images; editor content and custom logos use file images; the paper template also uses a default asset logo.
- CI finding: workflow uses `channel: stable` without an explicit Flutter version pin; investigation branch is not in push allowlist; `workflow_dispatch` exists but branch dispatch has not yet been exercised.
- Phase 0 result: **Complete**. Phase 1 has not started. The exact tap-by-tap reproduction route is not in the recovered prior evidence and must be established during controlled reproduction; no route is declared causal yet.
- Changes in this session: documentation only. No application source, CI workflow, build configuration, merge, or cherry-pick was changed.
- Frozen production branch and Run #1967: untouched.
- Next action: Phase 1 — design and execute controlled reproduction/instrumentation against the same baseline commit and SDK identity before changing application behavior.
