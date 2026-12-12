# Round 8 — Root-Cause Correction Recommendation and Acceptance Criteria

- Project: Exam Editor Pro
- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `feature/settings-oneui8-batch-2`
- Date: 2026-12-12
- Investigation parent: [TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md](./TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md)
- Round 7 evidence: [TEMP_DARK_MODE_ICON_VISIBILITY_ROUND7_CI_EVIDENCE.md](./TEMP_DARK_MODE_ICON_VISIBILITY_ROUND7_CI_EVIDENCE.md)

## 1. Decision

**Recommended correction: explicitly provide the foreground color on only the three affected material_ui IconButton instances in `lib/features/editor/exam_editor_page.dart`.**

Use the active Material 3 color scheme:

```dart
color: Theme.of(context).colorScheme.onSurfaceVariant,
```

Apply that property to:
1. Font-size decrement `Icons.remove`.
2. Font-size increment `Icons.add`.
3. Question-template `Icons.playlist_add`.

Do not change the `Icon` widgets, callbacks, constraints, padding, visual density, surrounding Row/Container layout, editor surface, theme definitions, or compatibility bridge.

## 2. Why this is the smallest safe correction

Round 7 demonstrated that the inherited dark-theme IconTheme color is opaque white. The material_ui IconButton incorrectly retains it because its package-local identity sentinel does not recognize the Flutter-owned inherited default color.

The material_ui IconButton API provides a widget-level `color` property. The API documents this as the color used for the icon when enabled, and the IconButton resolution order gives the widget property precedence over IconButtonTheme and IconTheme. Setting it explicitly bypasses the faulty inherited-default identity decision for these three instances without changing global theme behavior.

The proposed value, `Theme.of(context).colorScheme.onSurfaceVariant`, is the same semantic color Flutter's baseline IconButton selected in the verified differential test:
- Dark theme: RGB(195,198,207), restoring the baseline's faint-but-visible appearance.
- Light theme: the active light ColorScheme onSurfaceVariant, preserving the existing light-theme semantic color.

This intentionally restores the pre-existing baseline appearance; it does not attempt to solve the separately excluded low-contrast issue.

API reference: https://pub.dev/documentation/material_ui/latest/material_ui/IconButton-class.html

## 3. Why not change the compatibility bridge

The bridge exists to support legacy Flutter Material subtrees under the modern material_ui application theme. Altering its inherited IconTheme would affect every legacy widget below it, not just these three editor controls. That is a wider blast radius than required and risks regressions in third-party widgets and other editor controls.

Do not change:
- `MaterialUiCompatibilityBridge`.
- `AppTheme.lightTheme` or `AppTheme.darkTheme`.
- `IconTheme` globally.
- `IconButtonTheme` globally.
- material_ui version, package source, or dependency lock.
- the import migration across the editor page.

A prefixed Flutter IconButton for the three instances is a technically viable fallback, but is not preferred: it reintroduces mixed widget implementations into the migrated page when the material_ui widget already exposes a direct, documented foreground override.

## 4. Scope of the authorized implementation, if approved

Expected production change:
- One file only: `lib/features/editor/exam_editor_page.dart`.
- Three additions of the explicit `color` property.
- No other production file changes.

Expected test change:
- Convert the temporary diagnostic evidence into focused regression assertions, preferably in the existing editor/widget test structure.
- Assert the three target buttons resolve to the active `colorScheme.onSurfaceVariant` in both light and dark modes.
- Keep tests for the actual editor navigation path, not only a synthetic isolated button.
- Remove temporary debug printing and private Flutter/material_ui constants imports when no longer needed. Retain a stable regression test that fails if the inherited white foreground returns.

The user approved this recommendation on 2026-12-12. The implementation below was applied within the approved scope.

## 5. Acceptance criteria

### Automated

1. Flutter analyze passes with no new warnings or errors.
2. All existing tests pass.
3. The actual editor route test finds all three target controls in light and dark modes.
4. In both modes, each enabled target IconButton's effective foreground equals the active `Theme.of(context).colorScheme.onSurfaceVariant`.
5. The three controls retain their original callbacks and behavior:
   - decrement reduces font size by one within the existing 12–28 range;
   - increment increases font size by one within the existing 12–28 range;
   - question-template button still opens the same picker.
6. Existing disabled behavior at font-size boundaries remains unchanged.
7. Existing dimensions and layout remain unchanged: compact density, zero padding, 24×28 constraints for the font-size buttons, and the existing toolbar layout.
8. No exceptions or framework errors occur in either theme.
9. Release APK build and artifact upload succeed. If Maven Central again returns HTTP 429, classify it as external dependency resolution, retry after rate-limit recovery, and do not mark the build as a source failure.

### Physical-device

Install the newly built APK and verify on the same Samsung device used for the original comparison:

- Light mode: all three icons visible.
- Dark mode: all three icons visible on the white editor surface.
- The grade value and font-size label retain their existing pre-fix appearance; do not bundle a contrast redesign.
- No change to button spacing, sizing, alignment, tap targets, or surrounding white editor surface.
- Verify increment/decrement and template-picker actions.
- Verify min/max disabled states.
- Capture comparable screenshots in both themes.

### Regression boundary

The fix must not alter:
- any other IconButton in the application;
- the global dark theme or light theme;
- the compatibility bridge;
- other legacy Material widgets;
- the disabled image-insertion button's intentional faded state;
- the existing grade/font-label low-contrast issue.

## 6. Rollback

The production correction is intentionally isolated to three widget properties in one source file. If any acceptance criterion fails, revert the single implementation commit. No data migration, storage change, dependency change, or persisted-state migration is involved.

## 7. Build and verification sequence after approval

1. Apply only the three explicit color properties.
2. Add/adjust focused tests for both theme modes and all three controls.
3. Run formatting and static analysis.
4. Run the full test suite.
5. Build the release APK and retain the exact artifact/run identity.
6. Install and inspect the APK on the user's Samsung device in light and dark modes.
7. Compare screenshots against the original Baseline #1787 and Batch 3 #1806 evidence.
8. Report the exact changed files, commit, CI run, test results, APK hash, and device result.
9. Only after the user accepts the verified result should Batch 3 closure be considered.

## 8. Final recommendation status

**Round 8 implementation in progress — recommendation approved.**

- Root cause: proven in Round 7.
- Proposed correction: explicit per-widget `onSurfaceVariant` color on the three affected buttons.
- Expected production scope: one file, three property additions.
- Global theme/bridge/dependency changes: not recommended.
- Implementation: applied; CI verification pending.
- Batch 3: remains open.
- User decision: approved.


## 9. Approved implementation record — 2026-12-12

The user approved the recommendation. The following changes were committed to the build repository only:

### Production
- File: `lib/features/editor/exam_editor_page.dart`
- Commit: `6b8f2ed28fbd3af79dc5faa69b2a83ac9e328746`
- Added `Theme.of(context).colorScheme.onSurfaceVariant` as the explicit `color` on exactly the three approved material_ui IconButton instances: font-size decrement, font-size increment, and question-template picker.
- No theme, bridge, dependency, layout, callback, or other production file was changed.

### Regression test
- File: `test/dark_mode_icon_visibility_diagnostic_test.dart`
- Commit: `1b5994a4a6be1b9c8c7f6a19d4dccea8d6d3f1d8`
- Replaced temporary paired debug logging/private-constant diagnostics with focused assertions against the actual editor navigation path.
- The test checks all three icons in light and dark modes, requiring their resolved IconTheme foreground to equal the active `colorScheme.onSurfaceVariant` and opacity to remain 1.0.

### CI
- Run #1832: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934797156
- Head commit: `1b5994a4a6be1b9c8c7f6a19d4dccea8d6d3f1d8`
- Status at documentation update: pending; no job result available yet.
- Run #1831 for the production-only commit was automatically cancelled when the immediately following test commit superseded it. Run #1832 is the authoritative verification run.

Physical-device verification is still required after a successful release APK build. Batch 3 remains open until that verification and user acceptance.

## 10. Final verification and user acceptance — 2026-12-12

**Round 8: CLOSED — correction verified and accepted.**

### CI #1834

- Run: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934973686
- Run number: #1834
- Head commit: `09f52c113e9cf04d8bf5b454f747081b85a0413b`
- Job `verify`: **success**
- Analyze: **passed**
- Test: **passed**
- Build APK: **passed**
- Upload release APK: **passed**

The test's compatibility-bridge deprecation diagnostic was suppressed locally at the bridge invocation only, with an explanatory comment. The bridge remains in the test because it reproduces the production theme topology; no production behavior was changed by this test-only adjustment.

### Uploaded release artifact

- Artifact: `noon-release-apk`
- Artifact ID: `16599833342`
- Size: 39,123,407 bytes
- SHA-256: `a2b1b3cb23a2318106dce3663bbfe8aa3028c8ae649fb1d72f910d78e9a0b961`
- Expires: 2026-12-26 05:18:16 UTC

### Physical-device verification and acceptance

The user installed and tested the successful build on the same physical phone and reported: **the result is successful**. This is the authoritative user-reported device acceptance for this correction.

Therefore:
- The three affected icons are confirmed restored in the tested build.
- Automated analysis, tests, APK build, and artifact upload all passed.
- Physical-device verification is complete by user confirmation.
- The approved fix remains limited to the three explicit per-widget foreground colors.
- The pre-existing low-contrast issue remains out of scope and was not bundled into this correction.

### Final disposition

- Round 7 root cause: **proven and closed**.
- Round 8 correction: **implemented, CI-verified, device-tested, and accepted**.
- Dark-mode icon disappearance regression introduced by Batch 3: **resolved**.
- Batch 3 icon-visibility investigation: **CLOSED**.

