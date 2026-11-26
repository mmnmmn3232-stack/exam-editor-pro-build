# E1 Workspace Interaction Contract — Engineering Review

**Status:** REVIEW COMPLETE — NO BLOCKING CONTRADICTION FOUND; DETAILING REQUIRED BEFORE PRODUCTION IMPLEMENTATION  
**Reviewed branch:** `feature/e1-workspace-clean`  
**Reviewed contract:** `docs/project/E1_WORKSPACE_INTERACTION_CONTRACT.md`  
**Related scope authority:** `docs/project/E1_WORKSPACE_SCOPE_AMENDMENT.md`  
**Review date:** 2026-11-26

---

## 1. Review decision

The current E1 Workspace Interaction Contract is consistent with the owner-approved E1 scope amendment and the Phase 2 / Phase 2.5 / Phase 3 boundary.

No blocking contradiction was found in the reviewed contract. Its principal invariants are internally consistent:

- canonical document geometry is distinct from transient viewport/camera state;
- question containers and fixed paper regions are not transformable workspace objects;
- eligible inner content is constrained by both the questions-region boundary and its immutable owning-question boundary;
- question reordering remains exclusive to Question Management and moves a complete semantic question;
- image-element identity is distinct from E6 asset identity;
- image import is separated from image manipulation;
- image editing uses explicit lock/edit/confirm/cancel behavior;
- E1, E6, E7, layout, and PDF & Print retain separate responsibilities;
- full production E1/E6 work remains in Phase 3; the Phase 2 minimum is not expanded;
- no legacy UI/code is authorized for direct port.

The contract is therefore retained as the governing interaction contract. It should not be replaced or broadened.

## 2. Cross-document consistency

| Review area | Result | Finding |
|---|---|---|
| Owner-approved E1 scope | PASS | The contract implements the scope amendment's fixed regions, question ownership, inner-content-only interaction, and separate question-reordering surface. |
| Image clarification | PASS | Photo Picker, separate camera flow, independent image elements, stable owner, lock/edit behavior, and E6 asset separation agree with Amendment Section 11. |
| Phase 2 boundary | PASS | The contract explicitly excludes full production image import/editing from Phase 2 minimum delivery. |
| Phase 2.5 / Phase 3 sequence | PASS | Full production E1/E6 remains Phase 3 work; no phase transition is implied by documenting this contract. |
| Shared document ownership | PASS | The contract does not authorize undocumented cross-engine writes or reinterpretation of Schema v1. |
| PDF & Print | PASS | PDF consumes managed asset references and canonical document state, not transient viewport or preview state. |
| Legacy branch | PASS | Old behavior is a reference only; direct code/UI port is not authorized. |

## 3. Gaps that must be resolved before implementation

The current contract correctly defines broad invariants, but does not yet provide a complete type-level interaction policy. The following are specification gaps, not evidence of a defect in existing production code.

### 3.1 Element type registry and capabilities

The phrase "eligible inner content elements" is not a sufficient implementation contract. E1 needs an explicit allowlist and a per-type capability declaration. Without it, a generic drag/resize layer could accidentally transform semantic structures owned by E2–E7.

**Resolution:** define the allowlisted top-level inner-element types and declare selection, movement, generic resize, edit-mode, and internal-structure ownership separately for each type.

### 3.2 Identity and ownership invariants

The existing contract requires stable identity and immutable `ownerQuestionId`, but a type-level contract must also define uniqueness, lifetime, parent/child treatment, and what happens when an element is deleted or its owning question is reordered/deleted.

**Resolution:** define stable top-level element identity, immutable ownership, semantic-child identity ownership, and atomic question-level lifecycle rules. E1 must never reassign ownership as a side effect of geometry manipulation.

### 3.3 Preview/commit/cancel transaction semantics

The image-specific workflow is clear, but other eligible elements need the same transaction guarantees. The contract should specify whether preview mutates canonical state, how stale document versions are handled, and what happens if commit validation fails.

**Resolution:** preview is transient and non-persistent; commit revalidates the complete proposed state and applies one atomic command; cancel discards the proposal; failed/stale commit leaves canonical state unchanged.

### 3.4 Collision semantics

"Must not overlap" needs a deterministic interpretation. It must distinguish top-level sibling elements from internal primitives/cells that belong to one semantic element, define edge contact, and define behavior for invalid proposals.

**Resolution:** collision checks apply between distinct top-level sibling elements in the same owning question. Internal structures remain owned by their semantic engine. Edge contact is allowed; positive-area intersection is a collision. Invalid proposals are rejected while retaining the last valid preview; no silent auto-resize, ownership transfer, z-order workaround, or partial commit.

## 4. Explicitly deferred to the next design step

The following are intentionally not designed in this review:

- canonical coordinate units and page-space normalization;
- page-to-viewport and inverse transforms;
- camera zoom/pan/focal-point mathematics;
- pan clamping and fit algorithms;
- camera gesture arbitration details;
- camera-specific test harness and numeric tolerances.

These belong to the subsequent coordinate-system and camera contract. This review does not pre-empt that work.

## 5. Implementation and scope controls

This review authorizes documentation clarification only. It does not authorize:

- production code or UI changes;
- changes to the official template, header, grade grid, footer, or fixed total placement;
- question-container movement/resizing;
- question reordering on the workspace canvas;
- Schema v1 changes or legacy-coordinate reinterpretation;
- changes to Phase 2 or Phase 3 roadmaps;
- CI workflow changes, CI runs, PR merge, or changes to `main`;
- direct port of old repository UI or implementation.

## 6. Review conclusion

**Review disposition: ACCEPT THE EXISTING INTERACTION CONTRACT WITH A REQUIRED COMPANION ELEMENT CONTRACT.**

The companion contract is `docs/project/E1_INTERNAL_ELEMENT_CONTRACT.md`. It supplies the missing type registry, capability matrix, ownership rules, interaction transaction, and collision policy. It is subordinate to the owner-approved scope amendment and supplements—not replaces—the existing interaction contract.

The next independent design work after the element contract is approved is the coordinate-system and camera contract, followed by isolated tests for those mathematical transforms. Element interaction implementation remains subject to the approved phase gate.
