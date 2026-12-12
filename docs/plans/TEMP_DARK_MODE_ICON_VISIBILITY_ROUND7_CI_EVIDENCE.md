# Round 7 CI Evidence Addendum — Dark-mode Icon Visibility

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `feature/settings-oneui8-batch-2`
- Date: 2026-12-12
- Parent investigation: [TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md](./TEMP_DARK_MODE_ICON_VISIBILITY_INVESTIGATION.md)

## CI execution

- Workflow run #1828: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/48934189244
- Job ID: `150503423315`
- Diagnostic test commit: `5477d08aed6a0a9be14f63d9de8adc71597ecd70`
- Analyze: passed.
- Test: passed; 70 tests passed.
- Release APK build: failed during Gradle dependency resolution.
- Release APK upload: skipped.

## Paired runtime evidence

The paired test placed Flutter's IconButton and material_ui's IconButton under the same dark MaterialApp and the same MaterialUiCompatibilityBridge.

Captured output:

```text
ICON_BUTTON_DIFFERENTIAL brightness=Brightness.dark
inheritedColor=Color(alpha: 1.0000, red: 1.0000, green: 1.0000, blue: 1.0000)
inheritedIsFlutterDefaultDark=true
flutterFinalColor=Color(alpha: 1.0000, red: 0.7647, green: 0.7765, blue: 0.8118)
flutterFinalOpacity=1.0
materialUiFinalColor=Color(alpha: 1.0000, red: 1.0000, green: 1.0000, blue: 1.0000)
materialUiFinalOpacity=1.0
```

Interpretation:
1. Both buttons receive the same opaque white inherited IconTheme color.
2. Flutter recognizes it as its own dark-theme default icon color and resolves the final foreground to `ColorScheme.onSurfaceVariant`, RGB(195,198,207).
3. material_ui does not recognize that Flutter-owned color as its own package default sentinel and preserves white as the final foreground.
4. Both final opacities are 1.0; this is not an opacity-zero or faded-glyph problem.

This runtime result confirms the cross-library default-color identity mismatch previously identified from source inspection. In the editor, the target controls sit on a white surface. Therefore, the material_ui white foreground disappears while the baseline Flutter foreground remains faint but visible.

## Build failure classification

The APK build failed because Maven Central returned HTTP `429 Too Many Requests` while Gradle resolved Kotlin dependencies, including `kotlin-gradle-plugins-bom:2.2.20` and `kotlin-stdlib:2.3.20`. Gradle retried and received the same rate-limit response. This is an external dependency-resolution failure, not a Dart analysis or test failure. No APK was produced by Run #1828.

Sonatype documents HTTP 429 as a rate-limit response and recommends reducing repeated direct downloads and using dependency caching: https://central.sonatype.org/faq/429-error/.

## Round 7 determination

**Round 7 is closed: differential root cause proven.**

The Batch 3 editor import substitution from Flutter Material to material_ui selects a different IconButton implementation. The compatibility bridge supplies Flutter's dark-mode white IconTheme. Flutter's identity sentinel recognizes that inherited color as its own default and substitutes the M3 onSurfaceVariant color; material_ui's separate identity sentinel does not match, so white remains the foreground. Against the editor's white control surface, this produces complete glyph disappearance.

The original same-device screenshots from the exact Baseline #1787 and Batch 3 #1806 APKs confirm the real-device before/after symptom. The paired CI test proves the framework/package differential mechanism.

Limitations:
- The paired test is a widget-level runtime test, not a physical-device pixel test.
- Run #1828 did not produce an APK because of the Maven Central 429 response.
- No production code, dependency, theme, or UI file was changed. The diagnostic addition is test-only.
- This root-cause closure does not authorize a production fix or close Batch 3.

## Next phase

Round 8 is next: produce the smallest safe correction recommendation, scope boundaries, rollback approach, and automated/device acceptance criteria. No implementation is included in this addendum and no production change is authorized.
