# Route Snapshotting Investigation Progress Log

- Status: **Phase 1 — A/B device comparison recorded; diagnostic/source analysis remains open**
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
| 1 | Reproduction, instrumentation, and controlled route A/B | **In progress — device A/B completed; trace analysis pending** | Run #1969 fallback check; Run #1971 A/B builds; user-reported A/B device comparison appended in Session 4 |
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
| B (Run #1971 variant) | Snapshotting enabled only on initial Home, /exams, /tests | 478f988cb30fc8359a9686220e30dd1d245c2506 | User reports familiar Home-image delay; logo/watermark unaffected | Not measured | Not approved; investigate |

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

**Review the evidence before changing implementation.** Correlate the opt-in diagnostic output with the user-reported A/B image behavior, then inspect the relevant Flutter 3.50.3 route Snapshotting and image/layer lifecycle source. The exact tap sequence, trace-level timing, and performance/memory measurements remain outstanding. Do not declare a root cause from the visual A/B result alone.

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


### Session 2 — Phase 1 instrumentation round

- Date: 2026-12-15
- Branch: investigation/route-snapshotting-flutter-3.50.3.
- Instrumentation commits (in order):
  - 3aedc6b64e1518f4e408bc61cdacb893c9de2d85 — added opt-in route/image/frame diagnostic helper.
  - 3a703f5d0d6cb34698a0ead8cb9e1d16cbe8ecd5 — attached observer to MaterialApp only when compile-time diagnostics are enabled.
  - e4fce6709436e34c55a706e1cc13a78e80acc927 — logged home artwork edge-decode and first rendered frames.
  - f67fd53eba5da94f99b5e6cd79687b63e3527a00 — logged editor image/PDF/watermark first frames.
  - 99f63f4b8f48fa93cc2838f87eb4a2210f934862 — logged paper-template logo frames.
  - 1ef3ac6b33fcc0bd6116f0d1951addabec592d2b and 4cf595a350348de06cd1db63aeab54dbe695429f — corrected observer imports and route-listener cleanup.
  - d2f95061c8bfcef30499cca5dec800d02166d1d9, 38c8cb5f3abee0d44e4b4a9362b17d12324004a3, 4a6ed836b16fd159e5aacdbdb904054939809cac — added route names for navigation/editor paths.
  - 33a244323bbcef4c0778340dcfda3811c3a47a5f — investigation-only CI trigger, SDK pin, and diagnostics define.
  - 05f5ee3957eea538ad3d93ebdcbb6cb7c74ea46c — corrected the compile-time type error found in Run #1968.
- Run #1968 (49406272068) failed at Analyze with two undefined Route.animation getter errors and two unnecessary-import infos. No tests or APK build ran. The failure was in the new probe; the code was corrected by restricting listener attachment/removal to TransitionRoute<dynamic>.
- Run #1969 (49406710493) was started for the corrected commit. At the time of this log update, its final result has not yet been confirmed.
- CI change scope: only the investigation branch was added to push triggers; only this branch is pinned to Flutter 3.50.3 and built with diagnostics enabled. Existing branch build behavior is unchanged.
- No APK has been installed; no device reproduction or performance measurement has been claimed.
- No forced Snapshotting override has been applied. Production fallback remains unchanged.
- Next: verify Run #1969; if it passes, add a narrowly scoped A/B switch for only the home/list routes that were selectively disabled, build the diagnostic variants, and test light/dark home artwork plus push/pop/back behavior on the user's Samsung device.


#### Run #1969 interim status

- Run #1969 / 49406710493, commit 05f5ee3957eea538ad3d93ebdcbb6cb7c74ea46c.
- Flutter setup and dependency resolution: success.
- flutter analyze: success.
- flutter test: success.
- flutter build apk --release with ROUTE_SNAPSHOT_DIAGNOSTICS=true: in progress at log update time.
- Artifact upload: not started; APK not yet confirmed.


### Session 3 — user fallback check and route-scoped A/B build preparation

- Date: 2026-12-15
- User-reported device result for Run #1969: application behavior was normal; no issue was observed. This validates only the diagnostic build using the existing selective Snapshotting-disable fallback. It does not test Snapshotting enabled.
- Added a compile-time experiment switch in `lib/app/exam_editor_app.dart`: `ROUTE_SNAPSHOT_FORCE_HOME_ROUTES`, default false.
- The switch changes only three route flags when true: initial Home route, `/exams`, and `/tests`. It does not modify PDF-upload or editor routes.
- Application code commit: `aef5695e25d1ed9d36f9237b2d6744dcc373ac88`.
- Updated only the investigation-branch CI path to build and upload two separate release APKs with diagnostics enabled and Flutter 3.50.3 pinned:
  - A: `route-snapshotting-A-fallback` (switch false).
  - B: `route-snapshotting-B-home-exams-tests` (switch true).
- CI workflow commit: `478f988cb30fc8359a9686220e30dd1d245c2506`.
- Run #1971 / `49410361675` was created by the workflow update and was still in progress at the time of this entry. Artifact availability and build success are not yet confirmed.
- Static repository verification confirmed the switch is present on exactly the three intended routes, the workflow defines both artifact paths, and the non-investigation branch retains its original single-APK build path.
- Compare against frozen baseline: investigation branch is 22 commits ahead, 0 behind, with merge base exactly `217a9cb4169d6d64522e8ecfdbcd16417408a039`. No merge or cherry-pick was made.
- Frozen production branch `feature/purple-template-programmatic` and Run #1967 remain untouched.
- Next: verify Run #1971 and both artifacts, then ask the user to compare A and B using identical light/dark home artwork, Exams/Tests push/pop, and back-navigation scenarios. Do not infer Snapshotting success from CI.


### Run #1971 — A/B build completed successfully

- Run: [#1971](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49410361675), Run ID `49410361675`, workflow conclusion: **success**.
- Job `verify`: success. Flutter setup, Android scaffold/configuration, dependency resolution, `flutter analyze`, `flutter test`, both release builds, and both artifact uploads completed successfully.
- The ordinary single-APK steps were correctly skipped on the investigation branch.
- Artifact A: `route-snapshotting-A-fallback`; artifact ID `16817034776`; size 37,915,883 bytes; SHA-256 `85467195a9dd12f01748a39e5b38104bc31046a7b4eefe1af220f39a6953f673`; expires 2026-12-28.
- Artifact B: `route-snapshotting-B-home-exams-tests`; artifact ID `16816298936`; size 37,915,889 bytes; SHA-256 `beccd6519f1036d59f04c35f2d38981feeb07fb7e186eee171a7236e1b237d32`; expires 2026-12-28.
- Both artifacts are attached to branch `investigation/route-snapshotting-flutter-3.50.3` at workflow head commit `478f988cb30fc8359a9686220e30dd1d245c2506`.
- Build and static validation are complete. Neither artifact has yet been reported installed/tested by the user; no runtime conclusion about Snapshotting-enabled behavior is available.
- Next gate: install A and B separately and execute identical navigation/image scenarios. Record which APK is installed for each trial. Keep the production branch frozen.


### Session 4 — Run #1971 A/B device result recorded

- Date: 2026-12-15
- Branch: investigation/route-snapshotting-flutter-3.50.3.
- Run #1971 / ID 49410361675: both A and B release APK artifacts were built successfully and uploaded; CI conclusion was success.
- Device: Samsung Galaxy S21 FE US Snapdragon variant, Snapdragon 888, 6 GB RAM, Android 16 / One UI 8 (previously reported device details).
- User-reported Variant B result: the familiar delay in Home-image appearance occurred. The logo and watermark had no reported issue.
- User-reported Variant A result: the familiar Home-image delay did not appear. The logo and watermark had no reported issue.
- Interpretation: this is a user-observed A/B difference consistent with the Snapshotting-enabled route configuration being associated with the Home-image delay in this test. It is not yet a source-level root-cause finding. No exact repeat count, recording, logs, frame-time data, or memory measurements accompanied the report.
- Decision: do not approve Variant B for production. Retain the existing selective Snapshotting-disable fallback. Do not broaden the disabled-route scope.
- Phase 1: the device comparison task is complete; the phase remains open for exact reproduction-sequence capture and diagnostic trace correlation.
- Next: inspect the available diagnostic evidence and Flutter 3.50.3 implementation before designing another candidate. Avoid speculative code changes.
- Scope control: this documentation update changes only the two investigation documents on the investigation branch. No application source, workflow, production branch, merge, or cherry-pick was changed.


### Session 5 — preliminary Flutter 3.50.3 source audit

- Date: 2026-12-15
- Source inspected at the Flutter 3.50.3 tag: `widgets/routes.dart`, `material/page_transitions_theme.dart`, `material/predictive_back_page_transitions_builder.dart`, and `widgets/snapshot_widget.dart`.
- Confirmed source behavior: Android's default `PageTransitionsTheme` builder is `PredictiveBackPageTransitionsBuilder`. For ordinary programmatic push/pop (when no predictive-back gesture is in progress), it falls back to `FadeForwardsPageTransitionsBuilder`; the latter's fade/slide transition and delegated transition do not use the route's `allowSnapshotting` flag to create a SnapshotWidget.
- Confirmed source behavior: the Flutter `SnapshotWidget` render object captures a child raster using `OffsetLayer.toImageSync` when snapshotting is active and no cached raster exists; it can then paint the cached raster instead of the live child. This describes the framework mechanism, not proof that this app's tested navigation used it.
- Critical correction to the A/B interpretation: the Run #1971 variants changed `allowSnapshotting` on the target routes, but we have not proven that the transition builder on the device consumed that flag. Under the default Android 16 programmatic navigation path, the inspected framework code suggests it does not. The user's A/B visual difference remains recorded as an observation, but it does not yet establish Snapshotting as the cause.
- The app's `AppTheme` does not explicitly set `platform` or `pageTransitionsTheme`; verify effective runtime theme and any wrapper overrides before finalizing the path.
- Probe review: diagnostic output is `debugPrint` device logging, no A/B logcat/trace has been supplied, SnapshotWidget capture is not directly instrumented, and the Home image first-frame marker is one-shot per asset label per process. The alternate scroll-layout image call site lacks the frameBuilder marker. These limitations prevent event-order reconstruction from the current evidence alone.
- No root cause declared. No app code or CI workflow changed in this audit. Production branch and Run #1967 remain untouched.
- Next action: establish the actual device transition path and reproduction gesture, then prepare a controlled test-only transition that demonstrably uses SnapshotWidget; improve per-navigation image timing/log retrieval before another A/B build.


### Session 6 — system Back clarification

- User confirmed: they always return using the phone's system Back control, never the in-app Back button.
- This excludes the in-app Back-button path for the reported reproduction.
- Remaining ambiguity: whether the phone is configured for three-button navigation (tap Back) or gesture navigation (swipe inward from the screen edge). This matters because Flutter's predictive-back gesture path differs from ordinary system Back handling.
- Next: ask only which system navigation method is active, then map the observed path against Flutter 3.50.3. No APK or code change is warranted yet.


### Session 7 — Variant B retested with three-button system Back

- Date: 2026-12-15
- User repeated the Variant B test using Android's three-button navigation Back control.
- Result: the same Home-image delay was present. This is distinct from the previously reported edge-swipe test, which also showed the delay.
- The earlier Variant A test did not show the delay. Logo and watermark remained unaffected in the reported B tests.
- Flutter 3.50.3 source cross-check: `handleStartBackGesture` rejects a `PredictiveBackEvent` when `isButtonEvent` is true, so this event does not start `route.popGestureInProgress`. The default `PredictiveBackPageTransitionsBuilder` therefore selects its non-gesture `FadeForwardsPageTransitionsBuilder` fallback.
- The inspected FadeForwards transition path does not use `allowSnapshotting` to create/use SnapshotWidget. Thus the three-button result further weakens the claim that SnapshotWidget or the route flag alone explains the delay. The effective runtime builder and any app-level transition overrides/wrappers still need verification.
- Evidence limit: user-reported visual result only; no logcat, trace, frame timings, recording, or repeat count supplied.
- Decision: no new APK or code change from this result. Variant B remains unapproved; keep the selective production fallback and frozen production branch unchanged.
- Next: verify the effective transition builder at runtime and identify any alternate path/wrapper that could make the A/B flag consequential. Design instrumentation before another build.

### Session 5 — route-return reproduction refinement and Flutter transition cross-check

- Date: 2026-12-15
- Working branch: investigation/route-snapshotting-flutter-3.50.3.
- User clarified Variant B behavior on the Samsung Galaxy S21 FE:
  - Cold launch: no Home-image delay.
  - Staying on Home and temporarily backgrounding/resuming: no delay by itself.
  - Entering Exams (/exams) and returning: delay appears.
  - Entering Tests (/tests) and returning: delay appears.
  - Entering the PDF-upload flow (/upload-pdf) and returning: delay appears.
- This is recorded as user-reported device behavior; no screen recording, device log, exact repeat count, frame-time trace, or memory measurement was supplied.
- Source review confirmed that the Home route is retained beneath pushed routes in HomeNavigationShell; the three flows are pushed through its Navigator.
- The A/B switch affects the initial Home route, /exams, and /tests. The /upload-pdf route does not explicitly set allowSnapshotting and retains the framework default.
- AppTheme.lightTheme and darkTheme do not set pageTransitionsTheme or platform.
- Flutter 3.50.3 source identifies PredictiveBackPageTransitionsBuilder as the Android default. A three-button Back event does not start route.popGestureInProgress; the builder uses its FadeForwardsPageTransitionsBuilder fallback. The inspected FadeForwards implementation does not use SnapshotWidget.
- Consequence: the three-button reproduction weakens a direct SnapshotWidget-only explanation. The effective runtime transition path, including any delegated transition, still requires verification.
- Diagnostic limitation confirmed: RouteSnapshottingDiagnostics.imageFrame records only the first frame per source label for the entire process. It cannot characterize image readiness or frame delivery on subsequent Home returns.
- Current interpretation: the reproducible trigger is the shared return to the retained Home route after any of the three flows. This is not yet a root-cause finding.
- Next action: design/implement narrowly scoped diagnostics for effective transition path, per-return route lifecycle, and repeat image readiness/frame events before producing another APK. No application behavior change is authorized by this entry.
- Changes in this session: documentation only. No application source, CI workflow, build configuration, production branch, merge, or cherry-pick was changed.
- Frozen production branch feature/purple-template-programmatic at 217a9cb4169d6d64522e8ecfdbcd16417408a039 remains untouched.
### Session 6 — route-return diagnostics implemented

- Date: 2026-12-15
- Working branch: `investigation/route-snapshotting-flutter-3.50.3`.
- Updated `RouteSnapshottingDiagnostics.imageFrame` to record every frameBuilder callback invocation with a sequence number, frame/waiting state, sync-load flag, current route, route Snapshotting flag, platform, and ThemeData-selected transition builder.
- Added the same image callback probe to both Home artwork layout branches; previously the scroll-layout branch had no probe.
- Added numbered `HOME_RETURN` logging when a popped route returns to the root route named `/`. Existing route push/pop, route animation, app lifecycle, and transition frame timing logging remain.
- CI workflow now produces one diagnostic APK on this branch using the already tested Variant B route settings and `ROUTE_SNAPSHOT_DIAGNOSTICS=true`; artifact name `route-return-diagnostics-B`.
- Scope: no route configuration, Snapshotting flag, transition implementation, image provider/cache, or visible rendering behavior was changed. Application source changes are diagnostic callbacks only.
- Interpretation limit: the logged transition is the platform-selected builder in the active ThemeData; it does not establish whether a delegated transition wraps it at runtime.
- Interpretation limit: `Image.frameBuilder` logs callback invocations, not independent proof of new image decode/delivery. No second ImageStream subscription was added because that could perturb image loading.
- The `HOME_RETURN` marker currently requires the destination route name `/`; inspect actual route labels in device logs.
- Commits: helper `7c9ee361db28c06a973d70a3b8034b5765d1ee9a`; Home probe `03c0c5602e5fefd0513ee11da718ddf4c6755b99`; workflow `b50dc9415e0de8d1b7abf5240789f44f85e9c45c`.
- CI Run #1984 / `49535967605` was observed in progress. No build success or artifact availability is claimed at this point.
- Production branch `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039` was not modified.