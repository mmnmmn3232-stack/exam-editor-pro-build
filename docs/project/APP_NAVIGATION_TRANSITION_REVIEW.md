# App Navigation & Transition Review

Branch: `fix/question-reflow-grade-grid-drag-drop`

## Scope

Read-only source review of navigation between Home, Editor, Settings, and editor sub-pages. No application code was changed. No build, tests, emulator, or device run was performed.

## Source findings

1. `lib/app/exam_editor_app.dart`
   - `MaterialApp` does not define an app-wide `pageTransitionsTheme`, custom route factory, `onGenerateRoute`, or navigation observer.
   - Theme changes rebuild the `MaterialApp` through `ValueListenableBuilder`; no runtime evidence was collected to determine whether this contributes to any visible transition issue.

2. `lib/features/exams/exam_home_page.dart`
   - Opening a newly created exam, opening an existing exam, importing a selected PDF, and opening Settings all use `Navigator.push(MaterialPageRoute(...))`.
   - The Android/system PDF picker is opened before the import Editor route is pushed. This preserves the agreed system-picker boundary.
   - Home has a custom status/navigation bar overlay style.

3. `lib/features/editor/exam_editor_page.dart`
   - Question editing, question management, and sheet settings are opened using `MaterialPageRoute`.
   - The Editor has a separate status/navigation bar overlay style.
   - `PopScope` currently blocks back navigation during the initial PDF import and exits zoom mode before allowing the route to pop.

4. `lib/features/settings/settings_page.dart`
   - Settings is a normal `Scaffold` route and does not define a custom transition or system overlay style.

5. `lib/features/editor/exam_management_pages.dart`
   - The inspected management/settings sub-pages do not introduce additional route transitions; they return values or invoke callbacks.

## Assessment

- Navigation currently relies on Flutter's default Material route transition behavior at every inspected route boundary. There is no single app-wide transition policy.
- The previous route remaining visible during part of a push/pop animation can be normal route-transition behavior. It is not, by itself, proof of a rendering defect.
- Home and Editor explicitly configure different system-bar appearances, while Settings does not set its own overlay style. This is a plausible source of inconsistent system-bar appearance during route changes, but it requires device verification.
- The inspected destination screens use opaque Scaffold surfaces or the theme's opaque scaffold background by default. No explicit transparent route was found in these paths.
- Source review alone cannot establish whether the reported overlap, flash, or abrupt movement is caused by route animation, system-bar handoff, layout insets, or device rendering.

## Recommended implementation direction (not yet applied)

1. Define one app-wide transition policy rather than changing each route independently.
2. Use a restrained, short transition with an opaque destination surface; avoid a transition that intentionally exposes or scales the previous screen.
3. Keep system status/navigation bar treatment consistent across Home, Editor, and Settings, without changing the app's palette or screen designs.
4. Keep the Android/system file picker outside the app's route-transition abstraction.
5. Preserve the existing navigation results, back behavior, PDF import lifecycle, and Editor sub-page callbacks.
6. Verify push, pop, rapid repeated taps, theme changes in Settings, system bars, and PDF picker cancellation on a physical Android device before calling the issue resolved.

## Decision still required

The exact transition style and duration are not selected by this review. A restrained fade-through transition (approximately 180–220 ms) is a candidate, not an approved design decision.

## Verification boundary

This document records static source findings only. No runtime behavior, animation smoothness, compile status, or device-specific rendering has been verified.
