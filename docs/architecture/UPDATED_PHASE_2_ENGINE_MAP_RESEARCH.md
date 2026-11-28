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


## 17. Coordinate transformation contract (formalized)

For the first PoC, restrict camera transforms to uniform scale plus translation; no rotation, skew, or perspective.

Let document point p_d=(x_d,y_d), scale k>0, and viewport translation t=(t_x,t_y). Then:

p_v = k p_d + t

Inverse mapping:

p_d = (p_v-t)/k

These equations are conceptual. Production code should use Flutter Matrix4 and its inverse consistently, not duplicate hand-coded transform paths for rendering, hit testing, placement and snapping.

**Contract requirements**
- Camera transform is invertible and validated (finite scale/translation; nonzero scale).
- Camera state is transient and not part of the exam document's canonical element positions.
- Document point, viewport point and screen/global point types should be distinguishable at API boundaries to reduce accidental mixing.
- All gesture coordinates are converted from local viewport coordinates to page/document coordinates once, at the interaction boundary.
- Rendering, hit-testing, placement, selection bounds and snapping use the same transform definition.
- Page-local coordinates remain local to their page; page/workspace offsets are a separate transform, particularly in continuous multi-page mode.
- Numeric precision and rounding are applied at serialization/commit boundaries, not during pointer previews. Define tolerance in the canonical unit and test it.

### Round-trip acceptance
For valid points and transforms, document→viewport→document and viewport→document→viewport round trips must remain within a defined tolerance. Test corners, center, arbitrary points, negative workspace offsets, multiple pages, extreme permitted scales and translation. Tolerance must be selected based on canonical units and renderer behavior; do not arbitrarily round each frame.

## 18. Camera behavior contract

### Focal-point zoom
When zooming around a viewport focal point, the document point beneath the focal point should remain visually stationary unless constrained by camera bounds. This invariant must be tested. Flutter InteractiveViewer implements focal-point-preserving transformations and exposes interaction callbacks, but its gesture callbacks provide viewport event coordinates; scene conversion must use TransformationController.toScene or the equivalent shared camera service.

### Camera commands
Required commands: zoom-in/out, pinch zoom, pan, fit page, fit width, center page, reset view, center selected element (optional but useful). Camera commands should not mutate the exam content.

### Scale limits
Do not hard-code min/max scales from an example package. Derive and validate a practical range using:
- minimum scale sufficient to show the selected page and workspace controls;
- maximum scale sufficient to edit small content precisely without excessive rendering or inaccessible navigation;
- device viewport and page size;
- memory/performance limits and touch ergonomics.

Record the chosen values only after PoC/device tests. Provide a smooth bounded zoom and no abrupt jumps at limits.

### Bounds policy
Finite page workspaces require deliberate camera bounds. A user must not lose the page or strand it beyond reachable viewport space. Define how much surrounding workspace is permitted, whether the page can be centered at low zoom, how fit/reset behave, and whether bounds apply to a single-page or multi-page scene. Test both small and large viewports and pages in portrait/landscape.

## 19. Gesture arbitration and interaction state machine

The PoC must implement a documented priority/ownership scheme. Do not stack independent gesture detectors and hope Flutter's gesture arena resolves product semantics.

Proposed precedence:
1. Active text-editing/caret/selection gestures are owned by Text Engine.
2. Explicit transform handle interaction owns move/resize/transform.
3. Active tool (question, image, geometry, etc.) owns its creation/placement gesture.
4. Selected element drag owns move if drag begins inside its eligible hit region and no higher-priority owner exists.
5. Multi-pointer gesture owns camera pan/zoom when policy allows.
6. Empty-page single-pointer drag is pan by default; marquee is explicit select mode.

This precedence is a starting point and must be tested with actual Flutter gesture arena behavior. The product interaction router should own cancellation, pointer-count changes, page switches, interrupted gestures, and commit/discard semantics.

### Gesture lifecycle
- Pointer down: identify candidate owner; capture start camera/model revisions and pointer positions.
- Update: compute transient preview in document space; update guides/feedback only; no database writes.
- Pointer count/owner change: either cancel cleanly or transition by a documented rule; do not silently convert a partially committed element drag into camera pan.
- End: validate, emit one command through shared command/history layer, and commit once.
- Cancel: discard preview and restore original content/camera policy.
- Undo: one gesture corresponds to one logical history operation (with deliberate coalescing for repeated tool edits).

## 20. Snap and touch thresholds

Visual snap thresholds and handle/touch sizes are viewport-space quantities. Convert them to document-space thresholds using the inverse camera scale:

delta_d = delta_v/k

Thus, if a snap target should feel equally close on screen at different zoom levels, its document-space search threshold changes inversely with scale. The snapping result is computed in document space, but the visual activation threshold is kept consistent in viewport space.

- Use deterministic priority (page edge/margin, centerline, object edges/centers, spacing guides); exact ordering is a PoC decision.
- Prevent snap oscillation and flicker by hysteresis or stable target selection.
- Handles should remain screen-space sized; their drawn size and touch hit area should not shrink with zoom.
- A screen-space hit area is converted to a document-space region only for candidate testing; final interaction remains anchored to the screen handle.

## 21. Camera challenger review

### Native Flutter InteractiveViewer / TransformationController
Advantages:
- Built-in pan and scale gestures, transformation matrix, focal-point zoom behavior, bounds/clip controls, and scene coordinate conversion via toScene.
- Native framework primitive and no additional package dependency.
- Interaction callbacks expose start/update/end; callbacks provide local/viewport coordinates, and scene conversion must be explicit.
Risks:
- Gesture ownership can conflict with element manipulation, text selection and tool-specific gestures.
- boundaryMargin, constrained, clipBehavior and child sizing need a page-workspace configuration, not defaults.
- Does not provide our selection, snapping, object transforms, multi-page model or typed renderer architecture.
**PoC baseline: preferred first test.** Use a bounded page workspace and custom interaction router/overlays; verify focal zoom, bounds, hit-test conversions, page navigation and gesture conflicts.

### custom_interactive_viewer
Current package documentation describes camera controls for touch/mouse/trackpad/wheel, focal-point zoom, animation, configurable bounds and finite-content support. It is camera-only and explicitly does not know about scene nodes.
Research snapshot lists Flutter 3.41 / Dart 3.11 minimum, which must be checked against the project SDK, release target and dependency graph.
**PoC challenger:** evaluate only if native InteractiveViewer fails requirements or its gesture/bounds behavior requires extensive workarounds. Check API stability, maintenance, license, dependency tree and actual Android behavior before adoption.

### Decision
Neither is production-approved. Start with native Flutter baseline to reduce dependencies. A camera abstraction should keep the scene model and interaction router independent so the camera implementation can be replaced without changing canonical exam data.

## 22. Updated source references
- Flutter InteractiveViewer: https://api.flutter.dev/flutter/widgets/InteractiveViewer-class.html
- TransformationController: https://api.flutter.dev/flutter/widgets/TransformationController-class.html
- TransformationController.toScene: https://api.flutter.dev/flutter/widgets/TransformationController/toScene.html
- InteractiveViewer interaction callbacks: https://api.flutter.dev/flutter/widgets/InteractiveViewer/onInteractionUpdate.html
- custom_interactive_viewer package documentation: https://pub.dev/documentation/custom_interactive_viewer/latest/index.html

## 23. Research update and remaining closure gates
Formal transform contract, focal zoom invariant, camera bounds requirements, gesture ownership/lifecycle, screen-space snapping and touch thresholds, and camera challenger disposition are now documented. These remain research/PoC contracts, not runtime results.

Open items:
- inspect current Flutter SDK constraint/CI and Android min/target SDK before candidate compatibility decision;
- define page unit conversion, exact page presets and legacy coordinate adapter with Document Core;
- validate camera focal zoom and bounds on Android;
- test gesture-arena conflicts for element drag, text selection, tool placement and camera;
- measure low/mid-tier performance and multi-page scene behavior;
- define stable snap priorities and touch-size metrics based on usability tests;
- finalize renderer and PDF/export integration contracts.

**No dependency has been added. No runtime tests were executed.**


## 24. Paper preset and unit decision research

ISO 216 defines A-series trimmed paper sizes in millimeters. PDF uses points (1 point = 1/72 inch; 1 inch = 25.4 mm). A4 is 210 × 297 mm, which converts to approximately 595.28 × 841.89 PDF points. Rounded print-oriented tables commonly represent A4 as 595 × 842 points.

### Proposed canonical page units
**Recommendation for Document Core review:** store page dimensions and element geometry in PDF points (72 points per inch), with double precision. This aligns page geometry with PDF output and minimizes export conversion. UI pixels/logical Flutter pixels remain render-only; viewport scale is separate. Text font sizes remain typographic points and must not be conflated with element geometry.

Use exact millimeter preset definitions as the authoritative source values, and convert to points using the exact 72/25.4 factor when materializing the canonical page dimensions. This avoids repeated rounding and makes orientation a width/height swap. Custom page dimensions should preserve user-entered physical units and normalize once.

### Reference presets (portrait; orientation can swap)
| Preset | ISO dimensions (mm) | Approx. PDF points |
|---|---:|---:|
| A3 | 297 × 420 | 841.89 × 1190.55 |
| A4 | 210 × 297 | 595.28 × 841.89 |
| A5 | 148 × 210 | 419.53 × 595.28 |

A4's legacy stored dimensions of 595 × 842 are rounded approximations, not exact dimensions. Existing documents must be preserved through an explicit legacy compatibility adapter; do not silently normalize legacy geometry during load/save. Conversion should be an explicit migration, validated against visual placement and PDF print output.

### Preset implementation requirements (future Phase 3)
- Paper format ID (e.g., ISO_A4), physical width/height and orientation are explicit page metadata; never infer format solely from dimensions after custom edits.
- Orientation change swaps page bounds only according to an explicit behavior (preserve content coordinates, rotate content, or reflow); this remains a product decision to test and specify.
- Custom dimensions, page margins and print-safe guides are distinct: page size is physical media; margins are layout guides/constraints and should not silently shrink the page.
- PDF page MediaBox must match canonical physical page dimensions; viewport scale must never affect it.
- Tests cover preset values, orientation, unit conversion, custom dimensions, legacy rounded A4 documents and export page boxes.

### Evidence
- ISO 216 A-series dimensions: https://cdn.standards.iteh.ai/samples/36631/c0883203ea25445c9992bb09343620c5/ISO-216-2007.pdf
- PDF/PostScript point conversions and rounded paper sizes: https://efi.my.site.com/community/s/article/International-standard-paper-sizes-in-PostScript-and-PDF?language=en_US
- Conversion examples: https://madegooddesigns.com/tools/paper-sizes/

**Status:** unit recommendation and paper preset research documented. Canonical unit approval must be cross-engine (Document Core, Text, PDF & Print) rather than a Canvas-only decision.


## 25. Cross-engine coordinate contract review (2026-11-19)

A dedicated review draft now consolidates the coordinate/unit/angle boundary across Page & Canvas, Document Core, Geometry, Text and PDF & Print: `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`.

The draft proposes (not approves) a page-local top-left origin with +X right/+Y down, PDF-point page units with double precision, exact-mm paper presets, preservation of legacy 595×842 values, and an explicit reflection adapter to a local Y-up mathematical frame. It also records the incompatibility between the Geometry PoC's +Y-down positive sweep and geometry_kit Arc's mathematical CCW convention.

P1–P8 remain open. In particular, no canonical origin, unit, precision, arc serialization frame, or legacy migration has been approved. The draft's acceptance tests are requirements only and remain unexecuted.

## 26. Coordinate-unit recommendation re-evaluated against implementation (2026-11-19)

The earlier PDF-point recommendation is not approved. Direct source inspection shows that current document geometry is stored as untyped doubles in schema v1 with 595×842 defaults, while generic PDF import explicitly normalizes extracted text bounds into 595×842. Current PDF export captures the rendered widget to PNG and places it on a fixed A4 page; it does not render directly from canonical page dimensions.

**Historical status note (2026-11-19):** the preceding recommendation and its statement that P1/P2 remained open reflect the evidence/status at the time this section was written. They are superseded for target-architecture decision status by the later, explicit Engineering Decision Record in `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`, reconciled in Cross-engine Review entry 04.

**Current target-contract disposition:** P1 is decided: the canonical page-local frame uses a top-left origin, +X right, and +Y down. P2 is decided for explicitly versioned new documents: page dimensions use PDF points represented as finite doubles, with an explicit unit/profile in the future schema. P3 remains a non-destructive preservation invariant; P4/P5/P6/P7 remain open or deferred as recorded in the coordinate contract review; P8 remains blocked pending a canonical PDF renderer. These are target-contract decisions, not evidence of production conformance, authorization to migrate legacy data, or implementation approval. See `PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` for the authoritative P1–P8 disposition and required acceptance fixtures.


---

# Phase 2 — Text Engine (E2) Research

**Updated:** 2026-11-28  
**Status:** Architectural responsibility, boundary findings, and preliminary technology direction recorded; implementation and final library selection are not approved.  
**Reference implementation:** `main` at the repository's verified project baseline.  
**Phase boundary:** Identify E2's role, ownership, boundaries, and relationships. Detailed typography/library selection and implementation planning are outside this section unless they change those boundaries.

## 1. Engine responsibility and boundaries

Text Engine owns the representation and behavior of textual content inside document elements, including:

- Text content and paragraph-level properties required to represent and edit it.
- Text editing interaction: caret, range selection, insertion, replacement, deletion, and input-method integration.
- Text direction and bidirectional paragraph behavior.
- Text styling and formatting semantics.
- Text shaping, line breaking, layout measurement, and text render output.
- A consistent text-layout result that the page workspace and output systems can consume.

It does **not** own:

- Question identity, question grouping, numbering, marks, question order, or exam-specific validation (Exam & Question Engine).
- Page dimensions, page-space coordinates, viewport/camera, page navigation, canvas selection, or element transforms (Page & Canvas Engine).
- Canonical document revision/state, commit acceptance, undo/redo policy, or persistence (Document Core and shared services).
- Formula, matrix, geometry, chemistry, or asset semantics owned by their respective engines.
- PDF document assembly or print orchestration (shared Export / Print system).

## 2. Current implementation finding

The production implementation does not currently contain a distinct Text Engine boundary:

1. `_QuestionEditorPage` in `lib/features/editor/exam_editor_page.dart` owns a Flutter `TextEditingController` and local formatting state while the question editor is open.
2. The editor returns a transient `_QuestionEditResult`; `_edit()` rebuilds question elements and writes the returned text into `ExamElement.content`.
3. `ExamElement` in `lib/models/exam_document.dart` stores the text as a plain `String`, with whole-element properties such as font size, bold, italic, and alignment. It does not represent an independent text object or text-run model.
4. `QuestionLayout` in `lib/features/editor/question_layout.dart` measures text with `TextPainter`, but it is a local question-layout helper rather than a reusable Text Engine service.
5. The editor page constructs an `ExamDocument`; `ExamDocument.toMap()` serializes page elements into `document_json`, and `ExamDatabase.save()` persists that document. Text editing and persistence therefore have no intervening engine/core command boundary in the current production path.

**Finding:** Text behavior is currently distributed across the question-editing UI, the legacy `ExamElement` model, and local layout/rendering code. The existence of Flutter text widgets and `TextPainter` does not amount to an independently owned Text Engine.

## 3. Relationship to the other engines and shared core

### E2 ↔ E7 — Text versus question semantics

- E7 owns the logical question: identity, grouping, ordering, numbering, question-specific metadata, and exam rules.
- E2 owns the textual payload and its editing, formatting, direction, shaping, and measurement behavior.
- E7 may request text layout for a question's available content area, but it must not implement a second text editor or duplicate text shaping/measurement rules.
- E2 must not decide question numbering, marks, grouping, or exam pagination policy.

The current `ExamElement` combines question identity and question-specific fields with the text string and its formatting properties. This is a model-boundary overlap to resolve architecturally; it is not a reason to expand this investigation into question-grade behavior.

### E2 ↔ E1 — Text layout versus page workspace

- E1 owns page-space placement, viewport transforms, hit-test routing at page level, and canvas interaction.
- E2 owns text-local editing and text layout. It receives the available text constraints and returns layout/render information in document-space terms.
- E1 positions and presents E2 output; it does not calculate glyph shaping, line wrapping, caret geometry, or text selection.
- Text editing gestures and caret/range selection are delegated to E2 rather than treated as canvas element transforms.

### E2 ↔ Document Core

- Document Core remains the sole authority for accepted document state and revisions.
- E2 reads the relevant document snapshot and emits text-edit intents/results through the Core boundary.
- E2 must not directly mutate the canonical document or write SQLite.
- Text layout and editing preview may be transient; only accepted changes become document revisions through the shared commit path.

### E2 ↔ Export / Print

- Export / Print consumes an agreed document snapshot and E2's text-layout/rendering capability.
- PDF output must not depend on a screenshot of the current E1 viewport.
- Export / Print owns PDF assembly and print orchestration; E2 owns text semantics and text layout, not the PDF file lifecycle.

## 4. Architectural placement

E2 is a **content engine** alongside E3–E6, not a page/workspace engine and not a document authority.

Its position is between the textual content requested by E7 (and other engines where applicable), the canonical state governed by Document Core, and the visual presentation performed by E1 or shared output consumers. E2 supplies text-specific editing and layout capabilities; it does not own the containing question, page, document, or output file.

## 5. E2 conclusion

**Target responsibility:** a reusable Text Engine responsible for text representation, editing, direction, formatting, shaping, measurement, and render output.

**Current state:** no independent production E2 boundary is present. Text editing is implemented in the question editor UI, text is stored as a string and whole-element style fields on `ExamElement`, and measurement is performed by a local helper.

**Architectural gap:** the current model and call path conflate question ownership (E7) with text ownership (E2), while bypassing the intended Document Core boundary. The target architecture must separate these responsibilities without transferring question semantics into E2.

**Disposition:** E2's architectural role and principal boundaries are identified for the engine map. This does not approve a detailed text contract, library choice, implementation sequence, or code changes.

## 6. Source evidence reviewed

Production source on `main`:

- `lib/features/editor/exam_editor_page.dart` — `_QuestionEditorPageState`, `_QuestionEditResult`, `_edit()`, `_buildQuestionSegments()`, `_elementContent()`, document construction and save path.
- `lib/features/editor/question_layout.dart` — local `TextPainter` measurement helper.
- `lib/models/exam_document.dart` — `ExamDocument`, `ExamPage`, and `ExamElement` serialization.
- `lib/data/exam_database.dart` — SQLite persistence of the serialized document.

No production files were changed and no new tests were run as part of this research.


---

# Phase 2 — Mathematics & Matrix Engine (E3) Research

**Updated:** 2026-11-28  
**Status:** Architectural responsibility and boundary findings recorded; implementation direction is research only, not implementation approval.  
**Reference implementation:** `main` at the repository's verified project baseline.  
**Phase boundary:** Identify E3's role, ownership, boundaries, relationships, and research-level technology direction. Mathematical algorithms, solver capabilities, detailed data contracts, final library selection, and implementation approval remain outside this section.

## 1. Engine identity and responsibility

Mathematics & Matrix Engine is the content engine for mathematical expressions and matrix objects. Its target responsibility is to own:

- Mathematical expression content and its mathematical representation, distinct from ordinary prose containing mathematical symbols.
- Authoring and editing mathematical expressions, including the expression-specific input and preview behavior.
- Matrix structure and cell content, including matrix-specific editing.
- Mathematical expression and matrix layout/render output that other parts of the editor can place and display.

The evidence reviewed establishes expression authoring/presentation and matrix authoring/presentation as the current scope. It does **not** establish a symbolic algebra system, numerical solver, equation-solving service, or general-purpose computation engine; those capabilities are not assigned to E3 by this finding.

## 2. Current implementation finding

The production source contains partial E3 capabilities, but not an independently integrated Mathematics & Matrix Engine boundary:

1. `lib/features/editor/exam_tools_page.dart` contains a combined tools page with separate Mathematics, Chemistry, Geometry, and Matrix tabs. Its mathematics tab edits a LaTeX string, previews it with `Math.tex`, and returns an `ExamToolResult(kind: 'math', content: ...)`. Its matrix tab edits row/column counts and cell controllers, previews a bracketed table, and returns a JSON payload containing `rows`, `columns`, and `cells`.
2. `ExamToolsPage` is not connected to the inspected production navigation path: `exam_editor_page.dart` does not import or invoke it, and the application entry path opens `ExamEditorPage` from `ExamHomePage`. The editor's `_add` call found in the production page is for `question`; no call was found that opens the math/matrix tool page or inserts its returned result. The existence of this widget therefore does not establish a usable math/matrix insertion or editing workflow in the current editor.
3. `lib/features/editor/exam_editor_page.dart` does contain display branches for existing elements with `type == 'math'` and `type == 'matrix'`. Math content is passed to `Math.tex` with a text fallback. Matrix content is decoded from JSON and displayed as a table of cell strings between square brackets. This proves a rendering path for those element types, not an integrated authoring lifecycle.
4. `lib/models/exam_document.dart` represents both through the generic `ExamElement`: `type` is a string and `content` is a string. There is no dedicated math-expression or matrix model in the inspected document schema. Serialization preserves the generic element payload.
5. `lib/features/editor/math_symbol_picker.dart` is used by the ordinary question text editor to insert Unicode characters at the text caret. That is text insertion through E2's editing context; it is not the structured mathematical-expression editor and must not be treated as proof that E3 owns all mathematical symbols appearing in prose.

**Finding:** The codebase has mathematical expression and matrix editing/rendering implementations in a combined, currently unconnected tools page, plus rendering support for pre-existing math/matrix elements in the editor. The canonical model remains generic, and the current production navigation path does not expose the tools page as an integrated E3 workflow.

## 3. Boundaries and relationships

### E3 ↔ E2 — mathematical content versus ordinary text

- E2 owns ordinary textual content and text-local editing, including Unicode mathematical symbols when they are simply characters within a text passage.
- E3 owns mathematical expressions represented and edited as mathematical content, and matrix objects with their row/column/cell structure.
- A mathematical symbol typed into a prose sentence remains part of E2's text. A structured expression or matrix is E3 content; the two must not be conflated merely because both can display mathematical glyphs.
- E2 must not duplicate mathematical expression parsing/layout, and E3 must not become a general-purpose prose editor.

### E3 ↔ E1 — content rendering versus page workspace

- E1 owns page bounds, page-space placement, viewport/camera transforms, page-level selection, and canvas interaction.
- E3 owns expression/matrix content and their internal layout/render output.
- E1 positions and presents E3 output; it does not own mathematical expression semantics or matrix cell editing.
- E3 does not own page coordinates, camera state, page navigation, or page-level transforms.

### E3 ↔ E7 — mathematical objects versus exam/question semantics

- E7 owns logical question identity, grouping, ordering, numbering, question metadata, and exam rules.
- E3 owns the mathematical expression or matrix payload embedded in or associated with question content.
- E7 may request placement or layout of E3 content within a question's available area, but it must not reimplement expression or matrix editing.
- E3 must not determine question numbering, marks, grouping, ordering, or exam validation.

### E3 ↔ E4 / E5 — distinct content domains

- E3 owns mathematical expressions and matrices.
- E4 owns geometric objects and their geometric semantics.
- E5 owns chemical expressions/reaction semantics.
- The current `ExamToolsPage` groups these tools under one UI shell, but a shared tab container does not make them one engine or transfer their domain ownership to E3.

### E3 ↔ Document Core

- Document Core remains the sole authority for accepted document state, schema/revisions, and commit acceptance.
- E3 reads the relevant document snapshot and emits typed math/matrix editing intents or results through the Core boundary.
- E3 must not directly mutate canonical document state or write SQLite.
- Expression/matrix editing previews may be transient; accepted content becomes part of the document only through the shared commit path.

### E3 ↔ Export / Print

- Export / Print owns output-document assembly and print orchestration.
- E3 supplies the mathematical and matrix content/layout/render capability needed by output consumers.
- E3 does not own PDF creation, export lifecycle, or print orchestration.

## 4. Architectural placement

E3 is a **content engine** alongside E2 and E4–E6. It is neither a page/workspace engine (E1) nor the owner of exam/question semantics (E7), nor the canonical document authority (Document Core).

Its position is between the mathematical/matrix content requested by question or document composition, the canonical state governed by Document Core, and the visual presentation performed by E1 or shared output consumers. Its scope is mathematical expression and matrix content; it does not own the containing question, page, document, or output file.

## 5. E3 conclusion

**Target responsibility:** a reusable Mathematics & Matrix Engine responsible for mathematical-expression and matrix representation, editing, internal layout, and render output.

**Current state:** partial math/matrix authoring and preview code exists in `ExamToolsPage`, but that page is not connected to the inspected production editor navigation path. The editor can render existing `math` and `matrix` element payloads. Both are stored through the generic `ExamElement.type/content` fields rather than dedicated domain models. The ordinary text symbol picker belongs to text editing and is not E3.

**Architectural gap:** the implementation has scattered and incomplete E3 capabilities rather than an integrated, independently owned engine boundary. In particular, the authoring page is disconnected from the editor's production insertion/editing path, and the document model does not express math/matrix payloads as distinct typed content.

**Disposition:** E3's architectural role and principal boundaries are identified for the engine map. This does not approve a detailed math/matrix contract, solver scope, library choice, implementation sequence, or code changes.

## 6. Source evidence reviewed

Production source on `main`:

- `lib/features/editor/exam_tools_page.dart` — `ExamToolsPage`, `finishMath()`, `finishMatrix()`, `mathView()`, `matrixView()`, and the shared tool tabs for Chemistry and Geometry.
- `lib/features/editor/exam_editor_page.dart` — `_elementContent()` math/matrix rendering branches, editor imports, and the current `_add()` call path.
- `lib/features/editor/math_symbol_picker.dart` — Unicode symbol palette used within ordinary question text editing.
- `lib/models/exam_document.dart` — generic `ExamElement.type/content` representation and document serialization.
- `lib/features/exams/exam_home_page.dart` and `lib/app/exam_editor_app.dart` — production navigation path into the editor.

No production files were changed and no new tests were run as part of this research.


## 7. Technology direction and candidate evaluation

### Web technology hosting direction

**Research direction:** use a WebView-hosted web layer for the specialized mathematics authoring/presentation experience, consistent with the shared web-technology direction also investigated for Chemistry (E5).

This is a technology-hosting direction, not a change to engine ownership:
- E3 remains the owner of mathematical-expression and matrix content behavior.
- The WebView is an implementation/runtime surface for the specialized web experience; it is not the canonical document model or source of truth.
- Flutter remains the host application and page/editor integration layer.
- Document Core remains authoritative for accepted document state, schema/revisions, and persistence.
- The E3 web layer must exchange content and editing results across the Flutter boundary; it must not independently own document persistence or write SQLite.

The WebView direction does not transfer page coordinates, page-level selection, camera/viewport behavior, question semantics, or export orchestration into E3.

### Editing and rendering roles

The candidate roles must be evaluated by capability rather than treated as interchangeable libraries:

- **MathLive — primary interactive-editing candidate:** provides a specialized mathematical input/editing experience. Its role is authoring and expression interaction, not the canonical document store.
- **KaTeX — primary web-rendering candidate:** provides mathematical typesetting/rendering. It complements an interactive editor; it is not a substitute for MathLive's editing interaction.
- **flutter_math_fork — Flutter-native rendering baseline/challenger:** retain it as a comparison point for rendering and integration where a native Flutter path may be useful.
- **val_latex — additional rendering challenger:** retain it in the comparison, including relevant rendering and RTL behavior, rather than treating its presence as an approved dependency.

The current research direction is therefore a role-separated web path centered on MathLive for editing and KaTeX for rendering, with flutter_math_fork and val_latex retained as comparison candidates. This is a preliminary technology direction, not final dependency approval or proof that all runtime requirements have passed.

### Matrix-specific qualification

Matrices remain first-class E3 content with row/column structure and cell content. The existence of a mathematical editor or LaTeX renderer does not, by itself, prove that the complete matrix authoring lifecycle is covered.

The research record must distinguish:
- structured matrix editing and cell navigation;
- representation/serialization of rows, columns, and cell values;
- preview and rendering of matrix notation;
- round-trip preservation when content is transferred between the web layer, Flutter, and Document Core.

No assumption is made here that MathLive alone resolves every matrix workflow or that matrix payloads should be reduced to unstructured prose.

### Validation gaps and evidence boundary

The following remain validation items rather than closed implementation facts:

- **RTL and Arabic context:** verify mathematical directionality, mixed Arabic/Latin content, cursor movement, selection, and bracket/operator behavior in realistic right-to-left UI contexts.
- **Offline operation:** verify that all required scripts, styles, fonts, and rendering resources are locally available and that editing/rendering work without network access.
- **Flutter–WebView bridge:** verify message ordering, payload validation, error propagation, lifecycle/recreation behavior, and recovery from WebView reloads or disposal.
- **Persistence round trip:** verify that accepted expression and matrix payloads survive save, close/reopen, migration, and restore without loss or normalization surprises.
- **PDF/export fidelity:** verify that exported mathematical and matrix output is visually consistent with the editor preview and remains suitable for print; theoretical vector-output capability is not a substitute for an end-to-end test.
- **WebView lifecycle and performance:** verify Android device behavior, memory use, initialization cost, keyboard/focus handling, and repeated editor open/close cycles.
- **Accessibility and input ergonomics:** verify keyboard navigation, screen-reader behavior where applicable, touch interaction, and mathematical input on target Android devices.

These gaps do not reverse the WebView research direction. They prevent treating the direction as a fully validated implementation or declaring the E3 technology choice closed.

### Technology disposition

- WebView is the recorded hosting direction for the specialized web-based mathematics experience.
- MathLive is the primary interactive-editing candidate; KaTeX is the primary web-rendering candidate.
- flutter_math_fork and val_latex remain comparison candidates, not approved dependencies.
- Matrix support must be validated as a complete structured-content workflow, not inferred from expression rendering.
- No production dependency, implementation, or final library selection is approved by this research entry.

## 8. E3 technology validation gate

Before closing the technology decision or approving implementation, evidence is required for:
1. MathLive authoring and KaTeX rendering across the supported expression set.
2. Structured matrix editing, preview, serialization, and round-trip restoration.
3. Arabic/RTL mixed-content behavior and cursor/selection correctness.
4. Fully offline operation with packaged resources.
5. Robust Flutter–WebView communication and WebView lifecycle recovery.
6. Stable persistence through Document Core without web-layer ownership of canonical state.
7. Editor-preview versus PDF/print output fidelity.
8. Performance, memory, keyboard/focus, and accessibility behavior on representative Android devices.

**Gate:** the technology direction is documented, but final library/dependency approval and implementation remain blocked until the required validation evidence is reviewed and explicitly accepted.


---

# Phase 2 — Geometry Engine (E4) Research

**Updated:** 2026-11-28  
**Status:** Architectural responsibility and boundary findings recorded; research only, not implementation approval.  
**Reference implementation:** `main` at the verified project baseline.  
**Phase boundary:** Identify E4's role, ownership, boundaries, and relationships. Advanced geometry algorithms, construction solvers, detailed data contracts, and library selection are outside this section unless they change those boundaries.

## 1. Engine identity and responsibility

Geometry Engine is the content engine for geometric objects and their geometry-specific representation and manipulation. Its target responsibility is to own:

- Geometric object content and its internal geometric representation.
- Geometry-specific authoring and editing operations on those objects.
- Geometry-specific layout and render output, independent of the page workspace that hosts the objects.

The current source demonstrates only a narrow primitive-shape editor: line, rectangle, circle, and triangle, with creation, selection, movement, resizing, and deletion. This evidence does not establish a general geometric construction system, constraint solver, measurement/proof engine, or computational geometry service. Those capabilities are not assigned to E4 by this finding.

## 2. Current implementation finding

The production source contains partial geometry authoring and rendering code, but not an independently integrated Geometry Engine boundary:

1. `lib/features/editor/exam_tools_page.dart` contains a Geometry tab inside the combined `ExamToolsPage`. It keeps a local list of `_Shape` values, each represented by a kind and a Flutter `Rect`. The supported kinds are line, rectangle, circle, and triangle.
2. The same page implements local pointer interaction: drag to create a shape, hit detection against inflated rectangles, move the selected shape, and resize it through a bottom-right handle. It also supports clearing all shapes and deleting the selected shape. The local `_Painter` draws a visual grid, the primitive shapes, and selection decoration.
3. `finishGeometry()` serializes the drawing area's width and height plus each shape's kind and left/top/width/height into JSON, then returns `ExamToolResult(kind: 'geometry', content: payload)`.
4. The inspected production editor path does not import or invoke `ExamToolsPage`, and no geometry-tool invocation or consumption of its returned `ExamToolResult` was found in `exam_editor_page.dart`. Therefore the geometry authoring page is not established as an integrated insertion/editing workflow in the current editor.
5. `lib/features/editor/exam_editor_page.dart` does contain a rendering branch for existing elements with `type == 'geometry'`. It decodes the JSON payload, reads `canvas_width` and `canvas_height` (with fallback dimensions), rebuilds the primitive shape list, and renders it through `_GeometryElementPainter`. That painter scales the source drawing coordinates to the available element size.
6. `lib/models/exam_document.dart` stores geometry through the generic `ExamElement` fields: string `type` and string `content`, alongside generic element bounds. There is no dedicated geometry object/model in the inspected document schema.

**Finding:** Primitive geometry authoring and display code exists, but authoring is located in an unconnected tools page, while the editor separately knows how to display previously stored geometry payloads. This is partial functionality, not an integrated or independently owned E4 engine.

## 3. Boundaries and relationships

### E4 ↔ E1 — geometric content versus page workspace

- E1 owns page bounds, page-space placement, camera/viewport transforms, page-level selection, and canvas interaction with document elements.
- E4 owns the internal geometric objects and geometry-specific editing/manipulation within the geometric content.
- E1 positions and presents E4 output as a document element; it must not reimplement geometric object semantics.
- E4 does not own page coordinates, camera state, page navigation, or the containing document element's page-level transform.
- The current implementation has not yet established this clean separation: its geometry authoring gesture handling is embedded in the tools page, while the editor's display painter is separately embedded in the editor source.

### E4 ↔ E2 — geometric objects versus ordinary text

- E2 owns ordinary textual content, including text labels or explanatory prose.
- E4 owns geometric objects and their internal geometric representation.
- A textual description of a shape remains E2 content; the geometric object itself belongs to E4.
- E4 must not become a general-purpose text editor.

### E4 ↔ E3 — distinct content domains

- E3 owns mathematical expressions and matrix objects.
- E4 owns geometric objects and geometry-specific manipulation.
- Mathematical notation appearing in explanatory prose or attached as an expression remains within the relevant E2/E3 responsibility; it does not transfer ownership of the geometric object to E3.
- A shared visual location or a mathematical relationship between a figure and an expression does not merge the two engine responsibilities.

### E4 ↔ E5 — distinct content domains

- E4 owns geometric objects.
- E5 owns chemical expressions and reaction content.
- Their placement in the same current tools page is only a UI grouping and does not create shared domain ownership.

### E4 ↔ E7 — geometric content versus exam/question semantics

- E7 owns logical question identity, grouping, ordering, numbering, question metadata, and exam rules.
- E4 owns the geometric object content embedded in or associated with a question.
- E7 may request geometric content layout within a question's available area, but must not reimplement geometry-specific editing.
- E4 must not determine question numbering, marks, grouping, ordering, or exam validation.

### E4 ↔ Document Core

- Document Core remains the sole authority for accepted document state, schema/revisions, and commit acceptance.
- E4 reads the relevant document snapshot and emits geometry-edit intents or results through the Core boundary.
- E4 must not directly mutate canonical document state or write SQLite.
- Geometry editing previews may be transient; accepted geometry becomes part of the document only through the shared commit path.

### E4 ↔ Export / Print

- Export / Print owns output-document assembly and print orchestration.
- E4 supplies geometry content and its render capability to output consumers.
- E4 does not own PDF creation, export lifecycle, or print orchestration.

## 4. Architectural placement

E4 is a **content engine** alongside E2, E3, E5, and E6. It is neither the page/workspace engine (E1), nor the owner of exam/question semantics (E7), nor the canonical document authority (Document Core).

Its position is between geometric content requested by question/document composition, canonical state governed by Document Core, and visual presentation performed by E1 or shared output consumers. E4 owns the geometric object, not the containing question, page, document, or output file.

## 5. E4 conclusion

**Target responsibility:** a reusable Geometry Engine responsible for geometric object representation, geometry-specific editing/manipulation, and render output.

**Current state:** a primitive-shape authoring implementation exists in `ExamToolsPage`, but that page is not connected to the inspected production editor path. The editor can render previously stored `geometry` element payloads by scaling their source drawing coordinates to the element's display size. Geometry is stored through generic `ExamElement.type/content` fields rather than a dedicated geometry model.

**Architectural gap:** current geometry capabilities are split between an unconnected authoring tool and a separate editor-side display painter. There is no integrated E4 boundary governing the full authoring-to-document lifecycle, and the document model does not express geometric content as a dedicated typed domain object.

**Disposition:** E4's architectural role and principal boundaries are identified for the engine map. This does not approve advanced geometry scope, a detailed geometry contract, library choice, implementation sequence, or code changes.

## 6. Source evidence reviewed

Production source on `main`:

- `lib/features/editor/exam_tools_page.dart` — `_Shape`, `geoStart()`, `geoUpdate()`, `geometryView()`, `finishGeometry()`, and `_Painter`.
- `lib/features/editor/exam_editor_page.dart` — `_elementContent()` geometry rendering branch and `_GeometryElementPainter`.
- `lib/models/exam_document.dart` — generic `ExamElement.type/content` representation and document serialization.
- `lib/features/exams/exam_home_page.dart` and `lib/app/exam_editor_app.dart` — production navigation path into the editor.

No production files were changed and no new tests were run as part of this research.


---

# Phase 2 — Chemistry Engine (E5) Research

**Updated:** 2026-11-28  
**Status:** Current source and architectural findings recorded; WebView hosting direction retained; component selection and validation remain open. Research only, not implementation approval.  
**Reference implementation:** Production source on main in mmnmmn3232-stack/exam-editor-pro-build, cross-checked against Xhdkxnnd/exam-editor-pro and its phase-2-engine-map research records.  
**Phase boundary:** Identify E5's actual current behavior, ownership, Document Core relationship, dependency direction, technology roles, and evidence gaps. No production code, dependency, or test was added or changed.

## 1. Engine identity and responsibility

Chemistry Engine is a **content engine** responsible for chemical notation and chemistry-specific content representation, editing, and rendering. Its target scope includes:

- Chemical formula representation and composition.
- Element symbols, subscripts, superscripts, ionic charges, and state symbols.
- Reaction notation: reactants, products, coefficients, arrows, and reaction conditions.
- School-level chemical equations, including balanced-equation presentation.
- Molecular and structural diagrams where included in the approved chemistry scope.
- Preservation of editable chemical source/model independently of its rendered appearance.
- Chemistry-specific diagnostics and recoverable handling of incomplete or unsupported input.

The current implementation does not establish a chemistry parser, balancing solver, chemical knowledge engine, or general molecular simulation service. Equation composition and equation balancing are separate capabilities; no balancing algorithm or validation authority was found in the inspected production source.

E5 does not own generic text editing, general mathematical semantics, page placement, question semantics, document persistence, or PDF generation.

## 2. Current implementation findings

### 2.1 Chemistry authoring in ExamToolsPage

lib/features/editor/exam_tools_page.dart contains a Chemistry tab inside the combined ExamToolsPage:

1. Each reactant and product is represented locally by a private _Part containing two TextEditingController values: formula and coefficient.
2. Reactants and products are separate mutable lists. The UI can add or remove entries, while preventing removal of the last entry in either list.
3. The reaction arrow is selected from three values: \rightarrow, \rightleftharpoons, and \longrightarrow.
4. finishChemistry() serializes only reactants, products, and arrow to JSON, then returns ExamToolResult(kind: 'chemistry', content: payload) through Navigator.pop.
5. initState() can read an initial chemistry payload and reconstruct the formula/coefficient controllers and arrow. This is local editor-state restoration, not proof of persistence through the production document lifecycle.

The present payload does not represent molecular structures, atom/bond graphs, state symbols, reaction conditions, reaction mechanisms, or balancing validation.

### 2.2 Current formula preview limitations

The current formula() helper converts every digit in the supplied string to a Unicode subscript and converts only a final + or - character to a superscript sign.

This is character substitution, not chemical tokenization. In particular:

- The coefficient is concatenated with the formula before formatting, so a leading coefficient such as 2 is also converted to a subscript.
- Superscript charge magnitude is not parsed as a charge expression; digits in input such as SO4^2- are not interpreted according to chemical notation.
- State symbols and reaction conditions have no dedicated representation.
- The equation preview uses Text for formula strings and Math.tex only for the selected arrow.

This behavior is insufficient to establish correct general chemical notation.

### 2.3 Production editor integration and rendering

The inspected production editor source, lib/features/editor/exam_editor_page.dart, contains an _elementContent() branch for elements whose type is chemistry. It:

- Decodes the JSON payload.
- Reads reactants, products, coefficients, and the arrow.
- Converts the arrow token to a visible Unicode arrow.
- Joins the formulas and coefficients into one left-to-right Text widget.
- Falls back to displaying the raw payload if decoding fails.

This page renderer does not use the formula() subscript/superscript helper. Therefore the authoring preview and page rendering do not share one chemistry renderer and can display the same source differently.

The production editor file does not import or invoke ExamToolsPage; the repository search found the ExamToolsPage declaration but no production call site. Accordingly, the inspected source establishes a chemistry authoring tool and a separate renderer for pre-existing chemistry elements, but not a connected authoring-to-document insertion workflow.

### 2.4 Current finding

E5 exists as scattered partial functionality:

- A local chemistry equation form inside a general tools page.
- A JSON result format returned by navigation.
- A separate chemistry display branch in the production editor.
- A generic document element representation.

This is not yet an independently integrated Chemistry Engine boundary.

## 3. Boundaries and relationships

### E5 ↔ E1 — chemical content versus page workspace

- E1 owns page-space placement, page-level element bounds, viewport/camera transforms, page selection, and workspace interaction.
- E5 owns chemical source, chemical structure, and chemistry-specific editing/rendering behavior.
- E1 positions and presents the E5 content as a page element; it must not parse or reinterpret chemical notation.
- E5 must not own page coordinates, viewport state, page navigation, or page-level transforms.

### E5 ↔ E2 — chemical notation versus ordinary text

- E2 owns ordinary prose, Arabic text, text runs, caret/selection, and text layout.
- E5 owns the chemical notation and structures themselves.
- A question's explanatory Arabic or English sentence remains E2 content; a formula or reaction embedded in that question remains E5 content.
- A shared visual line or adjacent text does not transfer chemical semantics to E2.

### E5 ↔ E3 — distinct content domains

- E3 owns general mathematical expressions and matrices.
- E5 owns chemical formula and reaction semantics.
- A shared TeX/MathJax rendering runtime does not merge these domains or make E3 the owner of chemical parsing.
- E5 may use a shared mathematical typesetting runtime for chemical notation, but the mhchem grammar and chemical source remain E5 concerns.
- E5 must not rely on E3 to own molecular structures or chemistry-specific meaning.

### E5 ↔ E4 — distinct content domains

- E4 owns geometric objects and geometry-specific construction/manipulation.
- E5 owns molecular structures, chemical formulas, and reaction content.
- A molecular diagram may be geometrically rendered, but its atom/bond semantics and chemical identity remain E5 responsibilities. It is not an E4 geometry object merely because it contains lines and vertices.

### E5 ↔ E7 — chemical content versus exam/question semantics

- E7 owns logical question identity, grouping, ordering, numbering, marks, answer structures, and exam rules.
- E5 owns chemical content embedded in or associated with a question.
- E7 may request the placement or layout of E5 content within a question's available area, but must not implement chemical parsing or molecular editing.
- E5 must not determine question numbering, marks, grouping, ordering, or exam validation.

### E5 ↔ Document Core

- Document Core remains the sole authority for accepted document state, schema/revisions, stable identity, and commit acceptance.
- E5 reads the relevant document snapshot and emits chemistry-edit results/intents through the shared mutation boundary.
- The WebView/editor surface is transient authoring and rendering infrastructure; it is not the canonical document store.
- Flutter remains the host and integration layer. The accepted chemistry source/model must be returned to and persisted through Document Core.
- E5 and its WebView must not write SQLite or independently own document save/recovery.
- The current ExamDocument / ExamPage / ExamElement implementation stores content in a generic ExamElement.type and ExamElement.content pair. It does not yet define a dedicated typed chemistry payload.

### E5 ↔ Export / Print

- Export / Print owns output-document assembly, PDF generation, and print orchestration.
- E5 supplies chemical source/model and chemistry rendering capability to output consumers.
- E5 does not own PDF file creation or print lifecycle.
- The current PDF path captures the rendered page as a PNG and embeds it in an A4 PDF. This can reproduce the current screen appearance as raster output, but it does not establish an independent vector/text chemistry renderer or print-quality acceptance.

## 4. Architectural placement

E5 is a **content engine** alongside E2, E3, E4, and E6. It is neither the page/workspace engine (E1), nor the exam/question authority (E7), nor the canonical document authority (Document Core).

Its position is between chemistry content requested by question/document composition, canonical state governed by Document Core, and visual presentation performed by E1 or shared output consumers. E5 owns the chemical content and its semantics, not the containing question, page, document, or output file.

A shared WebView runtime may host both E3 and E5 experiences, but the two engines must retain separate domain responsibilities, source models, editing modules, and validation corpora.

## 5. E5 conclusion

**Target responsibility:** a reusable Chemistry Engine for editable chemical formulas, ionic notation, reaction equations, and (where included in scope) molecular/structural diagrams, with deterministic rendering and preserved editable source.

**Current state:** a partial Flutter chemistry form exists in ExamToolsPage; it creates a simple JSON payload for reactants, products, coefficients, and an arrow. The production editor can display a pre-existing chemistry element, but the inspected production navigation does not connect the authoring page to the editor insertion path. The display path renders formula strings as ordinary text rather than using the authoring preview's formatting helper.

**Document state:** chemistry is represented through the generic ExamElement.type/content fields. The existing model and SQLite save path can serialize generic element content, but no dedicated typed chemistry model or integrated chemistry commit path was established.

**Architectural gap:** E5 currently lacks a connected author/edit/commit/reopen/render lifecycle, a chemistry-aware source model, consistent preview/page rendering, structural diagram support, and validated PDF output. The current formatter also has a coefficient/subscript correctness limitation.

**Disposition:** E5's architectural role and principal boundaries are identified for the engine map. WebView is the recorded hosting direction for the specialized web-based E5 experience. This does not approve JSME, MathJax, flutter_tex, val_latex, a final chemistry data schema, a balancing solver, implementation sequence, or production code changes.

## 6. Source and test evidence reviewed

### Production source in mmnmmn3232-stack/exam-editor-pro-build (main)

- lib/features/editor/exam_tools_page.dart — _Part, Chemistry tab, initState() chemistry restoration, formula(), equation(), finishChemistry().
- lib/features/editor/exam_editor_page.dart — _elementContent() chemistry rendering branch and _exportPdf() page capture path.
- lib/models/exam_document.dart — generic ExamDocument, ExamPage, and ExamElement.type/content serialization.
- lib/data/exam_database.dart — ExamDatabase.save() persists document.toMap() to SQLite.
- pubspec.yaml — flutter_math_fork is present; no WebView, flutter_tex, val_latex, or JSME integration is declared.
- .github/workflows/flutter-ci.yml — CI runs dependency resolution, analysis, Flutter tests, and release APK build; automatic APK artifact upload is disabled.

### Cross-check in Xhdkxnnd/exam-editor-pro

- docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md — chemistry candidate shortlist; no renderer package selected.
- docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md, sections 31 and 33 — chemistry notation corpus, mhchem candidate review, and WebView/MathJax path questions.
- test/engine_poc/math_renderer_poc_test.dart — includes chemical \ce{} examples for sulfuric acid, calcium hydroxide, ionic neutralization, gas-state water formation, and iron redox notation.
- docs/architecture/PHASE-2_FINAL_CLOSURE_REVIEW.md and CI run 44600789278 — the phase-2-engine-map workflow run passed its test step; the run log records 89 tests passed, including the chemistry examples in the math-renderer smoke test.

### Evidence qualification

The chemistry cases in math_renderer_poc_test.dart are smoke tests. Each test mounts Math.tex, pumps the widget, checks that the widget exists, and checks that no exception was thrown. They do not assert correct chemical typography, rendered pixels, chemical semantics, balancing, source editing, source round-trip, offline behavior, WebView integration, or PDF output.

The cited CI pass proves that those smoke tests passed on the cited old-repository commit. It does not prove E5 acceptance. In the new build repository, the corresponding chemistry/math PoC test file was not present at the inspected main path; its latest inspected main CI run (46128767598, head b0cc0ca85a3c3b888bbf57278ae0df702be22f6a) succeeded, but that run is not chemistry-specific evidence and does not establish the E5 research-branch tests.

No production files were changed and no new tests were run as part of this E5 research.

## 7. Web technology direction and candidate evaluation

### WebView hosting direction

**Recorded direction:** use a locally hosted WebView-based web experience for the specialized E5 editor, consistent with the E3 web-technology direction. This is a hosting/runtime decision, not a final selection of the chemistry components.

Required boundary conditions:

- Bundle HTML, JavaScript, styles, fonts, and required libraries locally with the application; no CDN or runtime network dependency.
- Flutter hosts the WebView and owns page/editor integration.
- The WebView owns only transient chemistry interaction and rendering.
- Chemical source/model is exchanged through a narrow, validated Flutter–WebView bridge.
- Document Core remains authoritative for accepted state and persistence.
- The WebView must not own page coordinates, question semantics, SQLite, or PDF generation.

### Chemical formula and reaction notation — MathJax with mhchem

MathJax's official mhchem extension implements \ce and \pu notation, including chemical formulas, charges, reaction arrows, and related chemical expressions. This is a strong web-typesetting candidate for formula and equation notation.

The extension is a notation/typesetting layer, not a complete chemical editor or molecular structure editor. It does not by itself provide a canonical chemistry model, source-editing workflow, equation-balancing solver, or persistence.

### Molecular and structural editing — JSME

JSME is a JavaScript molecule editor. Its official documentation states that it supports molecule and reaction drawing/editing on desktop and handheld devices including Android, and can export SMILES, MDL Molfile, reaction SMILES/SMIRKS, and its own compact textual representation with 2D coordinates. The official homepage identifies a BSD license; the exact distributed license text must still be reviewed before adoption.

JSME is a candidate for molecular/structural diagrams and reaction drawings. It is not a replacement for mhchem-style formula/equation typesetting. Its mobile interaction, local bundling, source round-trip, and PDF/export integration remain to be validated in the project.

### Flutter integration candidates

- **flutter_tex:** the existing chemistry research note records it as a MathJax-based candidate. Its documentation distinguishes Math2SVG rendering from the WebView-based TeXView path and advertises offline setup. Verify the exact path, local-resource behavior, Android release behavior, chemistry corpus coverage, and export before considering adoption.
- **flutter_math_fork:** existing project dependency and current baseline. The old-repository smoke test includes \ce{} examples, but the production Chemistry tab does not use it to typeset formula strings; the current page renderer uses ordinary text. Chemistry support is not accepted based on the current dependency alone.
- **val_latex / val_latex_flutter:** pure-Dart alternative whose documentation advertises mhchem, RTL math, source spans, and diagnostics. It is a useful comparison point, but it does not follow the selected WebView hosting direction and is not an approved dependency.
- **JSME + MathJax/mhchem:** complementary roles, not interchangeable candidates. A structural editor and a formula/reaction typesetter may both be needed if both content classes are within the approved E5 scope.

### Technology disposition

- WebView is the recorded hosting direction for E5.
- MathJax with mhchem is the primary web-typesetting candidate for chemical formulas and reaction notation.
- JSME is the primary candidate for molecular/structural editing, subject to project PoC and license review.
- flutter_tex remains an integration candidate for MathJax rendering; its WebView and SVG paths must be evaluated separately.
- flutter_math_fork remains the existing baseline, not a verified chemistry solution.
- val_latex remains a comparison alternative, not an approved dependency.
- No package, production dependency, chemistry model, or implementation is approved by this research entry.

## 8. E5 technology validation gate

Before closing the technology decision or approving implementation, evidence is required for:

1. A shared chemistry corpus covering simple and nested formulas, subscripts, superscript charges, ionic equations, state symbols, forward/reversible arrows, reaction conditions, coefficients, balanced equations, and malformed/incomplete input.
2. Correct separation of stoichiometric coefficients from formula subscripts and correct parsing of charge magnitude/sign.
3. Arabic/RTL surrounding text, mixed Arabic/Latin notation, Arabic-Indic digits, punctuation, formula direction, and cursor/selection behavior.
4. JSME molecular and reaction editing on target Android devices, including preservation and restoration from its exported source formats.
5. MathJax/mhchem and JSME resources packaged locally and verified in airplane mode, with no CDN or remote runtime requirement.
6. A validated Flutter–WebView bridge, including message ordering, payload validation, error propagation, focus/keyboard behavior, lifecycle/recreation, reload recovery, and disposal.
7. Chemistry source/model save, close/reopen, migration, backup/restore, and round-trip preservation through Document Core.
8. Stable layout measurement, width constraints, line wrapping, zoom behavior, and performance/memory on representative Android devices.
9. A deterministic export path that consumes canonical chemistry data; compare editor preview, PDF output, and physical print. Do not treat a WebView screenshot as proof of vector or print fidelity.
10. Package and asset licensing, bundled-font licensing, dependency graph, Android release compatibility, startup cost, and security review of local WebView navigation and JavaScript bridge exposure.

**Gate:** the WebView hosting direction and candidate roles are recorded, but component adoption, full E5 integration, and technology closure remain blocked until the shared corpus, offline/device, source round-trip, bridge, and PDF/print evidence are reviewed and explicitly accepted.


---

# Phase 2 — Assets Engine (E6) Research

**Updated:** 2026-11-28  
**Status:** Current source and prior approved lifecycle decision reconciled. Product-owned ID-based asset registry remains the target architecture; production implementation and device/lifecycle acceptance are not established.  
**Reference implementation:** Production source on main in mmnmmn3232-stack/exam-editor-pro-build; cross-checked against the prior phase-2-engine-map research branch in Xhdkxnnd/exam-editor-pro.  
**Phase boundary:** Identify actual asset source behavior, engine ownership, Document Core relationship, dependency/data flow, and evidence gaps. Research only; no production code, dependency, schema, or test was changed.

## 1. Engine identity and responsibility

E6 is a **content-resource lifecycle engine**. Its responsibility is the identity, acquisition, validation, storage, metadata, resolution, portability, recovery, and reference lifecycle of external or generated assets used by document content.

Its target scope includes:

- Stable asset identity independent of source filename, temporary picker path, or managed storage path.
- Import from gallery, camera, and supported files.
- Interrupted Android picker recovery.
- Validation of readability, type/MIME, file size, and pixel dimensions.
- Durable app-private storage and asset metadata.
- Original/derived variants and optional crop/scale/rotate operations where required.
- Resolution of asset references into available, missing, or corrupt states.
- Reference tracking, safe deletion, orphan cleanup, and recovery.
- Backup/export and restore portability across devices.

E6 does **not** own page layout, page coordinates, image drawing/rendering, question semantics, chemical/math/geometry semantics, PDF composition, or canonical document persistence.

## 2. Current implementation findings

### 2.1 Application-bundled resources

pubspec.yaml declares two bundled image resources:

- assets/images/official_exam_template_v2.png
- assets/images/school_logoV2.jpg

lib/widgets/exam_paper_template.dart renders the template through Image.asset and uses the bundled school logo as the default. These are application-package resources, not user-imported assets in a document registry. Their lifecycle is controlled by the Flutter asset bundle/build, not by a document-level E6 registry.

### 2.2 Custom school logo

lib/features/editor/exam_editor_page.dart contains _pickExamLogo():

1. Uses ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 95).
2. Copies the selected file into the app documents directory under ProfessionalExamEditor/Branding.
3. Uses a fixed destination basename school_logo plus the selected extension.
4. Stores the resulting absolute path in ExamSheetSettings.logoPath.
5. Marks the document dirty and saves it through the existing document save path.

ExamSheetSettings serializes logo_path as a string. ExamPaperTemplate._buildLogo() resolves that path with Image.file, falling back to the bundled default if the path is absent or the file cannot be loaded. The editor can also use the same selected logo as a watermark.

**Confirmed path-identity risk:** the destination is shared under one app-wide Branding folder and uses the same basename for every document with the same extension. Since each exam stores its own logoPath, selecting a replacement logo in one exam can overwrite the file referenced by another exam. This is a cross-document aliasing hazard, not an asset-isolated-per-document lifecycle.

The inspected source uses gallery selection only for the school logo. No ImageSource.camera, retrieveLostData(), generic image-import workflow, crop/rotate editor, or image metadata extraction was found.

### 2.3 Page image elements and imported PDF backgrounds

The production editor contains a rendering branch for ExamElement.type == image, using Image.file(File(element.content)). However, the inspected production source does not establish a connected image-picker-to-page-element creation workflow. The render branch alone is not proof that users can currently insert arbitrary images into pages through the production UI.

The implemented page-image path found is PDF import:

1. FilePicker selects a PDF.
2. The original PDF is copied into ProfessionalExamEditor/ImportedPdf/Originals.
3. pdfx renders each imported page to PNG.
4. The page image is written under ProfessionalExamEditor/ImportedPdf/PageImages.
5. An ExamElement of type pdf_background stores the generated image's absolute path in its generic content field.
6. For text-bearing pages, extracted text is re-created as editable text elements above the raster background; pages without extractable text remain visual backgrounds, and no OCR is attempted in this path.

The current generic PDF import path enforces a three-page limit. This is legacy PDF-import behavior, not an E6 asset-engine limit to carry forward automatically.

### 2.4 Backup and embedded-project portability

lib/data/backup_service.dart is a shared backup service with asset-handling behavior:

- During export, it walks document elements of type image and pdf_background, reads their files, and replaces the path in the exported document payload with a backup-image|filename|base64 value.
- It separately attempts to embed a custom school logo from sheet_settings.logo_path.
- During import, it decodes these payloads, writes image and PDF-background bytes into app-private folders, rewrites the document paths, and saves each imported ExamDocument through ExamDatabase.

The current PDF export path also builds an exam-editor-project JSON attachment. _buildEmbeddedProjectPayload() embeds bytes for page elements of type image and pdf_background, and separately embeds the custom school logo. _restoreEmbeddedProject() writes those bytes into a per-import RestoredAssets/<uuid> folder and rewrites the corresponding paths before returning the restored document.

These are meaningful portability mechanisms, but both remain path-based. They do not constitute a stable-ID asset registry.

### 2.5 Current implementation conclusion

The current implementation has several asset-related mechanisms distributed across the editor, document model, template renderer, backup service, and PDF import/export path:

- Bundled template and default-logo resources.
- Gallery replacement of the school logo.
- Raster page images generated from imported PDFs.
- A generic image-element rendering branch without a verified production creation path.
- Backup and embedded-PDF packaging/restoration that include image bytes.

There is no dedicated production Assets Engine module, asset catalog, stable asset ID, or centralized asset resolver in the inspected source.

## 3. Boundaries and relationships

### E6 ↔ E1 — asset lifecycle versus page presentation

- E6 owns asset identity, bytes, storage, validation, metadata, resolution, and reference lifecycle.
- E1 owns page-space placement, bounds, selection, transforms, viewport, and presentation chrome.
- E1 requests an asset by stable reference and renders the resolved resource; it must not own file import, permanent storage, or asset cleanup.
- E6 must not own page coordinates, layout, hit testing, or image drawing semantics.

### E6 ↔ E2/E3/E4/E5 — resource versus content semantics

- E2 owns text content and text editing; E3 owns mathematical/matrix semantics; E4 owns geometric semantics; E5 owns chemical semantics.
- These engines may reference images or other assets as content resources, but do not own the referenced file lifecycle.
- A geometry diagram drawn as editable primitives remains E4 content; a raster illustration referenced by that content is an E6 asset.
- A chemistry or mathematics image/diagram reference does not transfer its domain semantics to E6.

### E6 ↔ E7 — assets versus question/exam semantics

- E7 owns question identity, structure, grouping, ordering, marks, answer relationships, and exam rules.
- E7 may hold references to E6 assets within question content or reusable templates.
- E6 resolves and preserves those references but must not determine question ownership, numbering, marks, or page flow.
- Asset deletion must account for references from questions, documents, reusable content, and in-progress operations; it cannot be based only on the currently visible page.

### E6 ↔ Document Core

- Document Core remains the authority for canonical document state, schema/revisions, stable document and element identity, and accepted mutations.
- The canonical document stores references to assets; the asset subsystem owns the actual bytes and asset metadata.
- Document Core must not embed mutable absolute storage paths as the only durable asset identity.
- E6 must not become a second document database or directly decide document commits.
- The current ExamDocument stores page images through generic ExamElement.content path strings and stores the custom logo through ExamSheetSettings.logoPath. SQLite stores the document JSON, not a normalized asset catalog or image-byte registry.
- The existing ExamDatabase.save() persists the document snapshot. It does not coordinate an asset registry transaction with the document write.

### E6 ↔ Backup / Restore

- Backup/Restore is shared infrastructure, not an additional engine.
- E6 supplies the referenced asset manifest and bytes and resolves restored stable IDs into managed storage.
- Backup/Restore owns package orchestration and document recovery policy.
- Restore must validate the full manifest and assets before committing document references; partial import must not leave documents pointing to absent or partially written files.

### E6 ↔ PDF & Print

- PDF & Print is a shared output/integration system, not an eighth engine.
- E6 supplies resolved image bytes/resources and manages the lifecycle of generated raster page assets where applicable.
- PDF import/rendering, page extraction, PDF attachment handling, final PDF composition, and print orchestration remain PDF & Print responsibilities.
- E6 does not own PDF page geometry, text extraction, rasterization policy, PDF creation, or print output.

## 4. Architectural placement and dependency flow

E6 is a **content-resource engine** alongside E2, E3, E4, and E5. It is distinct from E1 (page/workspace), E7 (exam/question authority), Document Core (canonical document state), and PDF & Print (shared output/integration).

Expected dependency flow:

1. An acquisition adapter obtains a candidate file from a platform picker or another supported source.
2. E6 validates the candidate and copies accepted bytes into app-private managed storage.
3. E6 creates a stable asset ID and registers metadata only after the managed file is safely written.
4. Content engines and E7 store references to the stable asset ID in their typed content models.
5. Document Core accepts and persists the document mutation containing that reference.
6. E1 and output consumers resolve the reference through E6 and render the resource.
7. Backup/Restore packages referenced asset bytes and metadata, validates them on import, restores assets, then commits documents with the same stable IDs.
8. Reference-aware cleanup removes only confirmed orphans.

This keeps document identity and asset identity separate, avoids direct engine-to-editor-page dependencies, and prevents temporary picker paths from becoming canonical data.

## 5. Prior approved E6 lifecycle decision

The earlier PHASE-2_ENGINE_MAP_RESEARCH.md contains an explicitly approved E6 architecture decision dated **2026-11-19**, titled **“Assets Engine — approved image lifecycle decision”**. It remains the target architecture and is not superseded by the path-based implementation found on main.

The approved decision requires:

1. Gallery/camera acquisition using the picker baseline.
2. Android interrupted-picker recovery through retrieveLostData() at startup, routed through the same validation/import pipeline.
3. Validation of readability, supported type/MIME, file size, and pixel dimensions.
4. Copying accepted bytes into app-owned permanent storage; temporary picker/cache paths must never be canonical.
5. A generated stable asset ID independent of filename and absolute path.
6. A metadata catalog containing at least ID, relative managed path, MIME/type, dimensions, byte size, checksum, creation/import source, and optional original/optimized variant information.
7. Document elements referencing stable asset IDs, with centralized resolution and explicit missing/corrupt states.
8. Backup/export including bytes and metadata for assets actually referenced by the package; restore resolving IDs without dependence on the originating device's paths.
9. Reference-aware deletion only after confirming that no document, reusable content, or in-progress operation depends on the asset.

The decision also requires failure-safe import/restore, integrity checks, conservative cleanup, retention of image clarity, and recovery placeholders for missing/corrupt resources. It adds no production dependency or implementation by itself.

## 6. E6 conclusion

**Target responsibility:** a product-owned, ID-based asset registry and lifecycle service for images and other approved external/generated resources.

**Current state:** partial asset handling exists, but it is path-based and distributed. Bundled template resources are package assets; custom logo selection is implemented; imported PDF pages become raster pdf_background elements; generic image rendering exists without a verified production insertion path; backup and embedded-PDF packaging include image bytes.

**Document state:** the current document model stores absolute paths in ExamElement.content and ExamSheetSettings.logoPath. SQLite persists the JSON document, while files live separately in app-private directories. There is no production stable asset ID or asset catalog.

**Confirmed risk:** the custom logo uses an app-wide fixed destination basename, which can cause different exams to reference and overwrite the same physical file. Backup export also treats missing page image files as an error, while a missing custom logo is silently omitted from the portable payload. Embedded-project creation similarly skips absent files, potentially leaving an unportable original path in the serialized document. These are source-level behaviors; runtime impact and recovery behavior have not been tested on devices.

**Disposition:** E6's target architecture is already approved in the earlier research record. The current source does not satisfy that lifecycle decision. This investigation records the gap; it does not reopen or replace the approved decision, approve implementation order, or authorize production changes.

## 7. Source and test evidence reviewed

### Production source in mmnmmn3232-stack/exam-editor-pro-build (main)

- lib/features/editor/exam_editor_page.dart — _pickExamLogo(), _restoreDefaultLogo(), _importPdf(), _buildEmbeddedProjectPayload(), _restoreEmbeddedProject(), _exportPdf(), pdf_background rendering, and generic image rendering.
- lib/models/exam_document.dart — ExamSheetSettings.logoPath, ExamPage.isImportedPdf, and generic ExamElement.type/content.
- lib/widgets/exam_paper_template.dart — bundled template and default logo rendering; custom logo path resolution.
- lib/data/backup_service.dart — image/PDF-background/logo byte packaging and restore.
- lib/data/exam_database.dart — document JSON persistence; no asset catalog table.
- lib/features/editor/exam_management_pages.dart — custom-logo selection and watermark controls.
- pubspec.yaml — image_picker, file_picker, path_provider, image, pdfx, syncfusion_flutter_pdf, pdf, printing, and share_plus dependencies; bundled template/logo resources.

### Cross-check and prior research in Xhdkxnnd/exam-editor-pro

- docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md, section 46 — approved ID-based Assets Engine lifecycle decision dated 2026-11-19.
- docs/architecture/PHASE-3_EXECUTION_ROADMAP.md — later implementation scope reiterates stable IDs, gallery/camera/files, interrupted-picker recovery, validation, durable storage, metadata/checksums, reference tracking, safe deletion, backup/restore, portability, and image editing integration.
- test/engine_poc/assets_registry_poc_test.dart — in-memory PoC for stable ID + bytes serialization, duplicate-ID rejection, and missing-reference resolution.
- test/exam_document_test.dart — document JSON round-trip preserves path strings for imported PDF backgrounds and logo settings; the PDF attachment test uses an empty assets object and tests attachment survival, not image-byte portability.
- test/widget_test.dart — verifies the bundled template and default logo are selected in the template widget; it does not exercise gallery selection or file lifecycle.
- lib/data/backup_service.dart — current backup/export and restore implementation described above.

### CI evidence and qualification

- Historical research-branch CI run 44600789278, for exact commit 91af349445c7f8912650d41ceaba52b4d400ad8d, completed successfully. Its test log explicitly records all three assets_registry_poc_test.dart cases passing, within a total of 89 passing tests. This proves the in-memory PoC assertions passed on that exact research-branch commit.
- The same run's Analyze, Test, Release APK build, and artifact-upload steps completed successfully. It does not prove Android gallery/camera behavior, interrupted-picker recovery, filesystem durability, backup/restore correctness, atomicity, cross-device portability, or reference-aware cleanup.
- The corresponding test/engine_poc/assets_registry_poc_test.dart is not present at the inspected path on the new build repository's main.
- New build repository CI run 46128767598 completed successfully through Analyze, Test, and Release APK build. It is general project CI evidence, not E6 lifecycle acceptance.
- No asset-specific device/gallery, backup/restore, filesystem atomicity, corruption, or cleanup tests were found in the inspected new-build test inventory.

No production files were changed and no new tests were run as part of this E6 research.

## 8. E6 validation gate

Before treating the current implementation as satisfying the approved lifecycle decision, evidence is required for:

1. Gallery and camera acquisition, supported file selection, permission denial/cancellation, and Android retrieveLostData() recovery after activity/process recreation.
2. Validation of MIME/type, actual file signature, decodability, byte size, dimensions, malformed files, and oversized images.
3. Durable private storage after picker-cache cleanup, app restart, app upgrade, and device restart.
4. Stable asset IDs independent of path/filename; metadata catalog integrity; duplicate-content behavior and checksum verification.
5. Original/derived variant behavior and any required crop/scale/rotate operations without destructive loss of source quality.
6. Multi-document isolation, including a regression test for the shared Branding/school_logo filename collision.
7. Centralized resolution for available, missing, and corrupt assets, with recoverable UI placeholders and actionable diagnostics.
8. Backup/export of only referenced assets; complete manifest validation; restore on a different device/path; missing/corrupt asset handling; and preservation of stable IDs.
9. Atomicity across file write, registry registration, and document commit. Failure injection must prove no dangling references, partial documents, or leaked temporary files.
10. Reference-aware deletion, orphan detection, in-progress-operation protection, and safe cleanup after document deletion/replacement.
11. PDF embedded-project portability for actual image bytes and logo bytes, including absent-file behavior and path rewriting; inspect the resulting PDF attachment rather than relying only on a JSON or attachment-existence test.
12. Performance, memory, decode-size bounds, and visual clarity for representative school diagrams, scanned page backgrounds, and large multi-page documents on target Android devices.

**Gate:** the ID-based lifecycle architecture is approved as the target. Current production implementation remains partial and path-based. Device lifecycle, file validation, atomicity, portability, missing/corrupt recovery, reference tracking, and cleanup remain unverified; E6 cannot be considered implementation-complete.



## 9. Supplemental source investigation — multi-document asset lifecycle

**Investigation baseline:** `mmnmmn3232-stack/exam-editor-pro-build`, branch `phase-2-engine-map`, commit `237635b46bbdcbaa2c3428a43a4517e77d1e5c4b`. This is a branch-pinned supplement to the earlier E6 findings above; it must not be conflated with the separately labelled `main` source evidence. Read-only source inspection; no production files or tests were changed.

### 9.1 Copying a document and editing a shared image

The inspected `lib/features/exams/exam_home_page.dart` exposes create, PDF import, legacy import, and open flows. No production document-duplication action or document-delete action was found in that page. Therefore, a production copy-document flow could not be traced, and the behavior of copied documents' asset references is not established.

In `lib/features/editor/exam_editor_page.dart`, image elements render from `ExamElement.content` as a file path. The inspected production picker/storage path is the custom school-logo flow, which copies to the fixed app-wide `Branding/school_logo.<extension>` destination. No general production image-element replacement workflow was established in this branch. Consequently, independent editing of an image in a duplicated document is not guaranteed by the inspected implementation. The shared fixed logo destination is a concrete cross-document overwrite risk when documents use the same extension.

### 9.2 Backup export and restore

`lib/data/backup_service.dart` exports the bytes of referenced `image` and `pdf_background` files into the backup payload and separately attempts to include the custom logo. Restore writes decoded bytes into app-private asset folders and rewrites the restored document's paths.

This is a real file-portability path, but it is path-based rather than registry-based. It does not preserve a stable asset ID or a canonical shared-reference graph. Restore creates destination files for restored image entries; it does not establish a centralized reference count or safe-deletion policy.

### 9.3 Embedded PDF project restore

The embedded-project restore path in `lib/features/editor/exam_editor_page.dart` writes restored image/background bytes under a per-import `RestoredAssets` directory and rewrites element paths. The inspected loop creates a new UUID-named file for each encountered element. If multiple elements in the source document referenced the same original path, this restore path does not reuse one restored file for those references; it duplicates the bytes and loses the original shared-reference relationship.

### 9.4 PDF import and partial failure

The PDF import path copies the source PDF into `ImportedPdf/Originals`, rasterizes pages into `ImportedPdf/PageImages`, and creates `pdf_background` elements referring to the generated PNG paths. The inspected path does not establish a complete compensating cleanup transaction for files already created if a later import step fails. Such a failure can therefore leave files that are not referenced by a successfully saved document; runtime occurrence has not been tested.

### 9.5 Logo removal, document deletion, and physical file deletion

The custom-logo removal flow clears the document's `logoPath` setting; it does not delete the physical logo file. `ExamDatabase.delete(id)` deletes the document record, but no corresponding asset-reference scan or physical-file cleanup was found. Across the inspected Dart source tree at this commit, no general reference-aware asset deletion or orphan-collection service was found. This confirms the distinction between removing a document/element reference and deleting the underlying file.

### 9.6 Test and CI qualification

The inspected `test/engine_poc/assets_registry_poc_test.dart` covers stable-ID/byte round-trip, duplicate-ID rejection, and missing-reference resolution in an experimental in-memory PoC. It does not cover document duplication, cross-document isolation, shared-reference preservation during restore, reference-aware deletion, orphan cleanup, or interrupted/failed import cleanup. The PoC is not the production asset schema.

GitHub Actions run `46165986413` for commit `237635b46bbdcbaa2c3428a43a4517e77d1e5c4b` completed successfully, including its Test step. This confirms that the CI test suite executed for that commit passed; it does not establish the unrepresented asset lifecycle scenarios above.

### 9.7 Consolidated E6 finding

The supplemental investigation does not overturn the earlier E6 conclusion; it sharpens it:

- Production mechanisms exist for packaging, restoring, and generating image files in specific workflows.
- Those mechanisms use filesystem paths and workflow-local logic, not a shared asset identity/registry and reference graph.
- A production document-copy flow and a general image-element edit/replace flow were not established in this branch.
- Shared logo storage can alias documents; embedded-project restore can split one shared source into multiple files.
- Removing a reference or deleting a document does not trigger demonstrated reference-aware physical cleanup.
- Failed PDF import cleanup and full asset lifecycle behavior are not covered by the inspected tests.

**E6 closure for this investigation:** the source investigation of the multi-document image scenario is closed and its result is recorded. E6 remains architecturally responsible for asset identity, bytes, storage, resolution, portability, and reference lifecycle. E1 remains responsible for image placement/presentation; E7 for exam/question semantics; Document Core for canonical document state and coordinating accepted document mutations with asset references; Backup/Restore and PDF remain shared workflows, not additional engines.

**Outstanding gaps retained (not solved here):** stable asset IDs and catalog; shared-reference preservation; per-document isolation; centralized resolution; transactional import/restore; missing/corrupt asset recovery; reference-aware deletion and orphan cleanup; and lifecycle regression tests.

**Disposition:** this closes the detailed investigation of the stated multi-document image scenario and records its findings in E6. It does not mark E6 implementation-complete, reopen the prior approved ID-based lifecycle target, define a Document Core contract, authorize code changes, or establish an execution order. The cross-engine synthesis of E1–E7 remains a separate next step.

# Phase 2 — Exam & Question Engine (E7) Research

**Updated:** 2026-11-28  
**Status:** Research findings recorded; architectural direction only. No production implementation or execution-order approval.  
**Scope:** E7 investigation using the same five questions applied to E1–E6. The reference baseline is `phase-2-engine-map`; later `main` findings are explicitly distinguished where they differ.

## 1. Current implementation — what exists in source

E7 functionality currently exists as editor workflows and generic document elements, not as a complete independent production question/exam domain model.

The inspected production source establishes:

- Question creation, editing, deletion, and insertion into page content through the editor workflow.
- Question text stored in the generic `ExamElement.content` field, with styling fields such as font size, bold/italic state, and alignment.
- Two side-label fields, `sideLabelRight` and `sideLabelLeft`, stored on `ExamElement`.
- Logical multi-page question fragments represented through `questionGroupId`, `segmentIndex`, and `segmentCount`.
- Question templates supplied by a picker as predefined text snippets; these are not typed question schemas.
- Text measurement and page redistribution through the question-layout workflow.
- Logical question grouping and numbering behavior in the editor.

The production model inspected on `phase-2-engine-map` does not define a dedicated typed `Question` aggregate with independently modeled prompt, options, answer key, subparts, marks, validation rules, or exam composition. Questions remain generic `ExamElement` records. No independent production exam/question repository or domain service was established by the inspected files.

A separate experimental model exists in `test/engine_poc/question_model_poc_test.dart`. Its tests describe typed multiple-choice question data, separately modeled subpart marks, JSON round-trip, validation of invalid multiple-choice shape, duplicate option IDs, and negative marks. This is a test PoC, not a production model. Its numeric mark representation uses `double`, which does not meet the currently stated product rule that marks are whole integers only.

## 2. Responsibility boundaries and relationships

Target E7 responsibility:

- Stable logical question identity and question structure.
- Question types and type-specific data (for example options, subparts, and answer relationships).
- Marks and mark allocation at question/subpart level.
- Question ordering, numbering semantics, grouping, and exam-level rules.
- Validation of question structure and exam composition.
- References from question content to assets or content owned by other engines.

E7 does not own:

- Page coordinates, selection, viewport, transforms, or visual page placement (E1).
- Text shaping, caret behavior, or text editing primitives (E2).
- Mathematical expression and matrix semantics (E3).
- Geometry semantics (E4).
- Chemistry semantics (E5).
- Asset byte storage, identity, or lifecycle (E6).
- Canonical document state, schema/revision authority, or persistence (Document Core/shared persistence).
- PDF composition and print orchestration (shared PDF & Print).

E7 composes and references content from E2–E6; it must not reimplement those engines. E1 lays out and presents question elements, but must not become the authority for logical question identity, marks, or exam rules. Page redistribution must preserve E7 identity and relationships.

## 3. Document Core, question data, marks, and persistence

The current implementation is not yet separated by a central Document Core command/commit boundary:

- `ExamDocument` contains document metadata, pages, and settings.
- `ExamPage` contains generic elements.
- `ExamElement` carries question data through a generic type/content record and side-label fields.
- The editor maintains page state locally and constructs updated document snapshots.
- `ExamDatabase` serializes the document into SQLite; the inspected database integration test verifies save, close/reopen, update, and delete of the document record.

The database is persistence, not the semantic owner of questions or marks. The editor currently participates directly in question mutation and save orchestration. The target boundary is: E7 defines typed question/exam mutations; Document Core validates and accepts canonical document changes; persistence stores accepted document state. Neither a page widget nor a layout helper should be the source of truth for marks.

### Preserved marks investigations — not fixed in this phase

Two previously identified marks issues remain open and are intentionally carried into the Document Core investigation. This E7 research does not authorize separate fixes.

1. **Mark lost on new-question insertion:** in `lib/features/editor/exam_editor_page.dart`, inside `_edit()`, the `!inserted` branch creates an `ExamElement` without copying `result.sideLabelLeft`. The existing-question update path does copy it. A mark entered while creating a new question can therefore be lost at insertion. This is a source-level finding; no production change was made.

2. **Positional mark mapping versus logical question identity:** the later grade-grid work retains a legacy `questionGrades` representation and derives visible grade placement from positional question ordering, while question pagination/redistribution is height-driven. In the later `main` implementation, the grade grid uses a fixed seven-question page allocation, which can diverge from the actual page distribution produced by question layout. This leaves a mismatch between positional grade slots and the logical question/page arrangement. It must be resolved as part of the canonical question/document model, not by an isolated index adjustment.

The accepted product constraints remain:

- An empty grade cell does not imply a zero mark.
- A mark remains absent until a question exists and a mark is explicitly assigned.
- Marks are whole integers only; fractional marks are not accepted.
- Mark identity and persistence must follow the logical question, not a transient list index or page position.

These issues remain recorded for the Document Core source-of-truth contract and its later implementation plan. They are not closed by this research.

## 4. Actual dependencies and data flow

No dedicated third-party question-engine dependency was established in the inspected production source. The current implementation is based on Flutter editor/UI code and project-owned helpers, including:

- `ExamEditorPage` for question editing and page mutation workflows.
- `ExamElement` / `ExamDocument` for generic persisted representation.
- `QuestionLayout` for text measurement and layout sizing.
- Question-template picker code for predefined prompt snippets.
- `ExamDatabase` for SQLite document persistence.
- Later `main` additions include grade-grid and side-panel presentation helpers; these are presentation/layout helpers, not a canonical question model.

Observed current flow:

1. The editor opens a question editing workflow.
2. The editor receives a question-edit result.
3. The editor groups logical question fragments and redistributes page elements.
4. It converts the result into generic `ExamElement` instances.
5. It updates local page/document state.
6. The document snapshot is serialized and saved through `ExamDatabase`.

This flow mixes question semantics, page redistribution, UI state, and persistence orchestration in the editor. The target flow should separate E7 question mutations from E1 layout/presentation and route accepted changes through Document Core before persistence.

## 5. Source, test, and CI evidence

### Production and test evidence on `phase-2-engine-map`

- `lib/features/editor/exam_editor_page.dart` — question edit/insert/update workflows, logical grouping, page redistribution, and generic element creation.
- `lib/models/exam_document.dart` — generic `ExamElement` fields, including question type/content, side labels, and continuation metadata.
- `lib/data/exam_database.dart` — SQLite persistence of serialized document records.
- `test/question_layout_test.dart` — explicit line and natural wrapping height measurement; verifies style inputs produce positive measurements.
- `test/question_template_picker_test.dart` — verifies that a legacy question template can be selected.
- `test/exam_document_test.dart` — verifies question continuation identity/segment metadata and side-field round-trip through document serialization.
- `test/exam_database_test.dart` — verifies document create/save/reopen/update/delete against SQLite.
- `test/engine_poc/question_model_poc_test.dart` — experimental typed question tests, not production integration.

These tests do not establish correctness of mark propagation during new-question insertion, mark stability through reorder/delete/redistribution, grade-grid alignment with actual page layout, integer-only mark validation, production question-type lifecycle, or full exam-level validation.

### CI evidence

- Research-branch CI run `46162165849` on the new build repository, for commit `9c0f4f57bc3a26e116442a307955a5ce0ed72b34`, completed successfully. Its log records 89 passing tests, including the question layout, template picker, question side-field round-trip, and four question-model PoC cases. Analyze and Release APK build also completed successfully.
- The earlier baseline CI run `44600789278` on the old repository completed successfully with 89 tests, Analyze, and Release APK build.
- New-repository `main` CI run `46128767598` completed successfully with 46 tests, Analyze, and Release APK build. This is a different branch state and must not be conflated with the research-branch baseline.
- CI success is not device-level acceptance and does not cover the marks defects or the unimplemented typed question lifecycle described above.

No new tests were run for this investigation.

## 6. Branch distinction and later grade-grid work

The research baseline is `phase-2-engine-map`. Later `main` contains additional grade-grid/side-panel work that is not part of the inspected research-branch implementation. In particular, later main uses a dedicated logical-side-panel presentation helper and a grade-grid layout helper, while retaining legacy grade data and positional page allocation. These additions improve presentation but do not establish a complete typed E7 model or resolve the canonical mark-identity problem.

Do not attribute later-main behavior to the research branch. The research branch and main CI results are reported separately above.

## 7. E7 conclusion and remaining validation gaps

E7 is present as a set of editor workflows for question text, templates, grouping, continuation, numbering, and layout coordination. It is not yet a complete independent Exam & Question Engine: the production question model remains generic, and question semantics, marks, page layout, editor state, and persistence orchestration are not yet cleanly separated.

Outstanding gaps include:

1. A production typed question/exam model with stable logical IDs and type-specific payloads.
2. Explicit modeling and validation of options, answers, subparts, mark allocation, and question relationships.
3. A single canonical mark representation, using whole integers and preserving the distinction between absent and zero.
4. Stable mark association through insert, edit, reorder, delete, pagination, continuation, duplication, backup/restore, and migration.
5. Alignment between actual question pagination and any page-level grade presentation; no hard-coded positional allocation may override logical question/page relationships.
6. Document Core-mediated mutations and persistence, with the editor and layout helpers acting as clients rather than authorities.
7. Integration tests for mark propagation and invariants, including the two preserved defects.
8. Exam-level validation and consistency checks across pages and question types.
9. PDF/print verification for question numbering, subparts, marks, grade cells, and page breaks.
10. Device-level verification for editing, keyboard/focus, Arabic RTL, long questions, and multi-page redistribution.

**Disposition:** E7 research findings are recorded. This does not approve an execution order, close the Document Core contract, authorize production changes, or close the two marks issues. The seven-engine investigation remains the prerequisite before any execution-order decision.

---

# Cross-engine architecture review — incremental findings

**Review status:** completed for the bounded architecture-map and ownership-consistency scope in Review entries 01–07. The findings do not alter the individual E1–E7 research conclusions, approve an execution order, or authorize implementation.

## Review entry 01 — compound page-resize and question-reflow transaction

**Inspected baselines**
- E1–E7 research and production source: `phase-2-engine-map`.
- Document Core progress/contract record: `architecture/modular-editor-foundation`.
- The branches are intentionally kept distinct; findings from one are not silently attributed to the other.

### 1. What the Document Core contract already guarantees

The Core progress record states that Document Core is the sole owner of accepted document state; persistent mutations must pass through its contract; a modification is accepted in full or rejected in full; and temporary previews do not enter accepted state before successful commit.

It also records the agreed Persist-Then-Publish principle: construct a candidate state, validate it, persist it atomically in SQLite, then publish the accepted revision. The six explicitly approved principles include Recovery on Startup, Revision Control, Revision Conflict, a single Commit Coordinator, Publication Barrier, and Request ID.

**Implication:** the existing all-or-nothing guarantee is broad enough in principle to cover a candidate document containing both new page dimensions and the corresponding redistributed question layout. This is a compatibility inference from the approved guarantee, not evidence that a compound command payload or implementation already exists.

### 2. What the current editor actually does

On `phase-2-engine-map`, `ExamEditorPage._edit()`:
1. collects fragments belonging to a logical question using `questionGroupId` (falling back to element ID);
2. reconstructs the logical question and orders questions;
3. measures the edited question and rebuilds the page allocations;
4. replaces the local `_pages` state in `setState`;
5. marks the editor dirty and calls `_save()`.

The current reflow uses fixed layout values, including the question start position, available page end, question width/gap, and a three-page limit. The measured height is computed by `QuestionLayout.measureHeight()` using Flutter `TextPainter`, with side-label heights measured separately in the editor.

The current production path therefore combines question editing, layout/reflow, local document mutation, and persistence orchestration inside the editor. It does not demonstrate a Core-mediated compound request or an atomic commit across a page-size change and the dependent reflow.

### 3. Identity and persistence observations

- `ExamDocument` serializes a list of `ExamPage` objects and sheet settings.
- `ExamPage` stores width, height, imported-PDF status, and elements, but the inspected model has no stable page ID.
- `ExamElement` stores an element ID, optional `questionGroupId`, and segment index/count. These fields can preserve logical question grouping across visual fragments, but they do not establish stable page identity.
- The current `_buildQuestionSegments()` path keeps the logical question intact on one page and returns one segment; the presence of continuation fields in the model is not proof that production multi-page question segmentation is implemented.
- The page reflow rebuilds the page element lists and serializes the resulting document. No explicit persisted Page Flow plan, source/target revision pair, or stable page-identity mapping is represented in the inspected model.

**Finding:** logical question identity has a partial representation; stable page identity and a revision-bound layout result are not established by the inspected production model.

### 4. E2 measurement dependency

The inspected `QuestionLayout` is a local helper, not an independently owned Text Engine service. It measures the complete text at a supplied width and typography using `TextPainter`. The editor separately measures the right and left side labels and chooses the larger height.

Consequently, Page Flow currently depends on E2-like measurement behavior, but the measurement contract is not yet a reusable E2 boundary. A future layout result must make clear which text/layout inputs and available width produced its measurements; otherwise a font, style, width, or measurement change can invalidate the pagination result.

The stored element height is part of the serialized model, while the measurement procedure is currently recalculated by editor code. The contract has not yet specified whether height is authoritative persisted geometry or a derived/cacheable layout value.

### 5. Architectural conclusion — supported versus unresolved

**Supported by existing agreements**
- A complete candidate document can be the unit of all-or-nothing Core acceptance.
- The accepted result must be persisted before publication and assigned a new Revision.
- E7 owns logical question identity and exam/question semantics; E1 owns page-space geometry and workspace behavior; E2 supplies text measurement/layout behavior.
- Page Flow is a coordinating responsibility across these boundaries, not evidence for an eighth engine.

**Not yet specified or proven**
1. The shape of a compound modification request that includes page dimensions, affected question identities, and the resulting placements.
2. Whether Page Flow is calculated by a dedicated coordinator/service and how it receives E2 measurements and E7 constraints.
3. Stable Page ID and the mapping of question/element identities to pages after reflow.
4. Whether the full reflow result is committed as one document candidate and one Revision, including the failure behavior if measurement or validation fails.
5. Whether element height is canonical persisted geometry or derived layout data, and how measurement inputs/versioning invalidate it.
6. How the request detects stale layout inputs or a changed Base Revision before commit.

### 6. Undo/Redo implications — open, not approved

The Core progress record does not establish an approved Undo/Redo contract. It explicitly leaves the need for durable edit history open and rejects assuming Event Sourcing without a demonstrated requirement. The inspected production path also does not provide a Core-mediated history mechanism.

For the compound operation, the required invariant to investigate is that a user-visible page resize plus its dependent question reflow must not be undone as unrelated partial changes. Undo would need to restore a coherent prior document state—including page dimensions, page allocations, question identity, element geometry, and mark associations—and submit that restoration through the same Core acceptance path as a new revision. Redo would similarly reapply the coherent logical operation against a valid current revision.

This is a derived consistency requirement for the future contract, not an assertion that Undo/Redo or a particular history architecture has been approved.

### 7. Evidence boundary and next investigation

Sources inspected:
- `lib/features/editor/exam_editor_page.dart` — `_edit()`, logical-question reconstruction, measurement, segment creation, page reflow, and save path.
- `lib/features/editor/question_layout.dart` — text-height measurement helper.
- `lib/models/exam_document.dart` — `ExamDocument`, `ExamPage`, and `ExamElement` serialization.
- `docs/architecture/ARCHITECTURE_PROGRESS.md` on `architecture/modular-editor-foundation` — accepted Core guarantees and open contract details.

No production code, tests, database schema, or engine-specific research sections were changed. No tests were run.

**Next:** inspect the Document Core request/commit/revision contract in greater detail and trace the page-dimension mutation path (if present) before deciding whether the compound request can be expressed without violating E1/E2/E7 ownership. Then examine how marks and question identity survive that same reflow and what a single logical Undo/Redo unit would have to preserve.

## Review entry 02 — detailed compatibility with the approved Document Core contract

**Purpose:** resolve the three questions raised for the compound scenario: one coherent page-resize/reflow request, persistence of Page Flow with logical identities and Revision, and Undo/Redo without loss of question identity or marks.

**Source baselines**
- Approved Core principles and open contract details: `docs/architecture/ARCHITECTURE_PROGRESS.md`, branch `architecture/modular-editor-foundation`, blob `50a85b1e2d5be92d716a83df777babb883b94307`.
- Production model, editor, and database: branch `phase-2-engine-map`; model blob `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`, editor blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`, database blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`.
- E7 mark and identity findings: the E7 section in this same research document. Later-`main` grade-grid behavior remains separately labelled and is not attributed to `phase-2-engine-map`.

### A. Can page resize and question redistribution be represented by one coherent request?

**Compatibility answer: yes at the level of the already-approved atomic-commit principle; not yet defined at the request-contract level.**

The Core record explicitly approves:
- all-or-nothing acceptance of a permanent document modification;
- a single owner of accepted document state;
- candidate-state validation before acceptance;
- atomic persistence before publication;
- a Revision for every accepted document state;
- one Commit Coordinator, a Publication Barrier, and a stable Request ID for a logical operation.

Therefore, the natural transaction boundary for this scenario is the *whole resulting document candidate*, not a page-size command followed by independent page-placement writes. The candidate must contain the new page dimensions and every affected page/element placement produced by the corresponding Page Flow calculation. If any validation, measurement, layout constraint, or persistence step fails, none of that candidate becomes the accepted document state.

However, the Core contract does **not** yet specify a concrete request DTO or command schema for this operation. In particular:
- Section 5's proposed request fields (Document ID, Request ID, Base Revision, modification data) are design proposals; they are not all independently approved as a finalized wire/API contract.
- The six approved principles in Section 6 approve the guarantees, not the request payload, fingerprint, storage schema, or internal coordinator protocol.
- The Core record still lists the read/request/result contract as open.

The inspection of `phase-2-engine-map` also did not establish a production page-dimension editing workflow. `ExamPage` stores width and height, and the current question reflow preserves those values when rebuilding pages, but the inspected editor path uses fixed A4-oriented layout constants. This branch therefore demonstrates persisted page dimensions as data, not a completed user-driven page-resize operation.

**Conclusion A:** one atomic compound modification is consistent with the approved Core principles and is the strongest fit for them. Its request shape, validation boundary, and Page Flow invocation protocol remain to be designed and explicitly approved.

### B. How should the Page Flow result be preserved with Question ID, Page ID, and Revision?

The approved Core decision on page identity is explicit: every page must have a stable identity independent of its order or index. The ID must not change merely because the page is reordered. The migration mechanism for existing pages remains open.

The inspected production model does not yet meet that target:
- `ExamPage` serializes width, height, imported-PDF status, and elements, but has no Page ID.
- `ExamElement` has an element ID and optional `questionGroupId`, plus `segmentIndex`/`segmentCount`; this provides partial logical-question grouping, not a complete typed Question aggregate.
- The production `ExamDocument` has `schemaVersion`, but no accepted-state Revision field.
- The database persists the serialized document snapshot. The inspected `ExamDatabase.save()` uses `insert(... ConflictAlgorithm.replace)`; no revision check, commit coordinator, request ledger, or history transaction is implemented there.

The E7 findings further establish that the canonical mark/question model is not yet implemented. In the research branch, the left side label is a generic string on `ExamElement`, rather than a typed mark owned by a logical question. The E7 record separately identifies a later-`main` positional grade-grid mismatch; that finding must remain labelled as later-main evidence.

**Required consistency model to carry into the contract (proposal, not an approved schema):**
1. A stable logical Question ID is owned by E7 and survives page movement, continuation, and reflow.
2. A stable Page ID is owned by the document/page model and survives page reordering; page index is only a current ordering attribute.
3. Page Flow produces a complete placement result mapping each affected logical question/element identity to a Page ID and page-space geometry. It must not mint a new logical question identity just because the page changes.
4. The resulting placements and page dimensions are included in the same candidate document snapshot submitted to Core. Core assigns/commits one new Revision only after the whole candidate is persisted successfully.
5. The accepted Revision identifies the complete document state containing both dimensions and placements. A layout result computed against an older Base Revision must be rejected or recomputed, not silently applied to a newer document.
6. Measurement inputs that can change the result (available width, typography, text content, side-label content, and the E2 measurement contract/version) must be available to validation/recomputation. Whether measured height is canonical persisted geometry or derived/cacheable data remains unresolved.

This approach avoids treating Page Flow as a separate partially committed record. It also preserves the Core Publication Barrier: consumers see either the prior accepted revision or the complete new revision, never a mixture of old dimensions and new placements.

### C. How should Undo/Redo behave when a question moves across pages?

**Current state:** no production Core-mediated Undo/Redo mechanism was established in the inspected source. The Core progress record leaves the need for durable edit history open and explicitly says Event Sourcing must not be introduced without a demonstrated requirement.

For this operation, the consistency requirement is nevertheless clear: page resize and its dependent reflow form one logical user operation. Undo must not reverse the dimensions while leaving the redistributed question positions behind, nor restore positions while retaining the new dimensions.

**Proposed behavior for later contract review (not yet approved):**
- Treat the resize-plus-reflow as one logical history entry, even if the calculation internally touches many pages and elements.
- Undo creates a new modification request that restores the prior coherent document state (dimensions, page identities/order, question placements/continuation structure, and mark associations) and is committed as a *new* Revision through Document Core. It does not decrement or overwrite Revision history.
- Redo similarly reapplies the logical operation as a new request against the current Base Revision; it must validate or recompute if intervening accepted changes make the stored placement result stale.
- History records must retain stable IDs and the logical before/after operation data needed to reconstruct the state. They must not rely on transient page indices or widget-local object references.
- A failed Undo/Redo commit leaves the currently accepted document and its Revision unchanged.

This does not require Event Sourcing by itself. A bounded command/history representation or retained before/after snapshots may be evaluated later; the choice depends on recovery, storage, and product requirements and is not decided here.

### D. Mark invariants that must survive the same operation

The E7 investigation already establishes the product constraints:
- marks are whole integers;
- absent mark and explicit zero are distinct states;
- mark association follows logical question identity, not list index or page position;
- the two previously recorded marks defects remain open and must not be fixed separately in this review.

For the compound operation, the invariant is that moving a question to another page, changing its segment/continuation representation, or undoing/redoing the reflow must not detach, duplicate, reset, or convert its mark. The mark must remain attached to the same logical Question ID. Page-level grade presentation must be derived from the current logical question-to-page mapping, not from a fixed positional slot assumption.

The existing generic `sideLabelLeft` string does not prove this invariant: it is presentation data on an element, not a typed canonical mark allocation. The separate later-`main` positional grade-grid issue is additional evidence that a page/index-based mark representation is unsafe. No repair is made or proposed as an isolated patch here.

### E. Compatibility matrix and disposition

| Concern | Existing approved Core guarantee | Current source evidence | Status |
|---|---|---|---|
| Atomic resize + reflow | Whole modification accepted/rejected; persist before publish | Editor reflows locally and saves a document snapshot; no Core request boundary | Principle-compatible; request contract open |
| Stable Page ID | Explicitly accepted | `ExamPage` has no ID in inspected model | Target accepted; production gap |
| Stable Question ID | E7 owns logical identity | `questionGroupId` is partial grouping metadata | Partial representation |
| Revision binding | Revision Control accepted | No Revision in inspected `ExamDocument` or DB save path | Production gap |
| Page Flow result | Publication Barrier and atomic commit principles | placements are embedded in page elements; no versioned Page Flow result contract | Contract open |
| Undo/Redo | History need/retention still open | No production Core-mediated history path found | Not implemented / architecture open |
| Mark stability | E7 says mark follows logical question identity | generic side-label field; known defects and later-main positional mismatch retained | Not satisfied/proven |

**Overall conclusion:** the approved Core guarantees are sufficient to *accommodate* a single atomic page-resize-plus-reflow operation, but they do not yet define the concrete command, layout-result, identity-migration, or history contracts needed to implement it safely. The most important missing link is a revision-bound candidate document containing stable Page IDs, stable logical Question IDs, the complete Page Flow placements, and canonical mark associations.

**Not approved by this entry:** a request DTO/API, a Page Flow service design, a Revision storage schema, a history implementation, Event Sourcing, or any production change. This is a compatibility finding and a set of contract questions for the owner to decide later.

**Next investigation:** inspect the exact ownership and lifecycle of mark data across E7 and the later-`main` grade-grid path, then trace any page dimension mutation or import/resize path on the relevant branches. This is required to determine how stable Page IDs and logical question/mark associations can be migrated without reinterpreting existing documents.



## Review entry 03 — asset ownership across engines and shared infrastructure

**Purpose:** consolidate the E6 relationships into the cross-engine map, without reopening the approved E6 target architecture or descending into implementation design.

**Evidence boundary**
- E6's target responsibility and approved lifecycle decision are recorded in the E6 research section and the earlier engine-map decision dated 2026-11-19.
- The implementation observations cited below are explicitly from the E6 source audit on `main`; they are not evidence about `phase-2-engine-map`.
- This entry is an architectural synthesis of those recorded findings, not a new production-source audit.

### 1. Boundary confirmed

E6 is a content-resource engine. Its responsibility is the lifecycle of externally or independently stored resources: identity, validation, managed bytes, metadata, resolution, and reference-aware cleanup.

It is not:
- the page/workspace owner (E1);
- the semantic owner of text, mathematics, geometry, chemistry, or questions (E2–E5 and E7);
- the authority for accepted document state or document commits (Document Core);
- the owner of PDF parsing, page extraction, PDF composition, or print orchestration (PDF & Print).

This boundary is consistent across the E6 relationship map. It does not create an eighth engine.

### 2. Cross-engine dependency map

| Relationship | Resource ownership | Consumer / coordinating responsibility | Architectural status |
|---|---|---|---|
| E6 ↔ E1 | E6 owns asset identity and resolution | E1 owns placement, page geometry, selection, and presentation | Boundary clear |
| E6 ↔ E2–E5 | E6 owns referenced resource bytes/lifecycle | Each content engine owns its own semantic content | Boundary clear |
| E6 ↔ E7 | E6 resolves and preserves referenced assets | E7 owns question identity, structure, marks, and exam rules | Boundary clear |
| E6 ↔ Document Core | E6 owns asset registry and bytes | Core owns canonical document references and accepted mutations | Coordination contract remains open |
| E6 ↔ Backup/Restore | E6 supplies referenced assets and metadata | Backup/Restore owns package orchestration and recovery policy | Shared-system boundary clear |
| E6 ↔ PDF & Print | E6 supplies resolved resources and manages generated raster asset lifecycle | PDF & Print owns PDF import/output and print workflows | Shared-system boundary clear |

### 3. What the current implementation evidence says

The E6 source audit on `main` records distributed, path-based asset handling rather than a dedicated registry: page-image paths are stored in generic element content, the custom logo uses a path in sheet settings, and SQLite stores document JSON rather than an asset catalog and byte registry.

The same audit records:
- no production stable asset ID or centralized resolver;
- no transaction coordinating asset registration with the accepted document mutation;
- backup and embedded-project packaging that include image bytes but have differing missing-file behavior;
- a fixed app-wide custom-logo destination basename, creating a cross-document overwrite risk.

These are source-level findings from `main`. Runtime recovery behavior was not established, and these findings must not be silently projected onto `phase-2-engine-map`.

### 4. Architectural consequence

The document and its assets are related but are not the same persistence object:
- the document stores durable asset references;
- E6 owns the referenced resources and their metadata;
- Document Core decides whether a document mutation containing those references is accepted;
- Backup/Restore and PDF & Print consume resolved resources through their respective workflows.

Therefore, the key cross-system consistency question is not whether E6 should own document commits. It should not. The open question is how asset availability and integrity are guaranteed around a document commit and around restore: a committed document must not be published with unresolved required references, and a restore must not publish document references before the corresponding resources have been validated and restored.

This is a boundary/consistency requirement, not an approved transaction protocol or storage design.

### 5. Disposition and remaining gap

**Established:** E6 is correctly classified as one of the seven content/resource engines; Document Core, Backup/Restore, and PDF & Print remain shared systems with separate responsibilities. The E6 target lifecycle decision already exists and is not being reopened.

**Still open at the architecture-map level:**
1. The exact coordination guarantee between asset readiness and Core acceptance of a document reference.
2. The consistency boundary for restore when a package contains multiple documents and shared assets.
3. The source-baseline-specific extent of the implementation gap; the cited path-based findings are from `main`, not `phase-2-engine-map`.

**Not undertaken:** asset registry schema design, file-copy algorithms, reference-counting implementation, backup format redesign, or production fixes.

**Cross-engine review effect:** G3 (Document Core ↔ E6) and the E6 portions of the shared Backup/Restore and PDF & Print boundaries are now classified. The remaining work is to verify the unresolved coordination boundary only if it changes ownership or the dependency map; otherwise it belongs to later contract/implementation planning.

**Next:** review the remaining shared-system boundaries—especially coordinate ownership between E1, Geometry, Text, and PDF & Print—at the same responsibility/dependency level, without reopening their already-recorded detailed investigations.


## Review entry 04 — coordinate, unit, and output ownership across engines

**Purpose:** reconcile the cross-engine responsibility map with the existing coordinate/unit decision record. This entry records decision status and documentation consistency; it does not reopen the detailed coordinate investigation.

**Sources and baselines**
- `docs/architecture/PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md`, branch `phase-2-engine-map`, especially its source-backed disposition and Engineering Decisions sections 15.
- E1, E2, and E4 research sections in this document.
- The coordinate review's implementation observations are source-audit findings, not proof that all current production paths comply with the approved target.

### 1. Decision status: distinguish decided contract from implementation readiness

The coordinate review contains a later, explicit Engineering Decision Record that supersedes its earlier proposal-only wording:

- **P1 — decided:** canonical page-local frame is top-left origin, +X right, +Y down.
- **P2 — decided for new versioned documents:** PDF points, represented as finite doubles, with an explicit unit/profile in the future schema.
- **Legacy schema v1 — frozen:** existing dimensions, element geometry, font sizes, imported-PDF normalized values, and defaults must retain their existing interpretation. No implicit conversion or automatic migration.
- **P3 — mandatory preservation invariant:** legacy values must not be silently reinterpreted or rescaled.
- **P4 — P8:** remaining angle/arc, precision, text-metric, and PDF-output decisions retain their recorded open/deferred/blocked statuses; in particular P8 remains blocked by the current raster/fixed-A4 export design.

**Documentation inconsistency:** E1 section 26 in this research document still says P1/P2 remain open. That statement predates or fails to incorporate the explicit Engineering Decision Record in the coordinate review. The authoritative cross-engine decision is therefore recorded as decided for the target contract, while E1 section 26 remains a stale status statement requiring later documentation reconciliation. This is a documentation conflict, not evidence that the implementation has changed.

### 2. Responsibility boundaries

| Concern | Architectural owner | Boundary |
|---|---|---|
| Canonical page frame and versioned unit profile | Document Core, reviewed with E1 and PDF & Print | Defines persisted page-space meaning and schema compatibility |
| Viewport/camera and pointer conversion | E1 | Converts between page/workspace/viewport frames; never changes canonical geometry |
| Mathematical local frame and geometric angle semantics | E4 | Owns geometry algorithms and explicit frame conversion; no camera or page-workspace ownership |
| Text direction, shaping, and metrics | E2 | Receives page-space constraints and explicit paragraph direction; does not own page coordinates |
| Physical PDF page mapping and output | PDF & Print | Consumes canonical page geometry through an output adapter; must not depend on viewport/device transforms |
| Legacy schema interpretation and accepted document migration | Document Core | Preserves v1 and controls any future explicit, versioned migration |

This confirms that coordinate semantics are a shared contract, not an eighth engine. E1 owns viewport conversion; it does not unilaterally choose persisted units. E4 owns geometry-local conventions; it does not redefine the page frame. E2 owns text metrics/direction; it does not own page geometry. PDF & Print consumes the canonical contract rather than defining editor camera behavior.

### 3. Cross-engine incompatibilities and evidence gaps

- **Geometry:** the recorded Geometry PoC uses a +Y-down screen-oriented positive arc sweep, while the referenced geometry library defines mathematical counter-clockwise sweep in a Y-up frame. An explicit reflection/frame adapter is required; local sign fixes in renderers would create inconsistent semantics.
- **Text:** RTL direction is demonstrated in PoC widgets, but the current document model does not persist a complete paragraph/run/shaping contract. Flutter TextPainter measurements do not prove parity with PDF text metrics.
- **PDF:** the current visual export captures the rendered widget as a PNG and places it on a fixed A4 PDF page. This does not establish page-specific MediaBox mapping, vector/text fidelity, or independence from viewport rendering.
- **Legacy data:** schema v1 values are untyped doubles and include 595×842 defaults/import normalization. The new-schema point unit must not be retroactively applied to those values.

### 4. Cross-engine disposition

| Topic | Status for the architecture map |
|---|---|
| Page origin and axes (P1) | Target contract decided; implementation conformance not established |
| New-schema page unit (P2) | PDF points decided for explicitly versioned new schema; implementation not established |
| Legacy preservation (P3) | Mandatory invariant; automatic migration prohibited |
| Geometry angle/frame adapter (P4/P5) | Open/deferred; do not infer from current PoC |
| Precision/rounding (P6) | Open; double representation alone is not a precision policy |
| Text metrics/direction mapping (P7) | Open; RTL PoC is partial evidence only |
| PDF page/output mapping (P8) | Blocked pending independent canonical renderer and output evidence |

**Overall finding:** ownership is sufficiently clear for the cross-engine map. The remaining issues are not evidence of missing engine boundaries; they are contract-conformance and output-validation gaps. The immediate documentation task is to reconcile the stale P1/P2 status in E1 section 26 with the explicit decision record, without changing the underlying E1 research findings or treating implementation as complete.

**Not undertaken:** coordinate migration, geometry angle redesign, text model design, PDF renderer design, schema changes, or production implementation.

**Cross-engine review effect:** G5 (coordinate/unit ownership) and the E1/E2/E4/PDF & Print dependency boundaries are now classified. No execution order is proposed.

**Next:** consolidate the cross-engine matrix into a concise status register: confirmed ownership, confirmed dependency, documented implementation gap, unresolved contract, and baseline/provenance. Do not reopen already-settled engine investigations unless a contradiction changes the map.


## Review entry 05 — consolidated cross-engine status register

**Purpose:** provide one architecture-level status view of the shared findings accumulated in Review entries 01–04. This register does not replace E1–E7 research, approve an execution order, or convert open contracts into implementation tasks.

### 1. Cross-engine review matrix

| ID | Concern / relationship | Confirmed ownership or dependency | Evidence-backed gap / unresolved point | Status |
|---|---|---|---|---|
| G1 | Page dimensions, settings, and workspace | Document Core owns persisted page state/profile; E1 owns page workspace and viewport behavior | No production page-resize workflow established on `phase-2-engine-map`; separation of persistent page settings from transient view state still needs a clear boundary | Partially classified; implementation gap |
| G2 | Document Core and Command & History | Core owns accepted document state and commit authority; command/history is shared infrastructure | Atomic acceptance principles are approved, but the concrete request/result boundary and durable Undo/Redo policy remain open | Ownership clear; contract open |
| G3 | Document Core and E6 Assets | Core owns document references and accepted mutations; E6 owns asset identity, bytes, metadata, and resolution | Coordination must prevent accepted/restored documents from referencing unavailable or unvalidated required assets; current implementation evidence cited in E6 audit is from `main` | Boundary clear; coordination open |
| G4 | Page Flow across E7, E1, and E2 | E7 owns logical question semantics/identity; E1 owns page geometry/placement; E2 supplies text measurement | Page Flow is a coordinating responsibility, not an eighth engine; stable Page ID, revision-bound placement result, and measurement invalidation are not established in the inspected production model | Ownership clear; contract and implementation gaps |
| G5 | Coordinate frames, units, and angles | Core owns persisted coordinate meaning/profile; E1 owns viewport transforms; E4 owns geometry-local frame semantics; E2 owns text metrics/direction; PDF & Print owns output mapping | P1/P2 target decisions are recorded, v1 is frozen, but P4–P7 remain open/deferred and P8 is blocked; E1 section 26 has a stale P1/P2 status statement | Target partly decided; conformance open |
| G6 | PDF & Print independence from editor viewport | PDF & Print is shared output/integration infrastructure; it consumes canonical document content and resolved assets | Current visual export captures the editor widget as a PNG on fixed A4; canonical page-specific rendering independent of zoom/pan is not established | Target boundary clear; current implementation gap |
| G7 | Optional WebView path in math/chemistry rendering | No production WebView ownership is established on `phase-2-engine-map`; `flutter_tex` is only a research fallback with a separate TeXView/WebView path, while Math2SVG is the non-WebView route | `flutter_tex` is not in the inspected `pubspec.yaml`; no WebView dependency or WebView usage was found in the inspected editor source. Lifecycle work is conditional on later selecting TeXView, not a current architecture dependency | Current system: not present; candidate risk only |
| G8 | Source-baseline provenance | Each finding must remain attached to the branch/version actually inspected | Findings from `main`, `phase-2-engine-map`, and `architecture/modular-editor-foundation` are not interchangeable; earlier entries preserve these distinctions | Evidence discipline established; continue tagging every new finding |

### 2. What this register establishes

1. The seven-engine map remains sufficient. Page Flow, Document Core, Command & History, Backup/Restore, PDF & Print, and coordinate contracts are cross-cutting responsibilities or shared systems, not reasons to create additional engines.
2. Several boundaries are already clear even where implementation is incomplete. An implementation gap does not automatically imply an unclear ownership boundary.
3. The highest-value unresolved architecture questions are the coordination guarantees at boundaries: Core↔History, Core↔Assets, E7/E1/E2↔Page Flow, and canonical document state↔PDF output.
4. G5 has a decided target for P1/P2, but this must not be confused with production conformance or permission to migrate legacy data.
5. G7 is not a current production subsystem on the inspected branch. It is a conditional risk only if a future technology decision selects the WebView-based TeXView path; the non-WebView Math2SVG path must not be conflated with it.

### 3. Review boundary and next action

The matrix is a status register, not a priority list. It does not rank implementation work, estimate effort, choose technologies, define APIs, or authorize production changes. Existing individual engine conclusions and the two marks issues remain unchanged.

**G7 verification:** the bounded check is complete. The inspected branch has no current WebView implementation; the only identified WebView path is an optional, unselected research candidate. No lifecycle contract is required for the current architecture map unless that candidate is selected later.


## Review entry 06 — disposition of open gaps against the engine map

**Purpose:** decide whether each remaining G1–G8 gap changes engine ownership, introduces a missing engine/system boundary, or is a contract/implementation matter that can be deferred. This is an architecture-map disposition only; it does not close technical acceptance gates or approve execution order.

### 1. Gap-by-gap disposition

| Gap | Does it change engine placement or ownership? | Classification | Disposition for the map |
|---|---|---|---|
| G1 — persisted page settings versus transient workspace/view state | No. Document Core owns durable page/document settings; E1 owns workspace, viewport, and presentation state. The distinction reinforces the existing boundary. | Boundary is clear; detailed state classification and resize behavior are contract/implementation work. | **No map change.** Preserve the Core↔E1 dependency; defer the exact persistent/transient field inventory and resize workflow. |
| G2 — Document Core ↔ Command & History | No. Core remains the authority for accepted document state; Command & History remains shared infrastructure that submits/replays logical changes through Core. | Request/result shape, durable history representation, and Undo/Redo mechanics are contract/design work. | **No map change.** Keep Command & History outside E1–E7; defer API and history-storage decisions. |
| G3 — Document Core ↔ E6 Assets | No. Core owns document references and acceptance; E6 owns asset identity, bytes, metadata, and resolution. Backup/Restore coordinates package recovery. | Asset-readiness/commit and restore consistency guarantees are cross-system contracts. The recorded source-level implementation gaps are baseline-specific (`main`) and must not be projected onto `phase-2-engine-map`. | **No map change.** Keep the three boundaries distinct; defer transaction/order/recovery protocol design. |
| G4 — Page Flow across E7, E1, and E2 | No. E7 owns logical question identity and semantics; E1 owns page placement and geometry; E2 supplies text measurement/layout. Page Flow coordinates these outputs and is not a new content engine. | Stable Page ID, revision binding, measurement invalidation, and the complete Page Flow result contract are contract/implementation gaps. | **No map change.** Keep Page Flow as a coordinating responsibility; defer its detailed contract. |
| G5 — coordinate frames, units, geometry angles, text metrics | No. The owners remain Core (persisted profile), E1 (viewport transforms), E4 (geometry semantics), E2 (text metrics), and PDF & Print (output mapping). | P1/P2 target decisions exist; P3 is a preservation invariant; P4/P5/P6/P7 remain open/deferred and P8 remains blocked. Production conformance is separate from ownership. | **No map change.** Retain the shared coordinate contract and its existing gates. Reconcile the stale P1/P2 wording in E1 section 26 during documentation maintenance; do not reinterpret the decision record or alter E1's historical evidence. |
| G6 — PDF & Print independence from editor viewport | No. PDF & Print remains shared output infrastructure, not a page/canvas engine or an eighth engine. | The current raster/fixed-A4 path is an implementation limitation; independent canonical rendering and output validation are future acceptance work. | **No map change.** Preserve the PDF & Print boundary and defer renderer redesign/evidence. |
| G7 — WebView lifecycle | No current production boundary exists on the inspected branch. The WebView-based TeXView route is an optional research candidate; the Math2SVG route is not WebView. | Conditional technology/lifecycle risk only if TeXView is selected later. | **No current map item.** Reopen only if a future technology decision adopts a WebView path. |
| G8 — source-baseline provenance | No engine ownership impact. It is an evidence-quality rule governing how findings are attributed. | Research traceability/documentation discipline. | **No map change.** Keep branch/version provenance attached to every source claim. |

### 2. Cross-cutting grade findings

The two previously recorded grade defects do not change engine placement:
- Grade meaning, question association, and exam rules remain E7 responsibilities.
- Page placement/reflow remains coordinated across E7, E1, and E2.
- The two defects remain recorded implementation findings, including their distinct source baselines; they are not opened as separate repair tasks in this architecture review.

The grade invariant remains: an unset mark is not zero, marks are integers, and a mark follows the logical question identity rather than its page or index.

### 3. Overall architectural conclusion

**No remaining G1–G8 gap currently demonstrates a missing engine, a wrongly placed engine, or a need to add an eighth engine.** The open items concern contracts between already identified owners, production conformance, renderer capability, recovery guarantees, or evidence provenance.

The seven-engine map is therefore **architecturally stable at the responsibility/placement level**, subject to preserving the explicit shared-system boundaries:
- Document Core;
- Command & History;
- Page Flow coordination;
- Backup/Restore;
- PDF & Print;
- the shared coordinate/unit contract.

This is not a claim that all contracts are complete, that implementation is compliant, or that Phase 2 is ready for execution. Those are separate decisions.

### 4. What remains before closing the architecture review

Only map-changing evidence should reopen this disposition. Examples include discovering that an engine owns data outside its stated boundary, that two engines both mutate the same canonical state independently, that a supposedly shared system is actually a distinct domain engine, or that an unassigned responsibility exists.

Otherwise, remaining work belongs to later contract, implementation, integration, or acceptance planning. No further broad source audit is justified solely to resolve the already-classified G1–G8 details.

**Next:** perform a final consistency pass over the seven engine responsibility summaries and shared-system list, looking only for contradictions with this disposition. Do not reopen implementation details or rank execution work.


## Review entry 07 — final consistency pass across E1–E7 and shared systems

**Purpose:** verify that the individual E1–E7 responsibility summaries and the shared-system list agree with the adopted cross-engine disposition in Review entry 06. This is a bounded documentation/ownership consistency pass. It does not reopen implementation audits, alter individual engine findings, approve contracts, or rank execution work.

### 1. Responsibility consistency

The individual engine summaries are mutually consistent with the seven-engine classification:

- **E1 — Page & Canvas:** owns page-workspace interaction, viewport/camera transforms, page-level selection and placement/presentation. It delegates question semantics to E7, text behavior/measurement to E2, domain content to E3–E5, and asset lifecycle to E6.
- **E2 — Text:** owns textual representation, editing, direction, shaping, measurement, and text render output; it does not own question identity, page geometry, or document acceptance.
- **E3 — Mathematics & Matrix:** owns mathematical-expression and matrix content and their internal editing/layout; ordinary prose symbols remain E2, while geometry and chemistry remain E4/E5.
- **E4 — Geometry:** owns geometry-specific content, representation, manipulation, and render output; it does not own the page workspace or mathematical/chemical/question semantics.
- **E5 — Chemistry:** owns chemical source and semantics, notation, reaction content, and chemistry-specific authoring/rendering; it does not own ordinary text, general mathematics, page placement, questions, or persistence.
- **E6 — Assets:** owns asset identity and resource lifecycle; content engines and E7 own the meaning of content that references those assets.
- **E7 — Exam & Question:** owns logical question identity/structure, marks, ordering, numbering, and exam rules; it composes content from E2–E6 and delegates page placement to E1.

No individual summary establishes a second owner for another engine's canonical domain, and no unassigned content-domain responsibility was found in this pass.

### 2. Two wording reconciliations

**A. E1 page dimensions versus Document Core persisted page state**

E1 section 1 describes ownership of page-space definitions and page boundaries, including format, orientation, and dimensions. Review entries 05–06 assign durable page/document settings and the persisted coordinate profile to Document Core, with E1 responsible for workspace and viewport behavior.

These statements are compatible only when the terms are read at different layers:
- Document Core owns the authoritative persisted page settings/profile and their schema/version meaning.
- E1 consumes those settings to define the page workspace, page bounds used for interaction/presentation, and viewport mapping; it does not independently author or persist a competing canonical page profile.

**Finding:** this is an over-broad wording in E1's responsibility bullet, not evidence requiring an engine move. The intended ownership is the Core/E1 split above. The E1 individual research text is left unchanged to preserve its historical findings; this clarification governs the cross-engine map.

**B. E5 WebView hosting direction versus G7 WebView status**

E5 section 7 records a target hosting direction: a locally bundled WebView experience for specialized chemistry authoring/rendering, with Flutter hosting/integration and Document Core retaining accepted-state authority. It explicitly does not approve a package or production implementation.

G7 records that no production WebView subsystem was found on the inspected branch and that the WebView-based TeXView route in the flutter_tex research is an optional integration candidate. These statements address different questions:
- The E5 WebView statement is the recorded **target hosting direction** for the specialized E5 experience.
- G7 is a **current implementation/provenance finding**: no production WebView implementation is present; selecting flutter_tex/TeXView or another concrete integration and validating its lifecycle remains open. Math2SVG is a separate non-WebView path and must not be conflated with TeXView.

**Finding:** no ownership conflict exists. G7 must not be read as cancelling E5's recorded target hosting direction, and E5's target direction must not be read as proof of an adopted package or an existing production WebView.

### 3. Shared-system consistency

The shared-system list remains consistent with the seven-engine boundaries:

- **Document Core:** canonical accepted document state, persisted schema/profile, revision and commit authority.
- **Command & History:** shared mutation/history infrastructure operating through Core; not an additional content engine.
- **Page Flow:** coordination of E7 question identity/rules, E2 measurement, and E1 page placement; not a separate content engine.
- **Backup/Restore:** package portability and recovery orchestration, coordinating document state and E6 resources.
- **PDF & Print:** shared output/import/assembly/print integration consuming canonical document content and resolved assets; not an additional page or content engine.
- **Coordinate/unit contract:** a cross-system contract defining persisted page-space meaning and adapters; not a standalone engine.

The ownership split is coherent: content meaning remains with E2–E7, page workspace/presentation with E1, accepted document state with Core, resource lifecycle with E6, and cross-document recovery/output with the named shared systems.

### 4. Final disposition

**No substantive responsibility contradiction was found that changes the placement of E1–E7, requires moving an engine, or justifies an eighth engine.** Two documentation ambiguities were identified and reconciled at the cross-engine level: E1 page-dimension wording versus Core persisted-state ownership, and E5 target WebView hosting direction versus G7's current-implementation status.

The individual E1–E7 research sections are not modified. The G1–G8 disposition in Review entry 06 remains valid, subject to the clarifications above. The two marks issues remain preserved and untouched.

**Scope limitation:** this pass compares documented responsibility statements and shared-system classifications. It does not prove implementation conformance, complete contracts, runtime behavior, export correctness, or Phase 2 readiness.

**Conclusion:** the seven-engine responsibility/ownership map and its shared-system boundaries are complete at the classification level. No execution order is proposed or approved.

## Review entry 08 — architectural baseline adoption

**Purpose:** formally adopt the completed seven-engine responsibility map and its shared-system boundaries as the architectural baseline for the next contract-boundary phase. This entry consolidates the outcomes already established in E1–E7, G1–G8, and Review entries 01–07; it does not reopen their investigations or create implementation approval.

### 1. Adopted baseline

The following are adopted as the Phase 2 architectural responsibility baseline:

- **Engines:** E1 Page & Canvas; E2 Text; E3 Mathematics & Matrix; E4 Geometry; E5 Chemistry; E6 Assets; and E7 Exam & Question. Their documented responsibility boundaries and ownership distinctions remain as recorded in their individual research sections and reconciled by Review entries 01–07.
- **Shared systems and cross-cutting contracts:** Document Core; Command & History; Page Flow; Backup/Restore; PDF & Print; and Coordinate/Unit Contract. These remain shared infrastructure/contracts, not additional content engines. Page Flow remains a coordinating responsibility across E7, E1, and E2.
- **Cross-engine findings:** G1–G8 and Review entries 01–07 are accepted as the current architecture-level disposition, including their stated evidence provenance, unresolved contract details, and implementation/validation limitations.
- **Coordinate decisions:** the current target-contract status of P1 and P2 is the status reconciled in Review entry 04 and the coordinate contract's Engineering Decision Record. The historical wording in E1 section 26 is superseded as clarified above; no production-conformance claim is implied.
- **Chemistry hosting:** E5's recorded WebView hosting direction remains a target direction only. It does not establish a selected production package or an existing production WebView implementation; G7 remains a conditional research/integration risk as documented.

### 2. Preserved constraints and exclusions

- The two previously identified marks/grades defects remain open and preserved. This adoption does not authorize separate fixes, edits to their affected paths, or expansion of their investigation.
- No execution order, priority ranking, delivery sequence, schedule, or implementation plan is approved.
- No detailed engine API, data schema, command shape, event protocol, or cross-system contract is approved by this entry.
- No production code, tests, dependencies, or runtime behavior are changed or certified by this documentation decision.
- Research findings remain tied to their explicitly named repository branches and baselines; evidence from different branches is not interchangeable.

### 3. Meaning of adoption

**Decision:** the seven-engine responsibility map, six shared-system classifications, and the reconciled G1–G8 / Review 01–07 findings are adopted as the architectural baseline for subsequent boundary-and-contract analysis.

This is an architecture-baseline decision only. It is not implementation approval, technical acceptance, proof of production conformance, or Phase 2 readiness. The next permitted activity is to inventory and analyze interactions, ownership, exchanged information, change-acceptance authority, and prohibited dependencies between the already-classified owners. Detailed contracts are not written or approved by this entry.

**Conclusion:** the architecture classification baseline is closed and adopted. Contract-boundary analysis may proceed without repeating the E1–E7 classification investigations. Execution ordering remains explicitly deferred.

## Review entry 09 — source-verified element mutation and restoration boundaries

**Purpose:** identify who currently creates, edits, deletes, reloads, and restores document elements, then compare those production paths with the adopted E1–E7 and shared-system ownership map. This entry records source findings and boundary dispositions only. It does not define APIs, approve contracts, or rank implementation work.

### 1. Source baseline and inspected paths

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `phase-2-engine-map`
- Branch head at inspection: `f42d24c44f80bf3311b05496b882b836a4be2683`
- Main editor and local mutation state: `lib/features/editor/exam_editor_page.dart`
- Document representation and serialization: `lib/models/exam_document.dart`
- SQLite persistence: `lib/data/exam_database.dart`
- Document list/reload: `lib/features/exams/exam_home_page.dart`
- Backup import/export: `lib/data/backup_service.dart`
- Legacy import: `lib/data/legacy_import_service.dart`
- Question management UI: `lib/features/editor/exam_management_pages.dart`

The observations below describe the inspected production source on this branch. They are not inferred from the conceptual engine responsibilities.

### 2. Confirmed production mutation paths

| Operation | Observed implementation path | Actual mutation / persistence authority |
|---|---|---|
| Create a question | `ExamEditorPage._add('question')` constructs an `ExamElement`, calls `_setElements`, then opens `_edit`; `_edit` rebuilds logical questions and page segments | `ExamEditorPage` owns the mutable page lists, constructs replacement elements, calls `setState`, and invokes `_save` |
| Edit a question | `ExamEditorPage._edit` opens the private `_QuestionEditorPage`, rebuilds the ordered logical question list, reflows page elements, replaces `_pages`, and saves | `ExamEditorPage`; the child editor returns field values but does not commit document state |
| Delete a question | `_manageQuestions` supplies an `onDelete` callback that filters the matching logical question group from every page, then calls `_save` | `ExamEditorPage` |
| Add/delete a page | `_addPage` and `_deleteCurrentPage` directly mutate `_pages` and persist through `_save` | `ExamEditorPage` |
| Generic element mutation | `_setElements` replaces the current page's element list and saves. Its observed call path is question creation; it is not a shared command/acceptance service | `ExamEditorPage` |
| Load/reload a document | `ExamHomePage._reload` calls `ExamDatabase.instance.all()`; `_open` passes the selected `ExamDocument` into `ExamEditorPage`. The editor initializes its local `_pages` from that document | Database supplies the loaded snapshot; editor owns subsequent in-memory mutations |
| Persist accepted editor state | `ExamEditorPage._save` builds `_document()` and calls `ExamDatabase.instance.save` directly | Editor initiates persistence; `ExamDatabase` performs SQLite replacement |
| Restore embedded project from PDF | `_restoreEmbeddedProject` reconstructs an `ExamDocument` and restores referenced asset files; the caller replaces editor page state and invokes `_save` | PDF import path in `ExamEditorPage`, followed by direct editor persistence |
| Import ordinary PDF pages | The import path creates text/background `ExamElement` records, replaces or inserts pages in `_pages`, then saves | PDF import path in `ExamEditorPage` |
| Import backup | `BackupService.importBackup` restores image/PDF/logo files, reconstructs each `ExamDocument`, and calls `ExamDatabase.instance.save` directly | Backup service writes directly to persistence; no editor mutation boundary is involved |
| Import legacy data | `LegacyImportService.pickAndImport` maps legacy question records into `ExamPage`/`ExamElement` structures and calls `ExamDatabase.instance.save` | Legacy import service writes directly to persistence |

### 3. Confirmed gaps in element-level interaction

The inspected editor UI exposes question management and page management. The following generic element capabilities were not established in the inspected production path:

- `_add(type)` is only called as `_add('question')`; it is not a functioning generic factory flow for math, matrix, geometry, chemistry, image, or arbitrary text elements.
- `_edit` always opens `_QuestionEditorPage`; it is not a type-dispatched editor for E2–E6 content.
- The `GestureDetector` wrapping rendered page elements has no element tap/edit/selection callback in the inspected build path.
- No generic element-level delete action was found. The implemented content deletion callback is specifically for logical questions; page deletion is a separate page-level operation.
- The existence of rendering branches for math, matrix, geometry, chemistry, image, and PDF-background types does not establish a complete authoring/edit/delete lifecycle for those types.
- The previously recorded finding that `ExamToolsPage` is not wired into the editor remains applicable; this entry does not repeat or reopen its engine-specific investigation.

These are bounded source findings, not a claim that no such behavior could exist outside the inspected branch or paths.

### 4. Document Core and persistence boundary

`ExamDocument`, `ExamPage`, and `ExamElement` provide data representation and `toMap`/`fromMap` serialization. The inspected model does not itself expose an acceptance/validation/commit operation for element mutations.

`ExamDatabase.save` writes the serialized document using SQLite `ConflictAlgorithm.replace`; `all` reconstructs documents from stored rows; and `delete` removes a document by ID. The inspected editor and import services call this persistence API directly.

No shared production command submission/result boundary or Command & History-mediated mutation path was established in these flows. In particular, the editor's local `setState` mutation followed by direct persistence is not evidence of a Document Core acceptance transaction. The backup and legacy import paths are additional direct persistence ingress paths rather than consumers of a common document mutation boundary.

### 5. Architectural disposition

The source findings do not change the adopted seven-engine map or justify an eighth engine. They establish the following boundary disposition:

1. **Actual implementation authority:** document/page/element mutation is currently concentrated in `ExamEditorPage` for interactive editing, while backup and legacy import services can independently construct and persist documents. Persistence itself is centralized in `ExamDatabase`, but acceptance policy is not demonstrated as centralized there.
2. **Document Core target ownership remains unchanged:** Document Core remains the intended authority for canonical accepted document state, schema/profile, revision, and commit acceptance. The current model/database combination demonstrates representation and storage, not the complete target Core boundary.
3. **Content ownership remains unchanged:** E2–E7 retain their adopted domain responsibilities. The editor's generic `ExamElement` construction/rendering and question-specific workflows do not transfer those domain responsibilities to E1 or to the editor page.
4. **E1 boundary remains unchanged:** E1 should own page workspace, interaction routing, placement, and presentation. The current editor page combines these concerns with document mutation and question reflow; this is an implementation concentration, not a reason to reclassify E1 as the owner of all element semantics.
5. **Command & History remains a shared system:** the inspected paths do not demonstrate a common command/acceptance route for editor changes and import/restore writes. The cross-ingress mutation boundary is therefore a confirmed implementation/contract gap.
6. **Backup/Restore remains orchestration:** it restores document payloads and asset bytes, but currently persists restored documents directly. It does not become a content engine or the canonical owner of element semantics.

### 6. Decisions and preserved limits

- **Decision:** retain the seven-engine and six-shared-system classification adopted in Review entry 08. No ownership-map change is warranted by these findings.
- **Decision:** record the current editor-centric mutation authority and direct import/restore persistence paths as a cross-system boundary gap requiring later contract analysis.
- **Decision:** treat generic non-question element authoring/edit/delete as not established in the inspected production flow. Do not infer a complete E3/E4/E5/E6 integration from render branches or data serialization alone.
- **Decision:** any later mutation-boundary analysis must account for all ingress paths—interactive editing, backup restore, legacy import, and PDF project/page import—rather than defining a boundary only around the editor UI.
- No APIs, command payloads, event protocols, schemas, validation rules, or transaction algorithms are defined or approved here.
- No execution order, priority ranking, delivery sequence, or implementation plan is approved.
- No production code, tests, dependencies, or runtime behavior are changed by this entry.
- The two previously recorded marks/grades issues remain preserved and untouched; this review does not inspect, modify, or create repair work for them.

**Conclusion:** the architectural ownership map remains stable, but the inspected production implementation has a centralized editor mutation path plus independent import/restore writers, without a demonstrated shared acceptance boundary. This is the next boundary-analysis subject; it is not implementation approval or an execution-order decision.

## Review entry 10 — change acceptance boundary: Document Core and Command & History

**Purpose:** test whether the current interactive editor, backup restore, legacy import, and PDF import paths converge on a common change-acceptance boundary between Document Core and Command & History. This entry records source and test evidence only. It does not define contracts, APIs, commands, event formats, or implementation order.

### 1. Inspected implementation and test evidence

Branch head before this review: `d94b431e6839da269c085fd3913d415e822cbb29`.

Production files inspected:
- `lib/models/exam_document.dart`
- `lib/data/exam_database.dart`
- `lib/features/editor/exam_editor_page.dart`
- `lib/data/backup_service.dart`
- `lib/data/legacy_import_service.dart`
- `lib/features/exams/exam_home_page.dart`

Test files inspected:
- `test/exam_database_test.dart`
- `test/exam_document_test.dart`
- `test/models/exam_document_test.dart`

The test files were read as source; no test command or CI run was executed as part of this review.

### 2. Document Core: what is actually present

The production `ExamDocument`, `ExamPage`, and `ExamElement` classes provide:
- in-memory document/page/element data structures;
- `toMap` and `fromMap` serialization/deserialization;
- schema-version and metadata fields;
- preservation of page and element data through the serialization path.

The inspected model does not provide a document mutation acceptance API, validation result, revision/optimistic-concurrency check, canonical change application operation, or commit boundary. Deserialization performs typed decoding and defaults; that is not equivalent to a domain validation/acceptance policy.

**Finding:** the current model is a document representation and serialization layer. The intended Document Core authority for canonical accepted state is not yet demonstrated by the production model API.

### 3. Command & History: what is actually present

A source-tree and production-file review did not establish a production command/history subsystem mediating document changes:
- no shared command dispatcher or command execution boundary was found in the inspected production paths;
- no shared undo/redo/history manager was found in the inspected production paths;
- editor mutations update local page state using `setState` and then invoke persistence;
- backup and legacy import construct documents and persist them without passing through an editor command path.

This is a bounded source finding for the inspected branch, not a claim about uninspected external code.

**Finding:** Command & History remains a classified shared system in the architecture map, but a production acceptance/history path is not evidenced by the current implementation.

### 4. Persistence is not the acceptance boundary

`ExamDatabase.save(document)` obtains the SQLite connection and performs one `insert` with `ConflictAlgorithm.replace`. `all()` reads rows and reconstructs documents; `delete(id)` deletes by identifier.

This provides a persistence API and SQLite row replacement. It does not:
- identify the source or semantic intent of a change;
- validate a domain mutation against a common policy;
- mediate commands or create undo/redo history;
- coordinate document acceptance across all import and editor ingress paths;
- expose a shared acceptance result to callers.

The single-row SQLite statement is a database write operation; it must not be described as a cross-path Document Core transaction. No explicit multi-document transaction is present in the inspected backup/legacy import loops.

### 5. Cross-path consistency matrix

| Ingress path | State construction / mutation | Acceptance path actually observed | Persistence path | Consistency result |
|---|---|---|---|---|
| Interactive editor | `ExamEditorPage` mutates local `_pages`, rebuilds question groups, and marks the editor dirty | No shared Document Core or Command & History acceptance boundary; editor invokes `_save` | `_save` builds `_document()` and calls `ExamDatabase.save` | Editor-local mutation and persistence are connected, but acceptance is editor-owned |
| PDF project restore | `_restoreEmbeddedProject` reconstructs a document and restores referenced assets; caller replaces editor state | No shared acceptance operation; imported document is assigned to editor state | Editor `_save` calls `ExamDatabase.save` | Reuses editor persistence, but bypasses a distinct command/acceptance boundary |
| Generic PDF page import | Importer constructs text/background elements and replaces/inserts pages in editor state | No common validation/acceptance boundary demonstrated | Editor `_save` calls `ExamDatabase.save` | Same editor persistence endpoint, but import-specific construction and acceptance remain embedded in editor |
| Backup restore | `BackupService.importBackup` decodes document payload and restores asset files | No editor or shared command acceptance path | Calls `ExamDatabase.save` once per document | Direct persistence ingress; batch is not shown as one atomic transaction |
| Legacy import | `LegacyImportService` maps old DB/preferences/XML data to new document/page/element objects | No editor or shared command acceptance path | Calls `ExamDatabase.save` once per imported document | Direct persistence ingress; batch is not shown as one atomic transaction |
| Document reload | `ExamHomePage._reload` reads stored rows and opens an editor with a reconstructed document | Read/reconstruction only; no change acceptance occurs on reload | `ExamDatabase.all` | Reload is a storage-to-model path, not a mutation acceptance path |

### 6. What existing tests prove—and do not prove

**Evidence present:**
- `test/exam_database_test.dart` exercises SQLite create/save/read, close/reopen persistence, replacement of the same document ID, and delete.
- `test/exam_document_test.dart` exercises document serialization round-trip, imported-page and element preservation, question-fragment identity, side-field preservation, and the PDF attachment payload round-trip at the PDF-library level.
- `test/models/exam_document_test.dart` exercises map serialization round-trip, legacy defaults, and preservation of imported text/page data.

**Evidence not established by those tests:**
- editor mutation followed by reload through the home-page flow;
- backup export/import round-trip through actual file and asset restoration;
- legacy import followed by reload and comparison of the reconstructed document;
- PDF embedded-project restoration followed by database save and reload as one integrated path;
- failure injection midway through a multi-document backup or legacy import;
- rollback/cleanup behavior for restored assets when a later document save or import step fails;
- common acceptance/command/history behavior across any of the ingress paths;
- undo/redo or revision conflict handling.

No test files specifically exercising `BackupService.importBackup` or `LegacyImportService.pickAndImport` were present in the inspected test-path inventory. This is a test-coverage observation, not proof that every possible integration scenario is broken.

### 7. Cross-path consistency findings

1. **Common persistence, not common acceptance:** editor saves, backup restore, and legacy import ultimately use `ExamDatabase.save`, but they do not converge on a shared Document Core acceptance operation.
2. **Different ingress ownership:** interactive changes are editor-owned; backup and legacy imports independently construct documents and write them. PDF restore is routed through editor state but its reconstruction is implemented inside the editor.
3. **No demonstrated command/history capture:** none of these paths is shown producing a common command/history record. Persistence success therefore cannot be equated with undoable or auditable accepted change.
4. **Batch atomicity is unestablished:** backup and legacy import save documents sequentially. A failure after one or more successful saves can leave a partially imported batch; no enclosing database transaction or compensating rollback is shown in these loops.
5. **Asset lifecycle is not part of a common commit:** backup/PDF restoration writes asset files before the corresponding document save. The inspected paths do not demonstrate a shared commit/rollback boundary that atomically coordinates document rows and asset files. This establishes an orchestration gap, not proof of a specific runtime leak in every failure case.
6. **Round-trip tests are narrower than workflow tests:** model and database tests validate serialization and persistence primitives, not end-to-end equivalence across all mutation ingress paths.

### 8. Architectural disposition and decisions

- **Decision:** retain Document Core as the intended canonical document-state and change-acceptance authority. Current model serialization and SQLite persistence are not sufficient evidence that this target boundary exists in production.
- **Decision:** retain Command & History as a shared system responsible for the cross-cutting command/history role. Its production mediation of editor, import, and restore mutations is currently unestablished.
- **Decision:** record a confirmed cross-path acceptance-boundary gap: all mutation ingress paths must be accounted for by the eventual shared acceptance model, even though their current write paths differ.
- **Decision:** distinguish persistence atomicity from architectural acceptance. A successful `ExamDatabase.save` proves that a row write completed; it does not prove command acceptance, history capture, cross-document batch atomicity, or asset/document atomicity.
- **Decision:** record integration-test gaps for backup restore, legacy import, PDF project restore, and cross-ingress equivalence. The inspected tests must not be cited as proof of those workflows.
- No API, command schema, event protocol, validation policy, revision scheme, transaction algorithm, or rollback design is authored or approved here.
- No implementation order, priority, or delivery sequence is approved.
- No production source, tests, dependencies, or runtime behavior are changed by this review.
- The two previously preserved marks/grades issues remain untouched and outside this investigation.

**Conclusion:** the current architecture has a shared persistence endpoint but no demonstrated shared change-acceptance boundary between Document Core and Command & History. The editor, backup restore, legacy import, and PDF import/restore paths are therefore not proven consistent at the acceptance/history layer. This is a confirmed architectural boundary gap; its contract and implementation remain deferred.

## Review entry 11 — semantic validity ownership: Document Core versus E1–E7

**Purpose:** establish where semantic content validity ends and document-wide acceptance begins. This is an ownership-boundary review based on the current production source and the adopted seven-engine map. It records responsibility allocation and implementation gaps; it does not write contracts or prescribe implementation order.

### 1. Governing distinction

Two different questions must not be collapsed into one validator:

- **Domain-semantic validity:** Is this content meaningful and acceptable according to the rules of its domain (text, mathematics, geometry, chemistry, assets, or exam/question structure)? The corresponding engine owns this decision.
- **Document-state validity and acceptance:** Can the proposed result exist as a coherent part of this document—valid document/page/element structure, identity and references, schema/profile compatibility, shared coordinate/unit constraints, and preservation of document-wide invariants? Document Core owns this decision and the canonical accepted state.

Document Core must not reinterpret mathematical expressions, balance chemical equations, decide whether a geometry construction is meaningful, or define exam-question semantics. Conversely, an engine must not unilaterally commit a document revision, bypass document-wide invariants, or decide the validity of unrelated elements and pages.

A successful domain check is necessary for content that requires it, but it is not by itself document acceptance. A structurally acceptable document envelope is likewise not proof that every element's domain payload is semantically valid.

### 2. Responsibility boundary by engine

| Area | Domain-semantic authority (target) | What remains with Document Core | Source evidence in the inspected branch |
|---|---|---|---|
| E1 — Page & Canvas | Page/canvas rules: page-local placement semantics, page geometry, spatial constraints, and transformations within the adopted coordinate frame | Document-wide page collection integrity, canonical page/element identity and references, schema/profile compatibility, and acceptance of the resulting document state | PDF import clamps extracted text bounds and scales source pages into the A4 canvas in `exam_editor_page.dart`. Page insertion/deletion and element placement are editor-owned. The model's `ExamPage` constructor/fromMap does not enforce finite positive dimensions or general element bounds. |
| E2 — Text | Text payload semantics and text-specific layout/measurement rules, including whether a text representation can be rendered under the supported text profile | Generic element envelope, identity, page membership, and document-wide consistency; Core does not own typography or text meaning | Question measurement uses `TextPainter` in the editor and rejects a question exceeding the available single-page height. No independent E2 validation/acceptance service is present in the inspected production tree; rendering and measurement are embedded in editor/widget code. |
| E3 — Mathematics & Matrix | Mathematical expression validity under the supported math syntax/rendering profile; matrix dimensional consistency and cell structure | Element identity/type envelope, page placement, schema compatibility, and acceptance of the containing document | Math tool rejects empty input, but `Math.tex` preview can show an error fallback and the editor renderer also falls back to raw text. Matrix dimension inputs are constrained to 1–8 in the tool's resize path; the persisted JSON is not independently validated by the model/Core. |
| E4 — Geometry | Shape-kind semantics, geometric primitive validity, and geometry payload coordinate consistency relative to its declared canvas | Generic element/document envelope, page membership, shared coordinate profile, and document acceptance | Geometry tool serializes canvas dimensions and shapes. It prevents finishing an empty shape list, but no domain validator is visible for finite coordinates, positive canvas dimensions, shape bounds, or allowed shape kinds. The editor renderer parses and scales the payload. |
| E5 — Chemistry | Chemical notation and equation-structure validity under the supported chemistry representation; any stronger chemical correctness rule must be explicitly part of the product's chemistry scope | Generic element/document envelope, schema/profile compatibility, and containing-document acceptance | Tool captures formulas, coefficients, and an allowed arrow choice, but no formula parser, coefficient validation, atom-balance validation, or chemistry domain validator is visible. The editor renders decoded values as ordinary text. |
| E6 — Assets | Asset type/content validation, decodability, integrity, and resolution of asset references under the asset policy | Document-level reference consistency and acceptance of the document's asset references; Core should not become a binary image/PDF codec | Backup export checks that referenced image/PDF files exist before embedding them. Backup/PDF restore writes decoded bytes to files and rewrites paths. No standalone production asset registry or shared asset-validation boundary is established. |
| E7 — Exam & Question | Exam/question semantics: logical question identity/grouping, question content structure, side labels, question ordering, and exam-specific composition rules | Canonical document state, cross-page consistency, document-wide invariants, and acceptance of the final page arrangement | The editor contains question grouping, measurement, reflow, and page-capacity checks. These rules are implemented inside `ExamEditorPage`, not in a separate E7 domain service; the same page owns mutation and persistence initiation. |

### 3. What the source currently does—and does not—establish

**Established in production source:**
- Some domain checks exist locally: non-empty math input; matrix dimensions limited to 1–8 in the tool; non-empty geometry shape list; question height and three-page capacity checks; imported PDF text bounds clamped to the target page; backup export checks existence of referenced assets.
- These checks are scattered across `ExamToolsPage`, `ExamEditorPage`, and import/export services.
- The document model primarily performs typed construction and map serialization/deserialization. It does not expose a common semantic validation or document acceptance operation.
- The database persists `ExamDocument.toMap()` and does not invoke engine-specific validation or a Document Core acceptance step.

**Not established:**
- A complete validator for any engine as a distinct production boundary.
- A common way for an engine to report domain validity independently of UI widgets.
- A Core-level acceptance step that verifies document-wide invariants after an engine has prepared a change.
- A rule that all ingress paths (interactive editing, backup restore, legacy import, PDF import/restore) must pass the same Core acceptance boundary.
- A guarantee that a document loaded from storage or an external payload has already passed the current domain rules of every engine.

Parsing/casting during `fromMap`, JSON decoding, preview rendering, and successful SQLite persistence are not equivalent to domain validation or document acceptance.

### 4. Boundary cases and authority limits

1. **Engine rejects its own invalid payload:** the owning engine determines whether its domain content is valid. The editor may present the result, but UI presentation is not the authority itself.
2. **Engine output violates shared document constraints:** Document Core may reject the proposed state even if the domain payload is valid—for example, an element with an invalid identity/reference or a placement incompatible with the document's shared coordinate/profile rules.
3. **Change affects several pages or engines:** the relevant domain owner(s) determine their respective semantic constraints; Document Core decides whether the combined resulting document state is coherent and acceptable. No single content engine may silently override another engine's domain rules.
4. **Import or restore:** the source format/importer is responsible for decoding and mapping its source data; the relevant engine semantics remain applicable to the resulting content, and Document Core remains the final document-state acceptance authority. Import provenance does not grant a bypass.
5. **Persistence:** Command & History coordinates the change lifecycle/history role, while Document Core owns canonical state acceptance. `ExamDatabase` remains storage, not a substitute for either authority.

### 5. Relationship to Command & History

This review does not reclassify Command & History as the semantic validator or document owner.

- The engine's domain decision answers whether its proposed content is semantically admissible.
- Document Core's decision answers whether the proposed resulting document state is admissible and can become canonical.
- Command & History is the shared change orchestration/history system around accepted changes; it must not invent domain semantics or replace Core's acceptance decision.
- Persistence stores the accepted state; a database write alone does not create semantic validity, canonical acceptance, or history.

The production source inspected in Review entries 09–10 still does not demonstrate this separation as an implemented pipeline. This entry therefore records the intended authority boundary, not a claim that it already exists.

### 6. Decisions and preserved limits

- **Decision:** E1–E7 own domain-specific semantic validity within their respective scopes. Domain validity must not be centralized indiscriminately inside Document Core.
- **Decision:** Document Core owns document-wide structural integrity, shared invariants, canonical state, and final acceptance of the complete proposed document state. It does not own the internal meaning of E1–E7 payloads.
- **Decision:** where a change spans multiple engines/pages, each affected domain retains its semantic authority, while Core alone determines whether the combined document state is acceptable.
- **Decision:** import, restore, and reload do not receive a validation/acceptance exemption based on their source. They must be included in the future common boundary analysis.
- **Decision:** Command & History remains orchestration/history, not the owner of domain semantics or the final canonical document state.
- **Decision:** record the implementation gap: current local checks are scattered and partial; no common engine-validation-to-Core-acceptance path is established in production.
- No API, validation schema, error model, command payload, event protocol, transaction algorithm, or contract is authored or approved here.
- No execution order, priority ranking, or implementation sequence is approved.
- No production code, tests, dependencies, or runtime behavior are changed by this review.
- The two previously preserved marks/grades issues remain untouched and outside this investigation.

**Conclusion:** semantic authority belongs to the relevant engine; document-wide integrity and final state acceptance belong to Document Core; Command & History coordinates the accepted change/history lifecycle; persistence stores the result. This separation is the adopted responsibility boundary. The inspected implementation does not yet realize it as a common pipeline, and that gap remains open for later contract analysis.

## Review entry 12 — cross-engine changes, shared decisions, and authority conflicts

**Purpose:** test the E1–E7 / Document Core ownership boundary against changes that span multiple content domains, pages, or shared systems. This review identifies decision ownership and conflict-prevention principles from production-source paths. It does not define APIs, contracts, or an implementation sequence.

### 1. Governing rule for a cross-engine change

A change may involve multiple engines without creating multiple owners of the resulting document state.

- Each affected engine retains exclusive semantic authority over its own domain. It can validate or reject the part of the proposed change that belongs to its domain.
- A change coordinator (the intended Command & History role) coordinates the lifecycle and gathers the affected domain decisions; it does not replace them or make semantic decisions itself.
- Document Core evaluates the complete proposed document state against shared structural, identity, reference, page, schema/profile, and cross-document invariants. It alone decides whether that resulting state becomes canonical.
- Persistence stores the accepted result; it is not an additional acceptance authority.
- Importers, renderers, PDF tooling, and UI widgets may decode, transform, measure, or present data, but those activities do not confer ownership of the underlying domain or permission to commit document state.

The unit of acceptance is the complete resulting document state for the change, not each intermediate mutation in isolation. Domain validation remains partitioned by ownership; final document acceptance remains singular.

### 2. Source-grounded cross-boundary scenarios

#### A. Question reflow across pages — E7 + E2 + E1

In `ExamEditorPage._edit()`, the editor reconstructs logical question groups, measures question height, repaginates the questions across existing/new pages, checks the three-page limit, and replaces the editor's page list before saving.

Ownership split:
- E7 owns question semantics: logical grouping, question identity, reading order, and exam-specific composition.
- E2 owns text measurement/layout semantics used to determine the rendered content's spatial requirement.
- E1 owns page-local placement and page/canvas constraints.
- Document Core owns the integrity of the complete multi-page result, including coherent page membership, element identities/references, and shared page/document constraints.

No one of E7, E2, or E1 may unilaterally accept the whole document. A valid question that cannot fit the document's page constraints is still not an acceptable resulting document state. Conversely, Core must not rewrite the question's semantic content to make it fit.

**Current implementation gap:** these responsibilities are implemented together in the editor flow; there is no demonstrated independent engine validation followed by a Core acceptance of the complete reflow result.

#### B. Geometry content placed on a page — E4 + E1

The geometry tool stores a local canvas size and shape rectangles. The editor later reconstructs the shapes and scales their local coordinate space to the element's rendered box.

Ownership split:
- E4 owns shape meaning, allowed primitive semantics, and validity within the geometry-local coordinate frame.
- E1 owns the containing element's page position, dimensions, and relationship to the page coordinate frame.
- The shared Coordinate/Unit Contract constrains the relationship between coordinate frames; Document Core checks the resulting document-level consistency.

E4 must not take ownership of the page coordinate system. E1 must not interpret or redefine the internal meaning of geometry primitives. Core must not become a geometry parser.

**Current implementation gap:** the tool and renderer exchange JSON and dimensions, but a complete geometry-domain validator and a common cross-frame acceptance check are not demonstrated.

#### C. PDF import — PDF & Print + E1 + E2 + E6, then Core

The inspected import path extracts text lines, scales their bounds into the target page dimensions, renders the original page, masks extracted text, stores the resulting page image, and creates a page containing background and text elements.

Ownership split:
- PDF & Print owns PDF decoding, extraction/rendering mechanics, and source-format interpretation.
- E2 owns semantic validity of the resulting text content.
- E1 owns page construction and placement in the document's page frame.
- E6 owns the stored image/background asset and its integrity/reference lifecycle.
- Document Core owns acceptance of the complete set of resulting pages/elements and their references.

The importer coordinates transformation but does not become the semantic owner of extracted text, page geometry, or binary assets. Successful PDF rendering alone does not prove that the generated document state is valid.

**Current implementation gap:** the import path creates and installs pages directly in the editor and saves them; a shared engine-validation/Core-acceptance pipeline is not demonstrated.

#### D. Backup restore and embedded-project restore — multiple engines + E6 + Core

Backup restore rewrites image/PDF-background paths and the logo path, reconstructs an `ExamDocument`, and saves it. Embedded PDF-project restore similarly reconstructs asset files, rewrites document references, and returns a reconstructed document to the editor.

Ownership split:
- E6 validates asset payloads and the integrity of the restored asset objects.
- The relevant content engine retains semantic authority over each restored element type.
- Document Core checks that every document reference resolves under the asset/reference policy and that the complete restored state satisfies document-wide invariants.
- The importer/restore service owns decoding and source-to-target mapping, not final acceptance.

A syntactically decodable backup is not necessarily a semantically valid document. A successfully written asset file is not necessarily a valid or correctly referenced asset.

**Current implementation gap:** restore paths reconstruct and persist documents directly; they do not demonstrate a common final acceptance gate across all affected domains.

#### E. Legacy import — importer + E7/E2 + Core

The legacy importer maps legacy question records into current question elements and pages, estimates text height, paginates, and saves the resulting document.

Ownership split:
- The legacy importer owns source decoding and migration mapping.
- E7 owns question semantics and grouping/order rules.
- E2 owns text-related content/layout semantics.
- E1 owns the resulting page placement.
- Document Core owns acceptance of the complete migrated document state.

The source format's historical conventions must not become a bypass around current domain or document invariants. Migration may require an explicit compatibility policy, but that policy does not transfer final acceptance authority to the importer.

**Current implementation gap:** migration builds and saves documents directly, without a demonstrated shared engine/Core acceptance path.

### 3. Cross-engine data dependencies do not transfer ownership

A consumer engine may need information produced or owned by another engine. That dependency does not grant it authority to mutate or reinterpret the provider's domain.

The ownership boundary is:

- The provider remains authoritative for the meaning and validity of its domain data.
- A dependent engine may consume only the information needed for its own operation, under the shared data/coordinate rules.
- A consumer may report that a dependency prevents its own operation, but it may not silently repair or redefine the provider's content.
- If a change requires coordinated updates in several domains, each affected engine validates its own proposed part; Document Core evaluates the combined state.

Examples include E2 text measurement consumed by E7 question pagination, E4 geometry-local coordinates embedded in an E1 page element, and E6 asset references embedded in elements owned by other engines.

No generic peer-engine write authority is established by these dependencies.

### 4. Preventing conflicting decisions

The following ownership principles prevent overlapping authorities:

1. **One semantic owner per domain datum:** a datum is validated by its owning engine, not independently redefined by every consumer.
2. **No peer-engine commit:** an engine may prepare and validate its domain contribution, but it cannot commit the document or overwrite another engine's domain state.
3. **One final document decision:** Document Core evaluates the combined candidate state once the relevant domain decisions are available.
4. **No semantic duplication in Core:** Core checks shared structure and invariants; it does not reproduce domain-specific parsers or rules.
5. **No importer exemption:** import, migration, backup restore, and embedded-project restore are change sources, not alternate acceptance authorities.
6. **No persistence-as-validation:** database success, JSON decoding, file existence, and successful rendering are not substitutes for domain validation or Core acceptance.
7. **Reject the combined change coherently:** if one required domain decision or a shared Core invariant fails, the proposed combined state is not accepted as a partial canonical update. The existing accepted state remains authoritative.
8. **Preserve provenance and compatibility distinctions:** source-format mapping and legacy compatibility may be recorded as migration concerns, but must not silently weaken current invariants.

These are ownership and consistency rules only. They do not prescribe a transaction algorithm, rollback mechanism, command payload, or error protocol.

### 5. Current implementation versus target boundary

The production source shows cross-domain work concentrated in `ExamEditorPage` and direct reconstruction/persistence in import and restore services. The document model serializes the combined state, while `ExamDatabase.save()` persists it. The inspected paths do not establish:
- independent domain-validation results from multiple engines for one change;
- a shared coordinator collecting those results;
- one Core decision over the complete candidate document;
- atomic rejection of a multi-page or multi-domain candidate;
- a common acceptance path shared by editor, PDF import, backup restore, embedded-project restore, and legacy migration.

Accordingly, the target authority boundary is conceptually consistent, but its cross-engine orchestration and final acceptance pipeline are not implemented as a demonstrated shared production boundary.

### 6. Decisions and preserved limits

- **Decision:** a cross-engine change remains one logical document change even when several engines participate.
- **Decision:** each affected engine owns semantic validation only for its own domain contribution; no engine gains authority over peer-engine semantics through dependency or orchestration.
- **Decision:** Document Core is the sole final authority for accepting the combined resulting document state and its shared invariants.
- **Decision:** Command & History coordinates the change lifecycle/history around that single acceptance decision; it does not arbitrate domain semantics or independently accept document state.
- **Decision:** PDF import, backup/embedded-project restore, and legacy migration are not privileged paths and remain subject to the same domain ownership and Core acceptance boundary.
- **Decision:** record the implementation gap: current cross-engine changes are assembled and persisted through editor/import service code without a demonstrated common multi-engine validation and Core acceptance path.
- No API, command schema, event protocol, validator interface, dependency graph format, transaction algorithm, rollback design, or contract is authored or approved here.
- No execution order, priority ranking, or implementation sequence is approved.
- No production code, tests, dependencies, or runtime behavior are changed by this review.
- The two previously preserved marks/grades issues remain untouched and outside this investigation.

**Conclusion:** cross-engine participation does not dilute domain ownership or create competing document authorities. Each engine validates its own domain; the change coordinator orchestrates; Document Core alone accepts the combined document state; persistence stores the accepted result. The source demonstrates several real cross-engine workflows but not this shared acceptance pipeline.



## Review entry 13 — Phase 2 investigation direction and architecture-map closure scope

**Purpose:** preserve the latest project-level decisions and reset the immediate investigation path around the original Phase 2 objective: produce a correct, complete, internally consistent architecture map. This entry does not reopen settled E1–E7 findings and does not approve implementation.

### 1. Governing objective

The primary objective of this investigation remains the design and validation of a correct Phase 2 architecture map. The map must establish:
- the required engines and shared systems, and their correct architectural placement;
- ownership boundaries for responsibilities and data;
- cross-engine relationships, dependencies, and authority limits;
- missing, duplicated, misplaced, or ownerless responsibilities;
- whether the resulting architecture is coherent enough to serve as the basis for later implementation planning.

The objective is the architecture map itself—not the production of a large contract inventory.

### 2. Immediate next step: Architecture Map Closure Review

The next investigation step is **Phase 2 — Architecture Map Closure Review**. It must assess the existing map against five questions:

1. Is the classification of E1–E7 and the shared systems complete?
2. Does every architectural responsibility have one clear owner, without conflicting or duplicated authority?
3. Are the relationships and dependencies between engines and shared systems clear and directionally consistent?
4. Are any required responsibilities missing, or any shared systems incorrectly placed or unnecessary?
5. Is the map sufficiently coherent and stable to be translated into implementation planning without reopening its foundational architectural decisions?

This is a review of the architecture map against the evidence already recorded in this investigation. Previously settled findings should not be reopened without new source evidence or a demonstrated contradiction.

### 3. Explicit sequencing boundary

The following sequence is retained:

1. Complete and validate the architecture map.
2. Record and resolve any remaining map-level classification, ownership, or dependency gaps.
3. Only after the map is accepted, derive the necessary detailed contracts and implementation plan.

A proposed contract inventory is not itself an approved architecture map and must not drive the current investigation. The earlier proposed list of contracts and its dependency discussion remain exploratory material only; they are not approved deliverables, component decisions, or an implementation sequence.

### 4. Scope restrictions during closure review

Until the architecture map is accepted:
- do not draft or approve APIs, schemas, command payloads, event protocols, or detailed contract specifications;
- do not begin production implementation or select an execution order;
- do not add an engine beyond E1–E7;
- do not introduce a shared component merely because it could solve an implementation problem; first establish its architectural necessity, responsibility, and correct placement;
- do not treat unresolved implementation mechanisms as proof that a new standalone system is required;
- do not modify production code, tests, or dependencies as part of this architecture-map review.

### 5. Preserved decisions and exclusions

All previously recorded E1–E7 responsibility boundaries, Document Core authority, Command & History orchestration role, Persistence role, PDF & Print classification, and cross-engine ownership principles remain in force unless new evidence demonstrates a contradiction.

The two previously preserved marks/grades issues remain recorded and explicitly outside this investigation step. They must not be reopened or repaired independently during the architecture-map closure review.

### 6. Status

This entry records the agreed direction and scope for the next review. It does **not** declare the architecture map closed, does not claim that all five closure questions have been passed, and does not approve contracts, APIs, implementation, or execution order.

**Conclusion:** return the work to its governing objective: validate and complete the Phase 2 architecture map first. Detailed contracts and implementation planning follow only after that map is accepted.


## Review entry 14 — Phase 2 Architecture Map Closure Review

**Purpose:** assess the completeness and internal consistency of the E1–E7 architecture map and its shared responsibilities against the five agreed closure questions. This is an architecture-classification review, not contract design or implementation approval. It relies on the findings already recorded in this investigation; it does not reopen settled engine research without new contradictory evidence.

### 1. Review method and classification rule

The review distinguishes five architectural kinds that must not be conflated:

1. **Content/workspace engines:** own a coherent product domain or editing workspace responsibility.
2. **Shared systems:** provide cross-engine or document-wide capabilities with an identifiable responsibility owner.
3. **Cross-cutting agreements:** define common rules used by multiple owners; they are not automatically runtime systems.
4. **Workflows/pipelines:** coordinate a sequence across owners but do not thereby acquire the domain data or semantic authority.
5. **Infrastructure and derived data:** provide storage/runtime capabilities or represent reproducible outputs; neither is an additional content engine.

### 2. Question 1 — Is the classification of engines and shared systems complete?

**Finding: the seven-engine content/workspace classification is complete; the shared-system inventory is substantially complete but requires clearer classification of several entries.**

The seven engines remain:

| Engine | Architectural identity and ownership |
|---|---|
| E1 — Page & Canvas | Page workspace, page-space placement, viewport, selection, interaction routing, and page-scene presentation |
| E2 — Text | Text content semantics, editing, shaping, and text layout/measurement |
| E3 — Mathematics & Matrix | Mathematical expressions and matrix content semantics, editing, and rendering |
| E4 — Geometry | Geometry content semantics, local geometry, editing, and rendering |
| E5 — Chemistry | Chemical notation/content semantics, editing, and rendering |
| E6 — Assets | Asset identity, payload integrity, resolution, references/lifecycle operations, and asset portability concerns |
| E7 — Exam & Question | Exam/question semantics, logical question identity/grouping/order, marks, and exam composition |

No evidence in this investigation justifies an eighth content engine.

The shared and cross-cutting entries should be classified as follows:

| Entry | Correct architectural classification | Disposition |
|---|---|---|
| Document Core | Shared document authority/system | Retain. Owns document-wide structure, shared invariants, canonical state, and final acceptance of the complete candidate document |
| Command & History | Shared change-lifecycle and history system | Retain. Coordinates changes/history around domain validation and Core acceptance; does not own domain semantics or final acceptance |
| Persistence | Infrastructure capability/system | Retain. Stores accepted state; storage success is not validation or acceptance |
| PDF & Print | Shared document I/O, rendering, and output subsystem | Retain. Owns PDF decoding/import/export/print mechanics, not the semantics of imported content |
| Backup/Restore | Cross-system portability workflow/capability | Retain as a shared workflow, but do not automatically model it as a peer content engine or independent semantic authority |
| Page Flow | Cross-engine document-layout workflow/capability, primarily governed by E7 question semantics and constrained by E1 page rules and E2 measurement | Retain the responsibility; classify it as a coordinated capability, not a new engine. Its precise architectural placement must be explicit in the map |
| Coordinate/Unit Contract | Cross-cutting technical agreement | Retain the agreement; do not count it as a runtime system or owner of page/geometry/content data |
| Transaction coordination | Cross-cutting change-consistency responsibility | Required responsibility, but not evidence for a separate engine or standalone system. Its placement must be resolved as described in Question 4 |

This classification avoids treating every shared concern as a separate subsystem while preserving the responsibilities that must exist in the architecture.

### 3. Question 2 — Does every responsibility have one architectural owner?

**Finding: domain and document authority ownership is coherent; two cross-cutting responsibility boundaries need explicit map-level placement before full closure.**

The following ownership rules are internally consistent:

- Each E1–E7 engine owns the meaning and domain validity of its own data.
- Document Core owns document-wide structure, shared invariants, canonical state, and the sole final acceptance decision for the complete resulting document.
- Command & History owns coordination of the change/history lifecycle, but does not make domain decisions or replace Core acceptance.
- E6 owns asset-domain identity, payload integrity, and asset lifecycle concerns; other engines may own references embedded in their domain data without taking ownership of the asset itself.
- Persistence owns storage operations, not document correctness.
- PDF & Print owns source/output format mechanics, not the semantics of the resulting content.
- Import and restore workflows transform source material into candidate document data; they do not gain acceptance authority.

Two qualifications remain:

**A. Page Flow ownership:** question pagination and logical question continuity belong to E7; text measurement belongs to E2; page-space constraints and placement belong to E1; final document coherence belongs to Document Core. Page Flow must remain a coordinated workflow across these owners, not a competing owner of question semantics or page geometry.

**B. Transaction consistency ownership:** Command & History can own logical change orchestration, E6 owns asset operations, and Persistence owns storage. However, the architecture map must explicitly recognize the cross-resource consistency responsibility spanning document state and asset resources. The current evidence does not justify assigning this entire responsibility to E6, Persistence, or Document Core alone. This is a map-level ownership clarification, not a request to create a Transaction Coordinator component or design a transaction algorithm.

### 4. Question 3 — Are relationships and dependencies clear and directionally consistent?

**Finding: the principal dependency directions are clear and consistent, subject to preserving the distinction between consuming information and owning it.**

The map's governing relationships are:

- E1 provides page-space and workspace constraints to content placement; content engines do not redefine the page coordinate system.
- E2 provides text layout/measurement information to workflows such as E7 pagination; E7 does not take ownership of text shaping or measurement.
- E3, E4, and E5 retain separate content-domain ownership. Their content may be hosted/placed by E1 and included in questions by E7 without transferring semantic ownership.
- E6 provides asset identity, resolution, and lifecycle capabilities to elements and workflows that reference assets; a referencing engine does not own the binary asset.
- The Coordinate/Unit Contract constrains conversions and relationships between coordinate frames; it does not own either frame's domain data.
- Page Flow coordinates E7 question semantics, E2 measurement, and E1 page constraints; Document Core accepts the complete resulting document state.
- PDF & Print and Backup/Restore interact with the relevant engines and E6 to construct or emit document representations; neither bypasses engine ownership or Core acceptance.
- Command & History coordinates the change lifecycle; Document Core makes the final document-state decision; Persistence stores the accepted result.

The direction rule is therefore: **domain owner → required domain information/validation → shared change coordination → Document Core acceptance → Persistence**, with E6 and external I/O workflows participating where assets or import/export resources are involved. This is a conceptual authority/dependency direction, not an API call graph or prescribed implementation pipeline.

A consumer dependency never grants peer-engine write authority. No engine, importer, renderer, or persistence service may independently accept the complete document.

### 5. Question 4 — Are responsibilities missing or shared systems misplaced?

**Finding: no missing content engine is demonstrated. The main risk is classification/ownership ambiguity in cross-cutting capabilities, not a missing content domain.**

The following map-level dispositions are required:

1. **Page Flow:** retain as a named cross-engine capability/workflow. Do not promote it to E8 or treat it as a separate content engine. Its semantic ownership remains partitioned across E7, E2, E1, with Document Core acceptance.
2. **Coordinate/Unit Contract:** classify as a normative cross-cutting agreement, not a service or data owner. E1 owns page-space; E4 owns geometry-local space; the agreement governs their relationship.
3. **Backup/Restore:** classify as a shared portability workflow that coordinates Document Core, E6, relevant engines, and Persistence. It is not an alternate document authority.
4. **Transaction consistency:** retain it as a necessary cross-cutting responsibility in the map. Do not create a standalone Transaction Coordinator merely to give the concern a name. The map must distinguish logical change orchestration (Command & History), asset lifecycle operations (E6), storage (Persistence), and the end-to-end consistency obligation across them. The exact mechanism is deferred.
5. **Derived data:** keep measurements, layout results, previews, and exported page images classified as derived outputs with their relevant producers/dependencies, not as competing canonical content or new engines.
6. **PDF & Print:** keep as a shared I/O/output subsystem, separate from E1 page workspace and from content semantics.
7. **Document Core:** keep as the sole document-wide acceptance authority; do not expand it into a generic owner of every domain validator, renderer, asset codec, or transaction mechanism.

No additional standalone shared system is approved by this closure review. If later contract work exposes a genuinely independent responsibility that cannot be placed within these owners, it must be justified with new evidence rather than added pre-emptively.

### 6. Question 5 — Can the map become an implementation plan without reopening foundational decisions?

**Finding: the engine boundaries and principal authority model are stable enough to serve as the architectural baseline. The map is not yet fully closed until the two cross-cutting placements below are explicitly accepted.**

The stable baseline includes:
- seven engines only, E1–E7;
- one semantic owner per content domain;
- Document Core as the sole final document acceptance authority;
- Command & History as change/history orchestration;
- Persistence as storage only;
- E6 as asset-domain owner;
- PDF & Print as shared I/O/output;
- Page Flow as a coordinated capability rather than an additional engine;
- Coordinate/Unit Contract as a cross-cutting agreement rather than a runtime system;
- import, restore, and export as workflows that do not bypass domain ownership or Core acceptance.

The remaining map-level closure items are:

- **Closure item A — Page Flow placement:** explicitly adopt its classification as a cross-engine workflow/capability with E7/E2/E1 domain ownership and Core final acceptance.
- **Closure item B — transaction consistency placement:** explicitly adopt the responsibility split between Command & History, E6, Persistence, and the end-to-end consistency obligation, without creating a standalone component or prescribing its mechanism.

These are classification and ownership clarifications. They do not require API design, schema work, transaction algorithm design, or implementation.

### 7. Overall closure verdict

**Status: conditionally coherent; architecture map not yet declared closed.**

The review finds no evidence for an eighth engine and no fundamental contradiction in the seven-engine domain map or the Document Core authority model. The principal shared systems are correctly identified when workflows, infrastructure, and cross-cutting agreements are distinguished from runtime systems.

However, the map should not yet be declared fully closed until Closure items A and B are explicitly accepted. Once those two placements are recorded, the five closure questions can be marked complete without reopening the established E1–E7 findings.

### 8. Preserved scope restrictions

- No APIs, schemas, command payloads, event protocols, or detailed contracts are authored or approved by this review.
- No production implementation, tests, dependencies, or execution order are approved.
- No eighth engine or new standalone shared system is introduced.
- The two previously preserved marks/grades issues remain untouched and outside this review.
- This entry records an architecture-map review and its remaining closure decisions; it does not claim implementation readiness or runtime validation.

**Conclusion:** the seven-engine architecture and the principal shared authority model are internally consistent. Final map closure depends only on explicitly fixing Page Flow as a cross-engine workflow and transaction consistency as a cross-cutting responsibility with split ownership—not on adding engines or designing new implementation mechanisms.


## Review entry 15 — Closure decisions: Page Flow and Transaction Consistency

**Purpose:** resolve the two outstanding architecture-map closure items from Review entry 14, then re-test the five closure questions. This entry fixes architectural classification and responsibility ownership only. It does not define APIs, schemas, transaction algorithms, implementation components, or execution order.

### 1. Closure decision A — Page Flow

**Decision: Page Flow is a cross-engine document-layout capability/workflow, not an independent content engine or standalone semantic authority.**

Its responsibility is coordination of pagination and layout across the existing domain owners:

- **E7 — Exam & Question** owns logical question identity, grouping, order, question continuity, and the semantic rules governing how questions may flow.
- **E2 — Text** owns text shaping, measurement, and text-layout results consumed by pagination.
- **E1 — Page & Canvas** owns page-space definitions, page boundaries, page constraints, and placement in page coordinates.
- **Document Core** owns document-wide invariants and the sole final acceptance decision for the resulting combined document state.

Page Flow coordinates these contributions; it does not take ownership of question semantics from E7, text measurement from E2, or page geometry and placement from E1. A dependency on another engine's output does not transfer ownership or grant write authority.

No eighth engine, separate Page Flow semantic model, or new standalone runtime system is justified by the evidence in this investigation.

### 2. Closure decision B — Transaction Consistency

**Decision: Transaction Consistency is a cross-cutting end-to-end responsibility. Command & History owns coordination of the logical change/consistency lifecycle; the participating systems retain ownership of their respective domains and operations.**

The responsibility is divided as follows:

- **Command & History — coordination owner:** coordinates the logical change lifecycle and its history boundary across participating document and resource operations. It is the architectural owner of orchestration for consistency, but it does not become the sole owner of storage, asset semantics, or document acceptance.
- **E6 — asset-domain owner:** owns asset identity, payload integrity, asset lifecycle operations, and the correctness of asset-domain changes.
- **Persistence — storage owner:** owns storage operations and their storage-level guarantees. Successful storage alone does not establish document validity or end-to-end consistency.
- **Document Core — document acceptance authority:** enforces document-wide structure and shared invariants, including the validity/coherence of the accepted document state and its references. It does not become the owner of storage or asset operations, nor does acceptance alone prescribe an atomic transaction mechanism.

The end-to-end obligation spans the coordinated change, document state, and associated asset resources. Command & History coordinates that lifecycle while E6, Persistence, and Document Core remain authoritative within their stated boundaries. No one of these components is assigned all transaction-consistency mechanisms or responsibilities.

This is a clear coordination ownership decision, not approval of a standalone Transaction Coordinator. Atomicity strategy, rollback, crash recovery, commit protocol, and cross-store transaction mechanics remain deferred to later contract/design work after architecture-map closure.

### 3. Re-test of the five architecture-map closure questions

**Question 1 — Is the classification of E1–E7 and shared systems complete?**

**Result: PASS.** The seven-engine classification remains complete. Page Flow is now explicitly classified as a cross-engine capability/workflow. Transaction Consistency is explicitly classified as a cross-cutting responsibility with a coordination owner and participating domain/infrastructure owners. Neither requires an eighth engine or a new standalone shared system.

**Question 2 — Does every architectural responsibility have one clear owner, without conflicting or duplicated authority?**

**Result: PASS, with explicitly partitioned ownership for cross-cutting responsibilities.** Each content domain retains one semantic owner. Page Flow has no competing semantic owner: its constituent responsibilities remain with E7, E2, and E1, while Document Core owns final acceptance. Transaction Consistency has one coordination owner in Command & History; E6, Persistence, and Document Core retain their respective asset, storage, and document-acceptance authority. Coordination ownership is not confused with ownership of those underlying domains.

**Question 3 — Are relationships and dependencies between engines and shared systems clear and directionally consistent?**

**Result: PASS.** Page Flow consumes question semantics from E7, measurement/layout information from E2, and page constraints from E1; the resulting combined state is subject to Document Core acceptance. Transaction coordination spans Command & History, E6, Persistence, and Document Core without transferring domain ownership. Consumption and orchestration do not grant peer write authority or independent acceptance authority.

**Question 4 — Are required responsibilities missing, or are shared systems misplaced or unnecessary?**

**Result: PASS.** The review identifies no missing content engine and no justification for a new standalone component. Page Flow is correctly retained as a workflow/capability. Transaction Consistency is retained as a cross-cutting obligation with explicit coordination ownership. Coordinate/Unit Contract remains a cross-cutting agreement; Backup/Restore remains a portability workflow; PDF & Print remains shared I/O/output; Persistence remains infrastructure; derived data remains non-canonical. No additional standalone system is approved.

**Question 5 — Is the map sufficiently coherent and stable to become the basis for later implementation planning without reopening foundational decisions?**

**Result: PASS at the architecture-map level.** The two outstanding classification/ownership items from Review entry 14 are resolved. The seven-engine boundaries, shared-system placements, authority model, and cross-engine responsibility splits are coherent enough to serve as the baseline for a later, separately authorized planning phase. This does not mean that detailed contracts, transaction mechanisms, runtime behavior, or implementation readiness have been validated.

### 4. Final architecture-map closure verdict

**Status: CLOSED — architecture map accepted as the Phase 2 architectural baseline.**

The five closure questions pass after the explicit decisions above. No eighth engine, competing document authority, or new standalone transaction/page-flow system is required by the recorded evidence.

Closure means the architecture map's engine classification, shared-system placement, responsibility ownership, and principal dependency/authority relationships are sufficiently settled. It does not approve APIs, schemas, detailed contracts, transaction algorithms, production implementation, tests, dependencies, or execution order.

### 5. Scope preservation

- No APIs, schemas, command payloads, event protocols, or detailed contracts are authored or approved.
- No production code, tests, dependencies, or runtime behavior are changed.
- No implementation sequence or execution priority is approved.
- The two previously preserved marks/grades issues remain untouched and outside this review.
- Previously settled E1–E7 investigations are not reopened.

**Conclusion:** Page Flow is a coordinated cross-engine capability with semantic ownership retained by E7, E2, and E1. Transaction Consistency is a cross-cutting responsibility coordinated by Command & History, with E6, Persistence, and Document Core retaining their respective authorities. With these placements fixed, all five architecture-map closure questions pass and the Phase 2 architecture map is closed.
