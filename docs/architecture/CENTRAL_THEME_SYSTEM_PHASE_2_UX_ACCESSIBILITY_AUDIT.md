# Phase 2 — UX and Accessibility Audit (Initial Source Pass)

**Date:** 2026-12-19  
**Project:** NOON / Exam Editor Pro  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Branch:** `feature/central-theme-system`  
**Branch head at audit opening:** `8875e01db26237b3557f725a8ace9fca87c8ab21`  
**Reference baseline:** #1967 — `217a9cb4169d6d64522e8ecfdbcd16417408a039`  
**Status:** In progress — initial source-level pass only; not a completed device UX/accessibility audit.

## 1. Authority and scope

The user explicitly authorized Phase 2 on 2026-12-19 after Phase 1 was formally closed in Round 020. The approved execution plan remains authoritative.

This pass covers the application's presentation layer and its interactive states, not just the initially enumerated screens. It includes home/navigation, exam and test lists, creation and metadata dialogs, settings, editor tools and pickers, and shared controls. Mixed UI/document screens are assessed by semantic ownership.

**Protected output-owned regions:** exam document content and rendered canvas; A4 geometry; template artwork; logo and watermark source assets; grade grid and side panels as document output; PDF/export/print. Their containing screens may be in UX scope, but their output appearance is not authorized to change.

## 2. Method and evidence limits

- Read the current source files on `feature/central-theme-system`; no source, test, asset, dependency, lockfile or workflow was changed.
- Reviewed the app root/theme, home, exam home, settings, exam management, editor shell/tools and Samsung-style date picker.
- Counted selected source patterns (SafeArea, MediaQuery, LayoutBuilder, scrolling, text scaling APIs, Semantics, Tooltip, focus and touch-size declarations) as triage signals only.
- No APK was built, no tests/CI were run, and no physical-device screenshots or accessibility-service observations were supplied in this pass.
- Absence of an explicit API in one file does not prove the inherited framework behavior is inaccessible or incorrect. Every candidate below requires contextual validation.

## 3. Initial source-level findings

### UX-02-001 — Fixed-size confirmation dialog may not adapt to content growth

**Evidence:** `lib/features/editor/exam_management_pages.dart`, `buildExamConfirmationDialog` calculates width as 73% of screen width and height as a fixed 357/518 ratio of that width, then places title, message and actions in a fixed-height `Column` with a `Spacer`.

**Risk to validate:** On narrow screens, landscape, larger system font settings, long localized text, or translated English copy, the message/actions may have insufficient vertical room or overflow. This is a source-derived risk, not a reproduced defect.

**Required validation:** Smallest supported viewport; portrait/landscape; Arabic and English; 100%, 150%, 200% text scaling; long title/message/action labels; keyboard/system inset conditions.

### UX-02-002 — Home hero copy uses fixed font sizes and positional placement

**Evidence:** `lib/features/home/noon_home_page.dart` places hero text at artwork-relative positions; the brand phrase is fixed at 17sp with `maxLines: 1`, and the primary title is fixed at 22sp. The page uses `LayoutBuilder` and a scroll view in one layout branch, but the card/grid branch has a separate constrained layout.

**Risk to validate:** Large text scaling, narrow widths, short heights, and landscape may cause clipping, overlap, or insufficient space. The source scan found no explicit `TextScaler` handling in this file; Flutter's inherited text scaling remains in effect unless locally overridden elsewhere.

**Required validation:** Real device at default and maximum text settings; narrow and wide viewport; landscape; long localized copy; verify all home actions and the original bottom navigation remain visible and operable.

### UX-02-003 — Small editor page-management controls may fall below the Android touch target goal

**Evidence:** `lib/features/editor/exam_editor_page.dart` contains a page-management `InkWell` inside a 36×40 logical-pixel box. Other compact controls use `tapTargetSize: MaterialTapTargetSize.shrinkWrap`; one formatting/control button declares a 32-pixel minimum height. A separate zoom-exit control is 56×48.

**Risk to validate:** Some compact editor actions may be difficult to activate and fall short of the plan's 48×48dp Android target. Visual icon size is not a reliable measure of the effective hit region, so actual gesture bounds must be inspected before classifying a failure.

**Required validation:** Inspect effective hit regions and adjacent-control spacing on the device; test repeated taps and TalkBack focus/navigation. Do not enlarge or alter anything in this audit pass.

### UX-02-004 — Explicit accessibility annotations are not evident in the sampled presentation files

**Evidence:** The source-pattern scan found no explicit `Semantics` declarations in the sampled home, exam list, settings, management, editor, tools and date-picker files. Some icon actions do provide `Tooltip` labels; other controls rely on widget/framework defaults.

**Risk to validate:** Important icon-only actions, selected states, custom-painted/gesture-driven controls, and editor tool states may not expose sufficiently descriptive labels, roles or state to assistive technology. This is not proof of missing semantics; built-in widgets may already supply them.

**Required validation:** TalkBack traversal, spoken labels/roles/selected/disabled states, custom painter and gesture controls, reorderable question list, editor formatting/alignment tools, date picker wheel/calendar modes, and navigation items.

### UX-02-005 — Touch-target declarations are inconsistent and require a complete effective-size audit

**Evidence:** `exam_management_pages.dart` includes a 48-pixel minimum-height button; editor controls include 48-pixel controls but also compact shrink-wrapped targets; the home navigation is a 60-pixel-high bar containing three equally distributed items.

**Risk to validate:** Declared dimensions and framework hit-test expansion may differ. The complete set of action targets has not yet been measured.

**Required validation:** Record actual width/height of every interactive target and spacing between adjacent targets across home, settings, exam list, dialogs, editor, tools and pickers. Compare Android targets to 48×48dp goal; keep WCAG 24×24 CSS-pixel reference separate.

### UX-02-006 — Safe-area and system-bar handling is screen-specific

**Evidence:** Home wraps its bottom navigation in `SafeArea(top: false)`; settings uses `SafeArea`; the date picker uses modal `useSafeArea: true` and nested `SafeArea`; exam home manually adds `MediaQuery.paddingOf(context).top` to its custom app bar; editor has multiple SafeArea regions and custom system UI styling.

**Risk to validate:** Different strategies may create inconsistent edge-to-edge behavior or duplicated/missing insets on devices with gesture navigation, cutouts, keyboard, and changing system-bar modes.

**Required validation:** Device screenshots and interaction checks with gesture navigation and three-button navigation, portrait/landscape, keyboard visible, display cutout/status bar, and bottom gesture area. Do not alter the six `allowSnapshotting: false` safeguards.

### UX-02-007 — Responsive behavior is implemented locally, not yet demonstrated across the full screen inventory

**Evidence:** LayoutBuilder/ConstrainedBox/scrolling patterns are present in several files (home, settings, management, editor and date picker), while other screens rely on fixed dimensions, aspect ratios or ordinary columns/lists.

**Risk to validate:** Source-level presence of responsive widgets does not prove that all screens and states adapt correctly. Small-screen, large-screen and landscape behavior remains unverified.

**Required validation:** Capture and inspect every app screen at representative compact, standard and expanded widths, portrait and landscape, with Arabic and English content and text scaling.

### UX-02-008 — Seven-column symbol grids may produce undersized tap cells

**Evidence:** `lib/features/editor/math_symbol_picker.dart` and `lib/features/editor/question_template_picker.dart` use a fixed seven-column grid, fixed spacing and a fixed child aspect ratio. The symbol tiles are InkWell surfaces without an explicit minimum hit size.

**Risk to validate:** On compact logical widths, the effective tile width may be below the 48×48dp Android target. The actual grid constraints and InkWell hit region must be measured; this is not yet a confirmed failure.

**Required validation:** Measure tile and hit-region dimensions at compact/standard widths and both orientations; verify keyboard/TalkBack navigation and symbol selection.

### UX-02-009 — Modal picker heights are proportional to the full screen and need inset/keyboard validation

**Evidence:** The math-symbol picker uses 48% of `MediaQuery.sizeOf(context).height`; the question-template picker uses 72%; both use modal bottom sheets with SafeArea. Their content includes a fixed header/tab region and scrollable grid/list.

**Risk to validate:** Available content height may become constrained when the keyboard, landscape orientation, display insets or larger text are present. Confirm whether scrolling and modal resizing remain usable in each state.

**Required validation:** Open each picker with and without the keyboard, in portrait and landscape, at 100–200% text scaling, and with system gesture/navigation insets.

### UX-02-010 — UI locale and document language are separate and must not be conflated

**Evidence:** `ExamEditorApp` sets the app locale to Arabic while listing Arabic and English as supported locales. English/RTL selection appears separately in editor/document flows through `_examLanguage` and `isEnglish` parameters. Settings does not expose a global language selector.

**Interpretation:** This is consistent with the existing project constraint that global app-language selection is not part of this workstream. The English document option must not be mistaken for a global English UI mode. No defect is raised here; verify that English document content and Arabic application chrome remain intentional and coherent.

**Required validation:** Verify Arabic app chrome, English exam content, field direction, numeric entry and mixed-script text without changing the app-wide locale contract.

## 4. Preliminary coverage matrix

| Dimension | Source evidence in this pass | Status |
|---|---|---|
| Small / large screens | Local LayoutBuilder, ConstrainedBox and scrolling found in selected screens | Partial source evidence; device validation pending |
| Arabic / RTL | Explicit Directionality wrappers found across major screen flows | Source presence confirmed; visual and interaction correctness pending |
| English | Some document-management flows accept English mode; app-wide English behavior not proven | Pending |
| Text scaling | No explicit TextScaler/textScaleFactor usage in sampled files | Inherited scaling not yet validated; pending |
| SafeArea / MediaQuery / Insets | Multiple screen-specific approaches found | Candidate inconsistency; device validation pending |
| System bars / gestures | AnnotatedRegion and custom system UI styles present | Device validation pending |
| Touch targets | Mixed 48dp and compact/small declared dimensions | Full effective-hitbox audit pending |
| Loading / error / disabled / focus | Loading and disabled states exist; focus nodes exist in editor; complete state inventory not done | Partial source evidence |
| Contrast | Theme roles and local colors exist; no full rendered contrast measurement performed | Pending |
| Semantics / TalkBack | Built-in controls and some tooltips; explicit Semantics not found in sampled files | Assistive-technology audit pending |
| Responsive / adaptive | Local responsive primitives exist; seven-column symbol grids and proportional modal heights need compact-width checks | Whole-app proof pending |

## 5. Expanded source inventory

All 23 Dart files under `lib/` were enumerated. The presentation-bearing review now covers:

- App composition and theme: `app/exam_editor_app.dart`, `app/app_theme.dart`.
- Main navigation/home: `features/home/noon_home_page.dart`.
- Exam/test discovery and creation flows: `features/exams/exam_home_page.dart`.
- Settings: `features/settings/settings_page.dart`.
- Exam metadata, sheet settings, question management and dialogs: `features/editor/exam_management_pages.dart`.
- Editor shell, page controls, question editing and zoom: `features/editor/exam_editor_page.dart`.
- Tools and calculation interfaces: `features/editor/exam_tools_page.dart`.
- Symbol/template pickers: `features/editor/math_symbol_picker.dart`, `features/editor/question_template_picker.dart`.
- Shared date picker: `widgets/samsung_style_date_picker.dart`.

Document-output-owned components were identified but not treated as editable UI-theme targets: `question_layout.dart`, `question_side_panels.dart`, `exam_grade_grid.dart`, `exam_paper_template.dart`, `purple_exam_template_painter.dart`, and `yemen_emblem.dart`. Their geometry, colors, assets and rendering are protected.

Non-UI infrastructure also enumerated but excluded: `data/*`, `models/exam_document.dart`, and `main.dart`.

The inventory is a source-path inventory, not a claim that every branch, route, dialog state or visual component has been exercised.

## 6. Mandatory next audit work

1. Complete the source inventory across all presentation-bearing files, including every dialog, menu, form, field, list, custom control and state.
2. Inspect the full effective hit target geometry and semantic labels, not only declared sizes.
3. Build a device capture checklist covering compact/standard/expanded layouts, portrait/landscape, RTL/LTR, 100–200% text scaling, keyboard, system bars and gesture navigation.
4. Perform the physical-device pass with screenshots and TalkBack observations; distinguish reproducible defects from source-level risks.
5. Measure rendered contrast for normal/large text, icons, disabled/selected/focused states in Light and Dark modes.
6. Consolidate evidence and findings, then request review before Phase 3. No automatic transition.

## 7. Explicit non-actions

No application source, test, asset, font, dependency, lockfile, workflow, navigation structure, document/template/A4/PDF/print output, logo, watermark, storage/database contract, seven-engine or five-system component, protected route, #1967 or `main` was changed. No build, APK, test or CI run was initiated. Phase 3 and implementation are not authorized by opening Phase 2.


## 6. User-approved visual-reference and central-theme rule (2026-12-19)

The user clarified and approved the following architectural distinction for this workstream:

1. **Home is the visual reference, not the theme manager.** The current home screen is the reference from which NOON's existing visual identity is studied and documented. Inspect actual visible UI only; do not assume the home screen contains a watermark or other elements that are not present.
2. **The central theme remains the technical source of truth in its planned architectural location.** Do not move theme ownership or theme-management logic into the home screen.
3. **Preserve home during initial identity alignment.** The home screen's current theme and visual design are not to be modified merely to make it resemble other screens. The direction of alignment is to bring the rest of the app toward the identity evidenced by home.
4. **Home is still a central-theme consumer.** It must ultimately obtain shared tokens and component styling from the central theme; it is not exempt and must not retain a conflicting parallel theme source.
5. **Future central changes propagate app-wide.** Once the central system is implemented, an intentional theme change must update all connected screens, including home. Any necessary screen-specific variations must be explicit, semantic and centrally governed.
6. **Protected output ownership remains unchanged.** This rule does not authorize changes to exam-document output, A4 geometry, template artwork, printing/PDF/export, logo or watermark assets, or any other protected region.

### Effect on this audit

- Treat the current home screen as the visual reference baseline when evaluating consistency across the app.
- Record its actual visual characteristics without proposing changes to its current theme.
- Evaluate other in-scope screens for alignment with that reference, while distinguishing app chrome from document-owned content.
- Do not infer that screenshots prove the future central-theme architecture; architecture is validated later through source review and implementation tests.
- This is a documentation and audit rule only. It does not authorize Phase 3, implementation, tests, builds, APKs or changes to application files.


## 9. Round 024 — visual evidence review: groups A, B and C (2026-12-19)

**Evidence supplied for this round:** Four PDF capture sets were reviewed and reported as 30/30 pages inspected: `PDF_20261219_144427.pdf` (A-Light, 10 pages), `PDF_20261219_145127.pdf` (A-Dark, 10 pages), `PDF_20261219_145223.pdf` (B-Font, 5 pages), and `PDF_20261219_145244.pdf` (C-Display, 5 pages). The page-to-screen mapping for A-Light/A-Dark is: home, exam list, document-type dialog, cancel-confirmation dialog, settings, question management, editor, editor with keyboard, math-symbol picker, and question-template picker. B and C each cover five screens; their own page mappings are recorded in the evidence report and must not be inferred from A's ten-page order.

### A — Light and Dark (20 captures)

- Home (A-Light p1 / A-Dark p1): structure, four cards, primary card and bottom navigation remain present in both modes. Dark-mode secondary text is a contrast-measurement candidate, not a confirmed contrast failure.
- Exam list (p2): cards, names and visible actions remain present; dark-mode card boundaries are less distinct in the captures. No confirmed defect.
- Document-type dialog (p3): options and text remain visible in both modes. No confirmed defect.
- Cancel-confirmation dialog (p4): both actions remain within the dialog at baseline text size. No confirmed defect in A.
- Settings (p5): section structure and selection states remain consistent; secondary dark-mode text requires measured contrast.
- Question management (p6): question cards and visible actions remain present. No confirmed defect.
- Editor (p7–8): white editing/tool surfaces remain in dark mode. This is an architectural ownership/theme-consumption question, not a confirmed defect; document canvas may have intentionally independent styling. Determine ownership from source before proposing changes.
- Math-symbol picker (p9) and question-template picker (p10): lower content approaches or extends beyond the capture viewport. Scroll reachability is unverified, not a confirmed clipping defect.

**A conclusion:** no confirmed functional disappearance or general layout failure in the captured states. Contrast, editor-surface ownership and scroll reachability remain open checks.

### B — Large font (5 captures)

- Home (B-Font p1): primary-card title/description visually collide; multiple card titles/descriptions are truncated or ellipsized. Confirmed visual layout/content-loss finding; priority P1.
- Exam list (p2): third card extends toward/beyond the capture's lower edge. Scroll reachability is unverified; do not classify as confirmed clipping.
- Cancel-confirmation dialog (p3): red cancel action extends outside the dialog bounds and the action row is visually displaced/overlapping. Confirmed dialog containment/layout finding; priority P1.
- Math-symbol picker (p4): lower rows are not fully visible in the capture; scroll reachability is unverified.
- Question-template picker (p5): larger text wraps; lower list content is outside the captured viewport. Wrapping itself is expected; row sizing and scroll reachability remain unverified.

**B conclusion:** at least two confirmed affected UI locations (home and cancel-confirmation dialog). The report records four visual symptoms across those two locations; they should not be counted as four independent root-cause defects until source tracing establishes whether symptoms share a cause. The five B captures are not whole-app coverage and do not establish that other screens are defect-free.

### C — Display zoom increased one step (5 captures)

- Home (p1), exam list (p2), and cancel-confirmation dialog (p3): no confirmed layout failure in the captured states.
- Math-symbol picker (p4) and question-template picker (p5): lower content is near/beyond the capture edge; scroll reachability remains unverified.

**C conclusion:** no confirmed layout breakdown in the five supplied captures. This is limited to the captured states and does not establish whole-app success.

### Consolidated evidence classification

| Classification | Findings |
|---|---|
| Confirmed visual defects | B p1 home text collision/truncation; B p3 cancel-dialog action containment/layout failure |
| Indicators requiring interaction/measurement | A dark-mode secondary-text contrast; A editor white-surface ownership; A/B/C picker/list lower-content reachability; B exam-list lower card |
| No confirmed defect in supplied captures | Remaining reviewed states in A and C, subject to the evidence limitations below |

The review report assigns P1 to the two affected locations. This is an audit assessment, not a severity taxonomy independently sourced from an approved standard. The four reported symptoms are retained as symptoms, not asserted as four independent technical root causes.

### Evidence limitations and remaining Phase 2 work

Screenshots do not establish contrast ratios, effective touch-target dimensions, TalkBack announcements, Semantics, focus order, keyboard behavior across states, persistent theme storage, system-mode behavior, or all safe-area/gesture conditions. No numeric font-scale or display-zoom multiplier was supplied. The captures therefore support visual findings only; they do not close the device/accessibility audit.

The evidence set covers 20 Light/Dark captures, five large-font captures and five display-zoom captures. B and C are five-screen samples, not exhaustive route/state coverage. Complete presentation-route and state inventory, interaction checks, contrast measurements, effective hitbox checks, TalkBack/Semantics, RTL/LTR, orientation, keyboard, system bars and gesture validation remain required.

**Status:** visual evidence review recorded; Phase 2 remains In progress. No source change, test, build, APK or CI run is authorized or recorded by this evidence review. No Phase 3 transition or implementation approval is implied.
