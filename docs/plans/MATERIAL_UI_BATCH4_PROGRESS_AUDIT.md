# Batch 4 — Progress & Compatibility Audit

**Project:** Exam Editor Pro  
**Track:** Material UI unification  
**Branch:** `feature/settings-oneui8-batch-2`  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Document status:** Open — update after every review round  
**Execution status:** Review only; no application-code changes authorized by this round  
**Start date:** 12 December 2026

---

## 1. Approved scope

Batch 4 is limited to these two production files:

1. `lib/features/exams/exam_home_page.dart`
2. `lib/widgets/samsung_style_date_picker.dart`

The approved work sequence is:

1. Verify the resolved SDK/package baseline and inspect Material API compatibility.
2. Identify the exact analyzer diagnostics currently suppressed by `deprecated_member_use`.
3. Review the date picker's top/bottom SafeArea behavior as a separate issue; do not silently alter it during import migration.
4. Migrate only the two approved files after compatibility review.
5. Extend existing tests and add focused ExamHomePage coverage only after confirming no equivalent test exists.
6. Run Analyze, all tests, APK build, diff review, and user-device verification.
7. Close Batch 4 only after the user explicitly approves closure.

### Scope exclusions

- No redesign or behavioral changes.
- No edits to `pubspec.yaml`, `pubspec.lock`, SDK constraints, or dependencies.
- No unrelated changes to template rendering, emblems, painting, PDF, printing, or other editor files.
- No removal of `MaterialUiCompatibilityBridge` as part of this batch.
- No execution of `dart fix --apply` across the repository.

---

## 2. Round 1 — Baseline and initial compatibility inventory

**Round status:** Completed — baseline facts and initial constructor compatibility were recorded; remaining API and analyzer checks continue in the next round.

### 2.1 Repository files inspected

The following files were read from the approved branch:

- `lib/features/exams/exam_home_page.dart`
- `lib/widgets/samsung_style_date_picker.dart`
- `pubspec.yaml`
- `pubspec.lock`
- `test/widget_test.dart`
- `docs/architecture/MATERIAL_UI_MIGRATION_BATCH_PLAN.md`
- `docs/architecture/MATERIAL_UI_TARGET_ARCHITECTURE.md`
- `docs/architecture/MATERIAL_UI_UNIFICATION_TRACKER.md`

### 2.2 Dependency and SDK baseline

- CI Flutter version recorded for this migration track: **3.50.3**.
- `pubspec.yaml` declares `material_ui: ^1.11.1`.
- The committed `pubspec.lock` resolves the package to **material_ui 1.13.0**.
- The lockfile SDK constraints are Dart `>=3.14.0 <4.0.0` and Flutter `>=3.47.0`.
- No dependency or lockfile change is proposed. All compatibility checks must target the resolved 1.13.0 package, not merely the lower bound in pubspec.

### 2.3 ExamHomePage initial inventory

File: `lib/features/exams/exam_home_page.dart`  
Observed import state:

```dart
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
```

The file uses Material APIs across dialogs, navigation, page scaffolding, buttons, text inputs, dropdown form fields, icons, surfaces, and theme/color access. It also uses `flutter/services.dart`, which is a separate services import and is not part of the Material import replacement.

Important finding:
- All observed `DropdownButtonFormField<String>` constructions use `initialValue`, not the deprecated `value` parameter.
- RTL is explicitly applied to multiple dialogs and content rows. Preserve those local direction settings.
- The existing file-level/line-level deprecation suppression must not be removed until the exact analyzer diagnostic(s) are identified.

### 2.4 SamsungStyleDatePicker initial inventory

File: `lib/widgets/samsung_style_date_picker.dart`  
Observed import state:

```dart
// The current Flutter SDK deprecates this import; retain it until the replacement
// package is available in the project's supported SDK range.
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
```

The file is a custom date picker, not Flutter's stock date picker. It uses:
- `showModalBottomSheet<DateTime>`
- `SafeArea` with `top: true` and `bottom: true`
- `LayoutBuilder`, `Material`, `InkWell`, `IconButton`, `TextButton`
- `FixedExtentScrollController` and `ListWheelScrollView`
- Explicit RTL and theme brightness handling
- Date clamping and allowed-range checks based on `firstDate` and `lastDate`

The broad file-level deprecation suppression is not yet justified by evidence. The exact warnings must be captured from Analyzer before deciding whether to remove or narrow it.

### 2.5 Existing date-picker tests

The current `test/widget_test.dart` contains two relevant tests:

1. `date picker calendar and wheel modes keep actions above system safe area`
   - Opens the picker.
   - Checks the confirmation and cancel actions.
   - Checks the bottom placement of the confirmation action.
   - Switches from calendar mode to wheel mode.
   - Does **not** yet verify selected-date return, cancellation result, range boundaries, top safe-area geometry, or Light/Dark and RTL variants.

2. `new settings page opens the legacy Samsung date picker through the compatibility bridge`
   - Opens the picker from sheet settings.
   - Checks confirmation/cancel actions and absence of a widget exception.

Therefore, date-picker coverage exists and should be extended rather than duplicated.

The current test inventory has not yet established whether a dedicated `ExamHomePage` test exists elsewhere. That repository-wide test audit remains open.

### 2.6 Initial SafeArea risk

The picker calls `showModalBottomSheet` with `useSafeArea: false`, then places an internal `SafeArea(top: true, bottom: true)` in the builder.

Flutter's documented behavior for `useSafeArea: false` removes top padding from the sheet's `MediaQuery`. Consequently, the inner `SafeArea(top: true)` may not protect the top system inset as intended.

**Decision:** This remains a separately tracked behavior question. Do not change `useSafeArea` or the widget tree as part of import migration without a focused test and an explicit decision.

### 2.7 Official package migration guidance

The official `material_ui` package documentation identifies it as Flutter's standalone Material library and specifies the import migration from:

`package:flutter/material.dart`

to:

`package:material_ui/material_ui.dart`

It also documents `MaterialUiCompatibilityBridge` for subtrees that still depend on legacy Flutter Material types.

References:
- https://pub.dev/packages/material_ui
- https://pub.dev/documentation/material_ui/latest/material_ui/
- https://pub.dev/packages/material_ui/versions

The package documentation confirms the general migration route. It does **not**, by itself, prove that every constructor argument used in these two files is compatible with the exact resolved version and CI SDK. That detailed check remains for Round 2.

### 2.8 Round 1 conclusions

- The resolved package baseline is material_ui 1.13.0; the pubspec lower bound remains ^1.11.1 and must not be changed in this batch.
- The two approved files are the only production targets.
- No immediate source-level reason has been found to change business logic or widget structure as part of the import migration.
- The dropdown form fields already use `initialValue`.
- Date-picker tests exist and need targeted expansion.
- The SafeArea top-inset behavior needs a focused test and separate disposition.
- The deprecation suppressions cannot yet be removed or narrowed; analyzer evidence is required.
- No application code, tests, dependency files, or existing architecture documents were modified in Round 1.

---

## 3. Open items for Round 2

1. Build a constructor/parameter compatibility matrix for every Material API used by both files against resolved `material_ui 1.13.0`.
2. Verify the actual Flutter 3.50.3 and package API signatures for `showDialog`, `showModalBottomSheet`, `DropdownButtonFormField`, buttons, navigation, and input widgets.
3. Obtain exact analyzer diagnostics behind both deprecation suppressions; do not infer them from the comments.
4. Complete the test-file inventory for any existing `ExamHomePage` coverage.
5. Keep the SafeArea investigation separate from the import-only migration.

**Round 2 entry condition:** Continue source/API inspection only. No production or test edits until the remaining test inventory and analyzer evidence are recorded and reviewed.

---


## 4. Round 2 — Constructor/API compatibility and deprecation source

**Round status:** Completed — no blocking constructor mismatch found in the inspected API surface. Analyzer execution and full test inventory remain open.

### 4.1 Exact package source verified

The official `flutter/packages` source at commit `7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b` declares package version **1.13.0** in `packages/material_ui/pubspec.yaml`. This is the same version resolved in the project's committed lockfile.

Official source references:
- Package manifest: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/pubspec.yaml
- Public library exports: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/material_ui.dart
- Dropdown API: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/src/dropdown.dart
- Modal bottom sheet API: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/src/bottom_sheet.dart
- Dialog API: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/src/dialog.dart
- FilledButton API: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b/packages/material_ui/lib/src/filled_button.dart
- Version changelog: https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/CHANGELOG.md

### 4.2 Compatibility matrix

| Current usage | Verified package API/export | Result |
|---|---|---|
| `showDialog<T>` with `context`, `builder`, `barrierDismissible` | Exported from `src/dialog.dart`; these parameters exist | Compatible |
| `showModalBottomSheet<DateTime>` with `context`, `builder`, `isScrollControlled`, `useSafeArea`, `backgroundColor`, `barrierColor` | Exported from `src/bottom_sheet.dart`; all used parameters exist | Compatible |
| `DropdownButtonFormField<String>` with `initialValue`, `items`, `isExpanded`, `alignment`, `menuMaxHeight`, `decoration`, `onChanged` | Exported from `src/dropdown.dart`; all used parameters exist | Compatible |
| `FilledButton` and `FilledButton.tonal` | Both constructors are present in `src/filled_button.dart` | Compatible |
| `OutlinedButton`, `TextButton`, `IconButton`, `AppBar`, `Scaffold`, `AlertDialog`, `Dialog`, `Material`, `InkWell`, `Theme`, `ColorScheme`, `Colors`, `Icons` | Corresponding libraries are exported by `material_ui.dart` | Compatible at export/API-presence level |
| `Directionality`, `LayoutBuilder`, `SafeArea`, `Navigator`, `MaterialPageRoute`, `FixedExtentScrollController`, `ListWheelScrollView`, `GridView` and other framework widgets | `material_ui.dart` re-exports `package:flutter/widgets.dart` | Compatible at export/API-presence level |
| `SystemUiOverlayStyle` | Remains supplied by `package:flutter/services.dart` | Preserve the services import |

This matrix verifies the relevant API names and constructor parameters against the exact package source version. It is a source-level compatibility result, not a substitute for running the project's analyzer and tests after the import migration.

### 4.3 Dropdown-specific result

- The project uses `initialValue`, which is supported by the 1.13.0 constructor.
- The package source still exposes `value` only as a deprecated compatibility parameter; no migration to it is needed.
- The 1.13.0 changelog explicitly fixes clipping of selected dropdown text when `isDense` is used with taller fonts or nonlinear text scaling.
- This reinforces the approved requirement to test the actual page dropdowns under enlarged and nonlinear `TextScaler` settings. It does not justify changing their layout or styling preemptively.

### 4.4 Bottom-sheet API result

- The package's `showModalBottomSheet` signature includes every named argument currently used by the custom picker.
- Its default remains `useSafeArea: false`; the file explicitly passes that value.
- API compatibility is therefore not the issue in the SafeArea concern. The remaining question is whether the current top inset behavior meets the intended visual/interaction contract. Keep that as a separate behavior test and decision.

### 4.5 Deprecation suppression — root cause identified

Flutter 3.50.3 source marks the entire `package:flutter/material.dart` library with `@Deprecated`, with the message:

`Use package:material_ui/material_ui.dart instead.`

The exact source is:
https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/material.dart

The separate `package:flutter/services.dart` library is not marked deprecated in its corresponding Flutter 3.50.3 source:
https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/services.dart

Therefore:
- The known reason for the `deprecated_member_use` suppression in both target files is the deprecated Material library import.
- After replacing that import, the suppression should be removed from the relevant line/file.
- Final removal remains conditional on Analyzer confirming that no other deprecated members are being suppressed in those files.
- The date-picker comment claiming the replacement package is not yet available in the supported SDK range is stale: the project already resolves `material_ui 1.13.0`, whose manifest requires Flutter `>=3.47.0`.

### 4.6 Round 2 conclusions

- No blocking constructor/API mismatch was found in the inspected Material APIs used by the two files.
- The exact deprecation source is the old Flutter Material library import, not the services import.
- The project's existing `initialValue` usage is already correct.
- Enlarged/nonlinear text testing remains mandatory because 1.13.0 includes a targeted dropdown clipping fix.
- SafeArea remains a separate behavior issue; API compatibility alone does not settle it.
- Analyzer has not yet been run against a migrated copy, and no code was changed in this round.

---

## 5. Round 3 — Test inventory and SafeArea implementation

**Round status:** Completed — the repository test inventory and the top-inset behavior are now established. No application or test files were changed.

### 5.1 Complete test-directory inventory

The repository root has no `integration_test/` directory. The `test/` directory contains 14 root-level Dart test files and one nested model test:

- `test/app_storage_test.dart`
- `test/bilingual_exam_test.dart`
- `test/dark_mode_icon_visibility_diagnostic_test.dart`
- `test/exam_document_test.dart`
- `test/exam_grade_grid_test.dart`
- `test/exam_loading_transition_diagnostic_test.dart`
- `test/exam_tools_page_test.dart`
- `test/math_symbol_picker_test.dart`
- `test/noon_home_page_test.dart`
- `test/question_layout_test.dart`
- `test/question_side_panels_test.dart`
- `test/question_template_picker_test.dart`
- `test/settings_navigation_test.dart`
- `test/widget_test.dart`
- `test/models/exam_document_test.dart`

A content scan of all 15 files found:
- No direct `ExamHomePage` reference or dedicated page test.
- No `TextScaler` / `textScaler` test for the exam page dropdowns.
- The two known Samsung date-picker tests are both in `test/widget_test.dart`.

**Conclusion:** Batch 4 should add focused `ExamHomePage` widget coverage. For the date picker, extend the existing test(s) in `widget_test.dart`; do not create a duplicate test that merely opens the same picker.

### 5.2 Exact date-picker test coverage found

Existing test A:
`date picker calendar and wheel modes keep actions above system safe area`

Currently verifies:
- Picker opens.
- Confirm and cancel actions exist.
- Confirm action bottom is at or above the asserted safe-area boundary.
- Tapping the month/year heading switches to wheel mode.
- No widget exception occurs.

Existing test B:
`new settings page opens the legacy Samsung date picker through the compatibility bridge`

Currently verifies:
- The picker opens from the exam sheet settings page.
- Confirm and cancel actions are visible.
- No widget exception occurs.

Still missing:
- Cancel returns `null`.
- Confirm returns the selected `DateTime`.
- Initial dates outside the permitted interval are clamped.
- Calendar day selection cannot exceed `firstDate` / `lastDate`.
- Month navigation and wheel day/month/year selection respect boundaries.
- Top inset behavior under a constrained/short viewport.
- Explicit Light/Dark and RTL coverage for the picker.

### 5.3 SafeArea behavior confirmed from the exact package source

The exact `material_ui 1.13.0` source documents and implements the following behavior:

- When `useSafeArea == false`, the modal route applies `MediaQuery.removePadding(removeTop: true)`.
- The source explicitly states that a `SafeArea` inside the bottom sheet then has no effect at the top edge.
- The implementation branch is:
  - `useSafeArea == true`: wraps the sheet in `SafeArea(bottom: false)`.
  - `useSafeArea == false`: wraps the sheet in `MediaQuery.removePadding(... removeTop: true ...)`.

Exact source:
https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/src/bottom_sheet.dart

Applied to the current picker:
- `useSafeArea: false` means its inner `SafeArea(top: true)` is ineffective.
- The bottom inset is not removed by that top-only `removePadding`, so the inner `SafeArea(bottom: true)` can still protect the footer.
- The existing 400×800 test does not prove top-edge protection: the sheet's capped height leaves substantial space above it.
- A constrained-height test is needed to determine whether the sheet can approach or overlap the top system inset under small available-height conditions.

**Disposition:** Confirmed implementation mismatch between the apparent intent (`top: true`) and actual behavior. It is not yet decided whether the intended product behavior is to avoid the top inset or deliberately allow edge-to-edge presentation. Do not change `useSafeArea` as part of the import migration. Record a focused test and present the behavior choice separately before any corrective edit.

### 5.4 Round 3 conclusions

- Test inventory is complete for the repository's `test/` tree; no integration-test tree exists at the repository root.
- No dedicated `ExamHomePage` test currently exists in the inspected test tree.
- Existing date-picker tests should be extended, not duplicated.
- Top SafeArea ineffectiveness is confirmed by the package implementation and documentation, not merely inferred from widget layout.
- Bottom SafeArea behavior remains active and should be protected by the existing footer test.
- No production code, tests, dependency files, or architecture documents other than this progress audit were changed in this round.

---

## 6. Open items for Round 4

1. Define the smallest reliable widget-test design for the short-viewport top inset and existing bottom inset.
2. Decide the product expectation to present for SafeArea: top-safe placement versus current edge-to-edge route behavior. Keep the choice separate from import migration.
3. Design the `ExamHomePage` widget tests around the actual create/edit/navigation flows, including enlarged and nonlinear `TextScaler`.
4. Determine how to obtain unsuppressed Analyzer diagnostics without committing an unapproved production-code change. The known deprecated import cause is established, but any additional suppressed diagnostics are not yet ruled out.
5. After these items are documented, present the final migration/test implementation sequence for execution.

**Round 4 entry condition:** Test design and evidence collection only; no production-code migration yet.

---

## 7. Change log

| Round | Date | Work | Outcome |
|---|---|---|---|
| 1 | 12 Dec 2026 | Branch baseline, dependency resolution, source inventory, existing date tests, SafeArea risk | Completed; no code changes |
| 2 | 12 Dec 2026 | Exact material_ui 1.13.0 source, constructor/export matrix, deprecated import verification | Completed; no code changes |
| 3 | 12 Dec 2026 | Full test-directory inventory, ExamHomePage coverage check, SafeArea route implementation | Completed; no code changes |
