# Phase 2 — Physical Device Validation Checklist

**Date:** 2026-12-19  
**Target device for first pass:** Samsung Galaxy S21 FE 5G (SM-G990U2)  
**Branch:** `feature/central-theme-system`  
**Status:** Prepared; execution requires a user-operated device session and evidence capture.

## 1. Purpose

This checklist converts the source-derived risks in `CENTRAL_THEME_SYSTEM_PHASE_2_UX_ACCESSIBILITY_AUDIT.md` into reproducible device checks. It does not authorize implementation or visual changes.

## 2. Test conditions

Run the same navigation sequence under each condition and record the exact setting used:

| Profile | Display text size | Screen zoom | Orientation | Navigation |
|---|---|---|---|---|
| A — Baseline | Current/default | Current/default | Portrait | Current setting |
| B — Large text | Maximum practical system font size | Same as A | Portrait | Same as A |
| C — Large UI | Same as B | One step larger, if available | Portrait | Same as A |
| D — Landscape | Same as A | Same as A | Landscape | Same as A |
| E — Alternate navigation | Same as A | Same as A | Portrait | Gesture / three-button alternate |

Do not enable developer options or alter display resolution. Record the exact Samsung setting labels and values; Samsung's font-size slider is not assumed to equal a specific Flutter text-scaling multiplier.

## 3. Capture sequence

For every profile, capture screenshots of the following screens/states:

1. Home screen with original bottom navigation visible.
2. Home screen after scrolling, if scrolling is available at that profile.
3. Exam list with at least one item; also capture the empty state if available.
4. New exam/test creation flow, including each dialog and its action row.
5. Exam metadata/settings page, including lower sections after scrolling.
6. Question management list, including add/delete/reorder controls.
7. Editor main screen with page controls expanded and collapsed.
8. Editor question text field with keyboard visible.
9. Editor tools screen, including a formula input and any horizontal scrolling.
10. Math-symbol picker and question-template picker.
11. Date picker in calendar mode and wheel mode.
12. App settings, including the bottom of the list.

Avoid exposing private exam content in screenshots; use a blank/test document or redact its content before sharing.

## 4. Specific measurements and observations

### Layout and text
- Any clipped, overlapped, truncated or unreachable text.
- Whether dialogs retain visible and reachable actions at large text.
- Whether scrollable content can reach its final item and bottom actions.
- Whether text remains readable without horizontal scrolling where not intended.
- Whether the keyboard obscures the active field or submit/save action.

### RTL / LTR
- Arabic application chrome remains RTL.
- English exam content remains LTR where the document language is English.
- Mixed Arabic/Latin numbers, punctuation, formulas and filenames maintain logical reading and cursor behavior.
- Back, close, next/previous and directional icons are visually and behaviorally correct.

### Insets and system UI
- Status bar does not cover app-bar content.
- Bottom navigation and bottom-sheet actions clear the gesture/navigation area.
- Keyboard appearance/disappearance does not leave blank gaps or cover controls.
- Landscape and cutout/inset conditions do not obscure critical controls.

### Touch targets
- Test every icon-only action and adjacent pair of controls.
- Record any action that requires repeated taps or is hard to hit.
- Prioritize the 7-column symbol grids and the editor page-management strip.
- Do not infer hit-region size from icon artwork; record actual interaction success and, where measurable, the logical dimensions.

### Accessibility
- If TalkBack is already familiar and can be enabled safely, inspect focus order, spoken labels, role, selected/disabled state and whether focus is visible.
- Do not change permanent accessibility settings. Restore the prior setting after the check.
- Record controls that are skipped, announced ambiguously, or difficult to activate.

## 5. Evidence record

For each observation, record:
- Profile (A–E)
- Screen and exact state
- Expected behavior
- Actual behavior
- Reproduction steps
- Screenshot filename
- Severity: blocker / major / moderate / minor
- Whether reproducible on a second attempt

A screenshot alone does not establish a touch-target or TalkBack defect; those require interaction observations.

## 6. Exit criteria for Phase 2

Phase 2 cannot be closed until:
- All presentation routes and relevant states have been inventoried.
- Source-derived candidates are classified as confirmed, not reproduced, or requiring further evidence.
- Compact/standard/large text and portrait/landscape checks have evidence.
- RTL/LTR and mixed-script behavior has been reviewed.
- Safe areas, system bars, keyboard and navigation modes have been checked.
- Effective touch targets and TalkBack/semantics have been evaluated.
- Light/dark contrast has been measured on rendered UI.
- The final report distinguishes device-verified findings from source-only observations.
- The user reviews the final Phase 2 report before Phase 3 begins.

## 7. Non-actions

Do not change source code, tests, assets, fonts, dependencies, lockfiles, workflows, theme values, navigation, PDF/print/template/A4 output, logo/watermark, storage, document contracts, seven engines, five systems, or the six protected `allowSnapshotting: false` route safeguards during this audit.


## 8. Home-screen visual reference rule

The home screen is the approved **visual reference** for the current NOON identity, but it is not the central theme manager.

- Capture the home screen as it actually appears, including the original bottom navigation and only those brand/UI elements that are genuinely visible. Do not look for or assume a watermark on the home screen.
- Use its current appearance as the baseline for comparing the app's other in-scope UI surfaces.
- Do not change the home screen's current theme or redesign it during identity alignment; the other screens are evaluated for alignment with it.
- The central theme remains the planned technical source of truth. The home screen must ultimately consume it like every other screen.
- Future approved central-theme changes must propagate to home as well as the rest of the app.
- This checklist records evidence only; it does not authorize source changes or alterations to protected document/PDF/print/template/logo/watermark regions.


## 9. Round 024 — visual capture evidence received (2026-12-19)

The following visual evidence review is recorded as a screenshot-based review, not as a complete interactive device-validation pass:

| Evidence set | File | Captures | Reviewed scope |
|---|---|---:|---|
| A-Light | `PDF_20261219_144427.pdf` | 10 | Home, exam list, document-type dialog, cancel dialog, settings, question management, editor, editor with keyboard, math-symbol picker, question-template picker |
| A-Dark | `PDF_20261219_145127.pdf` | 10 | Same ten screen categories in the dark theme |
| B-Font | `PDF_20261219_145223.pdf` | 5 | Home, exam list, cancel dialog, math-symbol picker, question-template picker |
| C-Display | `PDF_20261219_145244.pdf` | 5 | Home, exam list, cancel dialog, math-symbol picker, question-template picker |

**Review outcome (30/30 captures reported inspected):**
- Confirmed B-Font findings: home card/hero text collision and truncation (P1); cancel-confirmation dialog action row extends beyond its container / is visually displaced (P1).
- A-Light/A-Dark: no confirmed general layout failure in captured states; dark secondary-text contrast requires measurement; white editor surfaces require source ownership review; picker/list lower-content reachability requires interaction testing.
- B-Font: exam-list lower card and picker/list lower content require scroll-reachability testing; text wrapping in the question-template list is not itself a defect.
- C-Display: no confirmed layout breakdown in the five captures; lower picker/list content still requires scroll-reachability testing.

**Required follow-up recording for each interactive check:** exact Samsung font-size and screen-zoom settings (no multiplier inferred), screen/state, reproduction steps, expected/actual behavior, second-attempt reproducibility, and screenshot identifier. Separately measure contrast and effective hitboxes; screenshots cannot prove TalkBack/Semantics, focus order, touch dimensions, or scroll reachability.

**Gate:** These captures update the visual-evidence record only. They do not satisfy the full Phase 2 exit criteria in Section 6. Phase 2 remains open; Phase 3 and implementation remain unauthorized.
