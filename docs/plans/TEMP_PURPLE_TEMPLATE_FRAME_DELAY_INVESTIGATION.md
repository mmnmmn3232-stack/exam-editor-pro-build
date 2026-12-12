# Temporary Investigation — Delayed Purple Template Frame

**Project:** Exam Editor Pro  
**Track:** Batch 4 — Material UI unification  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `feature/settings-oneui8-batch-2`  
**Document status:** Open — temporary investigation; update after every round  
**Investigation status:** Planned — no diagnosis or fix has been accepted  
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

| Round | Status | Evidence / result | Decision |
|---|---|---|---|
| 1 | Pending | | |
| 2 | Pending | | |
| 3 | Pending | | |
| 4 | Pending | | |
| 5 | Pending | | |
| 6 | Pending | | |
| 7 | Pending | | |
| 8 | Pending | | |

## 5. Current decision record

- Confirmed symptom: purple frame appears after a short delay when the editor interface opens.
- Confirmed constraint: template is a static image.
- Explicit exclusion: system font scaling is not the cause and is not part of this investigation.
- Root cause: **not established**.
- Batch 4 attribution: **not established**.
- Production changes authorized: **none**.
- Investigation remains open at Round 1.
