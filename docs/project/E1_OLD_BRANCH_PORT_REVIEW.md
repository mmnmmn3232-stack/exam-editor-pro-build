# E1 Legacy Branch Port Review — File-by-File Findings

**Review date:** 2026-11-26  
**Repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Clean working branch:** feature/e1-workspace-clean  
**Protected baseline:** main at a1ba40641e613c5533d28ab2fec94718613ccdf2  
**Reviewed source branch:** feature/e1-minimum-core  
**Source branch relationship:** diverged; 65 commits ahead and 46 behind main; merge base e3f3217cd0d05fa4fedf77263c49793aaf73d41d.

**Review status:** Source inspection completed for the changed files listed below. No production code, tests, CI workflow, or official template has been changed on the clean branch. This is a port decision record, not an implementation or acceptance claim.

---

## 1. Executive decision

Do not merge, rebase, or cherry-pick the old E1 branch wholesale.

The old branch is not a camera-only branch. It contains changes to the grade grid, official paper template, settings UI, model defaults, question-grade migration, question rendering, and CI. Several changes conflict with the current main baseline and accepted PR #3 work.

The safe direction is to retain the clean branch from main, selectively re-author/adapt the coordinate and camera primitives, and rebuild the workspace host integration around the owner's newly approved interaction boundaries.

| Source file / area | Decision | Reason |
|---|---|---|
| lib/features/editor/canvas/page_coordinate_system.dart | **Candidate after hardening** | Isolated page/viewport transform helper; convention matches existing Schema v1 coordinates. |
| lib/features/editor/canvas/canvas_viewport_controller.dart | **Candidate after hardening** | Camera state is transient, but clamping and fit/reset behavior are incomplete. |
| lib/features/editor/canvas/page_canvas.dart | **Do not port as-is; reuse concepts only** | Allows question fields to move/resize; lacks question-owned bounds and collision rules; cancellation lifecycle is incomplete. |
| lib/features/editor/exam_editor_page.dart | **Do not port wholesale** | Replaces existing page presentation with an always-active canvas and mixes in unrelated grade migration and template changes. |
| lib/models/exam_document.dart | **Do not port old-branch model changes** | Removes approved lower-strip fields and changes grade-title behavior; Schema v1 must remain untouched. |
| lib/features/editor/exam_management_pages.dart | **Exclude** | Removes approved settings fields and changes the settings-page contract. |
| lib/widgets/exam_grade_grid.dart | **Explicitly exclude** | Changes approved grid capacity, headings, ordinal mapping, grade lookup and total behavior. |
| lib/widgets/exam_paper_template.dart | **Explicitly exclude** | Changes official template data flow and rendered score/instruction-strip behavior. |
| Canvas unit/widget tests | **Reuse test intent; rewrite/extend** | Basic transforms/gestures are covered, but new constraints, persistence and cancellation are not. |
| test/exam_document_test.dart | **Do not replace main tests** | Current main already has round-trip and question-group identity coverage. |
| test/exam_grade_grid_test.dart | **Explicitly exclude** | Accompanies the old grade-grid semantics, not E1 camera work. |
| .github/workflows/flutter-ci.yml | **Do not port** | Branch routing/build configuration is not a required camera dependency. |
| Old E1 docs | **Reconcile, do not copy blindly** | Stale baseline and minimum-canvas scope conflict with current approved requirements. |

---

## 2. Coordinate system — page_coordinate_system.dart

### Existing implementation

- Page-local origin top-left; +X right; +Y down.
- Forward and inverse page/viewport point mapping.
- Rectangle mapping and viewport-delta conversion.
- Positive finite scale and page-dimension validation.
- A4 constants 595 × 842.

### Compatibility

The convention matches existing page-local x/y/width/height values. The helper does not serialize camera state or rewrite Schema v1 values. This is the strongest isolated candidate in the old branch.

### Required before port approval

1. Test non-finite points, translations, deltas and rectangle inputs.
2. Define behavior for zero-sized and invalid rectangles.
3. Keep page-local units distinct from PDF points; do not convert stored values.
4. Test round-trip precision at supported camera scales.
5. Keep RTL out of geometric transforms.

**Decision:** Port the concept and tests after hardening. No model/schema change is needed.

---

## 3. Camera — canvas_viewport_controller.dart

### Existing implementation

- Transient scale and translation in a ChangeNotifier.
- Default scale bounds 0.35–4.0.
- Page/viewport forward and inverse mapping.
- Pan and focal-point zoom.
- Pinch updates from a captured start scale, translation and focal point.
- A page-centering method and a visible-strip page clamp.

### Findings

1. setView clamps scale but does not explicitly reject non-finite scale or translation.
2. panBy accepts non-finite deltas.
3. The 48-pixel visible-strip clamp can receive an inverted min/max range for unusually small viewports/pages.
4. There is no complete public Fit-to-Page, Fit-to-Width and Reset Camera command surface.
5. Centering clamps scale to at least minScale; a very small viewport may therefore not truly fit.
6. Viewport-size changes/rotation are not handled by the controller; the host needs an explicit policy.
7. Edge clamping can move the focal anchor. This must be documented and tested as the deliberate finite-page boundary exception.

### Required before port approval

- Validate all public numeric inputs.
- Define robust clamp behavior for small viewports and pages.
- Implement Fit-to-Page, Fit-to-Width and Reset Camera.
- Define camera behavior on viewport resize/rotation.
- Test focal zoom with/without edge clamp, pan bounds, small viewports, invalid values, resize/rotation and repeated fit/reset.

**Decision:** Reuse the controller architecture, not the implementation unchanged.

---

## 4. Workspace interaction — page_canvas.dart

### Existing implementation

- Clipped finite-page viewport and camera-controlled child.
- Page-space hit testing and reverse-list hit testing.
- One-finger empty-space pan.
- One-finger element movement.
- Bottom-right-only resize.
- Two-finger focal zoom/pan.
- A textEditing mode intended to delegate input to E2.
- Preview and final-commit callbacks.

### Blocking mismatches with approved requirements

1. **Question fields are transformable.** The widget receives generic CanvasElementGeometry values. It does not distinguish a question container from inner content. The old host passes all page elements, including type question, so question fields can be selected, moved and resized. This is prohibited.
2. **No owning-question boundary exists.** Movement/resize are clamped to the whole page, not the owning question's content bounds.
3. **No collision/non-overlap constraint exists.** Inner elements can be dragged over one another.
4. **No spacing/layout model exists.** The widget changes raw rectangles; it does not manage spacing between inner elements.
5. **Resize is incomplete.** Only the bottom-right handle exists; no complete handle or aspect-ratio policy exists.
6. **No stable element capability policy exists.** Only a generic locked boolean is available; the old host locks only PDF backgrounds.
7. **Cancellation is incomplete.** When a second pointer joins a move/resize, the widget previews the original rectangle but has no explicit cancel callback. The old host stores preview rectangles in a map and does not reliably remove a cancelled preview.
8. Pointer cancellation, page switch, mode switch and disposal need explicit rollback behavior.
9. The widget itself does not enforce question-container prohibition. Relying on the caller to omit question elements is not a sufficient safety boundary.
10. The 40-pixel resize hit radius and single handle have not been validated on the target handset.

### Required redesign

The final workspace API must receive only eligible inner elements, each associated with an immutable owning-question ID and allowed-operation policy. Every preview/commit must be validated against the owning question's content bounds and non-overlap policy. Question containers must never be exposed as draggable/resizable canvas elements.

A gesture transaction needs explicit begin, preview, commit and cancel semantics. A second pointer, pointer cancellation, page switch, mode switch or disposal must not accidentally commit or leave stale preview state.

**Decision:** Do not port page_canvas.dart as-is. Reuse camera/coordinate concepts and test scenarios while rebuilding interaction around question-owned inner content.

---

## 5. Editor host integration — exam_editor_page.dart

### Isolated E1 concepts

- Host-owned camera controller.
- Transient preview-rectangle map.
- Preview/commit callbacks.
- Page-sized canvas host.
- Switching to textEditing while the question editor owns input.

### Blocking issues

1. The old branch replaces the existing scroll/fit paper presentation with PageCanvas. It makes camera interaction active in the existing editor instead of adding the separately approved Workspace entry point.
2. It passes every page element to the canvas, including question containers.
3. _commitCanvasTransform writes any matching element rectangle through _setElements without validating type, owning-question bounds, overlap or allowed operations.
4. Preview state has no complete cancellation/rollback callback.
5. The old editor adds question-number/ID/grade mapping and _migrateLegacyQuestionGrades. That migration rewrites question side labels and clears the legacy grade list during editor initialization. This is unrelated to camera work and unsafe to transplant into current main.
6. It changes question-segment side-label assignment and template parameters for old grade-grid semantics.
7. It replaces the existing question-count path with a new ID-keyed grade-grid flow.
8. _canvasRect is a preview helper, but the host remains a generic page scene rather than a dedicated inner-content workspace.

### Safe integration direction

Keep the current main page presentation unchanged. Add the third Workspace action in the approved outer-page action row. The new route/surface owns camera and workspace state. It receives a read-only projection of the current page plus eligible inner content and sends validated commands back to the document owner. The fixed page view, template, grade grid, PDF path and settings flow remain outside the workspace camera.

**Decision:** No wholesale transplant. Reimplement host integration against current main and the approved workspace scope.

---

## 6. Document model and persistence — exam_document.dart

The old branch does not add a required camera field. Its substantive model changes are tied to grade/template work:

- Removes lowerStripQuestionLabel and lowerStripGradeLabel and their serialization fields.
- Changes default gradeTotalTitle from «المجموع» to «الدرجة الكلية».
- Adds copyWithQuestionGrades for the old editor's grade migration.
- Alters grade settings normalization.

These changes conflict with current main and accepted PR #3. They are not needed for camera state, selection, inner-element movement or resizing.

Current main already contains questionGroupId, segmentIndex and segmentCount for logical question fragments. Existing round-trip tests cover preservation of question-group identity. This is a starting point for question reordering without adding camera state to Schema v1.

**Decision:** Do not port the old model diff. Keep camera state transient. Future question ordering must preserve stable question identity and all serialized fields; schema changes require separate review.

---

## 7. Other changed production files

### exam_management_pages.dart

The old branch removes the two lower-strip settings fields and controls, removes questionCount/pageCount constructor parameters, and revises score-grid explanatory copy. These are unrelated to the workspace and regress current main behavior.

**Decision:** Exclude.

### exam_grade_grid.dart

The old branch changes column definitions, page capacity, ordinal labels, total/subtotal placement and grade lookup to new ID-keyed behavior. This is a broad score-grid change, not a camera dependency.

**Decision:** Exclude entirely. Do not copy individual hunks.

### exam_paper_template.dart

The old branch changes constructor inputs, score-grid data flow, language handling, grade labels and lower instruction-strip rendering. This file owns protected official template output.

**Decision:** Exclude entirely.

### Grade-related hunks in exam_editor_page.dart

The legacy grade migration and changed grade association across segments must be treated as a separate grade-system review, not bundled into E1.

**Decision:** Exclude from this port.

---

## 8. Tests and CI evidence

### Canvas tests

- test/page_coordinate_system_test.dart
- test/canvas_viewport_controller_test.dart
- test/page_canvas_test.dart

They cover coordinate round-trip, rectangle mapping, invalid zero scale, focal zoom, camera-only pan, scale bounds, basic selection, move, bottom-right resize, page-edge clamping, text-editing delegation and one pinch gesture.

They do not cover:

- question containers cannot be transformed;
- inner elements remain inside their owning question;
- non-overlap and spacing constraints;
- multiple inner elements and image placement;
- complete resize/capability policy;
- explicit cancel/rollback on second pointer, pointer cancel and page/mode changes;
- viewport rotation/resizing and fit commands;
- save/close/reopen of committed inner geometry;
- question reorder as a separate Question Management operation;
- grade/number/page reflow after reorder;
- PDF/template regression;
- physical Android interaction.

Reuse the useful test scenarios, but extend/rewrite them around the approved interaction API.

### Existing model tests

Current main already tests document round-trip and question continuation fragments sharing one logical identity. Preserve those tests and add narrowly scoped cases only after the final reorder data contract is designed.

### CI workflow

The old workflow changes the push branch list to include the research branch and carries generated Android scaffold/build steps. Do not transplant workflow changes as part of code porting. Review CI separately after the clean branch contains intended implementation and tests.

The old branch's successful CI proves only that its exact old-branch commit passed that workflow. It does not prove the clean branch, approved workspace constraints, handset behavior, persistence, PDF fidelity or owner acceptance.

---

## 9. Documentation discrepancies

1. The old E1 contract cites baseline f9262d2..., not current protected main baseline a1ba406....
2. It describes a generic single-element canvas where the host supplies any element rectangle. This conflicts with the question-container prohibition and question-owned inner-content constraints.
3. It describes a minimum foundation and leaves production behavior incomplete. It must not be represented as accepted E1.
4. The old handoff/roadmap contain branch/status assumptions that must be reconciled with current repository state and the owner-approved amendment.
5. The old contract contains literal escaped-newline artifacts in a few bullet lines; clean them when revising the document.

**Decision:** Update the E1 contract, execution checklist, roadmap and handoff only after reading their current main versions in full. Do not overwrite main documents with old-branch copies.

---

## 10. Safe next implementation sequence

1. Keep main unchanged and preserve the exclusions above.
2. Read current main versions of the E1 contract, checklist, roadmap and handoff in full; reconcile them with E1_WORKSPACE_SCOPE_AMENDMENT.md.
3. Define the final workspace adapter: eligible inner-element types, owning-question identity, bounds, overlap policy, capabilities, preview/commit/cancel.
4. Port/harden PageCoordinateSystem and the camera controller as isolated utilities, with tests.
5. Build the dedicated Workspace route/button without replacing the fixed paper presentation.
6. Implement question-scoped inner-element interaction; never pass question containers as transformable elements.
7. Implement question reorder only in Question Management, preserving stable logical question identity and atomic content/grade movement, then reflow numbering and page positions.
8. Add save/reopen, grade, template and PDF regression tests.
9. Run CI on the clean branch, then perform separate physical Android and PDF acceptance.
10. Obtain explicit owner approval before merging or closing E1.

**Final disposition:** Only the coordinate helper and camera-controller architecture are direct conceptual candidates. The generic canvas widget requires redesign. The old editor integration, model, settings, grade-grid and template diffs must not be transplanted. No implementation or acceptance status is implied by this review.
