# Phase 2 — Engine Map & Technology Research (Draft)

**Status:** In progress — research baseline, not final approval  
**Branch:** `phase-2-engine-map`  
**Scope:** Exam Editor Pro (Flutter / Android; offline-first)  
**Phase 1:** Closed. This document does not reopen Phase 1.

## 1. Verified repository baseline

- Flutter / Dart application; Android is the current target.
- Offline-first, standalone application; no server is required for core editing.
- SQLite via `sqflite`; document content serialized in JSON.
- Existing model: `ExamDocument`, `ExamPage`, `ExamElement`, `ExamSheetSettings` in `lib/models/exam_document.dart`.
- Existing page rendering: Flutter widgets and custom painting; A4 coordinate space.
- Current editor orchestration is concentrated in `lib/features/editor/exam_editor_page.dart`.
- Current PDF export captures the rendered page to an image before embedding it in PDF; vector/text PDF output remains a target for evaluation.
- Existing dependencies include `flutter_math_fork`, `pdf`, `printing`, `pdfx`, `syncfusion_flutter_pdf`, `image_picker`, `file_picker`, `path_provider`, `sqflite`, and `shared_preferences`.
- Existing code and tests are retained; this phase is architecture research only.

## 2. Seven-engine map

### E1 — Page & Canvas Engine
**Owns:** page formats, page boundaries, logical coordinates, viewport transform, zoom/pan, hit testing, selection, move/resize, snapping/alignment, layer/z-order, page navigation.  
**Does not own:** question semantics, text formatting internals, persistence, PDF file generation.  
**Inputs/outputs:** document/page model and viewport state; produces interaction state and renderable page scene.  
**Candidate:** Flutter `CustomPainter`/`Canvas` plus explicit transform and interaction layers. Evaluate general canvas packages only against the product-specific A4 and multi-page requirements.

### E2 — Text Engine
**Owns:** text runs/spans, Arabic RTL, mixed Arabic/Latin, diacritics, font metrics, styles, alignment, line wrapping, editing caret/selection, text measurement.  
**Does not own:** page placement or exam question numbering.  
**Candidate:** Flutter text primitives (`TextPainter`, `EditableText` / `TextField`) with a product-owned text-run model and renderer. Evaluate Flutter Quill / Delta as a comparison candidate; avoid adopting a full word processor unless its document model and page layout fit the exam-editor requirements.

### E3 — Mathematics & Matrix Engine
**Owns:** editable math source, equation structure, fractions, roots, superscripts/subscripts, symbols, matrix rows/cells, equation sizing and rendering.  
**Does not own:** page placement and general text editing.  
**Candidate:** retain `flutter_math_fork` initially as a renderer candidate, with a math-specific structured/TeX source model. Rendering success is not proof of editable structure; evaluate editing and PDF output separately.

### E4 — Geometry Engine
**Owns:** points, lines, segments, rays, circles, arcs, polygons, angles, measurements, labels, geometric constraints and manipulation handles.  
**Does not own:** general canvas navigation or document persistence.  
**Candidate:** product-owned geometry data and Flutter Canvas/CustomPainter. Evaluate external CAD/diagram packages only if they meet educational geometry, touch editing, deterministic export, offline, and licensing requirements.

### E5 — Chemistry Engine
**Owns:** chemical formula semantics, subscripts/superscripts, charges, reaction arrows, state symbols, formula/equation composition and (later) molecular/structural diagrams.  
**Does not own:** generic text or general math expressions.  
**Candidates to investigate:** `flutter_math_fork` with an mhchem-compatible conversion layer; `flutter_tex` (MathJax-based rendering, including offline setup claims). A chemistry renderer is not automatically a chemistry editor: source preservation, formula editing, and export must be tested.

### E6 — Assets Engine
**Owns:** asset registry, stable asset IDs, local file storage, import from gallery/camera/files, metadata, crop/scale/rotate, image references, portability and missing-asset handling.  
**Does not own:** page layout or image drawing.  
**Candidate:** existing `image_picker`, `file_picker`, `path_provider`, and Flutter image widgets; introduce a central registry and stable IDs rather than storing fragile paths as the only identity.

### E7 — Exam & Question Engine
**Owns:** question types/templates, answer choices, marks, subparts, numbering, ordering, question groups, page-flow constraints, reusable templates, A/B/C forms and exam-specific rules.  
**Does not own:** generic text rendering, page viewport, or math/chemistry rendering.  
**Candidate:** product-owned domain model and validation rules; engine should compose text/math/geometry/chemistry/assets as typed content rather than flattening everything into strings.

## 3. Shared infrastructure (not additional engines)

- **Document Core / Schema:** canonical portable document model, typed elements, stable IDs, schema version and explicit migrations.
- **Command & History:** mutations through commands; Undo/Redo and coalescing; one source of truth.
- **Persistence:** SQLite metadata + document payload, autosave, recovery and integrity validation.
- **Assets storage:** owned files and asset IDs; backup/import resolves assets safely.
- **Export/Print:** PDF layout renderer consuming canonical document data; screen renderer and PDF renderer are separate outputs. Vector text/shapes preferred where possible; rasterize only where necessary.
- **Fonts:** font registry, embedded-font policy, licensing checks and measurement consistency.
- **Test infrastructure:** unit, integration, golden/visual, PDF inspection, Arabic/RTL and device tests.

## 4. Preliminary technology direction (not final decisions)

| Concern | Candidate / direction | Status |
|---|---|---|
| Page/canvas | Flutter Canvas + CustomPainter + product-owned transforms | Preferred to investigate |
| Rich text | Flutter text primitives + custom run model; compare Flutter Quill/Delta | Open |
| Math | Existing flutter_math_fork + typed/TeX source model | Retain candidate; PoC required |
| Geometry | Product-owned vector primitives + Canvas | Preferred to investigate |
| Chemistry | mhchem conversion/rendering or flutter_tex/MathJax | Open; critical PoC |
| Images/assets | Existing picker/path packages + asset registry | Existing packages retained; model needs design |
| Questions | Product-owned typed domain model | Preferred; schema PoC |
| PDF | Existing `pdf` + `printing`; evaluate vector output | Open; export PoC |
| Storage | Existing sqflite + versioned JSON; explicit migrations | Retain candidate; integrity PoC |

Package adoption is not approved merely because a package exists. Evaluate maintenance, license, offline operation, Android compatibility, bundle size, Arabic shaping/RTL, editability, output quality, and ability to integrate with the canonical document model.

## 5. Engine boundary rules

1. Engines do not directly mutate unrelated engine state.
2. Document changes pass through a shared command/mutation boundary.
3. Every persisted element has a stable ID and typed payload.
4. Renderers consume model data; they do not own persistence.
5. Screen preview and export derive from the same document, but have independent rendering implementations.
6. Imported or external assets are copied/managed by the asset subsystem; document elements refer to stable asset IDs.
7. Engine dependencies are expressed through contracts, not direct access to the editor page's state.
8. The architecture must work offline and preserve documents across app restarts and backup/restore.

## 6. Phase 2 PoC gates

### P0 — Text and Arabic
- Arabic, RTL, diacritics, Arabic/Latin mixed text, punctuation and line wrapping.
- Selection/caret editing and partial style changes.
- Consistent measurement and rendering in preview and PDF.

### P1 — Math
- Fractions, nested roots, superscripts/subscripts, matrices and common school symbols.
- Editable source survives save/reopen.
- Bounds/overflow and error fallback.
- Preview and PDF fidelity.

### P2 — Chemistry
- Formulae (H2O, CO2), ions/charges, state symbols, reaction arrows, balanced equation layout.
- Offline rendering after first install; no runtime network requirement.
- Editing source, save/reopen, print/PDF fidelity.
- Compare mhchem-based path with MathJax/flutter_tex.

### P3 — Canvas and geometry
- Touch hit-testing, select/move/resize, multi-selection, zoom/pan, snapping.
- Page-coordinate correctness at multiple zoom levels.
- Lines, angles, circles, triangles and labels remain editable.
- Performance on a multi-page document.

### P4 — Assets and question composition
- Gallery/camera import, crop/scale/rotate.
- Stable asset reference, backup/restore and missing file behavior.
- Question templates, nested subparts, marks, numbering and page-flow behavior.

### P5 — PDF
- Text remains selectable/searchable where applicable.
- Vector geometry is sharp.
- Arabic shaping, font embedding, images and multi-page consistency.
- Compare exported PDF against preview and physical print.

## 7. Risks identified

- Current editor orchestration file is large; avoid splitting by arbitrary folders without contracts.
- Current model is comparatively flat; richer elements need typed payloads and migrations.
- Current PDF capture is raster-based; vector export requires a deliberate renderer.
- Existing math renderer is TeX-oriented; robust chemical notation and structural editing are not yet verified.
- Bundled legacy fonts need licensing review before redistribution.
- The A4 template currently uses an image background; its print resolution and long-question flow require verification.
- Dependency proliferation can increase APK size and conflict risk; prefer Flutter primitives where they satisfy requirements.

## 8. Deliverables before Phase 2 closure

- [ ] Final engine map and responsibility matrix.
- [ ] Engine contracts and dependency diagram.
- [ ] Technology decision record with alternatives, trade-offs and licenses.
- [ ] PoC results with screenshots/measurements and test outcomes.
- [ ] Architecture decision and migration sequence for existing code.
- [ ] Phase 2 completion document; then proceed to Phase 3 (Legacy Compatibility Audit).

**Resume point:** Continue Phase 2 research by reviewing technology candidates and designing isolated PoCs. Do not start production engine implementation or reopen Phase 1.

## 9. Candidate-package research notes (2026-11-19)

### Canvas / editor frameworks
- Flutter's own Canvas/CustomPainter is the baseline and remains the preferred first candidate because the exam sheet is a constrained, paged A4 surface rather than a generic infinite design canvas.
- `canvas_editor_flutter` provides a full scene editor (selection, snapping, history, layers, image tools and export) but its scene model and abstractions would need compatibility testing against the exam document, question flow, Arabic text and A4 output. Do not adopt it without a prototype.
- `paper_canvas` focuses on multi-page drawing/handwriting and vector PDF; it is not yet established as a fit for mixed editable exam content.

### Text
- Flutter native text layout/editing is the baseline. `flutter_quill` is a rich-text candidate, but a standalone rich-text document may not map naturally to positioned exam elements and multi-page question flow. Prototype the smallest needed rich text requirements before considering Quill.

### Math and chemistry
- `flutter_math_fork` is already in the app and is a baseline renderer for TeX math. It must be tested for nested expressions, matrices, rendering failures and PDF export.
- `val_latex` (and its Flutter integration `val_latex_flutter`) is a promising research candidate: its package description advertises pure-Dart TeX layout, RTL math, broad LaTeX environments and mhchem chemistry support. It is newly published and has limited ecosystem history; treat those advertised capabilities as claims to verify, not proven suitability. Test its license, package graph, fonts, editing/source round-trip, Android release build and visual output before any adoption.
- `flutter_tex` is another chemistry/math candidate. Its docs describe offline setup and a Math2SVG rendering path; test offline behavior and Android integration. Do not assume the WebView-based TeXView path is needed or preferred.
- `flutter_ai_chat_markdown` advertises mhchem support through a transform, but it is a chat-oriented rendering package and should not be adopted as the chemistry engine. It may be useful only as a source/reference for its chemical transform if license and implementation review permit.

### PDF
- Existing `pdf` + `printing` are the first candidates for PDF generation and print-preview integration. Build a vector/text PoC. `syncfusion_flutter_pdf` is already a dependency for PDF import/inspection; avoid adding overlapping export stacks without a measured reason.

### Official package references
- Flutter Canvas: https://docs.flutter.dev/flutter-for/android-devs
- Flutter Quill: https://pub.dev/packages/flutter_quill
- flutter_math_fork: https://pub.dev/packages/flutter_math_fork
- val_latex: https://pub.dev/packages/val_latex
- flutter_tex: https://pub.dev/packages/flutter_tex
- canvas_editor_flutter: https://pub.dev/packages/canvas_editor_flutter
- paper_canvas: https://pub.dev/packages/paper_canvas
- pdf: https://pub.dev/packages/pdf
- printing: https://pub.dev/packages/printing

## 10. Selection criteria and scoring

Each candidate will be scored from 0–5, weighted by the following criteria; package popularity is a secondary signal only:

- Product fit and editable document integration — 25%
- Arabic/RTL and typography quality — 20%
- Offline and reliability — 15%
- PDF/print fidelity — 15%
- Touch performance and accessibility — 10%
- Maintenance, licensing and ecosystem maturity — 10%
- APK size / dependency cost — 5%

Any candidate failing offline operation, document source preservation, license review or Android release build is disqualified regardless of its total score.

## 11. PoC sequence refinement

1. **Text/RTL baseline:** Flutter native editable text + custom text-run payload vs Quill Delta for selected editing cases; no dependency added until results are recorded.
2. **Math/chemistry:** compare current `flutter_math_fork`, `val_latex`/Flutter integration, and the offline `flutter_tex` path against a shared equation corpus.
3. **Canvas:** prove transform, hit-testing, multi-selection and resize using the current A4 page; compare package integration only if custom implementation cost is unexpectedly high.
4. **Geometry:** validate typed primitives and selection/editing on Canvas; package candidates are optional, not assumed.
5. **Assets/questions:** verify stable asset IDs, portable backup, question composition and automatic numbering against a small schema test.
6. **PDF:** test selectable text, vector shapes, embedded Arabic font, images and preview-print consistency with existing PDF dependencies.


## 12. PoC-01 — Arabic RTL native Flutter baseline (started)

**Test file:** `test/engine_poc/text_rtl_poc_test.dart`  
**Commit:** `f79d6ef81eb5267fe316bbd909659372a34a712f`  
**Status:** Test cases authored; execution pending (Flutter test runtime not available in this work session).

### Coverage authored
- Arabic paragraph with punctuation, numerals, Latin/math-like fragments; measured at a constrained width and expected to wrap.
- Mixed Arabic/English spans in a single RTL paragraph; verifies measurable line metrics.
- RTL `TextField` accepts Arabic plus Latin text and keeps selection at the input end.

### What this PoC does not prove
- Visual glyph shaping/kerning, font-specific diacritics quality, punctuation placement, or bidi cursor behavior under manual cursor movement.
- Partial span styling interaction, undo/redo, IME composition, long-text performance.
- Preview/PDF parity or selectable text in exported PDF.

### Next test actions
1. Run `flutter test test/engine_poc/text_rtl_poc_test.dart` in a Flutter-capable environment and fix any test/API issues.
2. Add a golden/manual visual matrix using the bundled NotoKufiArabic font and fallback Latin fonts: Arabic plain/diacritics, mixed Latin/numbers/math, punctuation, parentheses, multi-line wrapping.
3. Test TextField cursor movement and selection at mixed-script boundaries manually on Android; record screenshots.
4. Compare native text with Flutter Quill only for paragraph-level rich formatting and selection use cases; keep native baseline if it meets exam editor needs.



## 13. PoC-01 follow-up — validation matrix and execution constraints

**Updated:** 2026-11-19  
**Status:** Test source and validation protocol prepared; no runtime result recorded.

### Validation matrix (manual Android + Flutter test runner)

| Case | Sample | Expected observation | Evidence/status |
|---|---|---|---|
| Arabic plain text | السؤال الأول: اشرح الفكرة. | Correct RTL flow, punctuation at intended visual side | Pending device screenshot |
| Arabic with diacritics | مُعَلِّم، مَسْأَلَةٌ | Marks render without clipping or collisions at normal exam sizes | Pending |
| Mixed Latin/Arabic | Flutter / PDF داخل السؤال | Direction and slash boundaries remain readable | Pending |
| Numerals | ١٢٣ and 123 in same sentence | Numeral sequence remains ordered and legible | Pending |
| Mathematical fragments | E = mc², x₁, (A-B) | Latin/operator segments do not reorder unexpectedly | Pending |
| Parentheses and punctuation | (مثال)، «نص»؛ السؤال؟ | Bidi punctuation visually correct | Pending |
| Narrow column wrapping | Long Arabic sentence at question-column width | Wraps without overflow or stranded fragments | Pending |
| Cursor at mixed-script boundary | Arabic + English + digits | Cursor movement and selection follow user intent | Pending manual Android test |
| Selection/editing | Select part of mixed paragraph | Correct selection range and editable text | Pending manual Android test |
| Keyboard/IME | Arabic keyboard, switch to Latin, continue typing | Composition and direction stable | Pending manual Android test |
| Font fallback | Arabic bundled font + Latin fallback | No missing glyphs or inconsistent baseline | Pending visual check |


### Existing repository font evidence

The repository FONT-INVENTORY.md records bundled fonts, including Noto Kufi Arabic (nasa_soft160.ttf) and Arial. The visual matrix must use the actual registered font configuration; a generic system font result is not sufficient to close this PoC.


### Native text vs Quill decision gate

Quill is **not** to be adopted by default. First validate the native Flutter text/editing baseline for exam requirements. A comparison is justified only if the product needs paragraph-level rich formatting (multiple styles within a paragraph, advanced selection/format controls, or robust editable spans) beyond native TextField/TextSpan capabilities.

If comparison is triggered, use the same sample corpus and compare: RTL correctness, selection across Arabic/Latin boundaries, inline styles, keyboard/IME, serialization stability, offline behavior, performance, and PDF mapping. Record results before adding a dependency.


### Execution limitation and next action

The current assistant work environment has no Flutter SDK/device runtime, so it cannot execute flutter test, generate Android screenshots, or perform cursor/IME device checks. The repository GitHub Actions workflow currently triggers on pushes/PRs targeting main and manual dispatch on the default branch; the feature branch is not configured for automatic CI runs. Do not report the authored tests as passing.

Next: create a minimal PR targeting main only if/when the user approves the integration boundary, or run the test suite in a Flutter-capable environment. Until execution evidence is available, PoC-01 remains **prepared, not validated**.



## 14. PoC-02 — Math renderer shortlist refreshed (research only)

**Updated:** 2026-11-19  
**Status:** Candidate shortlist and test corpus prepared; no dependency or production code change.

### Candidates

| Candidate | Evidence-based strengths to investigate | Main uncertainty / risk |
|---|---|---|
| Existing flutter_math_fork | Pure Flutter/Dart renderer; TeX parsing; existing project dependency; selectable math is experimental | Editing/source round-trip, unsupported TeX, long equations, export parity; current project version must be checked |
| val_latex_flutter / val_latex | New pure-Dart/native Flutter approach; package claims broad TeX and mhchem coverage, RTL math, source spans and selection; compatibility wrapper for flutter_math_fork APIs exists | New ecosystem and version maturity; package claims require verification against exam corpus, visual output, APK size, PDF integration, and license notices |
| flutter_tex | Package advertises offline after setup and multiple formats including TeX/LaTeX/MathML/AsciiMath; offers Math2SVG and WebView-based TeXView | Initialization/offline proof, Android WebView and memory/performance costs, output/PDF workflow, package size |

### Shared equation corpus for the comparison

1. Basic inline: `x + 5 = 12`.
2. Fraction and nested fraction: `\\frac{a+b}{c}` and `\\frac{1}{1+\\frac{1}{x}}`.
3. Roots: `\\sqrt{x}` and `\\sqrt[3]{x^2+1}`.
4. Superscripts/subscripts and limits: `x_1^2`, `\\lim_{x\\to0}`.
5. Matrices: `\\begin{pmatrix}1&2\\\\3&4\\end{pmatrix}`.
6. Cases and aligned multi-line equations.
7. Greek, operators, accents and physics-style symbols.
8. Arabic text adjacent to equations; Arabic-Indic and Western digits; RTL brackets.
9. Chemistry overlap sample: `\\ce{H2SO4 + 2 NaOH -> Na2SO4 + 2 H2O}` — shared only to evaluate Math/Chemistry boundary.
10. Invalid/incomplete input; renderer must show recoverable error and must not crash the editor.


### PoC acceptance gates

- Rendering is local/offline after app installation, without external service calls.
- Correct output for the corpus, including Arabic-adjacent notation and matrices.
- No editor crash for invalid/incomplete expressions; deterministic fallback and error state.
- Stable resize/reflow and predictable formula dimensions for page layout.
- Source preservation: store formula source separately from display output; renderer output must not replace editable source.
- Measure cold start, repeated render, scrolling workload, and APK/dependency impact.
- Assess selection/editing only as a secondary requirement: current exam editor needs formula insertion and later editability more than selecting individual glyphs.
- PDF/print parity is a separate gate; successful screen rendering does not prove PDF rendering.

### Current research conclusion (not a selection)

Keep flutter_math_fork as the baseline because it is already in the project. Add val_latex_flutter to the shortlist as a high-priority challenger based on its published RTL, source-span, chemistry and compatibility claims; do not adopt it until corpus tests and build checks verify those claims. Keep flutter_tex as a fallback candidate for broad format coverage, but treat its WebView path and offline setup as explicit cost/risk points. No winner is selected in this research-only update.



## 15. PoC-02 — math renderer corpus tests authored; PoC-03 Canvas transform tests started

**Updated:** 2026-11-19  
**Status:** Test sources committed; execution pending in Flutter environment. No production dependency or engine implementation changed.

### PoC-02 test artifact

- File: `test/engine_poc/math_renderer_poc_test.dart`
- Commit: `16022fd86bca131f0ab02f969986938e9c581b1b`
- Test scope: mount the existing `flutter_math_fork` `Math.tex` widget under an RTL Flutter tree for representative formula strings, plus malformed-input containment.
- Corpus: inline expression, fraction, nested fraction, root, indexed root, scripts, limit, matrix, cases, chemistry notation, malformed/incomplete input.
- Important limitation: these are widget smoke tests only. They do not measure pixel fidelity, formula correctness, RTL math ordering, selection/editing, PDF parity, performance, APK size, or prove every formula is supported. The chemistry case may expose unsupported syntax and is intentionally a candidate test, not a pass claim.

### Research update — renderer shortlist

Current pub.dev documentation advertises `val_latex_flutter` as pure Dart/native Flutter, no WebView, inline formula text, wrapping, selection and source-span interaction, with a compatibility library for `flutter_math_fork` API shapes. It is very new (0.1.x), so maturity and correctness remain major risks. `flutter_tex` currently advertises offline support and a pure Flutter Math2SVG path in addition to WebView TeXView; claims require local setup and runtime verification. Existing `flutter_math_fork` remains the lowest-risk baseline because it is already used by the application. Research links: https://pub.dev/documentation/val_latex_flutter/latest/ ; https://pub.dev/documentation/flutter_tex/latest/ ; https://pub.dev/documentation/flutter_math_fork/latest/.

### PoC-03 test artifact — Canvas coordinate mapping and hit-test bounds

- File: `test/engine_poc/canvas_transform_poc_test.dart`
- Commit: `b6e54dbdaab77f19e61a838ec5d2da9bb1242ed9`
- Scope: pure helpers for page-to-viewport mapping, inverse mapping, rectangle transformation, inclusive edge hit-testing, and round-trip stability at several zoom levels.
- These are coordinate contract tests, not a canvas UI implementation. They deliberately validate the core mapping first, before gesture/render integration.

### Canvas architecture findings

Flutter `Canvas` supports a transformation matrix and save/restore; `CustomPainter` supports painting and hit testing in the painter coordinate system. This makes a product-owned Canvas with explicit page-space coordinates a viable baseline, while interaction state and selection should be separate from paint operations. Reference documentation: https://api.flutter.dev/flutter/dart-ui/Canvas-class.html and https://api.flutter.dev/flutter/rendering/CustomPainter-class.html.

A third-party `canvas_editor_flutter` package is now a research candidate. It includes scene editing, selection, movement, snapping, viewport controls, layers, history and export, but it is a general scene editor with its own document/core/rendering model and UI assumptions. Its integration cost and fit to our exam-specific model, A4 pagination, Arabic text, and existing document schema must be assessed before considering it. Do not adopt or add it to dependencies in this PoC.

### Canvas PoC next gates

1. Execute the pure coordinate tests.
2. Add gesture tests for tap selection, drag movement, resize handles, pan/zoom and pointer-to-page mapping using a widget-level prototype.
3. Verify snapping/alignment and z-order hit selection with at least 3 overlapping primitives.
4. Confirm selection/manipulation geometry remains in page logical coordinates and transforms only at viewport boundary.
5. Compare a minimal product-owned prototype with `canvas_editor_flutter` package integration effort; score fit, schema control, A4/page flow, RTL text, undo/redo, accessibility, offline, dependency and APK size.
6. Keep the page/document schema authoritative; do not migrate to a scene package's document model unless a proof shows a clear net benefit.


### Execution caveat

No Flutter SDK/device runtime is available in this work session. The new tests are authored and committed, but remain **unexecuted**. The stage-2 document must not mark PoC-02 or PoC-03 as validated until actual test output or device evidence is recorded.


### PoC-02 test source correction

The malformed-formula smoke test was adjusted to avoid a `const` wrapper around the widget tree (`Math.tex` construction is not assumed to be const). Corrective commit: `958ba05837fd761f49cb788bcebe04d1879217a5`. This source-level adjustment is not a test execution result; the Flutter suite remains unrun.


## 16. PoC-03 — Canvas gesture prototype added

**Updated:** 2026-11-19  
**Status:** Coordinate tests and widget gesture prototype authored; runtime execution pending.

- Prototype file: `test/engine_poc/canvas_gesture_poc_test.dart`
- Initial commit: `f6168cf1832ff16a7f4b25cad04ed2ac435e115d`
- Assertions strengthened in: `23f10dffebf684d71ecd04984fa84fe9a6699f05`
- The widget prototype uses a single page-space rectangle, fixed viewport zoom/pan, inverse coordinate mapping, tap selection, drag movement, and a test-visible state label. It asserts selection and page-space movement (screen drag delta is divided by zoom).
- This remains an isolated prototype in tests. No production editor code was touched; resize handles, multi-select, snapping, z-order, pan gestures, undo/redo and page scrolling are not yet covered.


### Canvas decision direction (provisional)

Prefer a product-owned page/canvas layer based on Flutter `CustomPaint`/`Canvas`, with the document model retaining page-space logical coordinates. Transform only at the viewport boundary; selection and manipulation geometry should be derived from canonical element/page geometry, not stored in screen coordinates. The prototype package `canvas_editor_flutter` remains a comparison candidate but is not selected. This preserves the specialized exam document schema and pagination while avoiding premature adoption of a general scene-editor model.


## 17. PoC-03 follow-up — selection, resize math, snapping, and bounds

**Updated:** 2026-11-19  
**Status:** Additional test source committed; Flutter execution still pending.

### Test artifact
- File: `test/engine_poc/canvas_selection_resize_poc_test.dart`
- Commit: `3c258532bf22998847356cfbae0f0d95e16d7ac6`

### New cases authored
- Three overlapping rectangles with reverse-order hit-test fixture; intended rule is topmost painted element wins.
- Multi-selection state fixture selecting A and B with B as active element.
- Grid snapping helper tested for positive and negative values.
- Bottom-right resize math tested for dimension changes while preserving origin.
- Minimum resize dimensions enforced (20 logical units in the prototype).
- Page-bound clamping tested for an element crossing right/bottom edges, preserving its dimensions.

### Interpretation and limitations
These are isolated prototype/helper tests, not proof of a complete canvas interaction system. Multi-selection is currently set through a test button rather than modifier-key/touch gesture behavior. Resize math is tested as a pure helper; a resize-handle widget gesture is not implemented. Z-order is verified through a fixture rather than the painter's integrated pointer pipeline. Snapping is only arithmetic coverage, not visual alignment or snapping hysteresis.

### Updated Canvas PoC coverage map

| Capability | Evidence in current PoCs | Status |
|---|---|---|
| Page/viewport transform and inverse | Transform helper tests | Source-authored; unexecuted |
| Tap selection | Widget gesture prototype | Source-authored; unexecuted |
| Drag movement in page units | Widget gesture prototype | Source-authored; unexecuted |
| Overlap / reverse Z hit priority | 3-element hit-test fixture | Source-authored; unexecuted |
| Multi-selection state | Widget state fixture | Source-authored; unexecuted |
| Resize calculation and minimum size | Pure helper tests | Source-authored; unexecuted |
| Page-edge clamp | Pure geometry test | Source-authored; unexecuted |
| Grid snap rounding | Pure helper test | Source-authored; unexecuted |
| Actual resize-handle gesture | Not implemented | Pending |
| Pan/zoom gestures and pinch | Not implemented | Pending |
| Selection modifier gestures | Not implemented | Pending |
| Snap guides / visual feedback | Not implemented | Pending |
| Undo/redo for canvas mutations | Not implemented | Pending |
| Multi-page performance | Not measured | Pending |

**Next Canvas work:** prototype actual resize-handle interaction and pan/zoom gesture mapping, then assess whether the test harness should be expanded into a small reusable interaction fixture. Keep the production engine untouched until Phase 2 architecture gates are complete.


## 18. PoC-03 follow-up — viewport pan/zoom prototype and selection repaint correction

**Updated:** 2026-11-19  
**Status:** Test source committed; Flutter runtime execution pending.

### Viewport test artifact
- File: `test/engine_poc/canvas_viewport_poc_test.dart`
- Commit: `c9655bbe2f915b43353ba401fe9d03a8c8a81529`

### Cases authored
- Page-to-viewport and inverse coordinate mapping after combined zoom/pan.
- Zoom clamping to a provisional range of 0.5x–4.0x.
- One-pointer drag pan prototype using the scale gesture recognizer.
- Two-pointer pinch prototype; moving fingers apart is expected to increase zoom while the focal midpoint stays fixed.

The zoom range is a test prototype assumption, not a product-approved setting. Gesture event behavior and expected test values require execution on the Flutter test runtime and Android device.

### Selection painter correction
- File: `test/engine_poc/canvas_selection_resize_poc_test.dart`
- Corrective commit: `7b4357179222263b34db255cdc6bca2ad7f681cf`
- The prototype painter now snapshots the selected-ID set instead of retaining the mutable state set. This avoids a false unchanged-state comparison in `shouldRepaint` when selection mutates in place.

### Updated Canvas PoC coverage map

| Capability | Evidence | Status |
|---|---|---|
| Transform/inverse transform | Pure coordinate tests | Authored, unexecuted |
| Tap selection / page-space drag | Gesture widget test | Authored, unexecuted |
| Overlap hit priority | Reverse-Z fixture | Authored, unexecuted |
| Multi-selection state | Widget fixture | Authored, unexecuted |
| Resize math/minimum size | Pure helpers | Authored, unexecuted |
| Page-edge clamp | Pure helper | Authored, unexecuted |
| Snap rounding | Pure helper | Authored, unexecuted |
| Pan | Scale-gesture widget prototype | Authored, unexecuted |
| Pinch zoom | Two-pointer widget prototype | Authored, unexecuted |
| Actual resize handle | Not yet implemented | Pending |
| Gesture multi-select | Not yet implemented | Pending |
| Visual snap guides / alignment | Not yet implemented | Pending |
| Canvas Undo/Redo command integration | Not yet implemented | Pending |
| Multi-page performance | Not measured | Pending |

### Architectural implication
The PoCs continue to support a product-owned viewport and interaction layer over page-space document coordinates. Pan and zoom are viewport state, not persisted element geometry. Page/document coordinates remain canonical. Zoom limits and gesture policy must be product decisions informed by usability testing, not inherited from this prototype.

**Next:** implement a minimal actual resize-handle gesture in the test prototype (not production UI), then test snapping behavior with movement deltas and page coordinates. After Canvas interaction coverage, proceed to the Geometry engine's typed primitives and editability PoC; Phase 2 remains open until all engine gates and the architecture decision are documented.


## 19. PoC-03 follow-up — real resize-handle drag widget

**Updated:** 2026-11-19  
**Status:** Widget test source committed; execution pending.

### Artifact
- File: `test/engine_poc/canvas_resize_handle_poc_test.dart`
- Initial commit: `e88da7d3d25b7f61fc8e5ee64a4a14366b89a929`
- Source correction: `82a57b1c70562cd89c7972f86f1fdbc69976dcba`

### Interaction implemented in test prototype
- A visible bottom-right resize handle with a drag recognizer.
- Width and height update from page-space drag delta.
- Minimum size is enforced.
- Resizing is bounded by the page right and bottom edges.
- Widget tests assert both normal drag sizing and edge-constrained sizing.

### Caveats
This is a small gesture prototype, not production canvas code. It covers only bottom-right resizing of a rectangular element; other handles, aspect-ratio lock, rotation, multi-selection resize, transformed viewport resizing, and Undo/Redo remain unimplemented. The Flutter test runtime is unavailable in this session, so the assertions are authored but not executed.

**Next:** test grid snapping during element movement (not only helper rounding), including negative coordinates and snapping enable/disable behavior; then move to Geometry primitives PoC if the remaining Canvas interactions are adequately bounded. Phase 2 remains open.


## 20. PoC-03 follow-up — snapping integrated with page-space movement math

**Updated:** 2026-11-19  
**Status:** Source committed; runtime execution pending.

### Artifact
- File: `test/engine_poc/canvas_snap_move_poc_test.dart`
- Commit: `dd4849e053a4728f3ffef71adda89f2250f724dd`

### New assertions
- Snap final page-coordinate position to a grid after applying movement delta.
- Preserve fractional movement when snapping is disabled.
- Clamp the moved rectangle to page bounds.
- Validate snapping for negative values.

### Important behavior distinction
This prototype snaps the element's resulting top-left position, not the pointer itself. Page-edge clamping occurs after snapping and can result in a final position that is not a grid multiple if the page edge is not aligned to the grid. The product must later decide whether to snap origins, edges, centers, guides, or combinations, and how to reconcile snapping with bounds.

**Next Canvas gate:** review interaction coverage and edge cases, then begin the Geometry PoC with typed editable primitives (line, circle, rectangle, triangle, angle/arc and labels) and explicit geometry hit-testing. Canvas remains research-only; no production implementation or dependency adoption has occurred.


## 21. PoC-03 Canvas interaction follow-up — resize-handle and snap movement

**Updated:** 2026-11-19  
**Status:** Test sources committed; runtime execution pending.

- Resize-handle widget prototype: `test/engine_poc/canvas_resize_handle_poc_test.dart`
- Commits: `e88da7d3d25b7f61fc8e5ee64a4a14366b89a929`, source correction `82a57b1c70562cd89c7972f86f1fdbc69976dcba`
- Snap movement math: `test/engine_poc/canvas_snap_move_poc_test.dart`
- Commit: `dd4849e053a4728f3ffef71adda89f2250f724dd`

The resize widget exercises a real pointer drag on a bottom-right handle and checks normal growth plus right/bottom page-edge constraints. Snap-move tests distinguish snapping the final element origin from unsnapped fractional movement and then applying page-bound constraints. These prototypes remain isolated from production code and are unexecuted due to unavailable Flutter runtime.

## 22. Geometry engine — typed primitive hit-testing PoC started

**Updated:** 2026-11-19  
**Status:** Test source authored and committed; execution pending.

### Artifact
- File: `test/engine_poc/geometry_primitives_poc_test.dart`
- Initial commit: `ebd68e435ec4f59ead33c6dcb9a88c2c292859b0`
- Source correction: `5f9458c45f94edf8fce4214d195622c98324b405`
- Numeric type correction: `a9423ca6fd1fd1a95c03da51537740f624aad7c1`

### Typed primitives currently modeled
- Line segment with point-to-segment distance and tolerance-based hit-testing, including a degenerate segment.
- Circle outline hit-test with radial tolerance.
- Rectangle hit-test with an inflated selection tolerance.
- Triangle containment plus edge tolerance, including degenerate-triangle fallback to edge checks.
- Angle model with radian/degree measurement and zero-length ray handling.

### Test cases authored
- Line near/far hits and endpoint behavior.
- Degenerate line.
- Circle circumference selection, interior non-outline selection, and outside tolerance.
- Rectangle border vicinity.
- Triangle interior and near-edge/outside points.
- Right-angle measurement (90 degrees).

### PoC limitations
The primitives are test-only data types, not the final persisted element schema. No drawing UI, labels, arrowheads, line styles, arc representation, coordinate transforms, drag-editing, snapping guides, serialization, or PDF export are included. Hit-test policy may differ by tool: filled shapes should select interior, while outline-only shapes should use distance-to-boundary. These semantics must be explicit in engine contracts rather than generalized accidentally.

**Next Geometry work:** add a robust arc/angle hit-test and editable control-point model, then assess serialization stability and page-coordinate transformations. No production implementation or package dependency has been introduced.


## 23. Geometry PoC follow-up — arcs and immutable control-point edits

**Updated:** 2026-11-19  
**Status:** Test source extended and committed; execution pending.

### Added model coverage
- `GeometryArc`: center, non-negative radius, start angle and signed sweep; hit-testing checks both radial tolerance and whether the point's polar angle belongs to the sweep. Positive sweep follows screen coordinates (+Y downward); negative sweep follows the reverse direction. Sweeps of at least one full revolution accept all circumference angles.
- `GeometryControlPoints`: immutable point collection with indexed movement returning a new value; original collection remains unchanged.

### Added test cases
- Positive quarter-arc accepts points on its endpoints/interior sweep and rejects a point outside the sweep.
- Negative quarter-arc accepts reverse-direction point and rejects the opposite point.
- Control-point movement preserves original state and unaffected points.

### Artifact and status
- File: `test/engine_poc/geometry_primitives_poc_test.dart`
- Commit: `8bce4499ed7cb99c19eb0deb1408ec9beca2ea4e`
- These tests are authored, not executed. No production geometry code or dependency has been added.


### Remaining geometry research gates
- Explicit fill-versus-outline hit-testing policy for each shape.
- Editable labels and control-point/handle semantics.
- Serialization and schema stability for each primitive.
- Transform-aware hit-testing and resize/edit gestures.
- Geometry rendering and PDF/vector export comparison.
- Numerical edge cases, including zero radius, zero sweep, full sweep and near-degenerate triangle behavior.


## 24. Geometry PoC — arc angular hit-testing

**Updated:** 2026-11-19  
**Status:** Test source committed; execution pending.

- File: `test/engine_poc/geometry_primitives_poc_test.dart`
- Commit: `a2e951eca038712e5a2c5912d1a2a8160dc2f8c4`
- Added `GeometryArc` model: center, radius, start angle, signed sweep angle.
- Hit-testing combines radial distance tolerance with angular sweep membership; supports clockwise and counterclockwise sweeps and full-circle sweep values.
- Tests cover endpoints, interior sweep point, point outside sweep, radial tolerance, and negative sweep.


**Limitations:** test-only model; angle convention, invalid-radius policy, coordinate-space behavior, edit handles, serialization, and rendering remain open contract decisions. Flutter tests remain unexecuted in the current environment.


## 25. Chemistry renderer research update — package claims and evaluation risks

**Updated:** 2026-11-19  
**Status:** Research only; no package selected or added.

### Candidate evidence from package documentation
- `flutter_tex` advertises offline rendering after setup and a `Math2SVG` path that uses Flutter/vector rendering without WebView, alongside a separate WebView-based `TeXView` option. The project must test initialization/setup, offline behavior, Android compatibility, memory and PDF output rather than assume these claims hold in our deployment.
- `val_latex` advertises pure-Dart LaTeX parsing/layout, RTL math, mhchem commands including `\\ce`, diagnostic handling for invalid/incomplete input, source spans, and normalized LaTeX serialization. The package is very recent; advertised breadth and performance are vendor/package claims and require a shared corpus PoC.
- `flutter_math_fork` remains the existing dependency and baseline; its docs describe a pure Dart/Flutter KaTeX-style renderer and selectable math as experimental. Existing integration reduces migration risk but does not establish chemistry support or PDF parity.
- `flutter_ai_chat_markdown` demonstrates an mhchem transform feeding a math renderer, but it is chat-Markdown-focused. It is not shortlisted as the exam chemistry engine; its transform is reference material only if code/license review is justified.

### Source links
- https://pub.dev/packages/flutter_tex
- https://pub.dev/packages/val_latex
- https://pub.dev/documentation/flutter_math_fork/latest/
- https://pub.dev/packages/flutter_ai_chat_markdown


### Chemistry PoC design (pending)
Use one corpus for all candidates: simple formulae (H2O, CO2), polyatomic subscripts (H2SO4), ion charge (Fe^2+), state symbols, single/double/reversible arrows, coefficients, reaction alignment, organic structural shorthand, Arabic text adjacent to formulae, malformed/incomplete chemistry input, and a balanced reaction. Record initialization cost, offline success, layout dimensions, error behavior, source round-trip, APK size/dependency impact and PDF output. Screen-only success is not an acceptance result.


### Current direction
No chemistry renderer is selected. Existing `flutter_math_fork` is the baseline; `val_latex` is an interesting high-coverage challenger with RTL/mhchem claims but high maturity risk; `flutter_tex` is a fallback to test for offline/vector setup and integration cost. Do not add dependencies until a local, repeatable comparison can be run.


## 26. Geometry PoC follow-up — signed arcs and immutable control-point edits

**Updated:** 2026-11-19  
**Status:** Source verified on branch; Flutter test execution remains pending.

- GeometryArc now uses a named-parameter constructor with radius assertion, signed sweep angles, and hit testing against radius plus angular sweep.
- Coverage includes positive and negative sweep, zero sweep, full-circle sweep, and arc endpoint selection.
- `GeometryControlPoints` provides an immutable point collection; `move(index, next)` returns a new collection and leaves the original unchanged. Index validity relies on List indexing rather than a custom validation policy.
- Duplicate arc implementations and duplicate legacy-constructor tests were removed; the test file was verified to contain one GeometryArc definition.


**Open questions:** angle semantics must be standardized (Flutter screen coordinates, Y-down), tolerance should be transformed to viewport-independent logical units, and arc endpoint/control-point editing should be integrated with commands/Undo-Redo only after engine contracts are defined.


## 27. Assets Engine — baseline implementation audit

**Updated:** 2026-11-19  
**Status:** Code inspection only; no changes to production files.

### Verified existing implementation
- Dependencies include `image_picker`, `file_picker`, `path_provider`, `image`, `share_plus`, and `cross_file`.
- School-logo replacement uses `ImagePicker` with gallery source and copies the chosen image into app-owned `ProfessionalExamEditor/Branding` storage; the resulting path is persisted in sheet settings.
- Page elements are currently represented by a flat `ExamElement` with `type`, geometry, and string `content`. Image/background payloads appear to be path-based in the current model.
- Embedded-project payload construction scans page elements of type `image` or `pdf_background`, reads existing files, and embeds them as Base64 keyed by path. The custom school logo is embedded separately because it lives in sheet settings.

### Architectural gaps / risks
- Asset paths are currently acting as identity keys. Stable asset IDs and an asset metadata registry are not established in the canonical schema.
- Portability relies on project-embedding behavior rather than a documented asset lifecycle and manifest; missing-file and restore semantics need explicit tests.
- Image picking and import flows should be audited separately for camera, gallery, file selection, image compression, crop/rotation, duplicate imports, permissions and cleanup. The gallery logo flow is verified; full camera/image-element support is not asserted from this inspection.
- Asset references need clear ownership and deletion policy so deleting an element does not accidentally delete shared files.
- PDF pages/backgrounds and ordinary images should share storage/portability primitives without conflating their rendering or editing behavior.

### Proposed Assets PoC (pending)
Build an isolated testable registry concept with immutable asset IDs, metadata (source type, MIME, file name, byte length, optional dimensions), and an element reference independent of filesystem path. Exercise import/copy, duplicate-file handling, missing-file detection, embedded backup/restore resolution, and deletion/reference-count behavior. Compare the proposed registry with current path-keyed embedding; do not change the production schema until the PoC and migration impact are reviewed.


### Conclusion
The current app has a useful foundation for local file picking and portable project payloads, but it does not yet demonstrate a fully centralized asset engine. Asset registry, stable IDs, lifecycle and restore validation remain Phase 2 research/contract tasks.


## 28. Geometry PoC follow-up — arc hit-testing and endpoint tolerance review

**Updated:** 2026-11-19  
**Status:** Source refinement committed; Flutter execution remains pending.

- The Geometry test file was fetched again before editing because the branch had changed during the work; the stale SHA conflict was not forced or overwritten.
- Consolidated the arc implementation into a single class and retained the existing named constructor/API already used by the branch's test corpus.
- Arc hit-testing now measures radial distance while the queried angle lies on the sweep, and otherwise measures distance to the nearest arc endpoint. This improves touch selection near endpoints without treating the excluded quadrant as part of the arc.
- Existing tests cover positive and negative sweeps, zero sweep, full-circle sweep, and radial tolerance. A new test covers near-endpoint selection outside the angular sweep.
- Control points remain an immutable, index-addressed prototype. This is explicitly not the final persisted model; stable IDs and serialization are still design gates.

**Review note:** GeometryArc's screen-coordinate sign convention (positive Y downward) is intentional for the Flutter canvas prototype. Math notation may use a different convention; conversion must be explicit at the rendering boundary. No test was executed because Flutter runtime is unavailable.


### Geometry edge-case and angle-selection addendum
- Added tests for zero-sweep arcs (only the start point is selectable within radial tolerance) and full-circle sweep.
- Added ray hit-testing for the angle model so either ray can be selected near its segment; the interior wedge is not selected by this ray-only rule.
- Added a non-negative radius assertion to the circle model.
- Latest Geometry PoC source commit: `0c2a15d07050deb2be794af7494ff5a4d7b4fe09`.
- All geometry assertions remain unexecuted. Angle arc rendering, angular labels and filled-wedge selection semantics remain separate decisions.


## 29. Assets Engine — image-processing technology scan

**Updated:** 2026-11-19  
**Status:** Research shortlist only; no dependency selected or added.

### Exam-editor asset requirements
- Import images; crop, resize with aspect-ratio control, rotate/flip, compress/encode, inspect dimensions, and preview.
- Store image assets independently; page elements should reference asset IDs and geometry instead of embedding repeated binaries into document JSON.
- Processing must not block the UI; evaluate isolate/native processing for large images and low-memory Android devices.
- PDF/export must validate image orientation, alpha/transparency, quality, and memory behavior.

### Candidate technologies
1. **Dart `image` package** — broad format support and pure-Dart crop/resize/rotate/flip/filter/drawing operations; includes a Command API for isolate processing. Baseline candidate; benchmark large-image memory.
2. **`image_crop_compress`** — native-first crop/compress/resize/rotate pipeline and editor UI, advertises Android/iOS. Requires device PoC for maturity, dependency footprint, and API stability.
3. **`document_scan_editor`** — document crop/perspective correction and enhancement, Android-focused per package metadata; potentially useful for scanned sheets but not ordinary question illustrations. Model/license provenance must be checked.
4. **`flutter_image_clip`** — crop UI plus isolate-backed/file-backed operations, previews, cancellation, and large-image handling; candidate for comparison only.
5. **`image_forge_core`** — native/Rust processing including resize/crop/rotate/compress and GPU paths; platform/build/native-binary and license implications require investigation.

### Provisional engineering direction
Keep asset metadata and lifecycle product-owned (asset ID, original/derived variants, dimensions, MIME/format, placement references). Treat image-processing package selection as replaceable behind an Assets service. Compare baseline Dart processing against one native/isolate challenger; do not add multiple overlapping engines to production.

### Source links
- https://pub.dev/packages/image
- https://pub.dev/packages/image_crop_compress
- https://pub.dev/packages/document_scan_editor
- https://pub.dev/documentation/flutter_image_clip/latest/
- https://pub.dev/packages/image_forge_core

**PoC acceptance tests (not yet authored):** large JPEG/PNG import, EXIF orientation, alpha PNG, crop coordinates, resize without unintended upscaling, rotate/flip, compression size/quality, background processing, corrupt-image error handling, target-device memory profiling, asset-reference persistence, and PDF parity. Package pages are claims, not verification.


## 30. Exam & Question Engine — baseline model audit

**Updated:** 2026-11-19  
**Status:** Model inspection only; no production schema changes.

### Verified baseline
- `ExamDocument` has a `schemaVersion` and serializes page data plus sheet settings into a JSON payload.
- `ExamPage` stores dimensions, imported-PDF marker, and a list of `ExamElement` values.
- `ExamElement` is a flat positioned element with type string, geometry, content string, optional font size, bold/italic, text alignment, two side labels, and optional question group ID with segment index/count.
- The existing question-group/segment fields provide a partial logical-question identity across visual fragments, but the model does not yet establish a complete typed question domain with question kind, choices, answer key, marks, nested parts, validation rules, numbering policy, or page-flow constraints.


### Architectural gap
Exam semantics should not remain implicit in arbitrary `type` strings and `content` text. A typed question model should distinguish a logical question from its visual/rendered elements and compose typed content blocks (text, math, chemistry, geometry, assets) while preserving stable IDs and schema migration. Existing legacy element types and grouped segments require a compatibility mapping in Phase 3; do not discard or reinterpret them in Phase 2.

### Proposed Exam Engine PoC (pending)
- Define a small typed model for a multiple-choice question, short-answer question and multi-part question, with stable IDs, marks, choices, optional answer data, and typed content blocks.
- Validate required fields, mark totals, choice IDs, numbering, and nested-part ordering.
- Round-trip the model through JSON and test backward-compatibility mapping from legacy flat elements without mutating original legacy data.
- Test how logical question IDs map to page fragments and how page-flow constraints are represented separately from Canvas coordinates.

**Conclusion:** Current schema is a usable positioned-element document base, but the specialized exam/question domain contract is not yet established. Phase 2 must define this boundary; Phase 3 will audit legacy behavior before migration implementation.


## 31. Chemistry renderer research refresh

**Updated:** 2026-11-19  
**Status:** Candidate comparison refined; no technology selected.

### Current candidates and published claims

- **flutter_math_fork (existing baseline):** lowest integration risk because it is already in the project. Chemistry coverage through mhchem-like syntax still must be verified against a real school chemistry corpus; existing math widget smoke tests are not proof of chemistry support.
- **val_latex / val_latex_flutter (challenger):** current package documentation advertises pure-Dart/native Flutter rendering, RTL math, mhchem including \ce and \pu, source-span/selection support, and recoverable diagnostics. Its breadth and relative ecosystem maturity remain unverified for this project; these are package claims, not our test results. Docs: https://pub.dev/documentation/val_latex/latest/ and https://pub.dev/documentation/val_latex_flutter/latest/.
- **flutter_tex (fallback):** current docs advertise offline rendering, LaTeX/TeX/MathML/AsciiMath, Math2SVG as a pure Flutter path, and a WebView-based TeXView for richer content. Offline setup, Android startup/memory, package size and export behavior need direct verification. Docs: https://pub.dev/documentation/flutter_tex/latest/.

### Chemistry-specific test corpus to add

1. Simple subscripts: H2O, CO2, NH3.
2. Multi-level formula: H2SO4, Ca(OH)2.
3. Ionic charges and superscripts: Na+, SO4^2-, NH4+.
4. State symbols: (s), (l), (g), (aq).
5. Reaction arrows and reversible arrows.
6. Balanced equation with coefficients and multi-product layout.
7. Arabic question text adjacent to formulas, including Arabic-Indic digits and punctuation.
8. Malformed or incomplete formula input must not crash editing; source must be preserved.

### Decision implications

Chemistry notation should be stored as source or a typed chemistry payload rather than flattened display text. Rendering success alone is insufficient: editing, source round-trip, fallback diagnostics, offline behavior, dimensions, and PDF/print parity are independent gates. No new package or production code was introduced in this research update.


## 32. Exam & Question Engine — baseline schema audit

**Updated:** 2026-11-19  
**Status:** Code inspection; requirements gap analysis, not a production change.

### Existing document structure
- `ExamDocument` carries identity/title/subject/date, schema version, grade, page list, and sheet settings.
- `ExamPage` stores dimensions, imported-PDF marker, and element list.
- `ExamElement` is currently a generic positioned element with type string, x/y/width/height, content, basic text style/alignment, side labels, and optional question-group/segment metadata.
- JSON persistence is versioned at the document level, but the question model remains element-oriented rather than typed-question-oriented.

### Engineering implication
The future Question Engine should not force every exam question into a single text blob or immediately replace the existing legacy element model. Define a typed logical question (stable question ID, question kind, prompt/content blocks, answer/options where applicable, points, numbering/metadata) and a separate layout/render representation that may split a question into segments across pages. Preserve legacy compatibility through explicit migration/adapters and keep image/math/geometry references as typed content blocks or asset IDs rather than embedding raw binary data.

### Open contract decisions
- Supported question kinds and answer structures (MCQ, true/false, short/long answer, matching, fill-in, etc.).
- Separation between logical question identity and page fragments; segment order and page-break rules.
- Stable numbering, scoring/marks, optional answer key, teacher-only data, and student-facing rendering.
- Schema version migration, unknown element/type preservation, import mapping, and safe round-trip behavior.
- Editing commands and undo/redo should operate on logical questions or explicit layout operations with deterministic effects.

No production schema changes or dependencies were made during this audit.


### Arc selection semantics refined
Code review of the latest Geometry PoC confirms that arc hit-testing now falls back to endpoint distance when the pointer angle lies outside the sweep. This makes arc endpoints selectable within tolerance without treating the entire circle as selectable. A dedicated endpoint-near/outside-sweep test was present in the latest fetched source and was reviewed alongside positive/negative sweep, zero sweep and full-circle tests. Latest fetched Geometry source blob: `943d270d83ed857044e9a58d27843c2b9a7c4807`. These tests remain unexecuted.


## 33. Chemistry engine source cross-check — offline rendering and mhchem candidates

**Updated:** 2026-11-19  
**Status:** Candidate review only; corpus PoC still required.

- `flutter_tex` currently advertises MathML/TeX/LaTeX/AsciiMath and offline math/chemistry rendering. Its options include a Flutter-based Math2SVG path and a WebView-based TeXView path. This creates a key PoC question: which path actually supports the chemistry corpus offline with acceptable Android release behavior, SVG/vector export and initialization overhead?
- `val_latex` advertises pure-Dart rendering, broad command/environment coverage and mhchem chemistry. Its package maturity and claims require verification against our corpus; do not assume advertised breadth equals compatibility.
- `flutter_ai_chat_markdown` documents an mhchem transform that converts `\\ce{}` input into plain LaTeX for `flutter_math_fork`, including formulas, subscripts/superscripts, arrows, state symbols and ionic charge. This is useful as a transform reference, but the chat package itself is not selected as our renderer.

### PoC decision criteria
Compare the current `flutter_math_fork` baseline with one challenger using the exact same corpus and rendering/export targets. Evaluate equation parsing, chemistry syntax, Arabic adjacent text, malformed-input fallback, RTL, offline release mode, render latency, repeated-formula memory, widget lifecycle, and PDF parity. A separate WebView implementation must demonstrate it does not rely on remote network assets after installation.

### Source links
- https://pub.dev/packages/flutter_tex
- https://pub.dev/packages/val_latex
- https://pub.dev/documentation/flutter_ai_chat_markdown/latest/index.html

No package or dependency was changed.


## 34. PDF/Export Engine — existing implementation audit

**Updated:** 2026-11-19  
**Status:** Code inspection only; no production change.

### Verified baseline
- Export captures each rendered page from a `RepaintBoundary` to PNG using a high pixel ratio targeting roughly 2480 pixels across the capture, then places the raster image into an A4 PDF page with zero margins.
- The visual PDF is produced using the `pdf` package; the exported file is then reopened with `syncfusion_flutter_pdf` to attach an `exam_editor_project.json` payload containing the document and embedded Base64 assets.
- The attached project data supports a recovery/import path distinct from the flattened page appearance.
- Printing is handled through `Printing.layoutPdf`; sharing/export uses the generated PDF file.

### Limitations and risks
- Text and geometry in the visible PDF are rasterized, not selectable/editable vector content. Higher pixel ratio improves sharpness but increases memory and file size; it does not replace vector text.
- Preview/export consistency is achieved by raster capture of the rendered page, but print sharpness, accessibility/searchable text and large-page memory usage require separate evaluation.
- The project attachment format and asset path-keyed Base64 payload need versioned validation, corruption/missing-file handling and round-trip tests.
- PDF import, existing PDF backgrounds and generated output are different flows; the engine contract should separate them.

### Proposed PDF PoC (pending)
Render a minimal A4 sample with Arabic RTL text, selectable text, mathematical expression, geometry line/circle, image, and at least two pages using a vector/text PDF path. Compare text extraction, font embedding, vector sharpness, page dimensions, image handling, file size, memory, and physical-print result against the current raster capture. Verify that the same canonical document is consumed by both preview and PDF renderer and that portable project attachment restore remains intact.


### Conclusion
Current export is functional as a visual raster PDF with embedded editable project payload; it is not yet a vector/text PDF engine. The PDF renderer is a critical architecture PoC and must not be considered solved by the existing export path.


## 35. Chemistry smoke-test corpus expanded

**Updated:** 2026-11-19  
**Status:** Additional test cases authored; execution pending.

- Expanded the existing Math renderer widget smoke-test corpus with hydroxide, ammonium/hydroxide reaction, gas state notation, and iron oxidation-state notation examples.
- The cases intentionally probe mhchem-style support in the currently installed flutter_math_fork. They are not assertions that the renderer supports the syntax; mounting without exception is a limited widget smoke gate only.
- Artifact: `test/engine_poc/math_renderer_poc_test.dart`; update commit `483e373b6f3894c895a54c18f1b086b9abc8d830`.
- Chemistry-specific correctness, typography, source editing, visual rendering, PDF output, and offline runtime remain unverified without executing the tests and inspecting rendered output.


## 36. Storage & recovery — existing persistence audit

**Updated:** 2026-11-19  
**Status:** Code inspection only; no production changes.

### Verified baseline
- SQLite database is `professional_exam_editor_v1.db`; current database version is 2.
- The `exams` table stores document metadata and a JSON document payload; a creation-date index is present.
- Database upgrade from version 1 to 2 adds the grade column. Saves use replace by document ID; listing sorts newest first; delete is by ID.
- The document JSON includes a schema version and page data/sheet settings; elements currently serialize as flat typed-by-string records.
- Legacy import reads the prior SQLite index plus SharedPreferences XML, extracts per-document question payloads from `saveX.xml`, reconstructs pages/elements and imports records with a `legacy-` ID prefix.
- Exported PDF project attachments include document data and path-keyed Base64 assets; restore writes embedded assets back to app storage and rebuilds document references.

### Risks / missing gates
- DB migration version and document schema migration are separate version domains and need an explicit compatibility policy.
- Replace-on-save and import behavior need transactional integrity tests, including interruption, duplicate IDs, malformed JSON, and failed asset writes.
- Autosave, recovery after process termination, backup validation, restore conflict policy, schema migrations and asset cleanup need dedicated test evidence.
- The legacy importer estimates question layout and reconstructs a limited model; it must be treated as a compatibility importer, not lossless restoration. Phase 3 will document omissions and mapping behavior.
- Portable project attachment needs size limits, integrity validation, defensive parsing, and atomic restore; none should be assumed from code inspection alone.

### Proposed Storage PoC (pending)
Test document round-trip across current schema, simulated migration, database reopen, import/restore with embedded assets, corrupt/missing asset handling, duplicate legacy IDs, failed write rollback, and a recovery scenario. Establish stable IDs and migration rules before the new typed document schema is implemented.


### Conclusion
Current SQLite persistence and portable PDF attachment recovery are useful foundations. Full durability, schema migration, transaction safety and backup/restore behavior are not yet proven; Storage remains a shared infrastructure contract and Phase 2 research gate.


## 37. Geometry PoC — edge-case regression expansion

**Updated:** 2026-11-19  
**Status:** Test cases authored; execution pending.

The primitive test corpus was expanded after source review to include:
- triangle edge tolerance just inside/outside the configured hit radius;
- degenerate angle (zero-length ray) returns a finite zero angle instead of NaN;
- zero-radius circle selection behaves as a point circumference;
- immutable control-point editing throws a range error for an invalid index.

Latest test source: `test/engine_poc/geometry_primitives_poc_test.dart`  
Original commit: `9f3b61e6a3b6908a31bff29c51a4b57e54c16315`  
Matcher correction commit: `db3cdd02716a4b1de95dd3b41f42caa712bcccb0`  
Latest blob SHA: `6d657bfe005733e3167a4b8df626b877d428427a`

These remain authored tests only. No Flutter SDK is available in this environment, so compile/runtime validation is still pending.


## 38. Assets Engine — image lifecycle and storage research

**Updated:** 2026-11-19  
**Status:** Baseline architecture recommendations; no dependency changes.

### Confirmed constraints
- The asset engine must own durable local copies, not rely on picker/cache paths. Official `image_picker` guidance notes camera/picked media may live in temporary cache and must be moved to permanent storage when required.
- On Android, the picker flow may be interrupted if the host activity is killed under memory pressure; `retrieveLostData()` recovery is part of robust intake.
- Flutter's `path_provider` + `dart:io` documents/app-support storage model is suitable for durable app-private files, while cache directories may be deleted by the OS.

### Provisional asset lifecycle
1. Acquire through gallery or camera (current picker baseline).
2. Recover interrupted picker results at startup.
3. Validate type, dimensions and size; optionally normalize/compress only when justified.
4. Copy to app-owned permanent asset storage using generated stable IDs and safe filenames.
5. Register metadata in the document/asset catalog (id, relative path, MIME, dimensions, byte size, checksum, creation source).
6. Reference assets from document elements by stable ID; never persist temporary absolute picker paths as canonical references.
7. Cleanup only orphaned assets after verifying no document references them; backup/export should package referenced assets.

### Candidate notes
- Keep `image_picker` as the default acquisition path; do not replace it with a media-management package without a concrete requirement.
- `photo_manager` exposes gallery abstractions but is not required for simple picker intake; reconsider only if asset browsing/management becomes a first-class feature.
- Compression is a measured optimization, not an unconditional step: preserve diagram/text image clarity and original asset where practical.

### Source links
- Flutter image_picker: https://pub.dev/packages/image_picker
- Flutter path_provider: https://pub.dev/packages/path_provider
- Flutter file persistence recipe: https://docs.flutter.dev/cookbook/persistence/reading-writing-files
- photo_manager: https://pub.dev/packages/photo_manager

No package was installed or changed.


## 39. Exam & Question Engine — model and workflow research

**Updated:** 2026-11-19  
**Status:** Domain findings; contract/PoC still pending.

### Architectural direction
- Treat a question as a typed domain object, not as a styled text block. Use a discriminated type/kind and type-specific payload; validation and rendering are separate concerns.
- The canonical exam/document remains the single source of truth. Preview, question layout, export and answer-key variants should derive from it rather than maintain parallel copies.
- Question bank items should be reusable independently of their placement in a particular exam; placement/order/marks should be exam-instance data.
- Preserve offline-first local persistence, stable IDs, versioned schema, explicit validation and recoverable migration/backup.
- The first question-kind inventory should remain deliberately bounded and prioritize print workflow: single-choice, multiple-select, true/false, fill-in, short-answer, essay/structured, matching, ordering, and table-based question as candidates. Each kind must be evaluated against paper layout and answer-key needs before adoption.

### Research references
- OpenAssess architecture and interoperability overview: https://github.com/collinsherriff/openassess
- Quiz-Keeper question types, test preview and export patterns: https://github.com/mbryant02/Quiz-Keeper
- Quizcrate offline question-bank and backup workflow: https://github.com/Tnmying/Quizcrate
- Exam Builder document-driven model: https://github.com/DimalJay/exam-builder

These are references for patterns, not dependencies or direct adoption. The editor is a printable exam composition product, so online quiz delivery, grading analytics and student session features are outside the present scope unless later requirements explicitly add them.


## 40. Assets and Exam/Question engine baseline audit

**Updated:** 2026-11-19  
**Status:** Initial existing-model audit; contracts remain open.

### Assets — confirmed baseline observations

- The editor currently imports image selection via `image_picker`, file selection via `file_picker`, and uses app documents storage (`path_provider`).
- Custom school logo is copied into a local Branding directory and represented by a file path in sheet settings.
- Project payload construction scans page elements of type `image` / `pdf_background`, reads local files, and embeds bytes as Base64. A custom logo is handled separately because it is metadata rather than a page element.
- This demonstrates some portable-export behavior, but paths remain the identity in places and there is no verified central asset registry/stable asset ID contract.

### Assets risks and required PoC

- Repeated references may duplicate bytes unless a canonical asset ID/deduplication strategy is introduced.
- File path can become stale after restore, device migration or cleanup; missing assets need an explicit recoverable state.
- Image lifecycle requirements include camera/gallery/files, copy into managed storage, crop/rotate/scale metadata, original vs optimized bytes, MIME/dimensions, and safe cleanup only when unreferenced.
- Backup/import should package asset records and bytes, not depend on absolute device paths. Test duplicate references, missing file, invalid image, large image, and restored asset resolution.
- Existing dependencies are candidates, not a final approval: image_picker and file_picker must be checked for camera permissions, Android version behavior and source selection; offline document handling must not depend on remote URLs.

### Exam & Question engine — confirmed baseline observations

- ExamDocument contains document metadata and schema version; pages and sheet settings are nested in a JSON payload stored in SQLite.
- ExamPage stores dimensions, imported-PDF flag, and a list of elements.
- ExamElement is a flat type/content/geometry/style record with question-group identity and segment index/count fields. This is useful legacy compatibility evidence but not yet a sufficient typed question schema.
- The current question layout helper measures Arabic RTL text using TextPainter and returns a height; it does not represent question semantics or structured answer options.
- The template picker is a static list of Arabic prompt strings and numbering/marker strings; templates currently insert text, not typed question structures.

### Question model PoC acceptance criteria

- Question identity separate from rendered element/fragment identity; support split fragments without losing logical grouping.
- Typed question kinds (e.g. multiple choice, true/false, fill-in, short answer, essay, matching, calculation/diagram) with a versioned schema and validation.
- Subparts, options, correct-answer metadata when needed, marks at question/subpart level, instructions, numbering policy, ordering and reusable templates.
- Composition can reference text, math, chemistry, geometry and assets without flattening all content to a single string.
- Pagination/layout is a rendering concern; domain data must survive page-flow changes and be editable after save/reopen.
- Backward compatibility/migration from legacy string templates and flat ExamElement records must be explicitly tested; do not silently reinterpret existing content.

### Preliminary direction

Retain existing flat elements as a legacy-compatible representation during audit. Investigate a typed question/domain payload with stable IDs and explicit fragments; avoid premature schema migration or production implementation in Phase 2. Assets and question models must integrate through shared document IDs and command/history contracts rather than editor-page state.


## 41. Draft Engine Contracts — boundary proposal (not approved)

This section is a draft contract to review before Phase 2 closure. It is intentionally technology-neutral and does not introduce production interfaces.

### Canonical content shape
- Document: stable document ID, schema version, page definitions, school/exam settings, logical questions, typed content blocks and asset manifest.
- Page: logical page dimensions/format and ordered references to layout elements or fragments.
- Element/fragment: stable ID, logical owner ID (question or independent object), page-space bounds, z-order, type discriminator, typed payload and optional style.
- Typed content blocks: text runs, math source, chemistry source, geometry model and asset reference. Avoid using one untyped string for every engine.
- Viewport state (zoom, pan, selection) is ephemeral editor state and is not persisted as canonical document geometry.

### Engine contracts
| Engine | Inputs | Outputs | Must not own |
|---|---|---|---|
| Page & Canvas | page model + viewport + interaction events | render scene, selection/manipulation intents | question semantics, persistence |
| Text | text source/runs + style + width + direction | measured layout, render spans, edit operations | page placement, question numbering |
| Math | math source + display constraints | formula layout/render + diagnostics/source mapping where available | generic text document, page placement |
| Geometry | typed primitives + style + manipulation intent | geometry render, measurements, hit-test and updated geometry | viewport navigation, file persistence |
| Chemistry | formula/reaction source + constraints | structured/rendered chemical notation + diagnostics | generic math/text ownership, page placement |
| Assets | import request + bytes + metadata | stable asset reference, stored bytes, metadata, lifecycle results | page layout or element drawing |
| Exam/Question | logical question data + validation/context | validated domain objects, numbering/marks/page-flow intents | low-level text/math paint, viewport and file IO |

### Shared mutation contract
Mutations should be represented as typed intents/commands with stable target IDs and reversible before/after state where feasible. The shared command/history layer validates and applies mutations, owns Undo/Redo and coalescing policy, and then emits document changes. Engines may compute proposals but should not bypass the mutation boundary or directly mutate unrelated engines' state.

### Export contract
Preview and export read the same canonical document model. Each renderer owns its output-specific layout/painting; PDF rendering must not scrape the editor widget tree or depend on current viewport zoom. Asset resolution, font resolution and page layout inputs should be deterministic and explicit.

### Open questions before approval
- Is the logical-question model stored as a first-class document structure, or is it a stable owner ID referenced by page fragments?
- How are layout constraints, pagination and overflow represented without storing screen coordinates?
- What minimum content-block set is needed for the first production release?
- How will text/math source selection map to source spans and editing commands?
- How are assets referenced in document JSON and restored atomically?
- What are command boundaries for multi-engine edits (e.g. question insertion with text, math and image blocks)?

This contract proposal requires review against the legacy compatibility audit before final approval.


## 42. Assets registry portability PoC authored

**Updated:** 2026-11-19  
**Status:** Test source committed; execution pending.

- Artifact: `test/engine_poc/assets_registry_poc_test.dart`.
- Added an isolated asset-record prototype with stable ID, file name, MIME type and byte payload; Base64 export/import; ID resolution; duplicate-ID rejection; and missing-reference behavior.
- The prototype is in-memory and does not access gallery/camera/files, copy files, hash/deduplicate content, optimize images, clean storage, or integrate with ExamDocument. It is only a schema/portability smoke test, not a production asset engine.
- Commit: `fe7f2804aa86e3e102f958a1700471533afa5592`.
- Runtime execution remains pending because Flutter/Dart test tooling is unavailable in this work session.


## 43. Exam & Question typed-model PoC authored

**Updated:** 2026-11-19  
**Status:** Source committed; execution pending.

- Artifact: `test/engine_poc/question_model_poc_test.dart`.
- Prototypes typed question kinds, stable question/option/part IDs, multiple-choice options, subparts with independent marks, JSON serialization, and basic validation (required prompt/ID, non-negative marks, minimum options, unique IDs).
- Tests authored for JSON round-trip, marks at subpart level, malformed multiple-choice shape, duplicate option IDs, and negative marks.
- This PoC intentionally omits correct-answer metadata, rich content blocks, template instances, numbering policies, pagination, migration from legacy elements, and renderer integration. It is not a production schema recommendation.
- Source corrections were made after a GitHub fetch review; test execution remains unverified because Flutter tooling is unavailable.


## 44. Technology selection — preliminary baseline/shortlist matrix

**Status:** Decision framework; no final dependency approval. Scores are intentionally not assigned without executable PoC evidence.

| Area | Baseline / preferred architecture | Challenger / alternative | Selection posture |
|---|---|---|---|
| Page & Canvas | Flutter Canvas/CustomPainter, product-owned page coordinates | General canvas editor packages | Prefer native product-owned implementation; package adoption only if PoC proves lower total cost without schema lock-in |
| Text/RTL | Flutter native text primitives, explicit text-run payload | Flutter Quill/Delta | Keep native unless rich-span editing/selection evidence shows a material requirement unmet |
| Math | Existing flutter_math_fork | val_latex_flutter; flutter_tex | Compare shared corpus, RTL, offline, error fallback, dimensions and PDF; do not switch based on package claims |
| Geometry | Typed product-owned primitives and Canvas | General drawing/CAD packages | Product-owned model preferred for educational shape semantics and deterministic output |
| Chemistry | mhchem-compatible source conversion + renderer (not yet chosen) | val_latex; flutter_tex; existing math renderer | Highest-risk notation PoC; select only after formula/reaction corpus and offline release evidence |
 | Assets | image_picker/file_picker + managed app storage + registry | Retain intake packages; centralize asset identity, lifecycle and portable restore |
 | Exam/Question | Typed product-owned question/domain model | Avoid generic quiz platforms; maintain legacy adapter through Phase 3 |
 | PDF | Existing pdf/printing stack as baseline, vector/text layout | Existing Syncfusion PDF already present for inspection/attachment; avoid adding export stacks until measured | 
 | Storage | SQLite/sqflite + versioned JSON + explicit migrations | Retain baseline; strengthen transactional and recovery proofs |


### Required decision record for each technology
1. Candidate/version and direct official documentation.
2. Product-fit evidence and shared PoC results (not marketing claims).
3. Offline behavior, Android release build, startup/performance and memory.
4. Arabic/RTL, typography and school notation results where relevant.
5. PDF/print output and canonical document compatibility.
6. License and bundled-font/asset obligations.
7. Dependency/APK size and maintenance risk.
8. Rejected alternatives with explicit reasons and migration cost.
9. Decision owner/date and whether adoption is reversible.


### Decision rule
A package is not selected because it is feature-rich or popular. Prefer the smallest dependable solution that satisfies exam-specific requirements, preserves the canonical schema and offline workflow, and can be tested. Disqualifying failure in offline operation, source preservation, licensing, Android build, or output fidelity overrides a weighted score. Final scores remain pending until local runtime and export evidence exists.


## 45. PDF technology research — existing stack viability

**Status:** Official package documentation reviewed; no implementation or package selection change.

- The existing `pdf` package supports multi-page PDF creation through a widget-like layout API and low-level graphics, images and text using TrueType fonts. The current dependency is therefore a credible vector/text baseline rather than a raster-only library.
- `printing` integrates generation and print workflow and exposes preview/print operations; it should remain an output/print integration, not the canonical document renderer.
- Current `syncfusion_flutter_pdf` usage in the application is for reopening the generated PDF and attaching the portable project payload. Avoid overlapping PDF stacks until a concrete requirement and measured PoC justify one.
- PDF package support for TrueType fonts does not prove Arabic shaping, mixed-script bidi, line wrapping or font embedding quality for our bundled font. These are mandatory tests using the actual school font and exam samples.

### Official references
- https://pub.dev/documentation/pdf/latest/
- https://pub.dev/documentation/printing/latest/
- https://pub.dev/packages/syncfusion_flutter_pdf


### Technology direction
Keep `pdf` + `printing` as the first vector/text PoC target. The architecture should render canonical document data independently of the screen widget tree. If Arabic shaping, complex content or font embedding fail, investigate targeted alternatives rather than replacing the entire export stack prematurely.


## 46. Assets Engine — approved image lifecycle decision

**Approved:** 2026-11-19  
**Status:** Engineering decision approved for Phase 2 architecture; implementation remains deferred until the execution phase.  
**Decision:** Adopt the managed, ID-based image lifecycle below as the Assets Engine contract. This supersedes path-only image identity as the target architecture.


### Required lifecycle
1. Acquire images from camera or gallery using the existing picker baseline.
2. Recover interrupted Android picker operations at app startup using `retrieveLostData()` and route recovered results through the same validation/import pipeline.
3. Validate image readability, supported MIME/type, file size and pixel dimensions. Reject or safely handle unsupported, malformed and oversized files; do not crash the editor.
4. Copy accepted bytes into app-owned permanent storage. Temporary picker/cache paths must not be canonical storage.
5. Assign a generated stable asset ID that is independent of file name and absolute path. Use safe managed filenames; keep path as internal storage metadata only.
6. Register metadata in the asset catalog (at minimum: ID, relative managed path, MIME/type, dimensions, byte size, checksum, creation/import source, and optional original/optimized variant information).
7. Exam elements reference the stable asset ID, never a temporary picker path. Asset resolution is centralized and returns explicit missing/corrupt states.
8. Backup/export packages include the image bytes and metadata for assets actually referenced by the document/package. Restore validates payloads and resolves IDs without relying on the originating device's paths.
9. Delete an asset only after a reference check confirms that no document, reusable content, or in-progress operation depends on it. Cleanup is conservative; unresolved references prevent deletion.

### Integrity and recovery safeguards
- Import/copy and registry update should be designed to avoid dangling references: validate first, copy to managed storage, then register; handle failures and rollback/cleanup safely.
- Restore/import should validate the manifest and file contents, use integrity checks (checksum where adopted), and avoid partially replacing a valid document on failure.
- Preserve image clarity for exam diagrams, text and labels. Compression/normalization is optional and evidence-driven; retain originals when practical.
- Deduplicate by checksum only if implemented safely; stable IDs remain the document-facing identity and must not be derived from a mutable path.
- Missing, unreadable or corrupt assets should surface a recoverable placeholder/status rather than silently disappear or crash rendering.

### PoC and implementation acceptance tests
- Camera and gallery intake; interrupted-picker recovery.
- Unsupported format, corrupt bytes, excessive file size/dimensions and copy failure.
- Managed-file persistence after cache cleanup/restart.
- Stable ID survives rename/move of internal file; multiple references resolve to one asset record.
- Duplicate-content behavior and checksum integrity.
- Missing/corrupt-file resolution and recoverable UI state.
- Backup/export includes only referenced assets and restores them; path independence across devices.
- Reference-aware cleanup does not delete used assets and safely removes true orphans.
- Import/restore failure does not leave a document pointing to an unregistered or partial asset.

### Scope and implementation status
This decision adds no dependency and changes no production code during Phase 2. `image_picker`, `path_provider`, and app-private permanent storage remain candidates/baseline; exact registry/storage mechanics will be finalized through contracts and PoC evidence. The earlier in-memory portability PoC is insufficient to prove file lifecycle, Android recovery, atomicity, or cleanup; those tests remain outstanding.


## 47. Cross-engine coordinate/unit/angle contract review (2026-11-19)

See `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` for the consolidated draft across Document Core, Page & Canvas, Geometry, Text and PDF & Print. It separates page, local mathematical, workspace, viewport and device frames; proposes explicit conversion boundaries; and records the legacy 595×842 compatibility requirement.

This is a review artifact, not an approval. P1–P8 remain open; no production schema migration or implementation is authorized.

## 48. YouTube Source 02 — table structure architectural foundation (2026-11-22)

**Source:** Unified visual + audio feature list, Source 02, Section 1 (table creation and structure).
**Status:** Phase 2 architectural foundation/contract requirements only. No table-editor implementation is authorized or implied; Phase 2 remains open.

The following foundational capabilities must be addressed in Phase 2 contracts and cross-engine impact review so the Phase 3 table editor can be implemented without redesigning core systems:
- **Canonical typed table object:** represent a table as a first-class, editable document object rather than flattening it into text or a screenshot. Define its semantic structure (rows, columns, cells and cell content) and compatibility/serialization approach.
- **Stable identity and relationships:** define stable IDs for table, rows, columns and cells as needed; define ownership/relationships and how selections and mutations target the correct structures without relying on transient indices alone.
- **Structural mutation contract:** establish supported mutation intents for adding/removing rows and columns and changing table dimensions, with validation and command/history integration; leave the user-facing controls and full feature behavior for Phase 3.
- **Selection/edit-state boundary:** define how table/row/column/cell selection is represented separately from persisted content and how selection/highlight state is communicated across engine boundaries.
- **Document Core and persistence:** address typed payload serialization, schema/version migration, save/reopen integrity, stable identity and legacy compatibility without prematurely migrating production data.
- **Engine/shared-system boundaries:** review E1 Page & Canvas selection/placement/coordinates, E2 Text and RTL cell-content handling, E7 semantic table/content ownership, shared command/history and persistence, and PDF & Print consumption. Establish contract interfaces; do not implement the editor UI in Phase 2.
- **Rendering/output contract:** ensure screen rendering and PDF/print can consume the same canonical table data while keeping their renderers independent; define required fidelity and pagination test coverage.
- **PoC/validation planning:** identify minimum schema/round-trip and rendering/export checks, structural edits, selection targeting, multi-page behavior, and RTL content cases. Record evidence as pending until tests are actually run.

These are architecture prerequisites, not a claim that the table feature is implemented or that any engine contract has been finalized. Detailed controls and behaviors remain Phase 3 scope.

### 48.1 Source 02 — shared editing foundation across every question type

**User requirement:** The same editing method must apply to every supported question type, not only tables or matching questions. The shared interaction model and underlying editing contracts are common; question-specific tools may specialize the content operations but must not create inconsistent editing modes.

Phase 2 foundation/contracts to establish:
- shared edit-state and mutation lifecycle (select → explicit edit affordance → edit → confirm/cancel) reusable by text, images, tables, question objects and all question types;
- consistent object targeting, selection identity, independent property editing, and separation of transient selection/edit state from canonical document content;
- common contracts for insertion relative to surrounding content (above/below/left/right), add/remove, copy/replace, structural changes and clipboard handling;
- reusable styling/property model for background/no-color, border thickness/color, corner radius, text direction, font family/size/weight/color and dimensions, plus inside/outside spacing with per-side values;
- save/reopen, command/history, validation, preview/render and PDF/print contracts that preserve content, formatting and object relationships;
- shared editing behavior is to be designed across E1 Page & Canvas, E2 Text, E7 Exam & Question and relevant shared systems, without collapsing E1 and Geometry ownership.

Phase 2 does not implement these controls or approve a production schema by this addition. Define contracts, cross-engine impacts and PoC/acceptance coverage; retain the Phase 2 gates and evidence requirements.


## 49. YouTube Source 03 — universal exam editing interface and shared controls (2026-11-22)

**Source:** Video visual inspection plus audio transcript, unified feature extraction.
**Status:** Phase 2 foundation and contracts only. Phase 3 feature implementation remains deferred to its proper roadmap and gates.

**Mandatory cross-question rule:** The editing interface/model and editing method must apply consistently to every supported question, not be designed or implemented as a special mode for one question type. Question-specific content operations may differ, but common selection, edit entry, placement, formatting, confirmation, navigation, and applicable settings must use shared patterns and contracts.

Phase 2 must establish/review:
- Shared question/paragraph/object identity, selection and edit-state contracts that work across every supported question type.
- A common add-question workflow distinct from adding a paragraph/element within an existing question; common relative insertion/placement semantics where applicable (above, below, left, right).
- Shared page/viewport sizing and zoom contract, including the distinction between document/page dimensions and phone-screen display scale.
- Shared page navigation state and gestures, including button navigation and swipe, without question-specific navigation behavior.
- Global page-setting semantics and persistence: visibility toggles for header, question box, seat number, decorative frame/background and light ruling; explicitly define whether settings apply document-wide/all pages or per-page, with this source requiring all-page behavior for the described settings.
- Shared typography/property-editing boundaries for header text and supported objects, including font family and size; avoid creating inconsistent controls per question type.
- Save/reopen, undo/history if supported, validation, preview, and PDF/print consistency for the common editing and settings model.
- Cross-question PoC and acceptance coverage demonstrating the same interface/edit entry pattern on every supported question type, plus global-setting propagation across all pages.

No production UI controls, model migration, or implementation is implied by this Phase 2 addition; this is foundation/contracts and validation planning only.


## 50. License Center — approved architecture boundary (2026-11-23)

**Decision record:** [ADR-001 — License Center, Entitlements & Monetization-Ready Architecture](ADR-001-LICENSE-CENTER-AND-MONETIZATION.md).  
**Status:** Product decisions approved by the user; architecture checkpoint remains a mandatory pre-Phase-3 gate. This section is planning only and does not authorize implementation.

### Approved product model
- Trial is granted only through a unique, one-time code issued by the administrator. The administrator sets the duration and device limit; the clock starts on successful redemption using server time.
- Trial expiry switches the app to read-only: existing exams remain readable and export/recovery access remains available; editing/writing is disabled.
- Base is purchased once and creates a permanent, non-expiring use license. It is not a subscription.
- Pro is optional, initially monthly or annual, and is layered on top of Base. Pro expiry returns the user to Base.
- Maximum active devices are configurable per license by the administrator. Device transfer is supported under administrator-defined controls.
- Distribution is direct APK. Initial payment is local/manual, confirmed by the administrator before code issuance or Pro grant.
- The owner operates one mobile-first Arabic RTL web dashboard; no separate Android admin app is planned.

### Architecture preparation required at the checkpoint
- Central Entitlements contract consumed by all seven engines and shared systems.
- Versioned license and signed-certificate data contracts.
- One-time code redemption, atomicity, rate limiting, audit and admin permission boundaries.
- Device-key binding, transfer/revocation and signing-key rotation.
- Offline verification and bounded grace policy; 30 days remains proposed, not finalized.
- Trial read-only behavior, permanent Base semantics, Pro expiry fallback, and user-data preservation.
- Backup/restore, migration, identity, storage and PDF/print compatibility.
- Provider-independent advertising boundary only; no ad SDK or ad-dependent save/edit flow.

### Phase placement
The overall sequence is: **Phase 2 closure → Phase 2.5 Application Feature Consolidation & Scope Review → mandatory Monetization-Ready Architecture checkpoint → Phase 3**. The checkpoint is the final architecture gate immediately before Phase 3. No licensing backend, admin dashboard, payment processor, subscription UI, SDK or activation implementation is added in Phase 2 or Phase 2.5.

The actual License Center implementation is assigned to a distinct Phase 3 commercialization work package, after core editor contracts and data-protection behavior are stable and before paid public launch. It must not replace or silently reduce legacy parity and teacher-workflow acceptance.

### Delivery estimate and zero-cost target
The initial usable License Center MVP has a planning target of **7–10 working days**, excluding Phase 2/2.5, account verification, and unexpected integration/service issues. The mobile-only workflow targets GitHub for source control, Cloudflare Pages for the admin UI, Cloudflare Workers for the license API, and Supabase PostgreSQL/Auth for data/admin identity. Free tiers only; no billing method, paid upgrade, custom domain or automatic charge. Free-tier quotas, inactivity rules and availability must be checked at provisioning; zero-cost pilot is the target, not a guarantee of permanent free production hosting.

See ADR-001 for the full security, offline, admin, delivery and acceptance requirements.
