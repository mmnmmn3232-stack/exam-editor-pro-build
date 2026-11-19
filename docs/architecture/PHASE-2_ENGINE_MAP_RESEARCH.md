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
