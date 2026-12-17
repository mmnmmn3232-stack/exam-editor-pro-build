# NOON Background/Resume Investigation — Unified Evidence Classification

**Date:** 2026-12-17  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `investigation/noon-background-return-scope-correction`  
**Status:** Historical evidence audit completed for the investigation documents listed below. This document classifies evidence; it does not change application code, CI configuration, diagnostic keys, or historical records.

## 1. Authoritative defect scope

The original NOON defect is the home-background image disappearing or appearing late after Android temporarily sends the app to the background and the user resumes it.

The scope has two independent dimensions:

**App location / flow:** Home (`/`), Exams (`/exams`), Tests (`/tests`), or the Home PDF-upload flow (`/upload-pdf`).

**Trigger subtype must also be recorded:**
- **PDF upload — automatic external-activity handoff:** From Home, NOON launches Android's system file picker. The picker takes foreground and NOON is temporarily backgrounded without the user manually switching apps. On file selection (or return/cancel), NOON resumes. The user reports the image problem on every such return. This is a distinct, repeatable lifecycle path and must not be described as a user-initiated app switch.
- **Home / Exams / Tests — other background/resume action:** Record the exact user action that moved NOON out of foreground and how it resumed. Do not assume these paths automatically launch an external activity.

In each case, inspect the Home background image after NOON regains foreground. The location and the mechanism that caused the lifecycle transition are separate evidence fields.

Normal in-app navigation between pages does not reproduce the original defect. Route push/pop, system Back between pages, and Predictive Back between pages are ancillary regression checks only. They cannot substitute for an Android background/resume test.

## 2. Classification rules

- **Primary — background/resume:** The record explicitly establishes loss of foreground followed by resume. Record both the app location and trigger subtype. The PDF system-file-picker handoff is a primary lifecycle path in its own right; it is automatic and app-initiated, unlike a manual app switch.
- **Ancillary — in-app navigation:** The record explicitly establishes route navigation/page return/system Back/Predictive Back while the app remained foregrounded.
- **Ambiguous:** The record mentions a route, page return, or a device observation but does not establish whether Android background/resume occurred.
- **Build-only / source-only:** CI, artifact, or code facts without a relevant user phone test.
- **Source hypothesis:** A code mechanism or source observation. It is not field evidence unless separately tested on the phone.

A CI success proves only the automated checks and artifact production recorded by that workflow. It does not prove the image behavior on the phone. A user-reported phone result is retained as such and is not upgraded into an automated measurement.

## 3. Historical documents audited

1. `docs/ROUTE-SNAPSHOTTING-RETURN-INVESTIGATION.md`
   - Main historical route/snapshotting investigation.
   - Its opening scope and much of its test matrix describe returning from `/exams`, `/tests`, or `/upload-pdf`. A route name alone does not establish the lifecycle trigger; classify each result as ambiguous unless the record confirms whether Android background/resume occurred.
   - Its later section describing Run #2023 as a return from `/exams` is superseded as a description of the original defect by the user's explicit clarification recorded on 2026-12-17: the successful #2023 phone test concerned leaving the app in Android background and returning.
2. `docs/plans/ROUTE_SNAPSHOTTING_INVESTIGATION_PROGRESS.md`
   - Records the route-scoped A/B work, source audit, and navigation tests. These entries are ancillary unless an entry independently states and records an Android background/resume test.
3. `docs/plans/ROUTE_SNAPSHOTTING_ROOT_CAUSE_INVESTIGATION_PLAN.md`
   - Contains an older report that backgrounding/resuming while staying on Home did not show the symptom, while entering and returning from app pages did.
   - Preserve that as a historical observation for the specific Home-only test as it was then described. It does not test or rule out background/resume when the app is on Exams, Tests, or PDF upload, and it must not narrow the current scope. The user's latest clarification is authoritative for the overall defect scope.
4. `docs/investigations/NOON_BACKGROUND_RETURN_SCOPE_CORRECTION.md`
   - Scope authority for this audit. It correctly separates Android background/resume from ordinary in-app navigation and states the user's prior field result for #2023.

Historical files are left unchanged. This unified record supersedes their incorrect problem-scope framing for future interpretation; it does not erase what those older tests actually did.

## 4. Run and evidence classification

| Run / evidence | What the historical record actually establishes | Classification | Permitted conclusion |
|---|---|---|---|
| #1956 / #45 | Diagnostic and CI APK comparison; no clearly recorded primary background/resume phone result in the audited notes. | Ambiguous / build-only | Build and instrumentation facts only. Do not count as a field reproduction or fix. |
| #1958 | Production-route Snapshotting change and a successful phone check are recorded, but the available handover summary does not specify the exact Android lifecycle action sufficiently. | Ambiguous | Preserve the phone acceptance as reported, but do not assign it to background/resume without a clear scenario record. |
| #1967 | Selective route-level Snapshotting settings and CI baseline; no explicit Android background/resume phone scenario established. | Build-only / ambiguous | Route configuration and CI baseline only. No lifecycle conclusion. |
| #1968–#1969 | Diagnostic-probe validation and a user check described as normal behavior; no sufficiently explicit background/resume reproduction sequence in the audited entry. | Ambiguous / build-only | Do not use as proof for or against the original defect. |
| #1971 | A/B variants A and B were compared in Home flows; B showed delay and A did not. The available record does not establish whether Android background/resume occurred, nor the app location at that moment. | **Ambiguous** | Preserve the A/B visual observation, but do not classify it as navigation-only or primary lifecycle evidence until the trigger is known. |
| #1992 | Diagnostic build/run; no device logs establishing the primary scenario. | Ambiguous / build-only | CI/diagnostic status only. |
| #1993 | Added an in-app back arrow and compared app/system back methods while returning from Exams. The documented actions are page-return methods; no Android background/resume event is recorded for this test. | Ancillary — in-app navigation (as documented) | Evidence for the documented page-return test only; do not use it as primary background/resume evidence. |
| #2002–#2004 / C–D comparison, including #2003 | C and D varied Home and Exams route Snapshotting; historical notes describe route return, but do not conclusively establish whether the app was also backgrounded and resumed during the phone test. | **Ambiguous** | Preserve the C/D result and route configuration. Do not classify it as navigation-only or background/resume evidence without the actual lifecycle sequence. |
| #2005–#2014 | ImageCache/ImageStream and route-return diagnostics; #2013 logs concern Home return after route navigation. The records describe route-return instrumentation, but do not establish background/resume for every associated phone observation. | Ambiguous / diagnostic; navigation-only where explicitly stated | Use only for the sequence actually captured. Do not generalize to Android lifecycle restoration. |
| #2021 | CI failure during the transition-builder intervention; no completed phone evidence. | Build-only | No behavioral conclusion. |
| #2023 | CI successfully built the diagnostic APK. The historical route investigation labels the phone check as `/exams → /`, but the user has explicitly clarified on 2026-12-17 that the successful #2023 field test was the original Android background → resume scenario. | **Primary — background/resume** | Count as a user-confirmed field success for the original defect. Do not use the old `/exams → /` label. The CI result remains separate from the phone result. |
| #2024 | Follow-up user confirmation that the problem remained absent after #2023. The scope correction identifies this as confirmation of the original background/resume result. | **Primary — background/resume confirmation** | Reinforces the #2023 field acceptance; not a separate independent mechanism or build unless the underlying record says otherwise. |
| #2061 | Retained the last decoded image frame; user reported improvement in the Android background → resume scenario. | **Primary — background/resume** | Relevant field evidence for this lifecycle scenario. It does not by itself prove a universal root cause. |
| #2079 | Added `gaplessPlayback: true` at the two background-image positions; user confirmed the issue disappeared on repeated background/resume testing. | **Primary — background/resume** | Relevant repeated field evidence for this tested change. Keep it distinct from #2061 and #2023. |
| #2089 | A/B test of Offstage, gaplessPlayback, and `sampleArtworkEdgeColor`; with Offstage ON, gaplessPlayback OFF, and edge-color sampling ON the issue disappeared; turning edge-color sampling OFF alone made it reappear. | **Primary — background/resume** | Relevant A/B evidence that background preparation/timing is involved in the tested setup. It does not prove edge-color extraction alone is the universal root cause. |

### Important interpretation of #2023

The older route-investigation document records #2023 as a return from `/exams`. That label is not the authoritative account of the field scenario. The user's explicit clarification on 2026-12-17 takes precedence: #2023 was tested by temporarily backgrounding NOON and returning to it, and the original symptom disappeared. Therefore #2023 is retained as primary background/resume evidence, while the historical route label is marked incorrect for that result.

## 5. What the evidence supports now

1. There is user-confirmed field evidence that the manually initiated Android background/resume symptom disappeared with #2023.
2. The PDF-upload flow is a distinct, automatic lifecycle trigger: NOON opens Android's system file picker, temporarily loses foreground, and the user reports the image problem on every return. This is not equivalent to manually switching away from NOON.
3. The #2023 result does **not** establish that the PDF-picker handoff is fixed; no such conclusion should be drawn without a field test of that exact flow.
4. #2061 and #2079 are separate field-tested mechanisms associated with improvement in the background/resume scenario actually tested; do not assume they prove the picker handoff is fixed unless it was part of those tests.
5. #2089 narrows an interaction involving background preparation and edge-color sampling in its tested configuration; it does not isolate a single universal root cause.
6. Route-focused evidence (#1971, #1993, #2003, #2013 and related source analysis) must be interpreted only according to the trigger actually documented. #1993 documents in-app navigation; #1971 and #2002–#2004 remain ambiguous.
7. Exams and Tests do not automatically launch the Android file picker; record the actual lifecycle interruption used for those flows. Do not treat all background/resume events as having the same initiating action.
8. These distinct results must not be collapsed into a claim that one mechanism explains every observed case. They are separate interventions and observations, not proof of one universal root cause.
9. The latest ordinary Back and Predictive Back checks on #2023 passed, but they are ancillary regression checks and do not redefine the primary defect.

## 6. Corrected evidence hierarchy

When future notes or handovers refer to this investigation, use this order:

1. **User-confirmed background/resume phone tests:** #2023, #2024, #2061, #2079, #2089, each with its own tested intervention and limits. Keep the PDF system-picker handoff as a separate, user-confirmed reproduction path; do not assign the #2023 fix result to it.
2. **Confirmed navigation-only phone tests:** #1993 and any other record that explicitly states the app remained foregrounded.
3. **Ambiguous historical phone tests:** #1971 and #2002–#2004 until their exact lifecycle action is established; do not force them into either category.
4. **Diagnostic logs:** #2013 and related traces; useful only for the sequence actually captured.
5. **CI/build results and source hypotheses:** keep separate from user-visible behavior and field evidence.

If a historical record does not state which lifecycle action was tested, mark it ambiguous. For every new result record (1) the app location, (2) the trigger subtype (system file picker vs user-initiated app switch/other external activity), and (3) the return action. Do not infer either dimension from route names, flags, or workflow titles.

## 7. Current decision and next step

- The primary problem scope is fixed: Android app background → resume, from any of the four app locations (Home, Exams, Tests, PDF upload).
- The #2023 field result is accepted as a successful test of the manually initiated Android background/resume scenario, based on the user's explicit clarification; its diagnostic route flags do not mean the phone test was limited to the Home location. It is not evidence that the PDF system-picker handoff is fixed.
- #2061, #2079, and #2089 remain separate relevant background/resume evidence.
- Route navigation and Predictive Back results remain ancillary.
- No new APK, random experiment, application-code change, CI change, key change, merge, or production-branch modification is required for this documentation audit.
- Future work, if any, should first reconcile any additional historical record against this classification and preserve the exact scenario and evidence type.

## 8. Governance

This document was added only to `investigation/noon-background-return-scope-correction`. It does not modify `main`, the frozen production branch, application code, or historical run records. It does not authorize transferring any investigation change into a production branch.
