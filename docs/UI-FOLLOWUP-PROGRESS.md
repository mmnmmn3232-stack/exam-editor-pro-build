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


## Exam editor screen polish (2026-12-04)
- The status bar and exam title bar are visually separated using two close charcoal tones; the title bar matches the Android bottom navigation bar, has a subtle lower border/radius, and is slightly taller.
- The title remains centered and displays the exam title when present, otherwise the neutral placeholder "اسم الامتحان". The pre-creation exam-name entry flow is intentionally not changed pending the user's later explanation.
- Page management is accessed from one vertical three-dot menu; it contains text actions only: "إضافة ورقة" and "حذف الورقة". The add action remains disabled at the three-page limit, and delete retains its existing confirmation.
- The page strip uses a calm pale blue-grey background with a muted slate-blue selected tab instead of a strong red.
- Existing page dimensions, paper template, page content, and editing actions are unchanged.

## Verification for this round
- [x] Existing source already contained centered dynamic exam title and the single three-dot page-management menu with text options; these were checked and retained.
- [x] Header/status/navigation colors and visual separation polished.
- [x] Page-tab colors softened to a modern blue-grey palette.
- [ ] Run GitHub Actions manually on this feature branch and inspect the resulting APK.
- [ ] User verifies the updated header, menu, and page tabs on the phone.


## Homepage title refinement (2026-12-04)
- Replaced the homepage AppBar title "محرر الامتحانات" with "إمتحاناتي" (English: "My Exams").
- Centered the title explicitly, independent of RTL/LTR layout direction.
- Styled the header with a deep slate background, high-contrast bold title, increased toolbar height, subtle border, rounded lower corners, and elevation/shadow to distinguish it from the system status area and page content.
- No homepage actions, exam-list behavior, database behavior, or create/upload flows were changed.
- [ ] Build and visually verify on the user's phone.


## Initial-release exam creation and Yemen basic curriculum (2026-12-04)
- Replaced immediate placeholder exam creation with a required-details dialog after the language choice.
- Initial release scope is limited to basic grades 1–9. Secondary grades are intentionally excluded.
- Grade-to-subject mapping follows the owner-provided curriculum list: grades 1–3 have five subjects; grade 4 adds Social Education; grades 5–6 list History, Geography, and National Education separately; grades 7–9 additionally include English.
- The subject selector remains unavailable until a grade is selected and then displays only that grade's mapped subjects.
- Creation requires grade, subject, unique non-empty exam name, semester, and academic year. No document is saved and the editor is not opened until validation succeeds.
- The entered exam name is used as the document display name and exported PDF filename. Subsequent exports use the current title.
- The selected grade is preserved in the document when the editor saves; semester and academic year are stored in sheet settings.
- Added case-insensitive duplicate-title checking against saved exam records.
- No build, workflow dispatch, APK generation, or merge was performed.

## Monthly tests and semester exams (2026-12-04)
- Added an explicit document-type choice before entering the document details: monthly Test or semester Exam.
- Both types require grade (initial release grades 1–9 only), grade-specific subject, unique non-empty name, and year.
- Monthly tests require a month and calendar year; semester exams require first/second semester and academic year.
- Document type and monthly test month are persisted as independent document metadata in the existing JSON payload; legacy documents without these fields continue to load as semester exams.
- The same document title remains the editor display name and PDF filename. New names containing filesystem-reserved filename characters are rejected instead of silently rewritten, preserving the entered filename.
- The home plus menu is explicitly positioned on the physical right edge in both Arabic and English layouts.
- No secondary grades were added. No paper dimensions, official template, question/page operations, legacy import service, or existing database records were changed.
- [ ] Run formatter/analyzer/tests and release APK build using GitHub Actions.
- [ ] User verifies both creation paths, PDF filename, and all approved UI details on the phone.
- [ ] Do not merge before CI success and user phone verification.

## Analyzer corrections after CI run 1308 (2026-12-04)
- Replaced the four deprecated `DropdownButtonFormField.value` initial selections with `initialValue`; the selected grade, subject, month, and semester state and their `onChanged` handlers remain unchanged.
- Removed the unreferenced private `_ExamLanguageChoice` widget; it had no call sites and was not part of the active language-selection flow.
- Simplified the PDF export filename interpolation without changing the resulting filename.
- Changes committed on `fix/question-editor-layout-and-home-actions`:
  - `97e69c6a6f76fb608623061f6bf8b801c400ea50` — PDF filename interpolation cleanup.
  - `fd2c90082bd42142d8a098ebbe5c04a54b8b9a12` — dropdown initial values and unused widget removal.
- CI run 1308 correctly checked the previous head `bcc8fa4a9a5ac7458da10506a6319aaa30740d02` and failed at Analyze; tests and APK build were skipped. The analyzer corrections are now committed, but remain unverified until a new workflow run completes.
- [ ] Run formatter/analyzer/tests and build APK on the updated feature branch.
- [ ] User installs and verifies the resulting APK.
- [ ] Do not merge before successful CI and the user's phone verification.

## CI run 1309 — test failure diagnosis and correction (2026-12-04)
- Workflow run 1309 checked the correct branch head `7a080cd576cd4b193bc7906ab28a90bef7c4970d`.
- Flutter analysis passed with `No issues found!`.
- Tests reported 47 passed and 1 failed. The only failure was `editor renders the supplied Yemen A4 exam background` at `test/widget_test.dart:26`; the finder expected Flutter's `Image` widget for `assets/images/official_exam_template_v2.png`.
- Root cause: `exam_paper_template.dart` imported `material_ui.dart` unprefixed, causing its `Image` symbol to shadow the Flutter Material `Image` type that the widget test inspects.
- Correction committed: added a prefixed Flutter Material import and explicitly used `flutter.Image.asset` / `flutter.Image.file` for the official background and logo. Rendering behavior and asset paths are unchanged.
- Correction commit: `ad1d2b0682e1e789e7b53dcd2b2bb60855b9e5da`.
- Run 1309 produced no APK because the test step failed; Build APK and Upload APK were skipped and the run had no artifacts.
- [ ] Start a fresh full CI run against the correction commit; confirm Analyze, all tests, APK build, and artifact upload.
- [ ] User installs and verifies the APK on the phone.
- [ ] Do not merge before successful CI and the user's phone verification.

## UI corrections from phone screenshot — delete dialog and notices (2026-12-04)
- Updated `_deleteCurrentPage` confirmation dialog in `lib/features/editor/exam_editor_page.dart`:
  - Forces right-to-left direction regardless of the app language.
  - Aligns the title "حذف الصفحة" to the right.
  - Uses an explicit RTL action row: "إلغاء" first on the right, then "حذف" on the left.
  - Keeps the existing confirm/cancel return values and delete behavior unchanged.
- Added a shared editor notice SnackBar builder and routed all existing editor-page notices through it:
  - Floating, centered horizontal capsule with dark background and fully rounded ends.
  - Content width follows the message's intrinsic width, constrained to the available screen width.
  - Small bottom offset (18 logical pixels), transparent SnackBar surface, white text, 3-second duration.
  - Existing notice messages and success/error conditions are retained.
- Commits: dialog/notices `25cfbf72fe00440ef54a8d371fcc312cc49b2e57`; call-site correction `8b3a42a0385518aad691d929b3ad19ec72887704`; explicit RTL action row `e894e34d830148c8b022d1a0a90de65e7b6e9672`.
- [ ] Run Flutter analysis, tests, and APK build against the updated branch head.
- [ ] User verifies the dialog order/alignment and notice placement/width on the phone.
- [ ] Do not merge before CI passes and user approval.

## CI run 1310 — analyzer failure and correction (2026-12-04)
- Run: `47227928421`, branch `fix/question-editor-layout-and-home-actions`, tested commit `ca5db2ea482832d34b473228153cd904cce3ce4d`.
- The Analyze step failed before tests/build. The sole reported issue was an informational deprecation promoted to failure: importing `package:flutter/material.dart` directly is deprecated in this project; use `package:material_ui/material_ui.dart`.
- Correction: changed the prefixed import in `lib/widgets/exam_paper_template.dart` from Flutter Material to the project's `material_ui` package. Kept the explicit `flutter.Image.asset/file` references through the alias so the widget test can identify the package's exported Image widget without a deprecated import.
- Correction commit: `263e3e1c4dedf945631cbad2eccb8b15814a64be`.
- Run 1310 produced no APK: Analyze failed; Test and Build APK were skipped; no artifacts were uploaded.
- [ ] Run full CI against the correction commit and verify Analyze, tests, APK build, and artifact upload.
- [ ] User installs and verifies the APK on the phone.
- [ ] Do not merge before successful CI and user's phone verification.


## Phone feedback — six UI correction groups (2026-12-04)
The owner supplied six groups of phone-test corrections. The clarified save/cancel dialog layout is part of group 6 (not a seventh group):
- Arabic question editor: check and X remain at the far left; reverse their order so check is the outermost-left icon. English: keep both at the far right and reverse their order so check is the outermost-right icon.
- Both confirmation dialogs stay centered. In Arabic and English alike, title/message are right-aligned; Save / Cancel changes are on the left; Back / Continue editing are on the right.
- Group 1: visually separate the homepage and exam-page title bars from the system status area while retaining the existing charcoal palette.
- Group 2: align Settings and Upload file to the physical right edge; label the create action "إنشاء جديد".
- Group 3: restore the former modern language-choice cards; modernize document-type and details selection with RTL layout; auto-generate the document name from type, subject, grade, period, and year; support duplicate-document choices; allow editing document metadata from the home list.
- Group 4: retain the separate three-dot page-management menu; correct mixed Arabic/Latin title direction so text such as "محمد2" is not reordered.
- Group 5: confirm before deleting a question and update the management list immediately after confirmation.
- Group 6: correct question-editor check/X placement and both centered confirmation dialogs as specified above.
- Preservation: no edits are permitted to the official paper template, its dimensions, artwork, or template behavior.

### Implementation progress
- [x] Group 5: ExamQuestionsPage now asks for deletion confirmation and removes the deleted logical question from its visible list immediately after confirmation. Parent document deletion/save callback is retained.
- [x] Group 6: question-editor app-bar check/X action order reversed; both confirmation dialogs now force RTL layout, right-align title/message, and place the non-destructive action on the right and Save / destructive action on the left. Dialog centering is retained.
- [ ] Groups 1–4 remain to be implemented and verified.
- [ ] Add focused widget tests for the changed dialogs and question deletion.
- [ ] Run GitHub Actions analysis, tests, and APK build; inspect the resulting artifact.
- [ ] Owner phone verification required before considering these corrections complete.
- [ ] Do not merge this branch.


### Follow-up implementation — groups 1, 2, and 4 (2026-12-04)
- [x] Group 1 partial: homepage status-bar area now uses the same charcoal tone as its title bar; the exam editor status-bar tone now matches its title bar. Existing title-bar rounded border/elevation treatment is retained.
- [x] Group 2 partial: homepage action-menu items now align to the physical right in RTL; the create action label is now "إنشاء جديد" / "Create new". The FAB remains positioned at the physical right for both locales.
- [x] Group 4 partial: exam title text now explicitly follows the exam language direction, preventing Arabic/Latin title fragments from inheriting the app UI direction. The page-management three-dot menu remains separate from PDF/print and save actions; no page-menu behavior was changed.
- [ ] Remaining parts of groups 1–4, especially group 3 (language/type/detail flow, generated naming, duplicate handling, and home metadata editing), are not yet complete.


## Round 1 — top bars on home and exam sheet (2026-12-04)
- Scope: only the visual separation of the home title bar and the exam-editor title bar from the Android status-bar area. No template/widget, paper geometry, or paper-rendering files were edited in this round.
- Home: retained the existing charcoal title/status colors, title typography, toolbar height, shadow and border treatment; introduced an 8 dp visible gap above a separately rounded/elevated title bar, with the system status area preserved through SafeArea.
- Exam editor: applied the same 8 dp separation and rounded/elevated title-bar treatment while retaining its existing charcoal colors, title, navigation, page menu, export, and save actions.
- CI: enabled push-triggered Flutter CI for `fix/question-editor-layout-and-home-actions` so each round can be verified without merging to main.
- Commits: home `81d3c18bc6942d4b5b53f1fcffd356fc79700e1b`; exam editor `dd92150d1abf6ea9888dc7aa270f346af50ea09d`; CI trigger `eadf28efcd50a23a0fa19d3b7b5d261e0426817e`.
- [ ] Confirm Analyze, tests, release APK build, and artifact upload on the round-1 head commit.
- [ ] User must inspect both screens on the phone to confirm the 8 dp separation and retained colors/borders.
- [ ] Round 1 remains open until CI and phone verification pass. Do not start round 2 before closure.

- CI note: the first push-triggered run (`47248949780`) was cancelled while subsequent round-1 commits were still being pushed; it is not a pass or a code failure. This final progress-record commit triggers verification against the complete round-1 branch head.


## Round 2 — homepage action menu physical-right alignment (2026-12-04)
- Scope: homepage floating action menu only; no exam-paper template or editor-paper code touched.
- Forced the action-stack's local layout direction to RTL independently of the selected app language. This keeps Settings, Upload file, Create new, and the add/menu control aligned to the physical right edge in both Arabic and English; labels remain localized. The action stack's right edge aligns with the FAB's right edge.
- Existing label remains "إنشاء جديد" / "Create new"; Settings and Upload file labels and actions are unchanged.
- Commit: `682f59e5ed605f89fe9b405876f14e6880c7443a`.
- [ ] Confirm Analyze, tests, release APK build, and artifact upload for this round.
- [ ] Phone verification will be combined with the other completed rounds; no standalone phone test is required between rounds.
- [ ] Round 2 remains open until CI passes. Do not begin round 3 before the round-2 code and CI checks are complete.


## Initial-release application language scope clarification (2026-12-04)
- The application interface outside an English exam is Arabic-only: settings, home, shared dialogs, and the general application shell remain RTL.
- Removed the app-language selector, application-language preference loader/storage, and the obsolete AppLocale module. The home and settings screens now contain Arabic-only interface strings and fixed RTL layout.
- The exam-language choice during document creation remains available. Exam language is document metadata and remains independent of the application locale.
- Inside an English exam, the exam editor keeps its established English/LTR interface behavior, now driven by that document's `examLanguage` rather than the removed app-language setting. Arabic exams remain RTL.
- Existing English exams remain openable and editable; no English exam records or language metadata are migrated, rewritten, or deleted.
- This scope clarification does not authorize changes to the official paper template, its dimensions, artwork, or rendering behavior. Only the six previously approved UI correction groups may otherwise change the English exam interface.
- [ ] Verify analyzer, tests, and release APK build on this branch head.
- [ ] User verifies both Arabic general screens and an English exam screen on the phone.
- [ ] Do not merge before CI success and user phone verification.

- The exam editor derives its interface direction and localized editor labels from the exam document language, preserving the established English/LTR experience only inside English exams.


## English exam interface protection correction (2026-12-04)
- Removed the application-root Directionality(TextDirection.rtl) wrapper. Arabic RTL remains scoped to the Arabic-only home/settings screens and their own dialogs; the English exam editor retains its own document-language direction boundary.
- Kept the exam editor's language selection tied to the saved document's examLanguage. The prior source-level replacement of AppLocale.text(...) with _examText(...) retains the same Arabic/English string literals; it does not rewrite the English labels or their wording. It prevents removal of the app-language preference from forcing Arabic text inside an English exam.
- No changes were made to the official exam template, English exam records, or their stored language metadata.
- Correction commit: 90326f557ecb7b9a30771d7133607d88f763154c.
- [ ] Inspect exact diff and verify the editor's English/LTR subtree is not overridden by the application shell.
- [ ] Run Analyze, tests, release APK build, and artifact upload against the corrected branch head.
- [ ] User must verify an existing English exam on-device before any merge.
- [ ] Do not merge.


## CI run 1334 — stale AppLocale references (2026-12-04)
- Run 1334 checked commit `0d3c3c728a46f7e25af336d5f44959474639a251` and failed during Analyze with five diagnostics: the removed `lib/app/app_locale.dart` import and unresolved `AppLocale` references in the exam template and widget test. Tests and APK build were skipped.
- The feature branch intentionally removed the application-locale module as part of the Arabic-only application-shell scope. The failure was caused by two stale references, not by the English exam interface itself.
- Corrected the template by removing the unused app-locale import/state pass-through; it had no effect on rendered template output. Removed the obsolete test that manipulated the deleted application-wide locale. Existing tests still cover Arabic/English exam-specific behavior, and the English exam editor remains driven by the document's `examLanguage`.
- The temporary restoration commit `4638b35326ee4c71847a13b33640eee9954ec0ae` was superseded and the removed module was deleted again. Final code correction commits: `c498e61cf96313289574e15180371285fbcbcb5b`, `970173f4468427e6ced5645ca91237fd889f9b67`, and `0ca0c1ac4f3c2e2362196928bd93cd409699b53f`.
- No changes were made to the official paper template artwork, dimensions, English exam labels, English exam records, or document language metadata.
- [ ] Confirm Analyze, all tests, release APK build, and artifact upload on the corrected branch head.
- [ ] User verifies the resulting APK on the phone, including an existing English exam.
- [ ] Do not merge before CI success and user phone verification.


## UI correction round — English exam page direction and integrated top bars (2026-12-04)
- On English exam pages only, the page-tab strip is explicitly RTL and its labels use Arabic `صفحة 1`, `صفحة 2`, etc.; Arabic exam labels remain as before.
- The bottom action row is explicitly RTL in both document languages so `إدارة الأسئلة` is physically right and `تنسيق الورقة` physically left.
- The exam editor toolbar is explicitly RTL even when the exam content is English. Its controls, tooltips, and menu labels are Arabic; the saved exam title and all question content retain their document language. This is scoped to the editor toolbar and does not change the paper template or canvas direction.
- On both the exam editor and homepage, the app bar now fills the status-bar inset with the same background color, removes the top gap and rounded/outlined card treatment, and uses square lower corners with no floating shadow.
- Files changed: `lib/features/editor/exam_editor_page.dart`, `lib/features/exams/exam_home_page.dart`. The official paper template, page dimensions, question rendering, PDF/export logic, exam data, and homepage actions are untouched.
- [ ] Run formatter/analyzer/tests and release APK build on this branch; inspect the diff for scope.
- [ ] User verifies English exam controls/order and both top bars on-device; also confirm the Arabic editor remains unchanged apart from the requested top-bar shape.
- [ ] Do not merge before CI success and phone verification.


## CI run 1340 — homepage AppBar nesting syntax correction (2026-12-04)
- Run 1340 job `144902166259` checked head `2f67210cdc042429ab1094310f138fe1cc1e0a4b` and failed at `flutter analyze`.
- Root cause: one extra closing parenthesis immediately after the homepage `PreferredSize` appBar wrapper prematurely closed `Scaffold`. Consequently, the following valid `floatingActionButtonLocation`, `floatingActionButton`, and `body` arguments were parsed outside the Scaffold constructor, producing cascading analyzer errors through line 424.
- The issue is isolated to the wrapper changed for the square integrated homepage top bar; it is not a Flutter API compatibility issue. The `sort_child_properties_last` item at line 286 is informational and not the cause.
- Removed only the extra delimiter. No homepage actions, app bar styling, exam editor, English/Arabic exam content, paper template, dimensions, or rendering were changed.
- [ ] Verify the new push-triggered CI: Analyze, tests, APK build, and artifact upload.
- [ ] User verifies both top bars and the English exam controls on-device before merge.


## Round 3 — compact, refined top bars after phone verification (2026-12-04)
- Owner confirmed the previous build passed and verified it on-device. New request: reduce the lower height of the exam-editor toolbar and make the homepage header shorter and more modern/distinctive.
- Exam editor: reduce AppBar toolbar height from 68 dp to 56 dp and total preferred height from 76 dp + status inset to 64 dp + status inset. The top/status-bar integration, colors, RTL toolbar order, Arabic toolbar labels, and all actions are retained.
- Homepage: reduce toolbar height from 70 dp to 58 dp and preferred height from 78 dp + status inset to 66 dp + status inset; slightly tighten title typography (23 to 21 sp) and add a restrained 2 dp teal lower accent line to distinguish the header. Status-bar integration, colors, title text, and all homepage actions are retained.
- No paper template, page dimensions, exam content, English exam content, question editor, export, save, or data behavior changed.
- Files changed: `lib/features/editor/exam_editor_page.dart`, `lib/features/exams/exam_home_page.dart`.
- [ ] Verify Analyze, tests, release APK build, and artifact upload on the new head.
- [ ] Owner verifies the reduced lower edge/height on both screens; check that toolbar controls remain comfortably tappable and do not collide with status icons.
- [ ] Do not merge before CI and owner confirmation.


## Round 4 — status-bar overlay coverage and exact header height (2026-12-04)
- User visually verified Round 3 on a phone in light theme. The app-bar surfaces remained dark, but Android status icons rendered dark and low-contrast. Root cause: the AppBar's `systemOverlayStyle` region started below the parent Container's status-inset padding, so it did not cover the actual status-bar area.
- Added an outer `AnnotatedRegion<SystemUiOverlayStyle>` around each complete header Container, including the status inset. It explicitly requests light (white) status icons on the existing dark header colors. The existing AppBar overlay setting is retained; navigation-bar appearance is not changed.
- Removed the exact 8 dp unused bottom gap: editor PreferredSize is now `56 dp toolbar + status inset` (was 64 + inset); homepage PreferredSize is `58 dp toolbar + status inset` (was 66 + inset). Actual tappable toolbar heights remain 56 dp and 58 dp; only the empty 8 dp tail is removed.
- Retained the homepage 2 dp teal accent line, colors, title, actions, RTL order, and all existing screen content. No paper template, page dimensions, exam content, English interface text, question editing, save/export, or data logic changed.
- Files changed in this round: `lib/features/editor/exam_editor_page.dart`, `lib/features/exams/exam_home_page.dart`, this progress document.
- [ ] Verify the single shared CI run: format/analyze, tests, release APK build, and artifact upload.
- [ ] Phone verification: status icons are white/readable on both dark headers in light theme; the 8 dp lower blank strip is gone; controls remain comfortably tappable; verify dark theme also.
- [ ] Do not merge until CI and owner phone verification succeed.
