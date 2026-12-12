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

**Round status:** Completed — baseline facts recorded; constructor-level verification continues in the next round.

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

**Round 2 entry condition:** Continue source/API inspection only. No production or test edits until the compatibility findings and analyzer evidence are recorded and reviewed.

---

## 4. Change log

| Round | Date | Work | Outcome |
|---|---|---|---|
| 1 | 12 Dec 2026 | Branch baseline, dependency resolution, source inventory, existing date tests, SafeArea risk | Completed; no code changes |
