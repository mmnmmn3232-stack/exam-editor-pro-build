# NOON Background/Resume Investigation — Unified Evidence Classification

**Date:** 2026-12-17  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `investigation/noon-background-return-scope-correction`  
**Status:** Historical evidence audit completed for the investigation documents listed below. This document classifies evidence; it does not change application code, CI configuration, diagnostic keys, or historical records.

## 1. Authoritative defect scope

The original NOON defect is limited to the home-background image disappearing or appearing late when Android temporarily sends the app to the background and the user returns to it.

Primary scenario:
1. Leave NOON temporarily using Android Home or switch to another app.
2. NOON remains in the Android task background.
3. Return to NOON, for example from Android Recents.
4. Observe whether the home background image is immediately visible, disappears, or is restored late.

Normal in-app page navigation is not the original defect. The user explicitly clarified that no problem occurs during ordinary navigation between app pages. Route push/pop, system Back between pages, and Predictive Back between pages are ancillary regression checks only. They cannot be used as reproductions or evidence of fixing the background/resume defect.

## 2. Classification rules

- **Primary — background/resume:** The actual user/device scenario is Android app background → resume.
- **Ancillary — in-app navigation:** The actual test is route navigation, page return, system Back, or Predictive Back while remaining in the app.
- **Ambiguous / build-only:** The record does not establish the phone scenario, or it records CI/source/build facts without a relevant user test.
- **Source hypothesis:** A code mechanism or source observation. It is not field evidence unless separately tested on the phone.

A CI success proves only the automated checks and artifact production recorded by that workflow. It does not prove the image behavior on the phone. A user-reported phone result is retained as such and is not upgraded into an automated measurement.

## 3. Historical documents audited

1. `docs/ROUTE-SNAPSHOTTING-RETURN-INVESTIGATION.md`
   - Main historical route/snapshotting investigation.
   - Its opening scope and much of its test matrix describe returning from `/exams`, `/tests`, or `/upload-pdf`. Those are in-app navigation scenarios, not the original defect.
   - Its later section describing Run #2023 as a return from `/exams` is superseded as a description of the original defect by the user's explicit clarification recorded on 2026-12-17: the successful #2023 phone test concerned leaving the app in Android background and returning.
2. `docs/plans/ROUTE_SNAPSHOTTING_INVESTIGATION_PROGRESS.md`
   - Records the route-scoped A/B work, source audit, and navigation tests. These entries are ancillary unless an entry independently states and records an Android background/resume test.
3. `docs/plans/ROUTE_SNAPSHOTTING_ROOT_CAUSE_INVESTIGATION_PLAN.md`
   - Contains a reproduction refinement that explicitly says backgrounding/resuming while staying on Home did not show the symptom, while entering and returning from app pages did.
   - That conclusion describes the test performed at that time, but it conflicts with the now-authoritative user clarification about the original defect. It must not be carried forward as a definition of the defect or used to rule out background/resume.
4. `docs/investigations/NOON_BACKGROUND_RETURN_SCOPE_CORRECTION.md`
   - Scope authority for this audit. It correctly separates Android background/resume from ordinary in-app navigation and states the user's prior field result for #2023.

Historical files are left unchanged. This unified record supersedes their incorrect problem-scope framing for future interpretation; it does not erase what those older tests actually did.

## 4. Run and evidence classification

| Run / evidence | What the historical record actually establishes | Classification | Permitted conclusion |
|---|---|---|---|
| #1956 / #45 | Diagnostic and CI APK comparison; no clearly recorded primary background/resume phone result in the audited notes. | Ambiguous / build-only | Build and instrumentation facts only. Do not count as a field reproduction or fix. |
| #1958 | Production-route Snapshotting change and a successful phone check are recorded, but the available handover summary does not specify the exact Android lifecycle action sufficiently. | Ambiguous | Preserve the phone acceptance as reported, but do not assign it to background/resume without a clear scenario record. |
| #1967 | Selective route-level Snapshotting settings and CI baseline; associated notes concern routes and page transitions. | Ancillary / build-only | Route configuration and CI baseline only. Not primary background/resume evidence. |
| #1968–#1969 | Diagnostic-probe validation and a user check described as normal behavior; no sufficiently explicit background/resume reproduction sequence in the audited entry. | Ambiguous / build-only | Do not use as proof for or against the original defect. |
| #1971 | A/B variants A and B were compared while entering/returning from Home flows; B showed delay and A did not. | Ancillary — in-app navigation | A valid visual A/B observation for those navigation scenarios only. Not evidence of the original background/resume defect. |
| #1992 | Diagnostic build/run; no device logs establishing the primary scenario. | Ambiguous / build-only | CI/diagnostic status only. |
| #1993 | Added an in-app back arrow and compared app/system back methods while returning from Exams. | Ancillary — in-app navigation | Not a reproduction of the original defect. |
| #2002–#2004 / C–D comparison, including #2003 | C and D varied Home and Exams route Snapshotting; the user reported the symptom in C and not in D while returning between app pages. | Ancillary — in-app navigation | Evidence about those route configurations in that navigation test only. Do not infer background/resume causality. |
| #2005–#2014 | ImageCache/ImageStream and route-return diagnostics; #2013 logs concern Home return after route navigation. | Ancillary — in-app navigation / diagnostic | Useful technical observations for the tested route-return sequence, but not direct evidence of Android app background/resume. |
| #2021 | CI failure during the transition-builder intervention; no completed phone evidence. | Build-only | No behavioral conclusion. |
| #2023 | CI successfully built the diagnostic APK. The historical route investigation labels the phone check as `/exams → /`, but the user has explicitly clarified on 2026-12-17 that the successful #2023 field test was the original Android background → resume scenario. | **Primary — background/resume** | Count as a user-confirmed field success for the original defect. Do not use the old `/exams → /` label. The CI result remains separate from the phone result. |
| #2024 | Follow-up user confirmation that the problem remained absent after #2023. The scope correction identifies this as confirmation of the original background/resume result. | **Primary — background/resume confirmation** | Reinforces the #2023 field acceptance; not a separate independent mechanism or build unless the underlying record says otherwise. |
| #2061 | Retained the last decoded image frame; user reported improvement in the Android background → resume scenario. | **Primary — background/resume** | Relevant field evidence for this lifecycle scenario. It does not by itself prove a universal root cause. |
| #2079 | Added `gaplessPlayback: true` at the two background-image positions; user confirmed the issue disappeared on repeated background/resume testing. | **Primary — background/resume** | Relevant repeated field evidence for this tested change. Keep it distinct from #2061 and #2023. |
| #2089 | A/B test of Offstage, gaplessPlayback, and `sampleArtworkEdgeColor`; with Offstage ON, gaplessPlayback OFF, and edge-color sampling ON the issue disappeared; turning edge-color sampling OFF alone made it reappear. | **Primary — background/resume** | Relevant A/B evidence that background preparation/timing is involved in the tested setup. It does not prove edge-color extraction alone is the universal root cause. |

### Important interpretation of #2023

The older route-investigation document records #2023 as a return from `/exams`. That label is not the authoritative account of the field scenario. The user's explicit clarification on 2026-12-17 takes precedence: #2023 was tested by temporarily backgrounding NOON and returning to it, and the original symptom disappeared. Therefore #2023 is retained as primary background/resume evidence, while the historical route label is marked incorrect for that result.

## 5. What the evidence supports now

1. There is user-confirmed field evidence that the original background/resume symptom disappeared with #2023.
2. #2061 and #2079 are separate field-tested mechanisms associated with improvement in the same background/resume scenario.
3. #2089 narrows an interaction involving background preparation and edge-color sampling in its tested configuration; it does not isolate a single universal root cause.
4. The route-focused evidence (#1971, #1993, #2003, #2013 and related source analysis) remains valid only for the in-app navigation scenarios it actually tested.
5. These distinct results must not be collapsed into a claim that one mechanism explains every observed case. They are separate interventions and observations, not proof of one universal root cause.
6. The latest ordinary Back and Predictive Back checks on #2023 passed, but they are ancillary regression checks and do not redefine the primary defect.

## 6. Corrected evidence hierarchy

When future notes or handovers refer to this investigation, use this order:

1. **User-confirmed background/resume phone tests:** #2023, #2024, #2061, #2079, #2089, each with its own tested intervention and limits.
2. **Navigation-only phone tests:** #1971, #1993, #2003 and related route-return observations; retain them as ancillary evidence.
3. **Diagnostic logs:** #2013 and related route-return traces; useful only for the sequence actually captured.
4. **CI/build results:** record workflow success, commit, and artifact separately; never treat them as user-visible behavior.
5. **Source-level hypotheses:** retain as explanations to be evaluated, not as observed causes.

If a historical record does not state which lifecycle action was tested, mark it ambiguous. Do not retroactively infer background/resume from a route-navigation result or infer route navigation from a background/resume result.

## 7. Current decision and next step

- The primary problem scope is fixed: Android app background → resume.
- The #2023 field result is accepted as a successful test of that original scenario, based on the user's explicit clarification.
- #2061, #2079, and #2089 remain separate relevant background/resume evidence.
- Route navigation and Predictive Back results remain ancillary.
- No new APK, random experiment, application-code change, CI change, key change, merge, or production-branch modification is required for this documentation audit.
- Future work, if any, should first reconcile any additional historical record against this classification and preserve the exact scenario and evidence type.

## 8. Governance

This document was added only to `investigation/noon-background-return-scope-correction`. It does not modify `main`, the frozen production branch, application code, or historical run records. It does not authorize transferring any investigation change into a production branch.
