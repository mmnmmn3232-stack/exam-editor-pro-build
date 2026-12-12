# Batch 4 — Progress & Compatibility Audit

**Project:** Exam Editor Pro  
**Track:** Material UI unification  
**Branch:** `feature/settings-oneui8-batch-2`  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Document status:** Open — update after every review round  
**Execution status:** SafeArea correction passed CI and user-device verification; Material import migration started  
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

## 6. Round 4 — Test design and implementation boundaries

**Round status:** Completed — proposed test strategy and SafeArea disposition recorded. No production or test code changed.

### 6.1 ExamHomePage test seam

The page exposes `startCreate()`, and the widget has a `flowOnly` mode that skips the exam-list loading path. This allows focused dialog/dropdown tests without opening the database, provided the test cancels the details dialog before submitting it.

Recommended focused widget test:
1. Mount `ExamHomePage(flowOnly: true)` with a `GlobalKey<ExamHomePageState>` inside the same Material app/compatibility setup used by current tests.
2. Invoke `startCreate()` directly; do not use `autoStartCreate` for this test because its post-frame wrapper also pops the hosting route when the flow completes.
3. Select the document type and language.
4. Verify the details dialog, RTL direction, and grade/subject/period dropdowns.
5. Open and select dropdown options under a large text scale and a nonlinear test `TextScaler`.
6. Verify the dependent subject list updates when grade changes.
7. Exercise the required-field validation path.
8. Cancel the dialog before submission so the test does not invoke the singleton SQLite database.

This gives deterministic coverage of the UI surface being migrated without introducing a database mock or new dependency solely for an import migration.

**Boundary:** Successful persistence, opening an existing saved document, metadata editing against a stored document, and the complete editor navigation remain part of the manual device checklist unless an existing database test seam can be reused without expanding dependencies or changing production architecture.

### 6.2 Date-picker test design

Extend the existing test in `test/widget_test.dart` rather than duplicating the current open/switch-mode check.

Proposed assertions:
- Cancel path: returned future resolves to `null`.
- Confirm path: returned future resolves to the selected calendar date.
- Initial date before/after the allowed range is clamped to the corresponding boundary.
- Calendar selection and month navigation cannot move outside the allowed range.
- Wheel day/month/year changes cannot move outside the allowed range and the wheels return to the accepted value.
- Existing bottom-footer safe-area assertion remains.
- Add a short-viewport top-inset diagnostic using explicit top/bottom `viewPadding` and a constrained physical height.
- Run the same core opening/confirmation path under Light and Dark themes; retain explicit RTL verification.

### 6.3 SafeArea disposition and recommendation

The source-level behavior is confirmed: the current internal `SafeArea(top: true)` cannot protect the top edge while the modal route is invoked with `useSafeArea: false`.

The widget itself explicitly requests `SafeArea(top: true, bottom: true)`, and its layout comment says it sizes against safe-area constraints. Those are strong indicators that top-safe placement is intended, not edge-to-edge overlap.

**Engineering recommendation:** Treat this as a small, separately identified behavior correction: test the short-viewport case, then consider changing the modal call to `useSafeArea: true` while retaining the internal bottom SafeArea. This aligns the route with the apparent intent and leaves the footer's bottom-inset handling in place. Because it changes route geometry on constrained screens, do not make this change silently or bundle it into the import-only commit. It requires an explicit user decision after the diagnostic test confirms the visible effect.

### 6.4 Analyzer evidence boundary

The exact old-import deprecation is proven from Flutter 3.50.3 source. However, the broad file-level suppression in the date picker could also hide additional deprecated-member diagnostics.

The repository's `analysis_options.yaml` only includes `flutter_lints`; it does not add a custom deprecation rule that would explain the suppressions.

A normal CI run on the current code cannot reveal diagnostics hidden by the existing ignores. The safe sequence is:
1. Replace the deprecated Material import in the two target files in the authorized migration change.
2. Remove the corresponding suppression comments as part of that same import replacement.
3. Run Analyze immediately.
4. If Analyzer reports other deprecated API usage, inspect each diagnostic and make only the minimum in-scope correction; do not bulk-fix unrelated code.

This is preferable to creating a speculative scratch commit or changing unrelated files solely to expose diagnostics.

### 6.5 Round 4 conclusions

- A deterministic ExamHomePage dialog/dropdown test can avoid SQLite by using `flowOnly` and `startCreate()`, then cancelling before persistence.
- No database dependency or production seam should be added for this migration.
- Existing date-picker tests should be extended for result values, boundaries, wheels, and safe-area geometry.
- The SafeArea top issue is confirmed; the recommended correction is separate and awaits the user's decision.
- The import migration itself has no identified constructor incompatibility.
- No application code or tests were changed in this round.

---

## 7. Round 5 — Independent verification against Flutter 3.50.3

**Round status:** Completed — the SafeArea recommendation was checked against the exact Flutter SDK tag and the resolved `material_ui 1.13.0` implementation. No code was changed.

### 7.1 Exact Flutter 3.50.3 source

The project CI SDK version is Flutter **3.50.3**. The official Flutter source at tag `3.50.3` confirms:

- `useSafeArea` defaults to `false`.
- With `useSafeArea: false`, the route applies `MediaQuery.removePadding(removeTop: true)`.
- Flutter explicitly documents that an inner `SafeArea` then cannot protect the top edge.
- With `useSafeArea: true`, the route wraps the sheet content in `SafeArea(bottom: false)`.

Exact SDK source:
https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/bottom_sheet.dart

Relevant source lines in that tag:
- API documentation around lines 1025–1035.
- Route wrapper around lines 1164–1166.

Official API documentation:
- https://api.flutter.dev/flutter/material/showModalBottomSheet.html
- https://api.flutter.dev/flutter/material/ModalBottomSheetRoute/useSafeArea.html

### 7.2 Exact resolved package implementation

The project's locked `material_ui 1.13.0` source was also checked. It implements the same relevant route behavior:

- `useSafeArea: true` -> `SafeArea(bottom: false, child: sheet)`.
- `useSafeArea: false` -> `MediaQuery.removePadding(removeTop: true, child: sheet)`.

Package source:
https://github.com/flutter/packages/blob/7e93a19d318d6ecd3a7dfdfcf2f1c4b31af0350b/packages/material_ui/lib/src/bottom_sheet.dart

Thus the recommendation is valid for the actual package used by this app, not just for Flutter's SDK Material implementation.

### 7.3 Exact effect on this date picker

Current structure:

```dart
showModalBottomSheet<DateTime>(
  ...
  useSafeArea: false,
  builder: (_) => SafeArea(
    top: true,
    bottom: true,
    child: LayoutBuilder(...),
  ),
);
```

If only `useSafeArea` is changed to `true`, the effective insets are:

| Edge | Effective behavior |
|---|---|
| Top | Applied by the route's outer `SafeArea(bottom: false)`; inner top SafeArea sees the consumed padding and does not apply it twice |
| Left / right | Also applied by the route's outer SafeArea; inner SafeArea does not double-apply them |
| Bottom | Not applied by the route wrapper because it sets `bottom: false`; the existing inner `SafeArea(bottom: true)` continues to protect the footer |

This is the important detail: changing to `useSafeArea: true` does **not** remove bottom protection and does **not** inherently double the top padding. The outer SafeArea consumes top/left/right padding in the descendant MediaQuery; the existing inner SafeArea can still consume the bottom padding.

### 7.4 Geometry caveat — the recommendation is correct, but not behavior-neutral

The current picker calculates its height from the `LayoutBuilder` constraints:

```dart
final sheetHeight = (widget.availableHeight * 0.72)
    .clamp(320.0, 460.0)
    .clamp(0.0, widget.availableHeight)
    .toDouble();
```

With `useSafeArea: true`, the available height is reduced by the top safe inset (the bottom inset is already consumed by the inner SafeArea in both cases). On ordinary tall portrait screens, the 460-pixel cap will often keep the picker at the same height. On compact screens, the available height and therefore the sheet height can become smaller. The route also avoids left/right intrusions, which can reduce width on cutout or landscape devices.

This is expected SafeArea behavior, but it is a real layout change. It must be tested, not assumed harmless.

### 7.5 Verdict and refined recommendation

**Verdict: the technical recommendation is correct for Flutter 3.50.3 and material_ui 1.13.0, with the geometry caveat above.**

Recommended isolated correction:
- Change only `useSafeArea: false` to `useSafeArea: true`.
- Initially retain the inner `SafeArea(top: true, bottom: true)`; it will not double-apply the already-consumed top/side padding and it preserves the existing bottom protection.
- Do not alter the picker height formula or its visual design in the same change.
- Test top inset, bottom footer inset, compact height, landscape/side insets, and ensure no overflow or double spacing.
- If tests show the inner `top: true` is merely redundant, a later cleanup may set it to `top: false`, but that is not required for correctness and should not be bundled into the first fix.

**Approval boundary:** This is an engineering recommendation, not an authorization to edit. The SafeArea correction remains separate from the import-only migration and requires the user's explicit approval before implementation.

---

## 8. Round 6 — SafeArea correction approved and implemented

**Round status:** Implementation committed; CI/widget-test verification pending.

### 8.1 User decision

On 12 December 2026, the user explicitly approved the isolated top SafeArea correction.

### 8.2 Production change

In `lib/widgets/samsung_style_date_picker.dart`:

- Changed only the modal route argument from `useSafeArea: false` to `useSafeArea: true`.
- Retained the inner `SafeArea(top: true, bottom: true)`.
- Preserved the sheet-height formula, visual styling, date-selection behavior, and all other picker logic.

This makes the route honor the intended top and side safe areas. The route's outer SafeArea keeps `bottom: false`, so the existing inner SafeArea remains responsible for the footer's bottom inset.

### 8.3 Regression test added

Extended `test/widget_test.dart` with a compact-viewport regression test using a 400×360 logical viewport, a 48-pixel top inset, and a 24-pixel bottom inset. It asserts that the date-picker sheet remains within both safe boundaries and that no widget exception occurs.

The existing test for keeping the footer above the bottom safe area remains in place.

### 8.4 Scope and verification

- Changed files are limited to the date-picker implementation, its existing widget-test file, and this audit document.
- No dependency or lockfile changes.
- No height-formula adjustment.
- No Material import migration in this change.
- CI execution and review of the resulting run remain pending; this round is not closed until the test result is inspected.

### 8.5 Next actions

1. Inspect the CI run triggered by this commit, including the focused widget tests, analyzer, and build.
2. If the compact-viewport assertion exposes a layout issue, diagnose it before changing the height formula.
3. After SafeArea verification, begin the separately scoped Material import migration for the two Batch 4 files.
4. Preserve the remaining ExamHomePage, date-boundary, TextScaler, and device validation work.

---



## 9. Round 7 — Correct the compact-viewport test target

**Round status:** Test locator corrected; CI verification pending.

### 9.1 Run #1842 diagnosis

- Run #1842 failed only in the newly added compact-viewport test; Analyzer passed and APK build was skipped because the test job failed.
- The failing assertion measured a generic first `Container` ancestor of the confirm label. That finder did not identify the date picker's outer sheet and could select an internal container, so its top coordinate was not a valid measurement of the sheet boundary.
- The failure value (40 px against the expected 48 px) therefore did not establish a production SafeArea regression.

### 9.2 Test correction

- Replaced the ambiguous ancestor finder with a structural finder for the date picker's outer container, identified by its existing padding and rounded-rectangle decoration.
- Added an explicit `findsOneWidget` assertion so the test fails clearly if the intended sheet root is not uniquely located.
- Retained the 48 px top and 24 px bottom safe-boundary assertions and the no-exception check.
- No production code, height formula, dependency, or lockfile was changed in this round.

### 9.3 Baseline clarification

- The user's designated Batch 4 return point is **CI Run #1834**: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934973686
- Run #1806 is an earlier Batch 3 run and is not the Batch 4 baseline.

### 9.4 Next action

Run CI on this test-only correction. If the corrected sheet-root measurement still violates the 48 px boundary, investigate the actual layout before changing production code. Continue to defer the Material import migration until SafeArea verification passes.

---



## 10. Round 8 — Correct the simulated safe-area metrics

**Round status:** Test environment corrected; CI verification pending.

### 10.1 Run #1844 result

- Analyzer passed.
- Test failed again at the top-boundary assertion: measured outer sheet top = 40 px, expected >= 48 px.
- The structural finder did locate the outer date-picker sheet, so the prior finder-only diagnosis was insufficient.
- APK build was skipped because the test job failed.

### 10.2 Root cause in the test setup

- Flutter's `SafeArea` consumes `MediaQuery.padding`, not `MediaQuery.viewPadding` directly.
- `MediaQueryData.fromView` obtains these as two distinct values from `FlutterView.padding` and `FlutterView.viewPadding`.
- The test had overridden only `tester.view.viewPadding`; it left `tester.view.padding` at the test view's existing value. The measured 40 px therefore reflected the effective padding supplied to SafeArea, not the intended 48 px fixture.
- Flutter API references: `FlutterView.padding`, `FlutterView.viewPadding`, and `MediaQueryData.fromView`.

### 10.3 Test correction

- Set both `tester.view.viewPadding` and `tester.view.padding` to the same 48 px top / 24 px bottom fixture.
- Reset both properties in `addTearDown` to prevent test-state leakage.
- Kept the outer-sheet structural finder and the 48/24 px geometry assertions.
- No production widget, SafeArea configuration, sheet-height formula, dependency, or lockfile was changed.

### 10.4 Next action

Run CI again. If it passes, proceed to the planned device verification; do not start Material import migration until SafeArea verification is complete.

---

## 11. Round 9 — SafeArea regression test and CI verification

**Round status:** CI passed in full; user-device verification is the remaining gate before Material import migration.

### 11.1 Run #1846 result

- Workflow: Flutter CI, run #1846.
- Run URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48944414293
- Branch: `feature/settings-oneui8-batch-2`.
- Commit: `ac17d7ef88a901859384a34a78656179dccf320c` (`Record compact viewport test metrics correction`).
- Overall status: `completed`; conclusion: `success`.
- The `verify` job completed successfully.

### 11.2 Verified CI steps

All required steps completed with success:
1. Checkout.
2. Flutter SDK setup.
3. Android platform scaffold generation.
4. Android compile SDK configuration (36).
5. App display-name configuration.
6. Dependency resolution.
7. Analyze.
8. Test.
9. Build APK.
10. Upload release APK.

This confirms the corrected test fixture passed the test suite and the application still analyzes and builds successfully. The earlier #1842 and #1844 failures are resolved at the test-fixture level; no further production SafeArea change was needed.

### 11.3 APK artifact

- Artifact: `noon-release-apk`
- Artifact ID: `16603982578`
- Size: 39,122,991 bytes.
- SHA-256: `c95e69e165effe085df58b049f74292a6833de1343b797b49633e14856224df7`
- Expiry: 26 December 2026.

### 11.4 Scope and next gate

- The production SafeArea change remains limited to `useSafeArea: true`; the inner SafeArea and sheet-height formula remain unchanged.
- The test fixture now sets both `tester.view.viewPadding` and `tester.view.padding` consistently and resets both after the test.
- No dependency, lockfile, or unrelated production-file changes were made for this correction.
- **Device verification accepted by the user:** light and dark appearance, top and side clearance, footer/system-navigation clearance, calendar/wheel switching, and date selection/confirmation all passed.
- The user also confirmed that swipe-down dismissal, system Back, and the explicit Cancel action all close the modal. These are expected independent dismissal paths for a modal bottom sheet; no behavior change is required.
- SafeArea device verification is complete. The next step is the separately planned Material import migration of the two Batch 4 files.

---

## 12. Change log

| Round | Date | Work | Outcome |
|---|---|---|---|
| 1 | 12 Dec 2026 | Branch baseline, dependency resolution, source inventory, existing date tests, SafeArea risk | Completed; no code changes |
| 2 | 12 Dec 2026 | Exact material_ui 1.13.0 source, constructor/export matrix, deprecated import verification | Completed; no code changes |
| 3 | 12 Dec 2026 | Full test-directory inventory, ExamHomePage coverage check, SafeArea route implementation | Completed; no code changes |
| 4 | 12 Dec 2026 | ExamHomePage test seam, date-picker test design, SafeArea recommendation, Analyzer strategy | Completed; no code changes |
| 5 | 12 Dec 2026 | Exact Flutter 3.50.3 and material_ui 1.13.0 SafeArea route verification; geometry impact | Completed; no code changes |\n| 6 | 12 Dec 2026 | Implement approved SafeArea correction; add compact-viewport top/bottom inset regression test | Implemented; CI verification pending |

| 7 | 12 Dec 2026 | Correct compact-viewport sheet finder | CI verification pending at round close |
| 8 | 12 Dec 2026 | Set both simulated padding and viewPadding in the compact-viewport fixture | CI verification pending at round close |
| 10 | 12 Dec 2026 | Record user-device acceptance; migrate the two approved Material imports | Import migration applied; CI verification pending |
| 9 | 12 Dec 2026 | Verify corrected SafeArea test fixture in CI #1846; Analyze, tests, APK build and upload | CI successful; subsequently accepted on device |


## 13. Round 10 — User-device acceptance and Material import migration

**Round status:** Device verification accepted; import migration applied to the two approved production files. Analyzer/test/ APK CI verification is now required.

### 13.1 User-device verification of Run #1846

The user confirmed successful hands-on verification of the APK from CI Run #1846:

- Light and dark modes were visually inspected; no clipping or unsafe overlap was reported.
- Top system inset and side clearances were visually correct.
- Confirmation and cancel actions remained fully visible above the bottom system area.
- Calendar and wheel modes opened and operated.
- Selecting a date and confirming returned the expected date.
- The user confirmed that swipe-down dismissal, Android system Back, and the explicit Cancel button all close the modal. These are expected dismissal mechanisms for a modal bottom sheet; no change to their behavior is needed.

**Device gate: passed.** This acceptance applies to the SafeArea correction in Run #1846, not to the subsequent Material import migration.

### 13.2 Material import migration

After device acceptance, the import-only migration was applied to the two approved files:

- `lib/features/exams/exam_home_page.dart`: replace the deprecated Flutter Material import with `package:material_ui/material_ui.dart`; retain `package:flutter/services.dart` and all other imports.
- `lib/widgets/samsung_style_date_picker.dart`: replace the deprecated Flutter Material import with `package:material_ui/material_ui.dart`; remove the stale comment and file-level `deprecated_member_use` suppression that existed solely for the old import.
- No widget behavior, layout, theme, date logic, dependency, SDK constraint, or lockfile change is intended.

### 13.3 Verification gate

- Run Analyzer and the complete test suite, then build the APK through CI.
- Inspect the resulting diff to confirm only the two approved import changes plus this audit document are present in this migration step.
- If Analyzer reports any remaining deprecated API use, assess the exact diagnostic before changing code; do not restore broad suppressions without evidence.
- Batch 4 remains open. Do not treat CI success alone as final closure; any new APK behavior requiring device verification must be tested, and the user must explicitly approve Batch 4 closure.



### Round 10 CI result — Run #1850

- GitHub Actions Run #1850 completed successfully for commit `a468f4dc3b0913c97330c2021c413d7995c81313`.
- Workflow: [Flutter CI #1850](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48946271674).
- The Material import migration in both approved production files passed the CI workflow, including its configured verification/build stages.
- User has installed the resulting APK on the device. **Post-migration device verification is pending**; do not mark the import migration or Batch 4 as fully accepted until the user checks the affected screens.


## Owner decision addendum — temporary Batch 4 closure — 12 December 2026

- The owner explicitly stated: "الرابعة تغلق مؤقتا بهذا التشغيل" and designated GitHub Actions Run #1850 (Run ID `48946271674`, commit `a468f4dc3b0913c97330c2021c413d7995c81313`) as the temporary closure point.
- Run #1850 completed successfully. The user installed the resulting APK; the owner decision is to close Batch 4 temporarily at this run.
- This addendum supersedes the earlier "post-migration device verification is pending" status above for current tracking purposes.
- **Status: temporarily closed by owner at Run #1850.** This is not a claim of permanent closure, and it does not authorize reopening or changing Batch 4 without a new owner instruction.
- The next batch proceeds from this designated parent/baseline on the same approved branch.
