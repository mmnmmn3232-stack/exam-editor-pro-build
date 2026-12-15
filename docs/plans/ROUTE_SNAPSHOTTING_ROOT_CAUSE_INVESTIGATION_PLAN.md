# Route Snapshotting Root-Cause Investigation Plan

- Status: **Phase 1 — route-scoped A/B device comparison completed; root-cause investigation remains open**
- Scope: Exam Editor Pro / Noon
- Working branch: `investigation/route-snapshotting-flutter-3.50.3`
- Frozen production baseline: `feature/purple-template-programmatic`
- Baseline commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`
- Baseline workflow: [Run #1967](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396762311)
- Framework target stated for this investigation: Flutter **3.50.3** (must be verified and pinned before experiments)

## 1. Purpose and decision to be made

Find and prove a root-cause solution for the observed stale/delayed static-image presentation associated with route transitions and Flutter Route Snapshotting, while retaining Snapshotting's transition-performance benefits where technically possible.

The investigation must not assume that Snapshotting itself is defective. It must distinguish among image decode/readiness timing, frame scheduling, route transition lifecycle, snapshot capture/refresh behavior, image-provider/cache behavior, and framework implementation constraints.

The final decision must be evidence-based:

1. **Accept a root-cause solution** only if image correctness, transition smoothness, memory behavior, route lifecycle behavior, and release build integrity all pass the gates in this plan.
2. **Reject or defer a candidate** if it fixes image appearance by creating unacceptable performance, memory, stability, compatibility, or maintenance costs.
3. If no safe root solution is proven, preserve the existing selective `allowSnapshotting: false` production workaround as the approved fallback. Do not broaden the workaround to the whole application.

## 2. Immutable baseline and branch governance

### Production baseline

The following is the known-good fallback and must remain unchanged during this investigation:

- Branch: `feature/purple-template-programmatic`
- Commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`
- Run: #1967 / ID `49396762311`

The user has tested this build and confirmed that the primary delayed-image problem disappeared after selective Snapshotting disablement.

### Investigation branch

All research notes, probes, candidate code, tests, and experiments belong on:

`investigation/route-snapshotting-flutter-3.50.3`

This branch was created directly from the frozen baseline commit. Verify that ancestry before the first code change.

### Non-negotiable controls

- Never commit, push, rebase, reset, or otherwise modify the frozen production branch as part of this investigation.
- Do not merge, cherry-pick, or synchronize unrelated branches.
- Do not change the fallback implementation while testing candidates.
- Keep experiments isolated and reversible; record each candidate commit and its exact diff.
- No production adoption without explicit user approval after evidence review.
- Do not treat a successful APK build as proof that the runtime issue is fixed.

## 3. Investigation phases and exit gates

### Phase 0 — Establish exact, reproducible baseline

**Tasks**
1. Verify the investigation branch HEAD equals the frozen baseline SHA.
2. Identify the exact Flutter SDK used by the successful baseline build, including Flutter framework revision, Dart version, and engine revision. Do not infer this solely from a moving `stable` channel label.
3. Verify the project’s actual SDK constraints and CI workflow behavior.
4. Record Android device/build details and the exact routes where the issue was observed.
5. Preserve the current production workaround and record the affected route list from source.

**Evidence**
- Branch ancestry and clean working-tree evidence.
- Flutter/Dart/engine version output.
- Baseline CI run and build configuration.
- Reproduction steps, route inventory, device details, and screen recordings/logs where available.

**Exit gate:** The SDK and reproduction environment are pinned well enough that two candidate runs can be compared fairly. If the baseline symptom cannot be reproduced under a controlled test, investigate the discrepancy before proposing a fix.

### Phase 1 — Reproduce and instrument the behavior

**Tasks**
1. Build a minimal reproduction inside the investigation branch, or isolate the smallest existing route/image flow that still reproduces the behavior.
2. Cover both static asset images and any other image-provider types actually used by the app.
3. Instrument image lifecycle events where feasible: provider resolution, decode completion, first paint, route push/pop, transition start/end, app lifecycle resume, and frame timing.
4. Separate cold launch, first visit, warm revisit, route return, and resume-from-background cases.
5. Compare the current selective-disable fallback against a controlled Snapshotting-enabled candidate without changing the frozen production branch.

**Required scenarios**
- Cold launch into the home route.
- First presentation of each home artwork variant.
- Push to and pop from exam/test lists.
- Enter editor creation, PDF import, and existing-document routes.
- Return to a route after it has been covered by another route.
- Background/resume and repeated navigation.
- Light and dark themes.
- Repeated runs after image cache warm-up and after a clean app restart.

**Exit gate:** A repeatable test matrix identifies when the symptom occurs and provides observable evidence that distinguishes image readiness from snapshot capture/refresh timing.

### Phase 2 — Inspect Flutter 3.50.3 implementation

**Tasks**
1. Check out the exact Flutter 3.50.3 source revision identified in Phase 0; record its framework and engine SHAs.
2. Trace the route transition and Snapshotting implementation from the public route API down to the actual snapshot capture, caching, invalidation, and rendering path.
3. Trace how live image widgets, image streams, decoded frames, repaint boundaries/layers, and route lifecycle events interact with that path.
4. Inspect the relevant framework tests and existing regression coverage.
5. Identify public extension points and constraints before considering a framework patch.
6. Confirm every technical claim against the checked-out source and tests; distinguish documented API behavior from observations in implementation.

**Deliverable:** A source-backed root-cause report with file paths, symbols, call flow, lifecycle sequence, and a clear statement of what is and is not controllable from application code.

**Exit gate:** A falsifiable root-cause hypothesis is supported by source inspection and instrumentation. No speculative framework modification proceeds without this gate.

### Phase 3 — Evaluate solution candidates

Evaluate candidates in this order, without presuming any candidate is viable:

1. **Image readiness / lifecycle coordination:** ensure the correct decoded image state is ready before the relevant transition or snapshot event, without introducing visible stalls or unnecessary eager decoding.
2. **Snapshot invalidation / refresh correctness:** determine whether the snapshot can be refreshed or invalidated at the correct lifecycle point through supported APIs.
3. **Layering or composition boundary:** investigate whether a narrowly scoped live-image layer can coexist with the route snapshot without breaking clipping, transforms, semantics, hit testing, or transitions.
4. **Framework-level correction:** only if source evidence proves the defect is inside Flutter and no safe public application-level mechanism can address it. Keep any patch minimal, isolated, documented, and maintainable; assess the cost of carrying a custom Flutter SDK.
5. **Selective live-content fallback:** retain selective Snapshotting disablement on only the affected routes if other candidates fail acceptance.

For each candidate document:
- Hypothesis and causal mechanism.
- Exact files/APIs/framework code involved.
- Expected behavior and failure modes.
- Memory and frame scheduling implications.
- Compatibility and maintenance cost.
- Reversibility and rollback commit.
- Test results, including negative results.

**Exit gate:** One candidate has a plausible, source-supported mechanism and a testable implementation plan. User approval is required before a consequential framework or application implementation if its scope exceeds the agreed investigation.

### Phase 4 — Implement a controlled candidate

**Tasks**
1. Implement only the selected candidate on the investigation branch.
2. Keep the diff limited to the proven cause; avoid unrelated refactoring or feature work.
3. Add regression tests for the reproduction and route/image lifecycle scenarios.
4. Add comments only where they explain non-obvious lifecycle or framework constraints.
5. Record the candidate commit and compare its diff against the baseline.

**Exit gate:** Automated tests demonstrate the candidate behavior, and code review finds no unrelated changes or hidden broad Snapshotting disablement.

### Phase 5 — Functional, performance, and memory validation

Run the same test matrix against:
- A: the frozen production fallback (selective Snapshotting disablement).
- B: the candidate root-cause solution with Snapshotting retained where intended.
- C: the unmodified Snapshotting behavior, only where a controlled test can safely enable it.

**Functional acceptance**
- No missing, stale, frozen, late, or incorrectly themed image in the required scenarios.
- Correct behavior on push, pop, repeated navigation, cold launch, and resume.
- No broken route state, gestures, semantics, clipping, or rendering order.
- No regressions in editor entry, PDF import, or existing-document navigation.

**Performance and memory acceptance**
- Measure transition frame times and jank using the same device, build mode, route sequence, and repeat count.
- Record frame build/raster timings and missed-frame/jank indicators using Flutter performance tooling.
- Record memory (including peak and post-navigation steady-state memory) using the same profiling method.
- Check for image decode spikes, duplicate retained images, unbounded cache growth, and memory not released after route disposal.
- Compare results against candidate A. A candidate must not create a material regression; numerical tolerances must be agreed and recorded from measured baseline data before final acceptance, rather than invented after seeing results.

**Device coverage**
- Use the available Samsung Galaxy S21 FE Snapdragon 888 / 6 GB device as one validation device.
- Add at least one genuinely lower-tier Android device if available; otherwise record this coverage gap explicitly.
- Test release/profile behavior, not debug-only observations.

**Exit gate:** All functional scenarios pass and performance/memory results meet predeclared thresholds on the available device matrix. Any untested device class remains an explicit limitation.

### Phase 6 — Final regression and release readiness

**Tasks**
1. Run formatting, static analysis, unit/widget/integration tests available for the project.
2. Run the complete Flutter CI workflow from the investigation branch.
3. Verify the workflow actually ran dependency resolution, `flutter analyze`, `flutter test`, and `flutter build apk --release`.
4. Confirm the produced APK exists, is non-empty, and is the artifact from the candidate commit.
5. Install the release APK on the validation device and repeat the acceptance scenarios.
6. Inspect workflow logs and artifact metadata; record the run ID, commit SHA, artifact name, and checksum if available.
7. Produce a final evidence report and recommendation: accept, reject, or retain fallback.

**Important CI note:** At plan creation, `.github/workflows/flutter-ci.yml` uses an explicit push-branch allowlist that does not include this investigation branch. A push to this branch therefore must not be assumed to trigger CI. Before the final build, either:
- run the existing workflow manually with `workflow_dispatch` targeting this branch, if supported and available; or
- make a narrowly scoped, separately reviewed CI configuration change to include this branch.

Do not alter CI merely to create a build before the candidate is ready. APK artifact upload behavior must be checked against the actual workflow and repository policy at execution time.

**Final exit gate:** A release APK is built from the reviewed candidate commit, automated checks pass, runtime validation passes, and the user explicitly approves the evidence-based result.

## 4. Required comparison record

For every candidate, maintain a table with:

| Field | Required record |
|---|---|
| Candidate ID | Stable identifier |
| Commit | Exact SHA |
| Flutter SDK | Version, framework SHA, engine SHA |
| Device | Model, chipset, RAM, Android version |
| Build mode | Profile or release |
| Scenarios | Exact test matrix subset |
| Image correctness | Pass/fail with evidence |
| Frame performance | Measurements and method |
| Memory | Baseline, peak, steady state |
| Regression tests | Commands and results |
| CI | Workflow run URL and conclusion |
| APK | Artifact identity and checksum if available |
| Decision | Accept / reject / investigate |

## 5. Rollback and stop conditions

Stop a candidate and return to the last known-good investigation-branch commit if it:
- causes missing, stale, frozen, or delayed images;
- creates material frame-time or memory regression;
- breaks route transitions, editor entry, PDF import, or navigation state;
- depends on fragile private APIs or an unmaintainable custom engine without explicit approval;
- cannot be reproduced or validated reliably.

The production fallback remains the frozen branch and commit recorded above. Returning to it does not require a merge or modification of that branch.

## 6. What this plan does not authorize

This document authorizes a disciplined investigation on the dedicated branch. It does **not** authorize:
- modifying the frozen production branch;
- merging branches or changing the default branch;
- broad application-wide Snapshotting disablement;
- adopting a custom Flutter SDK or engine patch without review;
- unrelated product fixes or refactors;
- declaring success from CI alone without runtime and performance evidence.

## 7. Initial status

At the time this plan is created:
- The investigation branch exists and points to the frozen production baseline commit.
- The production fallback has been tested by the user and the primary image-delay problem was reported resolved.
- No root-cause solution has yet been established.
- No new implementation candidate has been accepted.
- The next action is Phase 0: verify the exact SDK revision and establish the reproducible baseline.


## 8. Phase 0 — verified baseline inventory (2026-12-15)

### Frozen baseline and SDK identity

- Baseline Actions run: [Run #1967](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49396762311).
- Baseline commit: `217a9cb4169d6d64522e8ecfdbcd16417408a039`.
- The run's job log records the Flutter action setup argument `-n '3.50.3'`, SDK directory `stable-3.50.3-x64`, and cache key containing framework revision `493b58a7f990b9f69491a0116208c713946ece77`.
- Flutter tag `3.50.3` resolves to framework commit `493b58a7f990b9f69491a0116208c713946ece77`.
- The Flutter 3.50.3 tag's `bin/internal/engine.version` is `95122026668d749d712dbdb069255e7385e5029f`.
- The same tag's `DEPS` pins Dart source revision `a1c36d80a694895d4174b7229251261d7d524d2d`; Flutter 3.50.3 release metadata identifies the bundled Dart SDK as 3.14.3.
- Evidence sources: [Flutter 3.50.3 tag](https://github.com/flutter/flutter/tree/3.50.3), [Flutter DEPS](https://github.com/flutter/flutter/blob/3.50.3/DEPS), [engine.version](https://github.com/flutter/flutter/blob/3.50.3/bin/internal/engine.version), and the Run #1967 job log.

### Project route inventory at the frozen baseline

- `lib/app/exam_editor_app.dart`: the initial `MaterialPageRoute` for `HomeNavigationShell` explicitly sets `allowSnapshotting: false`.
- The same file's Exams and Tests navigation routes to `ExamHomePage` explicitly set `allowSnapshotting: false`.
- The Home screen's Upload PDF navigation route to `ExamHomePage(autoStartUpload: true)` does not explicitly set the flag and therefore inherits the framework default.
- `lib/features/exams/exam_home_page.dart`: the create, upload-to-editor, and open-existing-document routes to `ExamEditorPage` explicitly set `allowSnapshotting: false`.
- `lib/features/editor/exam_editor_page.dart`: the nested routes to the question editor, question-management page, and sheet-settings page do not explicitly set the flag; they inherit the framework default unless their route type or surrounding configuration changes that behavior.
- These are route-configuration observations, not proof that each route reproduces the image symptom.

### Image-source inventory

- `lib/features/home/noon_home_page.dart`: two `Image.asset` call sites (lines 232 and 357 in the baseline source), corresponding to home-screen artwork/background usage.
- `lib/features/editor/exam_editor_page.dart`: `Image.file` usage for imported PDF page backgrounds, document image elements, and the watermark logo.
- `lib/widgets/exam_paper_template.dart`: custom school logo via `Image.file` and default school logo via `Image.asset('assets/images/school_logo_noon.png')`.
- The inventory identifies image-provider families and call sites; it does not yet establish which provider timing or route snapshot is causal.

### CI reproducibility finding

- Run #1967 did use Flutter 3.50.3, as proven by its job log and matching framework-revision cache key.
- The checked-in `.github/workflows/flutter-ci.yml` currently requests `channel: stable` without an explicit `flutter-version: 3.50.3`. Thus, the historical run is identified exactly, but future runs are not version-pinned by the workflow and could resolve a later stable SDK.
- The investigation branch is absent from the workflow's explicit push-branch allowlist. `workflow_dispatch` is declared, but manual dispatch to this branch must be verified before the final candidate build.
- No CI configuration was changed in this phase.

### Phase 0 conclusion

The frozen baseline, exact Flutter framework revision, engine revision, Dart SDK version/source revision, route configuration, and principal image-provider call sites have been inventoried. Phase 0 is complete. The original symptom's exact tap-by-tap reproduction sequence and route-specific trigger remain unproven and are Phase 1 work. No application code, CI configuration, or frozen production branch was modified during this phase.


## 9. Phase 1 — diagnostic instrumentation design (2026-12-15)

### Diagnostic implementation added on the investigation branch

An opt-in probe was added under lib/diagnostics/route_snapshotting_diagnostics.dart. It is disabled by default and enabled only with --dart-define=ROUTE_SNAPSHOT_DIAGNOSTICS=true.

When enabled, it records:
- Navigator push/pop/remove/replace events and route animation status.
- The route label and its effective allowSnapshotting value.
- Frame build/raster/total durations while a route transition is active.
- First rendered image frames for the home light/dark artwork, editor PDF background, document image, watermark, and paper-template logos.
- Start/completion of the separate home-artwork edge-pixel decode used by the page background FutureBuilder.
- App lifecycle state changes.

The probe uses Image.frameBuilder and does not resolve image providers or request additional decodes. It is compile-time opt-in; the normal build path leaves the observer unattached and image callbacks inert.

### Route labeling

Named the primary navigation and editor routes so captured logs can be mapped to:
- /exams, /tests, /upload-pdf
- /editor/create, /editor/import-pdf, /editor/open-existing
- /editor/question-edit, /editor/question-management, /editor/sheet-settings

The initial route retains its existing initial-route setting.

### Diagnostic CI isolation

The existing workflow was changed narrowly:
- Added only investigation/route-snapshotting-flutter-3.50.3 to the push allowlist.
- Pins Flutter 3.50.3 only when the current ref is this investigation branch.
- Enables ROUTE_SNAPSHOT_DIAGNOSTICS=true only for builds on this branch.
- Other branches retain their existing Flutter channel/build command behavior.

This is an investigation-only build path, not a production release change. The workflow's APK artifact upload step is used for the diagnostic APK so it can be installed on the validation device.

### Validation status and limits

- Run #1968 failed at flutter analyze: the initial probe attempted to read animation from base Route, which does not expose that getter. The probe was corrected to observe only TransitionRoute<dynamic>; redundant imports were removed.
- Run #1969 is the validation run for that correction. Its outcome must be checked before treating the probe as buildable.
- No APK from the corrected probe has yet been installed or exercised on the Samsung device.
- No root cause is established. The original user-visible check remains light/dark home artwork, navigation transitions, and back navigation.
- Snapshotting has not been forcibly re-enabled on production-fallback routes yet. A route-scoped A/B switch must be added only for the affected home/navigation route set; no app-wide override is allowed.

### Phase 1 current exit status

Phase 1 is in progress. Instrumentation source is present, but the diagnostic build must pass, then the baseline and route-scoped Snapshotting-enabled variants must be exercised with the same scenario sequence and device. Do not proceed to Phase 2 root-cause claims until the reproduction matrix yields usable evidence.


### Run #1969 interim validation update

- Run: [#1969](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49406710493), commit 05f5ee3957eea538ad3d93ebdcbb6cb7c74ea46c.
- The Flutter action setup, Android scaffold, dependency resolution, and flutter analyze steps completed successfully.
- flutter test completed successfully.
- The release APK build was still in progress at the time of this update; no APK or artifact is declared available yet.


## 10. Phase 1 — device fallback check and route-scoped A/B preparation (2026-12-15)

### Run #1969 device check

- Diagnostic fallback APK: Run #1969 / ID `49406710493`.
- The user installed and exercised this build on the Samsung Galaxy S21 FE Snapdragon device.
- User-reported result: application behavior was normal; no issue was observed in the tested usage.
- This is a functional observation of the existing selective-disable fallback with diagnostics enabled. It is not evidence that Snapshotting-enabled routes are safe, and no frame-time, memory, or device-log measurements were supplied.
- The earlier CI result for Run #1969 is successful; the user test result is recorded separately from CI evidence.

### Route-scoped A/B implementation

- Working branch: `investigation/route-snapshotting-flutter-3.50.3`.
- Code change commit: `aef5695e25d1ed9d36f9237b2d6744dcc373ac88`.
- CI workflow change commit: `478f988cb30fc8359a9686220e30dd1d245c2506`.
- The compile-time switch `ROUTE_SNAPSHOT_FORCE_HOME_ROUTES` defaults to `false`.
- Variant A leaves the switch false and preserves the existing selective Snapshotting-disable fallback.
- Variant B sets the switch true, changing only `allowSnapshotting` on the initial Home route, `/exams`, and `/tests`.
- No other route's Snapshotting setting is changed by this switch. The PDF-upload route and editor routes remain as configured before this experiment.
- Both variants use Flutter 3.50.3 and `ROUTE_SNAPSHOT_DIAGNOSTICS=true`, and are built as separate release APK artifacts from the same workflow run.
- Artifact names: `route-snapshotting-A-fallback` and `route-snapshotting-B-home-exams-tests`.
- The workflow change is conditional on the investigation branch; non-investigation branches retain their prior single-APK build path.
- Diff review against the frozen baseline confirms the experiment remains on the dedicated investigation branch. No merge or cherry-pick was performed, and the production branch was not modified.

### CI execution status

- Run #1971 / ID `49410361675`: [GitHub Actions run](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49410361675).
- Run was observed in progress during this documentation update; Flutter setup was running. Analyze, tests, both APK builds, and artifact uploads were not yet confirmed.
- The next evidence gate is successful completion of Analyze/Test and both distinct APK artifact uploads, followed by installation and identical device scenarios for A and B.

### Phase 1 conclusion at this point

The user has confirmed normal behavior on the diagnostic fallback. The route-scoped A/B switch and two-artifact workflow have been submitted, but no conclusion about Snapshotting-enabled behavior can be drawn until Variant B is installed and tested. No root cause is established; Phase 2 source investigation remains pending.


### Run #1971 — A/B build completed successfully

- Run: [#1971](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49410361675), Run ID `49410361675`, workflow conclusion: **success**.
- Job `verify`: success. Flutter setup, Android scaffold/configuration, dependency resolution, `flutter analyze`, `flutter test`, both release builds, and both artifact uploads completed successfully.
- The ordinary single-APK steps were correctly skipped on the investigation branch.
- Artifact A: `route-snapshotting-A-fallback`; artifact ID `16817034776`; size 37,915,883 bytes; SHA-256 `85467195a9dd12f01748a39e5b38104bc31046a7b4eefe1af220f39a6953f673`; expires 2026-12-28.
- Artifact B: `route-snapshotting-B-home-exams-tests`; artifact ID `16816298936`; size 37,915,889 bytes; SHA-256 `beccd6519f1036d59f04c35f2d38981feeb07fb7e186eee171a7236e1b237d32`; expires 2026-12-28.
- Both artifacts are attached to branch `investigation/route-snapshotting-flutter-3.50.3` at workflow head commit `478f988cb30fc8359a9686220e30dd1d245c2506`.
- Build and static validation are complete. Neither artifact has yet been reported installed/tested by the user; no runtime conclusion about Snapshotting-enabled behavior is available.
- Next gate: install A and B separately and execute identical navigation/image scenarios. Record which APK is installed for each trial. Keep the production branch frozen.


## 11. Phase 1 — user-reported A/B device comparison (2026-12-15)

### Test evidence

The user installed and tested both release variants from Run #1971 on the same Samsung Galaxy S21 FE Snapdragon device:

- **Variant B** (route-snapshotting-B-home-exams-tests): the familiar delay in displaying the Home images remained/returned. The school/template logo and watermark showed no reported problem.
- **Variant A** (route-snapshotting-A-fallback): the familiar Home-image delay was not observed. No issue was reported for the logo or watermark.

The comparison is recorded strictly at the level reported by the user. No screen recording, device log, exact repetition count, frame-time trace, or memory measurement was supplied with this result.

### Interpretation and limits

- In this tested configuration, enabling Snapshotting on the initial Home route, /exams, and /tests correlates with the return of the Home-image delay; the fallback A did not show that delay.
- The result is evidence against adopting this B configuration. It does **not** establish the internal root cause, prove that every Snapshotting-enabled route is affected, or isolate whether the cause is image readiness, frame scheduling, snapshot capture/refresh, provider/cache behavior, or another lifecycle interaction.
- The unaffected logo and watermark are useful negative observations, but they do not by themselves identify the cause.
- No performance or memory conclusion can be drawn because no measurements were supplied.

### Phase 1 status and next gate

The route-scoped A/B device comparison has been performed and its user-reported visual outcome is recorded. Phase 1 is **not fully closed**: the exact reproduction sequence and diagnostic trace correlation remain outstanding. Proceed next with evidence review of the diagnostic logs and Flutter 3.50.3 source path before proposing another implementation candidate.

Variant B is not approved for production. Preserve the selective allowSnapshotting: false fallback. The frozen production branch, baseline commit, and Run #1967 remain unchanged; no merge or cherry-pick is authorized or performed by this update.


## 12. Phase 2 — preliminary Flutter 3.50.3 transition-path source audit (2026-12-15)

### Source files inspected

- `packages/flutter/lib/src/widgets/routes.dart` at Flutter tag `3.50.3`: `TransitionRoute.allowSnapshotting` defaults to true and documents snapshot use only for transitions whose builders support it.
- `packages/flutter/lib/src/material/page_transitions_theme.dart` at Flutter tag `3.50.3`: `PageTransitionsTheme` selects the transition builder using `Theme.of(context).platform`. Its default Android builder is `PredictiveBackPageTransitionsBuilder`.
- `packages/flutter/lib/src/material/predictive_back_page_transitions_builder.dart` at Flutter tag `3.50.3`: for ordinary programmatic navigation when `route.popGestureInProgress` is false, `PredictiveBackPageTransitionsBuilder` delegates to `FadeForwardsPageTransitionsBuilder`. The predictive-back gesture path is a separate shared-element transition.
- `packages/flutter/lib/src/widgets/snapshot_widget.dart` at Flutter tag `3.50.3`: the render object captures its child through `OffsetLayer.toImageSync` when snapshotting is enabled and no cached raster exists; while a cached raster is used, the child is painted through that image. When snapshotting is disabled, the live child is painted and the retained raster is disposed.

### Critical A/B validity finding

The app's `AppTheme.lightTheme` and `darkTheme` do not set a custom `pageTransitionsTheme` or `platform`. On the reported Android device, the framework's default Android transition selection therefore needs to be treated as `PredictiveBackPageTransitionsBuilder` unless runtime evidence shows an override elsewhere.

For ordinary push/pop navigation, that builder falls back to `FadeForwardsPageTransitionsBuilder`. Its transition implementation is Fade/Slide; its delegated transition also does not use the `allowSnapshotting` argument. The `SnapshotWidget` implementation found in this source path is used by `ZoomPageTransitionsBuilder`, not by the ordinary Android 16 FadeForwards path. Predictive-back gesture handling is a distinct path and must not be conflated with button-driven navigation.

**Consequence:** the Run #1971 A/B switch changed route flags, but the source audit has not established that those flags actually activated SnapshotWidget on the navigation actions used in the user's test. The reported B-vs-A visual difference remains a valid observation, but it is not yet a valid causal demonstration that Route Snapshotting caused the delay. The earlier interpretation that B's result demonstrates a Snapshotting/image interaction is therefore downgraded to an unverified correlation pending confirmation of the effective transition path.

### SnapshotWidget mechanism — candidate hypothesis only

The framework source shows a plausible mechanism for a transition builder that does use SnapshotWidget: on the first paint with snapshotting enabled, the child is rasterized synchronously from the current painted layer via `toImageSync`; subsequent paints can display the retained raster instead of live child widgets until snapshotting is disabled or the cache is cleared. If an image's decoded frame is not yet available at the capture paint, a snapshot could preserve the pre-image visual state for the duration of that snapshot. This is a **testable hypothesis**, not a confirmed explanation of this app's observed delay.

### Instrumentation limitation found

The app-side probe logs to `debugPrint` (device log output), and no device log/trace was supplied for either A or B. It does not instrument SnapshotWidget capture/cache events directly. In addition, the Home image first-frame probe is process-wide one-shot per asset label, so it cannot independently timestamp every later route revisit; the alternate scroll-layout Image.asset call site also has no frameBuilder hook. Consequently, the current probe cannot by itself establish the exact snapshot-capture/image-frame ordering across repeated transitions.

### Required next action before another APK

1. Verify the runtime `ThemeData.platform` and effective `PageTransitionsBuilder` on the device/build; inspect any wrapper/package behavior that could override the standard Flutter defaults.
2. Record whether the user's reproduction was a button-driven push/pop, system back button, or predictive-back edge gesture. Keep these as separate cases.
3. Build a test-only, explicitly controlled transition path that demonstrably invokes SnapshotWidget for the target route pair, or otherwise instrument the actual transition builder in use. Keep the A/B variants identical except for the snapshot behavior being tested.
4. Improve image timing instrumentation to log each relevant image frame event per navigation cycle and make device logs retrievable; add capture-path evidence only through a supported test/instrumentation seam. Do not infer snapshot capture from `allowSnapshotting=true` alone.

No root cause is declared and no application implementation candidate is approved by this source audit. Preserve the production fallback and keep all further work on the investigation branch.


### User clarification — back navigation method (2026-12-15)

The user clarified that they always use the phone's system Back control, not an in-app Back button. This narrows the reproduction to system-initiated Back. It does **not yet** distinguish Android's three-button navigation Back control from the edge-swipe predictive-back gesture; record that distinction before assigning the exact Flutter transition path. Do not classify this as an in-app button-driven pop.


### Follow-up device test — Variant B with three-button system Back (2026-12-15)

The user repeated Variant B using Android's three-button navigation and reported that the same Home-image delay was still present. This is a separate confirmation from the earlier edge-swipe test:

- Edge-swipe predictive Back in B: delay reported.
- Three-button system Back in B: same delay reported.
- Earlier Variant A test: delay not observed.
- Logo and watermark: no issue reported in either B test.

The Flutter 3.50.3 source path was checked against this clarification. In `_PredictiveBackGestureDetectorState.handleStartBackGesture`, a back event marked `isButtonEvent` is explicitly excluded from starting a route pop gesture. Consequently, `route.popGestureInProgress` is not set by that button event. `PredictiveBackPageTransitionsBuilder` then takes its non-gesture fallback, `FadeForwardsPageTransitionsBuilder`. This is distinct from the edge-swipe predictive-back transition.

This matters because the inspected FadeForwards path does not consume `allowSnapshotting` to instantiate/use SnapshotWidget. Therefore, the three-button reproduction is additional evidence that the observed delay cannot currently be attributed to SnapshotWidget or to the route flag alone. It also makes it especially important to verify the app's effective runtime transition builder and any wrappers/overrides before designing another experiment.

The user result is visual testimony only; no device log or trace was supplied. Do not infer that every system-back implementation or every route uses this exact path without runtime verification. No new APK, code change, merge, or production-branch modification is authorized by this observation. Keep B unapproved and preserve the frozen production fallback.

## 10. Phase 1 — route-return reproduction refinement and transition-source cross-check (2026-12-15)

### User-reported reproduction refinement

The user clarified the Variant B behavior on the Samsung Galaxy S21 FE:

- Cold launch into Home: no delayed-image symptom.
- Remaining on Home and temporarily backgrounding/resuming the app: no symptom by itself.
- Entering Exams (/exams) and returning to Home: symptom appears.
- Entering Tests (/tests) and returning to Home: symptom appears.
- Entering the Home PDF-upload flow (/upload-pdf) and returning to Home: symptom appears.

This is user-observed runtime evidence. No recording, route trace, repeat count, frame-time capture, or memory measurement accompanied the report.

### Source facts checked during this session

- In the investigation branch current exam_editor_app.dart, the A/B switch controls Snapshotting on the initial Home route, /exams, and /tests. The /upload-pdf route does not explicitly set allowSnapshotting, so it retains the framework default.
- The Home route remains represented by HomeNavigationShell; the three flows are pushed through its Navigator rather than replacing Home with a new root route.
- The current AppTheme.lightTheme and darkTheme do not specify pageTransitionsTheme or platform.
- Flutter 3.50.3 Android default builder is PredictiveBackPageTransitionsBuilder.
- In Flutter 3.50.3, a three-button Back event is excluded from starting route.popGestureInProgress; the predictive builder therefore uses its FadeForwardsPageTransitionsBuilder fallback.
- The inspected FadeForwardsPageTransitionsBuilder implementation does not create or use SnapshotWidget. The predictive gesture path is separate and still needs to be traced against the actual device event.
- The current diagnostic helper logs route push/pop, route animation status, and transition frame timings, but its image-frame probe records only the first frame per source label in the process. It therefore cannot establish whether the Home artwork emits a fresh frame, is reused from cache, or remains visually stale on each return.

### Updated interpretation

The repeatable trigger is now described as returning to Home after pushing any of the three Home flows, not cold launch or app resume alone. This points the next investigation at the shared covered-route / return lifecycle and the Home artwork image readiness/rendering on re-exposure.

The A/B result remains a correlation, not proof that SnapshotWidget is the cause. In particular, the three-button result and Flutter 3.50.3 fallback implementation make it necessary to verify the effective runtime transition path and any delegated transition before attributing the behavior to Snapshotting.

### Next diagnostic action

Before another APK build or application behavior change:

1. Add a source-backed check of the effective Android transition builder and route transition path for push and pop.
2. Extend diagnostics to distinguish each Home return cycle and image frame/readiness event; do not use a process-wide one-shot image marker as evidence of revisit behavior.
3. Capture the exact route sequence and transition/frame timing on the same device for each of /exams, /tests, and /upload-pdf.
4. Keep the frozen production branch unchanged. Do not claim root cause until the new trace distinguishes transition behavior from image-provider/cache/readiness behavior.
## 11. Phase 1 — diagnostic instrumentation implementation (2026-12-15)

### Implemented on the investigation branch

- `RouteSnapshottingDiagnostics.imageFrame` now records every `Image.frameBuilder` callback invocation with a monotonically increasing event number, frame index or waiting state, synchronous-load flag, current route identity/name, route `allowSnapshotting`, current platform, and the platform-selected `PageTransitionsTheme` builder type.
- Both Home artwork layout branches now use the same image callback instrumentation. Previously only the tall-screen/column layout branch had a probe; the scroll-layout branch had none.
- The Navigator observer now emits a numbered `HOME_RETURN` event when a popped route returns to the root route named `/`. Existing push/pop, animation-status, app-lifecycle, and transition-frame timing events remain enabled.
- CI now builds one diagnostic APK for this investigation branch, using the already tested Variant B route flags plus `ROUTE_SNAPSHOT_DIAGNOSTICS=true`; artifact name: `route-return-diagnostics-B`. The two-APK A/B matrix was removed from this investigation workflow to keep this round to one diagnostic build.

### Scope and interpretation limits

- No route flag, page transition implementation, image provider, image cache, or user-visible rendering behavior was changed. The only application-source changes add diagnostic callbacks/logging.
- `configuredTransition` records the platform-selected builder from the active `ThemeData`. It does not by itself prove whether a delegated transition wraps/replaces the route transition at runtime.
- `HOME_IMAGE_BUILDER` records invocations of Flutter's `Image.frameBuilder`; it is not an independent `ImageStreamListener` and does not prove a new decode or a newly delivered frame. Its event sequence lets repeated callback invocations be distinguished without adding a second image stream subscription that could perturb image loading.
- The new `HOME_RETURN` event is emitted only when the destination route is the root route named `/`. Verify the actual route labels in device logs before interpreting missing events.

### Commits and CI

- Diagnostics helper: `7c9ee361db28c06a973d70a3b8034b5765d1ee9a`.
- Home image instrumentation: `03c0c5602e5fefd0513ee11da718ddf4c6755b99`.
- Single diagnostic build workflow: `b50dc9415e0de8d1b7abf5240789f44f85e9c45c`.
- CI Run #1984 / `49535967605` was observed in progress after the workflow commit; no success or artifact is claimed yet.
- All changes are confined to `investigation/route-snapshotting-flutter-3.50.3`. The frozen production branch remains untouched.