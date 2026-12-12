# TEMPORARY INVESTIGATION — Dark-mode editor icon visibility after Material UI Batch 3

- **Project:** Exam Editor Pro
- **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`
- **Working branch:** `feature/settings-oneui8-batch-2`
- **Flutter CI version:** `3.50.3`
- **Status:** Open — diagnostic only; Rounds 1–6 formally closed; Round 7 in progress
- **Document type:** Temporary, round-by-round investigation record
- **Last updated:** 2026-12-12

> This document tracks the investigation only. It does not authorize code, dependency, UI, or architecture changes. Update this file after every completed investigation round. Do not start Material UI Batch 4 or Batch 5 before Batch 3 is closed and the user explicitly approves.

## 1. Problem statement

After Material UI Batch 3, the following controls became visually invisible in the dark theme while their hit areas/actions remained responsive:

1. Font-size decrement button (`Icons.remove`).
2. Font-size increment button (`Icons.add`).
3. Question-template/list button (`Icons.playlist_add`).

The user supplied a direct same-device comparison:
- **Dark theme:** the three icons are not visible.
- **Light theme:** all three icons are visible.
- The question-editor surface remains white in both themes.

Keep this new regression separate from the pre-existing low-contrast appearance of the grade value and font-size label. That older issue dates from the editor's initial creation on 2026-11-18, remains in dark theme, and is not present in light theme. The disabled image-insertion control's faded appearance is intentional and out of scope.

## 2. Authoritative comparison points

### Baseline before Batch 3

- **Run:** #1787
- **Run URL:** https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48861796095
- **Commit:** `1a4e671d931cf55b469a1a49f32791853cc8da93`

### Batch 3 current result

- **Run:** #1806
- **Run URL:** https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48878909741
- **Commit:** `6fb6b668f99eac904781b07cacef2045f3fb4d03`
- **CI:** succeeded on the second attempt.

### Batch 3 migration start marker

- **Commit:** `7667ab39255ef04a17bb9f636c7e575b12ca0e86`
- Commit message: `Record loading fix and start Batch 3`

The baseline-to-start comparison and start-to-current comparison are kept separate so pre-Batch-3 documentation/authorization commits are not misattributed to the migration itself.

## 3. Investigation rules

1. Use only `mmnmmn3232-stack/exam-editor-pro-build`; never use the historical `Xhdkxnnd/exam-editor-pro` repository.
2. Use Flutter 3.50.3 source and documentation, and the exact resolved package source/version.
3. Distinguish verified facts, user-provided runtime observations, hypotheses, and unresolved items.
4. Do not claim a file, source, runtime, APK, or test was inspected unless it was actually inspected.
5. CI success is not proof of correct device rendering.
6. Do not modify application code, dependencies, UI, or architecture during this investigation.
7. Do not create implementation commits, run implementation builds, or execute changing operations without explicit user approval.
8. This investigation document may be updated after each round as explicitly requested by the user. Keep its updates documentation-only.
9. Do not treat the old grade/font-label low-contrast issue as part of the new icon-visibility regression.
10. Do not close Batch 3 or begin Batch 4/5 without the user's explicit approval.

## 4. End-to-end investigation plan

### Round 1 — Baseline and change inventory

**Question:** What changed between the pre-Batch-3 baseline and the Batch 3 result, and which relevant elements remained identical?

Actions:
- Verify repository, branch, baseline commit, Batch 3 commit, and ancestry.
- Compare baseline to the Batch 3 start marker.
- Compare the Batch 3 start marker to the current Batch 3 commit.
- Compare the editor page at baseline and current commit, including the three controls and their callbacks.
- Compare app theme definitions and record blob identity/content differences.
- Record user-supplied dark/light runtime evidence separately from repository evidence.

**Exit condition:** A verified change inventory and a list of relevant unchanged elements. Do not infer the root cause in this round.

### Round 2 — Complete rendering-related change inventory

**Question:** Which Batch 3 code and test changes can affect the editor's icon-rendering path, directly or indirectly?

Actions:
- Inspect every changed production file and relevant test diff in the Batch 3 range.
- Trace imports, exports, compatibility shims, inherited themes, and widget construction.
- Separate direct rendering-path changes from unrelated changes.
- Identify the smallest set of candidate changes with source evidence.

**Exit condition:** Candidate list with exact files, symbols, commit(s), and rationale; unrelated changes explicitly excluded.

### Round 3 — Resolve and inspect material_ui

**Question:** What exact material_ui source was used by the Batch 3 build, and how does it implement the relevant widgets?

Actions:
- Read the exact `pubspec.lock` resolution, source type, version, and package checksum.
- Establish the immutable source revision/archive for that exact package release.
- Inspect its `IconButton`, `Icon`, theme, icon-theme, exports, and compatibility bridge implementations.
- Compare against Flutter 3.50.3, not a moving main branch or unrelated release.

**Exit condition:** Exact package provenance and source-level behavior documented with references.

### Round 4 — Trace the effective theme and icon color

**Question:** What effective values reach the three icons in light and dark themes, and where do they first diverge?

Actions:
- Trace `ThemeData`, `ColorScheme`, `ThemeMode`, `IconTheme`, and `IconButtonTheme`.
- Trace `MaterialUiCompatibilityBridge` and any inherited/local overrides.
- Follow `IconButton → Icon → IconData` to the final paint inputs.
- Compare the effective enabled/disabled states and color/opacity values for all three controls.
- Identify the first point at which the dark-theme path differs from the expected visible result.

**Exit condition:** A source-backed value/path trace. If runtime values cannot be obtained, state precisely what is missing and do not present static inference as runtime proof.

### Round 5 — Verify Flutter 3.50.3 behavior

**Question:** Is the observed behavior explained by Flutter 3.50.3 itself, by material_ui, or by their integration?

Actions:
- Inspect the exact Flutter 3.50.3 source for `IconButton`, `Icon`, `IconTheme`, `IconButtonTheme`, `ThemeData`, and relevant Material 3 defaults.
- Verify icon color resolution, disabled/enabled behavior, inherited theme resolution, and icon font/rendering behavior.
- Compare the relevant source paths with material_ui.

**Exit condition:** The framework-versus-package boundary is supported by exact source evidence.

### Round 6 — Controlled reproduction and isolation

**Question:** Can the regression be reproduced and isolated to one variable?

Actions:
- Use baseline Run #1787 APK and Batch 3 Run #1806 APK on the same device.
- Keep theme mode, brightness, device settings, editor content, and page state constant.
- Record screenshots and runtime observations for light and dark modes.
- If necessary, perform isolated diagnostic experiments outside the protected working branch and without changing the branch or its commits. Obtain user approval first if the experiment requires building or changing project files.

**Exit condition:** Reproducible evidence identifying the variable that causes the regression, or a precise explanation of why reproduction is blocked.

### Round 7 — Root-cause report

**Question:** What exact change caused the new post-Batch-3 disappearance?

Required evidence:
- The responsible change/commit/file/symbol is identified.
- Its effect on the rendering/theme path is demonstrated.
- The difference from the baseline is established.
- The dark-versus-light behavior is explained.
- Main alternative causes are addressed.

**Exit condition:** Root cause proven, or explicitly unresolved with the remaining evidence gap stated.

### Round 8 — Recommendation and acceptance criteria

**Question:** What is the smallest safe correction, and how will it be validated?

Deliver:
- Proposed correction and affected files.
- Scope boundaries and regression risks.
- Rollback approach.
- Device and automated acceptance tests.
- Confirmation that the editor's white surface and approved layout remain unchanged.
- Confirmation that the pre-existing grade/font-label low contrast is not silently changed.

**Exit condition:** A recommendation-only report ready for user decision. No implementation until explicit approval.

## 5. Round 1 results — 2026-12-12

### 5.1 Repository and branch verification

- Repository queried: `mmnmmn3232-stack/exam-editor-pro-build`.
- Branch queried: `feature/settings-oneui8-batch-2`.
- Branch HEAD returned by GitHub: `6fb6b668f99eac904781b07cacef2045f3fb4d03`.
- This matches the supplied Batch 3 commit.
- The historical repository was not used.

### 5.2 Commit-range separation

GitHub compare results:

| Range | Commits ahead | Changed files | Finding |
|---|---:|---:|---|
| Baseline `1a4e671` → Batch 3 start `7667ab3` | 2 | 2 | Only the two Material UI planning/tracker documents changed. No application source file changed in this interval. |
| Batch 3 start `7667ab3` → current `6fb6b66` | 13 | 10 | Contains the Batch 3 production-file import migrations, the exam-management widget adjustment, and associated tests. |

This separation matters: the 15-commit total from baseline to current includes two pre-migration documentation/authorization commits and 13 commits from the Batch 3 start marker onward.

### 5.3 Editor-page comparison

Compared:
- `lib/features/editor/exam_editor_page.dart` at baseline `1a4e671...`.
- The same file at current Batch 3 `6fb6b668...`.

GitHub reports exactly **1 addition and 1 deletion** in this file. Direct content inspection confirms the change is the Material import:

Baseline:
```dart
import 'package:flutter/material.dart';
```

Batch 3:
```dart
import 'package:material_ui/material_ui.dart';
```

The inspected definitions remain present at the same source locations in both versions:

- `_QuestionEditorPageState`: around lines 1861 onward.
- Decrement `IconButton` with `Icons.remove`: around lines 2027–2037.
- Increment `IconButton` with `Icons.add`: around lines 2040–2050.
- Question-template `IconButton` with `Icons.playlist_add`: around lines 2096–2100.

Their callbacks, icon declarations, constraints, and local layout code are unchanged in the inspected comparison. Thus, the editor-page change is an import substitution, not a direct edit to these three controls.

### 5.4 App theme comparison

Compared `lib/app/app_theme.dart` at baseline and current Batch 3.

- Both versions import `package:material_ui/material_ui.dart`.
- The returned content blob SHA is identical in both versions: `6d95a11c3f1e114e4af587ca9cc1b725d4521566`.
- The `ThemeData`, light theme, dark theme, and theme-mode selection code are therefore unchanged between these two commits.

Important implication: the app theme was already using material_ui before the Batch 3 editor-page import migration. Do not attribute the regression to a new app_theme rewrite without further evidence.

### 5.5 User-provided runtime evidence

The user supplied same-device screenshots and confirmed:
- Dark mode: the three target icons disappear visually.
- Light mode: the same three icons are visible.
- The editor's white question surface remains white in both modes.
- The older grade/font-label low-contrast issue predates Batch 3 and is a separate issue.

These are user-provided observations, not a runtime reproduction performed by the investigation.

### 5.6 Round 1 conclusion

**Round 1 is complete.**

Verified facts:
1. The branch HEAD matches the supplied Batch 3 commit.
2. The baseline-to-Batch-3-start range changed only the two planning/tracker documents.
3. The editor page changed only its Material import in the Batch 3 range.
4. The three target controls and their local definitions were not edited in the compared editor file.
5. `app_theme.dart` is byte-identical by blob SHA between baseline and current Batch 3.
6. The migration's editor-page import change is the strongest direct candidate to investigate next, but this is not yet proof of root cause.

Not established in Round 1:
- The exact effective color/opacity reaching the icons.
- Whether material_ui changes `IconButton` behavior in the relevant dark-theme path.
- Whether the compatibility bridge or another inherited theme scope contributes.
- The exact package source behavior for the resolved build.
- A runtime reproduction by the investigation.

**No root cause is declared in Round 1.**

## 6. Current status and next action

- Round 1: **Complete**
- Round 2: **Next**
- Rounds 3–8: Not started
- Batch 3: **Open**
- Code/dependency/UI changes: **None**
- Implementation commits: **None**
- Builds/tests run by this investigation: **None**

Next action: inspect all Batch 3 production and test diffs from `7667ab39255ef04a17bb9f636c7e575b12ca0e86` through `6fb6b668f99eac904781b07cacef2045f3fb4d03`, then classify which changes can affect the editor's icon rendering path.

## 7. Round 1 formal closure record

**Closure decision: CLOSED — evidence sufficient for the scope of Round 1.**

Round 1's scope was baseline verification and change inventory, not root-cause identification. Its exit condition has been met:
- The repository, branch, baseline, migration-start marker, and Batch 3 endpoint were verified.
- The two comparison ranges were separated and their changed-file counts recorded.
- The editor page and app theme were compared at the required commits.
- The three target controls were confirmed unchanged in their local definitions.
- User-provided runtime observations were recorded separately from source evidence.

The following are explicitly carried forward as open questions, not treated as Round 1 blockers:
- Why the import migration changes dark-mode rendering.
- Which package/framework code path causes the different effective icon appearance.
- The exact runtime paint values and reproduction details.

**No root cause has been declared.** Round 1 is not to be reopened unless new evidence contradicts one of its verified findings.

## 8. Current status and next action

- Round 1: **Formally closed**
- Round 2: **Authorized next investigation round; not yet started**
- Rounds 3–8: Not started
- Batch 3: **Open**
- Code/dependency/UI changes: **None**
- Investigation documentation update: **Documentation-only**
- Implementation commits: **None**
- Builds/tests run by this investigation: **None**

Next action: begin Round 2 by inspecting all production and test diffs from `7667ab39255ef04a17bb9f636c7e575b12ca0e86` through `6fb6b668f99eac904781b07cacef2045f3fb4d03`, then classify which changes can affect the editor's icon-rendering path.

## 9. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Initial | Created investigation plan and recorded completed Round 1 baseline/change inventory. |
| 2026-12-12 | Round 1 closure | Added explicit closure decision, exit-condition evidence, deferred questions, and Round 2 handoff. |

## 10. Round 2 results — 2026-12-12

### 10.1 Scope and diff inventory

Inspected the complete changed-file inventory for the range:
`7667ab39255ef04a17bb9f636c7e575b12ca0e86` → `6fb6b668f99eac904781b07cacef2045f3fb4d03`.

GitHub compare reports 13 commits and 10 changed files:

| File | Change | Rendering-path classification |
|---|---|---|
| `lib/features/editor/exam_editor_page.dart` | Material import replaced by material_ui import | **Direct candidate** — changes the widget implementation/import resolution for the three unchanged IconButtons. |
| `lib/features/editor/exam_management_pages.dart` | Material import replaced; two Material wrappers added around `SwitchListTile.adaptive` | Import is part of migration; wrappers are local to settings switches and not on the editor's three icon controls. |
| `lib/features/editor/exam_tools_page.dart` | Material import replaced | **Indirect candidate** — changes Material widget implementations in the tools page, but no direct connection to the three controls established. |
| `lib/features/editor/math_symbol_picker.dart` | Material import replaced | **Indirect candidate** — affects picker widgets/routes, not the three editor toolbar controls directly. |
| `lib/features/editor/question_side_panels.dart` | Material import replaced | **Indirect candidate** — changes Material widget implementation in side panels; no direct control-level link established. |
| `lib/features/editor/question_template_picker.dart` | Material import replaced | **Indirect candidate** — affects template picker widgets; the list control that opens the picker is in the editor page. |
| `test/exam_tools_page_test.dart` | New widget test | Test-only; no production rendering effect. |
| `test/math_symbol_picker_test.dart` | Test import replaced | Test-only migration. |
| `test/question_template_picker_test.dart` | Test import replaced | Test-only migration. |
| `test/widget_test.dart` | Material import migration, compatibility bridge in test app builders, and additional date-picker test | Test-only; validates bridge/date-picker integration, not icon color/visibility. |

### 10.2 Production changes examined

**Editor page**
- The only change in `exam_editor_page.dart` remains the import replacement established in Round 1.
- The `Icons.remove`, `Icons.add`, and `Icons.playlist_add` IconButton declarations and callbacks remain unchanged.
- This is the narrowest direct candidate because it changes which Material implementation those unchanged declarations resolve to.

**Exam management page**
- The two new wrappers are `Material(color: Colors.transparent)` around the logo and watermark `SwitchListTile.adaptive` widgets.
- They address the settings-page switch subtree and are not ancestors of the three editor toolbar controls.
- No direct rendering-path connection to the reported icon disappearance was found.

**Other four production files**
- `exam_tools_page.dart`, `math_symbol_picker.dart`, `question_side_panels.dart`, and `question_template_picker.dart` each change the Material import.
- No other production code changes were identified in those files in this range.
- They remain possible integration context for the broader migration, but the inspected diffs do not show them modifying the three target IconButtons or their immediate editor-page ancestry.

### 10.3 Test changes examined

- `exam_tools_page_test.dart` adds a widget test for opening the tools route, inserting a math payload, and checking the returned result.
- `math_symbol_picker_test.dart` changes the test import to material_ui while retaining the symbol-selection test.
- `question_template_picker_test.dart` changes the test import to material_ui while retaining the template-selection test.
- `widget_test.dart` migrates imports, wraps relevant test app builders with `MaterialUiCompatibilityBridge`, and adds a settings/date-picker integration test.
- None of these tests asserts the visibility, effective color, opacity, or rendered pixels of the three affected editor icons in dark mode.

### 10.4 Round 2 classification

**Direct candidate**
1. The `exam_editor_page.dart` import substitution, because it changes the implementation used by the unchanged `IconButton` and `Icon` declarations.

**Indirect migration candidates**
1. Import substitutions in the other production editor files, pending dependency/export/theme-scope analysis.
2. The compatibility bridge integration used by tests, pending confirmation of where and how the bridge is applied in the actual application widget tree.

**Not a direct candidate based on inspected scope**
1. The two transparent Material wrappers around settings-page switches.
2. Test-only changes, which do not alter production APK rendering.

### 10.5 Round 2 conclusion

**Round 2 is complete.**

The change inventory narrows the primary candidate to the import substitution in `exam_editor_page.dart`. The production diff contains no direct edits to the three affected buttons, their callbacks, or their local layout. The settings-page wrappers are outside their subtree. Tests added or migrated in this batch do not test dark-mode icon visibility.

**No root cause is declared.** An import substitution can change the resolved widget implementation and defaults, but Round 2 alone does not establish which package code path or inherited value caused the visual regression.

### 10.6 Remaining questions handed to Round 3

- What exact `material_ui` package source/revision was resolved by the Batch 3 lockfile?
- Does that source change `IconButton`, `Icon`, theme resolution, or exports relative to Flutter 3.50.3?
- Is the app's compatibility bridge applied at runtime, and what does it actually bridge?
- Do any other imported widgets or theme scopes in the editor subtree alter the effective icon color?

## 11. Current status and next action

- Round 1: **Formally closed**
- Round 2: **Complete**
- Round 3: **Next — exact material_ui provenance and implementation inspection**
- Rounds 4–8: Not started
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Investigation documentation: Updated only
- Implementation commits: **None**
- Builds/tests run by this investigation: **None**

Next action: inspect the exact lockfile resolution and immutable package source for `material_ui` used by Batch 3, then compare its relevant widget/theme implementation against Flutter 3.50.3.

## 12. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 2 | Completed full 10-file diff inventory, classified production versus test changes, narrowed direct candidate to the editor-page Material import substitution, and recorded handoff to Round 3. |


## 13. Round 3 results — 2026-12-12

### 13.1 Exact lockfile resolution and comparison

Inspected `pubspec.lock` at both authoritative commits:
- Baseline parent: `1a4e671d931cf55b469a1a49f32791853cc8da93`
- Batch 3: `6fb6b668f99eac904781b07cacef2045f3fb4d03`

The `material_ui` lock entry is identical at both endpoints:

```yaml
material_ui:
  dependency: "direct main"
  description:
    name: material_ui
    sha256: a18af9f26adffed477925df0217e9a34e0ec932c5a67cc5588a7fa1e21e1cad7
    url: "https://pub.dev"
  source: hosted
  version: "1.13.0"
```

The fetched `pubspec.lock` blob SHA is also identical at both endpoints:
`43af45f422e572ec601671943a60b988bc193e2b`.

**Finding:** there was no resolved `material_ui` version, hosted-source, or lockfile-checksum change between the baseline and Batch 3. The dependency is direct-main, hosted from pub.dev, resolved to 1.13.0.

The checksum above is the checksum recorded by Pub in the lockfile. It was not independently recomputed from a downloaded archive in this investigation; do not describe it as a locally verified archive hash.

### 13.2 Immutable package source identification

The official `flutter/packages` repository exposes the release tag:
- Tag: `material_ui-v1.13.0`
- Tag target commit: `4b0f29c6931ef1964cbb0c647bec19ebc21934c4`
- Commit date: 2026-12-07
- Commit message: `[material_ui] Batch release (#13917)`
- Package manifest at that tag declares `name: material_ui` and `version: 1.13.0`.

This establishes a version-matched, immutable upstream source revision for inspection. The tag is the official Flutter package release tag, not a moving `main` branch. The lockfile's hosted checksum remains the authoritative package-resolution integrity value; a byte-for-byte archive-to-tag comparison was not performed.

Source references:
- Release tag: https://github.com/flutter/packages/tree/material_ui-v1.13.0/packages/material_ui
- Release commit: https://github.com/flutter/packages/commit/4b0f29c6931ef1964cbb0c647bec19ebc21934c4
- Package manifest: https://github.com/flutter/packages/blob/4b0f29c6931ef1964cbb0c647bec19ebc21934c4/packages/material_ui/pubspec.yaml
- pub.dev version page: https://pub.dev/packages/material_ui/versions/1.13.0

### 13.3 Export barrel and widget ownership

Inspected `packages/material_ui/lib/material_ui.dart` at the immutable release tag.

The barrel:
- Exports `package:flutter/widgets.dart`.
- Exports the package's own `src/icon_button.dart`, `src/icon_button_theme.dart`, `src/icons.dart`, `src/theme.dart`, and `src/theme_data.dart`.
- Exports `src/migration_utility.dart`, which contains `MaterialUiCompatibilityBridge`.

Consequences for the migrated editor import:
- `IconButton` resolves to the standalone `material_ui` implementation.
- `Icons` resolves to the standalone package's icon constants.
- `Icon` is supplied through the exported Flutter widgets library; it is not a separate Material UI implementation in this barrel.

### 13.4 Relevant IconButton and icon-source behavior

Inspected the release-tag implementation of:
- `packages/material_ui/lib/src/icon_button.dart`
- `packages/material_ui/lib/src/icon_button_theme.dart`
- `packages/material_ui/lib/src/generated/icon_button_defaults_m3.g.dart`
- `packages/material_ui/lib/src/icons.dart`

The standalone `IconButton` has a Material 3 default style path and additional Material 3 Expressive support. For the ordinary Material 3 standard variant, the generated foreground-color resolution is:
- disabled: `Theme.colorScheme.onSurface` at 0.38 opacity;
- selected: `Theme.colorScheme.primary`;
- otherwise: `Theme.colorScheme.onSurfaceVariant`.

Its `themeStyleOf` also reads `IconTheme.of(context)`, distinguishes the framework's default icon color from an explicitly supplied icon-theme color, and merges the applicable `IconButtonTheme.of(context).style`.

The release source documents the precedence of widget-level properties, IconButtonTheme, IconTheme, and internal defaults. This is relevant to Round 4, where the actual inherited values and state must be traced.

The three target icon constants were inspected in both the standalone package and Flutter 3.50.3:
- `Icons.add`: code point `0xe047`, font family `MaterialIcons`.
- `Icons.remove`: code point `0xe516`, font family `MaterialIcons`.
- `Icons.playlist_add`: code point `0xe4d2`, font family `MaterialIcons`, `matchTextDirection: true`.

The inspected declarations match between the package release and Flutter 3.50.3. No icon-codepoint discrepancy was found for the three affected symbols.

### 13.5 Comparison with Flutter 3.50.3 source

Inspected the corresponding Flutter source at the immutable Flutter tag `3.50.3`:
- `packages/flutter/lib/src/material/icon_button.dart`
- `packages/flutter/lib/src/material/icon_button_theme.dart`
- `packages/flutter/lib/src/material/icons.dart`

The relevant ordinary Material 3 IconButton foreground-color rule in Flutter 3.50.3 is the same: disabled uses `onSurface` with 0.38 opacity, selected uses `primary`, and the normal enabled state uses `onSurfaceVariant`. The target icon constants also match.

The standalone package's implementation has additional Material 3 Expressive variant and style properties beyond the Flutter 3.50.3 in-SDK implementation. This is a real source-level difference in the wider widget API. However, the inspected default Material 3 foreground-color rule and the three icon glyph identifiers do not, by themselves, explain why these enabled icons would disappear only in dark mode.

Source references:
- Flutter 3.50.3 IconButton: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/icon_button.dart
- Flutter 3.50.3 IconButtonTheme: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/icon_button_theme.dart
- Flutter 3.50.3 Icons: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/icons.dart
- Standalone release IconButton: https://github.com/flutter/packages/blob/4b0f29c6931ef1964cbb0c647bec19ebc21934c4/packages/material_ui/lib/src/icon_button.dart
- Standalone release M3 defaults: https://github.com/flutter/packages/blob/4b0f29c6931ef1964cbb0c647bec19ebc21934c4/packages/material_ui/lib/src/generated/icon_button_defaults_m3.g.dart

### 13.6 Compatibility bridge: package behavior and actual app placement

The release bridge is implemented in:
`packages/material_ui/lib/src/migration_utility.dart`.

It reads the modern `material_ui` ThemeData and wraps the child with:
- a legacy `package:flutter/material.dart` Theme, created by mapping the modern color scheme and text theme;
- legacy Localizations delegates.

It is documented as a temporary migration utility for legacy widgets and dependencies. It is not an override of the modern `material_ui` ThemeData; its explicit Theme wrapper is the legacy Flutter Material Theme.

Crucially, the bridge is **not merely present in tests**. The Batch 3 application source `lib/app/exam_editor_app.dart` places `MaterialUiCompatibilityBridge(child: child!)` in the actual `MaterialApp.builder`. The app's production widget tree therefore includes the bridge. The same file configures the modern MaterialApp with `AppTheme.lightTheme`, `AppTheme.darkTheme`, and the selected `ThemeMode`.

The app theme source `lib/app/app_theme.dart` uses the standalone package's `ThemeData` and `ColorScheme.fromSeed`, with `useMaterial3: true`; the dark scheme is generated with `Brightness.dark`.

This establishes actual runtime placement of the bridge, but does not prove that the bridge causes the disappearance. Its source maps modern values into the legacy theme namespace; Round 4 must establish which Theme/ThemeData each target IconButton actually resolves and whether any legacy subtree or mixed import is involved.

Source references:
- App MaterialApp and bridge placement: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/6fb6b668f99eac904781b07cacef2045f3fb4d03/lib/app/exam_editor_app.dart
- App theme definitions: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/6fb6b668f99eac904781b07cacef2045f3fb4d03/lib/app/app_theme.dart
- Bridge source: https://github.com/flutter/packages/blob/4b0f29c6931ef1964cbb0c647bec19ebc21934c4/packages/material_ui/lib/src/migration_utility.dart

### 13.7 Round 3 conclusion

**Round 3 is complete.**

Verified:
1. The parent and Batch 3 resolve the same hosted `material_ui 1.13.0` package with the same lockfile SHA-256 entry.
2. The official immutable source tag `material_ui-v1.13.0` points to commit `4b0f29c6931ef1964cbb0c647bec19ebc21934c4`, whose package manifest declares version 1.13.0.
3. The migrated import selects the standalone package's IconButton and Icons, while Icon is exported from Flutter widgets.
4. The three icon constants match Flutter 3.50.3.
5. The normal Material 3 enabled IconButton foreground-color default is `ColorScheme.onSurfaceVariant` in both inspected implementations.
6. The compatibility bridge is present in the production MaterialApp.builder, not only in tests.
7. The bridge maps the modern theme into a legacy Flutter Material Theme; its presence alone is not proof of the icon regression's cause.

Limitations:
- The hosted archive was not downloaded and independently hashed against the lockfile checksum.
- No effective runtime values for `ThemeData`, `ColorScheme`, `IconTheme`, `IconButtonTheme`, or the final icon paint color/opacity were captured.
- No device reproduction or APK comparison was performed in this round.
- The wider package IconButton implementation contains additions beyond Flutter 3.50.3; the current source comparison does not prove every internal path is byte-identical.

**No root cause is declared.** The evidence does not show a changed package version or changed icon glyph identifiers. The import migration remains a direct candidate because it changes the IconButton implementation selected by the editor page. The bridge is confirmed in the app tree but remains an unproven contributing factor.

### 13.8 Formal closure and Round 4 handoff

**Closure decision: CLOSED — Round 3 exit condition met for source provenance and static implementation inspection.**

Round 4 is the next authorized diagnostic round:
- Trace the actual modern Theme and any legacy Theme scopes from MaterialApp through the editor route and down to the three IconButtons.
- Resolve the effective `ThemeData.useMaterial3`, brightness, `ColorScheme.onSurfaceVariant`, `IconThemeData.color`, and `IconButtonThemeData.style`.
- Determine the actual enabled/selected state and the final foreground color passed to the child Icon.
- Identify the first divergence, if any, between the expected visible dark-mode color and the actual effective value.
- Distinguish static source inference from runtime-observed values; do not claim runtime values without capturing them.

No source-code, dependency, UI, or architecture changes were made. No implementation build or test was run.

## 14. Current status and next action

- Round 1: **Formally closed**
- Round 2: **Formally closed**
- Round 3: **Formally closed**
- Round 4: **Next — effective theme and icon-color trace**
- Rounds 5–8: Not started
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Investigation document: Updated only
- Implementation commits: **None**
- Builds/tests run by this investigation: **None**

Next action: trace the modern and legacy theme scopes from the production MaterialApp through the editor route and inspect the effective values reaching the three target IconButtons.

## 15. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 3 | Verified lockfile resolution at both endpoints, identified immutable package release source, inspected relevant exports/widgets/icon constants and Flutter 3.50.3 counterparts, confirmed production bridge placement, closed Round 3, and handed off Round 4. |


## 16. Round 4 — effective theme trace (in progress)

### 16.1 Production theme selection and editor route

Inspected the Batch 3 production sources:
- `lib/app/exam_editor_app.dart`
- `lib/app/app_theme.dart`
- `lib/features/editor/exam_editor_page.dart`

Verified source facts:
1. `AppTheme.mode` starts as `ThemeMode.system`; the selected value is passed to the production `MaterialApp.themeMode`.
2. The production MaterialApp receives `AppTheme.lightTheme` and `AppTheme.darkTheme`.
3. Both app themes are constructed using `material_ui.ThemeData` with `useMaterial3: true`.
4. The dark theme uses `ColorScheme.fromSeed(seedColor: Color(0xFF102B46), brightness: Brightness.dark)`.
5. The editor page imports `package:material_ui/material_ui.dart`. The target `IconButton` instances and their `Icon` children are therefore the standalone package widgets/constants discussed in Round 3.
6. The target controls are built inside white containers: the font-size control container has `color: Colors.white`; the formatting toolbar container also has `color: Colors.white`. The editor Scaffold and question sheet are independently assigned fixed light colors.
7. The decrement and increment controls have conditional callbacks: decrement is disabled at `_fontSize <= 12`; increment is disabled at `_fontSize >= 28`. The template button remains enabled. Disabled-state rendering must therefore be distinguished from the template button when checking runtime output.

### 16.2 Confirmed inherited-theme topology

The source establishes the following structure:

```
material_ui MaterialApp
  modern Theme (selected lightTheme/darkTheme)
    MaterialApp.builder
      MaterialUiCompatibilityBridge
        legacy Flutter Theme
          legacy Localizations.override
            Navigator / routes / editor page
              material_ui IconButton + Icon
```

The bridge calls `modern.Theme.of(context)` before creating a legacy Flutter `Theme`. Its mapped legacy ThemeData is then placed around the MaterialApp builder child. The legacy Theme implementation, like the modern Theme implementation, wraps descendants with an `IconTheme(data: data.iconTheme)`.

Therefore, inside the editor route:
- The modern material_ui Theme remains an ancestor and is still the source returned by `material_ui.Theme.of(context)`.
- The bridge's legacy Flutter Theme is nested below the modern Theme and contributes a nearer widgets-layer `IconTheme`.
- The target package IconButton's `themeStyleOf(context)` reads `IconTheme.of(context)`; it can therefore see the bridge-provided legacy IconTheme rather than the modern Theme's own IconTheme.

This is a confirmed structural interaction, not merely a hypothetical possibility.

### 16.3 Exact conditional color path requiring runtime confirmation

The standalone package IconButton source implements this logic in `themeStyleOf`:
- Read `IconTheme.of(context)`.
- Compare its color by object identity (`identical`) against the package's default icon color selected using `Theme.brightnessOf(context)`.
- If considered default, contribute no explicit foreground color from IconTheme.
- If not considered default, contribute the inherited IconTheme color as an explicit foreground color.
- Merge that style with `IconButtonTheme.of(context).style`.

The package Material 3 defaults then ordinarily use `ColorScheme.onSurfaceVariant` for enabled, unselected icons, and `onSurface` at 0.38 opacity for disabled icons.

The bridge's legacy ThemeData is constructed from the modern color scheme. Its own ThemeData then supplies its default iconTheme based on the legacy dark/light brightness. This creates a specific dark-mode risk:
- The nearer legacy IconTheme can supply the default light icon color (white) in dark mode.
- If the package IconButton's identity check does not recognize that legacy color as its own default constant, the package can promote that white value into an explicit foreground color.
- Since the affected controls sit on white containers, that path would make the glyphs visually disappear against the white background.
- In light mode, the legacy default icon color is dark, which would remain visible against those same white containers.

**Important qualification:** source inspection proves the nearer legacy IconTheme and the identity-based decision path. It does not prove the result of the cross-library `identical` comparison at runtime, nor the final resolved `ButtonStyle`/paint color for these specific buttons. Thus this is a strong, symptom-consistent mechanism, not yet a proven root cause.

### 16.4 Current Round 4 findings

Confirmed:
- The bridge introduces a nearer legacy IconTheme into the production editor subtree.
- The target standalone IconButtons consult that nearest IconTheme during style resolution.
- The dark-mode legacy default icon color is white by the legacy ThemeData defaulting rule.
- The toolbar backgrounds are white, so an inherited white foreground would explain the observed invisibility and the light/dark difference.
- The package Material 3 defaults otherwise use onSurfaceVariant for enabled unselected icons.

Not yet established:
- The actual result of the package-vs-legacy default-color identity comparison on the running device.
- The effective `IconButtonThemeData.style` and any nearer `IconTheme` overrides at the three target contexts.
- The final resolved foreground/icon color and opacity for enabled and disabled states.
- Whether the observed build has any runtime behavior that differs from the static source path.

### 16.5 Round 4 status and next action

**Round 4 remains OPEN.** The source-level inheritance path is now traced, and a strong candidate mechanism has been identified, but the round's exit condition requires confirming the effective values rather than inferring them.

Next diagnostic step:
- Obtain a runtime observation at the three target IconButton contexts in dark and light mode, recording `Theme.brightnessOf(context)`, `Theme.of(context).useMaterial3`, `Theme.of(context).colorScheme.onSurfaceVariant`, `IconTheme.of(context).color`, `IconButtonTheme.of(context).style`, `identical(iconTheme.color, expectedDefaultColor)`, and the resolved foreground/icon color.
- This must be done without changing production source. If an instrumented build or test is needed, obtain the user's authorization before making any code/test change or running a new build.
- Do not declare the bridge the root cause until the runtime identity check and resolved paint color confirm the predicted path.

No production code, dependency, UI, or architecture changes were made. No build or test was run in this update.

## 17. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 4 | Traced production ThemeMode and ThemeData selection, editor import and target widgets, confirmed the bridge's nearer legacy IconTheme in the editor subtree, and identified an identity-based foreground-color path that can explain white icons on white controls in dark mode. Round 4 remains open pending runtime value confirmation. |


## 18. Temporary runtime diagnostic harness — prepared

User authorization received on 2026-12-12 to prepare and run temporary diagnostic instrumentation, tests, and a diagnostic build if needed, while keeping production behavior unchanged.

Added:
- `test/dark_mode_icon_visibility_diagnostic_test.dart`
- Commit: `faf8e1372e0db08d144d8aa6f06b014eb80a9706`
- The test opens the actual production `ExamEditorPage`, navigates through the real “إدارة الأسئلة” → “إضافة سؤال” flow, and reaches the private question editor through the same production callback/navigation path.
- It runs the route twice, once with `AppTheme.lightTheme` and once with `AppTheme.darkTheme`, with `MaterialUiCompatibilityBridge` installed in the MaterialApp builder exactly as in production.
- It records for each of the three reported icons (font-size decrement, font-size increment, question-template picker): modern theme brightness, Material 3 flag, `ColorScheme.onSurfaceVariant`, nearest inherited `IconTheme` color, identity comparisons against canonical white/dark colors, `IconButtonTheme` style, theme foreground, and final child-icon `IconTheme` color/opacity.
- It asserts that all three controls are present and that each final icon color resolves. It also checks that the widget test finishes without a framework exception.

Scope and safety:
- No production source, dependencies, UI, or runtime behavior changed.
- The diagnostic test is intentionally temporary and must be removed after the relevant investigation rounds have recorded their findings.
- The test's GitHub Actions run has not yet been confirmed. Do not claim successful execution or runtime measurements until the CI job logs show them.
- A widget test can prove the effective Flutter widget-tree colors and identity behavior, but it does not replace a physical-device visual check if the result depends on device rendering/compositing.

Current status:
- Round 4 remains OPEN pending the diagnostic test result.
- Diagnostic harness: added to the project branch; execution/result pending.
- Next action: inspect the Flutter CI run for commit `faf8e1372e0db08d144d8aa6f06b014eb80a9706`, correct any diagnostic-only compile/test issues, then extract the six mode/control measurements from its logs.


### 18.1 First diagnostic CI attempt — analyzer gate

Workflow run:
- Run #1813: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48927508853
- Commit: `2081ca0afb749d99b0ca286d323ca0dc79986368`
- Result: failed at `flutter analyze`; widget tests and APK build were skipped.
- Exact analyzer output: two `info` diagnostics (`deprecated_member_use`) at the diagnostic test's use of `MaterialUiCompatibilityBridge` (constructor and type). No compile error or production-source diagnostic was reported.
- The bridge is intentionally retained in this test because the test must reproduce the production widget tree exactly. The warning is therefore locally suppressed on that one expression only; no production file or analyzer-wide policy is changed.
- Corrective test-only commit: pending CI.
- Runtime measurements: not yet obtained. Round 4 remains OPEN.


### 18.2 Diagnostic CI run #1815 — successful execution and measured colors

Workflow:
- Run #1815: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48927698079
- Tested commit: `6633ea5c9bb5dca70b23f2347a95f4ad658f6a04`
- Job `verify`: SUCCESS.
- `flutter analyze`: SUCCESS.
- `flutter test`: SUCCESS; both diagnostic widget tests passed.
- `flutter build apk --release`: SUCCESS.
- Release APK artifact upload: SUCCESS.

Runtime widget-tree measurements (three controls in each theme mode):
| Measurement | Light mode | Dark mode |
|---|---|---|
| `Theme.brightnessOf` | `Brightness.light` | `Brightness.dark` |
| `useMaterial3` | true | true |
| `ColorScheme.onSurfaceVariant` | RGB approximately (67, 71, 78), alpha 1.0 | RGB approximately (195, 198, 207), alpha 1.0 |
| Nearest inherited `IconTheme.color` | black, alpha 0.8667 | white, alpha 1.0 |
| Final child `IconTheme.color` | black, alpha 0.8667 | white, alpha 1.0 |
| Final child `IconTheme.opacity` | 1.0 | 1.0 |
| `IconButtonTheme.style.foregroundColor` | null | null |

All three controls returned identical color results within each mode. The test navigated through the real editor flow and found all three icon glyphs. This confirms the effective widget-tree result: in dark mode, the glyphs inherit fully opaque white while their containing controls remain white; in light mode, they inherit near-black and remain visible.

The diagnostic's earlier identity flags compared the inherited color against canonical const white/dark Color instances, not directly against the package's private default-color constants. Those flags were false in both modes and therefore do **not**, by themselves, establish the exact package-constant identity result. The package source's identity-based branch plus the measured inherited/final white color strongly supports the bridge/IconTheme interaction, but the exact identity comparison is being added to the temporary diagnostic below before declaring the root cause.

Corrective test-only commit:
- `c0d6094c2cf4d8fe2408003f38615bb56202fb7b` — local deprecation suppression for the production compatibility bridge in the test.
- No production source, dependency, UI, or runtime behavior changed.

Superseded by Section 18.3: the direct package-constant identity comparison has now completed successfully in CI. Round 4 is formally closed; proceed to Round 5. No production fix has been applied.


### 18.3 Diagnostic CI run #1818 — direct package-constant identity confirmed

Workflow:
- Run #1818: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48928804181
- Tested commit: `c83fdf78039b57e4421d5b18934f7bbf05a75dcd`
- Job `verify`: SUCCESS.
- Flutter setup, Android scaffold, compile SDK configuration, app display name, dependency resolution, `flutter analyze`, `flutter test`, release APK build, and artifact upload: all SUCCESS.
- Both diagnostic widget tests passed.

The test now compares the inherited IconTheme color directly against the package's own internal constants:
- `material_constants.kDefaultIconLightColor`
- `material_constants.kDefaultIconDarkColor`

Observed results for **each of the three target icons**:

| Runtime value | Light theme | Dark theme |
|---|---|---|
| Theme brightness | `Brightness.light` | `Brightness.dark` |
| `ColorScheme.onSurfaceVariant` | RGB (67, 71, 78), alpha 1.0 | RGB (195, 198, 207), alpha 1.0 |
| Nearest inherited `IconTheme.color` | black, alpha 0.8667 | white, alpha 1.0 |
| Identity with package default light constant | false | false |
| Identity with package default dark constant | false | false |
| `IconButtonTheme.style.foregroundColor` | null | null |
| Final child IconTheme color | black, alpha 0.8667 | white, alpha 1.0 |
| Final child IconTheme opacity | 1.0 | 1.0 |

### 18.4 Round 4 causal finding and formal closure

**Round 4 is formally CLOSED.**

The direct runtime identity comparison confirms the exact mechanism predicted by the source trace:

1. The production compatibility bridge inserts a legacy Flutter Theme below the modern material_ui Theme.
2. The legacy Theme contributes the nearest inherited IconTheme to the editor's material_ui IconButtons.
3. In dark mode, that inherited color is white. In light mode, it is near-black.
4. Neither inherited color is identical to either package default color constant. Therefore, material_ui's identity-based check does not classify the inherited color as its own default in either mode; it promotes the inherited color into the IconButton foreground style.
5. The final icon color is consequently white in dark mode and near-black in light mode. The editor's relevant control surfaces remain white in both modes.
6. This produces the exact observed visibility split: white glyphs on white controls in dark mode, visible dark glyphs on white controls in light mode.

**Root-cause mechanism established:** the integration between the production `MaterialUiCompatibilityBridge` legacy Theme/nearest `IconTheme` and the standalone `material_ui 1.13.0` `IconButton.themeStyleOf` identity-based inherited-color handling. The editor-page import migration in Batch 3 routes the three controls through that standalone IconButton implementation, exposing the interaction.

The evidence does not indicate a glyph-codepoint defect, a missing icon asset, an opacity-zero condition, or a change to the three button declarations. The three controls share the same inherited-color outcome. The older grade/font-label contrast issue remains separate.

**Evidence boundary:** this proves the effective Flutter widget-tree color/style path under the production route and bridge in widget tests, and the CI release APK build succeeds. It does not replace a physical-device visual comparison of the diagnostic APK. No production correction has been implemented or tested.

### 18.5 Round 5 handoff — Flutter 3.50.3 integration boundary

Round 5 is now next. Its purpose is to validate the package/framework boundary against exact Flutter 3.50.3 source and confirm that the compatibility bridge's legacy IconTheme behavior is framework-default behavior rather than an unexpected app-level override. It must also establish the smallest safe correction point without implementing it.

No production code, dependency, or UI change has been made. The only code change in this diagnostic cycle is the temporary test file. The diagnostic test must remain until its evidence is recorded in the final investigation report, then be removed in a separately tracked cleanup step after the user authorizes the appropriate next action.


## 19. Round 5 results — Flutter 3.50.3 framework/package boundary

### 19.1 Exact Flutter 3.50.3 source inspected

Inspected the following files from the exact Flutter tag `3.50.3`:

- `packages/flutter/lib/src/material/icon_button.dart`
- `packages/flutter/lib/src/material/icon_button_theme.dart`
- `packages/flutter/lib/src/material/theme_data.dart`
- `packages/flutter/lib/src/material/constants.dart`
- `packages/flutter/lib/src/widgets/icon_theme.dart`

Compared them with the exact resolved `material_ui 1.13.0` release source:

- `packages/material_ui/lib/src/icon_button.dart`
- `packages/material_ui/lib/src/theme_data.dart`
- `packages/material_ui/lib/src/constants.dart`
- `packages/material_ui/lib/src/migration_utility.dart`

Immutable source references:
- Flutter IconButton: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/icon_button.dart
- Flutter ThemeData: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/theme_data.dart
- Flutter constants: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/material/constants.dart
- Flutter IconTheme: https://github.com/flutter/flutter/blob/3.50.3/packages/flutter/lib/src/widgets/icon_theme.dart
- material_ui IconButton: https://github.com/flutter/packages/blob/material_ui-v1.13.0/packages/material_ui/lib/src/icon_button.dart
- material_ui ThemeData: https://github.com/flutter/packages/blob/material_ui-v1.13.0/packages/material_ui/lib/src/theme_data.dart
- material_ui constants: https://github.com/flutter/packages/blob/material_ui-v1.13.0/packages/material_ui/lib/src/constants.dart
- material_ui bridge: https://github.com/flutter/packages/blob/material_ui-v1.13.0/packages/material_ui/lib/src/migration_utility.dart

### 19.2 Framework behavior confirmed

Flutter 3.50.3's Material 3 IconButton uses the same relevant decision pattern as material_ui 1.13.0:

1. Read the nearest `IconTheme.of(context)`.
2. Compare its color with the default icon color selected for the current brightness using `identical(...)`.
3. If it is not recognized as the default, contribute that inherited color as an explicit foreground color.
4. Otherwise, leave the foreground unset so the Material 3 default can apply.

Flutter 3.50.3's standard IconButton default foreground is:
- Disabled: `ColorScheme.onSurface` at 0.38 opacity.
- Selected: `ColorScheme.primary`.
- Otherwise: `ColorScheme.onSurfaceVariant`.

The inspected material_ui 1.13.0 implementation has the same relevant default foreground-state behavior. The source does not show a Flutter 3.50.3 rule that makes a standard enabled IconButton white merely because the app is in dark mode; its normal enabled/unselected path is `onSurfaceVariant`.

Flutter's `IconTheme.of(context)` resolves the nearest inherited IconTheme. Flutter's ThemeData creates that IconTheme from its own default icon color when no explicit iconTheme is supplied. This confirms that the bridge's legacy Theme contributes framework-default inherited icon colors; no custom application-level IconTheme override is needed to produce the measured values.

### 19.3 Cross-library identity mismatch established

The decisive source detail is that both libraries define their own separately allocated default-color objects:

- Flutter 3.50.3 `constants.dart` declares `final Color kDefaultIconLightColor = Color(0xFFFFFFFF)` and `final Color kDefaultIconDarkColor = Color(0xDD000000)`.
- material_ui 1.13.0 `constants.dart` declares corresponding `final Color` values independently.
- Flutter ThemeData initializes the legacy Theme's default `IconThemeData` using Flutter's constants.
- The migrated editor's IconButton is material_ui's implementation, whose identity check compares against material_ui's constants.

The ARGB values can match while object identity does not. This is exactly consistent with Round 4's runtime diagnostic: the nearest inherited color was not identical to either material_ui default-color constant for any of the three controls in either theme.

Consequently, when a material_ui IconButton reads the legacy Flutter IconTheme supplied by the compatibility bridge, the cross-library identity check classifies that color as a non-default override. It promotes the inherited value to an explicit foreground color.

### 19.4 Why the defect appears only in dark mode

The identity mismatch occurs in both modes; the visibility outcome differs because the inherited colors differ:

| Mode | Legacy inherited IconTheme color | White control surface | Result |
|---|---|---|---|
| Light | Near-black, alpha approximately 0.8667 | White | Visible |
| Dark | White, alpha 1.0 | White | Visually disappears |

Thus, dark mode is not triggering a special broken glyph or a different icon font. It exposes the cross-library identity mismatch because the legacy default foreground becomes white, which has insufficient contrast against the editor's fixed white control surfaces.

The icon codepoints, IconData mapping, and font rendering are not implicated by the evidence collected. The widget-tree diagnostic found the three icons and measured the final child IconTheme color/opacity; all three shared the same result.

### 19.5 Round 5 conclusion

**Round 5 is formally CLOSED.**

The framework-versus-package boundary is established:

- Flutter 3.50.3's IconButton behavior is internally consistent with its own ThemeData and constants.
- material_ui 1.13.0 follows the same identity-based convention using its own constants.
- The production compatibility bridge deliberately places a legacy Flutter Theme inside the modern material_ui Theme.
- Combining a material_ui IconButton with the legacy Flutter IconTheme crosses the two libraries' independently allocated identity sentinels. The values match numerically, but `identical` is false.
- This cross-library integration causes the inherited legacy color to be treated as an explicit override. The dark-mode white foreground then disappears against the white editor control surfaces.

**Root-cause mechanism is now supported by both exact source comparison and runtime widget-tree evidence.** It is not a standalone Flutter 3.50.3 rendering defect, a missing icon, a glyph-codepoint mismatch, or a zero-opacity issue. The causal integration boundary is the use of material_ui IconButton below the legacy Flutter Theme introduced by MaterialUiCompatibilityBridge.

No production code, dependency, UI, theme, or architecture change was made in Round 5. No fix was implemented.

### 19.6 Remaining evidence boundary and Round 6 handoff

The remaining gap is physical-device reproduction/isolation:
- The diagnostic widget tests and CI release build establish the effective widget-tree colors and package/framework interaction.
- They do not independently establish the exact visual output of the diagnostic APK on the user's Samsung device.
- The baseline and Batch 3 APKs still need a controlled same-device comparison if both artifacts remain available.

Round 6 will compare the baseline Run #1787 and Batch 3 Run #1806 APKs under matching device/theme/editor conditions, or document precisely which artifact/device evidence is unavailable. No additional production changes are authorized by this closure.

## 20. Current status after Round 5

- Round 1: **Formally closed**
- Round 2: **Formally closed**
- Round 3: **Formally closed**
- Round 4: **Formally closed**
- Round 5: **Formally closed**
- Round 6: **Next — controlled reproduction and isolation**
- Rounds 7–8: Pending
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Temporary diagnostic test: **Retained pending completion of evidence recording and separately authorized cleanup**
- Production fix: **Not implemented**
- Investigation document: **Documentation-only update**

## 21. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 5 | Compared exact Flutter 3.50.3 IconButton/ThemeData/IconTheme/constants with material_ui 1.13.0; established the independent identity sentinels and cross-library mismatch; explained the dark-only visibility outcome; formally closed Round 5 and handed off Round 6. |


## 22. Round 6 — controlled APK comparison (artifact inspection)

### 22.1 Original CI artifacts recovered

Both original release APK artifacts were still available in GitHub Actions and were downloaded without rebuilding either commit:

**Baseline — Run #1787**
- Run: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48861796095
- Commit: `1a4e671d931cf55b469a1a49f32791853cc8da93`
- Artifact ID: `16564191317`
- Artifact: `noon-release-apk`
- Artifact SHA-256 (ZIP): `473e0ec6b2609a8ea20e05159c076e864b6f3c292c30707db4fd9f42ce319a01`
- Extracted APK SHA-256: `add6c0aaa56237189ab444c78f1b128b610bb7cb729222f1ca1f36c11bac848a`

**Batch 3 — Run #1806**
- Run: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48878909741
- Commit: `6fb6b668f99eac904781b07cacef2045f3fb4d03`
- Artifact ID: `16573595681`
- Artifact: `noon-release-apk`
- Artifact SHA-256 (ZIP): `13ba5585c2e002de33af863b9c6051de51c4b7011c4f3ffa19ea9e3d41ab646a`
- Extracted APK SHA-256: `6b78c2ae883142880d2720a75c4874c05a66d1a383b7e50250d1778a56ccbb43`

The two original APKs have been preserved as separate files for the physical comparison. No APK was rebuilt or modified.

### 22.2 Binary comparison

Both APK archives contain the same 417 entry names. Only three archive entries differ:

- `lib/arm64-v8a/libapp.so`
- `lib/armeabi-v7a/libapp.so`
- `lib/x86_64/libapp.so`

The following inspected entries are byte-identical:
- `classes.dex`
- `lib/arm64-v8a/libflutter.so`
- `resources.arsc`
- `AndroidManifest.xml`
- Android Gradle Plugin metadata
- Version-control metadata

This narrows the compiled application difference to Flutter's compiled Dart application library (`libapp.so`) for each ABI. The shared Flutter engine library and Android packaging/resource/manifest entries are unchanged. This is consistent with the source diff in which the editor's Material import resolution changed while the local control declarations remained unchanged.

### 22.3 Signing constraint discovered

The APKs have different APK Signature Scheme v2 signer certificate fingerprints:

- Baseline Run #1787: `bee3a40c5ffc132e04351b36f396deacd51e28469940265cc39c381c313b7948`
- Batch 3 Run #1806: `72b7a439b6183088505d4f2ff9b41ca95c1803c4c70c64ed83e681983ec6682f`

Therefore, Android will not accept one as an in-place update over the other under the same package identity. A sequential comparison on one phone requires uninstalling the first APK before installing the second, which erases that app installation's local data. Do not uninstall an installation containing data that must be preserved. An alternative is to use two isolated Android user/profile environments or a second device, if available, while matching dark-mode settings.

The APK manifests are byte-identical, but aapt/apksigner/adb are not installed in the investigation runtime, so package metadata and installability were not independently queried with Android SDK tools. The certificate fingerprints above were extracted directly from the APK v2 signing blocks.

### 22.4 Physical-device comparison status

The investigation runtime has no attached Android device/ADB target. Therefore, the actual Samsung Android 16 visual comparison cannot be performed remotely from this environment.

**Round 6 remains OPEN.** Artifact recovery and binary isolation are complete; the remaining exit condition is same-device visual confirmation under matched conditions. The two original APKs are ready for that test. Record:
- Baseline APK, dark mode: visibility of the three icons.
- Batch 3 APK, dark mode: visibility of the same three icons.
- Light mode control check, if practical.
- Confirmation that the same editor route and control surface were used.

Keep display size, font size, app content, system dark mode, and screen brightness unchanged between captures. Do not change application code or theme settings during this comparison.

## 23. Current status after Round 6 artifact inspection

- Rounds 1–5: **Formally closed**
- Round 6: **Open — original APKs recovered and binary comparison completed; physical-device visual confirmation pending**
- Round 7: Pending
- Round 8: Pending
- Production code/dependencies/UI changes: **None**
- Temporary diagnostic test: **Retained**
- Production fix: **Not implemented**

## 24. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 6 artifact inspection | Recovered the exact baseline and Batch 3 APK artifacts; compared all archive entries; isolated differences to ABI-specific libapp.so files; extracted and compared APK v2 signer fingerprints; recorded the signing mismatch and physical-device test requirement. |


## 25. Round 6 — physical-device screenshot comparison (user evidence)

The user supplied a direct two-image comparison and explicitly clarified its order:

1. **First image — before Batch 3 / Baseline:** the three target glyphs are present and faint.
2. **Second image — after Batch 3:** the three target glyphs are completely absent, although their control positions remain in the interface.

This explicit before/after identification supersedes the earlier interpretation that treated the screenshots as evidence of complete disappearance in both builds.

### 25.1 Correct visual distinction

The comparison establishes two different symptoms that must not be conflated:

| Symptom | Before Batch 3 (first image) | After Batch 3 (second image) |
|---|---|---|
| `+` increment icon | Present, but faint/low-contrast | Completely absent |
| `−` decrement icon | Present, but faint/low-contrast | Completely absent |
| `playlist_add` question/list icon | Present, but faint/low-contrast | Completely absent |
| Relevant controls | Present | Control positions remain; the buttons remain responsive as previously reported |

The faint appearance is a pre-existing visual-quality issue. It is not the regression being investigated in this round and is explicitly deferred for later improvement.

The regression introduced with Batch 3 is the **complete disappearance of the three glyphs**, not their earlier low contrast.

### 25.2 Correction to the previous Round 6 interpretation

The previous interpretation that complete disappearance was present in both Baseline and Batch 3 was wrong. It resulted from conflating faint-but-visible glyphs in the pre-Batch-3 image with fully absent glyphs in the post-Batch-3 image.

That conclusion is withdrawn. The user's explicit identification of the first image as before Batch 3 and the second as after Batch 3 is the authoritative comparison basis.

The earlier four-screenshot interpretation must not be used to override this clarified two-image before/after comparison.

### 25.3 What Round 6 establishes — and what it does not

Established by the user's before/after screenshots and clarification:

- Before Batch 3, all three target icons are present, though faint.
- After Batch 3, all three target icons are completely absent.
- The reported regression is therefore a change in visibility severity introduced between the compared builds.
- The older faint/low-contrast appearance is separate from the new complete-disappearance regression.

Not established by the screenshots alone:

- The exact source line or commit responsible for the regression.
- Whether the previously identified cross-library IconTheme identity mismatch fully explains the difference between the two builds.
- A complete controlled pixel-for-pixel comparison of every device and editor-state variable.

Round 4 and Round 5 findings remain technical evidence about the Batch 3 rendering path, but they do not by themselves close the differential explanation between Baseline and Batch 3. The root cause must account for why Baseline glyphs remain faintly visible while Batch 3 glyphs disappear completely.

### 25.4 Round 6 closure — corrected

**Round 6 is CLOSED for its comparison objective: the before/after symptom distinction is established.**

Closure basis:
- The user explicitly identified the first image as pre-Batch-3 and the second as post-Batch-3.
- The three icons are faint but present before Batch 3.
- The same three icons are completely absent after Batch 3.
- The old low-contrast issue is excluded from the new regression.

This closure does **not** mean the root cause has been proven. It closes the comparison/evidence round only. Root-cause analysis remains outstanding.

No production code, dependency, theme, or UI change was made or authorized by this round.

### 25.5 Round 7 handoff — not started

Round 7 remains pending and must not begin until the user directs that work to proceed.

When authorized, its task is to identify the exact Batch 3 differential that changes the icons from faint-but-visible to completely absent. It must compare the Baseline Flutter IconButton path with the Batch 3 material_ui path and obtain equivalent runtime evidence sufficient to explain the different outcomes.

The investigation must not treat the old low-contrast symptom as the regression, and must not declare the cross-library identity mismatch to be the complete root cause unless it explains the Baseline-versus-Batch-3 difference.

No production implementation or fix is authorized.

## 26. Current status after corrected Round 6

- Rounds 1–6: **Formally closed**; Round 6 closes the before/after symptom comparison only.
- Round 7: **Pending user direction — not started**
- Round 8: Pending
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Temporary diagnostic test: **Retained pending further evidence and separately authorized cleanup**
- Production fix: **Not implemented**

## 27. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 6 physical comparison — corrected from user's explicit before/after identification | Corrected the comparison basis: first image is before Batch 3 and shows faint but present +, −, and playlist_add glyphs; second image is after Batch 3 and shows complete glyph disappearance. Withdrew the mistaken interpretation that complete disappearance existed in both builds. Closed Round 6 for symptom comparison only; Round 7 remains pending user direction and has not started. |


## 28. Round 7 — differential root-cause analysis (in progress)

### 28.1 Question and scope

Round 7 investigates the precise Batch 3 change that escalated the pre-existing faint appearance of the three dark-mode icons into complete glyph disappearance.

The comparison basis is fixed by the corrected Round 6 record:
- Before Batch 3: the three glyphs are faint but present.
- After Batch 3: the three glyphs are completely absent.
- The older low-contrast issue is not the regression under investigation.

No production implementation, dependency change, or UI adjustment is part of this round.

### 28.2 Reconfirmed source differential

The exact editor source was fetched at both comparison commits:
- Baseline: `1a4e671d931cf55b469a1a49f32791853cc8da93`
- Batch 3: `6fb6b668f99eac904781b07cacef2045f3fb4d03`

At the three affected control declarations, the following remain unchanged:
- `Icons.remove`, `Icons.add`, and `Icons.playlist_add`.
- Their `IconButton` declarations and child `Icon` declarations.
- The callbacks, compact density, padding, and explicit constraints inspected in the relevant source range.
- The surrounding white control surfaces.

The editor-page source change remains the import substitution:
- Baseline: `package:flutter/material.dart`
- Batch 3: `package:material_ui/material_ui.dart`

The production app's `MaterialUiCompatibilityBridge` placement and `app_theme.dart` content are unchanged between these comparison commits. This isolates the direct source-level implementation change to the editor page's Material widget import; it does not, by itself, prove the full visual cause.

### 28.3 Differential mechanism indicated by the existing evidence

Round 4's Batch 3 runtime diagnostic recorded that the legacy Flutter Theme inside the compatibility bridge supplies the nearest inherited IconTheme. In dark mode that inherited color is white. The material_ui IconButton diagnostic found that this inherited color was not identical to either material_ui package default-color sentinel, and its final child IconTheme therefore retained white as the foreground.

Round 5's exact-source comparison established that Flutter 3.50.3 and material_ui 1.13.0 each use an identity comparison against their own separately allocated default-color constants when deciding whether the inherited IconTheme color should be treated as a custom override.

This yields a specific differential hypothesis:

1. **Baseline path:** the editor imports Flutter Material, so the Flutter IconButton compares the inherited legacy Flutter IconTheme color against Flutter's own default-color sentinel. The sentinel identity should match. The button should then use its normal Material 3 enabled foreground, `ColorScheme.onSurfaceVariant`, which can remain faint but visible on the white editor control.
2. **Batch 3 path:** the editor imports material_ui, so the material_ui IconButton compares the same inherited Flutter IconTheme color against material_ui's separately allocated sentinel. The identity does not match. The inherited dark-mode white is treated as an explicit foreground and is painted against the same white editor control surface, making the glyph disappear.

This mechanism is consistent with the user's before/after screenshots and the Batch 3 runtime evidence. The Baseline identity and final resolved foreground still need equivalent runtime capture before the differential mechanism can be declared proven.

### 28.4 Paired diagnostic instrumentation added

A temporary test-only diagnostic was added to:
`test/dark_mode_icon_visibility_diagnostic_test.dart`

Commit:
`10d9e62be8a0f08085b6a0646fa9d2485127388c`

The added test places one Flutter IconButton and one material_ui IconButton under the same dark MaterialApp theme and the same MaterialUiCompatibilityBridge, then records:
- the inherited legacy IconTheme color;
- whether that inherited color is identical to Flutter's dark-background/default-light-icon sentinel;
- the final child IconTheme color and opacity for each implementation.

The test is diagnostic-only. It does not modify production files or behavior.

**Execution status:** the test has been committed but has not yet been executed in CI or on a device. The available GitHub Actions connector exposes run inspection and rerun operations, but no workflow-dispatch operation; the commit did not produce a push-triggered workflow run when checked. Therefore, no runtime result is claimed for this new paired test.

### 28.5 Round 7 evidence status

**Verified**
- The affected editor controls themselves are unchanged between Baseline and Batch 3.
- The editor import changes from Flutter Material to material_ui.
- The app theme and production compatibility-bridge placement are unchanged between the compared commits.
- Batch 3 runtime diagnostics show the inherited dark-mode white being promoted to the final material_ui icon foreground.
- Exact source inspection shows each library uses its own identity sentinel for this decision.

**Strongly indicated, not yet proven differentially**
- Baseline Flutter IconButton should recognize the inherited Flutter Theme default by identity and use the normal Material 3 foreground.
- Batch 3 material_ui IconButton fails that cross-library identity check and promotes white to explicit foreground.
- This explains the visual transition from faint-but-visible to white-on-white disappearance.

**Outstanding**
- Execute the paired Flutter-versus-material_ui diagnostic and capture both final foreground colors under the same bridge/theme.
- If the paired result differs from the predicted behavior, inspect the exact Flutter/material_ui style-resolution path and revise the hypothesis.
- Correlate the paired diagnostic result with the actual Baseline and Batch 3 production widget paths.

### 28.6 Round 7 status and next action

**Round 7 remains OPEN.** The differential mechanism is now narrowly identified and supported by the source comparison plus Batch 3 runtime evidence, but the paired runtime test has not run. Do not close Round 7 or declare the differential root cause proven until that evidence gap is resolved.

No production code, dependency, theme, or UI change has been made. The temporary paired test is the only new code and is confined to the diagnostic test file.

## 29. Current status after initial Round 7 investigation

- Rounds 1–6: **Formally closed**
- Round 7: **In progress — differential source path identified; paired runtime test pending execution**
- Round 8: Pending
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Temporary diagnostic test: **Retained; paired implementation comparison added but not yet executed**
- Production fix: **Not implemented**

## 30. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 7 — initial differential analysis | Re-fetched Baseline and Batch 3 editor source; confirmed the three controls and their local layout/callbacks are unchanged while the Material import changes. Recorded the cross-library identity-sentinel differential as a strong but not yet proven hypothesis. Added a temporary paired Flutter/material_ui IconButton diagnostic test; execution remains pending. |


## 31. Round 6 — final confirmation and formal closure

The user has explicitly confirmed that the two screenshots recorded in Section 25 are from the exact original APK artifacts recovered from GitHub Actions:
- Baseline APK from Run #1787 (noon-release-apk, Artifact ID 16564191317).
- Batch 3 APK from Run #1806 (noon-release-apk, Artifact ID 16573595681).

The user also confirmed that both APKs were run on the same physical phone. This resolves the outstanding question recorded during the later review of Round 6: the screenshots were not from substitute builds or unrelated versions.

### 31.1 Final Round 6 determination

**Round 6 is FULLY CLOSED.** Its controlled-comparison exit condition is satisfied by the user's confirmation that the exact recovered original artifacts were compared on the same device, with the before/after screenshots already documented in Section 25.

The authoritative observed result remains:
- Baseline #1787: +, −, and playlist_add are faint but visible.
- Batch 3 #1806: those same three glyphs are completely absent.
- The pre-existing low-contrast symptom is distinct from the new complete-disappearance regression.

No further APK installation, rebuild, or same-device comparison is required for Round 6. The different APK signing certificates do not invalidate this completed comparison; they only explain why the APKs could not be installed as in-place updates and why sequential testing would require separate installation handling.

### 31.2 Round 7 handoff

Round 6 now provides the differential physical-device evidence needed by Round 7. Round 7 remains OPEN and must reconcile:
1. the exact Baseline-versus-Batch-3 visual difference confirmed above;
2. the unchanged control declarations and the changed Material import;
3. the Batch 3 runtime color/identity findings from Round 4; and
4. the exact framework/package source behavior established in Round 5.

The unexecuted paired diagnostic added during Round 7 is not automatically a mandatory gate. Round 7 must assess whether the existing Round 4 runtime evidence, Round 5 source evidence, and now-confirmed Round 6 artifact comparison are sufficient to prove the differential cause. If not, it must identify the smallest remaining diagnostic needed. Do not add further tests merely to duplicate already-established evidence.

No production code, dependency, theme, or UI change is authorized by this closure.

## 32. Current authoritative status

This section supersedes earlier interim status summaries where they described Round 6 as awaiting physical-device confirmation.

- Rounds 1–6: **Formally closed**
- Round 7: **Open — differential root-cause analysis**
- Round 8: Pending Round 7 closure
- Batch 3: **Open**
- Production code/dependencies/UI changes: **None**
- Temporary paired diagnostic test: **Present but unexecuted; necessity to be assessed in Round 7**
- Production fix: **Not implemented**

## 33. Update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Round 6 final confirmation | User confirmed that the two comparison screenshots are from the exact original Baseline #1787 and Batch 3 #1806 APK artifacts, run on the same physical phone. Fully closed Round 6; removed the need for further physical-device comparison; handed the confirmed differential evidence to Round 7. |

## 34. Round 7–8 final outcome and investigation closure — 2026-12-12

This section supersedes all earlier interim status summaries in this document and records the final verified disposition.

### 34.1 Approved correction

The approved production correction is confined to three `material_ui.IconButton` instances in `lib/features/editor/exam_editor_page.dart`:

- Font-size decrement: `Icons.remove`
- Font-size increment: `Icons.add`
- Question-template picker: `Icons.playlist_add`

Each receives the active `Theme.of(context).colorScheme.onSurfaceVariant` as its explicit `color`.

Production implementation commit:
`6b8f2ed28fbd3af79dc5faa69b2a83ac9e328746`

No compatibility bridge, global theme, dependency, layout, callback, or other production file was changed.

### 34.2 Regression test and CI correction

The focused regression test is in:
`test/dark_mode_icon_visibility_diagnostic_test.dart`

It exercises the actual editor route in light and dark modes and checks all three icons' resolved foreground color and opacity.

A local deprecation suppression was added only at the test's compatibility-bridge invocation, with an explanatory comment. The bridge remains in the test to preserve the production theme topology being reproduced.

Test correction commit:
`09f52c113e9cf04d8bf5b454f747081b85a0413b`

### 34.3 Authoritative successful CI

- Run #1834: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934973686
- Verified head commit: `09f52c113e9cf04d8bf5b454f747081b85a0413b`
- Analyze: **passed**
- Test: **passed**
- Release APK build: **passed**
- Release APK artifact upload: **passed**

Artifact details:
- Name: `noon-release-apk`
- Artifact ID: `16599833342`
- Size: 39,123,407 bytes
- SHA-256: `a2b1b3cb23a2318106dce3663bbfe8aa3028c8ae649fb1d72f910d78e9a0b961`
- Expiry: 2026-12-26 05:18:16 UTC

Run #1833 failed only because the test referenced a deprecated bridge without a local suppression; the subsequent test-only correction is included in #1834, which passed every required job step. Runs #1831 and #1832 were superseded/cancelled by later pushes and are not authoritative.

### 34.4 Physical-device result

The user installed and tested the successful #1834 build on the physical phone and explicitly reported that the result was successful.

This completes the previously outstanding device-verification and user-acceptance gates. The fix is accepted.

### 34.5 Final status

- Rounds 1–6: **Closed**
- Round 7: **Closed — differential root cause proven**
- Round 8: **Closed — correction implemented, CI-verified, device-tested, and accepted**
- Batch 3 dark-mode icon disappearance regression: **Resolved**
- Batch 3 icon-visibility investigation: **CLOSED**
- Pre-existing grade/font-label low-contrast issue: **Not changed; remains explicitly out of scope**

No further work is required for this icon-disappearance regression. Do not reopen it unless new contradictory evidence or a new regression appears.

## 35. Final update log

| Date | Round | Update |
|---|---|---|
| 2026-12-12 | Final closure | Recorded approved three-widget foreground correction, regression test, successful CI #1834 including analysis/tests/APK build/artifact upload, artifact SHA-256, and user's successful physical-device test. Closed Round 7, Round 8, and this Batch 3 icon-visibility investigation. |

