# UI Follow-up Progress — 2026-12-04

## Scope
Implement the requested UI corrections following the user's successful phone test of the preceding APK. Preserve previously verified grade behavior. Preserve all previously verified grade behavior. Do not merge this branch before CI and the user's phone verification.

## Accepted changes
1. Question editor: compact the font-size control so its text-fields (TT) icon remains inside the control boundary; reduce spacing and control widths without changing the equal-width split between font-size and grade fields.
2. Question editor: restore Arabic grade-field direction to RTL and right alignment; English remains LTR.
3. Question management: move the add-question action to the right side and show only the plus icon, with no text label.
4. Home action menu: position the plus button on the right; remove only the visible legacy-import menu item while retaining its implementation/service and all existing database data; arrange actions top-to-bottom as Settings, Upload file, Create new exam (Create is closest to the plus button).

## Implementation
- `lib/features/editor/exam_editor_page.dart`: compacted font-size controls; grade direction now follows the selected language.
- `lib/features/editor/exam_management_pages.dart`: replaced extended add-question FAB with icon-only FAB and explicit right-side placement in RTL.
- `lib/features/exams/exam_home_page.dart`: right-side action menu; reordered menu actions; removed only the legacy-import menu entry. The legacy import method and service remain in source and database untouched.

## Additional requested corrections (2026-12-04)
5. Grade field border now uses the same rounded 16px outline style as the font-size control.
6. The font-size and grade controls follow the exam language: Arabic keeps font-size on the right and grade on the left; English reverses this order.
7. The question editor now has only the top app-bar check and X icons; the bottom save button and the word 'حفظ' beside the check have been removed.
8. Check opens a save-confirmation dialog; X opens a cancel-confirmation dialog. Both require explicit confirmation before closing the editor.

## Verification gates
- [x] Isolated branch created from tested grade-fix head `3b46e2a686d40728d5d9c5e48e5a63dca900ea68`.
- [x] Three source files updated.
- [x] Question editor updated for rounded grade border, language-dependent control order, icon-only top actions, and save/cancel confirmations.
- [ ] Review exact diff and confirm no unrelated changes.
- [ ] Run formatter/analyzer/tests and build APK through GitHub Actions. The workflow is configured for `workflow_dispatch` on this feature branch; automatic `push`/`pull_request` runs are limited to `main`, so a manual workflow dispatch is required.
- [ ] User verifies on phone: TT inside border, compact spacing, rounded grade field, Arabic/English control order, save/cancel confirmations, add-question plus on right, and home menu order/position.
- [ ] No merge until CI passes and phone verification is reported by the user.

## Branch
`fix/question-editor-layout-and-home-actions`


## CI dispatch note
The workflow file `.github/workflows/flutter-ci.yml` confirms that feature branches do not automatically start a run on push or pull request. The workflow must be started manually from Actions with this branch selected. No CI result or new APK is claimed yet.
