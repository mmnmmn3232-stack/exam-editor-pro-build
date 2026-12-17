# NOON Background-Return Investigation — Scope Correction

**Status:** Authoritative scope clarification  
**Date:** 2026-12-17  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `investigation/noon-background-return-scope-correction`

## 1. Correct problem statement

The defect under investigation is **image-background disappearance or delayed restoration when the NOON app is temporarily sent to Android's background and then resumed**.

Two independent dimensions must be recorded for every reproduction:

**A. App location immediately before Android backgrounds it:**
- Home (`/`).
- Exams (`/exams`).
- Tests (`/tests`).
- Home PDF-upload flow (`/upload-pdf`).

**B. Lifecycle trigger:**
- Temporarily leave NOON using Android Home or switch to another app.
- NOON remains in Android's background.
- Return to NOON, for example from Android Recents.
- Observe whether the Home background image is immediately visible, disappears, or appears late.

The defect may be reproduced from any of the four listed app locations when the Android background → resume event occurs. The location is not itself the trigger. Normal in-app navigation between these locations does not reproduce the reported defect.

## 2. Explicitly out of scope

**Normal in-app page navigation is not the reported defect and must not be described as its reproduction scenario.** The app location at the moment Android backgrounds it may be Home, Exams, Tests, or the PDF-upload flow; do not narrow the scope to Home alone.

The following are separate navigation behaviors, not the original bug:
- Moving between the NOON home page and in-app lists/pages.
- Ordinary route push/pop transitions.
- Android Predictive Back gesture between app pages.

The user has repeatedly clarified that the original issue does not occur during normal in-app navigation. Any earlier investigation note, hypothesis, test label, or conclusion that presents normal page navigation as the problem scenario is a scope misunderstanding. Do not carry that framing forward.

Navigation tests may be recorded as ancillary regression checks only. They must not be used as substitutes for the Android app-background/resume test.

## 3. Field evidence and its correct interpretation

### APK #2023

Workflow: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49622645134

The user previously reported that the original background-return problem disappeared after installing APK #2023, specifically in the scenario of leaving NOON temporarily in Android's background and returning to it.

In the latest follow-up, the user additionally confirmed that:
- ordinary in-app back navigation showed no issue;
- Predictive Back showed no issue.

Those two latest observations are ancillary navigation checks. They do **not** redefine the original defect or constitute the primary evidence for its fix.

### Other related evidence

Keep these as distinct investigation threads, and describe each only within the scenario it actually tested:
- **#2061:** retention of the last decoded image frame; user-reported improvement on leaving the app in Android background and resuming.
- **#2079:** `gaplessPlayback: true` at the two background-image positions; user-confirmed improvement on repeated testing.
- **#2089:** A/B evidence involving Offstage, gaplessPlayback, and `sampleArtworkEdgeColor`. This is evidence about background preparation/timing in the tested setup; it does not prove that edge-color extraction alone is the root cause.

Do not collapse these separate mechanisms into one proven universal root cause.

## 4. Rules for all future investigation notes and handovers

1. State the lifecycle trigger explicitly as **Android app background → resume**.
2. Record the app location at the moment it was backgrounded: Home, Exams, Tests, or PDF upload.
3. Record how NOON was backgrounded and how it was resumed (for example, Android Home/app switch and Android Recents).
4. Keep in-app navigation and Predictive Back in a separate section labelled ancillary/regression checks.
4. Never report a normal navigation transition as a reproduction of the original defect unless the user reports a new, separate defect there.
5. Separate user-observed phone results from CI/build success and from source-code hypotheses.
6. Do not request repeated navigation tests when the unresolved question concerns Android background/resume.
7. Do not change diagnostic keys or application code merely to reconcile contradictory descriptions. First correct the scope and evidence labels.

## 5. Correction policy for historical records

This document does not rewrite or erase historical runs, commits, or test results. It supersedes incorrect **problem-scope descriptions** in earlier notes.

When reusing an older result:
- preserve the actual action that was tested;
- correct any inaccurate label that calls normal navigation the original bug;
- mark a result as ambiguous if its test scenario cannot be established from the available evidence;
- do not infer a background/resume result from a navigation-only test.

## 6. Current conclusion

The investigation concerns restoration of the NOON home background image after Android backgrounds the app and the user resumes it. This can be tested while the app is on Home, Exams, Tests, or the PDF-upload flow; ordinary in-app navigation alone is not the defect.

APK #2023 has a prior user-confirmed successful field result for the original background/resume scenario. The latest ordinary-back and Predictive-Back checks also passed, but they are secondary checks. No application setting or code change was made during those latest checks.

**This scope definition is the reference for subsequent investigation and handover work.**
