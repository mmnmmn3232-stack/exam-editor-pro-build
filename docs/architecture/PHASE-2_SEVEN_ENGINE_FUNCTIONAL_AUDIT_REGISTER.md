# Phase 2 — Seven-Engine Functional Audit Register

**Branch:** `phase-2-engine-map`  
**Status:** Living audit register — in progress  
**Purpose:** Record the functional audit of E1–E7 using one consistent method. Each engine entry records responsibilities, three capability levels, completion criteria, acceptance tests, dependencies, ownership boundaries, evidence, and decisions requiring owner approval.

## 1. Governing rules

1. This register records audit findings; it does not itself approve production implementation, package adoption, schema migration, execution order, or a change to the currently recorded Phase 2 scope.
2. Distinguish **repository evidence**, **engineering assessment**, **proposed classification**, and **owner-approved decision**. Never present a proposal as an approved decision.
3. For every test, record separately whether it is specified, authored, executed in CI, manually verified, or verified on a physical Android device / PDF / printer.
4. A written test or PoC is not a passing test. Source inspection is not runtime evidence.
5. The three levels classify functional completeness, not implementation sequence. The relative order and timing of Levels 1 and 2 within Phase 2 remain undecided until the seven-engine dependency audit is complete.
6. Level 3 capabilities are assigned to Phase 3 for planning purposes, while their architectural requirements must be considered during Phase 2.
7. Preserve legacy schema and behavior. No silent reinterpretation, rescaling, or destructive migration.
8. Preserve the approved exam header and grading layout. No redesign or layout changes without explicit owner authorization.
9. Maintain the established ownership boundaries: E1–E7 are the seven content/interaction engines; Document Core is the sole final document-state acceptance authority; Command & History coordinates change/history; Persistence stores accepted state; PDF & Print is shared I/O/output; Page Flow is a cross-engine capability, not an eighth engine.

## 2. Standard audit record for each engine

Each engine entry must contain:

- Purpose and owned domain.
- Explicit responsibilities and exclusions.
- Level 1 — minimum integrated capability.
- Level 2 — complete foundational capability.
- Level 3 — advanced/future capability.
- Completion criteria for each level.
- Acceptance tests and evidence status.
- Dependencies: required inputs, outputs, blockers, and parallelizable work.
- Cross-engine boundaries and mutation/authority rules.
- Open technical decisions and risks.
- Audit disposition and owner approvals.

## 3. Audit status summary

| Engine | Audit status | Level 1 | Level 2 | Level 3 | Evidence / open items |
|---|---|---|---|---|---|
| E1 — Page & Canvas | Initial functional audit drafted; owner review pending | Proposed | Proposed | Proposed for Phase 3 | Coordinate/unit/precision and PDF/text boundaries remain open; test execution evidence must be verified |
| E2 — Text | Pending detailed audit | Pending | Pending | Pending | Research and RTL/PDF shaping addendum exist; contracts and evidence require reconciliation |
| E3 — Mathematics & Matrix | Pending | Pending | Pending | Pending | Candidate research exists; runtime PoC gate remains |
| E4 — Geometry | Pending | Pending | Pending | Pending | Research and intersection test matrix exist; robustness and SDK gates remain |
| E5 — Chemistry | Pending | Pending | Pending | Pending | Research and bounded WebView PoC gate remain |
| E6 — Assets | Pending | Pending | Pending | Pending | ID-based lifecycle contract exists; device/backup/restore evidence remains |
| E7 — Exam & Question | Pending | Pending | Pending | Pending | Typed domain model, legacy compatibility, question/page-flow contracts require audit |

---

# 4. E1 — Page & Canvas Engine

**Audit disposition:** Initial functional decomposition drafted. Not yet approved as a final engine closure definition.

## 4.1 Purpose and owned responsibilities

E1 owns the page workspace and visual interaction infrastructure:

- Page workspace and page-scene presentation.
- Page-space interaction frame and transforms to/from viewport.
- Viewport camera: zoom, pan, focal zoom, centering and bounds.
- Pointer conversion and interaction routing.
- Hit testing and selection interaction.
- Generic move/resize/transform orchestration for hosted elements, subject to each element domain's rules.
- Selection overlays, transform handles, guides and snapping orchestration.
- Scene rendering coordination, layer ordering, redraw invalidation and viewport culling.
- Multi-page visual presentation and page-boundary constraints.

E1 does **not** own question semantics, text shaping/editing, mathematical or chemical semantics, geometric construction semantics, asset identity/lifecycle, canonical document acceptance, persistence, or PDF output.

## 4.2 Level 1 — Minimum E1

**Target phase:** Phase 2 (proposed functional classification).

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Page Workspace | Display a finite page and its workspace | Page bounds and visible workspace are deterministic |
| Page Geometry | Use page-local geometry independently of screen dimensions | Element coordinates do not depend on device density, viewport size or zoom |
| Coordinate Transform | Convert page-space and viewport points | Forward/inverse round-trip meets an approved tolerance |
| Viewport Camera | Zoom, pan, center and reset view | Camera operations do not mutate document geometry |
| Focal Zoom | Zoom around a selected focal point | The focal point remains visually anchored within the approved tolerance |
| Basic Hit Testing | Resolve pointer position to the intended element | Correct target is selected under overlap and z-order rules |
| Single Selection | Select and clear one element | Selection state is deterministic and separate from document content |
| Interaction Routing | Route gestures to the owning interaction mode/engine | No conflicting gesture ownership or accidental text/shape edits |
| Move | Preview and move an element | Preview is transient; one accepted change is committed at gesture completion |
| Resize | Resize an element under its domain constraints | Result respects element-specific sizing rules and bounds |
| Scene Rendering | Render page content and editor overlays | Rendering reflects accepted document state plus transient UI state |
| Document Integration | Submit changes through shared change/document authority | E1 does not write directly to persistence or bypass Document Core |
| Commit / Cancel | Accept or discard an interaction | Cancel leaves no partial document mutation |
| Multi-page Presentation | Display/navigate a set of pages | Page identities and page-local coordinates remain isolated |

### Level 1 acceptance tests

- Coordinate forward/inverse round-trip at multiple camera scales and translations.
- Focal zoom invariant at center and off-center focal points.
- Pan/zoom leaves serialized document geometry unchanged.
- Hit testing under overlapping elements and defined z-order.
- Move preview followed by exactly one committed logical change.
- Cancel during move/resize restores the original state.
- Resize respects element-specific constraints.
- Gesture routing does not steal active text editing or specialized engine gestures.
- Multi-page display preserves page identity and local coordinate isolation.
- Save/reopen preserves accepted positions and sizes.
- Boundary tests for page edges, negative/out-of-page values, and finite numeric values according to the approved document policy.

## 4.3 Level 2 — Full E1 Foundation

**Target phase:** Phase 2 (proposed functional classification).

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Multi-selection | Select multiple independent elements | Stable element identities; no flattening or loss of per-element semantics |
| Marquee Selection | Select by dragged rectangle | Explicit containment/intersection policy; deterministic results |
| Transform Handles | Expose resize/transform affordances | Screen-usable handles across supported zoom levels |
| Selection Bounds | Compute selected-set bounds | Bounds update correctly after selection and transform changes |
| Alignment | Align elements to page or peer references | Explicit alignment anchors and deterministic results |
| Snapping | Snap to page/element guides | Stable snap behavior without oscillation |
| Alignment Guides | Display alignment feedback | Guides correspond to actual snap/alignment constraints |
| Z-order Operations | Change or resolve visual order | Deterministic ordering; semantics preserved in document state |
| Lock / Unlock | Prevent accidental transforms | Locked elements cannot be moved/resized by ordinary gestures |
| Gesture Arbitration | Resolve competing gesture claims | Defined priority, cancellation and handoff rules |
| Camera Bounds | Constrain camera navigation | Usable page access without losing the workspace |
| Repaint Invalidation | Redraw only affected regions/layers where feasible | No stale pixels; avoid unnecessary full-scene redraw |
| Viewport Culling | Avoid painting irrelevant off-screen content | Visual correctness retained while reducing unnecessary work |
| Multi-page Scene Management | Manage visible pages in a larger workspace | Page virtualization/visibility policy does not lose document state |
| Touch Ergonomics | Keep interaction targets usable | Handle and target sizes remain usable across zoom levels |
| Accessibility | Provide accessible alternatives and semantics | Core selection/navigation actions are not exclusively gesture-dependent |
| Renderer Separation | Separate content and editor-only overlays | Selection/handles do not contaminate canonical content or PDF output |
| Cache Invalidation | Manage derived render/layout caches | Any relevant document/font/asset change invalidates stale cache entries |

### Level 2 acceptance tests

- Group selection and group movement preserve element identities and relative offsets.
- Marquee selection tests both containment and intersection policies.
- Multi-element resize preserves each element's domain constraints.
- Handles remain usable at minimum/maximum supported zoom.
- Snapping and guides remain stable across zoom levels and page offsets.
- Z-order and overlap hit testing agree.
- Locked elements cannot be changed by drag/resize while permitted selection behavior remains consistent.
- Gesture arbitration tests text caret, text selection, canvas pan, handles, and specialized engine gestures.
- Culling does not omit content at viewport boundaries.
- Invalidation tests ensure changed content is repainted and unchanged layers are not needlessly rebuilt.
- Accessibility tests cover navigation and core actions without drag-only interaction.
- Android performance tests record frame timing, memory, and behavior on representative low/mid-range devices.

## 4.4 Level 3 — Advanced E1

**Target phase:** Phase 3; architecture must not preclude these capabilities.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Lasso Selection | Freeform region selection | Correct results under the approved path/element intersection policy |
| Rotation | Rotate supported elements | Stable center, angle and geometry semantics |
| Advanced Group Transform | Complex group transforms | Preserve identities and element-specific semantics |
| Advanced Scene Tools | Additional editing tools | Extend interaction modes without violating engine boundaries |
| Large Scene Optimization | Scale to large documents | Measured performance target on representative large scenes |
| Advanced Spatial Indexing | Accelerate spatial queries | Faster hit testing without false positives/negatives |
| Advanced Cache Strategy | Optimize derived rendering/layout | No stale content; measurable resource/performance benefit |
| Advanced Interaction Modes | Specialized editing modes | Extensible routing and cancellation contracts |

### Level 3 acceptance tests

- Lasso tests for containment, crossing and overlapping geometry.
- Rotation round-trip and center-preservation tests.
- Group-transform tests preserving domain semantics.
- Stress tests on large page/element counts.
- Before/after performance measurements for indexing and caching.
- Regression tests proving advanced modes do not break Level 1/2 interaction behavior.

## 4.5 E1 cross-engine boundaries

| Concern | Owner / boundary |
|---|---|
| Question identity, grouping, marks, numbering | E7 |
| Text source, shaping, caret, selection, text metrics | E2 |
| Math and matrix semantics | E3 |
| Geometry construction and mathematical predicates | E4 |
| Chemical notation semantics | E5 |
| Asset identity, payload and lifecycle | E6 |
| Canonical document state and final acceptance | Document Core |
| Change/history lifecycle | Command & History |
| Durable storage | Persistence |
| PDF page output and print | PDF & Print |

E1 may host, display, select, and route interactions for peer-engine content. It must not take ownership of that content's semantics or write directly into peer-engine state.

## 4.6 E1 open decisions and risks

- Coordinate origin and axis direction (P1) require cross-engine approval and source-path verification.
- Canonical page unit (P2) is open. PDF points must not be adopted or migrated without compatibility evidence.
- Legacy preservation (P3) is a non-destructive invariant: schema-v1 values must not be silently reinterpreted or rescaled.
- Mathematical angle frame (P4) and arc serialization (P5) are primarily geometry contracts, but E1 must consume declared frames consistently.
- Numeric precision and rounding (P6) require tested bounds; do not round intermediate pointer/camera transforms.
- Text metrics conversion (P7) requires E1/E2/PDF agreement.
- PDF page mapping (P8) is a PDF & Print responsibility; editor viewport/camera must never define exported page geometry.
- Multi-page visual presentation belongs to E1, while question continuity and pagination semantics are shared with E7/E2 and accepted by Document Core.
- Performance requirements apply to Levels 1 and 2; advanced large-scene optimization belongs to Level 3.

## 4.7 E1 audit conclusion

The three-level decomposition is a **proposed audit classification**:

- Level 1: minimum integrated page/camera/coordinate/interaction/rendering path.
- Level 2: complete foundational selection, transformation, gesture, rendering, accessibility and performance capabilities.
- Level 3: advanced editing and large-scene capabilities, targeted to Phase 3.

The Level 1/2 split, exact feature list, and closure criteria remain subject to owner review. The timing/order of Levels 1 and 2 is intentionally undecided. This audit entry does not change the previously recorded Phase 2 scope decision or approve production implementation.

---

# 5. E2 — Text Engine

**Audit status:** Pending detailed functional audit.  
**Repository research baseline:** `PHASE-2_TEXT_ENGINE_RESEARCH.md` and `PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`.

This entry will be completed after the detailed E2 audit and owner review. It must cover text source/model ownership, paragraph and run semantics, Arabic/RTL and Unicode bidi behavior, editing/caret/selection/IME, formatting, layout and measurement, fonts, persistence/migration, pagination inputs, PDF shaping/output, and boundaries with E1, E7, Document Core and PDF & Print.

---

# 6. E3 — Mathematics & Matrix Engine

**Audit status:** Pending detailed functional audit.

Required audit dimensions: mathematical source representation, expression editing, matrix construction and operations, rendering/measurement, WebView boundary, offline operation, persistence/recovery, accessibility, PDF output, and E1/E2/E7/Document Core integration.

# 7. E4 — Geometry Engine

**Audit status:** Pending detailed functional audit.

Required audit dimensions: semantic geometry entities, construction operations, topology/intersection predicates, numerical robustness, constraints and measurements, local coordinate frames, editing/preview/commit, rendering, persistence, and boundaries with E1, E3, Document Core and PDF & Print.

# 8. E5 — Chemistry Engine

**Audit status:** Pending detailed functional audit.

Required audit dimensions: chemical notation and structured representation, formula/molecular editing, rendering and measurement, WebView boundary, offline assets, persistence/recovery, validation, PDF output, and E1/E2/E7/Document Core integration.

# 9. E6 — Assets Engine

**Audit status:** Pending detailed functional audit.

Required audit dimensions: stable asset identity, import/decode, payload integrity, managed storage, references, lifecycle operations, duplicate handling, atomicity/consistency, offline portability, backup/restore, cleanup/orphan detection, rendering resolution, and boundaries with Document Core, Persistence, PDF & Print and all referencing engines.

# 10. E7 — Exam & Question Engine

**Audit status:** Pending detailed functional audit.

Required audit dimensions: exam/question semantics, typed question model, question identity/grouping/order, marks and numbering, components/options/subquestions, page-flow rules, multi-version relationships, legacy adapters, persistence, and boundaries with E1, E2, E6, Document Core and PDF & Print.

---

# 11. Cross-engine audit completion checklist

- [ ] All seven engine responsibilities and exclusions are explicit.
- [ ] Each engine has three capability levels with completion criteria.
- [ ] Acceptance tests distinguish specified, authored, executed and device-verified evidence.
- [ ] Dependencies identify required inputs, outputs, blockers and parallelizable work.
- [ ] No engine takes ownership of another engine's domain semantics.
- [ ] Document Core remains the sole final document-state acceptance authority.
- [ ] Command & History coordinates the logical change/history lifecycle.
- [ ] Persistence remains storage, not semantic validation.
- [ ] E6 retains asset-domain ownership and lifecycle responsibility.
- [ ] PDF & Print remains shared I/O/output, independent of editor viewport.
- [ ] Page Flow remains a coordinated capability across E7, E2 and E1, not an eighth engine.
- [ ] Legacy schema compatibility and non-destructive preservation are covered.
- [ ] Future Phase 3 requirements are architecturally accounted for without being implemented prematurely.
- [ ] Open decisions, risks and owner approvals are recorded.
- [ ] The final dependency/order proposal is produced only after all engine audits are complete.

## 12. Change log

| Entry | Change |
|---|---|
| Initial | Created the unified E1–E7 functional audit register; recorded the initial E1 three-level audit decomposition; reserved structured entries for E2–E7. |
