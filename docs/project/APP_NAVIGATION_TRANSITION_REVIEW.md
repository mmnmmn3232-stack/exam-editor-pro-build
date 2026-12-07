# App Navigation & Transition Review

Branch: `fix/question-reflow-grade-grid-drag-drop`

## Scope

Read-only source review of navigation between Home, Editor, Settings, and editor sub-pages. The approved transition policy has now been implemented in source. No build, tests, emulator, or device run was performed.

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

## Approved implementation and source changes

The user approved a restrained Fade-through transition at approximately 180–220 ms. The implementation uses 200 ms for both forward and reverse route transitions.

Implemented:
1. Added `lib/app/app_page_route.dart` with a shared `AppPageRoute<T>` (200 ms forward/reverse) and a fade-through page transition builder. The outgoing page fades away first; the incoming page fades in afterward, without slide or scale movement.
2. Registered the transition builder in both light and dark `ThemeData` in `lib/app/exam_editor_app.dart` for Android.
3. Replaced the inspected Home and Editor `MaterialPageRoute` uses with `AppPageRoute`, preserving route result types, callbacks, and existing back behavior.
4. Updated Settings' system overlay configuration so its status-bar icon contrast follows the active light/dark theme and its bottom navigation bar uses the same dark surface treatment as Home and Editor.
5. The Android/system PDF picker remains outside the app route abstraction and is still opened before the Editor route.

No palette, screen layout, or content changes were made.

## Device verification still required

Verify on a physical Android device:
- Home → Settings and back.
- Home → create/open Editor and back.
- Editor → question management, question editor, and sheet settings and back.
- Rapid repeated taps and back gestures.
- Light/dark theme changes in Settings.
- Status and navigation bar appearance during transitions.
- PDF picker cancellation, successful selection, and import failure.

Do not mark the visual issue resolved until this device verification is complete.

## Additional PDF lifecycle hardening

After the static review, three failure paths were tightened:

1. The Home PDF picker/import launcher now catches picker and route-launch exceptions and reports them through the Home screen instead of allowing an uncaught async error. Its existing `finally` block always clears the upload-in-progress state.
2. Generic PDF import now disposes the text-extraction document if opening the renderer fails, snapshots the rendered page count before closing the renderer, and no longer queries the renderer after close.
3. A failed page-image PNG encoding is now a hard import failure. The import cannot silently succeed with an omitted visual background.

These changes do not alter PDF text extraction, page rendering scale, document serialization, or save semantics.

## Verification boundary

This document records source changes only. No runtime behavior, animation smoothness, compile status, automated test result, or device-specific rendering has been verified. The next CI run is expected to generate the Android scaffold, launcher icons, set the Android display name to **نُون**, run analysis/tests, and build a release APK.
