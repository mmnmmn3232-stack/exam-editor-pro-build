# E1 — Canvas Camera System Acceptance Contract

**Status:** Owner-approved minimum E1 requirement  
**Approval date:** 2026-11-25  
**Scope:** Phase 2 minimum real E1  
**Implementation status:** Not asserted by this document  
**Branch for this documentation change:** `feature/e1-camera-system-acceptance`

## 1. Purpose and ownership

E1 owns the finite page workspace and the camera that presents document page-space through a screen-space viewport. The camera is a coherent subsystem, not merely a Zoom button or a collection of unrelated gesture handlers.

The camera owns view state and screen/page transforms. It does **not** own or rewrite canonical document geometry. E1 element interaction consumes camera transforms to perform hit testing and interaction in page coordinates.

## 2. Required camera state

At minimum, camera state must represent:
- scale/zoom;
- horizontal and vertical translation;
- the viewport dimensions/constraints needed to compute valid transforms and bounds;
- any gesture-session state required to maintain stable interaction across pointer-count changes.

Camera state must be deterministic and must not be serialized as document element positions, sizes, or other canonical page geometry.

## 3. Required transform contract

- Provide a forward transform from canonical page coordinates to viewport/screen coordinates.
- Provide the inverse transform from viewport/screen coordinates to canonical page coordinates.
- Forward/inverse round trips must satisfy a documented numeric tolerance over representative page points and supported zoom levels.
- Hit testing and element manipulation must use the inverse camera transform; screen coordinates must not be written directly into document geometry.
- Camera changes must not alter canonical element coordinates or dimensions.

## 4. Required navigation behavior

### 4.1 Pan
- Support deliberate viewport translation through the supported pointer/gesture interaction.
- Pan must update camera translation only.
- Movement must remain stable when the pointer interaction begins or ends and must not introduce an unintended jump.

### 4.2 Pinch zoom
- Support two-pointer pinch zoom.
- The page point under the gesture focal point must remain under that focal point during scaling, within the documented numeric tolerance.
- Entering or leaving a multi-pointer gesture must not create a discontinuous camera jump or accidentally commit an element transform.

### 4.3 Zoom limits
- Define explicit minimum and maximum zoom values.
- Clamp scale deterministically at both limits.
- Limit behavior must preserve the focal-point invariant as far as the selected bound permits and must not produce non-finite transforms.

### 4.4 Workspace and page bounds
- Define the finite workspace/page-bound policy.
- Camera translation must be constrained or intentionally allowed according to that policy; the user must not accidentally lose the page through unbounded drift.
- Bounds behavior must be deterministic at minimum/maximum zoom and after viewport-size changes.

### 4.5 Camera commands
The minimum camera command set includes:
- **Fit to Page:** frame the complete target page within the available viewport.
- **Fit to Width:** scale and position the target page to fit the available viewport width.
- **Reset Camera:** restore the documented default scale and translation.
- Recompute or preserve a valid camera state when viewport dimensions change.

## 5. Gesture ownership and lifecycle

- Define explicit ownership for one-pointer pan, two-pointer pinch, element selection/drag/resize, and pointer cancellation.
- Define transitions when a second pointer joins or leaves an active gesture.
- Pointer-up and pointer-cancel must have distinct, deliberate semantics; cancellation must not silently commit a partial element edit.
- Gesture completion must produce at most the intended document command/commit; camera-only gestures must not create document mutations.
- Hit testing and gesture routing must operate in canonical page coordinates after inverse transformation.

## 6. Separation of camera and document state

The following invariants are mandatory:
1. Zooming does not change stored element positions or sizes.
2. Panning does not change stored element positions or sizes.
3. Resizing the viewport does not rewrite document geometry.
4. Camera reset/Fit commands do not create document edits.
5. Saving and reopening a document preserves canonical page/element geometry independently of the previous viewport camera state, unless a separately approved view-state persistence contract is introduced.
6. Export/PDF output is based on canonical document/page geometry, not the current editor camera transform.

## 7. Minimum verification matrix

| Area | Required evidence |
|---|---|
| Forward/inverse transform | Round-trip tests across representative points and scales |
| Pan | Translation changes camera only; no document mutation |
| Pinch zoom | Two-pointer scale behavior and focal-point stability |
| Pointer-count transition | No jump when second pointer joins/leaves |
| Zoom limits | Min/max clamping and finite transforms |
| Bounds | Deterministic behavior at edges and at zoom limits |
| Fit to Page | Entire page framed correctly |
| Fit to Width | Page width matches available viewport policy |
| Reset | Returns to the documented default camera |
| Viewport resize | Camera remains valid and page geometry is unchanged |
| Gesture cancellation | Cancel does not commit unintended partial element edits |
| Element hit testing | Screen pointer maps to the correct canonical page point |
| Persistence | Camera operations do not alter saved element geometry |
| PDF/export | Output remains independent of editor zoom/pan |

## 8. Acceptance evidence rules

A requirement is not accepted merely because a source file or test file exists.

For each verification item, record:
- exact source commit;
- exact automated test names and executed results;
- CI run and job outcome where applicable;
- Android device/model, OS, app build and reproduction steps for device-dependent gestures;
- observed result and any remaining limitation.

Authored-but-unexecuted tests, successful analysis/compilation alone, and a successful APK build do not prove camera behavior on a device. E1 acceptance remains subject to the broader Phase 2 roadmap, integration, persistence, regression, and PDF/export evidence requirements.

## 9. Out of scope for this minimum

This contract does not require advanced infinite-canvas features, arbitrary canvas rotation, multi-window camera synchronization, minimaps, inertia/physics-based navigation, or a full design-tool camera feature set unless separately approved. It does not select a third-party camera package.

## 10. Status

This document records an owner-approved acceptance requirement only. It does not assert that any implementation, test, device demonstration, PDF verification, or E1 closure has occurred.
