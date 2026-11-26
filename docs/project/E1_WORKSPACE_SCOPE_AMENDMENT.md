# E1 Workspace — Owner-Approved Scope Amendment

**Status:** OWNER-APPROVED REQUIREMENTS; IMPLEMENTATION NOT STARTED  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `feature/e1-workspace-clean`  
**Base commit:** `a1ba40641e613c5533d28ab2fec94718613ccdf2` (`main` at 2026-11-26)  
**Protected baseline:** `main` remains unchanged.  
**Purpose:** Record the owner's latest explicit decisions for the E1 workspace and question ordering. This document supplements the existing minimum-core research; it does not claim that the features are implemented or accepted.

---

## 1. Workspace entry on the exam home page

The exam's outer/home page remains fixed in its existing layout and visual identity.

Add a third action button between **Question Management** and **Paper Formatting**:

1. Question Management
2. Workspace
3. Paper Formatting

All three buttons must have equal dimensions and a consistent existing visual style. Reduce the dimensions of the two existing buttons as needed so the three fit evenly. Do not redesign the outer page or alter the official exam-paper template.

The Workspace button opens the E1 workspace containing the camera/viewport and permitted element interactions.

## 2. Workspace camera

The workspace camera is responsible only for presentation of the page in the viewport. It must provide:

- Zoom and pan.
- Fit to Page.
- Fit to Width.
- Reset Camera.
- Stable focal-point zoom, subject to finite page bounds.
- Consistent page-to-viewport and inverse viewport-to-page transforms.
- Explicit minimum and maximum zoom limits; no gesture or command may exceed either limit.
- Pan clamping that prevents the paper from being moved completely behind/outside the visible screen area. The clamp must remain valid for small viewports and page sizes.

Camera state is transient UI state. Zooming or panning must never mutate canonical document geometry or persisted question content.

## 3. Question container is not a freely transformable object

The question field/container is layout-managed, not a manually resizable or independently draggable canvas object.

- The question field itself cannot be manually moved, stretched, enlarged, or reduced in the workspace.
- Its allocated area is determined automatically by its content and the page-layout/pagination rules.
- Content may include text, attachments/images, matrices, and tables.
- Content growth must be handled by the layout engine; it must not be solved by manually resizing the question container.
- The question field's layout and pagination must remain compatible with the approved official template and existing page-flow rules.

## 4. Editing content inside a question

The workspace may select, move, and resize eligible **inner content elements** only.

- Inner elements must remain within the bounds of their owning question.
- Inner elements must not overlap one another.
- A user may place an image at a corner/edge region inside a question and place another image alongside it.
- The user may adjust spacing and arrangement between inner elements within the question.
- Spacing/arrangement controls must not change the question container's manually controlled size, because no such manual size control is allowed.
- Hit testing and gesture ownership must distinguish the question container from its inner elements.
- The question container is not draggable/resizable as a whole from the workspace.
- Every movable/resizable inner element must have an immutable owning-question identity for the lifetime of the interaction and must be validated against that question's bounds on every preview and commit.

The layout engine must define deterministic collision/constraint behavior. It must not silently discard content or allow an inner element to escape its owning question.

## 5. Reordering questions is a separate operation in Question Management

Question reordering is explicitly allowed, but only through the **Question Management / Edit Questions** interface. It is not performed by dragging question containers around the canvas.

The interface must support drag-and-drop reordering, including moving the first question to the fifth position.

A question is an atomic semantic unit for reordering. The following move together without separation:

- All text and rich content belonging to the question.
- Images and other attachments.
- Matrices and tables.
- The question's mark/grade value and associated question metadata.

After a reorder, the application must update automatically and immediately:

- Displayed question numbering.
- The question's order in the document model.
- The question's layout position in the paper.
- The associated mark/grade display.
- Derived totals, without duplicating, losing, or changing the underlying mark values.

The updated order and associations must survive save, close, and reopen. The implementation must use stable question identity; displayed numbering is derived from the current order and must not be treated as permanent identity.

## 6. Separation of responsibilities

| Responsibility | Owning surface/system |
|---|---|
| Open the workspace | Third button on the fixed exam home page |
| Camera zoom/pan/fit/reset | Workspace viewport |
| Select/move/resize inner content | Workspace interaction layer |
| Arrange spacing between inner elements | Question-content layout/editor |
| Determine question field dimensions | Automatic question layout engine |
| Reorder whole questions | Question Management / Edit Questions |
| Derive visible question numbering | Document/question-order model |
| Recompute and display totals | Existing grade/total logic, without redesigning its approved geometry |
| Preserve page/template geometry | Existing official template and page-layout system |

## 7. Protected behavior and exclusions

This amendment does not authorize:

- Redesigning or moving the fixed outer exam page.
- Changing the official paper template, its dimensions, or its element positions.
- Changing the grade grid or fixed total placement.
- Manually moving or resizing the question container in the workspace.
- Dragging whole questions in the workspace canvas.
- Allowing inner content to overlap or escape its owning question.
- Changing Schema v1 or reinterpreting legacy coordinates.
- Carrying unrelated changes from the divergent `feature/e1-minimum-core` branch.
- Treating CI success as proof of Android-device, PDF, print, save/reopen, or owner acceptance.

Question reordering is the explicit, approved exception to any earlier blanket exclusion of question reordering. Its exclusive location is Question Management, not the workspace canvas.

## 8. Required acceptance evidence

Before E1 workspace acceptance, tests and evidence must cover at least:

1. Three equal-size home-page buttons, with Workspace centered between the existing actions and no outer-page redesign.
2. Camera transforms, focal zoom, fit/reset behavior, enforced minimum/maximum zoom, finite page bounds, and rotation/viewport-size changes.
3. Proof that camera-only operations do not mutate canonical document data.
4. Inner-element selection, movement, and resize in page coordinates.
5. Enforcement of both the overall question-region boundary and the owning-question boundary, plus non-overlap constraints.
6. Rejection/clamping of attempted inner-element movement or resizing toward the header, grade grid, footer, or outside the owning question.
7. Image placement beside another image and spacing adjustment inside a question.
8. Proof that question container dimensions are layout-derived and cannot be manually transformed from the workspace.
9. Question reorder from first to fifth in Question Management, preserving all question content and mark associations.
10. Immediate correct renumbering, page reflow, and totals after reorder.
11. Save/close/reopen persistence of the reordered questions and inner-element geometry.
12. Regression checks for the official template, grade grid, existing fixed total, legacy Schema v1 documents, and PDF export.
13. Automated CI plus physical Android interaction checks. PDF and device acceptance must be recorded separately from CI.

No feature is considered accepted solely because its source code exists or CI passes.

## 9. Execution control

- This branch starts from the exact verified `main` commit stated above.
- Review and update the existing E1 contract, execution checklist, and relevant phase roadmap so their scope and gates agree with this owner-approved amendment before production implementation.
- Inspect the old E1 branch file-by-file and hunk-by-hunk. Port only reviewed, necessary E1 components; do not merge or cherry-pick the old branch wholesale.
- Do not change production code, official template, grade grid, Schema v1, or CI workflow during this documentation-baseline step.
- Keep `main` unchanged. No PR merge or E1 closure is authorized by this document.

## 10. Strict interaction-region boundaries — owner clarification

The workspace has a strict hierarchy of non-crossable boundaries. These boundaries are enforced by the interaction/command-validation layer, not merely by hiding handles or relying on visual feedback.

### 10.1 Fixed paper regions

The following regions are fixed and are never eligible for workspace movement or resizing:

- Header elements / exam-paper header.
- Grade grid.
- Footer elements / exam-paper footer.

These regions remain fixed in their approved positions and geometry. They are not selectable as movable/resizable workspace content.

### 10.2 Movable inner-content region

- Movable/resizable inner content is confined to the questions region only.
- An inner element must never enter, overlap, or cross into the header, grade-grid, or footer regions.
- The questions-region boundary is a hard outer constraint, even if a movement would still be inside the overall paper rectangle.
- Each element is additionally constrained by the content bounds of its own owning question. Remaining inside the questions region does not authorize crossing into another question.
- Therefore, the effective permitted area for an element is the intersection of the questions-region boundary and its owning-question content boundary, further restricted by collision/non-overlap rules.
- A drag or resize that would cross any boundary must be rejected or clamped at the last valid position; it must never partially enter a prohibited region, switch ownership, disappear, or be silently committed.

### 10.3 Required boundary validation

The implementation must validate the proposed geometry for every preview and final commit, including pointer/gesture paths and programmatic commands. Tests must attempt to move and resize elements across each edge of the questions region toward the header, grade grid, and footer, and across each edge of the owning question. The resulting geometry must remain valid and the fixed regions must remain unchanged.

This clarification is part of the owner-approved E1 scope and acceptance contract. It does not authorize changes to the fixed paper layout or template geometry.

## 11. Image import and image-edit interaction — owner-approved clarification

Image import and image editing are part of the approved full E1 Workspace experience, integrated with the E6 Assets lifecycle. The detailed interaction contract is:

`docs/project/E1_WORKSPACE_INTERACTION_CONTRACT.md`

The following decisions are binding:

- Gallery selection uses the Android system Photo Picker and supports selecting multiple images in one operation. Do not request broad storage/media access solely for this flow.
- Camera capture is a separate entry point and flow from gallery selection. The final Android capture mechanism is selected during E6/platform implementation review, preferring a least-privilege system capture route where suitable.
- Each imported or captured image becomes an independent question-owned image element. It has its own stable image-element identity, a reference to an E6-managed asset identity, and an immutable owning-question identity.
- Selecting multiple images does not merge them into one composite or permanently grouped object. Each image remains independently selectable, movable, and proportionally resizable.
- Images are inserted only into the explicitly targeted question. Initial placement is layout-managed, preserves aspect ratio, prevents overlap, and obeys the questions-region and owning-question boundaries.
- Images are locked against accidental movement/resizing during ordinary editing. A deliberate image-edit action enters a dedicated edit mode; confirm commits and re-locks, while cancel restores the last committed geometry and re-locks.
- Workspace move/resize changes image-element geometry only; it does not destructively edit the original image bytes. Crop, filters, drawing, annotation, and advanced pixel editing are excluded.
- Temporary multi-selection/group operations may be designed later, but must not merge image elements or bypass each element's ownership and boundary validation.

### 11.1 Engine and phase boundary

- E1 owns workspace presentation, image-element selection, hit testing, gesture routing, lock/edit mode, and validated placement/move/resize interactions.
- E6 owns image acquisition adapters, asset IDs, validation, durable storage, metadata, reference tracking, backup/restore, and safe cleanup.
- E7/canonical document ownership supplies the stable target question and preserves image relationships when a complete question is reordered.
- PDF & Print consumes the managed asset references through its shared output contract.
- These are full production E1/E6 requirements. They do not expand the Phase 2 minimum E1 implementation or move E6 production implementation into Phase 2. Phase 2 remains governed by the approved minimum-E1 and E6 research/contract/PoC boundaries; full gallery/camera asset lifecycle and production image editing remain Phase 3 work.
- The Phase 3 roadmap already assigns production workspace interaction to E1 and gallery/camera import, asset lifecycle, and image-editing integration to E6. This clarification makes their interface explicit and does not alter the approved phase order.

### 11.2 Additional acceptance evidence

In addition to Section 8, acceptance must demonstrate multi-image Photo Picker selection without broad storage permission; the separate camera capture/cancel/repeat flow; independent image and asset identities; stable question ownership; aspect-ratio-preserving layout; locked default and explicit edit mode; confirm/cancel/re-lock; no overlap or boundary crossing; save/reopen and question-reorder persistence; and correct asset recovery/reference cleanup. Device, PDF, print, CI, and owner evidence remain separate.

No legacy image-editing UI or incomplete implementation is approved for direct port. The old repository's documented image-edit mode/lock behavior is a behavioral reference only.
