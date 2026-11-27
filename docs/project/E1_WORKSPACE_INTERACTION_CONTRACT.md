# E1 Workspace Interaction Contract

**Status:** OWNER-APPROVED DESIGN CONTRACT; IMPLEMENTATION NOT STARTED  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `feature/e1-workspace-clean`  
**Authority:** Supplements `E1_WORKSPACE_SCOPE_AMENDMENT.md`; does not supersede the Phase 2 minimum-E1 boundary or the approved Phase 2/Phase 3 roadmaps.  
**Protected baseline:** `main` remains unchanged.

---

## 1. Purpose and scope

Define the interaction contract for the dedicated E1 Workspace. The workspace edits eligible inner content elements while preserving the official paper, fixed regions, question ownership, canonical document state, and existing page-flow rules.

This contract includes image import and image editing behavior because imported images become inner content elements managed by the workspace. It defines integration boundaries with E6 Assets; it does not implement or take ownership of the asset lifecycle.

The contract is a production E1 requirement. It does not expand the Phase 2 minimum E1 implementation into full production E1 or move E6 production implementation into Phase 2.

## 2. Coordinate spaces and ownership

The system must keep these spaces distinct:

1. **Canonical document/page space:** persisted element geometry and page-local coordinates.
2. **Viewport space:** the camera's presentation of the page.
3. **Pointer/touch space:** device input coordinates converted through the inverse viewport transform before hit testing or geometry proposals.

Camera operations are transient presentation state and must not mutate canonical element geometry.

Every movable/resizable inner element must expose:
- a stable element identity;
- an immutable `ownerQuestionId` for the duration of the element's lifetime and every interaction;
- an explicit element type and allowed-operation policy;
- canonical page-space geometry;
- validated preview, commit, and cancel behavior.

For images, distinguish the workspace image-element identity from the E6 asset identity:
- `imageElementId` identifies the image's placement in a question;
- `assetId` identifies the managed image asset.
An image element references an asset; it is not itself the asset record.

Question reordering moves the complete question and all its image elements/asset references atomically. It must not change their ownership or lose, duplicate, or orphan references.

## 3. Interaction-region and geometry constraints

- Only eligible inner content in the questions region may be selected, moved, or resized.
- The header, grade grid, footer, official template, and question containers remain fixed and non-transformable.
- Each element must remain within both the questions-region boundary and its owning question's permitted content boundary.
- Inner elements must not overlap unless a future, separately approved element-type rule explicitly allows it. Image overlap is not allowed under this contract.
- Every proposed geometry is validated during preview and again at commit, including pointer gestures and programmatic commands.
- Invalid movement or resizing is rejected or clamped to the last valid geometry. It must not partially cross a boundary, change ownership, disappear, or silently commit.
- The layout engine, not manual question-container resizing, handles question growth and page flow.

## 4. Image import flows

Image import and workspace manipulation are separate operations.

### 4.1 Gallery import

- Use the Android system Photo Picker for selecting images; support selecting multiple images in one picker operation.
- Do not request broad storage/media access solely to import user-selected images.
- Each successfully imported image creates an independent image element in the currently targeted question.
- Preserve the user's selection order when creating the image elements unless a later explicit ordering action changes it.
- The user may repeat the import flow to add more images to the same question.
- Import cancellation creates no image element and no dangling asset reference.
- Report per-item import failures clearly. A failed item must never disappear silently or leave an orphaned asset/reference.
- Do not depend on a temporary picker URI as the permanent document asset location. E6 owns validation, durable managed storage, metadata, reference tracking, backup/restore, and cleanup.

### 4.2 Camera capture

- Provide a camera entry point separate from the gallery picker.
- Each accepted capture creates a new managed asset and an independent image element in the currently targeted question.
- The user may repeat capture to add further images to the same question.
- Cancelled capture creates no image element or dangling asset reference.
- Camera capture must not activate image movement/resizing gestures or alter the page camera.
- The precise Android capture integration (system camera intent versus an in-app camera) is an implementation decision for the E6/platform review. Prefer the least-privilege system capture route when it satisfies the required experience; do not request camera permission unless the selected implementation genuinely requires it.

### 4.3 Import placement

- The target question is explicit and stable for the duration of the import operation.
- Imported images are inserted as question-owned inner elements, never as free page-level objects.
- Initial placement is calculated by the question-content layout system. It must preserve image aspect ratio, avoid overlap, and obey both question and questions-region boundaries.
- If all images cannot fit in the current visible question area, use the approved automatic content-flow/pagination behavior; do not shrink the question container manually, clip images, or push content into fixed paper regions.
- Importing several images does not create one composite image or one permanently grouped element.

## 5. Image element identity and editing

Each imported image is an independent element with:
- its own `imageElementId`;
- a reference to its managed `assetId`;
- an immutable `ownerQuestionId`;
- independent page-space position and dimensions;
- source aspect-ratio metadata or equivalent intrinsic dimensions;
- an explicit locked/unlocked interaction state.

### 5.1 Default locked state

- An image is locked against accidental movement/resizing during ordinary text editing and ordinary workspace navigation.
- A normal tap may identify/select the image, but must not begin a move or resize.
- The image must not steal camera gestures when it is locked.

### 5.2 Explicit image-edit mode

- The user enters image editing through an explicit action for the selected image.
- Only the selected image receives active transform handles and image-edit gesture ownership.
- The user may move the image and resize it within its owning question's permitted content bounds.
- Aspect ratio is preserved by default. Non-proportional stretching is not part of this contract.
- Every preview and commit is checked against the questions-region boundary, owning-question boundary, and non-overlap rules.
- The user can confirm or cancel the pending geometry.
- Confirm commits the validated geometry, exits image-edit mode, and returns the image to the locked state.
- Cancel discards the pending geometry and restores the last committed geometry, then returns the image to the locked state.
- Re-entering image editing requires another explicit action.

### 5.3 Multiple images

- Images remain independent even when imported together.
- Each image can be selected and edited separately.
- The design may support temporary multi-selection/group transforms as a later interaction capability, but grouping must not merge image elements, asset identities, or question ownership.
- Any future group operation must validate every member against its own owner-question boundary and all collision constraints; it cannot bypass per-element validation.

## 6. Separation of responsibilities

| Concern | Owner |
|---|---|
| Page camera, zoom, pan, fit, reset | E1 viewport |
| Hit testing and gesture routing | E1 interaction layer |
| Image-element selection, move, resize, lock/edit mode | E1 workspace interaction |
| Initial image placement and question content flow | Question-content layout / E7 integration |
| Image bytes, stable `assetId`, import validation and durable storage | E6 Assets |
| Gallery Photo Picker and platform capture integration | E6/platform adapter, consumed by E1 import flow |
| Asset references, backup/restore, missing-file recovery and cleanup | E6 Assets / shared persistence |
| Question identity, ordering and ownership | E7 / canonical document model |
| Fixed template/header/grade-grid/footer geometry | Existing protected template/page system |
| PDF rendering of referenced images | Shared PDF & Print integration |

No camera state, temporary picker URI, or transient edit preview may be written as canonical document geometry.

## 7. Persistence and lifecycle invariants

- Save committed image-element geometry and the stable relationship between `imageElementId`, `assetId`, and `ownerQuestionId`.
- Do not persist an uncommitted preview as the document's committed geometry.
- Save/close/reopen must restore each image independently in the correct question and position.
- Question reorder must preserve all image-element and asset relationships.
- Removing an image element must not delete a shared asset while another document element still references it.
- E6 owns safe reference counting/cleanup and recovery from missing, corrupt, or interrupted imports.
- Original imported asset data must not be destructively modified by workspace move/resize operations. Those operations change element geometry, not image pixels.

## 8. Explicit exclusions

This contract does not authorize:
- free-page image placement outside a question;
- dragging or resizing the question container;
- image overlap or crossing question/fixed-region boundaries;
- permanent merging of several images into one element;
- destructive replacement of original image bytes;
- crop, filters, color correction, drawing, annotation, or advanced pixel editing;
- non-proportional image stretching;
- changes to the official template, grade grid, fixed total placement, Schema v1, or legacy coordinate interpretation;
- moving whole questions on the workspace canvas;
- implementing the full E6 asset lifecycle as part of E1 Phase 2 minimum delivery.

## 9. Required acceptance evidence

Acceptance must include automated and device-level evidence for:

1. Single-image and multi-image gallery selection through Android Photo Picker without broad storage permission.
2. Separate camera capture flow, including accept, cancel, repeated capture, and interrupted-flow recovery.
3. One independent image element per imported/captured image, with distinct element IDs and correct asset references.
4. Stable target question and immutable ownership through selection, preview, commit, cancel, save/reopen, and question reorder.
5. Initial placement preserving aspect ratio and avoiding overlap/boundary violations.
6. Locked default behavior and explicit entry/exit of image-edit mode.
7. Move/resize preview, confirm, cancel, and re-entry behavior.
8. Boundary attempts against every edge of the questions region and owning question; no entry into header, grade grid, footer, another question, or prohibited overlap.
9. Camera gestures remaining independent from locked image gestures and image-edit gestures.
10. Missing/corrupt asset and failed/partial import behavior without silent loss or orphaned references.
11. Persistence, backup/restore, PDF output, and regression against the protected official template.
12. CI evidence separated from physical Android, PDF inspection, print, and owner acceptance evidence.

No source-code existence, successful build, or CI result alone constitutes feature acceptance.

## 10. Phase and change control

- This is a production E1 interaction requirement and must be included in the full E1 implementation plan.
- Phase 2 remains limited to its owner-approved minimum E1 implementation and E6 research/contracts/bounded PoCs. This contract does not silently add the complete multi-image import/editing feature to Phase 2.
- Full image asset lifecycle and production gallery/camera import remain E6 production responsibilities in Phase 3, integrated with E1.
- The current Phase 3 roadmap already assigns E1 production workspace/interaction and E6 gallery/camera import, asset lifecycle, and image-editing integration. This contract makes the cross-engine interaction boundary explicit; it does not change the approved phase sequence.
- The old repository's documented image-edit mode/lock behavior is used only as a behavioral reference. No old UI or incomplete implementation is approved for direct port.
- No production code, template, grade grid, schema, CI workflow, or main-branch file is changed by this contract.

## 11. Companion engineering review and internal-element contract

The final engineering review is recorded in:

`docs/project/E1_WORKSPACE_INTERACTION_CONTRACT_REVIEW.md`

The review found no blocking contradiction with the owner-approved scope amendment or the approved phase boundaries. It identified the need to specify the element-type allowlist, per-type generic capabilities, immutable identity/ownership rules, transaction lifecycle, and deterministic collision behavior before production implementation.

Those details are governed by:

`docs/project/E1_INTERNAL_ELEMENT_CONTRACT.md`

The internal-element contract supplements this document; it does not replace or broaden it. If a future conflict is found, the owner-approved scope amendment remains controlling and the conflict must be resolved explicitly before implementation.

The next independent design artifact is the coordinate-system and camera contract. Camera mathematics, canonical coordinate units, viewport transforms, focal zoom, fit, zoom bounds, and pan clamping are intentionally outside the internal-element contract.

## 12. Coordinate-system and camera contract

The coordinate and camera mathematics are specified separately in:

`docs/project/E1_COORDINATE_SYSTEM_AND_CAMERA_CONTRACT.md`

That contract is subordinate to the approved scope and roadmap. It records unresolved canonical-unit and axis decisions instead of treating prior research recommendations as approved. It defines the page/viewport transform, inverse transform, focal zoom, fit modes, reset, zoom bounds, pan clamping, and isolated mathematical verification plan.

Element interaction must consume the approved camera conversion functions; it must not implement its own coordinate conversion. Production camera implementation and element-interaction integration remain gated on explicit resolution of the coordinate decisions and successful execution of the isolated mathematical tests.
