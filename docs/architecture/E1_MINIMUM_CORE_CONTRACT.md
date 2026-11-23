# E1 — Minimum Page & Canvas Core Contract

**Status:** Initial implementation on `feature/e1-minimum-core`; acceptance is pending automated CI and Android device verification.  
**Approved scope:** Minimum E1 foundation required before the first E2 text-engine integration.  
**Baseline protection:** `BASELINE 01` (`f9262d223f78e7f15d7898201ce00cb87fce2b2`) remains unchanged.

## 1. Purpose and boundary

This contract establishes the minimum reliable page workspace needed for E2 to insert and edit text elements without depending on screen-space behavior.

E1 owns:
- page-local coordinate interpretation;
- page-to-viewport and viewport-to-page transforms;
- transient viewport camera state (zoom and pan);
- page-space hit testing;
- single-element selection, movement and resize interaction;
- a stable geometry adapter and preview/commit boundary for other engines.

E1 does not own:
- the canonical document schema or persistence;
- text content, text shaping, cursor/IME, paragraph direction or text measurement;
- question semantics, pagination, PDF generation, or Undo/Redo policy;
- geometry-engine mathematical semantics.

The existing `ExamDocument`, `ExamPage` and `ExamElement` model remains canonical. This initial E1 implementation must not change schema-v1 serialization or rewrite legacy coordinates.

## 2. Canonical page coordinate contract

- Unit: existing logical A4 page units, mapped to PDF points by the existing document/export convention.
- Existing A4 page dimensions: 595 × 842 units. Do not silently replace the stored 595 × 842 values with a different precision or schema.
- Origin: top-left corner of each page.
- Positive X: right.
- Positive Y: down.
- Every page has an independent local coordinate frame.
- RTL affects text layout only; it never mirrors page geometry or the X/Y axes.
- Persisted element `x`, `y`, `width`, and `height` remain page-local values.

Screen pixels, physical device pixels, device-pixel ratio, viewport offsets, scroll offsets, zoom scale, camera translation and gesture deltas are never persisted as document geometry.

## 3. Viewport transformation

Let:
- (p) be a page-local point;
- (s) be the positive camera scale;
- (t) be the viewport translation;
- (v) be a local viewport point.

Forward mapping:

`v = p × s + t`

Inverse mapping:

`p = (v − t) ÷ s`

The inverse mapping is mandatory for hit testing, pointer placement, movement and resize. The viewport transform must round-trip within floating-point tolerance.

Camera scale and translation are transient UI state. Changing either must not mutate any `ExamPage` or `ExamElement` value.

### Focal-point zoom invariant

For a focal point (f), the page point beneath that focal point before zoom must remain beneath it after zoom, unless an explicit page-bound clamp is reached. Pinch focal movement is applied as viewport movement; scale changes are applied around the current focal point.

The initial implementation bounds scale to the controller's configured range (default 0.35–4.0) and keeps a visible strip of the finite page reachable while panning.

## 4. Minimum interaction behavior

- Tap an element: select it.
- Tap empty page: clear selection.
- Drag an unlocked element: preview movement in page units.
- Drag the selected element's bottom-right handle: preview width/height changes while preserving its top-left anchor.
- Movement and resize are constrained to page bounds.
- Minimum element width and height in this initial interaction layer: 24 page units.
- Empty-page one-finger drag: pan.
- Two-finger gesture: pinch zoom and focal pan.
- A gesture interrupted by a second pointer cancels any uncommitted element preview before camera manipulation takes ownership.
- Preview changes are transient. The host commits one canonical element mutation at gesture end; E1 never writes storage.

This is intentionally a minimum single-selection implementation. Multi-selection, marquee, rotate, snapping/alignment, full gesture arbitration, Undo/Redo, performance profiling and broader accessibility acceptance remain later E1 work.

## 5. Stable E2 integration surface

E2 and other engines integrate through `PageCanvas`, the host-owned `CanvasViewportController`, and `CanvasElementGeometry`:

- The host owns and supplies a `CanvasViewportController`; it can subscribe to camera changes and use `toPage` / `toViewport` for transform-aware editor overlays.\n- The host supplies the finite `pageSize`.
- The host supplies element IDs and page-space rectangles through `CanvasElementGeometry`.
- The host renders the actual page scene as the `PageCanvas.child`, in page-local units.
- `interactionMode: CanvasInteractionMode.textEditing` temporarily delegates pointer input to E2 while its editing surface owns focus.\n- `onSelectionChanged` reports stable element identity.
- `onTransformPreview` reports transient page-space geometry only.
- `onTransformCommit` reports the final page-space rectangle once, after the gesture completes.
- The host maps the final rectangle to its canonical typed model and persistence/command boundary.

E2 must:
- create and update text elements in canonical page units;
- position its editing overlay using the same page-to-viewport transform;
- keep caret, text selection, IME and text-internal gestures under E2 ownership;
- switch the canvas interaction mode to `textEditing` while the text editor owns pointer input;
- never store screen-space coordinates or camera state in text content.

E1 must not inspect or mutate text internals.

## 6. Implementation files

- `lib/features/editor/canvas/page_coordinate_system.dart`
- `lib/features/editor/canvas/canvas_viewport_controller.dart`
- `lib/features/editor/canvas/page_canvas.dart`\n- `lib/features/editor/canvas/canvas_viewport_controller.dart`
- `lib/features/editor/exam_editor_page.dart` — host adapter and current editor integration.

## 7. Minimum automated test evidence

Authored tests:
- `test/page_coordinate_system_test.dart`
- `test/canvas_viewport_controller_test.dart`
- `test/page_canvas_test.dart`

They cover coordinate round-trip, inverse conversion, rectangle mapping, focal-point zoom, camera-only pan, scale bounds, selection, movement, resize anchoring, page-space constraints and pinch behavior.

**Important:** authored test files are not passing evidence. CI execution must be recorded against the exact implementation commit. Physical Android gesture/hit-test behavior remains a separate acceptance gate.

## 8. Explicit exit gate before E2 integration

The minimum E1 core may be used by E2 only after:
1. coordinate and viewport unit tests pass;
2. widget tests for select/move/resize/pinch pass;
3. the Android build and analyzer pass on the implementation branch;
4. a physical Android check confirms pinch focal stability, one-finger pan, element movement and resize;
5. zoom/pan leave canonical document coordinates unchanged;
6. E2 can insert and edit a text element through the stable host/document adapter.

Passing this gate does not close E1. The remaining E1 feature and test matrix stays open and is resumed after E2 integration as directed by the project owner.
