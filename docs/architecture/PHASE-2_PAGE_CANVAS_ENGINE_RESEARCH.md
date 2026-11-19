# Phase 2 — Page & Canvas Engine (E1) Research

**Updated:** 2026-11-19  
**Status:** Research in progress; architectural direction recommended, not implementation approval.  
**Project:** Exam Editor Pro — offline-first Android exam editor.  
**Phase boundary:** Research and contract design only. No production code or dependencies added.

## 1. Engine responsibility and boundaries

Page & Canvas Engine is the page workspace and interaction infrastructure. It owns:

- Page-space definitions and page boundaries, including page format, orientation, dimensions, and workspace presentation.
- Mapping between canonical document coordinates and viewport/screen coordinates.
- Viewport/camera state: zoom, pan, centering, fit-to-page/width, reset.
- Interaction routing and hit-test orchestration for page elements.
- Selection state, selection overlays, transform handles, move/resize intents, multi-selection, marquee selection, and alignment/snap guides.
- Z-order/layer presentation and page navigation/workspace composition.
- Efficient visible-page/visible-element rendering strategy and repaint invalidation boundaries.

It does **not** own:
- question semantics, question numbering, marks or exam validation (Exam & Question Engine);
- text shaping, rich text, caret/selection within text, or text measurement (Text Engine);
- formula or chemical expression layout/rendering (Math and Chemistry);
- geometric semantics/constraints (Geometry Engine);
- asset registry, file lifecycle, permanent image storage (Assets Engine);
- persistence, document schema authority, backup, Undo/Redo policy or PDF generation (shared/core services).

Canvas may issue interaction intents and rendering requests, but it must not become the canonical document model or directly write SQLite.

## 2. Product-fit conclusion

**Preferred direction:** product-owned, finite, page-based canvas using Flutter Canvas/CustomPainter and native widgets/gesture infrastructure. The A4 (or selected paper) page is a stable document-space rectangle. Viewport transformation is a separate camera matrix. Do not use an infinite whiteboard as the canonical exam surface.

This minimizes dependency on generic editor document models and gives the project control over:
- page dimensions, margins, print-safe guides, multi-page flow and page-specific constraints;
- typed content owned by other engines;
- deterministic export from document-space data, independent of current zoom/pan;
- touch ergonomics on phones, where the visible page is often smaller than its actual paper size;
- compatibility with future document schema, reusable question blocks and school modules.

This is an architectural recommendation based on product requirements, not yet runtime-proven.

## 3. Coordinate system and transformation contract

### Canonical document coordinates
- Use one stable, page-local coordinate system for persisted content. Prefer abstract logical page units mapped deterministically to PDF points; do not store viewport pixels, device pixels, zoom-scaled values, or screen offsets.
- Define page origin, axis direction, width/height, units, precision, and conversion rules in the Document Core contract before implementation.
- A4 portrait PDF dimensions are approximately 595.28 × 841.89 points; treat this as a PDF output mapping reference, not an implicit Flutter screen size.
- Page geometry is independent of device density and screen size. Device pixels are only a rendering surface concern.

### Viewport / camera
- Camera state (scale and translation; rotation should be disabled for the exam page unless a specific requirement justifies it) is transient UI state, not canonical document content.
- Implement explicit document-to-screen and screen-to-document conversions. Pointer/touch hit testing and element placement must inverse-transform input coordinates before consulting page-space geometry.
- Zoom should preserve the focal point under the user's pinch/zoom; pan should not mutate element coordinates.
- Fit-to-page, fit-to-width, center-page, reset zoom and a sensible bounded scale range are workspace actions.
- Camera bounds should be page-aware with deliberate workspace margins; avoid accidental dead gesture areas or inaccessible page regions.
- Transform math must be unit-tested for round-trip accuracy (page→viewport→page) at multiple scales, offsets, device sizes and page positions.

### Page presentation
- Page shadow, border, background, outside-page workspace, margins and print guides are view decoration, not document data unless a guide is an actual user-created object.
- Page clipping and export bounds must be explicit. Content outside the page should not accidentally appear in PDF output.
- Page backgrounds/templates should be represented as typed page configuration or managed assets, not painted into the viewport in a way that alters document coordinates.

## 4. Interaction model

### Interaction state is distinct from document state
Transient states include active tool, focused object, selection, hover, drag preview, resize/rotate handle, marquee, snap guides, camera, and gesture ownership. These are not saved as exam content. Persisted mutations go through a shared command boundary only when accepted/committed.

### Hit testing
- Hit testing uses page-space geometry after inverse camera transform.
- Define a deterministic precedence: active text editing/focus, transform handles, selected element, topmost eligible element by z-order, then empty page.
- Use expanded touch hit areas that are screen-space consistent at different zooms. Small visible handles must not become too difficult to tap at low zoom.
- Keep selection-handle geometry in screen space where appropriate so handle size and stroke remain usable regardless of zoom; convert the final operation into page-space deltas.
- Use bounding boxes as a first-pass broad phase, then precise shape-specific hit tests for geometry/paths where needed.
- Layer/z-order must be stable and independent of widget build order.

### Gestures and arbitration
The canvas needs explicit gesture modes/ownership rather than several overlapping GestureDetectors:
- tap: select/deselect or tool action;
- drag selected element: move preview then commit;
- resize handles: resize preview then commit;
- two-finger pinch: camera zoom;
- two-finger pan: camera pan;
- empty-area drag: pan by default or marquee when a selection tool is active (make mode explicit);
- text-editing gesture: delegated to Text Engine, never swallowed by canvas;
- geometry tool gestures: delegated to Geometry Engine, canvas handles routing and page coordinates;
- image/asset tools: delegated to Assets Engine while canvas owns placement/selection chrome.
Define priority and cancellation rules, including when a second pointer arrives mid-drag, the selected element changes, or the page changes.

Do not commit every pointer update to persistent storage. Preview updates should be transient; a single accepted gesture should produce a command/history item with before/after data. Shared command/history engine owns Undo/Redo and coalescing.

## 5. Selection, transforms and snapping

Required selection capabilities:
- single select, deselect, multi-select, marquee/lasso only if justified by the exam workflow;
- selection bounding box and transform handles;
- move, resize, and optionally rotate (rotation should be assessed against printed exam use; do not enable by default without requirements);
- keyboard/tool actions for select all, delete, duplicate, undo/redo, alignment and page navigation where supported;
- lock/unlock and prevent accidental manipulation of fixed page backgrounds or protected elements;
- alignment guides and snapping to page edges, margins, centerlines, other elements and spacing guides.

Snap calculations must be in document coordinates, while the visual snap threshold should be a fixed screen-space distance converted using current scale. Snapping must not cause jitter or trap elements; provide clear rules for priorities and release behavior.

For multi-selection, use stable element IDs and apply transforms consistently. Preserve individual element semantics and dimensions; a selection group should not require flattening content into an image.

## 6. Rendering and performance

### Recommended rendering split
- Page/background and static guides: low-frequency painter or separate repaint boundary.
- Content scene: engine-owned renderers with dirty-region/scene invalidation where feasible.
- Selection and handles: lightweight overlay that repaints independently from content.
- Text editing/caret: native editable widget overlay, positioned using a transform-aware anchor and owned by Text Engine.
- Toolbar/inspector/page navigation: ordinary Flutter widgets outside document paint layer.

Use CustomPainter/Canvas for page-scale drawing, not as a monolithic painter that owns editing state, persistence, and all engine semantics. Flutter CustomPainter supports repaint notifications and hitTest/semantics hooks; use semantics-aware widgets/overlays for interactive controls where they provide better accessibility.

### Performance requirements to validate
- Avoid rebuilding every page and every element on each pointer move or camera update.
- Use repaint boundaries only after profiling; too many boundaries increase memory/layer cost.
- Cull offscreen pages/elements for multi-page documents when the scene size warrants it.
- Cache expensive derived geometry/layout (but cache keys must include model revision, scale-sensitive inputs and font/resource revisions as appropriate).
- Images should use managed asset IDs and bounded decode sizes; avoid repeatedly decoding originals during camera movement.
- Repaint selection chrome without re-rendering all content.
- Keep drag preview smooth on representative low/mid-tier Android devices; establish a measured frame-time target and test with realistic exams (many text/math/image elements).
- Stress tests must include large element counts, long questions, multiple pages, images and repeated zoom/pan.

## 7. Accessibility and touch ergonomics

- Use screen-reader semantics and accessible labels for canvas actions and selection controls; a painted object alone is not a complete accessible interaction.
- Expose selected element type and available actions in a Flutter widget-based inspector/toolbar.
- Ensure touch target size, contrast and handle usability at minimum/maximum zoom; verify on real Android devices.
- Provide alternatives to drag-only actions where practical (position/size controls, alignment commands, keyboard support when available).
- Arabic UI direction and text direction must not mirror the mathematical/document coordinate system. Page origin and x/y axis semantics remain fixed regardless of RTL locale.

## 8. Multi-page workspace

- Canonical pages are discrete objects with independent page-space bounds and page settings.
- Workspace may display one page, continuous vertical pages, or page thumbnails/navigation; viewport presentation does not alter page identity or content.
- Page insertion, deletion, reorder, duplicate and navigation are document commands owned by Document Core/Exam structure, while canvas renders and routes interaction.
- For large documents, use a visible-page window or lazy page scene construction; do not instantiate/render every page at full detail unnecessarily.
- Page flow and question pagination remain Exam & Question/Layout responsibilities. Canvas must not silently split a logical question or rewrite content.

## 9. Candidate evaluation

### Flutter native baseline
Flutter Canvas, CustomPainter, Transform/Matrix4, GestureDetector/pointer routing and InteractiveViewer/TransformationController are the baseline building blocks. Native primitives allow the project to define a finite A4 workspace, custom gesture arbitration, coordinate conversions, overlays, and integration with its own typed document model. CustomPainter provides painting and optional hit-test/semantics hooks; InteractiveViewer provides pan/zoom, but its default constraints and gesture behavior require careful configuration for a page workspace.

### canvas_editor_flutter / canvas_core
The package offers a comparatively complete scene editor: viewport, selection, picking, snapping, layers, history, image import, extensions and export. However:
- It has its own CanvasScene document and core/renderer/editor package split. Adapting typed exam content and preserving our canonical schema requires a host adapter and potentially custom codecs/preparers.
- Package release cadence/version is very recent (0.24.0 in research snapshot), creating maturity/API stability risk.
- Current documentation states a Flutter 3.50+ requirement, which must be checked against the repository's actual Flutter SDK and release environment before even considering a prototype.
- Host owns persistence, media lifecycle and product-specific workflows, which is good boundary design but does not remove schema/interaction integration work.
**Disposition:** research challenger only; no dependency adoption.

### flutter_canvas_editor
Provides controller/document abstractions, selection, movement, resize/rotate, layers, history and custom nodes. Its published documentation indicates no host camera pan/zoom API, which is a major gap for a phone-based multi-page exam workspace. Its document model is also generic design-node based rather than exam-question based.
**Disposition:** useful feature/API reference; not selected as the engine.

### custom_interactive_viewer
Provides camera/viewer concerns (zoom, pan, focal-point preservation, bounds and coordinate conversions), but knows nothing about exam elements, selection, layers or document commands. It can be evaluated as a camera-only component, but it adds a dependency where native InteractiveViewer/TransformationController may be sufficient.
**Disposition:** camera challenger only; no dependency adoption.

### Infinite canvas packages (including fluera_canvas)
They are designed for drawing/whiteboard/infinite-scene workflows. Their scene models, free-space navigation and persistence assumptions are not a natural fit for finite print pages and canonical exam layout. Reusing individual algorithms may be useful only after license/source review.
**Disposition:** not a direct fit; no adoption.

## 10. Preliminary architecture proposal

Separate responsibilities into cooperating components (names are conceptual, not final class names):
1. **Page Workspace** — finite page presentation, workspace margins, multi-page navigation and page selection.
2. **Viewport Controller** — scale/translation, focal zoom, pan, fit/center/reset, bounds, coordinate conversion.
3. **Scene Renderer** — draws page, content through engine renderer adapters, background and guides.
4. **Interaction Router** — owns gesture state/mode, arbitration and delegates tool-specific actions.
5. **Hit-Test Service** — transforms pointer to document space, broad/precise hit tests, z-order precedence.
6. **Selection/Transform Overlay** — selection, multi-select, handles, drag/resize preview, guides.
7. **Snap/Alignment Service** — page/object snapping and alignment guide computation.
8. **Page Scene Provider** — builds/updates visible page scene, culling and cache/invalidation strategy.
9. **Command bridge** — emits typed intents to shared Document Core command/history boundary; never writes storage.

This is not a recommendation to create nine separate Flutter packages/classes immediately. The boundaries should be enforced logically and extracted only where warranted.

## 11. Canvas interaction state model (conceptual)

Possible state groups:
- Viewport: scale, translation, active page/viewport.
- Tool: select, text, math, chemistry, geometry, image, question, hand/pan.
- Selection: stable selected IDs, primary ID, bounds, lock state.
- Gesture: idle, tap, element drag, resize, marquee, camera pan/zoom, text editing, geometry creation.
- Preview: transient candidate geometry/document changes, snap guides, invalid-operation feedback.
- Commit: one validated command after gesture completion; cancel discards preview.

Avoid serializing camera/selection/gesture state into exam document JSON unless a future UX requirement explicitly calls for restoring the editor view separately.

## 12. PoC requirements and test matrix (not executed)

### Coordinate and camera tests
- Page-to-viewport and viewport-to-page round-trip across several scales and translations.
- Zoom focal-point stability (the scene point under the pinch focal point remains stable).
- Fit-to-page and fit-to-width for portrait/landscape and varying viewport sizes.
- Bounds behavior, page edges, workspace margins, no unreachable regions.
- Device rotation/window resizing without changing canonical page content.

### Interaction tests
- Tap topmost element selects it; tap empty page clears selection.
- Handles win hit-test priority over element body.
- Screen-size touch hit target remains usable across zoom.
- Drag/move preview changes no canonical data until commit; cancel restores original.
- Resize preserves intended anchor; clamps only according to explicit element/page policy.
- Multi-select movement applies same delta and preserves relative offsets.
- Snap thresholds remain visually consistent across zoom.
- Gesture conflict tests: canvas pan vs element drag, text selection, geometry tool, two-pointer arrival, page switch, interrupted drag.

### Rendering/performance tests
- Canvas repaint during camera motion does not trigger unnecessary model mutations or database writes.
- Static page/background and selection overlay invalidation are independently measurable.
- Offscreen pages/elements are culled or lazy-built when appropriate.
- Stress scenarios: 1, 3, 10 pages; varied element counts; large images; long text/math/chemistry.
- Profiling on low/mid-tier Android; record frame times, memory, decode cost, and jank rather than relying on a package's marketing benchmark.

### Accessibility tests
- Semantics for page navigation, selected elements and action controls.
- Non-drag alternatives for common operations.
- Touch handles at low zoom and contrast.
- RTL app shell does not invert document-space coordinate conventions.

**PoC gate:** no package selection and no engine closure until transform correctness, touch/gesture arbitration, multi-page performance, canonical-model integration, and export independence have evidence.

## 13. Risks and mitigations

| Risk | Mitigation |
|---|---|
| Camera matrix accidentally mutates document coordinates | Separate viewport state and canonical page model; transform round-trip tests |
| Gestures conflict with text/geometry editing | Explicit interaction modes/router and precedence tests |
| Generic canvas package locks the document schema | Canonical model remains product-owned; adapters and reversible PoC |
| Canvas repaint causes editor-wide rebuild or persistence churn | Separate overlays, transient previews, commit-on-end commands, profiling |
| Tiny selection handles at zoom-out | Screen-space handle size/hit area |
| Multi-page memory and rendering cost | visible-page windowing, culling, cache discipline, profiling |
| Export changes when user zooms or pans | PDF reads canonical document coordinates; independent renderer |
| RTL mirrors page geometry unexpectedly | fixed document coordinate contract; Directionality applies to text/UI only |
| Package SDK requirement exceeds project's baseline | verify Flutter/Dart SDK and Android build before prototype |
| Semantics missing for painted objects | accessible widget overlays and explicit semantics |

## 14. Research sources

- Flutter CustomPainter: https://api.flutter.dev/flutter/rendering/CustomPainter-class.html
- Flutter Canvas: https://api.flutter.dev/flutter/dart-ui/Canvas-class.html
- Flutter InteractiveViewer: https://api.flutter.dev/flutter/widgets/InteractiveViewer-class.html
- InteractiveViewer.builder: https://api.flutter.dev/flutter/widgets/InteractiveViewer/InteractiveViewer.builder.html
- InteractiveViewer boundary behavior: https://api.flutter.dev/flutter/widgets/InteractiveViewer/boundaryMargin.html
- InteractiveViewer interaction coordinate guidance: https://api.flutter.dev/flutter/widgets/InteractiveViewer/onInteractionStart.html
- canvas_editor_flutter: https://pub.dev/packages/canvas_editor_flutter
- flutter_canvas_editor: https://pub.dev/packages/flutter_canvas_editor
- custom_interactive_viewer: https://pub.dev/packages/custom_interactive_viewer
- fluera_canvas: https://pub.dev/packages/fluera_canvas

## 15. Current recommendation and next work

**Recommended baseline for PoC:** product-owned finite page scene using Flutter native primitives. Keep camera and document-space coordinates separate. Use engine renderer adapters and a selection overlay. Use native InteractiveViewer/TransformationController as the first camera baseline; test its constraints, transform/hit-test conversion and gesture arbitration in a page-specific prototype. A custom viewport controller may be required if native behavior cannot satisfy multi-page bounds, focal zoom, touch/gesture conflicts, or workspace constraints.

No package is approved for production. This research is not closed. Next research tasks:
1. inspect existing editor coordinate/gesture/page model to identify migration constraints (legacy compatibility);
2. define the page/document coordinate contract and transform formulas;
3. compare native InteractiveViewer with a camera-only challenger through a focused PoC;
4. refine engine contracts and integration with Text, Geometry, Assets, Exam/Question and PDF;
5. update the central Phase 2 roadmap and final deliverable checklist after the canvas research is sufficiently reviewed.


## 16. Legacy editor audit — repository evidence

**Reviewed:** 2026-11-19  
**Files inspected:** `lib/models/exam_document.dart`, `lib/features/editor/exam_editor_page.dart`  
**Status:** Static source inspection only; no runtime/device validation.

### Verified existing model
- `ExamPage` stores page width and height (defaults 595 × 842 logical units), imported-PDF flag, and elements.
- `ExamElement` stores stable element ID, type, x/y, width/height, content, style flags and alignment, optional question-group ID, and segment index/count.
- The model comment identifies coordinates as logical A4 points; actual page defaults are approximations (595 × 842), so future coordinate contract must specify exact units and tolerances.
- ExamDocument serializes pages and sheet settings as JSON inside the database record and includes schemaVersion.
- Editor currently maintains pages and sheet settings in local state and saves document snapshots to SQLite.

### Verified current editor/export behavior
- The editor's PDF export temporarily switches active page, obtains a RenderRepaintBoundary from the on-screen paper widget, captures it to an image at a calculated pixel ratio (target width about 2480 px), and inserts the raster page into a PDF A4 page.
- Export therefore depends on the rendered widget/page boundary and is not a canonical-model vector/text PDF renderer yet.
- The inspected code contains element addition and question placement calculations using page-local coordinates, but this audit excerpt does not establish the complete gesture/hit-test implementation or performance behavior.
- Imported PDFs are normalized to page dimensions around 595 × 842 points during generic import in the inspected code path; current generic PDF import is limited to three pages. These are legacy workflow constraints to assess, not necessarily future product limits.
- Branding logo path and imported image/page background paths are currently file-path based in portions of the model/payload; stable asset identity is a separately approved future Assets Engine requirement.

### Migration implications
1. Preserve existing page width/height and element x/y/width/height values through an explicit legacy adapter; do not silently rescale or reinterpret them.
2. Treat the current 595 × 842 dimensions as legacy approximations. New exact page-format definitions must use explicit mapping and a migration decision (including tolerance/rounding) rather than assuming they equal exact A4.
3. Establish canonical page units and coordinate origin before implementing camera/zoom, snapping, hit testing, selection and transforms.
4. Replace widget-capture PDF dependency only through a separate PDF & Print engine migration; Canvas must not force a simultaneous PDF rewrite.
5. Keep imported-PDF page limits and raster/background behavior as documented legacy behavior until a product decision is made; do not carry these limits forward automatically.
6. The inspected source does not provide evidence that transform, multi-select, snapping, gesture arbitration or camera architecture is already implemented. These remain open research/PoC tasks and must be verified against the full source before asserting absence.

### Evidence files
- `lib/models/exam_document.dart`
- `lib/features/editor/exam_editor_page.dart`

This audit is a source-based baseline, not a complete legacy compatibility audit (Phase 3 remains separate).
