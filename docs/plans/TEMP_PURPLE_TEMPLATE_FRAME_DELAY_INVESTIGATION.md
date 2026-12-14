# Temporary Investigation — Delayed Purple Template Frame

**Project:** Exam Editor Pro  
**Track:** Batch 4 — Material UI unification  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `diagnostic/image-lifecycle-trace`  
**Document status:** Open — temporary investigation; update after every round  
**Investigation status:** Active — passive image lifecycle, repaint-boundary, and per-frame geometry traces completed; per-ancestor transform tracing added for the next device capture; root cause unproven and no production fix accepted  
**Date opened:** 12 December 2026

---

## 1. Reported symptom

When the exam editor interface opens, the purple frame/border associated with the fixed template image does not appear immediately. It becomes visible after a short delay (described as a fraction of a second).

The template itself is a **static image**, not a programmatically drawn document/template. This fact must be preserved in the investigation model.

The user has clarified that this issue is **not caused by increasing the phone's system font size**. System text scaling is excluded from the causal hypothesis for this investigation.

### What is known

- The visible symptom is delayed appearance of the purple frame when opening the editor interface.
- The template is a static image.
- The issue is being investigated while validating Batch 4.
- No evidence currently establishes that Batch 4 introduced the delay.
- No production-code change is authorized by this investigation plan.

### What is not yet known

- Whether the image appears before the purple frame, at the same time, or after it.
- Whether the purple frame is part of the image asset, a separate overlay/decoration, a selection/focus indicator, or another UI layer.
- Whether the delay occurs on every opening, only the first opening, or after a particular navigation path.
- Whether the delay exists in the official Batch 4 baseline or was introduced by a later change.
- Which lifecycle, state, asset-loading, layout, or rendering event controls its visibility.

Do not convert any of these unknowns into assumed facts.

---

## 2. Scope and safeguards

### In scope

- The editor-opening sequence relevant to the purple frame.
- The static template image asset and the code that displays it.
- The purple frame's actual implementation and visibility conditions.
- The navigation/state/lifecycle sequence that precedes its appearance.
- A controlled comparison against the official Batch 4 baseline.
- Focused reproduction and regression verification if a cause is established.

### Out of scope

- System font scaling; it is explicitly unrelated to this symptom.
- Pre-existing defects unrelated to the reported frame delay.
- General UI redesign, template redesign, image replacement, or visual polishing.
- PDF, printing, and document-content behavior unless evidence directly connects one of them to this symptom.
- Any unrelated Batch 4 or future-batch work.

### Baseline and comparison rules

- The user-designated official Batch 4 return point is **CI Run #1834**, not #1806.
- Baseline run: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934973686
- Current post-migration build under field verification: **CI Run #1850**.
- Run #1850: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48946271674
- #1834 is the comparison baseline; #1850 is the current candidate. Do not confuse the official comparison baseline with the direct Git parent of a later commit.
- The only production changes previously identified between #1834 and #1846 were the date-picker SafeArea change; the later Material import migration affected the two Batch 4 files. The exact relevant history must still be checked against the editor/template code before attributing causality.

No production code, assets, dependencies, lockfiles, or unrelated tests may be changed during evidence-gathering rounds. A fix requires a demonstrated cause and a separately clear authorization to implement it.

---

## 3. Investigation route — eight rounds

The number of rounds is a workflow structure, not a requirement to force a conclusion. A round may be extended or split if evidence requires it. Do not skip a gate merely to finish in eight rounds.

### Round 1 — Freeze the symptom and define observable events

**Objective:** Establish exactly what appears late and in what order.

Actions:
1. Review the supplied recording and frozen frame as evidence; do not infer unseen frames.
2. Identify the first visible frame of the template image, the first visible frame of the purple border, and the point at which the editor becomes interactive, if the recording allows it.
3. Record whether the image and border appear together or separately.
4. Record the navigation path and whether this was a first-open or repeat-open case, if known.

Required output:
- A short event timeline with confirmed observations and explicit unknowns.
- No code changes.

Exit gate:
- The investigation distinguishes the image's visibility from the purple frame's visibility, or clearly records that the supplied evidence cannot distinguish them.

### Round 2 — Locate the image asset and the frame implementation

**Objective:** Establish the actual ownership of the image and purple frame.

Actions:
1. Trace the editor entry point and the widget subtree that displays the static template image.
2. Identify the exact image asset/path and its loading mechanism.
3. Search for the purple color, border, outline, selection, focus, decoration, overlay, and related state controlling the frame.
4. Determine whether the frame is embedded in the image asset or rendered as a separate UI element.
5. Record the relevant files, symbols, and state dependencies.

Required output:
- Evidence-backed ownership map: image asset → image widget → frame owner → visibility condition.
- No code changes.

Exit gate:
- The frame's actual implementation is identified, or the missing link is precisely stated.

### Round 3 — Trace the editor opening lifecycle

**Objective:** Find what delays the frame's first visible state.

Actions:
1. Trace the navigation event that opens the editor.
2. Follow initialization, asynchronous work, state updates, post-frame callbacks, asset resolution, and any deferred setup relevant to the image/frame subtree.
3. Identify whether frame visibility is gated by image-load completion, document/template initialization, selection state, layout measurement, or another event.
4. Distinguish necessary asynchronous work from avoidable deferred presentation.
5. Do not add speculative delays, timers, or eager-loading changes.

Required output:
- Ordered lifecycle/state sequence with source references.
- Candidate delay mechanisms ranked by evidence, not intuition.

Exit gate:
- At least one concrete candidate mechanism is tied to the frame's visibility path, or the code path is shown not to explain the observed delay.

### Round 4 — Inspect the relevant change history

**Objective:** Determine whether the symptom could have been introduced by Batch 4.

Actions:
1. Compare the relevant editor/image/frame files between the official #1834 baseline commit and the #1850 candidate commit.
2. Inspect commits and diffs for the actual files/symbols discovered in Rounds 2–3.
3. Separate direct changes from indirect effects, such as inherited theme/widget behavior or dependency API behavior.
4. Verify whether any relevant file was unchanged across the comparison.
5. Do not attribute the issue to Material UI merely because it was observed during Batch 4.

Required output:
- Per-file change matrix: unchanged / changed / indirectly affected, with exact commit/diff evidence.
- Initial attribution status: pre-existing, plausibly introduced, or unresolved.

Exit gate:
- The history comparison is complete for the identified code path.

### Round 5 — Controlled reproduction and comparison

**Objective:** Reproduce the symptom under comparable conditions.

Actions:
1. Define a repeatable opening sequence and consistent device conditions.
2. Observe multiple openings of the same candidate build, distinguishing first-open from warm/repeat-open behavior.
3. If available, compare the same sequence on the official #1834 baseline build.
4. Record whether image and frame timing differ between builds.
5. Avoid changing system font scale; it is not part of this issue.

Required output:
- Reproduction matrix with build, opening number, navigation path, image timing, frame timing, and outcome.
- Explicit limits if the baseline APK is unavailable or cannot be installed.

Exit gate:
- The symptom is reproducible and comparable, or the investigation records that reproduction is intermittent/not currently possible.

### Round 6 — Establish root cause

**Objective:** Move from candidate explanations to a verified cause.

Actions:
1. Correlate the observed timing with the lifecycle/state path from Round 3.
2. Test the leading explanation using the smallest non-production diagnostic method available.
3. If necessary, use temporary local instrumentation or a focused diagnostic test; do not commit diagnostic code or alter production behavior without authorization.
4. Check for competing explanations, including image decode/cache behavior, conditional visibility, post-frame state changes, and layout/paint timing—but only where the code path supports them.
5. State what evidence would falsify the leading explanation.

Required output:
- Root-cause statement with supporting evidence.
- Rejected alternatives and why they were rejected.
- Confidence level and any remaining uncertainty.

Exit gate:
- A cause is demonstrated, not merely plausible. If not, specify the next evidence needed and keep the investigation open.

### Round 7 — Repair proposal and regression strategy

**Objective:** Propose the smallest safe correction without implementing it prematurely.

Actions:
1. Identify the narrowest responsible layer for a correction.
2. Explain the proposed behavior before and after the change.
3. Check for impact on initial editor rendering, image loading, template selection, navigation, state restoration, and repeated openings.
4. Define a regression test or diagnostic assertion that would fail before the fix and pass after it.
5. Define device checks for first-open and repeat-open behavior.
6. Verify that the proposal does not alter the static template image or document/PDF output unless the root cause requires it.

Required output:
- Minimal repair proposal.
- Exact files expected to change.
- Regression and device-verification checklist.
- Risk assessment and rollback point.

Exit gate:
- Proposal is evidence-backed and presented for approval. No implementation in this round.

### Round 8 — Authorized implementation, verification, and closure

**Objective:** Implement only the approved repair and prove the outcome.

Actions:
1. Proceed only after explicit user authorization of the repair proposal.
2. Keep the diff restricted to the approved files and tests.
3. Run focused tests, full Analyze/tests, and APK build as appropriate.
4. Inspect the final diff for unrelated changes.
5. Verify on device: first opening, repeat opening, navigation back and reopening, and the exact path that previously reproduced the delay.
6. Compare the result with the recorded pre-fix behavior.
7. Update this document with commits, CI runs, artifacts, device result, and residual risks.

Required output:
- Verified repair record or documented reason not to change code.
- Final evidence and closure recommendation.

Exit gate:
- Close only after successful verification and explicit user approval. Otherwise leave the investigation open.

---

## 4. Evidence log

### Round 1 — Initial source-level observations (12 December 2026)

**Confirmed from repository source and the actual PNG asset:**

1. The purple frame is part of the bitmap itself, not a separately declared Flutter border or overlay:
   - Asset: `assets/images/official_exam_template_v2.png`.
   - Its visible pixels include the purple outer frame and internal purple dividers.
2. `lib/widgets/exam_paper_template.dart`, `ExamPaperTemplate.build`, renders that asset using `flutter.Image.asset(..., fit: BoxFit.fill)` inside a `Positioned.fill`.
3. The editor canvas includes `ExamPaperTemplate` through `_buildPaperCanvas` in `lib/features/editor/exam_editor_page.dart`.
4. The normal editor layout renders `_buildPaperCanvas` directly. The zoom layout additionally wraps the whole canvas in `IgnorePointer` and `Opacity(opacity: _zoomReady ? 1 : 0)`.
5. In zoom mode, `_zoomReady` is reset while viewport centering is pending and set to true only after two successive post-frame callbacks. This hides the entire paper canvas, including the PNG and its purple frame, during that interval. This is a concrete code path, but its connection to the user's reported delay across P1–P8 is not yet established.

**Timeline and evidence limits:**

- P1–P8 remain user-reported scenarios recorded in Section 6.1; they are not yet instrumented.
- At source level, the purple frame and the rest of the template artwork belong to the same image. They are not independently loaded Flutter elements. If the image has not yet been painted, the bitmap's frame cannot be painted independently from its other pixels.
- The white paper background in `_buildPaperCanvas` can exist independently of the asset, so a blank/white paper appearing before the purple artwork would be consistent with the image not yet being visible. This is a possible visual interpretation, not a measured observation.
- The original screen recording referenced in the preceding conversation is not available among the files accessible in this conversation. Therefore no frame timestamps, image-versus-frame appearance order, or exact delay duration are claimed here.
- No evidence currently establishes process death, image-cache eviction, or an Android lifecycle callback as the trigger.

**Round 1 interim conclusion:** The object whose visibility is delayed is at least the static template bitmap (or an ancestor that hides that bitmap), not a separately rendered purple border. The zoom-mode opacity gate is one identified candidate path. It is not yet a root cause and does not, by itself, explain all reported navigation and app-resume scenarios.
**Video evidence added after re-upload (7.394 s, 109 frames, approximately 14.74 fps):**

- At 4.884 s (frame 72), the editor paper and foreground text are already visible; the purple template artwork is absent.
- The same state persists through sampled frames at 5.088 s (frame 75), 5.291 s (frame 78), 5.495 s (frame 81), 5.698 s (frame 84), 5.902 s (frame 87), and 6.105 s (frame 90).
- At 6.309 s (frame 93), the full purple template artwork appears, including its border, internal dividers, header panels, and logo.
- The observed gap from the first clear paper-with-text frame to the first full-template frame is approximately 1.425 seconds. This is a frame-based estimate, not a precise instrumentation timestamp.
- The source widget confirms the ordering: ExamPaperTemplate inserts flutter.Image.asset(...) first in the Stack; foreground text is painted separately by _TemplateTextLayer in a later CustomPaint. The editor also paints question side panels and document elements in later layers. This supports the observation that foreground text can be painted before the asynchronous asset image has completed its first visible frame.

**Round 1 closure:** The recording and source ownership question are now sufficiently established. The remaining lifecycle/cache questions move to Round 2.

### Round 2 — Asset and visibility ownership map

### Round 3 — Source-level route and lifecycle trace (12 December 2026)

**Files inspected on the investigation branch `feature/settings-oneui8-batch-2`:**
- `lib/features/exams/exam_home_page.dart`
- `lib/features/editor/exam_editor_page.dart`
- `lib/features/editor/exam_management_pages.dart`
- `lib/widgets/exam_paper_template.dart`
- `lib/app/exam_editor_app.dart`
- `lib/main.dart`

**Confirmed route structure:**

1. **P1 — Home/list to editor:** `ExamHomePage._open(ExamDocument doc)` (around lines 501–505) pushes a new `MaterialPageRoute` whose builder creates `ExamEditorPage(document: doc)`. This is a fresh editor route entry.
2. **P2 — Paper Formatting return:** `_editSheetSettings()` in `ExamEditorPage` pushes `ExamSheetSettingsPage` with `Navigator.push` (around lines 1724–1729). The editor route remains below the child route under normal Navigator stack behavior; popping the child reveals the existing editor route rather than constructing another editor from `ExamHomePage._open`.
3. **P3 — Question Editing return:** `_manageQuestions()` pushes `ExamQuestionsPage` (around lines 1088–1093). This follows the same parent/child route pattern as P2. Question edit subflows also use pushed routes for individual question editors.
4. **P8 — Exit editor and reopen same exam:** The editor's app-bar back action calls `Navigator.of(context).maybePop()` (around lines 1296–1300). The list's `_open(doc)` then pushes a new `MaterialPageRoute` and constructs a new `ExamEditorPage` (around lines 501–505). Therefore P8 is a distinct route lifecycle: the prior editor route is popped, and the subsequent list selection creates a new editor route/State. The editor's `dispose()` releases its controllers, focus nodes, and zoom controller (around lines 120–127). This is source-level route behavior; the exact timing of disposal relative to transition animation is governed by Navigator lifecycle and has not been instrumented on-device.

**Editor State initialization and teardown:**

- `_ExamEditorPageState.initState()` initializes document-backed controllers and in-memory page/settings fields (around lines 79–105).
- `dispose()` releases the editor-owned controllers and transformation controller (around lines 120–127).
- No `WidgetsBindingObserver`, `AppLifecycleListener`, `didChangeAppLifecycleState`, `RouteObserver`, or `RouteAware` registration appears in the inspected editor, app-root, or entry-point files.
- `main()` awaits theme and database initialization before `runApp`; it contains no resume/re-entry hook (lines 6–11).
- `ExamEditorApp` builds a `MaterialApp` rooted at `HomeNavigationShell`; no lifecycle observer or route observer is installed there (lines 7–30).

**Image and zoom visibility interaction:**

- The template asset remains an ordinary `Image.asset` in `ExamPaperTemplate` (lines 42–49 of `exam_paper_template.dart`); no new route-specific image visibility gate was found.
- The editor has a separate zoom-mode gate: when zoom viewport centering is needed, `_zoomReady` is set false, then the paper subtree is hidden using `Opacity(opacity: _zoomReady ? 1 : 0)` until two post-frame callbacks complete (approximately lines 1389–1433 of `exam_editor_page.dart`).
- This gate is scoped to zoom mode. The source does not establish that P1–P8 are occurring in zoom mode, so it cannot yet explain the complete reported symptom set.

**Android app-switching paths P4–P7 — current evidence limit:**

- The inspected app root and editor do not install an app lifecycle observer or resume callback.
- Source inspection alone cannot establish whether Android retained the Activity/process, whether Flutter's engine/context was recreated, whether the decoded asset remained in the image cache, or whether a GPU resource was re-uploaded after resume.
- P4/P5/P6/P7 therefore remain runtime-unresolved. No claim of process death, cache eviction, or engine recreation is made.

**Round 3 interim conclusion:**
- P2/P3 are ordinary child-route returns and should reveal the existing editor State; they do not inherently create a fresh `ExamEditorPage`.
- P8 is a true editor route exit followed by a new route construction, so a new editor State is expected on re-entry.
- The inspected app/editor entry points contain no explicit app-resume handler.
- The zoom opacity gate is a concrete conditional visibility mechanism, but is not linked to all paths by current evidence.
- This round is **partially complete at source level, not closed**: Android/Flutter runtime transitions and image/cache behavior still require a focused on-device trace. Do not promote the current findings to a root cause.

**Next required evidence:** Capture lifecycle/state events for P2/P3 and P8, then app lifecycle transitions for P4–P7, while recording whether the editor State identity and template image's first frame are retained or recreated. Use temporary diagnostic instrumentation only; do not commit production behavior changes.

**Confirmed from source:**

1. The fixed bitmap is loaded only at the template layer by `ExamPaperTemplate` using `flutter.Image.asset('assets/images/official_exam_template_v2.png', fit: BoxFit.fill)`.
2. That image widget has no explicit `frameBuilder`, `loadingBuilder`, `cacheWidth`, or custom `ImageProvider`; it also has no explicit stream listener, precache call, or cache-eviction call in this widget.
3. For non-imported-PDF pages, `ExamEditorPage._buildPaperCanvas` always inserts `ExamPaperTemplate` as a full-page child. The purple artwork is not gated by a frame-specific boolean or selection predicate.
4. `_TemplateTextLayer` is a separate `CustomPaint` later in the same Stack. The editor then places question side panels and document elements above the template. This explains the observed ordering: foreground text can be visible while the background asset is still awaiting its first image frame.
5. Paper Formatting and Question Editing are opened with `Navigator.push` from the editor. The editor route is therefore retained underneath the pushed route under ordinary Navigator stack behavior; returning does not, by itself, imply a new `ExamEditorPage` instance.
6. The editor State does not register an app lifecycle observer in its inspected `initState`/`dispose` implementation. No explicit app-resume image reload or cache clearing is present in the inspected editor/template code.

**Not established:**

- Whether the asset's decoded image remains in Flutter's global image cache across the user's repeated app-switching scenarios.
- Whether Android background/resume causes a GPU resource re-upload or any other rendering-layer delay on this device.
- Whether the user's reported route-return paths preserve the same editor State in the exact observed runtime, or whether any route/process recreation occurs in those sessions.
- Whether the same delay occurs when the app is resumed while the editor route is visible versus while a child route is visible.

**Round 2 conclusion:** The purple artwork has one source and one visibility path: the fixed PNG image. There is no separate purple-frame state to repair. The observed late appearance is consistent with the asset image not yet producing a visible frame while independently painted foreground content is already present. The reason that condition recurs after navigation/app resume remains open and is the subject of Round 3. No production changes are authorized.


| Round | Status | Evidence / result | Decision |
|---|---|---|---|
| 1 | Complete — video timeline and source ownership confirmed | The re-uploaded 7.39 s recording was inspected frame-by-frame. The paper and foreground text are visible by 4.88 s without the purple artwork; the full template bitmap appears by 6.31 s. The visible gap is approximately 1.43 s. Source confirms Image.asset is the first child in ExamPaperTemplate's Stack and _TemplateTextLayer paints text later as a separate CustomPaint; the asset image is therefore asynchronous relative to foreground text. | Close Round 1. Round 2 must trace image provider/cache/stream and ownership across route return and app resume; this is a strong mechanism candidate, not yet the complete root cause for P1–P7. |
| 2 | Complete — source ownership map established | The template bitmap is owned by `ExamPaperTemplate` and loaded with `flutter.Image.asset` without an explicit `frameBuilder`, `loadingBuilder`, `cacheWidth`, custom provider, listener, precache, or eviction call in that widget. The editor includes `ExamPaperTemplate` unconditionally for non-imported-PDF pages. The purple frame is not independently conditional. Foreground text is painted by `_TemplateTextLayer` separately. Parent editor route is pushed under settings/question routes using `Navigator.push`, so it normally remains beneath the child route rather than being deliberately replaced. | Close ownership mapping. Round 3 must establish what happens to the image stream/cache and widget state during route return and Android resume; source inspection alone cannot prove cache eviction or engine/GPU behavior. |
| 3 | In progress — source-level route trace recorded; device-runtime lifecycle pending | P2/P3 child-route pushes retain the parent editor route under normal Navigator behavior; P8 exits the editor route and reopens through a new MaterialPageRoute/ExamEditorPage construction. No explicit app lifecycle observer/resume handler appears in inspected app/editor entry points. Zoom mode has an _zoomReady opacity gate, but its relevance to P1–P8 is unproven. | Keep Round 3 open until runtime route/State and Android resume behavior are traced; no root cause or production fix accepted. |
| 4 | Pending | | |
| 5 | Pending | | |
| 6 | Pending | | |
| 7 | Pending | | |
| 8 | Pending | | |

## 5. Current decision record

- Confirmed symptom: the static template bitmap (including its purple frame) appears after a short delay on the reported paths.
- Confirmed constraint: template is a static image.
- Explicit exclusion: system font scaling is not the cause and is not part of this investigation.
- Root cause: **not established**.
- Batch 4 attribution: **not established**.
- Production changes authorized: **none**.
- Rounds 1 and 2 are complete. Round 3 is open pending device-runtime evidence.


---

## 6. Expanded symptom scope — navigation and Android lifecycle

**User clarification added:** The delay is not limited to entering the editor from the home page. It has also been observed after returning from Paper Formatting and Question Editing, and after switching away from the app and returning.

The investigation target is therefore the complete **purple-frame visibility/restoration behavior across navigation and app lifecycle transitions**, not merely initial editor entry.

### 6.1 Confirmed reproduction paths reported by the user

Treat each path as an independent reproduction scenario. Do not collapse them into a single "open editor" test.

| ID | Starting state / action | Return transition | Reported result |
|---|---|---|---|
| P1 | Enter editor from the home page | Initial editor entry | Purple frame appears after a short delay |
| P2 | Open Paper Formatting | Return to editor | Purple frame appears after a short delay |
| P3 | Open Question Editing | Return to editor | Purple frame appears after a short delay |
| P4 | Remain on home page, then leave the app | Return to app from another app / recent apps | Purple frame appears after a short delay |
| P5 | Remain in Paper Formatting, then leave the app | Return to app | Purple frame appears after a short delay |
| P6 | Remain in Question Editing, then leave the app | Return to app | Purple frame appears after a short delay |
| P7 | Switch between phone apps and return to Exam Editor Pro repeatedly | App resumes without a fresh launch | The issue can recur on each return; it is not limited to the first launch |
| P8 | From the editor, navigate back to the exams list | Select the same exam and enter the editor again | User has added this as another path that must be investigated; whether the delay reproduces on every such re-entry is to be confirmed during controlled reproduction |

These are user-reported observations, not yet instrumented measurements. Round 1 must refine the exact sequence and visible ordering without disputing or narrowing the reported paths.

**Important distinction for P8:** This is not the same transition as P2/P3. P2/P3 return from a child route to an editor route that normally remains underneath it. P8 exits the editor back to the exams list and then opens the editor again, which may dispose the previous editor route and create a new `ExamEditorPage` State. The investigation must verify the actual route stack and State lifecycle rather than assume either retention or recreation.

### 6.2 Expanded investigation domains

The code and runtime investigation must cover all relevant layers, including:

1. **Navigation and route lifecycle**
   - Push/pop behavior for Paper Formatting and Question Editing.
   - Whether the editor route remains mounted, is covered, is rebuilt, or is recreated.
   - Route observer callbacks and route visibility changes, if present.
   - Whether returning from child routes triggers state changes affecting the frame.

2. **Android application lifecycle**
   - `inactive`, `paused`, `hidden`, `resumed`, and relevant lifecycle transitions supported by the app's Flutter version.
   - Whether the app is merely backgrounded or its Activity/process is recreated.
   - Whether Android memory pressure or process death is involved in any scenario.
   - Distinguish ordinary app switching from process recreation; do not assume they are equivalent.

3. **Flutter widget lifecycle and state restoration**
   - `State` retention/disposal/recreation.
   - `initState`, `didChangeDependencies`, `didUpdateWidget`, `deactivate`, `dispose`, and `reassemble` only where relevant.
   - `WidgetsBindingObserver`, `AppLifecycleListener`, route observers, restoration, and app-specific resume handlers.
   - State flags or keys that may be reset or recomputed after navigation/resume.

4. **Static image lifecycle**
   - Exact asset identity and image provider.
   - Whether the image remains decoded/cached across route changes and app backgrounding.
   - Whether image stream listeners or loading callbacks alter frame visibility.
   - Whether the image is repainted/re-resolved after resume.

5. **Purple frame lifecycle**
   - Whether the frame is embedded in the static asset or is a separate widget/decoration/overlay.
   - Its exact visibility predicate and state owner.
   - Whether it is conditionally removed, hidden, clipped, covered, or repainted during transitions.
   - Whether its appearance is synchronized to image loading, layout, selection, or a post-frame state update.

6. **Rendering/compositing**
   - Rebuild versus repaint versus compositing behavior.
   - Repaint boundaries, layers, opacity/visibility, clipping, transforms, and keys on the relevant subtree.
   - Only investigate mechanisms supported by the actual widget tree; do not introduce speculative performance explanations.

### 6.3 Revised investigation route

The eight-round structure remains, but the round objectives and exit gates are broadened as follows:

- **Round 1 — Reproduction matrix and event timeline:** Record each path P1–P7, distinguish route return from app resume, and identify whether image and frame appear together. Capture repeat counts and whether the delay recurs on every transition.
- **Round 2 — Ownership map:** Trace the static image asset, image widget/provider, purple-frame implementation, state owner, and visibility predicate.
- **Round 3 — Lifecycle and transition trace:** Source-level route push/pop and State ownership have been inspected. Device-runtime tracing of State identity, Flutter lifecycle transitions, and image first-frame/cache behavior remains required for P2–P8.
- **Round 4 — Historical attribution:** Compare the exact relevant code/assets and their history between official baseline #1834 and candidate #1850. Include navigation/lifecycle code and indirect dependency effects; do not restrict the diff review to the two Batch 4 files.
- **Round 5 — Controlled reproduction:** Execute a structured matrix for P1–P7 on comparable builds and device conditions. Separate warm app switching, route return, cold launch, and process recreation. Do not claim process death unless verified.
- **Round 6 — Root-cause proof:** Correlate the observed frame visibility with route/lifecycle/state/image/render events. Use focused temporary diagnostics if necessary. Establish one complete causal chain that explains all reproduced paths, or explicitly identify multiple causes if the evidence requires them.
- **Round 7 — Minimal repair proposal:** Propose a correction that covers every affected transition, not just initial entry. Include regression coverage for route returns, app resume from each relevant screen, repeated app switching, and image/frame synchronization.
- **Round 8 — Authorized implementation and verification:** After explicit approval, implement the narrow fix, run focused and full CI checks, and verify every reproduced path on device before closure.

### 6.4 Required reproduction matrix for verification

At minimum, the final regression pass must cover:

- Home → Editor.
- Editor → Paper Formatting → Editor.
- Editor → Question Editing → Editor.
- Home → background another app → resume.
- Paper Formatting → background another app → resume.
- Question Editing → background another app → resume.
- Repeated app switching without force-stop or fresh launch.
- A separately identified cold launch.
- Process recreation only if it can be deliberately and reliably reproduced and distinguished from ordinary resume.

For every scenario record:
- Build/run identifier.
- Current screen before transition.
- Transition type (route pop, app resume, cold launch, verified process recreation).
- Whether the static image was already visible.
- Whether the purple frame was visible immediately.
- Approximate delay and whether it recurred.
- Any blanking, flicker, clipping, or other intermediate state.
- Repetition count and consistency.

### 6.5 Root-cause acceptance criteria

A root cause is not accepted merely because a code change makes the first-entry symptom disappear.

The investigation must demonstrate:

1. The exact mechanism that causes the frame to be absent/delayed.
2. Why the mechanism is triggered by the affected navigation and lifecycle transitions.
3. Why the static image and purple frame have the observed timing relationship.
4. How the same causal explanation accounts for all confirmed reproduction paths, or why distinct paths require separate causes.
5. Why the proposed fix addresses the mechanism rather than masking the symptom with an arbitrary delay or forced rebuild.
6. Regression evidence that all previously affected paths now behave correctly.

**Current expanded scope status:** P1–P7 recorded from user report. Technical reproduction and root cause remain pending. No implementation is authorized by this clarification.


---

## 7. Round 3 continuation — source audit and evidence boundary (12 December 2026)

### Additional source checks

The current branch was re-read after the initial Round 3 entry. The following points are confirmed:

1. `ExamEditorPage` is a `StatefulWidget`; its `initState` initializes document-backed editor state, and its `dispose` releases the text controllers, focus nodes, and transformation controller.
2. The editor State does not implement or register a Flutter app-lifecycle observer in the inspected source. This is a negative source finding only; it does not describe Android framework behavior.
3. The app entry point initializes theme/database state before `runApp`; no app-resume callback is installed there.
4. `ExamEditorApp` builds a `MaterialApp` and compatibility bridge; no app-level `WidgetsBindingObserver` or `AppLifecycleListener` was found in that inspected root.
5. The home-list opening path constructs `ExamEditorPage(document: doc)` inside a new `MaterialPageRoute`. This is consistent with a fresh State for P8 after the prior editor route has been popped.
6. P2/P3 are child-route pushes from the existing editor. Under the ordinary Navigator stack, popping those child routes reveals the retained editor route; source inspection does not establish whether some separate runtime event rebuilds or replaces it.
7. The zoom-mode `_zoomReady` gate can make the entire paper canvas transparent while viewport centering is pending. No evidence yet shows that the reported reproductions were in zoom mode, so it remains a conditional candidate rather than an explanation for the full symptom set.

### What this source audit does not prove

- It does not show whether `State` identity is retained at runtime for P2/P3 or recreated in any exceptional route/process restoration case.
- It does not show whether Android sends `paused`/ `resumed` (or other lifecycle states) in the reported sequences, nor whether Activity/process/Flutter engine recreation occurs.
- It does not show whether the decoded asset remains in Flutter's `ImageCache`, whether the image stream emits a new first frame after resume, or whether GPU/compositor resources are recreated.
- It does not establish that the zoom opacity gate is active during the reported symptom.
- It does not identify the root cause.

### Runtime trace required to close Round 3

A focused diagnostic run must record, with a stable editor-instance identifier:

- Editor State creation and disposal.
- Route push/pop and the active screen for P2, P3, and P8.- Flutter `AppLifecycleState` transitions while the app is backgrounded and resumed for P4–P7.
- Whether zoom mode is active and the values/transitions of `_zoomReady` when the paper canvas is hidden/revealed.
- Template image stream resolution/first-frame events, correlated with a monotonic elapsed-time clock.
- Whether the same editor State and image widget remain mounted across each transition.

The diagnostic must be temporary and isolated from production behavior. It must not clear the image cache, force precaching, add artificial delays, or otherwise change the behavior being measured. Do not claim process death unless separately verified by Android process evidence.

### Authoritative Round 3 status

**Source-level route and State ownership trace: recorded. Device-runtime trace: not yet performed. Round 3 remains open.** No production code has been changed, no diagnostic instrumentation has been committed, and no root cause has been accepted.


## 8. Round 3 continuation — isolated diagnostic instrumentation prepared (12 December 2026)

### Diagnostic branch

- Branch: `diagnostic/purple-template-lifecycle-trace`
- Base: `feature/settings-oneui8-batch-2`
- Latest diagnostic source commit at preparation time: `bc948eb050e46065cef5f7903c63f23dfb5821fd`
- This branch is isolated from the working/production branch. It has not been merged.
- The instrumentation is opt-in and is enabled only with:
  `--dart-define=PURPLE_TEMPLATE_TRACE=true`
- With the define omitted (the default), the lifecycle observer and Navigator observer are not installed, and diagnostic logging calls return immediately.

### Instrumentation added

1. New helper: `lib/diagnostics/purple_template_diagnostics.dart`
   - Uses a monotonic `Stopwatch` and emits `PURPLE_TRACE` events with elapsed microseconds.
   - Installs an `AppLifecycleListener` to record Flutter lifecycle state changes.
   - Provides a passive `NavigatorObserver` for push, pop, remove, and replace events.
2. `lib/main.dart`
   - Installs the lifecycle listener only when diagnostics are enabled.
3. `lib/app/exam_editor_app.dart`
   - Attaches the route observer only in diagnostic builds.
4. `lib/features/editor/exam_editor_page.dart`
   - Records editor State identity and document ID at `initState` and `dispose`.
   - Records when zoom layout hides/reveals the paper canvas.
   - Adds diagnostic-only route labels for `ExamEditorPage`, `ExamSheetSettingsPage`, and `ExamQuestionsPage`, so route events can distinguish P1/P8 from P2/P3.
5. `lib/widgets/exam_paper_template.dart`
   - Records template image widget construction and the first image frame callback, including whether Flutter reports it as synchronously loaded.
   - Records asset image errors if any occur.

### Measurement design and safeguards

- All events use one monotonic clock within the diagnostic app process, allowing route, lifecycle, State, zoom, and first-image-frame events to be correlated.
- The image's first-frame event is taken from Flutter's existing `Image.frameBuilder`; no second `ImageStreamListener` is attached. A second listener could initiate or accelerate image resolution and alter the cache/timing behavior under investigation.
- The widget-build event is a source-side marker, not a claim that the internal ImageStream has already resolved.
- No `precacheImage`, image-cache clearing, artificial delay, forced rebuild, asset replacement, or rendering behavior change has been introduced.
- No dependency, `pubspec.yaml`, `pubspec.lock`, database, or document model changes were made.
- The diagnostic branch is not a production fix and must not be merged as one.

### Runtime collection sequence

On the diagnostic APK, capture one continuous log while executing each path separately and label the start/end of each pass:

- P1: Home/list → open an exam → Editor.
- P2: Editor → Paper Formatting → back to Editor.
- P3: Editor → Question Editing → back to Editor.
- P4: Home → switch to another app → resume.
- P5: Paper Formatting → switch to another app → resume.
- P6: Question Editing → switch to another app → resume.
- P7: Repeat app switching several times without force-stop or relaunch.
- P8: Editor → back to exam list → reopen the same exam.

For each pass, preserve the complete `PURPLE_TRACE` event order and note the visual moment at which the purple artwork appears. Do not force-stop between P4–P7 unless a separate cold-start/process-recreation pass is intentionally being tested.

### Current status and exit gate

- Instrumentation source has been prepared on an isolated branch.
- No diagnostic APK has yet been built or installed.
- No device-runtime trace has yet been collected.
- No CI result has yet been accepted for this branch.
- The image stream's internal resolve-start timestamp is intentionally not instrumented by adding a second listener; the diagnostic records widget construction and Flutter's first-frame callback without perturbing image loading.
- Round 3 remains open until the diagnostic build is compiled, exercised across P1–P8, and its logs are correlated. No root cause or repair is accepted at this point.


### CI/build handoff update

- Diagnostic draft PR: [#32 — Isolate purple template lifecycle diagnostics](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/pull/32)
- PR state: open, draft, not merged.
- The PR targets `feature/settings-oneui8-batch-2` to keep the diagnostic changes separate from the production baseline.
- The repository's `main` workflow `.github/workflows/flutter-ci.yml` runs automatically only for pushes to `main` and pull requests targeting `main`; it also exposes `workflow_dispatch`.
- Because PR #32 intentionally targets the feature branch, no CI run or status check was created for its head commit. The GitHub connection available in this session exposes workflow-run reads and reruns, but no workflow-dispatch action. Retargeting this PR to `main` would pull in the unrelated, very large feature-branch history and is not an acceptable workaround.
- The existing CI build recipe is confirmed from Run #1850: Flutter stable 3.50.3, Android scaffold generation, compile SDK 36, dependency resolution, `flutter analyze`, `flutter test`, and `flutter build apk --release`. A diagnostic run must add `--dart-define=PURPLE_TEMPLATE_TRACE=true` to the APK build command.
- Therefore the diagnostic source is prepared and isolated, but compilation and APK creation remain pending a workflow dispatch against the diagnostic branch. Do not treat the source as build-verified or install it on the user's phone yet.


### Diagnostic workflow dispatch prepared

- The diagnostic branch contains its own copy of `.github/workflows/flutter-ci.yml`. The workflow already exists on the repository default branch, so it is available in the Actions UI.
- The diagnostic branch's workflow explicitly:
  - Includes `diagnostic/purple-template-lifecycle-trace` in the push branch filter.
  - Runs `flutter analyze` and `flutter test`.
  - Builds with `flutter build apk --release --dart-define=PURPLE_TEMPLATE_TRACE=true`.
  - Uploads `purple-template-diagnostic-apk` with a three-day retention period.
- The duplicate standalone workflow file was removed; only the branch-local diagnostic variant of the existing CI workflow remains.
- GitHub App/API commits in this session did not create an Actions run. A workflow dispatch must be initiated from the GitHub Actions UI; the available GitHub connector here has no workflow-dispatch write action.
- Dispatch procedure:
  1. Open the repository's **Actions** tab.
  2. Select **Flutter CI**.
  3. Click **Run workflow**.
  4. In **Use workflow from**, select `diagnostic/purple-template-lifecycle-trace`.  5. Run the workflow.
- The selected branch is essential: running the workflow from `main` would build without the diagnostic define. The diagnostic branch run should upload the APK artifact named `purple-template-diagnostic-apk`.
- Current diagnostic branch head after workflow preparation: `49c33ce9ccda472fd34ad164172b047283600bd2`.
- Until that dispatch completes successfully and the artifact is available, there is no verified diagnostic APK and no device test can begin.


## 9. Expanded investigation — cross-screen image-delay evidence (14 December 2026)

### User-performed isolation experiment

The user temporarily removed the two home-page images and the original exam-template image, then built a programmatically drawn exam template.

Reported result:
- The previously observed delay disappeared from the three removed-image locations.
- In the programmatically drawn template, the logo and watermark remain image assets; both show the same delayed-appearance behavior.
- The user confirms that the logo and watermark delay is identical in presentation to the earlier cases: foreground/programmatically drawn content appears first, and the image appears afterward.

This is a user-reported experiment. The exact experimental commit, asset/widget diff, build identifier, and device conditions have not yet been captured in this investigation document. Do not claim repository-level verification until those are inspected.

### Revised scope

The investigation is no longer limited to the purple template bitmap or the editor-opening path. It now targets the common image-display behavior across:
- The two static home-page images (light and dark variants).
- The original static exam-template image.
- The logo image in the programmatically drawn template.
- The watermark image in the programmatically drawn template.
- Future question-field images and other document images, as a forward-compatibility requirement.

### Evidence-based interpretation

The same visible symptom across separate screens and image assets, including images layered over a programmatically drawn template, strongly supports investigating a shared image-display path rather than a template-specific border, home-page layout, or editor-only state gate.

The removal experiment also supports the conclusion that the delayed visual elements are image-dependent: removing the affected images removed the corresponding delay, while remaining image assets (logo and watermark) continued to exhibit it.

This does **not** yet identify the root cause. The evidence does not distinguish among image-provider resolution, decoding, cache behavior, frame scheduling, Flutter rendering/compositing, Android lifecycle/resource restoration, or a shared application-level loading/visibility mechanism. Material UI migration remains a historical lead to test, not an established cause.

### Required investigation changes

1. Expand diagnostic coverage beyond `ExamPaperTemplate` to representative home-page images, logo, and watermark. Preserve passive measurement; do not add a second image-stream listener if it could perturb resolution/cache timing.
2. Record image identity, widget/provider creation, first-frame timing, synchronous-load status where available, route/lifecycle events, and visual reproduction path on one monotonic timeline.
3. Inspect the user's temporary programmatic-template experiment and exact diff/build before treating the experiment as a controlled comparison.
4. Compare image-related code and dependency behavior before/after the first Material UI migration batch. Establish exact changed files and commits; temporal association alone is insufficient.
5. Test the same representative assets across cold entry, warm route return, app resume, and repeated switching. Include the new logo/watermark cases.
6. Keep the future question-image feature in scope for architectural acceptance: the eventual fix must address the shared image path, not hide symptoms by replacing current images with custom drawing.

### Current decision and status

- Do not replace all static images with programmatic drawing as a workaround.
- Do not implement a speculative image cache, precache, delay, forced rebuild, or GPU workaround before root-cause proof.
- Preserve the diagnostic branch and PR #32 as isolated diagnostics; do not merge them as a production fix.
- The user reports diagnostic APK from CI #1863 is already installed on the phone. CI #1863 succeeded on diagnostic branch commit `49c33ce9ccda472fd34ad164172b047283600bd2`; the artifact was `purple-template-diagnostic-apk`. The earlier statement above that build/install were pending is superseded by this update.
- Device trace collection for P1–P8 remains outstanding unless the user supplies logs/results.
- Round 3 remains open. The investigation's target is broadened to a common image-display root cause; no root cause or production repair has been accepted.


### 9.1 Commit-level verification of the supplied diagnostic change (14 December 2026)

The user supplied:
- Parent/reference commit: `a989416598cef430f9240ae85f850f6f87bb2e42`
- Image-removal diagnostic commit: `3004531d7151f8cfecc3a2e3c91df87165674719`

GitHub comparison confirms that the diagnostic commit is exactly one commit ahead of the supplied parent and changes **one file only**:
- `lib/features/home/noon_home_page.dart` — 9 additions, 76 deletions.

The verified diff removes the two home artwork `Image.asset` renderings (light/dark selection) and replaces their display area with a `ColoredBox`. It also removes the home artwork pixel-sampling/decode helper that loaded the artwork through `rootBundle.load` and `ui.instantiateImageCodec`.

**Important correction to the experiment record:** At the supplied diagnostic commit, `lib/widgets/exam_paper_template.dart` has the exact same blob SHA as its parent. It still renders `assets/images/official_exam_template_v2.png` using `Image.asset`; the default school logo also remains an image asset, and the watermark uses the selected logo image. Therefore commit `3004531` itself does **not** remove or replace the exam-template image, logo, or watermark. The programmatic-template/logo/watermark observation remains the user's reported separate experiment, but its source commit/build has not yet been identified.

This distinction matters for causal interpretation:
- The supplied commit is a clean, narrow removal of the home-page artwork path, but it does not by itself prove that all three images were removed in that build.
- The user's reported disappearance of the home-page delay after this commit is consistent with the home artwork being implicated, but this commit alone does not isolate the editor template image.
- Do not treat the parent-to-head comparison as a controlled test of the editor image, logo, or watermark.

**Next evidence needed:** identify the exact commit/build (or local diff) that replaced the exam template with programmatic drawing and produced the delayed logo/watermark observation. Until then, keep the home-image experiment and the editor-template experiment as two separately sourced observations.


## 10. Programmatic-template experiment — source and build verified (14 December 2026)

The user identified the experiment build:
- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `feature/purple-template-programmatic`
- Commit: `a381ce6e9dd9dd05034b1832a35d212beb7e7c24`
- GitHub Actions Run #1928 / Run ID `49148012641`
- Run: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49148012641

### CI verification
Run #1928 is `completed / success`. The `verify` job completed all steps successfully, including dependency resolution, `flutter analyze`, `flutter test`, release APK build, and artifact upload.
- Artifact: `noon-release-apk`
- Artifact ID: `16689859189`
- Size: 36,341,246 bytes
- SHA-256: `8e32c15b614959dd5679d6622b4e4e8aea05e63a347d9ed4d294894b6c68fdf2`
- Expiry: 27 December 2026.

### Exact code state at the supplied commit

Verified source files at commit `a381ce6`:

1. `lib/features/home/noon_home_page.dart`: neither former home artwork image is rendered. The two hero artwork areas are now built with programmatic widgets/painted content (including `ColoredBox` and positioned text/decorations).
2. `lib/widgets/exam_paper_template.dart`: the original `official_exam_template_v2.png` is replaced by `CustomPaint(painter: PurpleExamTemplatePainter())`; the structural purple paper artwork is now drawn by `lib/widgets/purple_exam_template_painter.dart`.
3. The logo remains image-based:
   - selected user logo: `Image.file(File(path))`;
   - default logo: `Image.asset('assets/images/school_logo_noon.png')`.
   The watermark is another rendered instance of the selected logo image, placed in a separate foreground layer. Thus the user's report that logo and watermark retain the same delayed-image symptom is consistent with the checked source.
4. The painter file defines the template geometry with Flutter Canvas drawing operations; it is not an image asset.

### Comparison boundary and caveat

The supplied commit `a381ce6` itself is titled `Remove unused template painter variable` and changes only one unused local constant in `purple_exam_template_painter.dart`. It is the tested branch head, not the commit that originally introduced the full programmatic-template experiment.

Comparing the supplied parent/reference `a989416` to `a381ce6` shows the branch is 47 commits ahead. The cumulative comparison includes the home-artwork removals, removal of `official_exam_template_v2.png`, addition of `school_logo_noon.png`, programmatic painter, template integration, and other changes including workflow, tracker, tests, and `pubspec.yaml`. Therefore do not attribute every cumulative change to a single isolated experiment or use this broad comparison as proof of a specific low-level cause.

Earlier exact comparison of `a989416` to `3004531` remains valid: commit `3004531` changed only `noon_home_page.dart`, and did not change `exam_paper_template.dart`. The latter was changed later in the 47-commit history leading to `a381ce6`.

### Updated evidence interpretation

The combined experiment provides a stronger cross-component isolation:
- Replacing the home artwork with programmatic UI removes the affected home image elements.
- Replacing the exam-template artwork with Canvas drawing removes that large template bitmap.
- The remaining logo image and its watermark instance continue to exhibit the user's reported delayed-appearance behavior.

This strongly narrows the shared symptom to image-rendering behavior rather than the particular home/template artwork. It still does not identify the responsible stage (asset/file provider, decode, cache, frame scheduling, raster/GPU upload, compositor, lifecycle restoration, or shared app-level visibility logic). No root cause has yet been proven.

### Next investigation step

Do not modify production behavior yet. Use the existing diagnostic branch as a starting point, but broaden passive instrumentation to cover:
- `Image.asset` default logo;
- `Image.file` selected logo;
- watermark image instance;
- representative remaining image(s) used elsewhere.

Compare first-frame timing and synchronous-load status across asset and file providers under cold entry, warm navigation, app resume, and repeated switching. Keep a single monotonic clock with route/lifecycle markers. Do not introduce precaching, cache clearing, forced rebuilds, artificial delays, or a second image-stream listener until the baseline trace is captured.

Round 3 remains open; this commit/build identification completes the source provenance gap for the programmatic-template experiment, but does not replace the outstanding device trace or establish root cause.


### 10.1 Superseded user correction — logo and watermark do reproduce the delay (14 December 2026)

The user has corrected the immediately preceding test clarification. The current authoritative report is:

- The default logo exhibits delayed appearance.
- The custom/selected logo exhibits delayed appearance.
- The watermark associated with the default logo exhibits delayed appearance.
- The watermark associated with the custom logo exhibits delayed appearance.

Therefore the previous statement that the custom logo and watermark did not reproduce the delay is **superseded and must not be used as evidence**. The earlier report that logo and watermark show the same delayed-appearance symptom is restored as the current user-reported observation, now clarified to cover both default and custom logo variants and their watermarks.

### Revised evidence interpretation

- Both asset-backed and file-backed logo variants are reported affected in the tested scenario.
- This makes a simple explanation limited only to `Image.asset` or only to `Image.file` insufficient.
- The observation is consistent with a shared image presentation/rendering stage, but does not yet prove which stage is responsible.
- Do not infer that every image in the application is affected; the previously removed home artwork and original template artwork remain separate observations.
- Do not treat the logo/watermark as negative controls. They are positive reproductions of the reported symptom.

### Next step

Keep the default logo, custom logo, and both watermark cases in the diagnostic coverage. Compare them with the formerly affected home/template artwork under matched cold-entry, warm-navigation, and app-resume conditions. Continue passive instrumentation and preserve the current no-production-fix gate. Round 3 remains open; root cause is not established.

 (14 December 2026)

The user has now explicitly clarified the device-test result:

- The **custom logo** does not exhibit the delayed-appearance problem.
- The **watermark** does not exhibit the delayed-appearance problem.
- The user reports no issue with either of these elements.

This latest direct test result **supersedes the earlier Section 9 and Section 10 statements** that the logo and watermark exhibited the same delay. Those earlier statements must not be used as current evidence.

### Revised evidence interpretation

- The evidence no longer supports treating every image widget, every provider type, or all image instances as affected.
- The delayed behavior remains associated with the previously reported home-page artwork and the original static exam-template artwork, subject to the exact build/path conditions already recorded.
- The custom logo and watermark are negative controls: they show that at least some image-rendering paths/elements work normally in the tested conditions.
- This distinction may indicate that the issue depends on particular assets, widget ancestry/layout, image dimensions/decoding cost, loading path, or navigation/lifecycle conditions. None of these explanations is established yet.
- Do not infer that `Image.file` or watermark rendering is globally healthy under every condition; record only the user's tested cases.
- The default `Image.asset('assets/images/school_logo_noon.png')` has not been separately confirmed by this correction unless the user explicitly says it was included in the test.

### Updated next step

Before expanding instrumentation, identify precisely which image elements still reproduce the delay and which do not, using the same build and comparable navigation/device conditions. Keep custom logo and watermark out of the primary suspect set for now. If further instrumentation is warranted, prioritize the affected home artwork/template paths and compare their asset/provider/widget context against the confirmed-normal logo and watermark cases. No production fix is authorized or accepted.


### 10.2 User correction — both default and custom logos reproduce the delay (14 December 2026)

The user has corrected the preceding clarification:

- The delayed-appearance problem **is present with both the default logo and the custom logo**.
- Therefore, the custom-logo `Image.file` path must not be excluded from investigation.
- The watermark result remains separate: the latest correction specifically confirms both logo variants, but does not explicitly revise the prior report that the watermark itself was unaffected. Keep the watermark status provisional until reconfirmed.

### Revised evidence interpretation

The current working evidence is:
- Home-page artwork: delay reported; removing those image renderings removed the corresponding symptom.
- Original static exam-template artwork: delay reported; replacing it with programmatic drawing removed the corresponding symptom.
- Default logo: delay present.
- Custom logo: delay present.
- Watermark: previously reported as unaffected, but its status should be treated as provisional pending explicit confirmation.

The fact that both default and custom logos reproduce the issue means the symptom is not confined to a single asset source type. It may involve shared image rendering, shared widget ancestry/layout, image characteristics, or the conditions under which those elements are presented. No specific mechanism is proven.

### Updated diagnostic priority

Do not exclude either `Image.asset` or `Image.file`. If instrumentation is extended, compare the default logo and custom logo as separate cases, while retaining the affected home/template image paths as primary references. Keep the watermark as a control only if its unaffected status is reconfirmed. No production fix is authorized or accepted.


## 11. First known appearance of the home-page image delay — Batch 1 boundary (14 December 2026)

### User-supplied comparison builds

The user identified two consecutive relevant CI builds and explicitly reports that the first is unaffected while the second exhibits the delay on the home page only:

- **Unaffected build:** Run #1745 / Run ID `48627934013`
  - Branch: `feature/settings-oneui8-batch-2`
  - Commit: `1a334661b0e890ae9a5cc08f27c38d56a6eeeb4c`
  - Result: `completed / success`
  - User-reported device result: no home-page image delay.
  - URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48627934013
- **First affected build:** Run #1747 / Run ID `48631375600`
  - Branch: `feature/settings-oneui8-batch-2`
  - Commit: `a76187cea0f059668d69c5e545acec2f9fa4688a`
  - Result: `completed / success`
  - User-reported device result: home-page image delay present; at this point the user reports that the exam-template image and logo had not yet developed the symptom.
  - URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48631375600

The user has explicitly narrowed the current investigation target to the **home-page image delay at its first appearance**. The later appearance of similar symptoms in the exam template and logo during Batch 4 is historical context only and is not part of the immediate reproduction target.

### Exact Git history between the two builds

GitHub comparison confirms that the first affected commit is exactly two commits ahead of the unaffected commit:

1. `76dd0492ad8f4c19ab5752f6b8e173b6a4247660` — **Migrate app theme root to material_ui (Batch 1)**. Parent: unaffected Run #1745 commit `1a334661b0e890ae9a5cc08f27c38d56a6eeeb4c`.
2. `a76187cea0f059668d69c5e545acec2f9fa4688a` — **Fix Batch 1 analyzer findings**. Parent: `76dd0492ad8f4c19ab5752f6b8e173b6a4247660`. This is the head commit of affected Run #1747.

The intermediate migration commit `76dd049` triggered Run #1746 / ID `48630909807`, which failed at `flutter analyze`; the Test and Build APK steps were skipped. The analyzer failure was limited to:
- An unnecessary `package:flutter/foundation.dart` import in `lib/app/app_theme.dart`.
- A deprecated-use diagnostic for `MaterialUiCompatibilityBridge` in a test.

Run #1747's commit `a76187c` removes that unnecessary import and adds an ignore comment for the deprecated bridge use in the test. Its production changes are analyzer cleanup only; it does not change the home-page image widget or the application-shell migration introduced by `76dd049`.

### Production diff introduced at the migration boundary

The two-commit comparison `1a33466...a76187c` reports six changed files:
- `lib/app/app_theme.dart`
- `lib/app/exam_editor_app.dart`
- `lib/features/home/noon_home_page.dart`
- `lib/features/settings/settings_page.dart`
- `lib/main.dart`
- `test/settings_navigation_test.dart`

The substantive first commit `76dd049` made these changes:

1. **Application root migration:** `lib/app/exam_editor_app.dart` changed its app-shell import from Flutter Material (plus Flutter localizations) to `package:material_ui/material_ui.dart`. The app now uses the standalone package's `MaterialApp` and `GlobalMaterialLocalizations.delegates`.
2. **Compatibility bridge introduced:** the app's `MaterialApp.builder` now wraps the application child with `MaterialUiCompatibilityBridge`.
3. **Theme provider moved:** `AppTheme.lightTheme` and `AppTheme.darkTheme` were moved into `lib/app/app_theme.dart` and now use `material_ui` ThemeData/ColorScheme types.
4. **Home page import/type migration:** `noon_home_page.dart` removed its aliased `flutter/material.dart` import and now resolves `ThemeMode` and `Brightness` from `material_ui`. The affected home image rendering itself was not changed in this commit.
5. **Settings and entry-point cleanup:** settings-local theme wrapping was removed in favor of the shared root theme, and `main.dart` now imports `flutter/widgets.dart` rather than Flutter Material.

### Home-page image path unchanged at the boundary

Source comparison of `lib/features/home/noon_home_page.dart` at the unaffected commit and the migration commit shows:

- The two artwork asset paths remain `assets/images/noon_home_dark.png` and `assets/images/noon_home_light.png`.
- Both continue to render through `Image.asset` with the same fit, alignment, dimensions, and `FilterQuality.high`.
- The `_readArtworkBottomColor` helper remains in place. It loads the same asset using `rootBundle.load`, decodes it with `ui.instantiateImageCodec`, samples the bottom edge, and supplies a color through the existing `FutureBuilder`.
- The `FutureBuilder`/image widget composition is not changed by the migration commit.
- The only home-page source change in this migration commit is the type/import switch for theme mode and brightness.

The `pubspec.yaml` dependency declaration is also unchanged between the two compared commits: `material_ui: ^1.11.1` and `image: ^4.5.4`. The comparison does not show a dependency-file change at this boundary. Do not attribute the regression to a package version upgrade without further evidence.

### Evidence-based conclusion and limits

**Strong temporal attribution:** The first user-reported affected build is the first successful build containing the application-root migration introduced by commit `76dd049`. The home-page image widget and its image-decode/color-sampling helper were unchanged across this boundary. This makes the app-shell migration—especially the switch to the standalone `material_ui` MaterialApp and the newly added compatibility bridge—the leading historical suspect.

**Not yet a proven root cause:** The current evidence does not establish whether the cause is the standalone MaterialApp implementation, the compatibility bridge, changed inherited theme/localization context, a rendering/compositing interaction, or an indirect interaction with the existing asynchronous artwork color-sampling FutureBuilder. No claim is made that `MaterialUiCompatibilityBridge` itself delays images.

The current test evidence also does not show that the two commits changed the image provider, image asset bytes, `Image.asset` parameters, or the home-page layout around the artwork. The first known symptom is specifically home-page-only; the later Batch 4 template/logo reports must not be retroactively treated as proof that those elements were already affected in Run #1747.

### Next investigation step — isolate the app-shell migration

Keep the investigation restricted to the home page. Before implementing a production fix:

1. Inspect the exact `material_ui 1.13.0` implementation used by the lockfile at the time, particularly `MaterialApp`, `MaterialApp.builder`, and `MaterialUiCompatibilityBridge`. Distinguish package code from application code.
2. Compare the Flutter MaterialApp and standalone MaterialApp build/context behavior relevant to image scheduling and the root widget tree. Do not assume a theme/localization bridge directly affects image decoding.
3. Design a controlled A/B diagnostic build that changes only one app-shell variable at a time (root MaterialApp migration versus bridge presence/placement), while keeping the home image assets, image widgets, helper, layout, Flutter SDK, and dependency lockfile identical.
4. Use the user's known-good Run #1745 and first-affected Run #1747 as historical anchors. Record the exact tested APK for each experiment and verify both light and dark home artwork.
5. Do not edit production behavior, dependencies, assets, or lockfiles until the diagnostic comparison identifies a responsible mechanism.

**Current status:** The first regression boundary is narrowed to the Batch 1 application-root migration. This is a high-value lead, not yet a root-cause proof. The home-page-focused investigation remains open; no production fix is authorized or accepted.

## 12. User-supplied post-migration build — compatibility bridge absent, home delay persists (14 December 2026)

The user supplied commit `a989416598cef430f9240ae85f850f6f87bb2e42` and clarified that this is a build after completion of the Material UI migration and removal of `MaterialUiCompatibilityBridge`; the home-page image delay remained present in this build.

### Source verification at commit `a989416`

The following files were fetched directly at the supplied commit:

1. `lib/app/exam_editor_app.dart`
   - Imports `package:material_ui/material_ui.dart`.
   - Builds the package's `MaterialApp`.
   - Does **not** import or instantiate `MaterialUiCompatibilityBridge`.
   - Uses the package's `GlobalMaterialLocalizations.delegates`.
2. `lib/features/home/noon_home_page.dart`
   - Imports `package:material_ui/material_ui.dart`.
   - Retains both home artwork assets and renders the selected light/dark asset through `Image.asset`.
   - Retains `FilterQuality.high`, the same layout/alignment/fit path, and the asynchronous `_readArtworkBottomColor` path using `rootBundle.load` and `ui.instantiateImageCodec`.
3. `lib/main.dart`
   - Initializes Flutter bindings, theme and database, then calls `runApp(const ExamEditorApp())`.
4. `pubspec.yaml`
   - Declares `material_ui: ^1.11.1`.

### What this evidence changes

The user-reported persistence of the home-page delay in this post-migration, bridge-free build means:

- `MaterialUiCompatibilityBridge` is **not necessary** for the symptom to occur. The bridge-specific explanation is therefore substantially weakened and must not remain the leading cause.
- The standalone `material_ui` `MaterialApp` remains in use. Consequently, this build does **not** roll the application root back to Flutter's `MaterialApp`; it removes the compatibility bridge while retaining the package's root app implementation.
- The evidence does not yet determine whether the standalone `material_ui` app root, another migration-related change, the unchanged home image/color-sampling composition, or an interaction between them is responsible.
- The home image widget and its decode/color-sampling helper remain present, so the symptom's persistence is not evidence that those unchanged paths are innocent; it only shows that bridge removal alone did not resolve it.

### Revised causal position

The first known regression boundary remains between Run #1745 (unaffected) and Run #1747 (affected), with the Batch 1 app-root migration in that interval. However, the later bridge-free commit demonstrates that the bridge itself is not required to reproduce the issue.

The next comparison must therefore separate at least these variables:
1. Flutter `MaterialApp` versus `material_ui` `MaterialApp`.
2. Presence versus absence of `MaterialUiCompatibilityBridge` (now known not to be required).
3. The home page's unchanged image widget and asynchronous artwork edge-color sampling path.

Do not describe `a989416` as a Flutter-Material-root rollback. Do not claim that removing the bridge tests or disproves the standalone `material_ui` root. No production fix is authorized.

**Investigation scope remains home page only.** Root cause remains unproven; the bridge is downgraded from leading suspect to a ruled-out necessary condition.


## 13. Exact package-source comparison — MaterialApp is not an implementation delta (14 December 2026)

The locked dependency was verified directly in pubspec.lock at all three relevant revisions:

- Unaffected Run #1745 commit 1a334661b0e890ae9a5cc08f27c38d56a6eeeb4c: material_ui 1.13.0.
- Migration commit 76dd0492ad8f4c19ab5752f6b8e173b6a4247660: material_ui 1.13.0.
- User-supplied bridge-free commit a989416598cef430f9240ae85f850f6f87bb2e42: material_ui 1.13.0.

The package version and package archive hash are identical in these lockfiles. The pubspec.yaml constraint is ^1.11.1; that is a version range, not the resolved version. The resolved version for these builds is 1.13.0. No package-version transition occurred at the first-known regression boundary.

### 13.1 MaterialApp source comparison

Compared the exact material_ui 1.13.0 source at tag material_ui-v1.13.0 against Flutter SDK 3.50.3:

- packages/material_ui/lib/src/app.dart
- packages/flutter/lib/src/material/app.dart

After excluding documentation/comment lines and normalizing the Cupertino import path, the executable/non-comment lines match exactly: 549 package lines, 549 SDK lines, 549 common lines, zero code-line edits.

**Conclusion:** The standalone package's MaterialApp implementation is not a separate/different implementation from Flutter 3.50.3's MaterialApp in the compared source. The migration changes the library/type namespace and associated package graph, but the MaterialApp implementation itself is not a supported explanation for a rendering delay. Do not continue treating the app-root class implementation as the primary suspect.

### 13.2 Relevant package-source differences discovered

The same comparison was extended to the Material widgets used by the home page:

| Source | Comparison result | Potential relevance |
|---|---|---|
| material.dart | Executable code identical (490/490 non-comment lines) | The Material widget implementation itself is not a code delta. |
| scaffold.dart | Material UI package has 2,224 non-comment lines versus 2,130 in Flutter SDK; 124 line-level edits after normalization | Relevant candidate because NoonHomePage uses Scaffold. |
| theme.dart | Small implementation delta in fallback-theme caching | Low relevance while the app supplies explicit light/dark themes; not yet tied to the symptom. |
| theme_data.dart | Package includes newer Material 3 contrast/ColorScheme behavior and generated defaults absent from SDK 3.50.3 | Potential theme/context delta, but no direct image decode path identified. |

The Scaffold source differences include:

1. The package version adds keyboard-inset handling for bottom sheets. The home page does not currently present a bottom sheet in the affected artwork path; this change is not presently a direct candidate for the reported first-frame delay.
2. The package version changes _ScaffoldScope from an InheritedModel to an InheritedWidget and changes related dependency notification behavior. This can broaden descendant rebuild notifications. It is a plausible widget-tree/rebuild candidate, but no evidence yet ties it to the artwork image's first frame.
3. The inspected body layout constraints and body placement logic are unchanged in the compared source sections. No demonstrated geometry change explains the artwork delay.

The package's ThemeData and Theme differences must remain separate from the MaterialApp conclusion. A source-identical MaterialApp does not mean every Material widget or theme implementation in the package is source-identical to Flutter 3.50.3.

### 13.3 Revised causal assessment

- MaterialUiCompatibilityBridge is not a necessary condition: the user reports the issue persists in bridge-free commit a989416.
- The MaterialApp class implementation itself is not materially different in the exact package/SDK source comparison.
- The home Image.asset declarations and _readArtworkBottomColor helper did not change at the first-known boundary.
- The package's Scaffold and theme implementations do contain real source differences. These now deserve controlled testing before any causal claim.
- The first-known temporal boundary remains the Batch 1 migration, but temporal correlation alone does not establish that the MaterialApp class caused the regression.

**No root cause has been established. No production fix is authorized.**

## 14. Controlled home-artwork diagnostic A/B matrix

A separate diagnostic branch was created from the latest investigation state:

- Branch: diagnostic/home-artwork-ab
- Base commit: d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f
- Purpose: test the actual home page's Scaffold implementation and asynchronous edge-color sampling without changing the production branch.
- No asset, dependency declaration, lockfile, production theme, or image layout was intentionally changed.

### Diagnostic factors

The app root remains the current material_ui MaterialApp for all four variants. This is deliberate: the compared MaterialApp implementation is source-identical to Flutter 3.50.3, so spending a device build on that nominal distinction would not test a meaningful implementation delta.

Two independent factors are varied:

1. **Scaffold implementation**
   - modern: material_ui Scaffold (current production path).
   - legacy: Flutter SDK Scaffold, nested through the package compatibility bridge so it receives the migrated app's theme/localizations. The bridge is used here only as an adapter for the legacy Scaffold test; it is not treated as the suspected cause.

2. **Artwork edge-color sampling**
   - enabled: original _readArtworkBottomColor path, including rootBundle.load, instantiateImageCodec, pixel readback, and the original FutureBuilder result.
   - disabled: substitutes an already-resolved page-background color while retaining the FutureBuilder structure. The Image.asset widget, selected asset, dimensions, fit, alignment, filter quality, and page layout remain unchanged.

### Four device-test variants

| Variant | Scaffold | Edge-color sampling |
|---|---|---|
| A | material_ui | enabled |
| B | material_ui | disabled |
| C | Flutter legacy (bridged) | enabled |
| D | Flutter legacy (bridged) | disabled |

All builds are pinned to Flutter 3.50.3 and resolve dependencies with the existing lockfile enforcement. The diagnostic workflow builds a separate APK artifact for each matrix cell.

### Passive event trace

When HOME_DIAG_TRACE=true, the home page logs:
- Home build and selected light/dark artwork asset.
- Selected Scaffold implementation.
- Edge-sampling request, start, and completion duration.
- FutureBuilder completion/error state.
- First delivered image frame callback for the visible artwork.

The trace is observational only: no artificial delay, cache clearing, precaching, image-provider replacement, forced rebuild, or GPU workaround is introduced.

### Interpretation rules

- If A and B both show the delay while C and D do not, the Scaffold implementation is the leading causal factor; the trace must confirm the difference before calling it the root cause.
- If A and C show the delay while B and D do not, edge-color sampling is implicated, but the event trace must establish whether sampling completion competes with or gates the first image frame.
- If only A shows the delay, an interaction between package Scaffold and edge sampling is indicated.
- If all four show the delay, neither factor alone explains it; proceed to image-stream/cache/compositor and app lifecycle evidence.
- If none show the delay, the reduced reproduction did not capture the full trigger; do not infer that the issue is fixed or disproven.

The four variants must be tested on the same device, in both light and dark modes, with the same launch and return sequence. Install and test one APK at a time; record the exact artifact name and result. CI success is not a device result.

**Status at this update:** Diagnostic source and matrix workflow are committed to the isolated branch. CI execution and device results are pending. The investigation remains open and no production change is authorized.


## 15. Four-variant device test — identical result across all variants (14 December 2026)

### Tested artifacts and user-reported results

The user installed and tested all four APK artifacts produced by diagnostic CI Run #5 on the same phone. The user reports that the symptom was present in **both light and dark modes**, and in **both the home page and the exam template**, for every artifact.

| Test order | Artifact | Scaffold | Edge-color sampling | Device result |
|---|---|---|---|---|
| 1 | `home-artwork-legacy-scaffold-edge-disabled` | Flutter legacy (bridged) | Disabled | Same symptom |
| 2 | `home-artwork-legacy-scaffold-edge-enabled` | Flutter legacy (bridged) | Enabled | Same symptom |
| 3 | `home-artwork-modern-scaffold-edge-disabled` | material_ui | Disabled | Same symptom |
| 4 | Fourth artifact — `home-artwork-modern-scaffold-edge-enabled` | material_ui | Enabled | Same symptom |

The user explicitly confirmed that the fourth variant produced the same result as the preceding three. The results are therefore uniform across all four cells of the diagnostic matrix.

### What this test establishes

1. Changing the home page Scaffold implementation between the package Scaffold and Flutter SDK Scaffold did not change the observed symptom.
2. Enabling or disabling the home page's edge-color sampling path did not change the observed symptom.
3. Neither tested factor, individually or in combination, explains the symptom under the tested device conditions.
4. The issue was observed in both light and dark modes.
5. The user also observed the same symptom in the exam template in all four diagnostic builds. Since the diagnostic variants were designed around the home page and did not intentionally change the exam-template rendering path, this is an important cross-surface observation: the symptom is not confined to the home artwork widget.

### Limits — do not overstate the conclusion

- This result does **not** prove that all Scaffold behavior is irrelevant in every context; it shows that the tested Scaffold substitution did not alter the reported outcome.
- It does **not** prove that image decoding, image-stream delivery, image cache, GPU texture upload, compositing, or application lifecycle is the cause. Those mechanisms were not isolated by this A/B matrix.
- It does **not** prove that the home page and exam template share one specific underlying mechanism. Their common symptom may arise from a shared lower-level path, but that remains a hypothesis.
- The device result is user-reported; the diagnostic CI success only confirms that the four APKs were built and uploaded, not that the issue was absent or present on a device.
- No root cause has been established, and no production fix is authorized or accepted.

### Revised investigation direction

Close the four-cell Scaffold/edge-sampling comparison as a completed diagnostic experiment. Do not repeat these same factor changes.

The next diagnostic round should instrument the image lifecycle at the point of use on the home page and exam template, distinguishing:
1. image-provider resolution/request;
2. image stream listener delivery and frame availability;
3. decode completion where observable;
4. first frame callback from the image widget;
5. actual first visible paint/raster presentation, to the extent measurable with Flutter instrumentation;
6. app/route lifecycle transitions around the occurrence.

Use passive instrumentation and preserve the existing image providers, assets, layout, and production behavior. Compare the home artwork and exam-template image as separate observations. Do not infer a shared root cause merely because both exhibit a similar delay.

**Round 14 closure:** The four-way A/B device comparison is complete and non-discriminating: all four variants show the symptom. The tested Scaffold and edge-sampling variables are not supported as causal differentiators. The investigation remains open pending image-lifecycle evidence.


## 16. Passive image-lifecycle diagnostic — implementation prepared (14 December 2026)

### Isolated branch and purpose

- Branch: `diagnostic/image-lifecycle-trace`
- Base: the completed A/B investigation branch after recording the four identical device results.
- Purpose: observe the home artwork and fixed exam-template bitmap across widget, route, app lifecycle, first-frame, post-frame, and raster-timing events.
- This is a diagnostic-only branch. No production branch is changed, and no repair is proposed or authorized.

### Instrumented image surfaces

1. **Home artwork**
   - Both responsive layout branches of `NoonHomePage` are instrumented.
   - Assets remain `assets/images/noon_home_light.png` and `assets/images/noon_home_dark.png`.
   - The existing `Image.asset` provider, dimensions, fit, alignment, filter quality, layout, and edge-color sampling remain unchanged.
2. **Exam template**
   - The fixed asset remains `assets/images/official_exam_template_v2.png`.
   - The existing `flutter.Image.asset`, fit, positioning, and foreground layers remain unchanged.
   - The existing error fallback remains `SizedBox.expand()`; the diagnostic callback only records the error before returning that same fallback.

### Passive events recorded

The compile-time flag `IMAGE_LIFECYCLE_TRACE=true` enables timestamped `[IMAGE_LIFECYCLE]` log entries:

- `image-widget-mounted` and `image-widget-build`: the probe's image widget enters/builds in the tree.
- `route-state`: whether the containing route is current when dependencies update.
- `app-lifecycle`: Android/Flutter foreground/background lifecycle notifications while the probe is mounted.
- `image-frame-pending`: the Image frame builder has run but has not yet received a decoded frame.
- `first-image-frame-delivered`: the first frame has been delivered to the Image widget's frame builder, including frame index and synchronous-load flag.
- `post-frame-after-image-delivery`: Flutter's post-frame callbacks have run after that delivery/build frame.
- `raster-timing-after-image-frame`: the next delivered FrameTiming batch after a first image frame, including build, raster, and total durations.
- `image-widget-disposed` and `image-error`: teardown and template image errors.

The probe wrapper is a StatefulWidget that returns its child directly and introduces no RenderObject of its own. The image provider is not resolved a second time. No image bytes are read or decoded by the diagnostic helper; no precache, cache eviction, provider replacement, delay, repaint, or GPU workaround is introduced.

### Interpretation limits

- The Image frame-builder callback proves that an image frame became available to the widget; it does not expose a separate internal decoder-finished timestamp.
- The post-frame callback indicates completion of Flutter's frame pipeline callbacks, not proof that the display panel has physically presented the pixels.
- FrameTiming records raster/build timing. Its association with the preceding image-frame event is temporal and diagnostic, not a per-image GPU fence or proof of pixel presentation.
- A missing new frame callback after route return or app resume may indicate the retained image widget/frame remained available; interpret it alongside mount/dispose and lifecycle events rather than calling it a failure.
- The probe does not directly instrument the engine's ImageCache internals or Android GPU texture upload. Those remain possible later targets only if this trace leaves a specific evidence gap.

### Workflow and verification

- Workflow: `.github/workflows/image-lifecycle-diagnostic.yml`
- Flutter SDK: `3.50.3`
- Dependencies: existing `pubspec.lock`, enforced with `flutter pub get --enforce-lockfile`.
- CI steps: Analyze, tests, release APK build with `IMAGE_LIFECYCLE_TRACE=true`, artifact upload.
- Expected artifact: `image-lifecycle-trace-apk`.
- No dependency declaration, lockfile, asset, or production behavior is intentionally changed.

### Device test protocol

Use the single diagnostic APK and reproduce the same conditions on the same phone:

1. Cold-launch the app and observe the home artwork in light mode; repeat in dark mode.
2. Open an exam and observe the template on first entry.
3. Navigate from the editor to Paper Formatting and back; repeat through Question Editing.
4. Exit to the exam list, reopen the same exam, and observe again.
5. Background/resume the app from the home page and from the editor/template.
6. Capture the complete `IMAGE_LIFECYCLE` log for each occurrence, preserving timestamps and event order.

Do not compare different APK variants in this round; the purpose is event correlation on one instrumented build. If a trace is unavailable from the phone, first preserve the visual reproduction result and then choose a practical log-capture route; do not infer missing events.

**Implementation status:** Instrumentation and isolated CI workflow have been added to `diagnostic/image-lifecycle-trace`. CI and on-device validation are pending. The investigation remains open; no root cause or production fix is accepted.


## 17. On-device passive image-lifecycle trace — first log analysis (14 December 2026)

### Captured evidence

The user captured and supplied `image-lifecycle.txt` from the diagnostic APK using LADB.

- File size: 21,711 bytes.
- Extracted matching lines: 119.
- Device log window: approximately 10:31:27–10:31:43.
- The file contains events for the home artwork and the exam-template image.
- No `image-error` event appears in the captured trace.

### First-frame delivery measurements

| Surface / asset | `image-frame-pending` | `first-image-frame-delivered` | Observed interval |
|---|---:|---:|---:|
| Home artwork — light | 10:31:31.542 | 10:31:31.592 | ~50 ms |
| Exam template | 10:31:34.709 | 10:31:34.747 | ~38 ms |

For these two captured image requests, the Image widget received its first frame shortly after the pending event. This trace does not show a long wait between those two events.

The home dark artwork was already present when log capture began: the trace starts with app lifecycle notifications and later build events for that asset, but contains no corresponding mount/pending/first-frame sequence. Therefore, this file does **not** measure the dark artwork's initial load, nor does it document a true cold launch from before the home image widget was created.

### Route-return observation

The template's first entry records mount, pending, first-frame delivery, and post-frame events. Later, after the route becomes non-current and then current again, the trace records a build but no new pending/first-frame-delivery pair before the template probe is disposed.

This is consistent with the image widget/frame having remained available across that route interval, or otherwise not requiring a new first-frame delivery. It does not prove that the retained image was physically visible immediately, and it does not identify why the user still perceives a delay on return.

### FrameTiming interpretation

FrameTiming entries were emitted in a batch after the first-frame events. The reported build/raster/total durations are generally in the millisecond range, with some higher build/total samples. The later wall-clock log emission time is the time the diagnostic callback reported the batch; it must not be interpreted as the image's display delay.

These timings are frame-level observations correlated with the image event, not a per-image GPU completion fence. They do not prove when the display panel presented the pixels.

### What the trace supports — and does not support

1. For the captured light-home and first template image requests, Flutter's Image frame builder received a frame within approximately 50 ms and 38 ms respectively after the pending event.
2. The trace therefore does not support a long delay in first-frame delivery for those two specific requests.
3. On the captured route return, the template rebuilt without a new first-frame delivery event. This makes a repeated image decode/first-frame request an insufficient explanation for that particular return sequence, but does not establish the actual visibility/paint cause.
4. The trace does not directly measure first visible paint of the image pixels, compositor presentation, Android GPU texture upload, or panel presentation.
5. It does not capture the home dark artwork's initial load and does not clearly distinguish every user-reported navigation path.
6. The absence of `image-error` in this file means no such error was logged in this capture; it is not proof that every image-loading path is error-free.

### Revised causal position and next diagnostic target

The evidence shifts the leading investigation boundary downstream of Image widget first-frame delivery for the captured cases. The next investigation should examine whether the image is present in the widget/render tree but temporarily not painted or visible, including ancestor visibility/opacity, clipping, layer/compositing state, canvas readiness, and route-transition/overlay interactions. These are investigation targets, not established causes.

Before implementing any change, the next experiment should correlate the user's exact moment of visible appearance with a passive observation of the image render object's paint/visibility path (or an equivalent frame-by-frame screen recording synchronized with the lifecycle trace). It must preserve the image provider, image bytes, layout, and production behavior.

**Round 16 result:** The passive trace was successfully collected and analyzed. It narrows the evidence but does not establish root cause. Investigation remains open; no production fix is authorized or accepted.


## 18. Render-paint and screen-recording synchronization diagnostic — implementation prepared (14 December 2026)

### Objective

Extend the passive image-lifecycle trace to observe the render-object path after Image frame delivery and correlate those events with the exact visible transition in a device screen recording. This remains diagnostic-only on `diagnostic/image-lifecycle-trace`; no production branch or image asset is changed.

### Instrumentation added

1. **Pass-through render probe**
   - `ImageLifecycleProbe` now places its unchanged child inside `ImagePaintProbe`, a `SingleChildRenderObjectWidget` backed by `RenderProxyBox`.
   - The proxy forwards layout and paint to its child without changing constraints, size, offset, transform, image provider, or paint output.
   - It records:
     - `render-attached` / `render-detached`;
     - `render-layout` when the ancestor signature changes;
     - `render-paint` on first paint, after a paint gap of at least 250 ms, or when the ancestor signature changes.
   - Paint records include paint-call duration, global bounds, paint count, and a bounded ancestor chain.
   - Ancestor metadata includes runtime type and, where applicable, `RenderOpacity.opacity`, `RenderOffstage.offstage`, clip behavior, and pointer-ignore/absorb state.
   - The probe does not introduce a repaint boundary or its own composited layer.

2. **Pointer-to-video synchronization**
   - A diagnostic-only `Listener` is installed through `MaterialApp.builder`.
   - Every pointer-down is timestamped as a `screen-sync pointer-down` event, including Flutter logical x/y coordinates and pointer kind.
   - This listener has no gesture recognizer and uses translucent hit testing; it does not replace child gesture handling.
   - The user can enable Android Developer Options → Input → Show taps. The visible touch dot in the screen recording can then be matched to the corresponding timestamped pointer event in Logcat.

3. **Frame timing detail**
   - Existing FrameTiming records now include vsync, build-start/build-finish, raster-start/raster-finish timestamps in addition to duration fields.
   - These remain frame-pipeline timings, not a hardware display-presentation fence.

4. **Editor zoom visibility gate**
   - The existing `_zoomReady` transitions are timestamped: zoom entry/exit, centering start, and `zoom-ready=true`.
   - The production logic and the existing two-post-frame centering sequence are unchanged.

### Interpretation contract

- `render-paint` means Flutter invoked the probe's paint path and the proxy forwarded painting to the image subtree. It does not independently prove that the pixels were physically presented or were not covered by a later sibling, clipped, transparent, or hidden by a platform compositor.
- The ancestor snapshot helps identify common Flutter visibility gates, but it is bounded and does not fully model every clip, transform, overlay, or platform surface.
- A missing paint event must be interpreted with layout, attach/detach, opacity/offstage state, and route events. It is not automatically evidence of an image failure.
- The video touch dot and `screen-sync pointer-down` event provide a visual/log anchor. They synchronize user interaction, not the exact panel scan-out time. The first visible image frame is still identified by frame-by-frame inspection of the recording.
- The RenderProxyBox wrapper is a diagnostic observer and introduces a render-object node. Although it forwards the child's geometry and paint, its effect must remain isolated to this diagnostic APK; do not carry it into production without separate review.

### Device capture protocol

1. On Android, enable Developer Options → Input → Show taps.
2. Start the built-in screen recorder before reproducing the issue. Keep the screen recording running through the complete sequence.
3. In LADB, run `logcat -c` immediately before the reproduction sequence.
4. Reproduce one path at a time so the video and log remain easy to correlate:
   - Home artwork first appearance in light mode.
   - Home artwork first appearance in dark mode.
   - Exam template first entry.
   - Return from Paper Formatting.
   - Return from Question Editing.
   - Exit to the exam list and reopen the same exam.
   - Zoom entry/centering/exit, if the reported delay can be reproduced in zoom mode.
5. Stop the screen recording after the last reproduction.
6. In LADB, extract the trace:
   ```sh
   logcat -d -v time | grep -F "IMAGE_LIFECYCLE" > /sdcard/Download/image-paint-trace.txt
   ```
7. Attach both `image-paint-trace.txt` and the original screen recording. Do not trim or re-encode the recording; preserve its original frame timing.

### Files changed

- `lib/diagnostics/image_lifecycle_probe.dart`
- `lib/app/exam_editor_app.dart`
- `lib/features/editor/exam_editor_page.dart`

No image asset, image provider, display dimensions, fit, alignment, filter quality, template design, or production behavior was intentionally changed. No dependency or lockfile change was made.

**Status:** Diagnostic implementation committed to the isolated branch. Analyze, tests, APK build, and device capture are pending. Root cause remains unproven; no production repair is authorized.


## 19. First render-gap analysis and child-level repaint instrumentation — next diagnostic iteration (14 December 2026)

### Review of the 14 December device capture

The user supplied the screen recording and `image-paint-trace.txt` from CI #15. The first template entry records:

- Template probe mounted at `+7,275,419 us`.
- The template's first outer-probe paint occurred at `+7,282,414 us`, before the image frame callback.
- `first-image-frame-delivered frame=0 synchronous=false` was logged at `+7,372,655 us`, approximately 97 ms after mount.
- The post-frame callback followed at `+7,374,359 us`.
- The next outer-probe paint was logged at `+7,723,274 us`, approximately 448 ms after mount and 351 ms after the frame-builder notification.

The first outer paint must not be interpreted as painting the decoded image: it preceded the frame-builder notification. The subsequent paint gap is therefore the key interval for further investigation.

The outer probe updates its last-paint timestamp on every invocation, including invocations that are not printed. Accordingly, the 440,860 us gap recorded by the next printed paint means no intervening call to that probe's paint method was observed; it is not merely the 250 ms log-sampling threshold hiding intermediate paint calls.

The ancestor chain recorded for the template probe at initial layout/paint contains no `RenderOpacity` or `RenderOffstage` ancestor. This makes those common ancestor visibility gates unsupported as an explanation for this captured first entry. It does not exclude visibility gates below the probe, sibling overlays, clipping/compositing effects, or Android surface presentation behavior.

On the second template entry, the frame-builder notification was synchronous and the first logged paint followed roughly 10 ms after mount. This is consistent with a warm-cache re-entry, but does not identify the cause of the first-entry delay.

### Code review finding

The existing `ImagePaintProbe` wraps the complete `Image` widget. It observes paint calls reaching that outer proxy, but it does not separately observe repaint invalidation and paint at the image child boundary. The current evidence therefore cannot distinguish whether:

1. the image child receives a frame but does not request/complete a repaint;
2. the image child repaints while the outer probe is not invoked due to an intervening render/compositing boundary; or
3. the Flutter render path completes while the actual visible presentation is delayed later in the pipeline/platform.

### Diagnostic-only change prepared

The next iteration adds two observations without changing the image provider or image presentation configuration:

- A second pass-through `ImagePaintProbe` around the image child returned by `frameBuilder`, labeled with the suffix `:image-child`.
- A `render-mark-needs-paint` event on each probe, recording each `markNeedsPaint()` call separately from actual `render-paint` calls.

This paired observation is intended to distinguish invalidation from paint submission at the child and outer boundaries. The additional render-object wrappers and logs remain confined to the diagnostic branch and APK.

### Constraints and next validation

- No changes to image assets, providers, decoding, precaching, fit, layout, dimensions, opacity, template design, or production navigation behavior.
- No dependency or lockfile changes.
- Do not infer Android panel presentation from Flutter paint callbacks.
- Run Analyze, tests, and the isolated diagnostic APK build. If CI succeeds, repeat the same first-entry and warm re-entry paths on the same phone with screen recording and Logcat capture.
- Compare child and outer `render-mark-needs-paint` / `render-paint` event order around the frame-builder notification. Only then decide whether the next target should be Flutter invalidation/rendering or Android compositor/surface presentation.

**Status:** Child-level repaint and invalidation instrumentation committed as `7b10fcb3e3dcc409b10ab4c76b375cb00c6a5f5b`. CI and device validation are pending. Root cause remains unconfirmed; no production fix is authorized.


## 20. Repaint-boundary and frame-scheduling trace — implementation (14 December 2026)

### Evidence motivating this iteration

The latest child/outer probe capture produced the same sequence on two template entries:

- The image frame-builder callback was followed almost immediately by `markNeedsPaint` on both the image-child and outer probes.
- The next observed paint on those probes occurred approximately 367 ms and 416 ms after the respective frame-delivery callbacks.
- This shows that invalidation was requested; it does not establish when the enclosing repaint boundary was marked dirty, when a frame was scheduled, or whether a composited layer was attached/updated.

### Diagnostic-only instrumentation added

The image-child and outer pass-through probes now additionally:

1. Walk upward to the nearest `RenderRepaintBoundary` and record its depth, `debugNeedsPaint` state, layer runtime type, layer identity, and layer attachment state.
2. Record scheduler phase and `hasScheduledFrame` at each probe `markNeedsPaint`.
3. Register a post-frame callback to record the state after the next frame that occurs. This callback does not request or force a frame.
4. Re-sample the nearest repaint boundary at invalidation and post-frame checkpoints. The scheduler phase and `hasScheduledFrame` value are captured at invalidation and post-frame.

The probe does not insert, remove, or replace a repaint boundary or layer. It does not invoke `toImage`, mutate layer properties, force a frame, schedule an extra frame, or alter the image provider/render configuration. The post-frame callback is observational and is registered only after an observed invalidation; it runs only if the framework proceeds through a frame.

### What the next capture must distinguish

- **Boundary remains clean / no scheduled frame:** investigate why the child invalidation does not propagate to the expected frame scheduling path.
- **Boundary becomes dirty and a transient callback runs promptly, but probe paint remains delayed:** inspect the build/layout/paint pipeline and frame timing for that frame.
- **Boundary layer is absent or detached:** correlate with attach/detach, route transitions, and layer lifecycle; do not assume this alone explains visual delay.
- **Boundary is attached and a frame completes, but the image remains visually absent in the recording:** the remaining investigation boundary is downstream of Flutter's observed paint path, including compositor/platform presentation. Flutter callbacks still do not prove panel scan-out.

These are interpretation branches, not predeclared diagnoses. Compare first entry and warm re-entry on the same device and APK.

### Validation constraints

- Diagnostic branch only: `diagnostic/image-lifecycle-trace`.
- No production behavior, image assets/providers, layout, template, dependency declarations, or lockfile changes.
- Run Analyze, tests, and the isolated diagnostic APK build before device testing.
- Root cause remains unconfirmed. No production repair is authorized by this diagnostic iteration.

**Status:** Instrumentation committed; CI validation and the next on-device capture are pending.


## 21. Passive per-frame boundary and geometry observation — next diagnostic iteration (14 December 2026)

### Evidence motivating this iteration

The previous device capture showed a repeatable distinction between first entry and warm re-entry:

- On two asynchronous first-entry cases, the image frame-builder callback immediately triggered `markNeedsPaint` on both the image-child and outer probes.
- The next observed paint followed approximately 337 ms and 411 ms after those frame-delivery callbacks in the latest capture.
- A synchronous warm-cache entry painted promptly.
- The first and delayed paints also showed a global horizontal-position change from approximately `x=106.9` to `x=12`. The timing correlation does not establish whether this geometry change causes, follows, or merely coincides with the delayed paint.
- Existing boundary snapshots were sparse checkpoints and did not show how boundary/layer state evolved across intervening frames.

### Diagnostic-only instrumentation added

The probe now registers a single passive persistent-frame observer and maintains a registry of currently attached image probes:

1. Each attached probe contributes a snapshot of scheduler phase, `hasScheduledFrame`, global bounds, nearest `RenderRepaintBoundary` state, and layer attachment/identity.
2. The persistent-frame callback samples the registered probes on frames that Flutter is already producing.
3. A post-frame callback samples the same probes after that frame's pipeline work.
4. Only changed snapshots are logged, avoiding a per-frame flood when state is stable.
5. Probe detach unregisters its snapshot callback; the shared observer does not retain detached render objects in its active registry.
6. Layout-change records now include global bounds, not only size and ancestor signatures. This makes position-only changes visible in the trace.

The observer uses `addPersistentFrameCallback` and `addPostFrameCallback` only. Neither callback requests a frame. No repaint boundary or layer is inserted, replaced, or mutated. No image provider, image bytes, decoding, layout constraints, alignment, fit, opacity, zoom behavior, or production navigation logic is changed.

### Questions this capture is intended to answer

- Does the nearest repaint boundary become dirty after the image frame callback, and on which already-scheduled frame is that state observed?
- Does its layer become attached or change identity before the delayed paint?
- Does global image position change during layout before the delayed paint, or only at/after the paint that finally reaches the image child?
- Do the frame-state transitions align with the existing `centering-start` and `zoom-ready` events?
- Does the warm-cache re-entry avoid the same intermediate boundary/geometry state?

### Interpretation limits

- Persistent-frame and post-frame callbacks observe Flutter's frame pipeline; they do not measure Android SurfaceFlinger composition or physical panel presentation.
- The first persistent callback may run after other persistent callbacks depending on registration order; treat it as a frame checkpoint, not a guaranteed pre-build/pre-layout sample.
- A layer identity or attachment transition is correlation, not proof of causality.
- Global bounds are logical-pixel geometry reported by the render object. They do not establish which pixels were ultimately visible after overlays, clipping, compositor composition, or display scan-out.
- The shared observer logs only state transitions. Absence of a log means no change was detected by these snapshots, not that no frame occurred.

### Validation and next capture

- Branch: `diagnostic/image-lifecycle-trace`.
- Run Analyze, tests, and the diagnostic APK build before any device test.
- Compare asynchronous first entry and synchronous warm re-entry on the same device and APK.
- Preserve screen recording and `IMAGE_LIFECYCLE` Logcat capture.
- Correlate geometry/boundary transitions with `centering-start`, `zoom-ready`, `render-layout`, `render-mark-needs-paint`, and `render-paint`.

**Status:** Passive per-frame boundary and global-geometry instrumentation committed as `2a5334f02c42ee489e3bb9a905118a5ac688ce59`. CI validation and device capture are pending. Root cause remains unconfirmed; no production repair is authorized.


### CI #24 validation finding and lint-only correction (14 December 2026)

- Run #24: [49247706884](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49247706884).
- Commit under test: `26fe3ce5b00516578cd9c4b1e1773ebbfee4a6d9`.
- Environment setup, Flutter 3.50.3, Android scaffold generation, compile SDK 36 setup, and `flutter pub get --enforce-lockfile` all succeeded.
- `flutter analyze` failed with 18 lint infos in the new diagnostic probe: primarily `prefer_interpolation_to_compose_strings`, plus one `curly_braces_in_flow_control_structures`.
- Tests, APK build, and artifact upload were skipped because Analyze exited non-zero.
- Corrected only string construction and the flagged control-flow formatting in `lib/diagnostics/image_lifecycle_probe.dart`; no instrumentation semantics or application behavior were intentionally changed.
- Lint correction commit: `02de899f93f233916d9795942ddb2aaf6e4ce0f6`.

**Status:** Awaiting CI validation of the lint-only correction. No diagnostic APK from Run #24 is valid for device testing. Root cause remains unconfirmed.


## 22. Per-ancestor transform and layout-position tracing — implementation (14 December 2026)

### Evidence motivating this iteration

The latest device capture showed the template image probe's global horizontal origin moving from approximately x=106.9 to x=12.0 over roughly 440 ms. During the same interval, the nearest repaint-boundary layer was observed detached and later attached. This is a strong temporal correlation, but the existing probe only recorded the image's global bounds and each ancestor's runtime type/size. It could not identify which ancestor introduced the changing position or transform.

Source review identified two distinct editor presentation paths:

- Normal editor mode places the paper in a `SingleChildScrollView` with a `Center`.
- Zoom mode places the paper under `InteractiveViewer`, controlled by a `TransformationController` and a post-frame centering transform.

The previous capture contained no `zoom-enter`, `zoom-center-start`, or `zoom-ready` events. Therefore, the movement must not be attributed to zoom mode without new evidence.

### Diagnostic-only instrumentation added

The passive per-frame snapshot now includes geometry for each ancestor RenderBox in the bounded render-object chain:

- RenderBox size.
- Global origin in logical pixels.
- Global x-axis and y-axis basis vectors, derived by mapping unit local offsets to global coordinates.

These values expose both layout-position changes and affine transform changes (translation, scale, rotation, or skew) at each ancestor level. The per-frame observer now compares this ancestor geometry alongside the image bounds and repaint-boundary state, logging only when the snapshot changes.

No render object is inserted or removed by this iteration. No layout, constraints, image provider, decoding, image bytes, transform controller, animation, template, or navigation behavior is changed. The instrumentation only reads existing RenderBox geometry during already-occurring frame callbacks.

### Reading the next capture

- If the image probe and all ancestors below a particular RenderBox move together while that RenderBox's own global transform remains stable, inspect the first ancestor whose origin or basis changes.
- If an ancestor's origin stays fixed but its basis vectors change, investigate a transform/scale/rotation at that level.
- If parent geometry stays stable while a child RenderBox origin changes, investigate layout positioning/alignment or scroll offset at that boundary.
- If no Flutter ancestor geometry changes while the screen recording shows the image moving or appearing, investigate a later composition/presentation stage; Flutter geometry alone cannot establish physical display presentation.
- Compare the same template entry in normal mode and, only if relevant to reproduction, zoom mode. Preserve the screen recording and Logcat trace.

### Scope and validation gate

- Diagnostic branch only: `diagnostic/image-lifecycle-trace`.
- No production repair is authorized or included.
- No dependencies or lockfiles changed.
- Run Analyze, tests, and diagnostic APK build before device testing.
- Root cause remains unconfirmed until the next trace identifies the moving ancestor and the result is correlated with the screen recording.

**Status:** Per-ancestor geometry tracing committed for CI validation. Awaiting Analyze/tests/build and then a device capture. No production fix accepted.


## 23. Corrected template-entry coverage and per-artwork tracing — implementation (14 December 2026)

### Finding from the preceding capture

The latest recording contained lifecycle events only for `home-artwork:assets/images/noon_home_dark.png`. It contained no `exam-template` probe events, no `editor-paper-canvas` events, and no editor zoom/centering events. The screen recording showed navigation activity, but the trace did not establish that the actual `ExamPaperTemplate` subtree was built during the captured interval.

The previous round therefore did not produce a template-image measurement. The home-image geometry result remains isolated to the home route and must not be used as evidence about template artwork.

### Source review

The editor's normal and zoom presentation paths both eventually call `_buildPaperCanvas`. The paper canvas only inserts `ExamPaperTemplate` when `_page.isImportedPdf == false`. Within `ExamPaperTemplate`, the fixed artwork is an asset image; the school header logo and watermark are separate image paths, and may be either the default asset or a custom file.

The prior probe covered the fixed artwork image but did not independently prove:
- that the editor route was building the paper canvas;
- that the page was eligible to display the template (`isImportedPdf == false`);
- that the complete template subtree mounted;
- that the default/custom header logo and watermark image widgets mounted and delivered frames.

### Diagnostic-only changes

1. Added an `editor-paper-canvas` build event recording page index, imported-PDF state, zoom mode/readiness, scale, element count, watermark state, and logo selection state.
2. Wrapped the complete `ExamPaperTemplate` subtree in an `ImageLifecycleProbe`, independently of the existing fixed-artwork image probe.
3. Added an `exam-template-build` event from the template's own build method, recording page and artwork/logo configuration.
4. Added separate lifecycle and frame-delivery probes for the watermark logo and header logo, covering both the default asset and custom file paths, with explicit image-error events.
5. Preserved the existing fixed-artwork probe and its original image provider, fit, layout, and error fallback.

These events are intentionally distinct: if the editor route is active but the paper canvas is not built, the canvas event will be absent; if the canvas is built for an imported PDF, its event will state that and the template subtree will correctly remain absent; if the template subtree is mounted, the parent/template/background/logo events should identify which layer actually entered the tree.

### Constraints

- Diagnostic branch only: `diagnostic/image-lifecycle-trace`.
- No production navigation, image loading, decoding, layout, opacity, fit, dimensions, template artwork, or logo selection behavior is intentionally changed.
- No dependency or lockfile changes.
- No production repair is authorized by this instrumentation.
- The next capture must start from a clean Logcat buffer and include a deliberate entry into a non-imported exam's template, followed by enough time for the first image frame and any delayed presentation to occur. Preserve the untrimmed screen recording.

**Status:** Expanded template-entry and image-layer coverage committed for CI validation. The absence of template events in the preceding capture is recorded as a coverage failure, not a negative result about template rendering. Root cause remains unconfirmed.


### Additional source-path audit — editor canvas image layers

A second source-level audit found an additional image path outside `ExamPaperTemplate`: the editor paper canvas can paint a custom-file watermark directly above the template subtree. Page elements can also render independent `Image.file` widgets. These paths were not covered by the template's fixed-artwork or logo probes.

The diagnostic branch now wraps the editor-canvas watermark and page-element images with independent lifecycle/frame/error probes. Their labels include the page index and, for page elements, the element ID. This ensures the next trace can distinguish the fixed template background, header logo, template watermark logo, editor-canvas watermark, and user-inserted page images instead of treating them as one generic image.

No image fit, size, opacity, position, provider, or fallback behavior is intentionally changed. This remains diagnostic-only instrumentation.


### CI #33 — analyzer lint correction

- Run: [49261594616](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49261594616)
- Dependency resolution succeeded with the locked dependencies.
- `flutter analyze` stopped on one informational lint: unnecessary interpolation of the already-complete `label` variable in the no-logo-image diagnostic event at `exam_paper_template.dart:178`.
- Tests and APK build were correctly skipped because analysis failed.
- Corrected only the diagnostic string argument from `'$label'` to `label`; no runtime behavior or image path changed.
- A new push triggers a clean CI run. No APK from Run #33 is valid for device testing.


## 24. Navigator and editor-route coverage — implementation (14 December 2026)

### Reason for this iteration

The previous device log recorded home-artwork events and pointer activity but no `editor-paper-canvas`, `editor-template-subtree`, or `exam-template-build` events. Source inspection confirms that both normal and zoom editor layouts call `_buildPaperCanvas`, while `ExamPaperTemplate` is conditionally inserted only for non-imported-PDF pages. The prior trace therefore did not distinguish failure to enter the editor route from a failure to build the canvas or an imported-PDF path.

### Diagnostic-only changes

1. Added a passive `NavigatorObserver` that records route push, pop, replace, and remove transitions, including route runtime type and route settings name when present.
2. Registered the observer with `MaterialApp` only when `IMAGE_LIFECYCLE_TRACE=true`; ordinary builds receive an empty observer list.
3. Added explicit `exam-editor-route` events when `ExamEditorPage` initializes, receives its first dependency/route association, and disposes. Initialization records only whether PDF import was requested, the initial imported-PDF flag, and page count.
4. Kept the existing `editor-paper-canvas` event and image-level probes unchanged. Together, the event sequence distinguishes route entry, editor lifecycle, canvas build, template-subtree insertion, template build, and actual image frame delivery.

### Interpretation of the next capture

- No `exam-editor-route init` after a Navigator push: the pushed route did not instantiate `ExamEditorPage`, or the capture ended before route construction; inspect the route transition and interaction sequence.
- `exam-editor-route init` without `editor-paper-canvas`: editor instantiated but the observed editor build did not reach either paper-canvas presentation branch; inspect route lifecycle and build state.
- `editor-paper-canvas importedPdf=true`: expected absence of `ExamPaperTemplate`; this is an imported-PDF editor path, not a template-image failure.
- `editor-paper-canvas importedPdf=false` without `exam-template-build`: investigate the conditional subtree/build path between canvas and template.
- `exam-template-build` with no fixed-artwork image mount/frame: inspect the direct Image widget/provider lifecycle.

### Constraints and validation

- Diagnostic branch only: `diagnostic/image-lifecycle-trace`.
- No production navigation, route construction, image provider, decode, layout, animation, or rendering behavior is intentionally changed.
- No dependency or lockfile changes.
- The route observer is absent from normal builds when the trace define is false.
- Run Analyze, tests, and diagnostic APK build before requesting another device capture.

**Status:** Navigator/editor-route instrumentation committed for CI validation. Root cause remains unconfirmed.


## 25. Route snapshotting isolation test — implementation (14 December 2026)

### Source-level finding

The Flutter 3.50.3 `MaterialPageRoute` constructor exposes `allowSnapshotting` and defaults it to `true`. Its route contract explicitly states that snapshot-based transitions can freeze updates occurring inside the entering/exiting route while the transition runs. The application uses the modern `material_ui` MaterialApp and MaterialPageRoute APIs on the affected home-to-exam and exam-to-editor navigation paths.

This makes snapshotting a directly testable mechanism, rather than an inference from timing alone.

### Diagnostic intervention

Created isolated branch `diagnostic/disable-route-snapshotting-test` from the current lifecycle-diagnostic baseline. The branch sets `allowSnapshotting: false` on the relevant routes while retaining the normal Material route transition implementation. The initial route is explicitly generated as a `MaterialPageRoute` (not a bare `PageRouteBuilder`) so the experiment changes snapshotting only, not the transition animation. The branch sets `allowSnapshotting: false` on:

1. The initial HomeNavigationShell route, using a PageRouteBuilder instead of MaterialApp's implicit home route.
2. The three HomeNavigationShell routes that open ExamHomePage.
3. The three ExamHomePage routes that open ExamEditorPage.

No image provider, decode, cache, widget layout, template artwork, opacity, or asset is changed. No dependency or lockfile is changed. This is a diagnostic intervention only; it is not approved as a production repair.

### Test interpretation

- If the delayed home/editor images become visible promptly on the same navigation sequence, snapshotting is strongly implicated.
- If the delay remains unchanged, snapshotting is not sufficient to explain the observed issue and must not be declared the root cause.
- The test must include both initial home display and repeated navigation into/out of ExamEditorPage. Record whether the home artwork, template background, logos, and user images change independently.

### Validation gate

- Branch: `diagnostic/disable-route-snapshotting-test`.
- Baseline commit: `3be88c77eadd464858cdba662a663ea073718d5f`.
- Diagnostic commits: app route intervention `479718dac53be525f5b364a3d82b82bd022dc6f3`; editor route intervention `cc5c80fe21e9ab92146dcbca9db7894c8cd78942`; root-route transition-preserving correction `51a6fda6012777261427ebb58f6581957c184d12`.
- CI must pass Analyze, tests, and release APK build before device testing.
- No production merge or release is authorized by this experiment.

**Status:** Snapshotting-off experiment implemented; awaiting CI and device result. Root cause remains unconfirmed until the controlled device comparison is complete.
