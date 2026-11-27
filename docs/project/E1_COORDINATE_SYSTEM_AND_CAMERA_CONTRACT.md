# E1 Coordinate System and Camera Contract

**Status:** DESIGN CONTRACT — CANDIDATE CONVENTIONS IDENTIFIED; CANONICAL UNIT/FRAME DECISIONS REQUIRE OWNER APPROVAL  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `feature/e1-workspace-clean`  
**Authority:** Supplements `E1_WORKSPACE_INTERACTION_CONTRACT.md` and `E1_INTERNAL_ELEMENT_CONTRACT.md`; subordinate to `E1_WORKSPACE_SCOPE_AMENDMENT.md` and the owner-approved Phase 2 roadmap.  
**Implementation status:** No production implementation or runtime test is claimed by this document.

---

## 1. Purpose and scope

Specify the mathematical contract for canonical page coordinates, viewport conversion, camera zoom/pan, focal-point zoom, Fit to Page, Fit to Width, Reset, zoom limits, pan clamping, and isolated mathematical verification.

The camera is a presentation transform only. It must never modify persisted page dimensions, element geometry, question ownership, template geometry, or any canonical document value.

This contract deliberately separates:

1. **Coordinate conventions and unit decisions** — cross-engine decisions requiring explicit approval.
2. **Camera mathematics** — deterministic equations once the page frame and viewport dimensions are supplied.
3. **Verification** — pure mathematical tests that do not require element selection, dragging, resizing, hit testing, or production UI.

No element interaction is integrated in this contract.

## 2. Existing evidence and unresolved decisions

The controlling Phase 2 roadmap records the following:

- The existing legacy page model uses logical dimensions of `595 × 842` by default.
- Existing legacy `x/y/width/height` values are untyped numeric values; the legacy model does not itself establish a canonical origin, axis direction, or physical unit.
- A previous cross-engine review proposed a top-left origin, positive X to the right, positive Y downward, PDF-point canonical units, double precision, exact-mm paper presets, explicit legacy preservation, and a separate Y-up local mathematical frame.
- Those were recorded as proposals. The Phase 2 audit explicitly left origin/axes and canonical unit open and unapproved.
- No silent reinterpretation, rescaling, or migration of legacy coordinates is authorized.

Therefore, this document does **not** represent PDF points, top-left/Y-down, or any numeric zoom limits as already owner-approved decisions.

### 2.1 Decision register

| ID | Decision | Current disposition | Candidate recommendation |
|---|---|---|---|
| C1 | Page origin and axis direction | OPEN — owner approval required | Origin at top-left; +X right; +Y down |
| C2 | Canonical page unit | OPEN — cross-engine approval required | PDF point (1/72 inch), subject to Document Core/Text/PDF review |
| C3 | Numeric precision | Proposed, not separately approved | IEEE-754 double precision in canonical calculations; no intermediate rounding |
| C4 | Standard paper presets | OPEN | Define exact physical mm dimensions, convert once into canonical units |
| C5 | Legacy 595×842 compatibility | Non-destructive preservation requirement approved; conversion policy open | Retain original values and legacy interpretation through an explicit adapter; no silent rewrite |
| C6 | Viewport coordinate unit | Design recommendation | Flutter logical pixels (dp-independent logical coordinate space), not physical display pixels |
| C7 | Rotation/skew | OUT OF SCOPE | Uniform scale plus translation only |
| C8 | Zoom limits and minimum visible page strip | Product/UI parameters not approved | Centralized explicit policy; no scattered magic numbers |

No implementation may treat a candidate recommendation as approved until the corresponding decision is explicitly accepted and reconciled with Document Core, Text, Geometry, and PDF & Print.

## 3. Coordinate spaces

The implementation must keep the following spaces distinct.

### 3.1 Canonical page space

- Stores page dimensions and document element geometry.
- Uses one approved canonical unit and one approved axis/origin convention.
- Is independent of device density, viewport size, camera zoom, and scroll/pan position.
- Is the only coordinate space persisted for canonical document geometry.
- Must use finite numeric values; invalid, NaN, or infinite geometry is rejected at the document boundary.

### 3.2 Viewport space

- Uses Flutter logical pixels for the rendered workspace viewport.
- Has a measured origin and finite positive width/height after layout.
- Excludes system bars and surrounding controls; only the actual page-view viewport rectangle participates in camera calculations.
- Changes when the available layout size changes, without changing canonical page geometry.

### 3.3 Physical display space

Physical device pixels are outside the camera model. Platform rendering converts logical pixels to physical pixels using device density. Device pixel ratio must not be multiplied into canonical page dimensions or applied twice to pointer positions.

### 3.4 Pointer input space

Pointer positions supplied to the workspace camera must first be normalized into the same viewport logical-pixel coordinate frame used by rendering. Insets, widget-local origins, and nested transforms must be accounted for exactly once.

Element hit testing and element geometry proposals consume page-space points obtained through the inverse camera transform. Camera gestures consume viewport-space pointer deltas/positions.

## 4. Canonical page frame

The following is the recommended candidate frame, pending C1 approval:

- Page origin at the top-left corner.
- Positive X increases to the right.
- Positive Y increases downward.
- Page bounds are the half-open rectangle `[0, pageWidth) × [0, pageHeight)` for point containment; rendered geometric edges may lie on the page boundary.
- Page width and height must be finite and strictly positive.

The camera contract does not define geometry-engine signed-angle semantics. If C1 is approved as Y-down, E4 must explicitly define any local Y-up mathematical frame and reflection mapping. Signed angles, arc sweep, winding, and left/right semantics must not be inferred from screen coordinates.

## 5. Camera state and transform

### 5.1 State

The camera state consists of:

- `scale`: positive finite viewport logical pixels per canonical page unit;
- `translateX`, `translateY`: finite viewport logical-pixel translation of the canonical page origin;
- viewport rectangle `V = (left, top, width, height)`;
- canonical page dimensions `P = (pageWidth, pageHeight)`;
- zoom policy and pan-clamp policy.

The camera state is transient and is not part of the canonical document payload.

### 5.2 Forward transform

For page point `p = (x, y)`, viewport point `v = (u, v)` is:

```text
u = translateX + scale * x
v = translateY + scale * y
```

This is a uniform scale and translation. No rotation, skew, non-uniform scaling, or perspective transform is supported.

### 5.3 Inverse transform

For viewport point `s = (u, v)`:

```text
x = (u - translateX) / scale
y = (v - translateY) / scale
```

Inverse conversion is valid only when scale is finite and strictly positive. Invalid camera state must fail closed; it must not return arbitrary coordinates.

### 5.4 Transform composition

The transform must be represented and applied consistently as one camera transform. Rendering, page-to-viewport conversion, inverse pointer conversion, and camera bounds must use the same state and transform order.

No consumer may independently reimplement a subtly different transform.

## 6. Zoom behavior

### 6.1 Zoom factor

A zoom request is a multiplicative factor `q` applied to the current scale. The requested scale is:

```text
requestedScale = currentScale * q
nextScale = clamp(requestedScale, minScale, maxScale)
```

The min/max policy must be centralized, finite, positive, and shared by buttons, gestures, accessibility controls, and programmatic camera commands. Numeric values remain OPEN until device/viewport and product constraints are approved; do not introduce arbitrary per-widget constants.

### 6.2 Focal-point zoom

Given a focal viewport point `f`, preserve the page point currently under that focal point.

1. Convert `f` to page space using the current camera:
   `p_f = (f - t) / s`.
2. Clamp the requested next scale to the approved zoom range, obtaining `s'`.
3. Compute the new translation:
   `t' = f - s' * p_f`.
4. Apply pan clamping to the resulting camera state.

Equivalent component form:

```text
nextTranslateX = focalX - (focalX - translateX) * (nextScale / scale)
nextTranslateY = focalY - (focalY - translateY) * (nextScale / scale)
```

When pan clamping is inactive at the focal point, the page point under the focal point must remain invariant within the approved numeric tolerance. If clamping is required, the clamp takes precedence and the focal invariant is tested against the unclamped candidate separately.

### 6.3 Zoom controls

- Zoom in/out use a documented multiplicative step policy, not additive pixel changes.
- Repeated zoom in/out must remain finite and bounded.
- A request that would exceed a limit lands exactly on the applicable limit.
- A request at a limit is stable and does not drift translation.
- Double-tap or gesture-specific zoom behavior is not defined here unless it uses the same focal-point operation and approved input policy.

## 7. Pan behavior and clamping

### 7.1 Pan

A viewport drag delta `(dx, dy)` updates translation:

```text
nextTranslateX = translateX + dx
nextTranslateY = translateY + dy
```

Pan changes only transient camera translation. It never changes page-space geometry.

### 7.2 Clamp policy

Pan clamping prevents the finite page from being lost entirely outside the viewport while avoiding unnecessary blank-space panning when the scaled page is smaller than the viewport.

For each axis independently:

- Let viewport interval be `[v0, v1]`, extent `L = v1 - v0`.
- Let scaled page extent be `D = scale * pageExtent`.
- Let `m` be the approved minimum visible page strip in viewport logical pixels, where `0 <= m < min(L, D)` when clamping is active.

If `D <= L`, center the page on that axis:

```text
translation = (v0 + v1 - D) / 2
```

If `D > L`, clamp translation:

```text
minimumTranslation = v0 + m - D
maximumTranslation = v1 - m
translation = clamp(requestedTranslation, minimumTranslation, maximumTranslation)
```

The exact value of `m` is an OPEN product/UI parameter. It must be selected once, documented, and tested; it must not vary by gesture or element type.

The clamp must be deterministic and idempotent: applying it twice produces the same camera state as applying it once.

### 7.3 Viewport resize

When viewport dimensions change:

- canonical page geometry remains unchanged;
- the camera recomputes the applicable fit/clamp behavior according to the active camera mode;
- if the camera is in a user-controlled zoom/pan mode, preserve the chosen page-space anchor where feasible, then clamp;
- if the camera is in Fit to Page or Fit to Width mode, recompute that fit mode from the new viewport dimensions.

The exact anchor policy for orientation changes and window resizing must be tested and documented in the implementation adapter. It must not mutate document geometry.

## 8. Fit modes and Reset

Let viewport usable dimensions be `usableWidth = viewportWidth - 2 * marginX` and `usableHeight = viewportHeight - 2 * marginY`. Margins must be finite, non-negative, centrally configured, and leave positive usable dimensions.

### 8.1 Fit to Page

```text
fitScale = min(usableWidth / pageWidth, usableHeight / pageHeight)
translateX = viewportLeft + (viewportWidth - fitScale * pageWidth) / 2
translateY = viewportTop + (viewportHeight - fitScale * pageHeight) / 2
```

The result displays the entire page inside the usable viewport and centers it on both axes. Fit modes are deterministic layout commands and use their exact computed fit scale, even if that scale is below the interactive minimum or above the interactive maximum. The interactive zoom limits apply to subsequent user-initiated zoom operations; they must not cause Fit to Page or Fit to Width to crop the page or fail to fit the requested dimension.

### 8.2 Fit to Width

```text
fitScale = usableWidth / pageWidth
translateX = viewportLeft + (viewportWidth - fitScale * pageWidth) / 2
translateY = viewportTop + marginY
```

The page width fits the usable viewport width. Vertical overflow is expected for tall pages; vertical panning remains available under the clamp policy. Fit to Width is not required to display the entire page height.

### 8.3 Reset

Reset returns the camera to the initial neutral presentation state, defined as Fit to Page for the current page and current viewport dimensions. It does not reset document content, element geometry, selection ownership, or saved page dimensions.

### 8.4 Fit behavior under small viewports

If usable viewport dimensions are zero/negative, page dimensions are invalid, or calculated scale is non-finite/non-positive, fit must fail safely and retain or enter a documented safe camera state. It must not divide by zero or write invalid camera values.

## 9. Camera and document-state separation

The following must never be persisted as canonical document geometry:

- camera scale/zoom;
- camera translation/pan;
- viewport size or origin;
- pointer positions;
- focal points;
- temporary fit calculations;
- device pixel ratio;
- preview camera state.

If the product later elects to remember a user's last camera view, it must be stored as separate user-view metadata, never in page or element geometry, and must not affect PDF/Print output.

PDF & Print reads canonical document/page geometry and approved physical page dimensions. It must not read camera scale, pan, viewport size, or screen-space bounds.

## 10. Numeric and failure policy

- Use the approved canonical numeric representation consistently; the current recommendation is double precision.
- Do not round after each pan/zoom operation. Round only at explicit rendering/output boundaries where required.
- Reject NaN, infinity, zero/negative scale, non-positive page dimensions, invalid viewport dimensions, and invalid margins.
- Clamp only values governed by an explicit policy (zoom and pan); do not silently repair invalid canonical page geometry.
- Avoid cumulative drift: focal zoom is derived from the current camera and focal point; repeated transform conversion must not mutate the source point.
- Camera operations are deterministic for identical inputs and policy.
- On invalid input, retain the last valid camera state and report a recoverable failure; never poison the state with invalid values.

## 11. Isolated mathematical verification plan

These tests are authored requirements. They have **not** been executed by this document.

Tests must target pure coordinate/camera functions with synthetic page and viewport dimensions. They must not instantiate or depend on:

- element adapters or element IDs;
- selection or hit testing;
- drag/resize element commands;
- question ownership or collision validators;
- text, image, table, math, chemistry, or geometry engines;
- PDF rasterization or widget screenshots;
- camera UI controls or Android gestures.

### 11.1 Page/viewport transform tests

1. Forward transform of the origin maps to camera translation.
2. Forward transform of page width/height matches the scaled page corner.
3. Inverse transform of forward-transformed points returns the original points within tolerance.
4. Forward transform of inverse-transformed viewport points returns the original viewport points within tolerance.
5. Round-trip cases include origin, all page corners, center, fractional coordinates, negative/outside-page points, and large finite coordinates.
6. Zero, negative, NaN, and infinite scale are rejected.
7. Transform results are independent of physical device pixel ratio when the same logical viewport inputs are supplied.

### 11.2 Focal zoom tests

1. The page point under the focal point remains invariant after unclamped zoom.
2. Focal zoom works at viewport center, all viewport corners, and arbitrary fractional focal points.
3. Zoom-in and zoom-out preserve the focal invariant when no pan clamp is activated.
4. Requested scale beyond min/max lands exactly on the corresponding limit.
5. At a zoom limit, further same-direction zoom does not change scale or drift translation.
6. When pan clamping activates, verify the final clamp and separately verify the pre-clamp focal invariant.
7. Repeated zoom cycles remain finite and do not accumulate unexpected translation drift beyond tolerance.

### 11.3 Pan and clamp tests

1. Pan delta adds exactly to translation before clamping.
2. A page smaller than the viewport is centered on that axis.
3. A page larger than the viewport cannot be panned fully out of view.
4. Minimum visible strip bounds are respected at all four extremes.
5. Clamp is idempotent.
6. Pan in one axis does not change translation in the other axis.
7. Invalid or non-finite deltas are rejected without corrupting the last valid state.

### 11.4 Fit and reset tests

1. Fit to Page contains all four page corners inside the usable viewport.
2. Fit to Page centers the scaled page on both axes.
3. Fit to Width matches usable width and applies the documented top margin.
4. Fit to Width permits vertical overflow and clamps vertical panning correctly.
5. Reset equals Fit to Page for the same page/viewport/policy inputs.
6. Repeated fit/reset calls are deterministic and idempotent.
7. Invalid page/viewport/margin inputs fail safely without NaN or infinity.

### 11.5 Viewport resize and separation tests

1. Viewport resize changes camera presentation only; canonical page dimensions and element fixture data remain byte/value-identical.
2. Fit modes recompute from the new viewport dimensions.
3. User-controlled mode preserves its specified page anchor where feasible, then clamps.
4. Device pixel ratio does not alter canonical values or logical-space transform results.
5. Camera serialization is absent from canonical page/element records.
6. PDF input fixtures remain identical before and after arbitrary camera operations.

### 11.6 Numeric tolerance and property testing

- Define one shared tolerance policy for transform round trips after the canonical unit/precision decision is approved.
- Tolerance must be scale-aware and must not be copied from Geometry's topology/intersection epsilon.
- Use deterministic property-based/randomized tests with a fixed seed across valid page sizes, viewport sizes, scales, translations, and points.
- Include boundary-focused cases immediately below/at/above zoom limits and pan clamp thresholds.
- Record maximum absolute and relative round-trip error; do not merely assert a loose visual threshold.
- Keep authored tests, executed unit tests, CI results, handset tests, PDF inspection, and physical print acceptance as separate evidence categories.

## 12. Required decision and acceptance gates

Before this contract can be marked implementation-ready:

1. Owner explicitly approves or revises C1 page origin/axis direction.
2. Document Core, Text, Geometry, and PDF & Print reconcile and approve C2 canonical unit and legacy adapter behavior.
3. C3 numeric precision and shared tolerance are accepted by the relevant owners/engines.
4. C4 paper preset conversion and physical dimensions are reconciled with PDF MediaBox requirements.
5. C8 zoom bounds, fit margins, and minimum visible page strip are selected from viewport/device constraints and approved.
6. The mathematical test suite is implemented and executed independently of element interactions.
7. Tests pass on the exact commit; CI evidence is tied to that commit.
8. No canonical document or legacy fixture is silently rescaled or rewritten.
9. The owner accepts the contract and its decision register.

Until these gates pass, this document remains a design contract with open decisions. It does not authorize production camera implementation.

## 13. Explicit exclusions and phase control

This contract does not authorize:

- production camera implementation before the decision and isolated-test gates pass;
- element movement/resizing integration or gesture routing implementation;
- question-container transforms or workspace question reordering;
- changes to the official template, header, grade grid, footer, or fixed total;
- Schema v1 changes, migration, or reinterpretation of legacy coordinates;
- PDF redesign or physical print claims;
- geometry-engine angle conventions beyond identifying the Y-axis dependency;
- rotation, skew, perspective, non-uniform camera scaling, or 3D transforms;
- selection, hit testing, snapping, or element collision behavior.

The Phase 2 roadmap remains the controlling execution baseline. This document does not reorder its required work or expand Phase 2 scope. Any implementation sequencing or acceptance change requires the owner's explicit prior approval. Full production E1 camera and interaction work remains subject to the approved Phase 2 minimum, Phase 2 closure, Phase 2.5, and Phase 3 boundaries.

---

**Next action after owner review:** resolve the open coordinate/unit/policy decisions, then implement and execute the pure mathematical camera tests. Only after those tests pass should the camera be connected to element hit testing and interaction.
