# Phase 2 — Seven-Engine Functional Audit Register

**Branch:** `phase-2-engine-map`  
**Status:** Living audit register — current engine dispositions reconciled; E7 and shared-system audit/evidence work remain open  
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

10. **Owner-approved audit objective and mandatory stopping rule (2026-11-30):** The purpose of the shared-system and engine audits is to define precisely what must be implemented at each maturity level, who owns it, what it depends on, what can proceed in parallel, and how completion will be accepted—so the project can establish a correct level-based execution order. The audit is not an open-ended effort to maximize documentation or evidence volume. Stop expanding an individual audit once its material implementation scope, contracts/invariants, accountable ownership, current supported gap, dependencies, parallelization constraints, and acceptance evidence are sufficiently defined for a reliable implementation breakdown. Continue investigating an unresolved point only when its resolution could change implementation scope, level placement, ownership, contract/invariant, dependency or sequencing, or acceptance criteria. Otherwise record it as a bounded open item with its impact and owner, and defer it to the appropriate design or verification gate. Missing executed tests, CI, APK/device checks, PDF/print runs, runtime observations, historical production samples, owner evidence responses, or final production acceptance do not independently block execution-planning readiness; they remain due at the applicable later gate unless their absence prevents a reliable planning decision. Reconcile counts and traceability gaps only as far as needed for a trustworthy requirement-to-contract-to-owner crosswalk. Reaching audit sufficiency is not technical closure, level completion, implementation approval, or production acceptance.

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

| Engine | Current functional-specification / audit disposition | Level 1 | Level 2 | Level 3 | Implementation / evidence boundary |
|---|---|---|---|---|---|
| E1 — Page & Canvas | Owner-reviewed and approved baseline; preserve as ready. No E1 specification edits or re-audit are part of this status correction. | Approved baseline | Approved baseline | Approved Phase 3 baseline | Production integration, remaining source gaps, executable tests and Android/PDF/print acceptance remain separate implementation/evidence work. |
| E2 — Text | Owner-reviewed and approved baseline; preserve as ready. No E2 specification edits or re-audit are part of this status correction. | Approved baseline | Approved baseline | Approved Phase 3 baseline | Production integration, rich-text/RTL details, executable tests and Android/PDF acceptance remain separate implementation/evidence work. |
| E3 — Mathematics & Matrix | Owner-reviewed and approved three-level specification baseline; preserve as ready. Technology decisions such as CAS remain deferred to the designated evaluation gate. | Approved baseline | Approved baseline | Approved Phase 3 baseline | Integrated authoring, typed models, matrix behavior, renderer/output integration and execution evidence remain open implementation/evidence work. |
| E4 — Geometry | Owner-reviewed and approved three-level specification baseline; preserve as ready. | Approved baseline | Approved baseline | Approved Phase 3 baseline | Integrated dynamic 2D construction, constraints, measurements, robust predicates, vector output and execution evidence remain open implementation/evidence work. |
| E5 — Chemistry | Functional/specification audit CLOSED (2026-11-30); implementation and evidence remain OPEN. | Approved | Approved | Approved | C1–C4/F1–F4 specification and traceability closure is not implementation closure; curriculum, integration, device/PDF/print and execution gates remain open. |
| E6 — Assets | Functional/specification audit CLOSED (2026-11-30); implementation and evidence remain OPEN. | Approved | Approved | Approved | ID-based lifecycle specification is approved; production remains path-based in the inspected source, so registry, managed import, migration, retention and restore-integrity work remain open. |
| E7 — Exam & Question | Detailed functional audit OPEN. Owner-approved product requirements are recorded in §13; final L1/L2/L3 allocation and remaining detailed decisions are not yet approved. | Proposed | Proposed | Proposed | Typed production model, mixed-content/media lifecycle, marks/numbering, integration and execution/device/PDF evidence remain open. |

### Shared-system audit track (separate from the seven engines)

The following five systems are cross-engine architecture responsibilities, not additional engines. Their source-level audit is recorded independently in §14 and remains open for full requirement/level/test traceability:

| Shared system | Current audit disposition | Required closure evidence |
|---|---|---|
| Document Core | Basic serializable model; canonical typed acceptance authority not evidenced | Approved invariants, typed-content contracts, stable IDs, validation/acceptance and migration trace |
| Command & History | Shared production mutation lifecycle not evidenced | Command dispatch, reversible mutations, undo/redo, commit/cancel and import/restore integration trace |
| Persistence | SQLite storage present; transactional accepted-state lifecycle incomplete | Versioned migrations, atomic document/asset writes, recovery and revision evidence |
| Page Flow | Legacy question-only reflow; one segment per question | Cross-engine flow contract, text measurement, logical fragments, overflow and multi-page acceptance evidence |
| PDF & Print | Raster export and print hand-off present | Canonical renderer, physical page mapping, semantic/vector output, asset resolution and print fidelity evidence |

This track is mandatory for Phase 2 closure. It does not create engines E8–E12 and does not authorize implementation.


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

**Audit status:** Detailed functional decomposition drafted; three specific owner decisions approved; full audit classification and evidence closure remain pending.  
**Repository research baseline:** `PHASE-2_TEXT_ENGINE_RESEARCH.md` and `PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`.

## 5.1 Purpose and owned responsibilities

E2 owns the editable text source and text-domain behavior:

- Text source representation and structured text blocks/paragraphs.
- Paragraph direction and Unicode bidirectional behavior.
- Arabic shaping, diacritics, punctuation and kashida behavior.
- Text runs and inline style semantics, within approved requirements.
- Editing operations, caret, selection, clipboard and IME composition.
- Typography, font resolution and fallback.
- Constrained layout, line wrapping, line metrics and measurement.
- Text serialization/version compatibility and renderer-facing output.
- Text layout information consumed by E1 and Page Flow.
- Canonical text source/metadata consumed by the PDF & Print output adapter.

E2 does **not** own page coordinates or camera state, question identity/numbering/marks, math or chemistry semantics, final document acceptance, persistence, or PDF file generation.

## 5.2 Level 1 — Minimum E2

**Proposed audit classification:** minimum integrated text source, rendering, editing, measurement and round-trip capability. Its classification does not by itself authorize production implementation beyond the currently recorded Phase 2 scope.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Text Source | Maintain editable source independent of widgets/images | Source is structured and recoverable; rendered pixels are never canonical text |
| Arabic Rendering | Render Arabic with correct contextual shaping | Arabic letters connect and marks remain visually correct on the shared corpus |
| English Rendering | Render LTR content | English content and paragraph direction remain correct |
| Paragraph Direction | Carry explicit, stable direction metadata | Direction is not inferred from current keyboard state and does not silently change during editing |
| Mixed-script Rendering | Handle Arabic, Latin, numerals, punctuation and symbols | Mixed content is displayed without unintended reordering |
| Basic Editing | Insert, delete and replace text | Editing changes source predictably |
| Caret Navigation | Navigate text in RTL/LTR content | Logical movement and visual caret placement are verified at script boundaries |
| Basic Selection | Select text ranges | Selected source range matches the intended visible content |
| IME Composition | Support keyboard composition | Composing text is not lost, duplicated or prematurely reordered |
| Constrained Layout | Lay out text within a supplied width | Layout is deterministic for the same source, style, font and constraints |
| Line Wrapping | Break lines under defined rules | No clipping or unexpected overflow in the validation corpus |
| Text Metrics | Return layout bounds and line information | E1 receives stable dimensions/metrics in a declared unit |
| Font Resolution | Resolve configured and fallback fonts | Missing glyphs follow a documented fallback policy |
| Save / Restore | Serialize and restore text source | Round-trip preserves text, direction and supported styles |
| Legacy Adapter | Read existing Schema v1 text elements | Legacy values and meaning remain unchanged; no implicit migration |
| Rendering Contract | Expose renderable layout/source to E1 | E1 consumes text output without taking ownership of shaping or text semantics |

### Level 1 acceptance tests

- Arabic paragraph with punctuation and Arabic diacritics.
- English-only paragraph within an Arabic exam.
- Mixed Arabic/English terms, Latin equations, Arabic-Indic and Latin numerals.
- Neutral-leading content such as brackets, quotation marks and numbers.
- Narrow-column wrapping and long paragraphs.
- Caret navigation, selection extension, delete/backspace and paste at RTL/LTR boundaries.
- Keyboard language switching and IME composition.
- Save/reopen with stable text and paragraph direction.
- Repeated measurement of identical input produces stable line count, bounds and metrics.
- Camera zoom/pan in E1 does not change text source or text layout constraints.
- Legacy Schema v1 fixtures remain readable and are not silently reinterpreted.

## 5.3 Level 2 — Full E2 Foundation

**Proposed audit classification:** complete foundational text model, editing contracts, typography and cross-renderer handoff. This is not approval of a full rich-text product editor or a package selection.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Structured Text Blocks | Represent paragraphs and their stable metadata | Block identity/order and paragraph attributes are explicit |
| Text Run Contract | Define inline run boundaries and semantics | Runs can represent only approved styles/features without making a renderer the canonical model |
| Inline Style Mapping | Map approved styles to ranges | A style change affects only its intended range |
| Advanced Bidi | Handle nested/adjacent RTL and LTR runs | Ordering and caret/selection behavior pass the shared mixed-script corpus |
| Diacritics | Preserve Arabic marks through edit/layout/serialization | Marks are not dropped or detached by supported operations |
| Kashida | Define and verify approved kashida behavior | No broken joins, field-boundary corruption or unintended source mutation |
| Font Fallback | Resolve Arabic/Latin glyph coverage | Fallback is deterministic and does not silently substitute incompatible metrics |
| Line Metrics | Return line height, baseline and line bounds | Metrics are explicit and consistent for consumers |
| Deterministic Measurement | Stabilize layout inputs and results | Same source/font/style/width/engine version yields repeatable layout within declared tolerance |
| Editing Commands | Express changes as structured operations | Edits integrate with Command & History rather than ad hoc persistence writes |
| Selection-aware Formatting | Apply formatting to selected ranges | Unselected source remains unchanged |
| Clipboard & Paste | Define paste normalization and formatting policy | Mixed scripts and supported styles survive according to an explicit policy |
| Composition Safety | Protect active IME composition | Composition, commit and cancellation do not corrupt source or selection |
| Page-flow Inputs | Supply text dimensions and break information | E7/Page Flow can paginate without owning text measurement |
| Versioned Text Contract | Evolve text data safely | New block/run representation is versioned and Schema v1 remains readable |
| Renderer Separation | Separate canonical source from screen/PDF renderers | Renderer changes do not require replacing canonical text data |
| PDF Source Contract | Supply the same source metadata to PDF output | Direction, runs, font choices and style semantics are not reconstructed from a screenshot |

### Level 2 acceptance tests

- Nested Arabic–Latin–Arabic runs with punctuation, brackets and operators.
- Diacritics and kashida under editing, wrapping and round-trip.
- Inline style range changes preserve adjacent and unselected content.
- Undo/redo across insert, delete, replace and supported formatting operations.
- Paste tests from plain text and rich-text sources under a documented normalization policy.
- Actual bundled Arabic/Latin fonts and fallback paths.
- Repeated layout tests across supported widths and font sizes.
- Save/reopen and version-adapter tests for structured blocks/runs.
- E1 consumes measured bounds without modifying text source.
- E7/Page Flow consumes text measurements without duplicating text shaping logic.
- PDF renderer consumes the canonical text source and metadata, not the editor viewport capture.
- Preview/PDF comparison records line breaks, baselines, clipping and metric deltas.

## 5.4 Level 3 — Advanced E2

**Target phase:** Phase 3. Architectural groundwork and acceptance implications must be recorded during Phase 2.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Character / Span Enlargement | Independently size a character or selected span | Selected range changes size without changing unrelated runs |
| Advanced Rich Editing | Add advanced formatting supported by product requirements | Formatting model remains versioned and renderer-independent |
| Contextual Formatting UI | Provide selection-aware editing controls | Toolbar actions target the exact selected range |
| Rich Clipboard | Preserve supported rich content across copy/paste | Round-trip behavior is deterministic and documented |
| Advanced Typography | Add extended typographic controls | Layout and output remain stable under supported combinations |
| Complex Text Editing | Support complex mixed-script editing workflows | Cursor, selection, composition and serialization remain correct |
| Long-document Optimization | Optimize large multi-paragraph content | Measured memory and latency targets are met |
| Advanced Font Management | Expand font resolution/embedding behavior | Font licensing, fallback and PDF embedding are verified |

### Level 3 acceptance tests

- Enlarge a selected Arabic character/span inside mixed Arabic/Latin text.
- Verify shaping, diacritics, wrapping and neighboring runs after enlargement.
- Save/reopen with independent span sizing preserved.
- Undo/redo and selection/caret behavior after range formatting.
- Long-document stress tests and measured memory/latency.
- PDF/print comparison for mixed sizes and font fallback.

## 5.5 E2 cross-engine boundaries

| Concern | Owner / boundary |
|---|---|
| Page frame, coordinates, camera, selection of page elements | E1 |
| Question identity, grouping, order, marks and numbering | E7 |
| Math and matrix semantics | E3 |
| Geometry semantics | E4 |
| Chemistry semantics | E5 |
| Asset identity and lifecycle | E6 |
| Canonical document state and final acceptance | Document Core |
| Logical edit/history coordination | Command & History |
| Durable storage | Persistence |
| PDF file generation, page boxes and print | PDF & Print |

### E2 ↔ E1

- E2 owns text source, shaping, editing and measurement.
- E1 owns placement in page-space, camera, pointer routing and page-scene presentation.
- E2 returns measured layout/bounds under explicit constraints; E1 must not reshape text or infer text semantics.
- Zoom and pan are transient E1 state and must not mutate E2 source or persisted typography.
- E1 selection of a text element is distinct from E2 caret/range selection inside that text.

### E2 ↔ Document Core

- E2 owns text-domain validity and the meaning of text blocks/runs.
- Document Core owns document-wide invariants and final acceptance of the candidate document state.
- E2 must submit changes through the shared change lifecycle; it must not write directly to SQLite.
- Schema v1 remains readable and its values are not silently reinterpreted.
- Any richer text representation requires a versioned, non-destructive compatibility path.

### E2 ↔ PDF & Print

- E2 provides canonical source, paragraph direction, runs, style/font metadata and layout-relevant information.
- PDF & Print owns PDF page construction, output mapping, font embedding, export and print mechanics.
- Screen and PDF renderers may differ internally but must consume the same canonical text semantics.
- A correct Flutter preview does not prove PDF shaping, extraction, selectable text, font embedding or print fidelity.
- Raster capture is not evidence of vector/selectable text fidelity and must not become the default workaround for shaping problems.

### E2 ↔ E7 / Page Flow

- E7 owns question semantics and pagination rules.
- E2 owns text measurement and break-relevant layout data.
- E1 owns page constraints and page-space placement.
- Page Flow coordinates these contributions; Document Core accepts the resulting document state.
- E7 must not duplicate E2 shaping/measurement logic, and E2 must not decide question identity or marks.

## 5.6 E2 requirements and open decisions

The research note records the following alignment with Requirements v1.2:

| Requirement | Recorded status | Audit implication |
|---|---|---|
| REQ-TEXT-001 Arabic | Approved | Arabic/RTL behavior must be validated |
| REQ-TEXT-002 English | Approved | LTR support must be validated |
| REQ-TEXT-003 independent formatting | Proposed | Do not treat as an approved production schema requirement without owner confirmation |
| REQ-TEXT-004 Unicode Bidi/HarfBuzz study | Proposed | Research/PoC only; no dependency implied |
| REQ-TEXT-005 partial text enlargement | Approved | Contract and acceptance implications must be prepared; feature implementation is Level 3 |
| REQ-TEXT-006 Arabic kashida | Approved — verify | Define allowed behavior and prove glyph-connection/field-boundary safety |

Open technical decisions:

1. Define whether paragraph direction is persisted per paragraph/text block and how new paragraphs receive deterministic initial direction.
2. Define the minimum versioned TextBlock/TextRun model required by approved features.
3. Keep Flutter native `Text`, `TextSpan`/`RichText`, `TextPainter` and `EditableText` as the baseline candidate; no claim that these alone provide a complete rich-text editor.
4. Keep Flutter Quill/Delta as a conditional challenger only if native editing requirements justify its cost. If evaluated or adopted, isolate it behind an adapter; Delta must not become the global canonical exam document.
5. Evaluate `pdf_text_shaper` as a PDF shaping PoC candidate only. Verify Dart/Flutter SDK compatibility, native FFI lifecycle, license, font requirements, offline behavior, file size, bidi limits and extraction/search behavior.
6. Do not adopt `arabic_pdf_fixer` or another wrapper without independent source, license, SDK, maintenance and output review.
7. Define acceptable preview/PDF line-break and metric tolerances using the same corpus.
8. Preserve Schema v1 and avoid implicit migration or reinterpretation.

## 5.7 E2 evidence status and audit conclusion

- The research branch contains `test/engine_poc/text_rtl_poc_test.dart` for Arabic/mixed-script wrapping, styled spans and editable text.
- The research note records CI run `44625494862` passing for a specific branch commit `7b0be7bc406f83fd877bd1ae4941263f48fb625c`. This is evidence for that exact commit and CI workflow, not physical Android cursor/IME validation, PDF parity, print acceptance, or proof that the same PoC is present on the production/main branch.
- No physical Android editing/IME acceptance, PDF shaping parity, font embedding/extraction or physical print evidence is established by the cited research.
- No text editor dependency or PDF shaping dependency is approved by the research notes.

**Proposed audit conclusion:** E2 requires four separately verified capabilities: canonical editable source, correct RTL/LTR editing and shaping, deterministic measurement/layout, and independent PDF output fidelity. Level 1 covers the minimum integrated path; Level 2 completes foundational text contracts and cross-engine behavior; Level 3 contains advanced range formatting and optimization. This decomposition is proposed and awaits owner review.

**Scope warning:** The existing Phase 2 roadmap records E2 as research, architectural contracts and PoC/evidence, with full production implementation assigned to Phase 3. This functional level classification does not silently amend that recorded scope. The relationship between Level 1/2 capability definitions and the approved Phase 2 implementation boundary must be reconciled explicitly before execution planning.



## 5.8 Owner-approved decisions and PoC evidence register

This section records the owner's decisions made during the E2 functional-audit review. These approvals settle the stated architectural direction and acceptance policy; they do not constitute a finalized serialized schema, production implementation authorization, package selection, or proof that any test has passed.

### 5.8.1 Approved decision — TextBlock + TextRun model

**Status: OWNER-APPROVED (conceptual contract; detailed schema remains open).**

- Use **TextBlock** as the paragraph/content-block unit.
- Use **TextRun** for contiguous inline text segments whose approved typographic properties differ.
- Ordinary unformatted text should remain a single run where practical; do not split text per word or character without a functional need.
- Keep the initial style/property set limited to approved product requirements.
- The model must support the approved future requirement for character/span enlargement without requiring a fundamental model redesign.
- Preserve Schema v1 read compatibility and use a versioned, non-destructive evolution/migration path.
- Keep the canonical text model independent of Flutter widgets, Flutter Quill, Delta, and any particular renderer.

**Important boundary:** This approves the TextBlock/TextRun architectural direction only. Exact field names, identifiers, run normalization, paragraph-direction storage/defaulting, style vocabulary, serialization shape and migration mechanics remain to be specified and reviewed. It does not approve REQ-TEXT-003 as a broader production rich-formatting feature.

### 5.8.2 Approved decision — Minimum PoC editing acceptance set

**Status: OWNER-APPROVED (11 mandatory PoC capabilities).**

The PoC is not accepted on the basis of Arabic rendering alone. It must demonstrate an integrated editing and integrity path covering all eleven items:

| # | Mandatory PoC capability | Required evidence |
|---:|---|---|
| 1 | Arabic and English text input | Insert and commit Arabic RTL and English LTR content |
| 2 | Text editing and deletion | Insert, delete and replace without source corruption |
| 3 | Caret navigation in mixed RTL/LTR text | Verify logical navigation and visible caret placement at script boundaries |
| 4 | Selection, cut, copy and paste | Verify selected ranges and clipboard operations at mixed-script boundaries |
| 5 | Diacritics handling | Preserve Arabic marks during input, editing, layout and serialization |
| 6 | IME composition and keyboard switching | Verify composition, commit/cancel and language switching without loss or duplication |
| 7 | Formatting a selected range | Apply an approved style to the intended range without changing adjacent/unselected text |
| 8 | Undo and redo | Verify edit and supported formatting history across sequential operations |
| 9 | Save and restore | Round-trip the structured text source, direction and supported styles |
| 10 | Text measurement and line wrapping | Produce repeatable measurements and correct wrapping under constrained widths |
| 11 | Document integrity across repeated editing | Prove no lost/duplicated characters, bidi corruption, diacritic loss, TextBlock/TextRun boundary corruption, or unexplained divergence between visible text and canonical source after repeated edit/save/restore cycles |

**PoC acceptance rule:** all eleven capabilities are mandatory. A demonstration, source-code inspection, or test authored but not executed is not a pass. Results must identify the exact commit, device/runtime, test corpus, fonts and execution environment. Any failure or untested capability remains open; it must not be represented as accepted.

### 5.8.3 Approved decision — Flutter/PDF measurement and output comparison

**Status: OWNER-APPROVED (comparative method; numeric tolerances deliberately deferred).**

- Flutter and PDF may use different internal rendering engines; a single shared renderer is not required.
- Both paths must consume the same canonical text semantics and the same agreed reference corpus.
- Compare text preservation, Arabic shaping and direction, diacritics, line count/wrapping, paragraph/line height, baselines, placement, clipping, font selection/fallback and relevant output behavior.
- Record actual differences per corpus case and identify whether each difference affects visual fidelity, pagination, clipping, selectable/extractable text or physical print.
- **Do not predefine numeric tolerance values before PoC measurements.** Establish proposed tolerances only after collecting repeatable measurements and analyzing their impact on exam layout and printing; then obtain owner approval.
- Flutter preview success is not evidence of PDF correctness. PDF export success is not evidence of physical print fidelity.

### 5.8.4 PoC and acceptance-test execution ledger

The following status is the evidence state at the time these owner decisions were entered. It intentionally distinguishes test specification from execution.

| Test/evidence group | Required status | Current register status | Result |
|---|---|---|---|
| Eleven mandatory PoC capabilities above | Must be implemented and executed against a shared corpus | Required; execution not established by this audit update | Not yet demonstrated |
| Existing research-branch RTL PoC test | Verify exact commit and CI run before relying on it | Research note records CI run `44625494862` for commit `7b0be7bc406f83fd877bd1ae4941263f48fb625c` | Historical CI evidence only; does not establish all eleven capabilities or current-branch presence |
| Physical Android editing, caret, selection and IME | Manual/device verification | No qualifying device evidence recorded | Not demonstrated |
| Flutter/PDF corpus comparison | Execute after PoC; record per-case deltas | Required; no completed comparison evidence recorded | Not demonstrated |
| PDF font embedding, extraction/selectability and shaping | PDF-level verification | No qualifying evidence recorded | Not demonstrated |
| Physical printer output | Print verification where required by acceptance criteria | No qualifying printer evidence recorded | Not demonstrated |
| Schema v1 compatibility and TextBlock/TextRun round-trip | Fixture-based automated tests and migration review | Required; no new execution result established here | Not demonstrated |

**Evidence recording format for future runs:** test ID; test corpus/version; source commit SHA; CI run or device/runtime details; operating-system and Flutter/Dart versions; font files/versions; expected result; actual result; pass/fail; artifact/log reference; known limitations. Never overwrite an earlier result: append a dated run or link to its immutable evidence.

### 5.8.5 Remaining open technical decisions

The three owner decisions above are closed at the policy/direction level. The following implementation details remain open and must be resolved with evidence before the corresponding contract or PoC is considered complete:

1. **TextBlock/TextRun schema:** exact fields, stable IDs, ordering, empty-run normalization, style vocabulary, block boundaries and serialization/version rules.
2. **Paragraph direction:** whether direction is persisted per TextBlock/paragraph, deterministic defaulting for newly created paragraphs, and behavior when text is pasted or direction changes.
3. **Editing implementation:** whether Flutter Native primitives meet all eleven PoC requirements; Flutter Quill remains a conditional challenger only if the native PoC exposes a justified gap. No editor package is approved by this register.
4. **PDF shaping candidate:** `pdf_text_shaper` remains a PoC candidate only. SDK/FFI compatibility, licensing, font handling, bidi behavior, offline operation, file size and extraction/search behavior require verification. No PDF shaping dependency is approved.
5. **Flutter/PDF tolerances:** numeric limits remain intentionally unset until measured PoC results and print-impact analysis are available.
6. **Cross-renderer font policy:** exact bundled fonts, fallback order, metrics consistency and PDF embedding requirements remain to be specified and tested.
7. **Phase boundary:** reconcile the functional Level 1/2 classification with the existing Phase 2 scope record (research, contracts and PoC/evidence; production implementation assigned to Phase 3). These decisions do not amend that scope.
8. **Kashida behavior:** define the permitted behavior and verify source preservation, glyph joining and field-boundary safety in actual supported renderers.

### 5.8.6 E2 disposition after owner review

- TextBlock + TextRun conceptual model: **approved**.
- Eleven mandatory PoC capabilities: **approved as acceptance requirements; execution not yet demonstrated**.
- Flutter/PDF comparative validation method: **approved; numeric tolerances deferred pending measurements**.
- Three-level functional decomposition: remains a proposed audit classification pending any separate approval.- Production engine/package/schema implementation: not authorized by these decisions alone.- E2 audit closure: **OPEN** until the required evidence is executed, reviewed and recorded, and the remaining scope/technical issues are resolved or explicitly dispositioned.---

# 6. E3 — Mathematics & Matrix Engine

**Audit status:** Detailed functional audit specification drafted from owner-approved scope and architecture; audit evidence and closure remain open.
**Audit method:** Method D — L1 Foundation & Architecture, L2 Complete Current Capabilities, and L3 Engineering Maturity & Future Readiness. These are engine-level maturity levels; they do not redefine project phases, reorder engine waves, or change the approved dependency sequence.
**Owner-approved scope:** A full linear-algebra editor, together with symbolic mathematics capabilities for solving, simplification and factorization. Selection of a Computer Algebra System (CAS) is deferred to the Phase 2 technology-evaluation process and is not a blocker to completing this functional audit. Calculus (including differentiation and integration) is outside the current E3 scope and is deferred.

## 6.1 Purpose and owned responsibilities

E3 owns mathematical and matrix-domain source, operations, validation and mathematical rendering contracts:

- Mathematical expression source representation, including a structured expression model and stable semantic meaning.
- Expression parsing, syntax validation, normalization and construction of an internal abstract syntax tree (AST) or equivalent typed representation.
- Mathematical expression editing and transformations, without making rendered glyphs the canonical source.
- Symbolic operations required by the approved scope: simplification, factorization and symbolic solving within explicitly supported domains.
- Matrix and linear-algebra entities, dimensions, element types and mathematical invariants.
- Matrix construction, editing and the approved linear-algebra operation set.
- Mathematical result/error representation, domain validation and explicit handling of undefined or unsupported operations.
- Mathematical layout and rendering contracts, including expression structure, fractions, roots, scripts, operators, matrices and alignment.
- Measurement information required by E1 and document/page-flow consumers, under declared constraints and units.
- Versioned serialization and compatibility adapters for mathematical content.
- A replaceable symbolic-computation boundary so that a CAS implementation is not embedded in the canonical document model.

E3 does **not** own page coordinates, viewport/camera or generic scene interaction (E1); general-purpose prose text editing and Arabic/RTL text semantics (E2); question identity, marks, numbering or question/page-flow policy (E7); asset identity and lifecycle (E6); canonical document acceptance (Document Core); durable storage (Persistence); or final PDF page construction and printing (PDF & Print).

## 6.2 Level 1 — Foundation & Architecture

**Target phase:** Phase 2 architectural foundation and evidence planning. This level defines the minimum contracts and proves the feasibility of the critical technical boundaries; it does not authorize production implementation of the E3 editor or mathematical feature set during Phase 2.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Canonical Math Source | Define a structured, renderer-independent mathematical source model | Source preserves mathematical structure and meaning independently of screen glyphs or WebView DOM |
| Expression Model | Define typed nodes for the supported expression constructs | Node kinds, operands, arity, precedence and serialization rules are explicit and versionable |
| Parser / AST Boundary | Define parsing and AST construction responsibilities | Valid input produces a deterministic structure; malformed and incomplete input has explicit diagnostics |
| Expression Validation | Define syntax, type and domain validation | Invalid, incomplete, unsupported and mathematically undefined cases are distinguishable |
| Matrix Model | Define matrix identity, dimensions, entries and supported scalar/element domains | Rectangular dimensions and entry structure are explicit; invalid dimensions cannot silently pass validation |
| Linear-Algebra Contracts | Specify operation inputs, outputs, preconditions and failure states | Each in-scope operation has a documented mathematical contract |
| Symbolic Core Boundary | Define an adapter between E3 source and symbolic computation | CAS-specific types do not leak into canonical source, persistence or public engine contracts |
| Renderer Boundary | Separate mathematical source/layout from rendered output | Renderer consumes semantic source and returns measurable layout; pixels/HTML are not canonical data |
| Rendering Architecture | Establish the three-part E3 architecture: Mathematical Editor, Symbolic & Linear Algebra Core, Mathematical Rendering | Responsibilities and data flow between the three parts are explicit and independently testable |
| WebView Containment | Confine WebView to the specialized mathematics editor surface where required | WebView is not used as the application shell, document authority, persistence layer or general interaction framework |
| Offline Contract | Define local operation and dependency behavior | Core editing, parsing, matrix operations and rendering do not require network access at runtime |
| Persistence Contract | Define versioned save/restore and recovery behavior | Mathematical source survives round-trip without relying on renderer output or transient editor state |
| Cross-engine Integration | Define E1/E2/E7/Document Core/PDF & Print interfaces | Inputs, outputs, ownership, mutation and measurement responsibilities are explicit |
| Technology Evaluation Plan | Define CAS, parser, editor and renderer evaluation criteria | Candidates are compared against the same approved capability and evidence matrix; no candidate is selected by assumption |

### Level 1 completion criteria

- The three architectural components and their ownership boundaries are documented: **Mathematical Editor**, **Symbolic & Linear Algebra Core**, and **Mathematical Rendering**.
- The canonical mathematical source is independent of HTML, CSS, JavaScript, WebView DOM, rendered glyphs and any specific CAS.
- The expression AST/model and matrix model have documented node/entity types, invariants, validation rules and versioning strategy.
- The symbolic adapter contract permits replacing a CAS without changing the canonical document schema.
- The complete in-scope operation list and each operation's preconditions, outputs and error cases are specified.
- WebView use is explicitly limited to the mathematics editor surface; it does not acquire authority over document state, storage, page layout or other engines.
- Offline behavior, persistence/recovery, accessibility, PDF output and cross-engine contracts have explicit acceptance requirements.
- Candidate technology decisions remain open until evaluated against the approved requirements and PoC evidence.

### Level 1 acceptance tests / architecture evidence

- Parse representative expressions containing nested grouping, fractions, powers, roots, unary/binary operators, symbols and constants; compare the produced structure with expected AST fixtures.
- Reject or classify malformed, incomplete and unsupported expressions without crashing or silently changing their meaning.
- Verify that mathematically equivalent formatting changes do not alter the canonical expression semantics.
- Validate matrix shape, row/column indexing, rectangular dimensions and invalid-entry handling.
- Contract-test every declared matrix operation for input requirements, output shape and failure semantics using reference examples.
- Demonstrate that a mock symbolic adapter can be substituted without changing the canonical expression model or persistence representation.
- Verify the rendering boundary using source-to-layout fixtures; ensure rendered HTML/DOM or pixels are never serialized as the sole mathematical source.
- Inspect and test the WebView boundary to prove it cannot bypass the shared document/change lifecycle or directly write persistent document state.
- Run an offline architecture/PoC scenario with network access unavailable and record any external runtime dependency.
- Round-trip representative expression and matrix fixtures through the proposed persistence contract.
- Verify that E1 receives placement/measurement data without owning mathematical semantics, and that E2 is not required to parse or edit mathematical structures as ordinary prose.
- Record the exact source commit, runtime/toolchain, test corpus, execution status, logs and limitations for every PoC. A written test or source inspection alone is not a passing result.

## 6.3 Level 2 — Complete Current Capabilities

**Target phase:** Phase 3 production capability target. During Phase 2, this level is used to complete requirements, contracts, technology evaluation and PoC acceptance criteria; listing a capability here does not move its production implementation into Phase 2.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Mathematical Editor | Provide a dedicated editing experience for mathematical expressions | User can construct, inspect and edit supported expressions without editing raw markup |
| Structured Expression Editing | Insert, remove, replace and restructure expression nodes | Edits preserve tree validity and do not corrupt adjacent expression structure |
| Expression Navigation | Navigate nested mathematical structures | Selection/caret targets the intended semantic node or editable position |
| Expression Parsing | Parse supported notation into canonical structures | Parsing is deterministic and diagnostics identify invalid/incomplete input |
| Symbolic Simplification | Simplify supported expressions | Results are mathematically valid and preserve exactness where the selected domain requires it |
| Factorization | Factor supported polynomial/algebraic expressions | Factors and residual forms are equivalent to the input under the declared domain |
| Symbolic Solving | Solve supported symbolic equations/expressions | Solutions include explicit conditions, multiplicity/domain limitations and unsupported-case reporting where applicable |
| Matrix Construction | Create and edit matrices of supported dimensions | Row/column structure and entries remain valid through editing and serialization |
| Matrix Addition / Subtraction | Perform dimension-compatible operations | Results are correct; incompatible dimensions return explicit validation errors |
| Matrix Multiplication | Perform matrix multiplication | Dimension rules and output values are correct across rectangular and square cases |
| Scalar Multiplication | Multiply a matrix by a supported scalar | Every entry is transformed correctly under the declared numeric domain |
| Transpose | Transpose a matrix | Rows and columns are exchanged without loss or reordering |
| Determinant | Compute determinants for supported square matrices | Correct result for reference fixtures; non-square input is rejected explicitly |
| Inverse | Compute matrix inverse where it exists | Singular/non-square matrices are rejected; valid results satisfy the identity check within the declared numeric policy |
| Rank | Determine matrix rank | Results match reference cases across full-rank and rank-deficient matrices |
| Linear Systems | Represent and solve supported linear systems | Consistent, inconsistent and underdetermined cases are distinguished |
| Linear Independence | Evaluate independence for supported vector sets | Result and any supporting basis/rank information are consistent with the declared domain |
| Eigenvalues | Compute supported eigenvalue results | Supported matrix/domain limits are explicit and results are validated against reference cases |
| Mathematical Rendering | Render all approved expression and matrix constructs | Fractions, roots, scripts, operators, delimiters, matrices and alignment remain legible and structurally faithful |
| Layout / Measurement | Return bounds and layout metrics under constraints | Measurements are deterministic within empirically approved tolerances and declared units |
| Save / Restore | Persist and recover mathematical source and supported editor state | Reopen preserves source semantics, matrix dimensions and supported formatting |
| PDF Output Contract | Supply canonical math source/layout data to PDF & Print | PDF output is generated from mathematical semantics, not a screenshot of the editor surface |
| Accessibility | Expose meaningful navigation and operation semantics | Core editing, selection, validation and matrix actions are not exclusively gesture-dependent |

### Level 2 completion criteria

- Every capability in the approved current scope is implemented and covered by automated tests appropriate to its domain.
- Symbolic simplification, factorization and solving are validated against a versioned reference corpus, including exact, approximate, unsupported and domain-sensitive cases.
- All listed linear-algebra operations have positive, negative, boundary and regression tests; numerical policy and tolerances are documented rather than assumed.
- Matrix dimensions, indexing, shape invariants and serialization remain correct through repeated editing and save/restore.
- Rendering covers the approved expression and matrix corpus at supported sizes and constraints without clipping, overlap or semantic loss.
- Mathematical content remains independently editable and selectable; the editor does not reduce it to an opaque image or unstructured string.
- PDF & Print consumes the canonical mathematical representation and has separately verified output fidelity.
- Offline editing and computation, accessibility, error reporting and recovery are verified on supported runtime targets.
- All production changes pass the shared document-state, command/history and persistence contracts.

### Level 2 acceptance tests

- Round-trip nested expression fixtures through edit, parse, serialize, restore and render cycles; compare canonical structure and semantic equivalence.
- Edit nested fractions, roots, powers, subscripts, operators and grouped expressions; verify insertion, deletion, replacement and navigation.
- Run simplification and factorization against hand-verified reference fixtures, including expressions that must remain unchanged.
- Solve supported equations with unique, multiple, no-solution and parameter-dependent cases; verify conditions and domain restrictions.
- Test matrix construction and each operation using square and rectangular matrices where mathematically valid.
- Test incompatible addition/multiplication dimensions, non-square determinant/inverse, singular inverse, empty/invalid matrices and malformed entries.
- Verify rank, linear-system classification, linear independence and supported eigenvalue cases against independent reference results.
- Test exact and approximate numeric paths separately; verify precision, overflow/underflow and near-singular behavior under the declared policy.
- Render a shared corpus containing nested expressions and matrices at multiple widths/scales; record clipping, baseline, spacing and measurement differences.
- Save, close, reopen and recover documents containing mixed prose and mathematical content; verify no loss or semantic conversion.
- Verify offline editing, parsing, symbolic operations and rendering with network access disabled.
- Compare Flutter/editor preview with PDF output using the same canonical corpus; record per-case structural and visual differences. Physical print remains a separate verification where required.
- Test keyboard, touch and accessible navigation for expression nodes, matrix cells, validation messages and operation controls.
- Stress repeated edits, large expressions and representative matrix sizes; record latency, memory and failure/recovery behavior.

## 6.4 Level 3 — Engineering Maturity & Future Readiness

**Target phase:** Phase 3 advanced maturity. Phase 2 must identify architectural constraints and measurable acceptance methods without implementing this level prematurely.

| Capability | Responsibility | Completion criterion |
|---|---|---|
| Advanced Symbolic Domains | Extend symbolic operations to additional supported domains | Domain extensions are explicit, validated and do not regress current capabilities |
| Advanced Algebra | Add advanced algebraic transformations beyond the current baseline | Each operation has formal preconditions, correctness fixtures and bounded behavior |
| Advanced Matrix Algorithms | Add optimized or specialized linear-algebra algorithms | Algorithm selection is justified by correctness and measured performance |
| Large Expression Performance | Handle large/deep expression trees | Benchmarked latency and memory targets are met on representative devices |
| Large Matrix Performance | Scale matrix computation and editing | Performance targets are measured for declared matrix-size profiles |
| Numerical Robustness | Improve conditioning, stability and precision handling | Error bounds and near-singular behavior are characterized and tested |
| CAS Replaceability | Support alternative symbolic engines behind the same adapter | A second implementation or test double can be substituted without canonical-schema changes |
| Advanced Editor Workflows | Add advanced selection, transformation and editing tools | New workflows preserve AST invariants, history and accessibility |
| Advanced Rendering | Improve complex layout, scalable output and renderer capabilities | Rendering remains deterministic and compatible with PDF output contracts |
| Diagnostics / Recovery | Improve explainability of symbolic and parser failures | Errors are actionable, recoverable and do not corrupt canonical source |
| Extensibility | Add future mathematical domains without rewriting the engine core | New node/operation families integrate through versioned extension points |

### Level 3 completion criteria and acceptance tests

- Establish benchmark profiles for deep/large expressions and representative matrix sizes; report latency, memory and failure rates on supported devices.
- Validate numerical stability with ill-conditioned, near-singular and precision-sensitive fixtures; document error bounds and algorithm limitations.
- Demonstrate CAS replacement through the stable adapter with no changes to canonical document representation.
- Run property-based and differential tests against independent mathematical reference implementations where feasible.
- Stress cancellation, interruption, recovery and repeated computation without leaving partial or corrupted document state.
- Verify backward compatibility and versioned evolution when adding new expression-node or matrix capabilities.
- Prove advanced rendering and editor modes do not regress Level 1/2 correctness, accessibility, persistence or PDF parity.
- Record measurable performance and reliability improvements; optimization without reproducible evidence is not considered complete.

## 6.5 E3 cross-engine boundaries and integration contracts

| Concern | Owner / boundary |
|---|---|
| Page frame, coordinates, camera, generic selection and scene interaction | E1 |
| Mathematical source, expression semantics, matrices and symbolic operations | E3 |
| General prose text, Arabic/RTL shaping and ordinary text editing | E2 |
| Question identity, grouping, marks, numbering and question-level organization | E7 |
| Asset identity and lifecycle for externally referenced assets | E6 |
| Canonical document invariants and final candidate-state acceptance | Document Core |
| Logical mutation, undo/redo and command lifecycle | Command & History |
| Durable storage and recovery mechanisms | Persistence |
| Final PDF page construction, export and print mechanics | PDF & Print |

### E3 ↔ E1

- E3 owns mathematical meaning, expression structure and mathematical layout/measurement.
- E1 owns page-space placement, viewport/camera, generic selection routing and scene presentation.
- E3 supplies layout bounds and rendering data under explicit constraints; E1 must not parse expressions or infer mathematical semantics from rendered output.
- Generic movement/placement may be coordinated by E1, but mathematical edits must be submitted to E3 through the shared mutation lifecycle.

### E3 ↔ E2

- E3 owns mathematical expressions and matrix semantics; E2 owns general text and prose semantics.
- Mathematical content must not be flattened into ordinary text merely to reuse E2 editing.
- Surrounding prose, labels and instructions remain E2 content; embedded math is a typed E3 object or node under the agreed document contract.
- Shared typography/rendering conventions may be coordinated, but E2 does not become the mathematical parser or symbolic engine.

### E3 ↔ E7 / Page Flow

- E7 owns question structure, numbering, marks and pagination policy.
- E3 supplies mathematical content and layout measurements needed by the document/page-flow system.
- E3 must not decide question identity, marks or page-break policy; Page Flow coordinates measurements and placement, and Document Core accepts the resulting candidate state.

### E3 ↔ Document Core / Command & History / Persistence

- E3 validates mathematical-domain invariants and submits candidate changes through the shared change lifecycle.
- Document Core remains the sole final authority for document-wide acceptance.
- Command & History coordinates logical edits and undo/redo; E3 must not create an independent competing history system.
- E3 must not write directly to SQLite or bypass Persistence contracts.
- Serialization must preserve canonical source and version information; renderer output and transient WebView state are not substitutes for source data.

### E3 ↔ PDF & Print

- E3 provides canonical mathematical source and any required renderer-neutral layout information.
- PDF & Print owns final page composition, PDF generation, export and print.
- PDF output must preserve mathematical structure and visual fidelity according to the approved corpus and measured tolerances.
- A WebView/editor screenshot is not an acceptable default substitute for semantic mathematical PDF output.
- Preview success, PDF export success and physical print fidelity are separate evidence items.

## 6.6 WebView, offline, persistence, accessibility and output constraints

- **WebView boundary:** WebView is restricted to the specialized mathematics editor only. Flutter/Dart remains the application and document architecture. HTML/CSS/JavaScript may implement the specialized editor surface after evaluation and acceptance; they must not own global application state, persistence, other engines or final document acceptance. A native Flutter alternative remains eligible during technology evaluation.
- **Offline operation:** The current-scope editor, parser, symbolic operations, matrix operations and rendering must work offline. Any runtime network dependency is a blocker unless explicitly approved as an exception.
- **Persistence and recovery:** Persist versioned semantic source and required stable identifiers. Do not treat DOM, rendered markup, screenshots, cursor state or transient editor buffers as the canonical saved document. Interrupted edits must either commit atomically through the shared lifecycle or be discarded/recovered without partial corruption.
- **Accessibility:** Provide keyboard and touch access to expression navigation, matrix-cell navigation, editing, validation and core operations. Expose meaningful labels and state; do not make essential actions drag-only.
- **PDF and print:** Validate mathematical content through PDF & Print using canonical source. Keep preview/PDF comparison and physical printer checks distinct. Numeric tolerances must be established from repeatable measurements and owner review, not invented in advance.

## 6.7 Dependencies, blockers and parallelizable work

| Workstream | Required inputs / dependency | Blocking condition | Parallelizable work |
|---|---|---|---|
| Canonical expression and matrix contracts | Approved E3 scope; Document Core and Persistence interfaces | Unresolved ownership or non-versioned source model | Can proceed with candidate-independent contract drafting |
| Symbolic core / CAS evaluation | Operation corpus, domain policy, adapter contract | Candidate selected without correctness, license, offline or compatibility evidence | Candidate research and benchmark design can proceed in parallel |
| Mathematical editor | Expression model, editing and mutation contracts | Editor tied directly to a CAS or renderer-specific data | UX/prototype alternatives can be compared against shared fixtures |
| Mathematical rendering | Canonical source and measurement contract; E1/PDF consumers | Renderer becomes canonical source or output units are undefined | Renderer candidate evaluation can run alongside core contract work |
| Matrix and linear-algebra coverage | Matrix model and numeric policy | Undefined scalar domain, shape rules or error semantics | Reference corpus and independent expected results can be prepared in parallel |
| Persistence / recovery | Versioned source schema and shared Persistence lifecycle | Serialization stores only rendered output or transient WebView state | Fixture and recovery test design can proceed with provisional schemas |
| PDF integration | Canonical source, E3 layout contract, PDF & Print interfaces | Screenshot-only output or unverified semantic loss | Corpus preparation and output comparison harness design can proceed |
| Device and performance validation | Candidate implementation, supported device profile and test corpus | No reproducible runtime/device details | Test-plan design and benchmark profile definition can proceed |

## 6.8 Open technical decisions and risks

1. **CAS selection:** deliberately deferred to Phase 2 technology evaluation. Compare candidates against the same symbolic-operation corpus, correctness, license, maintenance, SDK/FFI compatibility, offline behavior, performance, package size and replaceability criteria. No CAS is approved by this audit entry.
2. **Editor implementation:** evaluate the specialized WebView editor against a Flutter-native alternative. WebView containment is fixed; the final editor technology is not selected solely by that boundary.
3. **Expression schema:** exact node taxonomy, identifiers, normalization, domain/type metadata and version migration rules require a detailed contract review.
4. **Numeric domains and precision:** define exact versus approximate arithmetic, scalar types, rounding, overflow, underflow and tolerance policy through technology evaluation and measured fixtures.
5. **Symbolic solving limits:** define supported equation classes, variable/domain assumptions, solution representation and explicit unsupported cases.
6. **Matrix limits:** define supported dimensions and practical limits from measured target-device behavior rather than arbitrary constants.
7. **Rendering technology:** evaluate structure fidelity, font/glyph coverage, measurement stability, offline behavior, PDF interoperability and accessibility.
8. **PDF parity:** establish comparison tolerances only after repeatable editor/PDF measurements and impact analysis.
9. **Calculus:** differentiation, integration and related calculus capabilities are deferred and are not part of the current E3 acceptance baseline.
10. **Phase boundary:** Phase 2 covers requirements, contracts, technology evaluation, PoC design/execution and evidence review; production implementation of the complete Level 2 capability set and Level 3 maturity work belongs to Phase 3.

## 6.9 E3 evidence and audit closure register

The following are acceptance requirements, not claims of execution. At the time of this update, this register does not establish that the E3 PoCs or runtime acceptance tests have been executed or passed.

| Evidence group | Required evidence | Status at this audit update |
|---|---|---|
| L1 architecture | Approved component boundaries, source contracts, matrix model, adapter and integration contracts | Specified in this audit entry; detailed contract artifacts/review remain open |
| Parser / AST PoC | Executed fixtures for valid, invalid, nested and incomplete expressions | Required; execution not established |
| Matrix model / operation PoC | Executed shape validation and reference operation cases | Required; execution not established |
| Symbolic core / CAS evaluation | Candidate comparison and executed correctness corpus | CAS choice deferred; evaluation evidence outstanding |
| Editor PoC | Editing/navigation/validation demonstration against canonical source and mutation contracts | Required; execution not established |
| Rendering / measurement PoC | Shared expression/matrix corpus, layout metrics and clipping/baseline results | Required; execution not established |
| WebView containment | Evidence that WebView is isolated and cannot bypass shared document authority | Required; execution not established |
| Offline operation | Runtime tests with network unavailable | Required; execution not established |
| Persistence / recovery | Save/restore, interruption and corruption/recovery fixtures | Required; execution not established |
| Accessibility | Keyboard, touch and semantic navigation verification | Required; execution not established |
| PDF output | Canonical-source PDF comparison and documented per-case deltas | Required; execution not established |
| Device/performance maturity | Reproducible device profiles, latency, memory and stress results | Phase 3 maturity evidence; baseline plan required in Phase 2 |

### E3 audit closure criteria

E3's functional audit may be considered closed when all of the following are satisfied:

- The owner-approved scope and exclusions are explicit, including the deferred CAS decision and deferred calculus scope.
- L1, L2 and L3 boundaries, completion criteria and acceptance tests are complete and internally consistent.
- The three-part architecture and WebView containment rule are recorded without conflict with the Flutter/Dart application architecture.
- Cross-engine ownership, dependencies, blockers and parallelizable work are recorded.
- Phase 2 versus Phase 3 responsibilities are explicit; no production implementation is implied by capability classification.
- Open technical decisions have an owner, evaluation method and evidence gate, or are explicitly deferred.
- The evidence ledger distinguishes specified, authored, executed, CI-verified, manually verified and device/PDF/print-verified states.
- Any PoC or test claimed as passed has an immutable commit/run/device reference and reproducible artifacts; unexecuted tests remain open.
- The owner reviews and explicitly accepts the audit disposition.

**Current disposition:** The E3 functional decomposition and acceptance specification are drafted from the approved scope and architecture. This is not evidence that L1/L2/L3 have been implemented or that their runtime tests have passed. E3 audit closure remains pending owner review and the required Phase 2 technology/PoC evidence gates. Production implementation remains assigned to Phase 3.

---

# 7. E4 — Geometry Engine

**Audit status:** Functional responsibilities and L1/L2/L3 scope are owner-approved. Detailed evidence closure remains OPEN.

**Controlling specification:** `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`, sections "Owner-approved functional scope and L1/L2/L3 boundaries — 2026-11-29" and its consolidated level boundary. The owner-approved scope below supersedes earlier static-first and deferred-dynamic proposals in the research history.

## 7.1 Approved functional ownership

E4 owns the meaning and behavior of educational 2D geometry. Its ten functional domains are:

1. Geometry Data Model.
2. Construction Engine.
3. Constraint Engine.
4. Measurement Engine.
5. Transformation Engine.
6. Geometry Rendering.
7. Interaction Engine.
8. 3D Spatial Core (architectural preparation only before launch).
9. Snapping & Alignment.
10. Layer & Group Management.

Two cross-cutting capabilities are part of the E4 architecture:
- **Dynamic Geometry System:** dependency graph, dependent construction updates and recomputation.
- **Geometric Validation System:** validity, degeneracy, constraint conflict and diagnostic handling.

E4 owns geometric semantics and geometry-specific rules. It integrates without duplicating E1 page/canvas and gesture ownership, E2 text shaping/content, E3 mathematical computation, E6 asset lifecycle, E7 question semantics, Document Core persistence/source of truth, or PDF & Print output orchestration.

## 7.2 Approved level boundaries

### L1 — Foundation & Architecture
Define and test the semantic 2D model, stable IDs/references, construction provenance, constraint and dependency contracts, recomputation lifecycle, measurement units/precision/tolerances, 2D transformation contracts, vector-rendering contracts, interaction/query contracts, snapping priority, validation states, layer/group model and cross-engine ownership boundaries. L1 is architecture/contracts and their tests, not a claim of complete production implementation. No separate 3D-specific deliverable is assigned to L1.

### L2 — Complete Current Capabilities
Deliver the complete operational **dynamic 2D** geometry editor for the first public release: approved 2D primitives and educational constructions; operational 2D constraints and conflict handling; live dependency recomputation and branch continuity; 2D measurements and transformations; deterministic vector rendering; 2D interaction/editing; snapping/alignment; geometric validation; basic layer/group management; and save/reopen, undo/redo, question embedding and PDF integration through their owning shared systems.

L2 does not include operational 3D, loci, theorem/proof automation, CAD workflows, or projective/non-Euclidean systems.

### L3 — Engineering Maturity & Future Readiness
Harden and verify the L2 2D engine: numerical robustness, solver/dependency stability, diagnostics, performance, rendering/print fidelity, compatibility, migration and data integrity. The only 3D pre-launch work is a non-operational architectural foundation (coordinate and point/vector representation, extensible primitive/solid/surface contracts, spatial transformation representation, and camera/projection interfaces). No 3D UI, construction, measurement, transformation, rendering, camera interaction or editing is built before launch.

Operational 3D is post-launch scope only and requires a separate owner-approved plan. L3 must not become a parking area for unapproved first-release features.

## 7.3 Acceptance and evidence status

- [x] Functional responsibility map approved.
- [x] Ownership boundaries with adjacent engines/shared systems defined.
- [x] L1/L2/L3 boundaries approved.
- [x] Dynamic 2D geometry and constraints assigned to L2, not deferred.
- [x] Operational 3D excluded from all pre-launch implementation levels; foundation only in L3.
- [ ] Detailed contracts and complete 2D operation/primitive matrix verified.
- [ ] Technology/package evaluation and license/SDK evidence completed; no package is currently approved by this scope decision.
- [ ] Numerical, dependency, constraint, persistence, rendering and PDF acceptance tests authored and reviewed.
- [ ] Required automated tests executed and results recorded.
- [ ] Android/device and PDF/print evidence recorded where applicable.
- [ ] E4 Phase 2 research/evidence closure accepted by the owner.

Authored scope and acceptance requirements are not implementation evidence. No production implementation, package adoption, test execution or runtime pass is implied by this audit update. E4 remains OPEN until the outstanding evidence and applicable Phase 2 closure gates are satisfied.

## 7.4 Detailed completion criteria and acceptance-test specification

**Controlling detailed test specification:** `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`, section "E4 L1/L2/L3 completion criteria and acceptance-test specification — 2026-11-29". That section contains the full criterion tables, 42 test procedures, expected pass conditions, evidence vocabulary and level exit rules.

### L1 — Foundation & Architecture
- **Criteria:** L1-C01…L1-C16.
- **Tests:** E4-L1-01…E4-L1-15.
- **Required evidence:** reviewed canonical schema and semantic model; identity/reference and provenance contracts; constraint/dependency/recomputation contracts; coordinate/unit/tolerance rules; vector/render and interaction boundaries; snapping/validation/layer/group contracts; cross-engine ownership review; contract/schema test artifacts and results.
- **Exit:** every criterion reviewed and accepted; tests authored and executed as contract/schema tests where applicable; failures resolved or explicitly owner-accepted. L1 completion does not claim production editor implementation.

### L2 — Complete Current Capabilities
- **Criteria:** L2-C01…L2-C18.
- **Tests:** E4-L2-01…E4-L2-24.
- **Required evidence:** operational 2D primitive/construction matrix; constraint and dynamic dependency behavior; measurements and transformations; rendering/interaction/snapping/validation/layers/groups; save/reopen and undo/redo; question integration; PDF/vector comparison; offline and atomic recovery; Android/device verification where required.
- **Exit:** all approved L2 capabilities implemented; all acceptance tests pass on the release candidate; required device/PDF evidence retained; no unresolved critical/high-severity geometry defect; owner accepts documented lower-severity limitations. These are Phase 3 implementation/release gates, not Phase 2 audit claims.

### L3 — Engineering Maturity & Future Readiness
- **Criteria:** L3-C01…L3-C13.
- **Tests:** E4-L3-01…E4-L3-13.
- **Required evidence:** numerical edge-case corpus; solver/dependency stress results; named-device performance profiles; rendering/PDF fidelity; schema migration and recovery tests; actionable diagnostics; regression corpus; non-operational 3D contract checks.
- **Exit:** all maturity criteria verified and tests pass or have explicit owner-approved exceptions; 3D checks remain architecture-only and prove absence of operational 3D workflows.

### Evidence and status discipline
The detailed procedures and expected outcomes are **Specified** in the controlling specification. This does not prove that executable test files have been authored or run. No E4 test is marked Executed, CI-verified, manually verified, device-verified or Passed by this update. Each later result must record test ID, commit SHA, run/build ID, environment/device, actual result, artifact/log, reviewer and date.

Performance limits are not fabricated in this audit. Phase 2 must establish target-device profiles, fixture sizes, measurement methods and proposed thresholds from PoC/baseline evidence; the owner must approve and freeze thresholds before Phase 3 release acceptance.

### Phase boundary and audit closure
Phase 2 may complete E4's functional decomposition, detailed criteria/test specifications, dependency and technology evaluation, and required PoC evidence. Production implementation of the complete L2 editor and L3 hardening remains Phase 3 work. E4's functional audit can close only after the detailed specification is owner-accepted, cross-engine/dependency and phase boundaries are consistent, open technical decisions have evidence-based dispositions, and the Phase 2 evidence ledger is truthful. Audit closure must not be confused with engine implementation or release readiness.

**Current E4 disposition:** owner-approved scope and L1/L2/L3 boundaries; detailed completion criteria and expected acceptance outcomes specified; test execution and implementation not established; technology/PoC evidence and final owner audit acceptance remain open.

## 7.5 E4 dependency and integration matrix — owner-approved (2026-11-29)

**Disposition:** The owner approved the E4 dependency review and its seven cross-boundary recommendations. This approval establishes architectural direction and required contracts; it does not assert that peer engines are complete, that interfaces are implemented, or that integration tests have passed.

### Approved ownership and dependency decisions

| Party | E4 requires | E4 provides | Required contract / gate | Dependency classification |
|---|---|---|---|---|
| E1 — Page & Canvas | Canonical page-space coordinates; page bounds; page↔viewport transform contract; normalized interaction intents and routing/hit-test integration | Geometry bounds, semantic hit-test queries, anchors/handles, geometry-aware snap/alignment data and edit results | Agree origin, axis direction, canonical unit, precision/tolerance and conversion policy; keep viewport/camera state transient and outside canonical geometry | Foundational contract before freezing E4 spatial interfaces; E1 full implementation is not a prerequisite |
| E2 — Text | Structured text source, shaping/RTL, typography and measured layout metrics for labels/annotations | Geometry-owned anchors, attachment semantics and placement/orientation constraints for labels | Text source and shaping remain E2-owned; geometry owns the anchor and relationship. A label is not duplicated as competing text content inside E4 | Integration contract; E2 completion does not block E4 core |
| E3 — Mathematics & Matrix | Shared numerical, vector/matrix and transformation primitives where explicitly contracted; symbolic services only where a confirmed use case requires them | Typed geometry data, coordinates, measurements, predicates/results and geometric relations for mathematical use | Separate general math/linear algebra from geometry semantics; E4 owns geometric meaning and predicates, E3 owns shared mathematical services. CAS selection is not a start gate | Shared-service contract; E3 full completion/CAS is not a prerequisite |
| E6 — Assets | Stable AssetId/reference resolution and missing/corrupt-reference diagnostics for any external resources actually used | Asset references and usage metadata for geometry-associated external resources, if any | Native geometry remains typed vector/domain data, not an image Asset. E6 owns asset identity, payload and lifecycle; Core validates document references | Limited dependency; does not block geometry core |
| E7 — Exam & Question | Minimum logical question identity and the typed relationship between a question and its geometry content/page fragments | Typed geometry content, stable geometry IDs, bounds and geometry validation results | Geometry is embedded as question content without taking ownership of question identity, numbering, marks, order or page-flow semantics | Foundational embedding contract before freezing the final question-content adapter; full E7 implementation is not a prerequisite |
| Document Core | Canonical document identity/revision, typed-content admission, document-wide validation and sole final acceptance/rejection boundary | Typed geometry state, proposed geometry mutations and geometry-domain validation/diagnostics | E4 validates geometric meaning; Document Core alone accepts/rejects the resulting canonical document state. E4 must not write persistence or create a competing document authority | Critical architectural contract before production mutation integration |
| PDF & Print | Canonical page/output mapping, vector-output contract, style/measurement conventions and asset/font resolution interfaces | Semantic vector geometry, paths, dimensions, strokes/fills and supported annotation placement, independent of viewport/UI overlays | PDF & Print owns PDF/print generation and page mapping; E4 supplies renderable geometry. Export must not use screen pixels, camera state or editor overlays | Required for release integration and parity; renderer/library choice is not a prerequisite to E4 model design |

### Shared mutation, history and persistence boundary

- E4 emits typed geometry change intents/results through the shared mutation path.
- Command & History coordinates command ordering, grouping/coalescing and undo/redo; it is not a second geometry or document acceptance authority.
- Document Core performs final document-wide validation and accepts/rejects the proposed state.
- Persistence stores and retrieves Core-accepted canonical state; it does not independently accept mutations.
- Geometry and any related external asset operation must have explicit atomicity/recovery semantics at integration time.
- Editor-only selection, handles, guides and transient previews must not enter canonical geometry or PDF output.

### Parallelizable work and start gates

**May proceed in parallel during Phase 2:** geometry schema and semantic object model; construction/dependency/constraint contracts; validation states and diagnostics; measurement/transformation specifications; candidate-independent fixtures; renderer and interaction adapter specifications; bounded technology/PoC evaluation. Parallel work must preserve the ownership decisions above and mark unresolved assumptions explicitly.

**Must be resolved before the affected contract is frozen:** E1 canonical coordinate/unit/precision policy; E7 minimum logical-question/content relationship; Document Core typed-content and acceptance hand-off; E2 label attachment/measurement interface; E3 shared numeric/vector operation boundary; PDF & Print vector/page mapping interface; E6 stable AssetId semantics for any external resources.

**Does not block E4 foundation:** completion of E2, E3, E6 or E7 as whole engines; selection of a CAS; selection of a PDF library; operational 3D; any unapproved CAD/proof/locus capability.

### Phase and evidence boundary

- Phase 2 owns contract definition, dependency resolution, research, bounded PoCs, technology/license review and evidence capture as specified by the roadmap.
- Full operational L2 geometry implementation and L3 hardening remain Phase 3 deliverables.
- Approval of this matrix is not authorization to start production implementation and is not evidence that a contract, PoC, test or integration has been executed.
- No acceptance test status is upgraded by this decision. Each test remains at its actual evidence state.
- The E4 dependency audit is approved as an architectural review output; cross-engine execution evidence and final E4 Phase 2 audit closure remain open.

# 8. E5 — Chemistry Engine

**Audit status:** **CLOSED — specification audit only (2026-11-30),** as recorded in §8.14.9. The current C1–C4/F1–F4 specifications, integration traceability and L1/L2/L3 boundaries are reconciled. Implementation, executable test authoring/execution, curriculum-coverage evidence, technology evaluation and device/PDF/print verification remain OPEN and are not claimed by this closure.  
**Audit method:** The approved C1–C4 architecture, F1–F4 release-one scope, dependency matrix and replacement maturity levels control the current redesign. Historical Method D / C1–C6 / L1-L2-L3 material is retained for traceability only and must not override the approved redesign.  
**Scope rule:** This entry defines the chemistry engine's functional requirements and audit evidence. It does not authorize a package/library choice, production implementation, WebView adoption, phase reordering, or a claim that tests have passed.

## 8.0 Current redesign authority and owner-approved decisions — 2026-11-29

**Disposition:** The owner explicitly reopened E5 for a clean functional redesign. The decisions below are the current approved baseline and remain controlling for E5. Earlier conflicting decisions and documents are historical references/evidence only; their reconciliations and dispositions are recorded in §§8.14.3, 8.14.5, 8.14.7, 8.14.9 and 8.14.12.

### Authority and conflict-resolution rule — owner-approved — 2026-11-30

**Decision:** Where E5 material conflicts, the latest explicitly owner-approved decisions and specifications in §8.0 are controlling. Earlier, superseded or conflicting material remains in the register solely for historical traceability and must be visibly identified as **HISTORICAL — SUPERSEDED — NOT CURRENTLY APPROVED**. It must not be used as an active requirement, acceptance criterion, dependency, scope commitment or reason to reopen an already approved decision.

**Application rules:**
- Do not delete historical decisions, specifications, test identifiers or evidence merely because they were superseded; preserve them with a clear supersession notice and a pointer to the controlling replacement.
- Reconcile every conflict by identifying the exact legacy section/item, the controlling current section/item and the disposition: retained, replaced, narrowed, deferred or removed from release-one scope.
- A legacy requirement remains applicable only when it is explicitly mapped to the current C1–C4 architecture and does not conflict with an owner-approved current decision.
- Historical approval records prove what was approved at that time; they do not make a superseded design currently approved.
- This precedence rule applies to all E5 material in this register, including legacy C1–C6 domains, maturity levels, dependency assumptions, test mappings and prior audit-closure claims.
- No change to E1–E4 or E6–E7 is implied. This rule governs E5 documentation and audit interpretation only.

**Audit consequence:** The remaining E5 reconciliation work is to label and map superseded material consistently; it is not permission to reopen the current approved design or expand release-one scope.

### A. Product identity and educational scope

- E5 is the Chemistry Engine inside Exam Editor Pro: a chemistry authoring engine with scientific/chemical validation, not merely a formula or equation editor.
- Current curriculum scope: Yemeni curriculum, Grades 1–9. Secondary education is outside the current release; future expansion must be possible without requiring a foundational engine rewrite.
- The target is to let teachers author any chemistry question appearing in the in-scope curriculum, regardless of question type or presentation method.
- The engine should provide specialized authoring/validation tools for common, supported content, but lack of a specialized tool must never prevent ordinary textual authoring and insertion.
- Curriculum knowledge/reference data is intended to be local and curriculum-aware. The exact textbook editions, tracks, content map and reference-data governance remain to be specified and verified.

### B. Scientific validation and teacher intent

- E5 is responsible for scientific/chemical validation of supported content, in addition to authoring.
- Validation must distinguish at least: correct, needs review/uncertain, and confirmed scientific error.
- Validation is advisory and must not silently rewrite teacher content or block authoring.
- Teachers may intentionally author incorrect formulas, equations, statements or other content for error-detection questions.
- E5 must explain detected errors and may suggest corrections, while preserving the teacher's original content and intent.
- The teacher retains the final decision to accept content despite a warning. The system should record whether the error was marked intentional or the teacher explicitly continued despite the warning.

### C. Release-one functional scope

The following five functions are owner-approved for the first release:

| ID | Function | Status |
|---|---|---|
| F1 | Write and edit chemistry questions | Approved |
| F2 | Insert and edit chemical formulas and symbols | Approved |
| F3 | Create and edit chemical equations | Approved |
| F4 | Scientific validation and actionable warnings | Approved |
| F5 | Feedback/reporting channel | Reassigned to a shared application service; not an E5-owned function |

Specialized molecular-structure editors, apparatus/experiment drawing tools and advanced typed quantitative chemistry are outside current F1–F4 release-one scope and are separately governed L3-A extension candidates under §8.0-K.4 and §8.14.7; they are not L2 or L3-P closure requirements unless separately approved. A full chemistry question bank, AI question generation and secondary-stage curriculum support are outside the current release-one scope and are not included in the approved F1–F4 functions. Deferral of a specialized tool does not prohibit textual authoring of the corresponding question.

### D. Offline-first and connected services

- Core authoring, formula/equation processing, supported scientific validation, preview, save/restore and output workflows must work locally after installation.
- Essential chemistry reference data for core validation must be available locally and versioned.
- Feedback submission and optional attachments require connectivity; submissions should be retained locally while offline and sent when connectivity returns.
- Update checks are periodic/configurable and downloads require user consent. Network loss must not disable the installed application or its core workflows.
- No mandatory periodic online renewal or network-dependent runtime is permitted for core operation.

### E. Application and presentation boundaries

- Flutter/Dart remains the application foundation and owns application lifecycle, general UI, permissions, document orchestration and host responsibilities.
- E5 owns chemical meaning, typed chemical models, domain processing and chemical validation; it does not own canonical document acceptance, persistence, general text shaping, page/canvas behavior, general mathematics, asset lifecycle, question identity or PDF/print orchestration.
- WebView is a bounded, optional, replaceable specialist surface invoked only when needed. It has no independent application-wide authority, does not own canonical chemical data, document state, save/restore or persistence, and cannot control general application UI or other engines.
- No specific WebView library, chemistry package, renderer or editor technology is approved by this decision record.

### F. Current internal functional decomposition

The current redesign uses the following owner-approved component boundaries. Detailed functional specifications and component acceptance-test expected outcomes for C1–C4 are owner-approved in the corresponding subsections below; execution evidence and implementation contracts remain separate gates.

| Component | Current responsibility |
|---|---|
| C1 — Chemical Editor | Hybrid authoring surface: edit the Arabic question in one primary editor; insert formulas/equations inline; open a specialist editor only when needed |
| C2 — Formula Processor | Structured formulas, element symbols, subscripts, superscripts, brackets/groups, ions and electrical charges |
| C3 — Equation Processor | Chemical equations/reactions, equation structure, balance checking and automatic balancing |
| C4 — Validation Engine | Scientific/chemical validation, diagnostics, severity/status and teacher-intent handling |

These C1–C4 names and boundaries supersede the conflicting six-domain C1–C6 decomposition in the historical material below for purposes of the current redesign. This does not authorize changing E1–E4 or E6–E7.

### G. Component decisions already approved

**C1 — Chemical Editor**
- Hybrid editing is approved: one primary question editor with inline insertion of chemical content and optional specialist editing when required.
- C1 owns text editing/insertion orchestration only; it delegates formula semantics to C2, equation semantics to C3 and scientific validation to C4.
- C1 acceptance tests C1-T01…C1-T10 are approved, with C1-T11…C1-T15 added for performance, responsiveness and mobile usability. Their exact measurable thresholds and reference devices must be finalized before execution evidence can be judged.

### C1 — detailed functional specification (owner-approved) — 2026-11-29

**Status:** The owner approved this detailed C1 Chemical Editor specification and C1-T01…C1-T15 acceptance-test elaboration on 2026-11-29. Approval is specification-level only; implementation, test authoring/execution, CI and device/PDF/print verification remain separate and unverified. The previously approved hybrid-editor direction and baseline test identifiers are preserved. No E5 maturity level is assigned here.

#### 1. Purpose and ownership

C1 — Chemical Editor provides the teacher-facing authoring workflow for chemistry questions. It coordinates one primary question-editing surface, inline insertion/editing of supported chemical objects, and an optional specialist editing surface when a task benefits from it.

C1 owns:
- The chemistry authoring interaction and orchestration between the primary question editor and specialist chemical editing surfaces.
- Entry, selection, insertion, replacement, reopening and editing workflows for typed chemical objects within question content.
- The inline insertion anchor/placeholder and the hand-off between surrounding question content and a chemical object.
- Contextual access to C2 formula operations, C3 equation operations and C4 validation findings.
- A consistent preview/confirm/cancel interaction for domain edits, while routing accepted changes through shared document commands.
- Preservation of the teacher's authored question and explicit decisions when diagnostics are shown.

C1 does not own:
- General text source semantics, Arabic shaping, bidi ordering, typography, caret/selection internals or general text layout (E2).
- Formula parsing, formula structure, element/group/subscript/superscript/charge semantics (C2).
- Equation parsing, reaction structure, conservation checks or automatic balancing (C3).
- Scientific validation rules, diagnostic classification or chemistry knowledge packs (C4).
- Page coordinates, canvas gestures or page flow (E1/E7); asset payload lifecycle (E6); general mathematics (E3).
- Canonical document acceptance, durable persistence, history coordination or PDF/print generation (Document Core, Persistence, Command & History and PDF & Print).

#### 2. Primary editor and specialist-surface policy

- The default workflow is one primary question editor in which the teacher writes the complete question, including ordinary Arabic/Latin text.
- Supported formulas and equations are inserted as typed inline chemical objects at the teacher-selected insertion point. They must behave as part of the question's logical content, not as unrelated floating screenshots.
- The primary editor remains the normal entry point. A specialist chemical surface is optional and invoked only when a supported operation requires a richer editing interaction.
- Opening a specialist surface must preserve the current question, insertion anchor, selected chemical object and surrounding text. Returning from it restores the teacher to the appropriate context.
- The specialist surface is replaceable; it cannot become a second canonical editor or own document state.
- Unsupported chemical content remains writable as ordinary text. C1 must not force conversion to a structured object or block question authoring because a specialist tool cannot analyze it.
- The interface must distinguish text-authored chemistry from structured C2/C3 objects where needed, without silently changing or discarding either representation.

#### 3. Typed insertion and delegated operations

- Formula insertion/editing is requested from C2; C1 hosts the interaction and embeds the returned typed formula object.
- Equation insertion/editing is requested from C3; C1 hosts the interaction and embeds the returned typed equation object.
- C4 validation is invoked against supported typed content and returns findings for presentation. C1 displays findings and teacher actions but does not reinterpret scientific rules.
- C1 may request revalidation after an accepted edit; it must not mutate formula/equation models to satisfy a finding.
- Replacing an existing chemical object requires an explicit teacher action and must preserve stable object identity where the shared model/history contract permits.
- Insertion, replacement, accepted specialist edits and accepted corrections are submitted as logical document-change intents through Command & History and Document Core. C1 never writes directly to Persistence or canonical document state.

#### 4. Mixed text, inline behavior and presentation hand-off

- E2 remains the authority for surrounding text, Arabic shaping, bidi and text layout. C1 supplies typed inline-object boundaries/representations and consumes E2's text-layout integration contract.
- Inline chemical objects must retain their internal semantic order and must not be corrupted by surrounding RTL/LTR reordering.
- The visual representation may be rendered by a replaceable chemical renderer, but the typed C2/C3 source remains canonical.
- Selection and editing affordances must identify whether the teacher selected surrounding text or a chemical object; actions must route to the correct owner.
- C1 may expose object dimensions and baseline/alignment metadata required by E2/E1, but does not define page coordinates or general typography.
- Editor-only controls, selection decorations and specialist UI must not appear in final PDF/print output. PDF & Print consumes accepted semantic content through its own output contract.

#### 5. Preview, validation and teacher control

- Specialist edits and proposed corrections are previewed before acceptance where the operation can materially change existing content.
- Cancel/reject leaves the previously accepted question and chemical object unchanged.
- A C4 warning or confirmed scientific-error finding does not block ordinary authoring or silently remove content.
- The teacher may mark an error intentional for assessment or explicitly continue despite a warning; C1 presents these as distinct actions and routes the decision to the shared auditable decision/history path.
- Accepting a C4 correction is an explicit edit routed through C1 and shared commands. The correction remains a proposal until the teacher accepts it.
- C1 must retain the ability to author deliberately incorrect formulas/equations and unsupported chemistry as educational question content.

#### 6. Offline, lifecycle and recovery

- The primary authoring workflow, supported C2/C3 specialist operations, C4 local validation, preview, save/restore and editing context recovery work without network access after installation.
- Opening/closing a specialist surface, switching between text and chemical objects, or receiving a validation result must not lose uncommitted teacher text.
- A committed compound operation should be one logical undo/redo unit where the shared command contract defines it as such; transient previews and cancelled operations must not enter history.
- Save/restore must preserve question text, typed chemical objects, their order/anchors, stable identities, teacher-intent decisions and the necessary model/rule provenance.
- Renderer or specialist-surface failure must not destroy canonical source. C1 must retain or restore the editable source and report the presentation failure clearly.

#### 7. C1 acceptance suite — owner-approved detailed expected outcomes

The C1-T01…C1-T15 identifiers and their detailed expected outcomes below are owner-approved as the component acceptance-test specification. Measurable performance thresholds and reference devices remain open until a baseline is collected. Approval is not execution evidence.

| Test | Owner-approved expected outcome |
|---|---|
| C1-T01 | Create a chemistry question in the single primary editor using ordinary Arabic/Latin text; verify E2 retains editable source and C1 does not duplicate text authority. |
| C1-T02 | Insert a supported C2 formula at a selected text anchor; verify typed structure, insertion order and surrounding text are preserved. |
| C1-T03 | Insert a supported C3 equation inline; verify equation semantics remain C3-owned and the surrounding question remains editable. |
| C1-T04 | Reopen and edit an existing formula through C2; verify explicit replacement/acceptance and no loss of unrelated question content. |
| C1-T05 | Reopen and edit an existing equation through C3; verify participants/source and teacher-authored intent are preserved unless explicitly changed. |
| C1-T06 | Open the optional specialist surface and return; verify text, selection, insertion anchor and chemical-object identity are restored. |
| C1-T07 | Cancel a specialist edit or replacement; verify the accepted document state and history remain unchanged. |
| C1-T08 | Display C4 findings inline/in context; verify C1 presents status/severity and routes actions without owning or altering validation rules. |
| C1-T09 | Keep an intentionally incorrect or unbalanced object and record the teacher's intentional/continue decision distinctly; verify authoring is not blocked. |
| C1-T10 | Accept a teacher-approved correction or specialist edit through the shared command path; verify one logical reversible change and Document Core acceptance. |
| C1-T11 | Author, insert, edit, preview and save/restore representative supported content with network disabled. |
| C1-T12 | Mix Arabic/Latin text, punctuation, numerals and inline formulas/equations; verify E2 owns bidi/shaping and chemical internal order is preserved. |
| C1-T13 | Force specialist-surface or renderer failure; verify canonical source remains recoverable and the failure is reported without data loss. |
| C1-T14 | Exercise repeated insertion/edit/reopen/undo/redo/copy operations; verify stable identities, correct anchors and no duplicate/orphaned objects. |
| C1-T15 | Measure primary-editor responsiveness, specialist open/return latency and common editing operations on named representative Android devices; freeze thresholds only after baseline measurement. |

**Acceptance rule:** Each test must have concrete question/text/formula/equation fixtures, expected source and typed-object snapshots, expected command/history outcomes and applicable offline/output evidence. The detailed C1-T01…T15 suite is approved as a specification; test authoring, execution, CI and device evidence remain separate. No test is represented as authored, executed or passed.

#### 8. Open decisions deliberately not frozen

- Exact UI layout and specialist-surface interaction pattern, subject to the approved single-primary-editor principle.
- Measured performance budgets and named reference Android devices.
- Exact inline object sizing/baseline contract with E2 and E1, using their approved shared units/metrics.
- Exact keyboard/toolbar shortcuts and accessibility affordances.
- The precise atomic grouping of compound edits under Command & History.
- Renderer/specialist technology and licensing; no library, WebView package or editor technology is selected by this specification.

**C2 — Formula Processor**
- Support for positive and negative ions and electrical charges is included from the first release, including charges with magnitude greater than one.
- Preserve the structural distinction between subscripts (atom/group counts) and superscripts (ionic charge), including their coexistence, parentheses and polyatomic groups.
- The existing C2 test baseline C2-T01…C2-T17 is approved as the current specified suite; test execution is not claimed.

**C3 — Equation Processor**
- Automatic equation balancing is included in the first release, not deferred.
- Balance checking and automatic balancing are separate operations.
- Both operations must run locally without internet.
- Automatic balancing may change coefficients only; it must not alter chemical formulas, species, charges or the teacher-authored equation source.
- The proposed balanced result is shown to the teacher for review before acceptance.- The supported analytical scope is limited to equation types found in the Yemeni curriculum for Grades 1–9. Curriculum mapping is still required; do not infer a final type list without reviewing the actual curriculum.
- Specialized redox balancing is included in the first release.- Input is unrestricted: teachers may enter equations outside the supported analytical scope. The editor must preserve them; C3/C4 must report unsupported, ambiguous or unprocessable cases clearly rather than fabricate a result.
- Intentionally unbalanced or incorrect equations remain authorable as educational prompts.
 
### C2 — Formula Processor — detailed functional specification (owner-approved) — 2026-11-29

**Status:** Owner-approved detailed C2 functional specification and C2-T01…C2-T17 acceptance-test elaboration. The owner explicitly approved this specification on 2026-11-29. Approval covers the specification and expected test outcomes only; it does not claim implementation, executable test authorship, test execution, CI success or device/PDF/print verification. Formula notation beyond the evidenced Grades 1–9 Aden/Sana'a textbook corpus remains explicitly gated by curriculum mapping.

#### 1. Purpose and ownership

C2 owns the canonical typed representation and deterministic local parsing/editing of chemical formulae and formula-level notation used by C3 and C4.

C2 owns:
- Element identity and symbol recognition within the supported reference set.
- Formula composition: element occurrences, atom counts, nested groups and group multipliers.
- Formula-level isotope, state or hydrate notation only where explicitly included by the approved curriculum corpus and grammar.
- Subscript/count semantics, superscript ionic-charge semantics, charge sign and magnitude, and polyatomic-ion structure.
- Formula source parsing, structural diagnostics, typed formula snapshots and renderer-independent semantic projections.
- Stable formula identity/revision and parser/schema/reference-data provenance needed by callers and persistence contracts.

C2 does not own:
- Equation participants, reaction arrows, equation coefficients, conservation checks or balancing (C3).
- General text editing, Arabic shaping, bidi, typography, caret/selection or question layout (E2/C1).
- Broad scientific correctness, chemical plausibility, curriculum applicability decisions or teacher-intent policy (C4).
- Canonical document acceptance, question identity, page placement, history, persistence or PDF/print generation (Document Core, E7, Command & History, Persistence and PDF & Print).
- General mathematics or a general-purpose algebra/CAS service (E3).

#### 2. Canonical typed formula model

The canonical model is semantic and renderer-independent. A proposed minimum model contains:

- **FormulaDocument:** stable object ID, schema version, source revision, original authored source, parsed formula tree, parse status, diagnostics and provenance.
- **FormulaSequence:** an ordered sequence of formula terms, preserving authored order and explicit grouping boundaries.
- **ElementTerm:** a validated element symbol/element identity and an atom count. An omitted count has semantic value one; the source-preservation layer retains whether the count was explicitly written.
- **GroupTerm:** a nested sequence with an independent positive integer multiplier and explicit delimiter kind. Nested parentheses/brackets must remain structurally nested, not flattened into a text approximation.
- **IsotopeAnnotation:** a distinct mass-number/element annotation only if the target curriculum fixtures establish it as supported. It must never be confused with an atom-count subscript or ionic-charge superscript.
- **ChargeAnnotation:** signed integer net charge, including positive, negative, magnitude greater than one and magnitude one. Charge is independent of all atom/group counts and is attached to the appropriate formula/ion scope.
- **StateAnnotation / HydrateComponent:** separate typed annotations/components only for notation proven in the approved curriculum corpus. They must not be folded into an element symbol or confused with an equation participant coefficient.
- **SourceSpan / SourceLexeme:** source ranges and original token forms sufficient to preserve teacher input, diagnose a precise location and support safe round-trip editing.

The model must preserve semantic equivalence without requiring lexical normalization of the teacher's source. Presentation may omit conventional implicit values (such as count one) only in a derived projection; the typed model and source record remain unambiguous.

#### 3. Structural invariants and notation rules

1. Element symbols are case-sensitive and validated against the versioned local element-symbol reference set. Unknown symbols are not silently rewritten to a nearby valid symbol.
2. A subscript/count belongs to the immediately preceding element or closed group according to the grammar. It represents multiplicity, never ionic charge.
3. A superscript charge is a signed integer annotation at its defined formula/ion scope. It must not be stored as an atom count or group multiplier.
4. Both count and charge may coexist on the same formula, group or ion where the notation and scope are valid. Parsing must preserve which value came from which source position and notation role.
5. Positive and negative ions are first-release requirements. Charge magnitudes greater than one are first-release requirements; magnitude one must also be represented correctly.
6. Parentheses and supported bracket types create nested group nodes. Group multipliers apply to the complete immediately preceding group, not to a neighboring term.
7. Polyatomic groups/ions retain their internal atom composition and group identity. They must not be flattened into a bag of element counts in the editable canonical source.
8. Formula-level charge is distinct from an equation coefficient. C2 never consumes or emits reaction coefficients as part of formula semantics.
9. State, isotope and hydrate forms are supported only to the extent established by the approved target textbook fixtures. Unmapped or unsupported notation remains preserved as source and is classified as unsupported/ambiguous rather than guessed.
10. Whitespace and typography variants may be normalized for token recognition only where this does not alter meaning; the original source is retained for editing and audit.

#### 4. Parsing, editing and result contract

C2 exposes separate deterministic local operations:

- **Parse:** accepts authored formula source plus parser/reference-data versions; returns a typed formula snapshot, source spans, parse status and diagnostics. It does not mutate a document.
- **Validate structure:** checks grammar and model invariants only. It does not pronounce a formula scientifically correct or curriculum-appropriate.
- **Edit proposal:** accepts a formula revision and explicit structured edit intent; returns a proposed next typed snapshot and source mapping. The caller previews and routes accepted document changes through shared Command & History and Document Core.
- **Serialize/restore:** serializes versioned semantic source and provenance; restore must either reconstruct faithfully or return a clear compatibility/unsupported-version result without destructive reinterpretation.
- **Projection:** supplies semantic output and measurement hints to contracted renderers/E2/PDF & Print. A renderer projection is never the canonical source.

Every response includes the source revision/schema/parser/reference-data identity that produced it. A result computed for an obsolete source revision must be rejected or reconciled by the caller; it must never overwrite newer teacher edits. Parse failure must preserve the original source. C2 must distinguish at least: valid supported structure, invalid structure, unsupported notation, ambiguous notation and unprocessable/internal failure. These states are not interchangeable.

#### 5. C2-to-C3 and C2-to-C4 contracts

- C3 references C2 formula models for reaction participants and coefficients remain independently owned by C3.
- C3 must not implement a second formula parser, duplicate charge/count semantics or reinterpret a C2 diagnostic.
- C2 exposes element identity/count data and formula net charge in a stable typed contract so C3 can perform atom and charge conservation checks.
- C4 consumes C2 structure/readiness and diagnostics as evidence. A C2 parse failure or unsupported form limits validation; it is not by itself a confirmed scientific error.
- Formula identity, schema/parser version, reference-set version and source revision travel with downstream results for reproducibility.
- C2 does not decide whether an otherwise parseable formula is chemically plausible, commonly used, or taught in the selected curriculum.

#### 6. Editing, source preservation and presentation

- Editing one term/group/charge must preserve unrelated formula terms and their identities where the shared model contract permits.
- Insert, replace, delete, copy and paste operations must have deterministic identity rules. A copied formula receives a new object identity while preserving semantic content; moving an existing formula preserves identity.
- Cancelled previews do not mutate canonical state or enter history. An accepted formula edit is one logical change through shared commands/Core.
- Original authored source and the typed model remain recoverable if parsing, rendering or a specialist editor fails.
- C2 exposes semantic ordering and object bounds/measurement hints only. E2 owns surrounding text, shaping, bidi, typography and wrapping; E1 owns page placement.
- Mixed Arabic/Latin layout must not reverse or reorder the internal chemical sequence, subscripts, superscripts, group nesting or charge signs.
- Editor selection handles, preview decorations and specialist controls are not part of final PDF/print output.

#### 7. Offline, determinism, versioning and recovery

- Supported parsing, structural validation, editing proposals, preview data and serialization/restore operate locally without network access after installation.
- The same source, grammar version and reference-data version produce deterministic parse structure and diagnostics.
- Persisted formula source records schema, parser/grammar and reference-set versions. Updates must not silently reinterpret saved teacher content.
- Unknown future schema versions, missing reference data and corrupt payloads return explicit recoverable errors; they do not replace or erase the source.
- Renderer or specialist-surface failure affects only the derived presentation, never the canonical formula source.
- C2 maintains no independent persistence store or competing undo/redo stack.

#### 8. C2 acceptance suite — detailed expected outcomes for C2-T01…C2-T17

The existing identifiers are retained and elaborated below. Fixtures must include source strings, expected typed trees, source spans, parse status and diagnostics. These are acceptance specifications, not evidence that executable tests have been written or run.

| Test | Owner-approved expected outcome |
|---|---|
| C2-T01 | Parse a simple formula with multiple element symbols and omitted/explicit count one; verify case-sensitive element identity, ordered terms and semantic count one while preserving the authored lexemes. |
| C2-T02 | Parse single- and multi-digit atom-count subscripts; verify each count attaches to the correct preceding element and is not interpreted as a charge or coefficient. |
| C2-T03 | Parse a simple parenthesized group with a multiplier; verify the multiplier applies to every term inside that group and the group remains a nested node. |
| C2-T04 | Parse nested parentheses and supported bracket combinations; verify nesting, delimiter identity and multiplier scope are preserved without flattening or reassociation. |
| C2-T05 | Parse a supported polyatomic ion/group; verify its internal composition and group boundary remain intact as an editable structure. |
| C2-T06 | Parse positive monovalent and multivalent ions; verify positive sign and exact charge magnitude are stored in ChargeAnnotation, independently of counts. |
| C2-T07 | Parse negative monovalent and multivalent ions; verify negative sign and exact magnitude are retained, including unambiguous magnitude-one representation. |
| C2-T08 | Parse a formula containing both atom/group subscripts and a superscript ionic charge; verify distinct typed fields, source spans and correct attachment scope. |
| C2-T09 | Parse a charged polyatomic group with an outside group multiplier where supported; verify group multiplicity and group charge are not conflated and the model preserves their respective scopes. |
| C2-T10 | Parse curriculum-evidenced state notation; verify it is a separate state annotation and not part of the element symbol, count or charge. If the fixture corpus does not establish a state form, record it as unsupported rather than inventing support. |
| C2-T11 | Parse curriculum-evidenced isotope notation; verify mass number is a distinct isotope annotation, not a subscript count or ionic charge. If not evidenced in scope, preserve as unsupported source. |
| C2-T12 | Parse curriculum-evidenced hydrate notation; verify component boundaries and any supported separator/count semantics are represented independently. If not evidenced in scope, preserve as unsupported source. |
| C2-T13 | Exercise malformed syntax: unmatched delimiters, misplaced/missing counts, malformed charge and invalid token sequences; verify precise structural diagnostics and unchanged original source. |
| C2-T14 | Exercise unknown symbols and notation outside the approved grammar; verify unsupported/unknown status without silent correction, deletion or a false scientific-error verdict. |
| C2-T15 | Edit one element, count, group or charge in a formula; verify explicit proposed diff, stable unaffected identities, correct source mapping, cancel non-mutation and accepted logical-change behavior. |
| C2-T16 | Serialize, restore, copy and paste representative nested/ionic formulae; verify semantic round-trip, provenance/version retention, new identity on copy, and explicit compatibility errors without destructive migration. |
| C2-T17 | Hand off formula models to C3 and C4 and exercise mixed Arabic/Latin projection; verify C3 receives element counts/net charge without a duplicate parser, C4 distinguishes parse readiness from scientific validity, and chemical internal order survives RTL/LTR layout. |

**Acceptance rule:** Each test must be backed by a frozen fixture corpus derived from the approved Aden/Sana'a Grades 1–9 textbook editions, expected typed-model snapshots, source-preservation assertions and explicit parser/reference-data versions. T10–T12 must not be treated as supported release-one notation until curriculum evidence is recorded. Any additional notation discovered in curriculum mapping must be added through a traceable scope/fixture update. Approval of this suite will remain specification-level; executable tests and results require separate evidence.

#### 9. Open decisions and evidence gates

- Freeze the authoritative element-symbol/reference-set version and its update policy.
- Complete the actual textbook notation inventory for Aden and Sana'a tracks, editions, grades and school years; use it to decide whether isotope, state and hydrate forms are in release-one scope.
- Confirm exact grammar for typography variants, charge placement, delimiter variants and any notation whose textbook rendering is ambiguous.
- Define concrete serialization schema/API field names and stable identity/copy semantics with Document Core, E7 and Command & History.
- Define shared units/tolerances for inline measurement with E2/E1 and semantic formula output with PDF & Print.
- Collect measured Android reference-device baselines before freezing performance thresholds.
- Evaluate renderer/editor technology separately; this specification selects no package, library or WebView.

**C2 approval status (2026-11-29):** The owner explicitly approved the typed model, charge/count distinctions, scope limits, cross-engine contracts and C2-T01…T17 expected outcomes. The former C2 owner-approval blocker is closed. The open items above are curriculum, reference-data, grammar/API and implementation-evidence gates; they do not reverse or suspend the recorded specification approval. Implementation, executable test authoring/execution, CI and device/PDF/print evidence remain unverified and separately governed.


### C3 — detailed functional specification (owner-approved) — 2026-11-29

**Status:** **Owner-approved on 2026-11-29.** The detailed C3 contracts, typed equation model, separate parse/check/balance operations, coefficient-only balancing rules, teacher-acceptance gate, curriculum/redox boundaries, diagnostic taxonomy, offline/source invariants and C3-T01…T20 acceptance suite are approved at specification level. No E5 maturity level is assigned here. Implementation and execution evidence remain separate and unverified.

#### 1. Purpose and ownership

C3 — Equation Processor owns the structured representation and domain operations for chemical equations and reactions. It accepts teacher-authored equation content, preserves its source, exposes a typed reaction model, checks conservation balance, and proposes coefficient-only balancing results.

C3 does not own:
- Formula semantics or formula parsing rules (C2).
- General text editing, Arabic shaping, bidi ordering or question layout (C1 coordinates insertion; E2 owns general text).
- Scientific interpretation beyond the defined equation/conservation checks, including whether a reaction is chemically plausible or appropriate (C4).
- General-purpose algebra/CAS services (E3 owns general mathematics; C3 may use a bounded contracted numeric/linear-algebra capability).
- Canonical document acceptance, persistence, question identity or PDF/print generation (Document Core, Persistence, E7 and PDF & Print retain those authorities).

#### 2. Canonical equation model

The proposed typed model contains:
- An ordered list of reaction sides, each containing one or more participants.
- Each participant references a C2 formula model and has a coefficient represented independently from the formula's subscripts, superscripts and charge.
- A reaction operator with a typed direction: forward, reversible/equilibrium, or another explicitly supported arrow form.
- Optional participant state/phase annotations and reaction-condition annotations (for example temperature, pressure, catalyst or heat) as typed annotations, not as part of a formula.
- Source/provenance metadata sufficient to preserve the teacher-authored input, its parsed representation and the C2/reference-data versions used.
- Stable participant identities so editing, reordering, copy/paste and history operations do not silently change participant meaning.

The source text and typed model must remain recoverable. A parser or renderer failure must not discard the teacher's input. Unsupported syntax is retained as authored content and receives a diagnostic; it is not silently normalized into a different equation.

#### 3. Separate operations

**A. Parse / structure**
- Recognize equation sides, participant boundaries, coefficients, reaction arrows and supported annotations.
- Delegate each chemical formula to C2; C3 must not implement a second formula parser.
- Preserve participant order and explicit coefficients.
- Return structured diagnostics for malformed, ambiguous or unsupported input.

**B. Balance check**
- Determine whether the equation as currently authored conserves each supported element and, where applicable, net electrical charge.
- Report the imbalance by element/charge and identify the affected side/participants where determinable.
- Do not modify source, coefficients or formulas.
- A balanced result means conservation is satisfied; it is not by itself a claim that the reaction is chemically plausible or scientifically correct. C4 owns broader scientific validation.

**C. Automatic balancing**
- Operate only on a structurally analyzable equation within the declared curriculum-supported balancing scope.
- Change coefficients only. Formula identity, atom counts, groups, isotope/state annotations, charges, participant identities, arrow type and teacher-authored source remain unchanged.
- Return the smallest positive integer coefficient ratio when a unique supported solution exists; omit coefficient 1 in presentation only if the canonical model still represents it unambiguously.
- If no solution, multiple materially distinct solutions, insufficient information or unsupported chemistry prevents a defensible result, return an explicit status and explanation rather than guessing.
- Present the proposed coefficient set as a preview/diff. The teacher must explicitly accept it before it becomes an authored change. Rejection leaves the original equation untouched.
- Balance checking and automatic balancing are separate user actions and separate service operations.

#### 4. Redox and curriculum boundary

- Specialized oxidation-reduction balancing is included in release one, as already approved in §8.0-G.
- The exact redox methods, media (acidic/basic/neutral), reaction forms and equation classes supported by the engine must be enumerated from the actual Aden/Sana'a target textbooks and approved curriculum editions before the analytical coverage list is frozen.
- Do not assume that every theoretical redox form, every reaction family or all advanced electrochemistry is supported merely because redox balancing is in scope.
- The curriculum mapping must record, for each in-scope class: textbook/edition/grade/unit/lesson reference, representative authored examples, required input notation, whether parsing/checking/balancing are supported, and the corresponding acceptance fixtures.
- Until that map is approved, the final supported equation-type list remains open. The first release prioritizes common curriculum cases; uncommon/advanced cases remain text-authorable and are explicitly marked unsupported for analysis where appropriate.

#### 5. Diagnostic and result states

The proposed result taxonomy is:
- **Balanced:** analyzable equation conserves supported elements and charge.
- **Unbalanced:** analyzable equation has one or more identified conservation mismatches.
- **Unsupported:** the equation is preserved but its structure or chemistry is outside the declared analytical scope.
- **Ambiguous:** more than one interpretation or materially distinct balancing result cannot be resolved safely.
- **Invalid input:** the expression cannot be interpreted as a valid equation structure under the parser contract.
- **Analysis unavailable:** a bounded processing failure prevents a result; this is not a scientific-error verdict.

C3 reports equation structure and conservation findings. C4 combines these with formula-level and broader chemical rules to classify scientific status as correct, needs review/uncertain, or confirmed scientific error. An unsupported or unavailable result must never be relabeled as a confirmed chemical error.

#### 6. Offline, source and version invariants

- Parsing, balance checking and supported automatic balancing run locally without internet after installation.
- Any required rule/reference data is locally available, versioned and traceable.
- Updating a parser, balancing algorithm or reference-data package must not silently reinterpret previously authored equations.
- The canonical authored source, typed equation model and accepted coefficient edits must be recoverable through the shared Document Core/Command & History contracts.
- C3 returns proposed domain mutations; Document Core remains the sole authority that accepts canonical document state.

#### 7. Owner-approved C3 acceptance suite

The following C3-T01…T20 suite is owner-approved as the component acceptance-test specification. Approval is not execution evidence and does not replace the broader cross-engine tests that will be reconciled later.

| Test | Owner-approved expected outcome |
|---|---|
| C3-T01 | Parse a simple equation into ordered reactants/products and a typed arrow without changing source. |
| C3-T02 | Parse multiple participants on each side and preserve their order and identities. |
| C3-T03 | Parse explicit coefficients independently from C2 formula subscripts, superscripts and charges. |
| C3-T04 | Delegate participant formula parsing to C2 and preserve C2 structural errors/diagnostics. |
| C3-T05 | Preserve reversible/equilibrium arrows and supported reaction-condition annotations. |
| C3-T06 | Check a balanced equation and report conservation success without modifying the authored equation. |
| C3-T07 | Check an unbalanced equation and identify element-count mismatches by side. |
| C3-T08 | Check ionic equations for both element and net-charge conservation where applicable. |
| C3-T09 | Balance a supported equation and return the smallest positive integer coefficient ratio. |
| C3-T10 | Prove balancing changes coefficients only; formulas, charges, participant identities and source remain byte/semantically unchanged. |
| C3-T11 | Preview a proposed balance, reject it, and verify the original equation remains unchanged. |
| C3-T12 | Accept a proposed balance and record it as one reversible logical edit through shared history. |
| C3-T13 | Balance a representative curriculum-supported redox equation using the approved redox procedure. |
| C3-T14 | Submit an equation outside the supported analytical curriculum map; preserve it and return Unsupported without fabricating coefficients. |
| C3-T15 | Submit ambiguous or under-specified input; return Ambiguous/Analysis unavailable as appropriate, with no silent mutation. |
| C3-T16 | Author an intentionally unbalanced equation as an educational prompt; preserve teacher intent and allow C4 warning handling. |
| C3-T17 | Run parsing, balance checking and supported balancing with network disabled. |
| C3-T18 | Save/restore representative equations and verify source, typed structure, coefficient decisions and reference-data provenance. |
| C3-T19 | Change the equation parser/balancer or reference-data version and verify old authored equations are not silently reinterpreted. |
| C3-T20 | Exercise Arabic/Latin mixed question text and verify C3 preserves equation-internal order while E2 owns surrounding bidi/shaping. |

**Acceptance rule:** Each test must eventually carry concrete fixtures, expected typed structure, expected diagnostic/result, expected source-preservation assertions and applicable history/persistence evidence. The suite is approved as a specification; authored-in-repository, executed, CI and device states must be recorded separately.

#### 8. Open decisions deliberately not frozen

- Final curriculum equation-class matrix and exact textbook edition coverage.
- Exact redox sub-method coverage and supported reaction media, based on textbook evidence.
- Detailed coefficient syntax and whether fractional intermediate coefficients are exposed (the proposed canonical output is positive integer ratios).
- Exact parser grammar for state symbols, conditions and arrow variants, coordinated with C2.
- Numeric/performance budgets and reference devices, which require measured baselines.
- Implementation algorithm/library selection; no package, CAS, renderer or WebView is approved by this subsection.

### C4 — detailed functional specification (owner-approved) — 2026-11-29

**Status:** The owner approved this detailed C4 validation contract and C4-T01…T20 acceptance-test specification on 2026-11-29. Approval is specification-level only; implementation, test authoring/execution, CI and device/PDF/print verification remain separate and unverified. No E5 maturity level is assigned here.

#### 1. Purpose and ownership

C4 — Validation Engine evaluates supported chemical content and returns explainable, actionable findings while preserving teacher authorship. It combines structural and domain evidence from C2 (formulas) and C3 (equations) with versioned local chemistry-reference rules and curriculum context.

C4 owns:
- Chemical/scientific validation rules within the declared release-one knowledge scope.
- Classification of findings, evidence, explanation and suggested correction.
- The distinction between confirmed scientific error, uncertain/needs-review content, and content supported as correct.
- Teacher-intent handling for deliberately incorrect or unbalanced educational prompts, including explicit override/continue decisions.

C4 does not own:
- Parsing or canonical formula/equation structures (C2/C3).
- General spelling, grammar, Arabic text quality or general factual claims outside chemistry.
- General mathematics (E3), document acceptance (Document Core), durable persistence (Persistence), or final question/mark/page semantics (E7).
- Automatic rewriting of teacher content. It may propose a correction, but any content mutation requires an explicit teacher action and the normal shared document-change path.

#### 2. Validation pipeline

Validation is a staged, explainable pipeline. Each stage reports its own evidence and does not impersonate a later stage:
1. **Input/structure readiness:** consume C2/C3 parse status. If structure is invalid, ambiguous, unsupported or unavailable, preserve the source and report that validation is limited; do not infer a scientific error from parser failure.
2. **Structural/domain checks:** verify formula and equation invariants exposed by C2/C3, including supported element/group/charge structure and conservation findings.
3. **Chemical knowledge checks:** apply only versioned rules and reference facts available in the local release-one knowledge pack.
4. **Curriculum-context checks:** where applicable, use the selected curriculum track, grade, textbook edition and applicable school year to distinguish scientific validity from curriculum inclusion/assessment eligibility.
5. **Finding aggregation:** combine findings without hiding their provenance, confidence, rule version or affected source range/object.
6. **Teacher decision:** present explanation and optional correction; preserve original content unless the teacher explicitly chooses a change. Record intentional-error designation or explicit continue/override separately from the scientific finding.

#### 3. Result classification and severity

The engine must expose two independent dimensions:

**Scientific status**
- **Correct / supported:** all applicable checks within the declared coverage completed without a detected issue. This wording must not imply exhaustive scientific proof beyond the knowledge/rule coverage.
- **Needs review / uncertain:** evidence is incomplete, ambiguous, conflicting, outside confidently validated conditions, or requires human judgement.
- **Confirmed scientific error:** a specific applicable rule/reference establishes a contradiction or invalidity with sufficient confidence and traceable evidence.

**Operational/attention severity**
- **Info:** explanatory note with no identified error.
- **Warning:** issue or uncertainty that deserves teacher review but is not a confirmed scientific error.
- **Error:** confirmed scientific error under a cited/versioned rule.
- **Unavailable:** validation could not be completed because required structure/rule data or processing was unavailable. This is an operational state, not a scientific severity and never equivalent to Error.

A confirmed error may be marked **intentional for assessment** by the teacher. That designation changes the authoring/assessment intent record; it does not erase the scientific finding or relabel the chemistry as correct.

#### 4. Findings and correction contract

Every actionable finding should carry, where applicable:
- Stable finding ID and rule ID/version.
- Target component/object and source span or structured node reference.
- Scientific status and severity as separate fields.
- Short explanation in teacher-facing language.
- Supporting reason/evidence and the scope/limitations of the rule.
- Optional proposed correction represented as a separate suggestion/diff.
- Whether the teacher marked it intentional, accepted a correction, dismissed a non-error advisory, or continued despite the warning.
- Timestamp and validation/reference-data version, through shared application/document history contracts.

C4 must never:
- Silently replace a formula, coefficient, charge, reaction arrow, statement or teacher-authored text.
- Delete or normalize an intentionally wrong example.
- Treat unsupported content, missing knowledge, parser errors or network-independent processing failures as proof of scientific error.
- Claim a full correctness guarantee when only a subset of applicable rules was evaluated.

#### 5. Teacher-intent and workflow rules

- The teacher can keep a confirmed incorrect formula/equation/statement when constructing a find-the-error, correction, critique or diagnostic question.
- The UI should make the scientific finding visible and explain why the content is flagged, without blocking ordinary authoring.
- The teacher can mark the error as intentional for the question, or explicitly continue despite the warning. These are distinct actions and must be recorded distinctly.
- If the teacher accepts a proposed correction, C4 emits a suggested domain change through C1 and the shared command/document pathway; it does not write directly to canonical document state.
- Revalidation after edits must not erase the prior decision history. Current findings may be recomputed, while prior teacher decisions remain auditable according to shared history policy.

#### 6. Knowledge pack, curriculum and offline behavior

- Release-one validation uses a bounded, curated knowledge/rule pack focused on common chemistry content actually appearing in the Yemeni curriculum for Grades 1–9; it is not a comprehensive chemistry encyclopedia.
- The knowledge pack is local, versioned, traceable to its source (textbook/edition/grade/unit/lesson or authoritative reference where appropriate), and usable without internet.
- Aden and Sana'a curriculum tracks are represented as curriculum context/data, not separate validation engines. Where Grades 1–4 differ, applicability follows the selected track; common content is not duplicated unnecessarily. Grades 7–9 shared content may reuse common references when confirmed by curriculum mapping.
- Teaching applicability and assessment eligibility are separate curriculum metadata; C4 must not infer one from the other.
- A school-year exclusion/adaptation changes the applicable curriculum context, not the underlying scientific truth of a formula or reaction.
- Content beyond the knowledge pack remains authorable. C4 returns Needs review/Unsupported coverage rather than inventing a rule or asserting an error.
- No online service is required for core validation. Optional future knowledge updates are downloaded only through the app's consented update mechanism and must not silently change the meaning of prior authored material.

#### 7. Integration contracts

- **C2:** provide structured formula, element/group/charge data and parse/structural diagnostics.
- **C3:** provide structured reaction participants, coefficient data, balance-check result and balancing proposal metadata.
- **C1:** display findings inline or in an actionable review surface; preserve teacher text and route accepted corrections through normal editing.
- **E2:** owns surrounding text, Arabic shaping and bidi; C4 references source locations without taking over text layout.
- **E3:** owns general mathematical computation; C4 may request bounded calculations through an explicit contract.
- **Curriculum context service/data:** provides track, edition, grade, year, teaching_status and assessment_status; C4 consumes rather than owns school policy decisions.
- **Document Core:** receives teacher-approved changes and remains the sole canonical acceptance authority.
- **Persistence/History:** store accepted content and auditable teacher decisions through shared services; C4 does not write directly to storage.

#### 8. Owner-approved C4 acceptance suite

The following C4-T01…T20 cases are owner-approved specification tests, not implementation or execution evidence.

| Test | Owner-approved expected outcome |
|---|---|
| C4-T01 | Validate a supported, correct common formula and return Correct/Supported with the rule-pack version. |
| C4-T02 | Detect a confirmed formula error covered by an explicit rule and provide its rule/evidence reference. |
| C4-T03 | Return Needs review when the input is ambiguous or evidence is insufficient, without asserting a confirmed error. |
| C4-T04 | Consume a C2 structural/parse failure and report limited validation rather than a scientific-error verdict. |
| C4-T05 | Consume C3 Balanced and Unbalanced results and keep conservation status distinct from broader reaction correctness. |
| C4-T06 | Detect a confirmed equation-level error only when a scoped, traceable rule supports that conclusion. |
| C4-T07 | Preserve an intentionally incorrect formula used in an error-detection question. |
| C4-T08 | Preserve an intentionally unbalanced equation and expose the finding without blocking authoring. |
| C4-T09 | Mark a finding intentional for assessment while retaining its scientific-error status. |
| C4-T10 | Record explicit teacher continuation despite a warning as distinct from intentional-for-assessment designation. |
| C4-T11 | Present a proposed correction as a non-mutating diff; rejecting it leaves source and canonical content unchanged. |
| C4-T12 | Accept a teacher-selected correction through C1/shared document commands and verify one reversible logical edit. |
| C4-T13 | Verify unsupported/out-of-scope chemistry returns limited coverage/Needs review, not Confirmed error. |
| C4-T14 | Verify missing or unavailable local rule data returns Unavailable and never Error. |
| C4-T15 | Apply curriculum track/grade/edition context without treating curriculum exclusion as scientific invalidity. |
| C4-T16 | Distinguish teaching_status from assessment_status for a curriculum item. |
| C4-T17 | Run the release-one validation suite with internet disabled. |
| C4-T18 | Verify each finding exposes stable rule identity, version, target and evidence/provenance. |
| C4-T19 | Update the local knowledge pack and verify prior authored source and teacher decisions are not silently rewritten. |
| C4-T20 | Revalidate after a teacher edit while preserving the audit/history of earlier teacher decisions under shared history rules. |

**Acceptance rule:** Each case must eventually include concrete curriculum/reference fixtures, expected status/severity, rule provenance, expected source-preservation assertions and applicable teacher-decision/history evidence. The suite is approved as a specification; test authoring, execution, CI and device evidence remain separate.

#### 9. Open decisions deliberately not frozen

- The exact common-content rule inventory and authoritative source hierarchy for the Grades 1–9 local knowledge pack.
- The final curriculum-track/edition/year mapping and which findings are curriculum-applicability notes versus scientific validation findings.
- Teacher-facing Arabic wording and localization of status/severity labels.
- Exact confidence thresholds and rule-conflict resolution policy; these must be explicit and testable, not arbitrary numeric scores.
- Which correction suggestions can be generated deterministically in release one versus shown only as explanatory guidance.
- Performance budgets and reference-device thresholds, to be set from measured baselines.
- Rule-pack update/version compatibility details and implementation technology; no external validation service, chemistry package or renderer is approved here.

### E5 — cross-component and cross-engine integration specification (owner-approved) — 2026-11-29

**Status:** Owner approved this cross-component and cross-engine integration specification, including its contracts, end-to-end workflows and E5-I01…I20 acceptance suite, on 2026-11-29. The release-one scope/dependency baseline and replacement L1/L2/L3 boundaries were subsequently owner-approved in this redesign authority (§8.0-H and §8.0-K). This integration section must be read together with those later controlling decisions. Approval is specification-level only; implementation, executable test authoring, test execution, CI success, Android/device verification and PDF/print verification remain separately tracked and unverified.

#### 1. Integration objective and governing rules

The purpose of this specification is to make C1–C4 operate as one coherent chemistry authoring capability inside Exam Editor Pro without creating duplicate authorities or bypassing shared application services.

The following rules govern every integration:
- C1 is the teacher-facing chemistry authoring orchestrator; C2 owns formula structure; C3 owns equation/reaction structure and balancing; C4 owns chemical validation and findings.
- Typed chemical source is canonical. Rendered glyphs, SVG, HTML, bitmap output or WebView DOM are derived presentation only.
- E2 owns surrounding text source, shaping, bidi and text layout. E5 supplies typed inline-object boundaries and semantic content.
- E1 owns page/canvas interaction and placement. E5 supplies content dimensions and interaction intents, not page coordinates or camera state.
- E3 owns general mathematical services. E5 owns chemical meaning, formula/reaction semantics and chemistry-specific stoichiometric rules.
- E6 owns external asset identity, payload and lifecycle. Native formulas/equations remain typed domain data and must not be flattened into image assets merely to simplify editing.
- E7 owns exam/question identity, grouping, marks, numbering, order and page-flow semantics. E5 supplies typed question content and its measurements.
- Document Core alone accepts or rejects canonical document state. Command & History coordinates logical changes and undo/redo. Persistence stores only Core-accepted state.
- PDF & Print owns final output generation and page mapping. E5 supplies semantic content/rendering data independent of editor viewport and overlays.
- Flutter/Dart remains the application host and lifecycle owner. Any specialist WebView is optional, isolated and replaceable.

#### 2. Component-to-component contracts

| Producer | Consumer | Contract |
|---|---|---|
| C1 | C2 | Send formula authoring/edit requests with insertion context; receive typed formula result, diagnostics and source-preserving edit proposal. |
| C1 | C3 | Send equation authoring/edit requests; receive typed reaction structure, balance status and optional coefficient-only balancing proposal. |
| C1 | C4 | Submit current supported chemical objects and curriculum context for validation; receive findings, provenance and optional non-mutating correction suggestions. |
| C2 | C3 | C3 participants reference C2 formula models; C3 must not duplicate formula parsing or reinterpret subscripts, superscripts, groups or charges. |
| C2/C3 | C4 | Supply typed structures, parse/readiness states and domain diagnostics; C4 must distinguish unsupported/invalid structure from confirmed scientific error. |
| C4 | C1 | Return stable findings and separate scientific status/severity; expose teacher actions and corrections as proposals, never direct mutations. |
| C1–C4 | Shared document path | Emit typed change intents and validation metadata; no component writes directly to canonical document state or Persistence. |

All component messages must carry sufficient stable identity, model/schema version, source/provenance and correlation information to associate responses with the correct question/object and reject stale asynchronous results. Exact transport/API technology remains open.

#### 3. Cross-engine and shared-service ownership matrix

| Integration party | E5 consumes | E5 provides | Required boundary |
|---|---|---|---|
| Flutter/Dart host | Lifecycle, navigation, permissions, app configuration and local services | Bounded E5 capability entry points and specialist-surface requests | Flutter remains host; E5 cannot own application lifecycle or global UI. |
| E1 — Page & Canvas | Page-hosting and interaction contracts; placement/measurement request context | Chemical object bounds, dimensions, semantic hit/selection intents and transient preview information | E1 owns page-space, viewport, camera, generic gestures and placement. |
| E2 — Text | Text insertion anchors, paragraph/run context, shaping and measured text layout | Typed inline chemical object boundaries, semantic order and renderable projections | E2 owns text source, caret, selection, shaping, bidi, typography and wrapping. Chemical internals must not be reordered by surrounding RTL/LTR layout. |
| E3 — Mathematics & Matrix | Explicitly contracted numeric/vector/matrix operations where required | Chemical quantities/constraints and domain-specific inputs/results where in release scope | E3 owns general math; no duplicate general algebra/CAS is introduced into E5. |
| E6 — Assets | AssetId resolution and missing/corrupt-reference outcomes only when an external asset is used | Asset references/usage metadata for optional chemistry-related media | E6 owns payload lifecycle; structured formula/equation source is not an asset. |
| E7 — Exam & Question | Question identity, content-slot relationship, marks/order and page-flow context | Typed chemical question content, stable object identity and content measurements | E7 retains exam/question semantics and pagination; E5 does not number or reorder questions. |
| Document Core | Canonical document identity/revision and typed-content admission contract | Proposed typed changes, chemical validation findings and content metadata | Core alone validates and accepts/rejects canonical document state. |
| Command & History | Command submission, grouping, transaction and undo/redo contracts | Logical edit intents for insertion, replacement, balancing acceptance and correction acceptance | One teacher action should map to one coherent reversible operation where defined; previews/cancellations do not enter history. |
| Persistence | Accepted-state save/load and schema-version contracts | Versioned serializable chemical source and provenance | E5 never writes storage directly; Persistence does not reinterpret chemistry. |
| PDF & Print | Output object contract, page mapping, font/glyph and asset resolution contracts | Semantic formula/equation source or renderer-independent output representation and required dimensions | Output is independent of editor viewport, selection UI and WebView DOM. |
| Curriculum context/data | Selected curriculum track, edition, grade, school year, unit/lesson and applicability metadata | Requests for applicability/coverage and curriculum-linked validation provenance | Curriculum is versioned data/context, not separate Aden/Sana'a engine forks. |
| Shared feedback service | Submission API and local offline-queue contract | Optional diagnostic report, user-approved details and attachments | F5 remains shared application functionality, not E5-owned; feedback network access cannot gate core authoring. |

#### 4. Canonical end-to-end workflows

**A. Create and edit a chemistry question**
1. Flutter opens the normal question-authoring workflow.
2. E7 supplies question identity and the content slot; E2 supplies the editable text surface and insertion anchors.
3. The teacher writes the question in the primary editor owned by the shared text experience, with C1 coordinating chemistry-specific authoring.
4. At the insertion point, C1 invokes C2 for a formula or C3 for an equation. The component returns a typed object and diagnostics.
5. C1 presents the inline preview and submits the accepted insertion as a typed logical change through Command & History.
6. Document Core validates the proposed document state and alone accepts/rejects it.
7. Persistence stores the accepted state. E1/Page Flow and E7 receive the necessary dimensions/relationships for layout; PDF & Print later consumes the accepted semantic content.

**B. Validate and preserve teacher intent**
1. C1 requests validation of current supported objects from C4.
2. C4 checks C2/C3 structure/readiness, applies local versioned chemistry rules and consumes curriculum context where relevant.
3. C4 returns findings with stable rule identity/version, source target, scientific status, severity and evidence/limitations.
4. C1 presents the finding without changing the source or blocking ordinary authoring.
5. The teacher may continue, mark an error intentional for assessment, dismiss an advisory where permitted, or request a correction.
6. A selected correction is previewed as a diff and only becomes a change after explicit teacher acceptance through C1 and the shared command/Core path.
7. Teacher decisions remain auditable; revalidation may update current findings but must not erase prior decisions.

**C. Balance an equation**
1. C1 requests parsing/structure from C3; C3 delegates each participant formula to C2.
2. Balance checking is an independent non-mutating operation.
3. If requested and supported, automatic balancing returns a coefficient-only proposal. Formulas, groups, charges, participant identities, arrow and original source are protected.
4. C1 previews the proposal. Rejection leaves the equation unchanged; acceptance submits one logical change through Command & History and Document Core.
5. C4 may revalidate the accepted result, but balance success is not treated as proof of overall reaction correctness.

**D. Save, restore and output**
1. Only Core-accepted chemical source and associated version/provenance are persisted.
2. Restore reconstructs typed models using their recorded schema/reference versions without silent reinterpretation.
3. Rendering is regenerated from canonical source; a renderer/WebView failure must not destroy or replace that source.
4. PDF & Print receives semantic content, dimensions and output resources; it does not use editor pixels, camera state, selection overlays or transient previews as final output source.

#### 5. Transaction, identity, versioning and failure rules

- Every chemical object embedded in a question has a stable identity and explicit owning question/content relationship. Copying an object follows a documented identity-regeneration policy; moving/reordering must not orphan references.
- A compound user action involving an editor operation and accepted document mutation must have a defined transaction boundary. Failed Core acceptance leaves canonical state unchanged.
- Undo/redo applies through shared Command & History. It must restore the chemical source, object relationships and relevant teacher decisions consistently; E5 does not maintain a competing history stack.
- Stale C2/C3/C4 responses must be rejected or reconciled against the source/model revision that produced them; results must not overwrite newer teacher edits.
- Parser, validator, renderer, specialist surface or output failures must be explicit and recoverable. A failure in a derived projection must not invalidate or erase canonical source.
- Schema, parser, balancing algorithm and knowledge-pack versions are recorded sufficiently to reproduce or safely interpret saved content. Updates must not silently rewrite old questions.
- Curriculum exclusion/adaptation affects the selected exam's applicability/eligibility, not scientific truth and not the underlying shared chemistry reference facts.
- Offline operation covers core authoring, supported formula/equation processing, local validation, preview, accepted save/restore and output workflows. Optional updates/feedback may use connectivity but cannot become runtime dependencies.

#### 6. Integration acceptance suite — owner-approved E5-I01…I20

| Test | Owner-approved expected outcome |
|---|---|
| E5-I01 | Create a question through Flutter/E7/E2 and insert an inline C2 formula through C1; verify one editable text flow and typed formula source. |
| E5-I02 | Insert and edit a C3 equation inline; verify C2 owns participant formula semantics and no duplicate parser exists. |
| E5-I03 | Embed multiple formulas/equations in mixed Arabic/Latin text; verify E2 shaping/bidi and internal chemical order remain correct. |
| E5-I04 | Change text width and page placement; verify E2/E1 consume chemical dimensions without E5 taking ownership of page coordinates or text metrics. |
| E5-I05 | Select/move/copy a chemical object within a question; verify E1 routes interaction and E7 retains question identity/order. |
| E5-I06 | Validate a formula and equation through C4; verify source, stable findings, rule provenance and independent status/severity. |
| E5-I07 | Mark an incorrect object intentional for assessment; verify the scientific finding remains while teacher intent is separately recorded. |
| E5-I08 | Continue despite a warning; verify this decision is distinct from intentional-for-assessment and does not mutate chemistry. |
| E5-I09 | Preview/reject/accept a C4 correction; verify rejection is non-mutating and acceptance is one Core-approved reversible change. |
| E5-I10 | Balance a supported equation; verify coefficient-only change, preview/rejection and shared undo/redo behavior. |
| E5-I11 | Force Core rejection of a proposed chemical edit; verify canonical state and Persistence remain unchanged. |
| E5-I12 | Undo/redo compound insert/edit/correction operations; verify source, object identity, anchors and teacher decisions are restored consistently. |
| E5-I13 | Save/restore a question containing text, formulas, equations and validation provenance; verify schema/version compatibility and round-trip fidelity. |
| E5-I14 | Export representative formula/equation questions to PDF/print; verify semantic content, glyphs, dimensions and layout without editor overlays. |
| E5-I15 | Exercise missing/corrupt external asset references where used; verify E6 reports lifecycle state and chemical source remains intact. |
| E5-I16 | Use contracted E3 numeric services in a supported chemistry workflow; verify no duplicate general mathematics implementation or ownership. |
| E5-I17 | Change curriculum track/grade/edition/year; verify applicability changes without changing scientific truth or forking E5 implementations. |
| E5-I18 | Run create/edit/parse/balance/validate/preview/save/restore with network disabled; verify core workflow remains operational. |
| E5-I19 | Update schema/parser/knowledge-pack/renderer versions; verify prior authored source and teacher decisions are not silently reinterpreted or lost. |
| E5-I20 | Force specialist-surface, renderer or output failure during pending/accepted edits; verify canonical recovery, explicit diagnostics and transaction consistency. |

**Acceptance rule:** The E5-I01…I20 suite is owner-approved as a specification-level acceptance suite. Before implementation verification, each test must be expanded into executable fixtures with expected document snapshots, source/model versions, command/history records, curriculum context and semantic/visual output expectations as applicable. Approval does not establish executable test authorship, implementation, execution, passing integration, CI success or Android/PDF/print verification.

#### 7. Integration decisions still open

- Exact typed payload/API schemas and serialization format for C1–C4 and peer-engine hand-offs.
- Stable object ID and copy/paste relationship policy coordinated with E7 and Document Core.
- Exact transaction grouping and stale-response/cancellation protocol for asynchronous specialist operations.
- E2 inline-object baseline/measurement and E1 placement contracts, including shared units and tolerances.
- PDF & Print semantic formula/equation representation, font coverage and visual-reference corpus.
- Exact curriculum edition/year mapping and authoritative textbook fixture inventory.
- Offline update package format, compatibility policy and knowledge-pack rollback strategy.
- Performance budgets and reference Android devices, to be set from measured baselines.
- Technology selection, package/license evaluation and optional WebView decision remain separate evidence-based gates; none is approved by this integration proposal.

### H. Shared feedback service

F5 is not owned by E5. Feedback/reporting is a shared Exam Editor Pro application service available from application settings, covering problem reports, development requests and general feedback, with optional image attachment and offline queueing.

### H. Release-one scope and dependency reconciliation — owner-approved — 2026-11-29

**Status:** Owner-approved on 2026-11-29. This section records the controlling interpretation of the F1–F4 release-one scope and dependency classification within C1–C4. Approval is specification-level only; it does not authorize implementation, technology selection or claim runtime/test evidence.

#### 1. Release-one scope reconciliation

The following is the proposed controlling interpretation of the approved F1–F4 scope and C1–C4 architecture:

| Area | Release-one commitment | Boundary / fallback |
|---|---|---|
| F1 — Chemistry question authoring | Teachers can write and edit chemistry questions for the in-scope Yemeni curriculum (Grades 1–9) in the normal question editor. | Textual authoring must remain available for every question type, including content for which no specialized tool exists. |
| F2 — Formulas and symbols | C2 supports the common formula notation required by the in-scope textbooks: element symbols, subscripts, superscripts/charges, groups/brackets and common ions, with structure-preserving editing. | Unsupported notation remains authorable as text and is never silently normalized or discarded. |
| F3 — Equations and reactions | C3 supports the common curriculum equation/reaction patterns, including structure, independent balance checking and teacher-confirmed automatic balancing. | Redox handling is limited to forms evidenced in the in-scope curriculum. Unsupported or ambiguous equations remain textually editable; no speculative balancing. |
| F4 — Scientific validation | C4 validates supported formula/equation content using local, versioned, curriculum-aware knowledge and reports explainable findings while preserving teacher intent. | Coverage is deliberately limited to common, evidenced curriculum knowledge, not a general chemistry encyclopedia. Uncertain/unsupported coverage is not reported as a confirmed scientific error. |
| C1 — Chemical Editor | One primary question editor with inline typed chemical objects and an optional replaceable specialist editing surface. | No parallel canonical editor or independent document/history authority. |
| F5 — Feedback/reporting | Shared application feedback service, not an E5 component or E5 release gate. | Offline queueing may preserve submissions; sending and attachments may require connectivity. |
| Molecular structures, apparatus/experiment diagrams, advanced chemical calculations, full question bank, AI generation, secondary curriculum | Excluded as specialized release-one tools/capabilities. | This does not prevent teachers from writing ordinary textual questions about these subjects. Any future specialized capability requires a separately approved scope change. |

**Curriculum boundary:** Aden and Sana'a remain curriculum-track/context data, not separate chemistry engines. The knowledge pack and applicability mapping must be based on the actual selected track, edition, grade and school year. The scope is Grades 1–9 only; no assumption is made that every grade contains every chemistry topic. Scientific truth remains independent of whether a topic is currently taught or assessed in a selected track/year.

#### 2. Release-one dependency and ownership matrix

| Dependency / party | Classification for E5 release one | Required contract or deliverable | Gate |
|---|---|---|---|
| C1–C4 internal composition | Mandatory E5 dependency | C1 orchestrates authoring; C2 owns formula models; C3 references C2 formula models and owns reaction/balance models; C4 consumes C2/C3 structures and curriculum context. | Component contracts and source/version identity must be stable before integrated implementation. |
| Flutter/Dart host | Mandatory host foundation | Lifecycle, navigation, permissions, local services and bounded E5 entry points. | Required for all runtime integration; E5 does not own host lifecycle. |
| E2 — Text | Mandatory | Text insertion anchors, inline-object representation, Arabic/Latin shaping, bidi, selection and text measurement. | Contract required before production inline editing and mixed-text acceptance. |
| E7 — Exam & Question | Mandatory | Stable question identity, content-slot relationship and question/order/marks/page-flow context. | Contract required before embedding chemical objects in real exam questions. |
| Document Core | Mandatory, critical mutation gate | Typed-content admission, document revision and sole canonical accept/reject decision. | Must exist before any production mutation path. |
| Command & History | Mandatory, critical mutation gate | Reversible typed commands, transaction grouping, undo/redo and cancellation semantics. | Must be integrated with Core before production mutations are accepted. |
| Persistence | Mandatory | Versioned serialization and save/restore of Core-accepted typed chemical source and provenance. | Required before release-ready authoring; E5 must not write storage directly. |
| PDF & Print | Mandatory release-output dependency | Semantic chemical output contract, page mapping, font/glyph coverage and representative output fixtures. | Required before release output acceptance; editor screenshots/DOM are not the output source of truth. |
| Curriculum context and local knowledge data | Mandatory for F4 | Track, edition, grade, school year and applicability context; versioned local chemistry rules/reference data with provenance. | Required before claiming curriculum-aware validation coverage. Core authoring must not require network access. |
| E1 — Page & Canvas | Required for final visual/layout integration; not a chemistry-semantic dependency | Placement/measurement contract, object bounds and semantic interaction routing. | Can progress in parallel with E5 model work; required before final page-placement and interaction acceptance. |
| E3 — Mathematics & Matrix | Conditional, not a release-one blocker under the approved scope | Contracted general numeric services only if a specifically approved in-scope workflow needs them. | Advanced quantitative chemistry is out of release one; do not introduce a duplicate math/CAS layer in E5. |
| E6 — Assets | Conditional, not a dependency for native formulas/equations | AssetId/reference lifecycle only for optional external images/media actually embedded. | Required only when such external assets are used; typed chemical source must remain independent of asset payloads. |
| Shared feedback service | Optional to core E5 operation; F5 is reassigned | Feedback submission, optional attachments and local offline queue. | Must not block authoring, validation, save/restore or output. |
| WebView or chemistry libraries/renderers | Not an approved dependency | Evidence-based, bounded technology evaluation with license and replaceability review. | No adoption or dependency may be inferred from this functional specification. |

#### 3. Dependency sequencing and parallel work

1. **Can proceed independently now:** C1–C4 domain model and contract refinement, curriculum/textbook inventory, local knowledge-pack design, renderer-neutral fixtures, and bounded technology evaluation. Assumptions must remain explicit where peer-engine contracts are not frozen.
2. **Before production editing:** settle E2 inline-text and E7 question-content contracts, plus the Document Core admission and Command & History transaction contracts.
3. **Before release-ready persistence:** prove typed-source serialization and round-trip compatibility through Persistence, without silent reinterpretation.
4. **Before release output sign-off:** settle PDF & Print semantic output/font contracts and run representative formula/equation fixtures. E1 placement and E2 text measurement must be included in layout fixtures.
5. **Before claiming F4 coverage:** map the actual in-scope curriculum editions and local knowledge rules; unsupported coverage must remain explicit.
6. **Conditional integrations:** E3 and E6 are introduced only when a release-one use case actually requires them; neither is a prerequisite for the core F1–F4 workflow as currently approved.

#### 4. Legacy material requiring reconciliation before E5 audit closure

The material in §§8.1–8.9 and §§8.10–8.13 predates the current C1–C4 redesign in important respects. It must be preserved as historical audit material, not silently deleted, but must not be treated as the controlling release-one specification where it conflicts with §8.0 and the approved C1–C4/integration specifications.

Required reconciliation:
- Replace the legacy six-domain C1–C6 ownership references with the current C1–C4 model; map only genuinely retained requirements and mark molecular structures, diagrams/apparatus and advanced quantitative domains as deferred specialized capabilities.
- Reconcile legacy L1/L2/L3 criteria and test mappings that assume C1–C6. Retain prior L1 Foundation & Architecture approval only to the extent its criteria can be mapped cleanly to C1–C4 and the current shared-service boundaries; do not carry forward obsolete domain coverage by inertia.
- Mark legacy statements that E5's functional audit is already closed (§§8.8–8.9, §8.13) as HISTORICAL — SUPERSEDED — NOT CURRENTLY APPROVED where they imply closure under the obsolete design. The current redesigned release-one scope and dependency matrix are approved in §8.0; the replacement L1/L2/L3 boundaries are approved in §8.0-K. Remaining work is traceability reconciliation and evidence-state verification, not renewed approval of those decisions.
- Keep all prior owner approvals and historical test-source details traceable, but distinguish superseded scope from still-valid cross-cutting requirements.
- Keep implementation, executable test authoring/execution, CI, Android/device, PDF and print evidence states separate from specification approval.

#### 5. Owner-approved review outcome — 2026-11-29

**Decision:** The owner approved the release-one scope interpretation and dependency classification in this section. It is now the controlling release-one scope/dependency baseline for the redesigned E5 C1–C4 architecture.

**Approved scope:** F1–F4 are the release-one functional capabilities within C1–C4. F5 remains a shared application feedback service outside E5 ownership and is not a core E5 release gate. Specialized molecular-structure, apparatus/experiment-diagram and advanced chemical-quantitative tools remain outside release one; ordinary textual questions about those subjects remain supported.

**Approved dependency classification:** C1–C4 composition, Flutter/Dart host, E2, E7, Document Core, Command & History, Persistence, PDF & Print, and curriculum context/local knowledge data are mandatory within their stated gates. E1 is required for final visual/layout integration but is not a chemistry-semantic blocker and may progress in parallel. E3 and E6 are conditional integrations, not release-one blockers under the approved scope. The shared feedback service is optional to core E5 operation. WebView and chemistry libraries/renderers are not approved dependencies.

**Approved reconciliation rule:** Preserve legacy C1–C6 and L1/L2/L3 material historically; do not delete it or treat it as controlling where it conflicts with the redesigned C1–C4 scope. Retain only requirements that map cleanly to the new architecture and shared-service boundaries. No implementation, test execution, CI, Android/device, PDF or print evidence is implied.

**Next decision:** Propose replacement L1/L2/L3 boundaries against this approved baseline for explicit owner review. No maturity-level boundary is approved by this decision.

---

### K. Replacement E5 L1/L2/L3 boundaries — owner-approved — 2026-11-29

**Status:** Owner-approved on 2026-11-29 against the approved release-one scope/dependency baseline. This is an approval of functional maturity boundaries and exit criteria at specification level only. It does not claim implementation, executable test authoring/execution, CI success, Android/device verification or PDF/print verification. The legacy sections remain preserved as historical evidence and are non-controlling where they conflict with this approved C1–C4 classification.

#### K.1 Governing classification

- **L1 — Integrated foundation:** the smallest technically complete, safe and recoverable C1–C4 workflow. It proves canonical typed source, core authoring, deterministic domain operations, clear diagnostics, shared-service mutation control and save/restore/output contracts. L1 is not a reduced or disposable prototype.
- **L2 — Complete release-one capability:** all approved F1–F4 functionality across the supported Grades 1–9 curriculum scope, including complete teacher-facing workflows, curriculum-aware validation and release-quality integration. No current-release curriculum function may be deferred to L3.
- **L3 — Production maturity and separately approved extensions:** hardening beyond the L2 functional baseline, measured scale/reliability/compatibility, richer recovery and forward-compatibility. Specialized operational structures, apparatus/experiment diagrams and advanced quantitative chemistry remain separate L3-A candidates requiring explicit scope approval; their inclusion is not implied by this maturity classification.

The levels describe increasing completeness, not a mandated implementation sequence. Work may be parallelized where contracts permit, but the L1 safety and integration gates must precede production mutation and L2 release acceptance.

#### K.2 L1 — Integrated foundation

| Domain | Minimum capability | Exit evidence |
|---|---|---|
| Canonical chemical source | Versioned typed models for supported formulas and equations/reactions; preserve element identity, grouping, subscripts, superscripts, ionic charges and source distinctions | Model invariants, serialization schema and round-trip fixtures |
| C1 authoring orchestration | One coherent teacher-facing editor path, inline typed-object insertion/editing and bounded specialist-surface integration where used | Create/edit/replace/cancel flows preserve source and stable identity |
| C2 formula domain | Parse and edit supported formula notation, including positive/negative and multi-magnitude charges; distinguish atom-count subscripts from charge superscripts | Formula corpus with valid/invalid/unsupported cases and source-preservation assertions |
| C3 equation/reaction domain | Typed reactants/products, coefficients, arrows and supported conditions; separate parse, check and balance operations; balancing proposes coefficient changes only | Reaction corpus, conservation checks and coefficient-only proposal tests |
| C4 validation foundation | Local deterministic validation for the explicitly supported common knowledge subset; distinguish confirmed error, warning, unsupported and ambiguous cases | Explainable findings, rule provenance, stable status/severity and no false certainty |
| Shared mutation lifecycle | Typed change intents flow through Document Core; Command & History owns reversible operations; previews/cancellations do not mutate canonical state | Accept/reject, one-action undo/redo, cancellation and stale-revision tests |
| Persistence and recovery | Versioned save/restore of Core-accepted source and required provenance | Round-trip and interrupted-operation recovery tests |
| Host and text/question integration | Flutter/Dart host; minimum E2 inline-object/text contract and E7 question-content identity contract | RTL/LTR insertion fixtures and question/object identity tests |
| Output baseline | Renderer-independent semantic output contract for PDF & Print | Representative formula/equation semantic and visual fixtures; no reliance on editor DOM or viewport |
| Offline baseline | Core authoring and in-scope deterministic validation operate from installed local data without network dependency | Airplane-mode workflow tests and explicit missing-knowledge behavior |

**L1 exit gate:** Every row above has an agreed contract and executable acceptance fixture; supported authoring paths preserve canonical typed source; no component bypasses Document Core, Command & History or Persistence; save/restore is lossless for the supported subset; unsupported/ambiguous cases remain editable and are never presented as confirmed scientific errors. Test specification alone is not evidence of implementation or a passing run.

#### K.3 L2 — Complete release-one capability

L2 includes all L1 guarantees and completes the approved F1–F4 scope:

1. **F1 — Chemistry question authoring (C1):** complete teacher-facing creation and editing of chemistry questions within real E7 question records, using the primary Arabic question editor and preserving question identity, text semantics, numbering, marks and page-flow ownership outside E5. Ordinary textual authoring remains available for every in-scope question type.
2. **F2 — Formula and symbol authoring (C2):** complete release-one formula editing and embedding for the target curriculum, including supported element symbols, groups/brackets, subscripts, superscripts, ionic charges, states and other explicitly evidenced notation. The hybrid editor remains one canonical authoring workflow.
3. **F3 — Equation and reaction authoring (C3):** complete supported reaction editing, validation hand-off and teacher-controlled balancing for the target curriculum. Parsing, scientific checking and balancing remain distinct operations; automatic balancing is a proposal and never silently overwrites teacher intent. Redox is included only to the extent evidenced in the approved curriculum scope and fixtures.
4. **F4 — Scientific validation (C4):** complete local, versioned and curriculum-aware validation of the approved common-content rule inventory, with explainable findings, provenance, separate scientific status/severity, non-destructive correction suggestions and explicit teacher override/intent handling.
5. **Cross-cutting curriculum coverage:** the complete set of in-scope formula/reaction/question workflows and interactions needed by the selected Aden/Sana'a track, edition, grade and school year. Track differences are data/context, not engine forks. The Grades 1–9 curriculum coverage matrix is applied across F1–F4, not treated as a substitute or new identifier for any approved function. Unsupported specialized topics remain textually authorable.
6. **Integrated authoring and lifecycle:** C1–C4 work within E7 questions and E2 mixed Arabic/Latin text; create/edit/replace/select/copy/paste where supported/delete/undo/redo/save/restore/reopen/output apply to each in-scope chemical object, without taking ownership of question, text, numbering, marks or page-flow semantics.
7. **Release integration:** mandatory E1/E2/E7, Document Core, Command & History, Persistence, PDF & Print and curriculum-data contracts meet their stated gates. E1 placement/layout is required for final visual acceptance; E3/E6 remain conditional unless an explicitly approved use case requires them.
8. **Offline and curriculum coverage:** the approved Grades 1–9 content matrix is checked against named textbook editions and track/year applicability; core authoring and the supported validation knowledge pack remain locally available.
9. **Quality and evidence:** all applicable approved L2 tests are authored and pass in CI; Android/device, PDF and print verification are recorded separately with fixtures and evidence. Non-applicable tests require explicit rationale; critical/high-severity educational correctness defects block exit.

**L2 exit gate:** No approved F1–F4 release-one capability is deferred; every in-scope curriculum workflow is traceable to criteria and tests; teacher intent and canonical source are preserved; all mandatory integrations are accepted; all applicable tests have evidence; and no critical/high-severity defect blocks correct educational use.

#### K.4 L3 — Production maturity and separately governed extensions

L3 hardens the complete L2 capability rather than moving current-release requirements out of L2.

| Area | L3-P production maturity | Evidence expectation |
|---|---|---|
| Performance and scale | Large exams, dense mixed content, long reactions and large local knowledge packs | Benchmarks on named representative Android devices and documented budgets |
| Reliability and recovery | Fault injection, interrupted edits, corrupted/stale references and safe recovery | Repeatable recovery tests with canonical-state integrity |
| Compatibility and migration | Broader legacy-document corpus, schema evolution and forward/backward compatibility policy | Versioned migration matrix; no silent reinterpretation |
| Validation maturity | Rule conflict governance, reference-data provenance/versioning and safe knowledge-pack updates | Reproducible rule-pack fixtures and rollback/compatibility evidence |
| Rendering and output fidelity | Wider font/device/PDF/printer coverage and difficult mixed RTL/LTR notation | Semantic plus visual regression corpus across supported outputs |
| Accessibility and usability | Keyboard, touch, assistive technology and localization hardening | Documented accessibility/usability test results |
| Observability and supportability | Actionable diagnostics, bounded telemetry/privacy policy and recoverable failure reporting | Reviewed diagnostic taxonomy and privacy-safe operational evidence |
| Maintainability and extensibility | Stable versioned contracts and replaceable specialist renderer boundaries | Contract compatibility tests and architecture review |

**L3-A extension candidates (not approved by this proposal):** operational molecular-structure drawing, apparatus/experiment-diagram editors, advanced chemical quantitative/calculation tools, simulation and specialist analysis. Each requires a separate scope decision, dependency review and acceptance specification; no such capability is a release-one or automatic L3 commitment.

**L3 exit gate:** L2 remains fully passing while the production-maturity targets are met against approved device, scale, compatibility and output policies. Extension candidates are assessed and approved independently.

#### K.5 Dependency mapping to the approved release-one baseline

- **L1 critical path:** Flutter/Dart host; C1–C4 internal contracts; E2 and E7 minimum embedding contracts; Document Core and Command & History mutation gates; Persistence round-trip; local curriculum context; PDF & Print semantic output contract.
- **L2 completion gates:** full E2/E7 integration, mandatory shared services, E1 final placement/layout integration, curriculum/textbook coverage and separate Android/PDF/print evidence.
- **Conditional:** E3 only for a specifically approved general-math service need; E6 only when optional external media/assets are actually used.
- **Non-gating:** shared feedback/F5 and network submission. WebView, chemistry libraries and renderers remain unselected until a bounded evidence-based technology decision.
- **No ownership transfer:** E1 owns page/canvas; E2 text and shaping; E3 general mathematics; E6 external asset lifecycle; E7 question/exam semantics; Document Core canonical acceptance; Command & History change lifecycle; Persistence storage; PDF & Print output.

#### K.6 Owner decision — approved 2026-11-29

The owner explicitly approved: (1) the L1/L2/L3 definitions and exit gates in this section; (2) placement of every approved F1–F4 release-one capability in L2, with L1 limited to the minimum integrated, safe and recoverable foundation; and (3) treatment of specialized tools as separately governed L3-A candidates, not automatic commitments. L2 therefore cannot defer any current-release chemistry function to L3. This decision supersedes the historical E5 level classification wherever it conflicts with the redesigned C1–C4 architecture. Historical material is retained for traceability, not as controlling scope.

**Approval boundary:** This is specification-level approval. Implementation and all execution/CI/device/PDF/print evidence remain separately unverified.

---

### I. Maturity-level decision — superseded by owner approval

The earlier instruction to defer E5 L1/L2/L3 classification was satisfied by completion of the redesigned C1–C4 functional scope, release-one dependency reconciliation, and the replacement-level review in §8.0-K. The owner approved the replacement L1/L2/L3 boundaries on 2026-11-29. Accordingly:
- §8.0-K is the controlling E5 maturity classification.
- The historical E5 L1/L2/L3 material below remains preserved for audit traceability only and must not override §8.0-K.
- No implementation, test execution, CI, Android/device, PDF or print success is implied by the specification approval.
- The three levels classify functional maturity and exit evidence; they do not independently dictate the detailed implementation sequence.

### J. Evidence-state discipline

The owner-approved decisions in §8.0-A…J and the detailed C3 specification and C3-T01…T20 suite under §8.0-G are approved at specification level only. This approval does not establish that code exists, a feature is implemented, tests have been authored in the repository, CI has executed, or any device/PDF/print test has passed. Record approved, implemented and verified states independently, with evidence references.

---

> **HISTORICAL — SUPERSEDED — NOT CURRENTLY APPROVED (where conflicting with §8.0).** The legacy audit block in §§8.1–8.9 is retained for traceability only. Its former C1–C6 architecture, maturity allocations, dependency assumptions, test classifications and closure snapshots are not current requirements or acceptance gates where they conflict with the owner-approved redesign in §8.0 and the reconciliations in §8.14.5–§8.14.9. Apply the item-by-item crosswalk and dispositions in those controlling sections; do not use this historical block to reopen approved decisions.

## 8.1 Historical purpose and owned responsibilities — superseded by §8.0

E5 owns the chemical meaning, structured representation, editing rules, validation and domain-specific presentation of chemistry content embedded in exams. Its six functional domains are:

- **C1 — Chemical Formula Engine:** element symbols, formula structure, subscripts/superscripts, charges, brackets/groups, isotopes, states and hydrate notation.
- **C2 — Chemical Equation & Reaction Engine:** reactants/products, coefficients, arrows, conditions, reaction structure, balancing and conservation checks.
- **C3 — Molecular Structure Engine:** atoms, bonds, connectivity, valence, functional groups, rings, branches and 2D molecular structures.
- **C4 — Chemical Diagrams & Apparatus Engine:** educational diagrams, laboratory apparatus, connected components, labels, layers and diagram-specific editing.
- **C5 — Chemical Quantitative Engine:** chemical quantities, units, molar mass, moles, concentration, composition, stoichiometry, limiting reagent, yield and significant figures within the target curriculum.
- **C6 — Chemical Authoring & Integration:** embedding and editing chemical objects within questions, mixed text, selection, preview, layout hand-off, save/restore and output integration.

E5 owns chemical semantics and chemical-domain validation. It does not own:

- General text, Arabic shaping, Unicode bidirectional behavior or general RTL/LTR text editing (E2).
- General mathematics, symbolic algebra, matrix operations or generic numerical expression services (E3).
- Page coordinates, viewport/camera, generic hit-testing or canvas gesture ownership (E1).
- Asset identity, payload lifecycle, managed media storage or asset backup (E6).
- Exam/question identity, marks, numbering, question order or page-flow semantics (E7).
- Canonical document identity/revision or final document-wide acceptance (Document Core).
- Command ordering/history coordination (Command & History), durable storage (Persistence), or PDF generation/print orchestration (PDF & Print).

E5 may expose typed chemical content, dimensions, validation results and renderable representations to these owners through explicit contracts. It must not create competing authorities or write directly to Persistence.

## 8.2 Governing E5 architecture and invariants

1. **Structured source is canonical.** Chemical content must remain a typed, semantically meaningful model. SVG, HTML, Canvas output, WebView DOM or bitmap output may be derived presentation, never the sole source of truth.
2. **Current C1–C4 models over shared foundations.** The current redesign assigns authoring orchestration to C1, formula semantics to C2, equation/reaction semantics to C3 and scientific validation to C4. These components may share identity, metadata, versioning and lifecycle primitives without merging their canonical models. Specialized molecular-structure, apparatus/diagram and advanced quantitative models are not current release-one components; they remain separately governed L3-A candidates.
3. **Source/presentation separation.** Editing, validation, serialization and recovery operate on structured chemical source. Renderers are replaceable projections of that source.
4. **Teacher-authored intent is preserved.** An intentionally unbalanced or chemically incorrect equation may be authored as an exam prompt. Validation reports the condition; it must not silently rewrite or reject teacher intent.
5. **Stable identity and relationships.** Current formula groups, reaction participants, embedded formula/equation objects and question anchors require stable identities/references where needed. Copy, move, delete, undo and redo must preserve or deliberately regenerate identities according to documented rules. Atom/bond graphs and apparatus-component relationships apply only if their separate L3-A extensions are approved.
6. **Offline-first operation.** Core authoring, validation and rendering must work without a network connection after installation. Required reference data must be available locally and versioned.
7. **Non-destructive compatibility.** Legacy content and prior model versions must not be silently reinterpreted, rescaled or destructively migrated.
8. **Document Core authority.** E5 proposes typed changes and reports domain validation. Document Core alone makes the final document-state acceptance decision.
9. **No premature technology lock-in.** A chemical library, renderer, CAS, WebView or native implementation is not selected by this audit. Technology and licensing decisions belong to the bounded technology-evaluation gate.
10. **Flutter remains the application foundation.** WebView is optional and may only be a bounded specialist editing/presentation surface if a later evidence-based evaluation justifies it. It must not own canonical chemical data, persistence, application lifecycle, permissions or document acceptance.
11. **No duplicate mathematics engine.** E5 owns chemical meaning and stoichiometric logic; E3 owns general mathematical operations. Their boundary is contractual.
12. **Curriculum-aware, not curriculum-forked.** The model supports the unified Yemeni multi-track curriculum through metadata for curriculum, edition and year. Track exclusions affect availability within an exam scope; they do not delete shared reference content or require duplicated engine implementations.

## 8.3 Historical Level 1 — Foundation & Architecture (superseded by §8.0-K.2)

**Status:** This section preserves the former six-domain L1 baseline and its original test-source context. It is historical/non-controlling wherever it conflicts with the owner-approved current C1–C4 L1 definition and exit gate in §8.0-K.2. Its execution and test evidence remain unverified.  
**Purpose:** Establish the minimum semantic models, contracts, validation boundaries, serialization and integration foundations required before full functional implementation.

### L1 completion criteria

| Criterion | Required completion evidence |
|---|---|
| E5-L1-C01 — C1–C6 typed models | Reviewed schemas for formulas, reactions, molecular structures, diagrams/apparatus, quantitative problems and embedded authoring objects; each model has explicit required/optional fields and invariants |
| E5-L1-C02 — Canonical source separation | Model-to-render separation demonstrated; no domain depends on a screenshot, flattened SVG or WebView DOM as canonical content |
| E5-L1-C03 — Chemical parsing and validation boundaries | Parsing, structural validation, chemical validation, warnings and teacher-authored invalid examples are distinct and documented |
| E5-L1-C04 — Mixed text and direction contract | Chemical inline objects coexist with E2-owned Arabic/Latin text, bidi runs and mathematical content without E5 taking over text shaping |
| E5-L1-C05 — Serialization and recovery | Versioned serialization, stable IDs/references, round-trip rules, recovery and non-destructive migration contract defined |
| E5-L1-C06 — Cross-system contracts | Typed hand-offs defined for E1, E2, E3, E6, E7, Document Core, Command & History, Persistence and PDF & Print |
| E5-L1-C07 — Presentation technology boundary | Flutter is the host foundation; any WebView is optional, isolated, replaceable and unable to become canonical state or bypass Core |
| E5-L1-C08 — Offline and curriculum extensibility | Required local reference-data strategy, versioning and curriculum/edition/year metadata defined without network dependency or engine forks |

### L1 acceptance-test specification

The L1 acceptance suite has two clearly separated layers:

- **Original owner-supplied baseline: E5-L1-T01…E5-L1-T33.** The owner supplied the complete 33-test text in the audit conversation on 2026-11-29. The cases below preserve the original numbering and intent. This is recovered source content; the original external worksheet file/path has not been linked, so the register must not claim that a separate source file was located.
- **Subsequent cross-cutting additions: E5-L1-T34…E5-L1-T39.** These six tests were added during engineering elaboration. They are not part of the original 33 and must remain separately identified.

#### Original baseline — E5-L1-T01…T33

| Test | Original verification | Coverage group |
|---|---|---|
| E5-L1-T01 | Build a chemical-formula model; represent elements, groups, brackets, charges and subscripts/superscripts structurally. | Data models — C1 |
| E5-L1-T02 | Build a chemical-equation model; separate reactants, products, coefficients and arrows. | Data models — C2 |
| E5-L1-T03 | Build a molecular model; represent atoms and bonds with explicit identities and relationships. | Data models — C3 |
| E5-L1-T04 | Build an educational-diagram model; represent components and relationships without relying on a flattened image. | Data models — C4 |
| E5-L1-T05 | Build a quantitative-problem model; represent value, unit and chemical meaning independently. | Data models — C5 |
| E5-L1-T06 | Build an editing-session model; separate transient editor state from persisted content. | Data models — C6 |
| E5-L1-T07 | Parse a formula containing subscripts and superscripts; extract the correct structure. | Parsing and composition — C1 |
| E5-L1-T08 | Parse a polyatomic ion; preserve group boundaries and charge. | Parsing and composition — C1 |
| E5-L1-T09 | Build an equation with an arrow and conditions; preserve component order and relationships. | Parsing and composition — C2 |
| E5-L1-T10 | Parse a molecular structure; preserve atom and bond identities. | Parsing and composition — C3 |
| E5-L1-T11 | Enter invalid content; return a specific error without crashing. | Parsing and composition — cross-domain |
| E5-L1-T12 | Test unit relationships; reject incompatible constructions under the approved rules. | Parsing and composition — C5 |
| E5-L1-T13 | Serialize a chemical model; produce structured data that can be restored. | Persistence and recovery — C1–C6 |
| E5-L1-T14 | Restore a model; recover its structure without semantic loss. | Persistence and recovery — C1–C6 |
| E5-L1-T15 | Change the model version; apply the defined compatibility and migration rules. | Persistence and recovery — C1–C6 |
| E5-L1-T16 | Supply unknown data; handle it under an explicit policy without corrupting the remaining content. | Persistence and recovery — C1–C6 |
| E5-L1-T17 | Save and restore a complex model; preserve relationships, identities and components. | Persistence and recovery — C1–C6 |
| E5-L1-T18 | Insert a formula into an Arabic paragraph; preserve the formula's internal order. | Presentation and direction — C1/C6 |
| E5-L1-T19 | Insert an equation into an RTL question; do not reverse equation components. | Presentation and direction — C2/C6 |
| E5-L1-T20 | Change the container width; produce expected measurement and wrapping without data loss. | Presentation and direction — C6 |
| E5-L1-T21 | Request content dimensions; return measurements independent of the presentation technology. | Presentation and direction — C6 |
| E5-L1-T22 | Change the experimental renderer; continue using the same canonical chemical source. | Presentation and direction — cross-domain |
| E5-L1-T23 | Integrate E5 with E1; provide position and dimensions without transferring data ownership. | Integration — E1 |
| E5-L1-T24 | Integrate E5 with E2; embed chemical content in text without corrupting surrounding text. | Integration — E2 |
| E5-L1-T25 | Integrate E5 with E3; delegate general mathematical operations without duplicating E3 responsibilities. | Integration — E3 |
| E5-L1-T26 | Integrate E5 with Document Core; save and restore canonical chemical source through the shared system. | Integration — Document Core |
| E5-L1-T27 | Integrate E5 with PDF & Print; provide an output contract without creating a parallel PDF engine. | Integration — PDF & Print |
| E5-L1-T28 | Integrate E5 with Flutter; operate within the host application without leaking responsibilities into unrelated functions. | Integration — Flutter |
| E5-L1-T29 | Disable the experimental presentation technology; retain the chemical model. | Isolation and reliability — renderer |
| E5-L1-T30 | Simulate presentation failure; keep the source recoverable. | Isolation and reliability — renderer |
| E5-L1-T31 | Test loss of internet access; do not make the architecture depend on an external runtime service. | Isolation and reliability — offline |
| E5-L1-T32 | Test WebView boundaries; it must not own document data or general application privileges. | Isolation and reliability — conditional WebView |
| E5-L1-T33 | Test engine independence; E5 must not require separate duplicated versions of E1, E2 or E3. | Isolation and reliability — cross-engine boundaries |

**Original-to-current reconciliation:** The supplied baseline retains the original T01–T33 sequence and six original groupings: models (T01–T06), parsing/composition (T07–T12), persistence/recovery (T13–T17), presentation/direction (T18–T22), integration (T23–T28), and isolation/reliability (T29–T33). The descriptions above are normalized for the register while preserving the supplied test intent. T34–T39 below remain separate additions; they do not replace or renumber any original case.

#### Subsequent additions — E5-L1-T34…T39



| Test | Required verification |
|---|---|
| E5-L1-T34 — C1–C6 model relationships | Cross-domain references and shared foundations remain consistent without flattening specialized models |
| E5-L1-T35 — WebView isolation | If WebView is evaluated, it cannot own canonical data, persistence, document acceptance or application-wide authority; if not selected, record the alternative renderer boundary |
| E5-L1-T36 — Flutter/WebView communication | If WebView is selected, messages are typed, validated, bounded and failure-safe; no arbitrary bridge can mutate canonical state |
| E5-L1-T37 — Presentation lifecycle | Renderer creation, disposal, recreation, backgrounding and failure do not destroy or corrupt chemical source |
| E5-L1-T38 — Curriculum multi-track model | Curriculum/edition/year tags and track exclusions work without duplicated engine models or destructive deletion |
| E5-L1-T39 — Offline independence | Core models, authoring contracts and required local reference data do not require a live network connection |

**L1 test status:** Specified in the audit; execution, CI status, manual verification and physical-device evidence must be recorded separately. WebView-specific cases are conditional on its eventual adoption; non-adoption must be recorded with the alternative presentation test evidence.

### L1 exit rule

L1 specification is complete when the eight criteria, models, contracts and applicable test procedures are reviewed and accepted. L1 execution closure is a separate later gate: foundational implementation must pass the applicable model, contract, round-trip, recovery and integration tests, with critical/high-severity foundation defects resolved. L1 does not require all L2 chemistry features to be implemented.

## 8.4 Historical Level 2 scope and test proposal (superseded by §8.0-K.3 and §8.14.5)

**Status:** This section preserves the former six-domain L2 scope, tests and acceptance language. It is historical/non-controlling wherever it conflicts with the owner-approved current F1–F4/C1–C4 L2 scope and the explicit test-family reclassification in §8.14.5. The legacy T-series is retained for traceability; it does not make every former C1–C6 domain a current release-one requirement. All approvals remain specification-level only; implementation and execution evidence remain separate.  
**Purpose:** Deliver the complete chemistry authoring capabilities required for the target educational scope, rather than a notation renderer alone.

### L2 functional scope and completion criteria

#### C1 — Chemical Formula Engine

- Create, select, edit, copy, paste, move and delete structured chemical formulas.
- Support element symbols, multi-digit subscripts and superscripts, ionic charges, nested brackets/groups, polyatomic groups, state symbols, isotopes and hydrate notation within the target curriculum.
- Preserve the distinction between coefficients, subscripts, charges, isotope notation and state symbols.
- Validate structural syntax and report unsupported/invalid constructions without destroying teacher-authored content.
- Embed formulas in Arabic/English text, equations and quantitative questions while retaining editable source.

**Completion:** every in-scope formula type has a structured representation, editing lifecycle, validation behavior, stable serialization and preview/output mapping.

#### C2 — Chemical Equation & Reaction Engine

- Represent reactants, products, coefficients, separators, reaction arrows, reversible/equilibrium arrows, conditions, catalysts, heat/pressure annotations and physical states.
- Support multi-participant and multi-step reactions, and ionic equations where required by the target curriculum.
- Balance and validate equations within the supported scope, including atom and charge conservation where applicable.
- Separate authoring from correctness enforcement: deliberately unbalanced or incorrect examples remain insertable as teacher-authored question content.
- Never confuse coefficients with formula subscripts or change substance identity during balancing.

**Completion:** reaction structure, editing, validation, balancing, teacher-intent preservation, serialization and integration all work for the approved curriculum cases.

#### C3 — Molecular Structure Engine

- Provide a genuine editable 2D structure model for atoms, bonds, bond orders, charges, valence, functional groups, rings and branches.
- Create, delete and reconnect atoms/bonds; move atoms; edit bond types and supported stereochemical notation.
- Validate connectivity and supported valence rules and report ambiguous/unsupported structures.
- Establish extensible model contracts that do not require a later schema rebuild for 3D extensions; operational advanced 3D is not an L2 requirement.

**Completion:** supported structures are semantically editable, validated, serializable and reproducibly rendered as 2D content.

#### C4 — Chemical Diagrams & Apparatus Engine

- Create and edit educational diagrams and laboratory apparatus from structured components.
- Support apparatus parts, connectors, tubes, vessels, heat sources, measuring devices, labels, arrows, layers, grouping, size, spacing, fills, strokes and backgrounds as applicable.
- Select, move, resize, connect, disconnect, reorder and delete components.
- Distinguish structured editable apparatus from an external reference image supplied by the teacher.

**Completion:** in-scope diagrams remain structured, editable, connected and serializable; external images use E6 asset references rather than becoming counterfeit native diagram data.

#### C5 — Chemical Quantitative Engine

- Represent quantities, values, units, conversions and chemical relationships.
- Support curriculum-required molar mass, moles, molarity, percentage composition, stoichiometry, limiting reagent, yield and gas relationships.
- Preserve dimensional correctness, significant figures, rounding policy, precision and calculation steps.
- Use E3 for general mathematical operations; E5 owns chemical quantities, molar mass, reaction ratios and stoichiometric meaning. Unit/dimension services are shared only through an explicit contract.
- Handle boundary values and undefined/ambiguous cases with explicit diagnostics.

**Completion:** approved chemical problem classes produce reference-verified results and preserve units, precision policy and meaningful solution steps.

#### C6 — Chemical Authoring & Integration

- Insert formulas, equations, structures, diagrams and quantitative objects into questions.
- Select, move, copy, paste, delete and reorder embedded chemical objects without taking ownership of question identity or ordering.
- Provide direct preview and correct mixed Arabic/Latin/chemical layout, measurement and wrapping through E1/E2 contracts.
- Follow the approved confirmation-to-edit interaction rule: clicking an object does not immediately enter edit mode; the teacher activates the edit affordance first.
- Save and restore through Document Core and export through PDF & Print.
- Preserve the canonical chemical source if preview, renderer or export fails.

**Completion:** all in-scope C1–C5 objects can be authored and used inside real questions with correct lifecycle, preview, persistence and output integration.

### L2 cross-cutting completion criteria

Every applicable domain must support the complete lifecycle: create, select, confirm edit, modify, delete, copy/paste, move, undo/redo, preview, save, restore and output. RTL/LTR, offline operation, curriculum tags, stable identity, diagnostics and error recovery are mandatory where applicable. A domain is not complete merely because it can draw a static representation.

### L2 acceptance-test specification

The detailed suite contains **E5-L2-T01…E5-L2-T70**:

| Test range | Coverage |
|---|---|
| T01–T08 | C1: formula construction, symbols, subscripts/superscripts, charges, groups, special notation, validation and embedding |
| T09–T16 | C2: reaction structure, coefficients, arrows/conditions, multi-participant reactions, balancing, conservation and intentional incorrect examples |
| T17–T24 | C3: atoms/bonds, bond order, valence, connectivity, functional groups/rings/branches, editing and 2D rendering |
| T25–T32 | C4: apparatus components, connectors, layers, grouping, selection/transforms, editing and structured/reference-image distinction |
| T33–T42 | C5: quantities/units, conversions, molar mass, mole/stoichiometric calculations, limiting reagent/yield, precision, significant figures and boundary cases |
| T43–T54 | C6: question embedding, edit-confirmation affordance, selection, copy/move/delete/reorder, mixed text, preview, layout and output integration |
| T55–T62 | Cross-engine integration: E1, E2, E3, Document Core, E6, E7, PDF & Print, Flutter/offline operation and curriculum path |
| T63–T66 | Reference-data versioning, cross-domain chemical-rule consistency, calculation precision and explicit handling of unresolved/unsupported chemical cases |
| T67 | Full edit lifecycle for formulas, equations, structures and diagrams |
| T68 | Identity/reference integrity during copy, move and delete |
| T69 | Undo/redo integrity across compound chemical operations |
| T70 | Preview/render failure while unsaved changes exist; canonical source must remain recoverable |

**Required test depth:** T01–T66 must contain applicable subcases for selection, editing, deletion, copy/paste, undo/redo, save/restore and domain correctness; the range labels are coverage groups, not permission to treat one happy-path example as proof of a whole domain. Each test must specify inputs, expected semantic model, expected validation result, expected presentation, and persistence/integration evidence where relevant.

**L2 test status:** Specified/reviewed as an acceptance plan only. No test is represented as authored, executed, CI-passed, manually verified or device-verified unless a later evidence record proves that state.

### L2 exit rule

L2 may close only when all approved F1–F4 capabilities across current C1–C4 are implemented; all applicable current L2 tests pass; formula/reaction and scientific-validation behavior matches approved curriculum fixtures; full question/object editing and history lifecycle works; Document Core save/restore and migration are verified; mandatory E1/E2/E7, Document Core, Command & History, Persistence, curriculum-data and PDF & Print integration is verified; E3/E6 are included only when separately approved use cases require them; mixed RTL/LTR and offline cases pass; both Aden and Sana'a Grades 1–9 curriculum coverage is evidenced against named editions/years; no critical/high-severity defect prevents correct educational use; and deferred L3-A work is explicitly recorded. Unexecuted tests are not passes. Non-applicable and conditional tests require a documented rationale.

### L2 curriculum boundary

The current release-one target covers the approved Aden and Sana'a curriculum tracks for Grades 1–9, with applicable textbook editions and school years represented through curriculum metadata and local data, not separate engine forks. The final feature/content matrix must be derived from actual named textbook editions and curriculum mapping for each track. Missing source editions or uncertain topic mappings remain explicit coverage gaps; they must not be silently counted as covered. L2 is not a requirement to implement all university chemistry.

## 8.5 Historical Level 3 — Engineering Maturity & Future Readiness (current boundaries in §8.0-K.4)

**Status:** This section preserves the former six-domain L3 ownership and test taxonomy. The owner-approved current L3-P/L3-A classification in §8.0-K.4 controls wherever the historical C1–C6 rows conflict. L3-P maturity and traceability remain approved at specification level only; execution evidence is unverified. L3-A operational extensions have no implementation approval.  
**Target phase:** Phase 3 for planning and implementation, consistent with the register's governing phase rule. Architectural requirements must be considered during Phase 2.  
**Purpose:** Harden the complete L2 engine for production use and provide controlled extension points. L3 must not become a parking area for missing L2 essentials.

L3 is divided into two scopes:

- **L3-P — Production Maturity:** mandatory L3 closure work: performance, scalability, numerical/chemical robustness, rendering fidelity, compatibility, diagnostics, data integrity, migration and regression.
- **L3-A — Advanced Extensions:** separately scoped extensions such as operational 3D, advanced simulation and specialist analysis. These are not blanket prerequisites for L3-P closure; each requires its own approved scope, technology review, criteria and tests.

### L3 ownership boundaries by domain

| Domain | L3 responsibility | Exclusion / boundary |
|---|---|---|
| C1 — Formulas | Robust handling of large/compound formulas, parser edge cases and advanced supported notation | Does not rebuild the L2 formula editor |
| C2 — Reactions | Complex multi-participant/multi-step reactions and stronger balancing/conservation diagnostics | Does not force correction of teacher-authored examples |
| C3 — Structures | Robust editing/validation of complex 2D structures and extensible representation for future 3D | Advanced operational 3D is not a blanket L3-P gate |
| C4 — Diagrams | Larger composite apparatus, richer component libraries and stable relationship/layer handling | E5 is not a general CAD platform |
| C5 — Quantitative | Robust multi-step calculations, edge-case precision and versioned chemical reference data | Does not duplicate E3 or create a parallel general math engine |
| C6 — Integration | Large-document performance, lifecycle integrity, preview/output fidelity and compatibility | Does not take ownership of Document Core, E1 layout or PDF generation |

### L3 completion criteria

| Criterion | Required completion evidence |
|---|---|
| E5-L3-C01 — Performance | Measured, approved budgets for core operations on named low/mid/high reference devices; no invented threshold without baseline evidence |
| E5-L3-C02 — Scalability | Large formulas, reactions, structures, diagrams and mixed-content documents remain usable within defined fixture budgets |
| E5-L3-C03 — Stability/resource discipline | Long-session, memory-pressure and repeated-edit tests show no critical crashes, persistent leaks or state corruption |
| E5-L3-C04 — Chemical robustness | Complex supported notation/reactions/structures produce stable, reference-verified parsing and validation |
| E5-L3-C05 — Numerical robustness | Chemical calculations preserve dimensions, precision, rounding and significant-figure rules across edge cases |
| E5-L3-C06 — Rendering fidelity | Complex content remains legible and semantically consistent across editor, preview and output |
| E5-L3-C07 — Advanced mixed-direction layout | Arabic/Latin text, chemical notation, numerals, punctuation and equations retain correct order and layout |
| E5-L3-C08 — Lifecycle integrity | Copy/move/delete/undo/redo and failure recovery preserve chemical source, identity and relationships |
| E5-L3-C09 — Persistence and migration | Large/complex content round-trips; older schemas and reference-data versions remain interpretable under explicit migration policy |
| E5-L3-C10 — Compatibility | Supported Android versions, device classes, screen sizes and output contexts behave within documented support policy |
| E5-L3-C11 — Offline production behavior | All required authoring, validation, rendering and reference-data workflows work without mandatory network access |
| E5-L3-C12 — Extensibility and maintenance | New supported elements, rules, components and content types can be added without breaking canonical schemas or old documents |
| E5-L3-C13 — Reference-data versioning | Chemical databases/rules are versioned; updates cannot silently reinterpret existing user-authored content |
| E5-L3-C14 — Diagnostics and recovery | Failures are actionable and traceable; renderer/service failures cannot corrupt canonical source |
| E5-L3-C15 — Output fidelity | PDF/print preserves chemical meaning, glyphs, bonds, layout and dimensions against approved reference fixtures |
| E5-L3-C16 — Forward compatibility | Extension points support separately approved advanced capabilities without destabilizing L1/L2 contracts |

### L3 acceptance-test specification

The suite contains **E5-L3-T01…E5-L3-T48**:

**A. Performance and scalability**
- **T01:** Open a large chemistry-rich document; meet the approved open-time budget and preserve all content.
- **T02:** Edit a document containing many formulas; interaction remains responsive within the approved budget.
- **T03:** Parse/render long equations with multiple participants without crash or semantic loss.
- **T04:** Select and edit large 2D molecular structures without identity/connectivity corruption.
- **T05:** Edit composite apparatus diagrams without unacceptable latency or broken connectors.
- **T06:** Execute long sequences of chemical edits; latency and resource use remain within approved bounds.
- **T07:** Memory-pressure test; resources are released and no persistent leak or source corruption occurs.
- **T08:** Long-session soak test; no progressive instability or document-state degradation.

**B. Advanced chemical and quantitative correctness**
- **T09:** Parse compound/nested formulas with groups, charges and supported special notation against a reference corpus.
- **T10:** Validate supported isotope, hydrate and state notation and report unsupported forms explicitly.
- **T11:** Validate multi-reactant/multi-product reaction structures.
- **T12:** Verify balancing and atom/charge conservation for applicable supported reaction classes.
- **T13:** Verify multi-step reactions and condition annotations without conflating annotation with substance identity.
- **T14:** Validate atom/bond connectivity and supported valence in complex structures.
- **T15:** Modify a complex molecule while preserving intended atom and bond identity/relationships.
- **T16:** Validate relationships and component connectivity in composite apparatus diagrams.
- **T17:** Verify multi-step stoichiometric calculations against independent reference results.
- **T18:** Verify boundary values, units, precision, rounding and significant figures against the approved calculation policy.

**C. Rendering and authoring integrity**
- **T19:** Render compound formulas in Arabic paragraphs without bidi/subscript/superscript corruption.
- **T20:** Render long equations inside constrained question layouts without clipping or semantic reordering.
- **T21:** Render large molecular structures with readable atoms, bonds and labels.
- **T22:** Render composite apparatus while preserving connectors, layers and component relationships.
- **T23:** Change display scale; no chemical object or relationship is lost or distorted beyond approved tolerance.
- **T24:** Change page/question constraints; layout recomputes without mutating chemical source.
- **T25:** Switch mixed Arabic/English content; text and chemical symbol ordering remains correct.
- **T26:** Compare editor and preview; chemical meaning and approved geometry remain consistent.

**D. Persistence, identity and recovery**
- **T27:** Save/reopen a large chemistry document and compare canonical semantic state.
- **T28:** Save/restore a document containing all current approved C1–C4 release-one object types and verify every in-scope domain and cross-reference. Include L3-A specialist types only if the relevant extension has been separately approved.
- **T29:** Copy/move related chemical components and verify identity regeneration/reference integrity without collisions.
- **T30:** Undo/redo compound operations and compare each restored state to its expected canonical snapshot.
- **T31:** Interrupt the application during editing; recover the last valid accepted state under Document Core guarantees.
- **T32:** Force preview/render failure with unsaved changes; canonical source remains intact and recoverable.
- **T33:** Migrate an older E5 model version; preserve chemical meaning and record migration outcome.
- **T34:** Open old documents after reference-data updates; no silent reinterpretation or destructive rewrite occurs.

**E. Compatibility and production output**
- **T35:** Exercise low-resource reference devices; no critical crash and performance meets the device-class budget.
- **T36:** Exercise supported screen sizes/orientations; editing tools and content remain usable.
- **T37:** Exercise supported Android versions; core behavior and serialization remain consistent.
- **T38:** Execute required authoring/validation/rendering workflows offline.
- **T39:** Export complex formula/equation-rich release-one documents to PDF and compare against approved semantic/visual fixtures; specialist structures/apparatus/quantitative output is excluded unless separately approved.
- **T40:** Print current formula/equation question content across supported page sizes; no clipping or missing chemical symbols/components. Specialist extension output is not an L3-P gate.
- **T41:** Repeat export of identical canonical input; output remains deterministic within documented renderer tolerances.
- **T42:** Run full L1/L2 regression after an engine update; no previously accepted behavior regresses.

**F. Maintenance, extension and fault isolation**
- **T43:** Add a supported element/rule without unjustified changes to the core model.
- **T44:** Update a chemical reference-data version and preserve old-document interpretation.
- **T45:** Add a new content subtype only as a conditional extensibility test after its scope is separately approved; it is not a mandatory L3-P gate for an unapproved L3-A extension.
- **T46:** Open/edit prior-version documents under the compatibility/migration policy.
- **T47:** Fail an auxiliary renderer/service; isolate failure and preserve Document Core and canonical E5 source.
- **T48:** Verify diagnostics contain sufficient technical context to reproduce and resolve the failure without exposing inappropriate user content.

**L3 test status and scope boundary:** Procedures and expected outcomes are specified; no execution or pass is implied. The suite contains both L3-P maturity tests for current release-one C1–C4 capabilities and historical tests that exercise unapproved specialist domains. T04–T05, T14–T18 and T21–T22 are L3-A candidates and are not L3-P gates unless their respective extensions receive separate approval. T10 is applicable only if the relevant notation is evidenced in the approved curriculum corpus; T28, T39–T40 and T45 are restricted as described in §8.14.7. Before L3-P release acceptance, define representative fixture sizes, target devices, measurement method and numeric budgets from baseline/PoC evidence. The thresholds must be frozen and traceable before applicable tests are used as a release gate.

### L3-A advanced extensions — separate scope

The following are optional separately approved extensions, not prerequisites for L3-P closure:

- Operational 3D molecular visualization and interaction.
- Chemical simulation of specifically defined phenomena/reactions.
- Specialist chemical analysis tools.
- Expanded compound/apparatus libraries with provenance and licensing.
- Advanced scientific visualization.

Each extension requires a defined educational use case, scientific reference corpus, model/technology/license evaluation, explicit ownership and independent completion/acceptance tests. Architectural preparation does not imply implementation approval.

### L3 exit rule

L3-P closes only after all approved maturity criteria are verified; applicable tests pass on named reference environments; performance budgets are evidence-based and frozen; chemical/numerical correctness, persistence, migration, compatibility, offline operation and PDF/print fidelity are demonstrated; no critical/high-severity production blocker remains; and all exceptions are explicitly accepted and recorded. L3-A work does not block L3-P unless separately approved as a release requirement.

## 8.6 E5 dependency and integration matrix

| System | E5 requires | E5 provides | Boundary / gate |
|---|---|---|---|
| E1 — Page & Canvas | Page-space/layout measurement and placement contracts | Chemical object bounds and content dimensions | E1 owns page/canvas transforms; E5 owns chemical geometry/meaning |
| E2 — Text | Structured text, shaping, bidi and RTL/LTR services | Inline chemical objects and semantic spans | E2 owns text shaping and text editing; E5 does not implement a parallel text engine |
| E3 — Mathematics & Matrix | General arithmetic, symbolic/numerical operations and contracted shared math services | Typed chemical expressions/quantities and domain-specific calculation inputs/results | E5 owns chemistry and stoichiometry; E3 owns general math; no duplicate CAS/math engine |
| E6 — Assets | Asset references/lifecycle for teacher-supplied or external media | Chemical content's external asset references and usage metadata | Native chemical models remain typed content; E6 owns external asset identity/payload |
| E7 — Exam & Question | Question-content insertion/relationship contract | Typed chemical objects embeddable in questions | E7 owns question identity/order/marks/page flow; E5 owns chemical objects |
| Document Core | Document identity/revision, typed-content admission, validation and acceptance contract | Canonical E5 typed models, proposed mutations and domain diagnostics | Core alone accepts/rejects canonical document state |
| Command & History | Shared change/history protocol | Typed chemical commands/intents and reversible domain changes | Shared history coordinator owns ordering/grouping/undo-redo coordination |
| Persistence | Durable storage/retrieval of Core-accepted state | Versioned serializable E5 payloads | Persistence is not a second semantic acceptance authority || PDF & Print | Output/page mapping, font/glyph and vector/raster adapter contracts | Chemical render/output representation independent of viewport | PDF & Print owns document export and print generation |
| Flutter | Host application lifecycle, interaction and platform services | E5 editor/view components and typed interaction intents | Flutter remains application foundation |
| WebView (optional) | Only if an evaluated implementation is selected | Isolated specialist editor/presentation surface | Never canonical state, persistence owner, application authority or required network service |
### Dependency gates and parallel work- **Required before production mutation integration:** Document Core typed-content admission/final acceptance contract and Command & History mutation lifecycle.
- **Required before final question embedding:** E7 question-content relationship contract.
- **Required before final layout/text integration:** E1 measurement/placement and E2 mixed-text/bidi contracts.
- **Required for quantitative integration:** E3 shared math boundary and a documented units/dimensions policy.
- **Required when external media are used:** E6 AssetId/reference lifecycle.
- **Required for release output acceptance:** PDF & Print output contract and reference fixtures.
- **Not a prerequisite to begin independent E5 model/algorithm work:** completion of peer engines as whole products, a CAS selection, a chemical library selection, WebView adoption or PDF library selection.
- **Parallelizable:** candidate-independent schemas, formula/reaction/structure models, reference corpora, validation rules, curriculum tagging, renderer-neutral fixtures, bounded technology evaluation and contract tests, provided unresolved assumptions are marked and no contract is falsely treated as frozen.

## 8.7 L1/L2/L3 consistency review

The three levels are intentionally cumulative and non-overlapping:

| Concern | L1 — Foundation & Architecture | L2 — Complete Current Capabilities | L3 — Engineering Maturity & Future Readiness |
|---|---|---|---|
| Models | Define typed C1–C6 schemas and invariants | Use models in complete authoring workflows | Scale/version/extend models safely |
| Chemistry rules | Define validation architecture and boundaries | Implement curriculum-required chemistry rules | Harden complex and edge-case behavior |
| Editing | Define mutation/identity contracts | Complete create/edit/delete/copy/history lifecycle | Stress-test and harden lifecycle/recovery |
| Presentation | Define source/render separation and renderer boundary | Correct interactive editing and preview | Fidelity, scale, large-content performance |
| Persistence | Define versioned round-trip and Core contracts | Operational save/restore/migration integration | Large-document integrity and long-term compatibility |
| Integration | Define cross-engine contracts | Complete required question/layout/output integration | Regression, fault isolation and production hardening |
| Advanced science | Preserve extensibility | Deliver target curriculum requirements | Optional separately scoped advanced extensions |

**Boundary checks:**
- No L2-essential feature is deferred to L3: structured formula/equation/2D structure/diagram editing, required quantitative work, validation, undo/redo, copy/paste, preview, save/restore, offline behavior and PDF integration remain L2.
- L3 does not require all chemistry at university/research level.
- Operational 3D, simulation and specialist analysis are not silently made L3-P closure conditions.
- L1 approval is a specification/architecture status, not proof of implementation.
- L2/L3 test specifications are not execution evidence.
- WebView and any chemical library remain undecided pending technology evaluation.
- No E5 level changes Document Core, E1–E7 or PDF & Print ownership.

## 8.8 E5 audit disposition and evidence ledger

| Item | Audit disposition | Evidence state |
|---|---|---|
| E5 responsibilities and C1–C6 domains | Specified | Audit specification; implementation not asserted |
| L1 scope and eight criteria | Owner-approved in prior audit discussion | Specification approved; execution evidence pending |
| L1 tests T01–T39 | Specified | No execution/pass implied |
| L2 scope, C1–C6 completion requirements and T01–T70 | Owner-approved detailed specification (2026-11-29) | Specification only; implementation and execution evidence pending |
| L3-P criteria C01–C16 and tests T01–T48 | Owner-approved specification (2026-11-29) | Specification only; execution evidence pending |
| L3-A extensions | Separately scoped future options | No implementation approval |
| Cross-engine dependency matrix | Specified | Contract implementation/integration evidence pending |
| Chemical library / renderer / WebView choice | Open; technology evaluation required | No package or WebView adoption approved |
| Performance thresholds | Open pending measured baseline and target-device selection | No invented numeric threshold; no performance pass |
| Runtime/device/PDF/print verification | Open | No execution evidence supplied by this audit entry |

**Evidence vocabulary:** Specified → Test authored → Executed in CI → Manually verified → Verified on physical Android device / PDF / printer, as applicable. Record each state independently; never infer a later state from an earlier one. Every result must include test ID, commit SHA, run/build ID, environment/device, actual result, artifact/log, reviewer and date.

**E5 audit closure rule:** The functional audit may be marked closed only after the three-level scope, criteria, tests, dependency boundaries, open decisions and phase boundaries have been reviewed and accepted, and the evidence ledger accurately states what is and is not proven. Audit closure does not mean that E5 implementation is complete, that a library is selected, or that runtime tests have passed. Production L2/L3 implementation and release gates remain governed by their phase plans.

**Historical disposition — superseded by §8.14.9:** This ledger records the former six-domain audit and its then-current approvals. Its C1–C6/L1–L2–L3 classifications and the closure rationale in §8.9 are historical only wherever inconsistent with §8.0. The controlling current disposition is the C1–C4/F1–F4 and L1/L2/L3 traceability closure in §8.14.9. Implementation and execution evidence remain separate and OPEN.

### 8.9 Final document review — 2026-11-29

**Review result:** The E5 section is structurally integrated in the correct location; the E6/E7 sections and the register's global governing rules remain present. The three levels are consistent after the status reconciliation below, ownership boundaries are coherent, L3-P is separated from optional L3-A, and the Phase 2 specification / Phase 3 implementation boundary is preserved. This review closes the functional specification audit only; it does not close implementation or execution-evidence gates.

**Review findings and reconciliation:**

1. **L1 original test content recovered and reconciled in-register.** The owner supplied the original T01–T33 test text in the audit conversation on 2026-11-29. Section §8.3 records those 33 cases in their original numbering and six original groupings, separately from the later T34–T39 additions; §8.10 preserves a distinct D-series of detailed engineering procedures and maps it back to the T-series. The external worksheet file/path itself has not been linked; therefore, source-text recovery is established, but recovery of a separate repository file is not claimed.
2. **L2 test detail — owner-approved specification.** Section §8.11 expands the existing T01–T70 range map into individual working procedures, criterion/domain traceability, T62 subcases and an operational exit gate. The prior register contained grouped ranges for T01–T66; the individual descriptions are an engineering elaboration, not recovered historical worksheet wording. The owner approved this detailed specification on 2026-11-29. No execution is implied.
3. **Traceability matrices — L1, L2 and L3 mappings are now recorded.** Section §8.10 contains L1 criterion/domain mappings; §8.11 contains L2 criterion/domain and cross-cutting mappings; §8.12 maps L3-C01…C16 to L3-T01…T48. These are specification-level matrices, not execution evidence.
4. **L3 performance evidence remains a later implementation gate.** The absence of fabricated numeric thresholds is intentional. Establish target devices, representative fixtures, measurement method and numeric budgets from baseline/PoC evidence before Phase 3 release acceptance; do not mark performance tests passed before measurement.
5. **Owner acceptance recorded.** L1 specification had prior owner approval. The owner explicitly approved the detailed L2 closure specification and the L3-P maturity/traceability proposal on 2026-11-29. This specific approval is recorded separately from the general engineering delegation. L3-A operational extensions remain outside this approval.
6. **Execution evidence remains unclaimed.** No test is marked authored, executed, CI-passed, manually verified, device-verified or passed by this audit update. Those states require their own evidence records.

**Historical disposition — superseded by §8.14.9:** This 2026-11-29 closure snapshot belongs to the former six-domain design and is retained as historical evidence only. It does not independently establish the current audit status or control the current architecture. The final current-design specification-audit disposition is §8.14.9 (2026-11-30). Implementation and execution-evidence closure remain **OPEN**.


### 8.10 E5-L1 — Engineering elaboration and traceability (D-series)

**Purpose and provenance:** The owner-supplied original acceptance cases **E5-L1-T01…T33** are recorded in §8.3 and retain their original IDs and six groupings. The procedures in this subsection are a separate **engineering elaboration series, E5-L1-D01…D39**. They expand and reorganize the baseline into executable working procedures and traceability; they are not the historical wording and do not replace, renumber or silently redefine the T-series. D34–D39 elaborate the later cross-cutting additions. The external worksheet file/path has not been linked; the supplied source text is preserved in §8.3.

**T-series to D-series reconciliation:** The D-series elaborates the original T-series and subsequent additions. The relationship is many-to-many where the detailed procedure separates concerns or adds integration depth; it is not an assertion that every pair is textually identical.

| Original owner-supplied test | Detailed engineering procedures | Reconciliation |
|---|---|---|
| T01–T06 | D01–D06 | Direct domain-model elaboration across C1–C6. |
| T07–T10 | D07–D10 | Direct parsing/structure elaboration. |
| T11 | D11 | Expanded error taxonomy and diagnostic evidence. |
| T12 | D12 | Expanded unit compatibility and conversion rules. |
| T13–T17 | D13–D17 | Expanded serialization, migration, unknown-data, failure-recovery and composite round-trip procedures. |
| T18–T19 | D19 | Mixed RTL/LTR rendering elaboration; D18 separately adds source-driven rendering. |
| T20–T21 | D20 | Expanded constrained measurement/wrapping and dimensions contract. |
| T22 | D18, D21, D22, D29 | Renderer independence, substitution, lifecycle and isolation are separated into distinct procedures. |
| T23 — E1 | D23-A | E1 page/canvas contract. |
| T24 — E2 | D23-B, D24 | E2 text integration and focused regression. |
| T25 — E3 | D23-C, D25 | E3 mathematics boundary and focused regression. |
| T26 — Document Core | D23-F, D26 | Core acceptance/lifecycle contract and focused regression. |
| T27 — PDF & Print | D23-I, D27 | Output hand-off and focused regression. |
| T28 — Flutter | D23-J, D28 | Flutter host contract and focused regression. |
| T29–T30 | D29–D30 | Renderer isolation and failure recovery. |
| T31–T33 | D31–D33 | Offline operation, WebView/renderer boundary and independent engine testing. |
| T34–T39 (later additions) | D34–D39 | Cross-domain relationships, conditional WebView/bridge, presentation lifecycle, curriculum tracks and offline independence. |

D23-D, D23-E, D23-G and D23-H add explicit E6, E7, Command & History and Persistence contract coverage beyond the original six integration cases. These additions are retained as elaboration, not attributed to the original T-series.

**Evidence rule:** Every case below is specified only. No case is represented as authored in an automated suite, executed, CI-passed, manually verified, or device-verified. A case may be marked Passed only with a run/build identifier, commit SHA, environment, actual result, evidence artifact, reviewer and date.

#### A. Individual test procedures

| Test | Criterion | Setup and action | Expected result |
|---|---|---|---|
| D01 — Formula model | C01 | Construct a formula containing element symbols, counts and optional charge/group metadata; inspect and serialize its typed model. | Element identity, count, grouping and charge are distinct typed data; the model is not merely a formatted string or rendered image. |
| D02 — Equation/reaction model | C01 | Construct a reaction with reactants, products, coefficients, arrow and optional conditions. | Participants, coefficients, direction and conditions are separately represented and retain their relationships and order. |
| D03 — Molecular structure model | C01 | Construct a small molecule from atoms and bonds, including bond order and connectivity. | Atoms and bonds have stable identities; connectivity and bond properties are explicit and serializable. |
| D04 — Diagram/apparatus model | C01 | Construct an educational apparatus from vessels, connectors/tubes, labels and visual layers. | Components, connectors, relationships, labels and layer/group data are structured and editable; the model is not a flattened picture. || D05 — Quantitative model | C01 | Construct a chemistry problem with quantities, values, units and a chemical relationship. | Value, unit, quantity kind, precision metadata and chemical meaning are separately represented. |
| D06 — Authoring session model | C01, C02, C06 | Create an authoring session containing multiple chemical object types; enter and leave a transient edit state. | Session/editor state is separate from canonical chemical source; editing activation and transient state cannot silently mutate accepted source. |
| D07 — Formula sub/superscripts | C01, C03 | Parse formula fixtures containing multi-digit subscripts and ionic superscript charges. | Subscripts and charges remain distinct semantic fields and render in the correct roles. |
| D08 — Polyatomic groups | C01, C03 | Parse nested/grouped formula fixtures containing a polyatomic ion and charge. | Group boundaries, multiplicity and charge are preserved without flattening the group into ambiguous text. |
| D09 — Reaction arrow and conditions | C01, C03 | Parse a reaction containing an arrow and annotations above/below it. | Arrow semantics and reaction conditions are distinct, associated with the correct reaction and preserved in source order. |
| D10 — Molecular structure validation | C01, C03 | Build a molecule with atoms, bonds and connectivity, then submit valid and invalid structural variants. | Structural invariants are checked; invalid references or impossible model relationships are reported without corrupting the source. |
| D11 — Invalid chemical input | C03 | Submit separate malformed-schema, invalid-structure, chemically invalid, context-invalid and compound-error fixtures. | Errors distinguish structural, chemical-semantic and contextual classes; each provides code, domain, severity, description and recovery hint, plus source range where available. |
| D12 — Unit compatibility | C01, C03 | Submit quantities with compatible, convertible and incompatible units. | Compatibility is explicit; conversions occur only under defined rules; incompatible units are not silently combined. |
| D13 — Per-model round trip | C05 | Serialize and deserialize at least one representative instance of each C1–C6 model independently. | Each model preserves identity, fields, relationships and chemical meaning after round trip. |
| D14 — Schema migration | C05 | Migrate a fixture from a declared prior schema version to a target version. | Migration is versioned and traceable; supported data retains meaning; the source version and outcome are recorded. |
| D15 — Unknown fields/types | C05 | Open a fixture containing an unknown optional field or unsupported typed element. | Unknown data is not silently discarded; the documented preserve/quarantine/compatibility policy is followed and surfaced. |
| D16 — Failure and recovery | C05 | Simulate interrupted serialization, malformed input and failed restore. | No false success is reported; the last valid source remains protected; failure is diagnosable and recovery behavior follows the contract. |
| D17 — Composite content round trip | C01, C02, C05, C06 | Build one document containing linked formulas, reactions, structures, diagrams and quantitative objects; save and restore. | All object identities, ordering, context and cross-references survive; no domain is flattened or confused with another. |
| D18 — Source-driven rendering | C02, C07 | Render a model, change its canonical source, then rebuild the presentation. | Presentation is derived from current source; rendered output is never treated as canonical data. |
| D19 — RTL/LTR mixed content | C04, C07 | Render chemical notation within Arabic, English and mixed-direction paragraphs, including numbers, brackets and arrows. | Bidi behavior preserves chemical token order and text relationships without E5 taking ownership of general text shaping. |
| D20 — Measurement and wrapping | C04, C06 | Measure short and long formulas/equations/diagrams under narrow and wide constraints. | E5 returns stable content dimensions and overflow/wrapping information through a declared contract for E1 layout. |
| D21 — Renderer substitution | C02, C07 | Render the same canonical fixture through two renderer implementations or a renderer-neutral test double. | The source schema and semantic model do not change when the renderer changes. |
| D22 — Presentation rebuild/lifecycle | C02, C04, C07 | Resize, hide, recreate and rebuild a presentation for the same source. | Rebuilds do not mutate source, lose content or retain conflicting stale presentation state. |
| D23-A — E1 contract | C06 | Pass chemical content and measured bounds into page/canvas layout. | E5 supplies chemical dimensions; E1 owns page coordinates, transforms and placement. |
| D23-B — E2 contract | C04, C06 | Embed chemical objects in Arabic/Latin text and exchange text/layout metadata. | E2 owns shaping, bidi and general text editing; E5 retains chemical semantics. |
| D23-C — E3 contract | C06 | Send a general mathematical operation from a chemistry quantity workflow through the shared math boundary. | E3 owns general math operations; E5 owns units, chemical meaning and stoichiometric interpretation. |
| D23-D — E6 contract | C06 | Reference a teacher-supplied external image/media item from chemical content. | E5 stores a typed asset reference; E6 owns AssetId, payload and asset lifecycle. |
| D23-E — E7 contract | C06 | Insert a typed chemical object into a question and inspect ownership of question metadata. | E7 owns question identity, order, marks and page-flow semantics; E5 owns the chemical object. |
| D23-F — Document Core contract | C06 | Submit a typed chemical mutation and validation result to Document Core. | E5 proposes domain changes; Document Core alone accepts or rejects canonical document state. |
| D23-G — Command & History contract | C05, C06 | Submit a reversible chemical edit through the shared command/history protocol. | E5 supplies typed intent/domain operations; shared history coordination owns ordering, grouping, undo and redo orchestration. |
| D23-H — Persistence contract | C05 | Pass Core-accepted, versioned E5 payloads through the persistence boundary. | E5 supplies serializable payloads; Persistence owns durable storage and is not a competing semantic acceptance authority. |
| D23-I — PDF & Print contract | C06, C07 | Pass chemical output representation and dimensions to the shared export pipeline. | PDF & Print owns PDF generation and print orchestration; E5 does not own final document export. |
| D23-J — Flutter host contract | C06, C07 | Exercise the E5 editor/view through the Flutter host lifecycle and interaction boundary. | Flutter remains the application foundation; any specialist renderer remains bounded and cannot assume application-wide authority. |
| D24 — Text integration | C04, C06 | Combine chemical objects with general text and inspect direction, shaping and measurement ownership. | Text and chemical semantics remain separate and cooperate through explicit contracts. |
| D25 — Mathematics integration | C06 | Use a general mathematical operation inside a chemical quantitative workflow. | No duplicate general mathematics engine is introduced in E5; chemical units and domain meaning remain owned by E5. |
| D26 — Document Core lifecycle | C05, C06 | Insert, revise, validate and restore chemical content through Document Core. | Core controls document acceptance and lifecycle; E5 preserves chemical model integrity. |
| D27 — PDF/print hand-off | C06, C07 | Export a document containing representative chemical content through the output boundary. | E5 provides suitable semantic/render data; PDF & Print owns output generation and page mapping. |
| D28 — Flutter integration | C06, C07 | Run the editor as part of the Flutter application and exercise lifecycle callbacks. | No application-wide responsibility or canonical data ownership leaks into an optional renderer. |
| D29 — Renderer isolation | C02, C07 | Inspect/test data, validation and persistence layers without renderer-specific dependencies. | Replacing the renderer does not require changing canonical schemas, chemical rules or persistence contracts. |
| D30 — Renderer failure | C02, C07 | Force a renderer failure while source exists and, separately, while an edit is pending. | Canonical source remains intact; failure is surfaced and recovery is possible without false acceptance. |
| D31 — Network independence | C08 | Disable network access after installation and exercise local model/authoring/validation dependencies. | No mandatory live network dependency blocks core local operation. |
| D32 — WebView/alternative boundary | C07 | If WebView is selected, test its authority and bridge limits; otherwise test the selected alternative renderer boundary. | No renderer owns canonical data, persistence, permissions, application lifecycle or document acceptance; conditional non-applicability is documented. |
| D33 — Engine isolation | C02, C06 | Exercise E5 models, parser, validator and serialization in isolation; inspect dependency declarations and integration fixtures for reliance on shared E1/E2/E3 services rather than duplicated engine implementations. | E5 domain behavior is independently testable, consumes peer capabilities through declared contracts and does not embed competing copies of E1, E2 or E3. |
| D34 — C1–C6 model relationships | C01, C06 | Create cross-domain references and shared metadata across multiple C1–C6 models; mutate and revalidate them. | Relationships remain valid; specialized models remain distinct; invalid/stale references are detected. |
| D35 — WebView isolation | C07 | Conditional: test WebView authority if selected; otherwise test the selected renderer's equivalent boundary. | The presentation layer cannot become canonical source, persistence owner or document authority. |
| D36 — Flutter/WebView communication | C06, C07 | Conditional: test typed, bounded, validated and failure-safe messages if WebView is selected; otherwise record why inapplicable. | No arbitrary bridge can mutate canonical state or grant unnecessary platform authority. |
| D37 — Presentation lifecycle | C02, C07 | Create, dispose, background, recreate and fail a presentation instance while retaining canonical source. | No source corruption, resource leak or stale competing presentation state. |
| D38 — Curriculum multi-track | C01, C05, C08 | Load curriculum/edition/year metadata and select different track scopes, including excluded topics. | Track filtering changes availability only; shared reference content is not destructively deleted and no engine fork is required. |
| D39 — Offline independence | C05, C08 | Disconnect the network and run the agreed local authoring/model/validation/reference-data workflow. | Core local workflow succeeds using versioned local dependencies; no live service is mandatory. |

**D23 grouping rule:** D23-A…D23-J are subcases of the existing D23 integration test family, not new top-level test IDs. They close explicit integration-coverage gaps without renumbering D24–D39. D24–D28 remain useful focused integration regressions and are not deleted.

#### B. Criterion-to-test traceability

| L1 criterion | Direct/primary tests | Supporting contract or cross-cutting tests |
|---|---|---|
| C01 — C1–C6 typed models | D01–D06 | D07–D10, D13, D17, D34, D38 |
| C02 — Canonical source separation | D06, D18, D21, D29, D30, D33 | D13, D17, D22, D34, D35, D37 |
| C03 — Parsing and validation boundaries | D07–D12 | D10, D14–D16, D34 |
| C04 — Mixed text and direction | D19, D20, D24 | D18, D22, D23-B, D27 |
| C05 — Serialization and recovery | D13–D17 | D23-F, D23-G, D23-H, D26, D31, D38, D39 |
| C06 — Cross-system contracts | D23-A…D23-J | D24–D28, D33, D34, D36, D38 |
| C07 — Presentation technology boundary | D18, D21, D29–D30, D32, D35–D37 | D19, D20, D22, D23-I, D23-J, D27–D28 |
| C08 — Offline and curriculum extensibility | D31, D38, D39 | D14, D15, D23-D, D23-H |

#### C. Domain-to-test traceability

Coverage labels: **D** = direct domain test; **C** = shared contract/cross-cutting test; **—** = no coverage claimed.

| Test | C1 | C2 | C3 | C4 | C5 | C6 |
|---|---|---|---|---|---|---|
| D01 | D | — | — | — | — | — |
| D02 | — | D | — | — | — | — |
| D03 | — | — | D | — | — | — |
| D04 | — | — | — | D | — | — |
| D05 | — | — | — | — | D | — |
| D06 | C | C | C | C | C | D |
| D07 | D | — | — | — | — | — |
| D08 | D | — | — | — | — | — |
| D09 | — | D | — | — | — | — |
| D10 | — | — | D | — | — | — |
| D11 | D | D | D | D | D | C |
| D12 | — | — | — | — | D | C |
| D13 | D | D | D | D | D | D |
| D14 | C | C | C | C | C | C |
| D15 | C | C | C | C | C | C |
| D16 | C | C | C | C | C | C |
| D17 | C | C | C | C | C | D |
| D18 | C | C | C | C | C | C |
| D19 | C | C | C | C | C | C |
| D20 | C | C | C | C | C | C |
| D21 | C | C | C | C | C | C |
| D22 | C | C | C | C | C | C |
| D23-A…D23-J | C | C | C | C | C | C |
| D24 | C | C | C | C | C | C |
| D25 | C | C | C | C | D | C |
| D26 | C | C | C | C | C | C |
| D27 | C | C | C | C | C | C |
| D28 | C | C | C | C | C | C |
| D29 | C | C | C | C | C | C |
| D30 | C | C | C | C | C | C |
| D31 | C | C | C | C | C | C |
| D32 | C | C | C | C | C | C |
| D33 | C | C | C | C | C | C |
| D34 | D | D | D | D | D | D |
| D35 | C | C | C | C | C | C |
| D36 | C | C | C | C | C | C |
| D37 | C | C | C | C | C | C |
| D38 | C | C | C | C | C | C |
| D39 | C | C | C | C | C | C |

**Historical taxonomy constraint:** The C1–C6 columns in this D-series matrix preserve the original six-domain taxonomy used when the owner-supplied T01–T33 baseline was authored; they are not the current C1–C4 component identifiers. Their legacy meanings are: formula domain, equation/reaction domain, molecular structures, apparatus/diagrams, quantitative chemistry and authoring/integration. Under the approved redesign, formula processing maps to current C2, equation/reaction processing maps to current C3, and authoring orchestration maps to current C1; legacy molecular-structure, apparatus and quantitative domains are separately governed L3-A candidates, not current release-one engines. Current L1 evidence must be read against §8.0-K.2 and the current component/integration suites, not inferred from a legacy C1–C6 column. **Interpretation constraint:** C coverage demonstrates a shared architectural contract, not completion of domain behavior. Broad cross-cutting labels must be narrowed to exact in-scope fixture instances when executable tests are authored.

#### D. Evidence status and closure controls

| Item | Current state | Closure evidence required |
|---|---|---|
| L1 criteria C01–C08 | Owner-approved specification | Approved criterion text retained; implementation status separate |
| D01–D39 detailed procedures | Separate engineering elaboration series; not historical source wording and not a replacement for T01–T33 | Maintain T-to-D mapping; owner review of any future changes; execution evidence remains separate |
| D34–D39 | Existing cross-cutting test intent retained and elaborated | Applicable renderer/WebView condition and actual evidence |
| D23-A…D23-J | Integration subcases specified | Contract fixture and result per applicable dependency |
| Criterion-to-test matrix | Specified | Verify each criterion has direct or justified contract coverage |
| Domain-to-test matrix | Specified | Verify each C1–C6 has a direct foundational model test |
| Execution evidence | Not supplied by this audit | Run/build, commit, environment, actual result, artifact, reviewer and date |

**D-series disposition (historical source/elaboration scope only):** The owner-supplied original T01–T33 test text is preserved in §8.3; T34–T39 remain separately identified additions. D01–D39 provides individually reviewable procedures and traceability against the former six-domain taxonomy. This resolves the in-register source-text and elaboration record for that historical baseline; it does not establish that an external worksheet was located, any test was executed, or the current redesigned L1 gate in §8.0-K.2 has passed. The current L1 exit gate must be evaluated against the new C1–C4 contracts and the crosswalk added in §8.14.5. Implementation and execution evidence remain open. No technology choice or implementation authorization is implied.



### 8.11 E5-L2 — Individual test elaboration and traceability

**Classification and provenance:** This subsection preserves the pre-redesign E5-L2-T01…T70 engineering elaboration and its original six-domain allocation. The tests were authored against the former C1–C6 taxonomy, which included molecular structures, apparatus/diagrams and quantitative chemistry. The owner-approved redesign later narrowed the current release-one engine architecture to C1–C4 and classified those specialist domains as separately governed L3-A candidates (§8.0-K.4). Therefore, the presence of a case in this legacy T-series does **not** automatically make it a current L2 requirement. The scope classification in §8.14.5 is controlling for current L2; original IDs and descriptions are retained for traceability. The individual descriptions are a working specification, not recovered historical worksheet wording. Approval is specification-level only; no implementation or test pass is implied.

**ID namespace:** All IDs in this section are E5-L2-Txx and are distinct from L1/L3 test IDs.

**Evidence rule:** These cases are specified only. No case is claimed authored in an automated suite, executed, CI-passed, manually verified or device-verified. Every later result must record commit SHA, run/build ID, environment/device, fixture version, actual result, evidence artifact/log, reviewer and date.

#### A. Individual L2 test procedures

| Test | Domain | Procedure / fixture | Expected result |
|---|---|---|---|
| T01 | C1 | Create formulas from supported element symbols. | Element identities and counts are typed, ordered and valid. |
| T02 | C1 | Use single/multi-digit subscripts beside reaction coefficients. | Subscripts and coefficients remain distinct. |
| T03 | C1 | Create positive/negative ions and charged groups. | Charge sign, magnitude and attachment scope are preserved. |
| T04 | C1 | Create polyatomic/nested groups and brackets. | Group boundaries, nesting and multiplicity remain explicit. |
| T05 | C1 | Use supported isotopes, states, hydrates and special notation. | Supported forms retain semantics; unsupported forms are diagnosed. |
| T06 | C1 | Select, confirm edit, modify, copy/paste, move and delete formulas. | Edit confirmation is required; identity and formula meaning remain valid. |
| T07 | C1 | Submit malformed, incomplete and unsupported formulas. | Diagnostics are explicit; teacher content is not silently rewritten. |
| T08 | C1/C6 | Embed formulas in Arabic/English text, reactions and quantitative questions. | Typed source, identity and inline behavior are retained. |
| T09 | C2 | Create reactions with multiple reactants/products and separators. | Participants and their roles/order are explicit. |
| T10 | C2 | Edit coefficients independently from formula subscripts. | Coefficient edits do not alter substance identity. |
| T11 | C2 | Use forward, reverse and equilibrium arrows. | Arrow direction/type is semantic data. |
| T12 | C2 | Add heat, pressure, catalysts, conditions and physical states. | Conditions remain associated with the correct reaction/step. |
| T13 | C2 | Create multi-participant and multi-step reactions. | Step structure and participant relationships remain stable. |
| T14 | C2 | Create curriculum-required ionic equations and charge cases. | Ionic species and charge are correct within approved scope. |
| T15 | C2 | Balance reference equations and check atom/charge conservation. | Results match approved reference cases without changing formulas. |
| T16 | C2 | Insert intentionally unbalanced/incorrect teacher-authored equations. | Content remains insertable; no forced correction or silent rewrite. |
| T17 | C3 | Create atoms with supported element, charge and identity attributes. | Each atom has stable identity and typed attributes. |
| T18 | C3 | Create supported bond types and orders. | Bond order/type is semantic and attached to intended atoms. |
| T19 | C3 | Submit valid/invalid valence and charge combinations. | Supported rules are checked; ambiguous cases are diagnosed. |
| T20 | C3 | Connect/disconnect/reconnect atoms and submit stale references. | Connectivity is correct; dangling relationships are detected. |
| T21 | C3 | Create/edit curriculum-required functional groups. | Group membership and atom references remain valid. |
| T22 | C3 | Create rings, branches and in-scope stereochemical notation. | Topology and supported stereochemical meaning are preserved. |
| T23 | C3 | Move atoms, change bonds, delete/reconnect and copy substructures. | Topology remains valid and identity rules are followed. |
| T24 | C3 | Render 2D structures, save/restore and rebuild presentation. | Output is reproducible from canonical structure data. |
| T25 | C4 | Create vessels, heat sources, measuring devices and lab components. | Components have typed identities and supported properties. |
| T26 | C4 | Connect apparatus components using tubes/connectors. | Endpoint and connection validity are explicit. |
| T27 | C4 | Add labels, arrows, layers, groups, fills, strokes and backgrounds. | Visual properties remain editable and distinct from semantics. |
| T28 | C4 | Select individual and grouped apparatus components. | Selection resolves to the intended object/group. |
| T29 | C4 | Move/resize components and groups under constraints. | Geometry changes preserve identity and valid connections. |
| T30 | C4 | Connect/disconnect/reconnect components, including failures. | Relationship updates are valid or fail safely. |
| T31 | C4 | Reorder layers and delete connected components. | Dependent relationships are updated or explicitly rejected. |
| T32 | C4/C6 | Compare editable native apparatus with teacher-supplied image. | Native diagram stays structured; external image uses E6. |
| T33 | C5 | Create quantities with values, units, dimensions and quantity kinds. | Value, unit, dimension and chemical meaning are distinct. |
| T34 | C5 | Convert compatible units and submit incompatible conversions. | Dimensional rules are enforced; no guessed conversion. |
| T35 | C5 | Calculate molar mass for approved formula fixtures. | Results match independently verified references. |
| T36 | C5 | Solve mass/mole/particle relationship cases. | Results, units and steps match reference fixtures. |
| T37 | C5 | Solve molarity/concentration cases and boundary values. | Dimensional correctness and results match references. |
| T38 | C5 | Calculate percentage composition and related quantities. | Results follow approved precision/rounding rules. |
| T39 | C5 | Solve reaction-ratio/stoichiometric cases. | Ratios derive from reaction semantics. |
| T40 | C5 | Solve limiting-reagent cases with known outcomes. | Limiting reagent and dependent quantities match references. |
| T41 | C5 | Solve approved yield and curriculum-required gas relationships. | Units, assumptions and conditions are preserved. |
| T42 | C5 | Test precision, rounding, significant figures and undefined values. | No premature precision loss; display follows approved policy. |
| T43 | C6 | Insert/select/preview formula inside a real question. | Formula remains editable; E7 metadata is untouched. |
| T44 | C6 | Insert reaction with conditions or intentional imbalance into question. | Reaction structure and teacher intent survive embedding. |
| T45 | C6 | Insert/edit 2D molecular structure in a question. | Typed structure remains editable with correct bounds. |
| T46 | C6 | Insert native apparatus and separate external image in a question. | Native model and E6 asset remain distinct. |
| T47 | C6 | Insert quantitative problem and supported working/result representation. | Quantities and chemical relationships remain typed. |
| T48 | C6 | Select without editing, then activate explicit edit affordance. | Selection alone does not enter edit mode. |
| T49 | C6 | Select individual/grouped chemical objects in mixed content. | Selection resolves through declared interaction ownership. |
| T50 | C6 | Copy/paste formulas, reactions, structures and diagrams. | Identity/reference duplication rules are respected. |
| T51 | C6 | Move chemical objects within/between question regions. | Placement changes do not alter E7 question identity/order. |
| T52 | C6 | Delete embedded objects with dependent references/pending edits. | Mutation follows Core acceptance; no silent dependent-data loss. |
| T53 | C6 | Preview mixed Arabic/English text with chemical notation at varying widths. | Direction, wrapping and measured bounds remain correct. |
| T54 | C6 | Save/restore a question with C1–C5 objects and send to output. | Source/relationships survive; PDF & Print owns export. |
| T55 | Cross | Insert varied chemical content and change page constraints. | E5 reports dimensions; E1 owns placement/layout. |
| T56 | Cross | Embed chemical objects in bidi-sensitive Arabic/Latin text. | E2 owns shaping/bidi; E5 preserves chemical semantics. |
| T57 | Cross | Use general math operations in chemical quantitative workflows. | E3 owns general math; E5 owns chemical units/meaning. |
| T58 | Cross | Submit mutations, validation, save/restore and migration through Core. | Core alone accepts canonical state; E5 does not write to Persistence. |
| T59 | Cross | Insert/reuse/remove external image references. | E5 stores references; E6 owns payload and lifecycle. |
| T60 | Cross | Insert/reorder chemical content across multiple questions. | E7 retains identity, marks, numbering and ordering. |
| T61 | Cross | Export representative formulas/reactions/structures/diagrams/quantities. | PDF preserves semantic content, glyphs and layout. |
| T62 | Cross | Parent integration test covering Flutter host lifecycle, offline operation and curriculum path/coverage; execute the applicable subcases below. | All applicable T62 subcases pass; no combined parent pass is claimed if any required subcase is unexecuted. |
| T62-A | Cross | Exercise E5 host lifecycle inside Flutter. | Flutter remains application foundation and lifecycle owner. |
| T62-B | Cross | Disable network and run local create/edit/validate/preview/save/restore. | Core authoring workflows do not require live network. |
| T62-C | Cross | Select curriculum/edition/year/track and filter topics. | Metadata changes availability; no engine forks or destructive deletion. |
| T62-D | Cross | Map the Aden and Sana'a curriculum tracks through Grades 1–9 to capabilities and named textbook-edition/year fixtures. | Every in-scope topic in each approved track/edition has a capability/test; exclusions and unresolved edition evidence are explicit. |
| T63 | Cross | Open content created against older chemical reference data. | Provenance retained; no silent reinterpretation. |
| T64 | Cross | Use same substance across formula/reaction/structure/quantitative models. | Shared chemical meaning is consistent or conflicts are diagnosed. |
| T65 | Cross | Run calculation corpus across units/precision/significant figures. | Results match independent references and rounding policy. |
| T66 | Cross | Submit unsupported, ambiguous or insufficiently specified cases. | Actionable diagnostics; no fabricated confident result. |
| T67 | Cross | Run full lifecycle separately for each C1–C5 object type. | Create/select/confirm-edit/modify/copy/move/delete/undo/redo/preview/save/restore/output work as applicable. |
| T68 | Cross | Copy/move/delete objects with linked atoms, bonds, groups and connectors. | No collisions, stale references or orphaned relationships. |
| T69 | Cross | Undo/redo compound edits across linked chemical objects. | Each restored state matches expected canonical snapshot. |
| T70 | Cross | Force preview/render/export failure with pending and accepted edits. | Failure is explicit; canonical source and recovery policy remain intact. |

**T62 subcase rule:** T62-A…T62-D are subcases of the existing T62 family, not new top-level test IDs. T62-D is required because track selection alone does not prove coverage of the actual target textbook content.

#### B. L2 criterion-to-test traceability — current C1–C4 architecture

The matrix below is the controlling current-release traceability view. The legacy T-series references are usable only within the L2 scope classification in §8.14.5; the current detailed component suites and E5 integration suite provide the primary specification-level coverage.

| Approved function / owner | Primary current specification tests | Supporting legacy L2 cases | Integration coverage |
|---|---|---|---|
| F1 — Chemistry question authoring / C1 | C1-T01…T15 | T43, T48–T54, T60, applicable T67/T69/T70 | E5-I01, I03–I05, I09, I12–I14 |
| F2 — Formula and symbol authoring / C2 | C2-T01…T17 | T01–T08, formula portions of T43, T49–T54, applicable T67/T69/T70 | E5-I01, I03, I06, I13–I14, I18–I20 |
| F3 — Equation and reaction authoring / C3 | C3-T01…T20 | T09–T16, T44, reaction portions of T49–T54, applicable T67/T69/T70 | E5-I02–I03, I06–I14, I18–I20 |
| F4 — Scientific validation / C4 | C4-T01…T20 | T07, T16, T63, T66 and in-scope formula/reaction portions of T64 | E5-I06–I09, I17–I19 |
| Cross-cutting integration and lifecycle | C1–C4 applicable component cases plus E5-I01…I20 | T55–T66 and applicable formula/reaction subsets of T67–T70 | E5-I01…I20; I15 and I16 are conditional on separately approved E6/E3 use cases |

No legacy T-series item substitutes for the detailed C1-T/C2-T/C3-T/C4-T suites. The old C1–C6 domain names are not current component IDs.

#### C. L2 cross-cutting traceability

| Requirement | Primary tests | Coverage rule |
|---|---|---|
| X01 — Complete editing lifecycle | T06, T43–T44, T48–T54, T67, T69–T70 | Separate fixtures for formula objects, reaction objects and their in-question lifecycle; exclude structure/apparatus/typed-quantity objects. |
| X02 — Stable identity/references | T06, in-scope portions of T50–T52, T63, T67–T70 | Verify formula/reaction copy identity, question anchors and dependent-reference handling; T68 specialist atom/bond/connector graph cases are excluded. |
| X03 — Undo/Redo | Applicable in-scope operations in T01–T16, T43–T44, T48–T54, T58, T60, T63, T66–T67, T69–T70 | Every reversible current L2 mutation uses the shared history contract; specialist L3-A cases do not become L2 gates. |
| X04 — Save/restore/migration | In-scope portions of T54, T58, T63, T67, T70 | Include formula/reaction round trips, Core-owned migration and teacher-intent/provenance preservation. |
| X05 — RTL/LTR and layout | In-scope portions of T43–T44, T48–T54, T55–T56, T60–T61 | Include Arabic, Latin, numerals, punctuation and formula/equation notation in question text. |
| X06 — Offline operation | T62-A, T62-B and applicable C1–C4 offline cases | Required authoring and validation data are local after installation; no live network dependency. |
| X07 — Curriculum and target content | T62-C, T62-D | Cover both Aden and Sana'a tracks, Grades 1–9, named editions/years and explicit exclusions; path selection alone is not coverage evidence. |
| X08 — Diagnostics/recovery | T07, T16, T66, T70 and C4-T01…T20 | Distinguish malformed, unsupported, ambiguous, scientifically incorrect and renderer/service failure states. |
| X09 — Output integrity | In-scope portions of T54 and T61; E5-I14 | Semantic and visual fixtures for formulas, equations and mixed question text; specialist outputs remain L3-A. |
| X10 — Cross-domain consistency | In-scope formula/reaction portions of T64, T67 and E5-I06/I17 | Verify shared meaning between C2 formulas and C3 reaction participants without importing structure/quantitative engines; T57/T65 remain conditional or excluded. |

**Coverage interpretation:** Direct component tests establish current domain behavior. Supporting legacy cases establish only the explicitly retained in-scope behavior or shared contracts; they cannot replace direct C1–C4 tests. For the T-series, lifecycle subcases apply only to current L2 formula/equation objects and their embedded question workflows. Structure, apparatus and typed quantitative object cases are excluded from current L2 unless a separate scope decision is recorded. A single happy-path fixture is insufficient to close a domain.

#### D. L2 exit gate — operational interpretation

L2 closes only when: (1) all approved F1–F4 capabilities across current C1–C4 are implemented and traceable; (2) chemistry validation and teacher-authored incorrect/intentional examples behave correctly; (3) formula and equation source, editing, lifecycle and canonical recovery are correct; (4) no molecular-structure editor, apparatus/diagram editor or advanced typed-quantitative engine is assumed as a current L2 requirement; (5) the complete applicable question/object lifecycle works through shared services; (6) Document Core save/restore/migration and canonical acceptance are verified; (7) mandatory E1/E2/E7, Document Core, Command & History, Persistence, curriculum-data and PDF & Print contracts are integrated, while E3/E6 remain conditional unless a use case is separately approved; (8) mixed RTL/LTR and offline cases pass; (9) the Grades 1–9 curriculum matrix is evidenced for both approved Aden and Sana'a tracks against named textbook editions/years; (10) all applicable current L2 tests pass with evidence and non-applicable/conditional tests have rationale; and (11) no critical/high-severity defect blocks correct educational use.

**Explicit non-gates:** Operational molecular structures/3D, apparatus and experiment-diagram editors, advanced typed quantitative chemistry, simulation and specialist analysis are not current L2 requirements. They remain separately scoped L3-A candidates. E3 and E6 are conditional dependencies, not default L2 gates. No chemical library, CAS or WebView is selected here. Performance budgets requiring target-device baselines remain governed by L3.

**Legacy L2 status:** The former 70-test working suite and its historical six-domain traceability were approved as specification material, not as a statement that every old C1–C6 capability remains in current L2. Current applicability is governed by §8.14.5. No implementation or test pass is claimed.

### 8.12 E5-L3 — Criterion-to-test traceability

**Classification:** This matrix maps the existing E5-L3-T01…T48 procedures to E5-L3-C01…C16. The L3-P maturity/traceability proposal was explicitly owner-approved on 2026-11-29. Approval is specification-level only and is not execution evidence or approval of L3-A operational extensions.

| L3 criterion | Primary tests | Supporting tests |
|---|---|---|
| C01 — Performance | T01–T03, T06–T08, T35 | T06–T08, T35–T38 |
| C02 — Scalability | T01–T03, T06, T19–T20, T23–T24 | T27–T28 (current C1–C4 objects only), T35–T36 |
| C03 — Stability/resource discipline | T06–T08, T31–T32, T47 | T35–T38 |
| C04 — Chemical robustness | T09–T13, T43–T44 | T09–T13, T43–T44; T10 only where notation is curriculum-evidenced |
| C05 — Numerical robustness | C3 balancing cases C3-T06…T13 | E5-L3-T12 plus C3-T06…T13; advanced typed stoichiometric calculations T17–T18 are excluded from L3-P |
| C06 — Rendering fidelity | T19–T20, T23–T26, T39–T41 | T01–T03, T19–T20, T23–T26; specialist structure/apparatus cases excluded |
| C07 — Advanced mixed-direction layout | T19–T20, T25 | T26, T39–T40 (formula/equation content only) |
| C08 — Lifecycle integrity | T27–T32, T47 | T29–T32, T47; T28 restricted to current C1–C4 objects |
| C09 — Persistence and migration | T27–T28, T31, T33–T34, T46 | T28 restricted to current C1–C4 objects; T31, T33–T34, T46 |
| C10 — Compatibility | T35–T37, T46 | T38, T42 |
| C11 — Offline production behavior | T38 | T27–T28 (current C1–C4 objects only) |
| C12 — Extensibility and maintenance | T43, conditional T45 | T46; T45 is not a gate for an unapproved subtype |
| C13 — Reference-data versioning | T34, T44; conditional T10 | T09, T34, T44; T10 only where notation is curriculum-evidenced |
| C14 — Diagnostics and recovery | T31–T32, T47–T48 | T31–T32, T47–T48, T33–T34 |
| C15 — Output fidelity | T39–T41 | T19–T20, T23–T26; output fixtures restricted to current formula/equation content |
| C16 — Forward compatibility | T43, conditional T45–T46 | T33–T34, T44; T45 conditional on separately approved subtype |

**L3 evidence controls:** This matrix is an L3-P map for current C1–C4 capabilities only, subject to the scope restrictions in §8.14.7. Tests requiring molecular structures, apparatus/diagrams or advanced typed quantitative chemistry are L3-A candidates, not L3-P exit gates. Performance/scalability budgets require representative fixtures and named reference devices before thresholds are frozen; rendering/output criteria require semantic and visual fixtures; migration/reference-data tests must prevent silent reinterpretation; compatibility requires a named Android/device support policy. No L3 test is marked executed or passed by this matrix.

### 8.14 Historical redesign specification-audit review snapshot — 2026-11-29 (superseded by §8.14.9)

**Historical review disposition at that point: OPEN — final traceability reconciliation. This is not the current E5 status.** The release-one scope/dependency baseline, replacement L1/L2/L3 classification and detailed C1–C4 specifications are owner-approved. The F1–F4 allocation in §8.0-K.3 has now been corrected to match the controlling release-one definitions in §8.0-H; curriculum coverage is retained as a cross-cutting L2 criterion. The remaining review is the complete C1–C4/E5-I01…I20/level-exit traceability check and reconciliation of current versus historical status statements. Implementation and execution evidence remain separate and unverified.

> **Historical checklist snapshot:** The findings below record the state of review on 2026-11-29. Items described as pending at that point were reconciled by the subsequent sections, with the final current-design disposition recorded in §8.14.9 and register-wide consistency reconciliation in §8.14.12.

#### 8.14.1 Review checklist

| Review dimension | Finding | Disposition |
|---|---|---|
| Product identity and educational scope | Chemistry authoring and scientific validation for Yemeni Grades 1–9; ordinary textual authoring remains available | Owner-approved baseline |
| Release-one functions | F1–F4 assigned to C1–C4; F5 reassigned to shared feedback service | Owner-approved baseline |
| Internal architecture | C1 editor orchestration, C2 formula processing, C3 equation/reaction processing, C4 validation | Owner-approved direction and detailed component specifications |
| C1 specification/tests | Detailed C1 specification and C1-T01…T15 suite | Owner-approved specification; execution unverified |
| C2 specification/tests | Detailed typed formula model, parse/edit/serialize/projection contracts, ionic/count invariants, source/version/recovery rules and C2-T01…T17 expected outcomes are owner-approved in §8.0 under “C2 — Formula Processor” | **Owner-approved specification; implementation/test execution evidence unverified** |
| C3 specification/tests | Detailed typed reaction model, parse/check/balance separation, coefficient-only balancing, teacher approval, redox/curriculum limits and C3-T01…T20 | Owner-approved specification; execution unverified |
| C4 specification/tests | Detailed validation, findings, provenance, status/severity, teacher intent, corrections and C4-T01…T20 | Owner-approved specification; execution unverified |
| Cross-engine integration | E5-I01…I20 contracts and end-to-end workflows | Owner-approved specification; execution unverified |
| Release-one scope/dependencies | F1–F4, F5 shared-service boundary, mandatory/conditional dependencies and sequencing gates | Owner-approved baseline |
| Maturity levels | Replacement L1/L2/L3 definitions, allocation and exit gates | Owner-approved baseline; §8.0-K.3 corrected to match the controlling F1–F4 definitions in §8.0-H |
| Legacy L1/L2 test taxonomy | Former D-series/T-series six-domain labels reconciled in §8.14.5 to current C1–C4; structure/apparatus/typed-quantitative test families are not current L2 gates | Specification reconciliation complete; execution unverified |
| Current L2 scope and dependencies | §8.0-K.3, §8.11 exit gate and §8.14.5 aligned: F1–F4 current, E3/E6 conditional, specialist editors separately governed L3-A candidates | Specification reconciliation complete; implementation/evidence unverified |
| L3-P/L3-A test boundary | Legacy L3-T01…T48 suite reconciled in §8.14.7; specialist tests are not implicit L3-P gates | Specification reconciliation complete; execution unverified |
| Curriculum evidence boundary | Aden and Sana'a tracks, Grades 1–9, named editions/years; T62-D requires track-specific topic-to-capability/test mapping and explicit exclusions | Requirement specified; source-corpus and fixture coverage not yet evidenced |
| Historical material | Legacy C1–C6 and former maturity sections preserved; some old closure/status statements predate the redesign | Must be explicitly treated as historical/non-controlling |
| Technology and performance | No renderer/library/WebView selection; numeric performance budgets and reference devices await measured baselines | Deliberately open; not a blocker to specification closure if clearly tracked |
| Implementation and execution evidence | No implementation, test authoring/execution, CI, Android, PDF or print pass established by these approvals | Separate engineering/release gates; not claimed |

#### 8.14.1-A F1–F4 allocation reconciliation — corrected

The L2 allocation in §8.0-K.3 has been corrected to match the controlling release-one definitions in §8.0-H: **F1** = chemistry question authoring (C1); **F2** = formula and symbol authoring (C2); **F3** = equation and reaction authoring (C3); **F4** = scientific validation (C4). The curriculum workflow/coverage requirement remains explicitly represented as a cross-cutting L2 criterion across F1–F4, rather than being assigned a new function identifier or displacing question authoring.

**Finding and disposition:** The prior discrepancy was a traceability/specification blocker and is now **CLOSED by reconciliation**. No approved function definition or scope was changed; this is an alignment of the L2 labels and descriptions with the already approved release-one mapping. The corrected allocation remains specification-level only and is not evidence of implementation or test execution.

#### 8.14.2 C2 closure package and review status

The owner-approved detailed C2 specification is recorded in the C2 section immediately before C3. It covers the required model, parsing/editing contracts, charge/count semantics, cross-engine hand-offs, presentation, offline/versioning, and the 17 acceptance outcomes. The following checklist remains the specification traceability/closure standard:

1. Canonical typed formula model: element identity/symbols, atom and group counts, nested groups/brackets, isotopes and state notation where in scope, subscripts, superscripts, ionic charge sign and magnitude, and coexistence of count and charge notation.
2. Parsing/editing contracts: supported notation, whitespace/tokenization, malformed and ambiguous input, unsupported notation preservation, partial editing and source round-trip.
3. Ion/charge rules: positive and negative ions, magnitude greater than one, polyatomic ions, charge placement and strict separation of charge superscripts from atom/group-count subscripts.
4. C2-to-C3/C4 contracts: participant formula references, stable identity/version, parse readiness, diagnostics, provenance and stale-result handling; C3 must not implement a second formula parser.
5. Presentation boundary: renderer-independent semantic output, inline dimensions/baseline hand-off and preservation of chemical internal order in mixed Arabic/Latin text.
6. Offline, serialization and failure behavior: versioned source, deterministic local processing, save/restore invariants and non-destructive parser/renderer failure.
7. Detailed C2-T01…T17 expected outcomes, including valid, invalid, unsupported and ambiguous fixtures; ions/charges; nested/polyatomic groups; simultaneous subscript/superscript cases; round-trip/source preservation; C3 hand-off; and regression boundaries.
8. Explicit ownership exclusions: no document acceptance, persistence, question semantics, page layout, general text shaping or general mathematics authority.

Owner approval of the C2 specification and suite was recorded on 2026-11-29. Their approval or written test descriptions must not be reported as implementation or execution evidence.

#### 8.14.3 Reconciliation of superseded statements

The following earlier statements and sections are historical and do not describe the current redesign status:
- The initial E5 heading and summary row that said the redesign was reopened and all levels were deferred.
- The former six-domain L1/L2/L3 definitions and allocations in §§8.3–8.5; these are retained as source history, while §8.0-K and the current crosswalk in §8.14.5 control.
- The old six-domain D-series and L2 T-series labels wherever they imply that molecular structures, apparatus/diagrams or typed quantitative chemistry are current L2 capabilities; §8.14.5 supplies the current scope classification.
- The earlier §8.8/§8.9 closure conclusion and §8.13 consistency text insofar as they refer to the former C1–C6 scope and former L1/L2/L3 allocation.
- The original “proposal” labels for the now owner-approved release-one dependency section, integration suite and replacement maturity-level section.

The current controlling approvals are §8.0, the owner-approved outcome in §8.0-H, the approved integration suite and §8.0-K, supplemented by the reconciliation in §8.14.5. Historical test sources and old domain material remain preserved; they must not be silently deleted or treated as controlling where inconsistent.

#### 8.14.4 Historical closure gate checklist — disposition recorded in §8.14.9

The following criteria defined the E5 specification-audit closure gate. Their completion was reviewed and recorded in §8.14.9; this historical checklist is retained as the criteria baseline, not as an open gate:

- The owner-approved detailed C2 specification and C2-T01…T17 expected outcomes are checked for complete traceability to C1–C4, F1–F4, E5-I01…I20 and the L1/L2/L3 exit gates.
- The §8.0-H/§8.0-K.3 F1–F4 allocation discrepancy has been corrected and verified; no function scope or identifier definition was changed.
- The legacy L1 D-series and L2 T-series taxonomies are reconciled to the current C1–C4 architecture; specialist structure/apparatus/quantitative cases are not silently retained as L2 gates.
- The L3-P criterion/test matrix is reconciled to the approved L3-A boundary; no unapproved specialist-domain test is treated as an L3-P exit gate.
- C1–C4 and E5-I01…I20 specification traceability is checked against the approved F1–F4 scope and L1/L2/L3 exit gates. The curriculum matrix must explicitly require both Aden and Sana'a tracks; actual textbook-corpus retrieval and topic fixtures remain a separate L2 coverage/evidence gate and do not block specification-audit closure.
- All remaining open technical decisions are classified as deliberate implementation/technology gates or genuine specification blockers.
- The register's current status, historical sections and evidence ledger are reconciled without implying implementation or test success.

#### 8.14.5 Current L1/L2 test-taxonomy and scope reconciliation

**Purpose:** Reconcile the retained legacy L1 D-series and L2 T-series with the owner-approved current C1–C4 architecture and L1/L2/L3 boundaries. Original test IDs and historical source descriptions are preserved; this section controls current scope interpretation and prevents old C1–C6 labels from being mistaken for current component ownership.

**A. Current L1 traceability crosswalk**

| Current L1 gate in §8.0-K.2 | Primary current specification coverage | Supporting integration / lifecycle evidence |
|---|---|---|
| Canonical chemical source and round-trip | C2-T01…T17; C3-T01…T20 | E5-I13, I19, I20; applicable D13–D17 historical recovery procedures |
| C1 authoring orchestration | C1-T01…T15 | E5-I01, I03–I05, I09, I12 |
| C2 formula domain | C2-T01…T17 | E5-I01, I03, I06, I13, I18–I20 |
| C3 equation/reaction domain | C3-T01…T20 | E5-I02–I03, I06, I10, I13, I18–I20 |
| C4 validation foundation | C4-T01…T20 | E5-I06–I09, I17–I18 |
| Shared mutation lifecycle | Applicable C1–C4 component cases | E5-I09–I12; Document Core/Command & History acceptance evidence |
| Persistence and recovery | C2/C3 serialization and recovery cases; C4 provenance/version cases | E5-I13, I19, I20; Persistence round-trip and interruption evidence |
| Host, text and question integration | C1 inline workflow cases; C2/C3 semantic hand-off cases | E5-I01, I03–I05; E2/E7/Flutter contract evidence |
| Output baseline | Renderer-independent semantic projections from C2/C3 | E5-I14 and PDF & Print semantic/visual fixtures |
| Offline baseline | C1–C4 local deterministic behavior and missing-knowledge handling | E5-I18 plus airplane-mode workflow evidence |

The D01–D39 series remains useful as a historical engineering elaboration of the former six-domain test baseline and as supporting generic contract evidence. It does not replace the current C1-T01…C1-T15, C2-T01…C2-T17, C3-T01…C3-T20, C4-T01…C4-T20 or E5-I01…I20 specifications. Legacy D-series direct-domain labels must not be read as current C1–C6 component assignments.

**B. Current L2 legacy T-series scope classification**

| Legacy test family | Current disposition | Rule for current L2 |
|---|---|---|
| T01–T08 — formula behavior | Retained in L2 as supporting formula cases | C2 owns formula semantics; detailed C2-T suite remains primary. |
| T09–T16 — equation/reaction behavior | Retained in L2 as supporting reaction cases | C3 owns reaction semantics; detailed C3-T suite remains primary. |
| T17–T24 — molecular structures | Excluded from current L2; L3-A candidate | No atom/bond editor, 2D structure editor or stereochemical workflow is implied by release one. |
| T25–T32 — apparatus and experiment diagrams | Excluded from current L2; L3-A candidate | No native apparatus/diagram editor is implied by release one. |
| T33–T42 — typed quantitative chemistry | Excluded from current L2; L3-A candidate | Advanced typed quantity/calculation workflows are not a release-one engine; ordinary textual questions remain supported under F1. |
| T43–T44 — formula/reaction embedding in questions | Retained in L2 | T43 covers F1/C1 question orchestration plus F2/C2 formula insertion; T44 covers F1/C1 question orchestration plus F3/C3 reaction insertion. |
| T45–T47 — structure, apparatus and typed quantitative embedding | Excluded as typed-object L2 gates; L3-A candidates | Textual authoring of such question topics remains available under F1; specialized editors/models do not. |
| T48–T54 — selection, lifecycle, text, save/restore and output | Retained with scope restriction | Exercise current formulas, equations and findings only; do not require structure/apparatus/typed-quantity objects. |
| T55–T56 — E1/E2 cross-engine layout and bidi | Retained in L2 | Apply to current in-scope formula/equation objects and mixed question text. |
| T57 — E3 general mathematics | Conditional, not a default L2 gate | Applies only if a separately approved release-one use case actually invokes E3; E3 remains conditional under §8.0-H/K. |
| T58 — Document Core mutation | Retained in L2 | All canonical mutations follow Core acceptance; no direct Persistence write. |
| T59 — E6 external assets | Conditional, not a default L2 gate | Applies only when an approved workflow uses external assets; E6 remains conditional. |
| T60 — E7 question semantics | Retained in L2 | Verify question identity, marks, numbering, order and page-flow ownership remain with E7. |
| T61 — output | Retained with scope restriction | L2 fixtures cover formulas, equations and mixed question text; specialist structure/apparatus/quantitative outputs are L3-A only. |
| T62-A…T62-D — host, offline and curriculum | Retained in L2 | T62-D must cover both approved Aden and Sana'a tracks, Grades 1–9, named editions/years and explicit exclusions. |
| T63 — reference-data provenance/versioning | Retained in L2 | Verify no silent reinterpretation of authored formula/reaction source or teacher decisions. |
| T64 — cross-model chemical consistency | Retained with scope restriction | L2 compares formula and reaction meaning only; structure/quantitative model comparisons are outside current L2. |
| T65 — quantitative calculation corpus | Excluded from current L2; L3-A candidate | No advanced quantitative engine or calculation suite is implied. |
| T66 — unsupported/ambiguous handling | Retained in L2 | Applies to C2/C3/C4 and preserves editable source without false scientific certainty. |
| T67 — full lifecycle | Retained with scope restriction | Separate fixtures for formula objects, reaction objects and their in-question lifecycle; do not require legacy C1–C5 object families. |
| T68 — atom/bond/connector relationships | Excluded from current L2; L3-A candidate | Formula groups/brackets remain covered by C2; molecular atom/bond and apparatus connector graphs do not. |
| T69–T70 — compound history and failure recovery | Retained with scope restriction | Exercise current formula/reaction objects, canonical snapshots, output failure and recovery only. |

**C. E5-I01…I20 applicability**

E5-I01…I14 and E5-I17…I20 are current release-one integration specifications, subject to the exact capability/fixture scope above. E5-I15 is conditional on an approved E6 asset use case; E5-I16 is conditional on an approved E3 mathematics use case. Neither conditional test is a default release-one blocker when its dependency/use case is absent. E5-I14 L2 output fixtures must cover current formula/reaction content; specialist output cases remain separately governed. All E5-I tests remain specification-level until executable fixtures and run evidence are recorded.

**D. Curriculum-track completeness**

The earlier T62-D wording named only Aden. It is corrected to require evidence for both approved Aden and Sana'a tracks across Grades 1–9, with named textbook editions, school-year applicability, topic-to-capability mapping, fixture references and explicit exclusions. Track selection metadata alone is not proof of curriculum coverage. If a named edition or source corpus is unavailable, record the exact gap; do not claim full coverage for that track/grade.

**Disposition at this review point (2026-11-29; final status superseded by §8.14.9):** This reconciliation removes legacy taxonomy ambiguity and identifies which retained tests are current L2, conditional or separately governed L3-A. It does not approve any L3-A extension, establish actual textbook coverage, create executable tests or claim implementation/test success. The final specification traceability review was still open at this point; its closure is recorded in §8.14.9.

#### 8.14.6 Classification of remaining open decisions and evidence gates

The following classification resolves whether open items are current architecture blockers, release-one coverage gates or later implementation/technology decisions. An item being classified as an implementation gate does not mean it has been completed.

| Area | Open item | Classification | Required closure evidence / rule |
|---|---|---|---|
| Curriculum corpus — Aden and Sana'a | Named textbook editions, school years, grades 1–9, topic inventory and representative source fixtures; preliminary official portals identified in §8.14.8, but exact corpus files/editions not yet verified | **Genuine L2 coverage/evidence gate** | Build separate traceable track/edition maps and fixtures. Until then, do not claim complete curriculum coverage or final supported-notation/reaction/rule inventories. |
| C2 formula reference and grammar | Versioned element-symbol reference set; exact textbook-evidenced typography, charge placement, delimiter and notation variants | **C2 implementation-readiness gate, dependent on curriculum mapping** | Freeze a versioned reference set and grammar from the source corpus. Isotope/state/hydrate support remains conditional on explicit curriculum evidence. |
| C3 equation and redox coverage | Exact equation families, redox methods/media and supported reaction-condition/arrow forms | **Genuine L2 analytical-coverage gate** | Enumerate each supported class from the approved textbooks and bind it to C3-T/E5-I fixtures. Redox is in release-one scope, but this does not imply every theoretical redox method is supported. |
| C4 validation knowledge | Common-content rule inventory, authoritative source hierarchy, track/edition applicability and rule provenance | **Genuine F4 coverage/evidence gate** | Publish a versioned local rule inventory with source citations and applicability metadata; do not claim a validation rule is covered without a traceable rule/fixture. |
| C4 decision policy | Rule-conflict handling, teacher-facing Arabic labels, correction eligibility and any confidence scoring | **Specification gate for affected validation cases** | Preserve separate scientific status and severity. Define deterministic conflict handling and correction scope. Do not invent numeric confidence thresholds; if no defensible threshold is evidenced, use explicit categorical evidence states instead. |
| Shared typed contracts | Exact payload/API schemas, stable IDs, copy/paste relationships, atomic transaction grouping and stale-response/cancellation semantics | **Implementation integration contract gate** | Freeze versioned contracts with Document Core, E7, Command & History and C1–C4 before cross-component implementation is accepted. High-level ownership is approved; field names and transaction details remain open. |
| E1/E2 presentation | Inline-object units, baseline/measurement tolerances, wrapping and placement hand-off | **Integration implementation/acceptance gate** | Agree shared units and measurement fixtures with E1/E2; E5 supplies semantic bounds, not page coordinates or text shaping. |
| PDF & Print | Semantic formula/equation representation, font coverage and visual reference corpus | **L2 output integration gate** | Freeze semantic hand-off and representative Arabic/Latin formula/equation visual fixtures before output acceptance. No editor DOM/viewport dependency. |
| Offline knowledge updates | Local package format, version compatibility, update consent and rollback | **Implementation/release operations gate** | Define versioned local data lifecycle, safe rollback and no silent reinterpretation of authored content. Core authoring/validation must work offline after installation. |
| C1 interaction and accessibility | Exact surface layout, keyboard/toolbar shortcuts, accessibility affordances and specialist-surface details | **UX implementation gate** | Preserve the approved single-primary-editor model; verify keyboard, touch and assistive workflows without transferring E2/E7 ownership. |
| Performance and reference devices | Numeric budgets and named Android devices | **L3-P measurement gate** | Measure representative workloads first; freeze thresholds only from recorded baselines. Not a reason to invent performance targets in the specification. |
| Renderer/editor technology | Package/library/license choice and optional WebView | **Separate technology-evaluation gate** | Evaluate only against approved contracts, platform evidence, licensing and replaceability. No technology is selected or implied by this audit. |
| E3/E6 integrations | General mathematics or external asset workflow | **Conditional dependency gate** | Activate only for a separately approved release-one use case. E5-I16/E5-I15 are conditional and are not default L2 blockers. |

**Disposition:** The remaining genuine release-one coverage gates are the actual Aden/Sana'a curriculum corpus, the resulting C2/C3 supported-notation and equation-class matrices, and the C4 rule inventory/source mapping. They prevent claims of complete curriculum coverage until evidenced, but do not invalidate the approved C1–C4 ownership architecture, F1–F4 allocation or L1/L2/L3 boundaries. The other listed items are explicitly classified implementation, integration, UX, L3-P measurement or conditional technology gates. No implementation or execution success is implied.

#### 8.14.7 L3-P versus L3-A test-scope reconciliation

**Purpose:** Ensure L3 production-maturity gates harden only the approved current C1–C4 release-one capability. The historical L3-T suite includes cases for specialist domains that §8.0-K.4 explicitly leaves as separately governed L3-A candidates; those cases must not become implicit L3-P obligations.

| L3 test(s) | Current classification | L3-P applicability rule |
|---|---|---|
| T01–T03, T06–T08 | L3-P | Performance/scalability and stability fixtures use current formula, equation, validation and question workflows. |
| T04–T05 | L3-A candidate | Molecular-structure and apparatus editing performance is excluded unless those extensions are separately approved. |
| T09, T11–T13 | L3-P | Formula/reaction robustness and balancing apply to current C2/C3 scope and approved curriculum classes. |
| T10 | Conditional L3-P | Isotope, hydrate and state notation applies only where the named textbook corpus proves the notation is in scope; otherwise it is not a required fixture. |
| T14–T16 | L3-A candidate | Atom/bond graph and apparatus relationship validation are not current C1–C4 release-one domains. |
| T17–T18 | L3-A candidate | Advanced typed stoichiometric/quantitative calculation engine tests are outside current L3-P; current C3 balancing robustness remains covered by C3-T06…T13. |
| T19–T20, T23–T26 | L3-P | Rendering and layout fixtures cover current formulas/equations in Arabic/Latin question content. |
| T21–T22 | L3-A candidate | Molecular-structure and apparatus rendering are excluded unless separately approved. |
| T27, T29–T34 | L3-P with scope restriction | Save/restore, identity, history, recovery and migration fixtures use current formula/equation objects and shared question/document state only. |
| T28 | L3-P with scope restriction | Verify all current approved C1–C4 release-one object types; do not require legacy structures, apparatus or quantitative models. |
| T35–T38 | L3-P | Device, compatibility and offline tests use current L2 workflows and approved reference-device policy. |
| T39–T41 | L3-P with scope restriction | PDF/print/determinism fixtures cover formula/equation questions; specialist outputs are excluded. |
| T42–T44, T46–T48 | L3-P | Regression, element/rule updates, reference-data compatibility, migration, renderer isolation and diagnostics apply to current C1–C4. |
| T45 | Conditional L3-P / L3-A | A new subtype is tested only after its scope is approved; no unapproved L3-A subtype is a mandatory production-maturity gate. |

**Disposition:** The L3-P criterion matrix in §8.12 is interpreted using this classification. T04–T05, T14–T18 and T21–T22 are retained as L3-A test candidates, not L3-P exit gates. T10 and T45 are conditional as stated. T28 and T39–T41 are restricted to current release-one objects. This is a test-scope reconciliation, not approval of any L3-A extension and not evidence of L3 implementation or test execution.

#### 8.14.8 Preliminary official curriculum-source discovery — not yet a validated corpus

**Purpose:** Record authoritative discovery paths and distinguish evidence that a curriculum portal exists from evidence that the actual grade/track/edition textbook files have been retrieved and mapped. No curriculum topic, formula notation, reaction class or C4 rule is considered covered merely because a portal or book listing was found.

| Track/source | What the source establishes | What remains unverified |
|---|---|---|
| Sana'a — General Administration of E-Learning, Ministry of Education | Official portal advertises Yemeni curriculum textbooks from Grade 1 through Grade 3 secondary as PDF downloads: https://e-learning-moe.edu.ye/book.php. The Ministry's official channel identifies the portal and its books channel as its route for approved curricula; the books channel is described as Sana'a-linked. | Direct portal access timed out during this review. Individual PDF files, grade/subject inventory, edition/imprint, school-year applicability and all Grades 1–9 science/chemistry-relevant pages have not been downloaded or verified. |
| Sana'a — official 2025 curriculum announcement | Ministry educational-media announcement lists approved 2025 books from Grade 1 through Grade 3 secondary and points to the official books channel: https://t.me/yemeneducation2/42213. | Announcement/listing is not a content-level curriculum map. The underlying PDFs and their edition metadata must still be retrieved and inspected. |
| Aden — Ministry of Education (Aden) | Official ministry site: https://moe-ye.net/. Official Telegram channel identifies itself as the ministry's channel for the interim capital Aden: https://t.me/moeye2. A student-books page is indexed at https://www.moe-ye.net/كتب-الطالب. | The student-books page returned access denial in this review; a complete, downloadable grade-by-grade science textbook corpus and its edition/year identifiers were not verified. |
| Aden — official curriculum plan | Ministry of Education in Aden announced a 2023–2024 curriculum plan covering Grades 1–12 and all subjects: https://moe-ye.net/23399. | This confirms a dated curriculum-planning record, not the exact textbook PDF editions or the currently applicable Grade 1–9 science content. It must not be treated as the current textbook corpus. |
| Aden — official schoolbook distribution/printing records | The Aden ministry's official channels link schoolbook distribution and printing updates, including the 2025–2026 school year; these establish ongoing book production/distribution activity, not the content of individual science textbooks. | Exact titles, parts, editions, revision dates and content remain unverified until source files or physical copies are obtained. |
| Third-party discovery index — Acadex | Separate Sana'a and Aden catalogue selectors exist: https://acadex.alkawlani.com/books?region=sanaa and https://acadex.alkawlani.com/books?region=aden. The current Aden listing exposed only Grade 7 and Grade 8 pages; Grade 7 listed Science parts 1 and 2, while Grade 8 listed Science part 1. | This is not an issuing authority and is incomplete for the target Grades 1–9. Its linked PDF downloads returned 404 during this review. Use only as a discovery lead; do not accept it as source-of-truth or evidence of official edition coverage. |

**Source authority and acceptance rule:** Prefer the relevant Ministry/General Administration of Curricula source or an inspectable physical textbook bearing the issuing authority, title, grade, part, edition/printing year and approval marks. Third-party indexes may help locate candidate files but cannot establish authenticity or completeness. For each accepted source, record track, grade, subject, title, part, edition/printing year, school-year applicability, source URL or acquisition record, file checksum, page count, cover/imprint evidence and reviewer. Where Aden and Sana'a share a book, record the evidence that proves the shared edition; do not infer equivalence from matching titles alone.

**Current finding:** Official discovery paths have been identified for both tracks, but the exact source corpus is not yet available in a verified, inspectable form for this audit. The curriculum coverage gate therefore remains open. No actual Grade 1–9 coverage claim, formula-notation inventory, C3 equation/redox matrix or C4 rule inventory is approved by this source-discovery record.

**Historical disposition at source-discovery review (2026-11-29; superseded by §8.14.9):** E5 scope, dependency baseline, maturity classification and detailed C1–C4 specifications are owner-approved; the C2 specification and C2-T01…T17 expected outcomes were explicitly approved by the owner on 2026-11-29. The former C2-approval blocker and the F1–F4 allocation discrepancy are closed. The legacy D/T-series scope reconciliation is recorded in §8.14.5, remaining open decisions are classified in §8.14.6, and L3-P/L3-A test applicability is reconciled in §8.14.7. Official discovery paths for both tracks are recorded in §8.14.8, but the actual inspectable textbook corpus and fixtures are not yet verified. Final C2/C3 supported-content matrices, the C4 rule inventory/source map, and implementation/integration exit evidence therefore remain to be established. The E5 specification audit remains **OPEN — final traceability and evidence reconciliation pending**. Implementation and execution-evidence closure also remain **OPEN**, separately.

---


#### 8.14.9 Final C1–C4 / integration / maturity traceability closure — 2026-11-30

**Review basis:** This final pass uses the owner-approved controlling specifications in §8.0, the current-scope reconciliation in §8.14.5, the open-decision classification in §8.14.6, and the L3-P/L3-A scope reconciliation in §8.14.7. The review distinguishes specification traceability from curriculum-source acquisition and from implementation/test execution.

**A. Function-to-component-to-test traceability**

| Approved release-one function | Current owner | Primary component acceptance suite | Required integration suite | Traceability disposition |
|---|---|---|---|---|
| F1 — Chemistry question authoring | C1 — Chemical Editor / authoring orchestration | C1-T01…C1-T15 | E5-I01…I14, I17…I20 as applicable to authoring, editing, validation display, teacher decisions, lifecycle, output, curriculum and recovery | Mapped; C1 remains the sole chemistry authoring orchestrator while E2/E7 retain text and question ownership. |
| F2 — Formula and symbol authoring | C2 — Formula Processor | C2-T01…C2-T17 | E5-I01, I03, I06, I13…I14, I17…I20 as applicable | Mapped; formula structure, counts, groups and ionic charges remain C2-owned. |
| F3 — Equation and reaction authoring | C3 — Equation Processor | C3-T01…C3-T20 | E5-I02…I03, I06, I10…I14, I17…I20 as applicable | Mapped; reaction structure, conservation and coefficient-only balancing remain C3-owned. |
| F4 — Scientific validation | C4 — Validation Engine | C4-T01…C4-T20 | E5-I06…I09, I13, I17…I20 as applicable | Mapped; scientific status, severity, provenance and teacher-intent decisions remain distinct and C4-owned. |
| Cross-cutting authoring/lifecycle/integration | C1–C4 with shared application services | Applicable C1–C4 suites; no substitute suite is created | E5-I01…I14 and I17…I20 | Mapped to shared contracts; Document Core, Command & History, Persistence, E1/E2/E7 and PDF & Print retain their approved authorities. |
| Conditional external integrations | E6 / E3, only when separately approved use cases require them | No default C1–C4 component-suite expansion | E5-I15 (E6) and E5-I16 (E3) | Conditional, not default release-one blockers. |

**B. Maturity-level traceability**

| Approved level | Controlling definition | Specification/test mapping | Closure boundary |
|---|---|---|---|
| L1 — Integrated foundation | §8.0-K.2 | C1–C4 typed-source, authoring, parsing, equation, validation and recovery contracts; applicable C1–C4 acceptance cases; E5-I01…I13, I18…I20 as applicable to the minimum integrated path | Requires agreed contracts and executable acceptance fixtures for the minimum safe/recoverable workflow. This is a specification/implementation gate distinction; no execution pass is asserted. |
| L2 — Complete release-one capability | §8.0-K.3 | All approved F1–F4 functions; complete applicable C1-T01…T15, C2-T01…T17, C3-T01…T20 and C4-T01…T20 suites; applicable E5-I01…I14 and I17…I20; current-scope legacy support only as restricted by §8.14.5 | No current F1–F4 function is deferred. Both Aden and Sana'a Grades 1–9 content coverage, named editions/years, supported-notation/reaction matrices and C4 rule provenance remain explicit L2 evidence gates. |
| L3-P — Production maturity | §8.0-K.4 and §8.14.7 | E5-L3-T01…T48 only within the reconciled L3-P applicability; regression against current C1–C4 L2 behavior | Hardens L2 using measured device/performance, recovery, compatibility, diagnostics and output evidence. Numeric budgets await measured baselines. |
| L3-A — Separately governed extensions | §8.0-K.4 and §8.14.7 | No automatic current-release test allocation | Molecular-structure editors, apparatus/experiment-diagram editors and advanced typed quantitative chemistry remain outside current F1–F4 and require separate scope approval. |

**C. E5-I01…I20 integration disposition**

- **Current release-one integration specifications:** E5-I01…I14 and E5-I17…I20. Their applicability is limited to the approved F1–F4 formula/equation/question workflows and the mandatory shared-service contracts.
- **Conditional integration specifications:** E5-I15 applies only when an approved E6 external-asset use case exists; E5-I16 applies only when an approved E3 general-mathematics use case exists. Neither is a default L2 blocker in the absence of that use case.
- **No execution inference:** All E5-I cases remain specified acceptance cases until executable fixtures, implementation commits and actual run evidence are recorded.

**D. Curriculum research versus specification closure**

The actual inspectable Aden/Sana'a textbook corpus has not yet been verified. The resulting exact notation inventory, C3 equation/redox class matrix and C4 common-content rule inventory therefore remain open. Under the approved parallel-work principle, these are **L2 curriculum-coverage and implementation-evidence gates**, not blockers to closing the already approved C1–C4 architecture and specification traceability. The requirements remain explicit:
1. Map both Aden and Sana'a tracks for Grades 1–9 against named textbook editions and applicable school years.
2. Bind each in-scope formula notation and equation/reaction class to a source reference and representative fixture.
3. Bind each C4 rule to an authoritative source, version, applicability context and expected finding fixture.
4. Keep uncertain, unavailable or unsupported content authorable and explicitly classified; do not claim complete coverage until the evidence exists.
5. Continue this research only within the currently authorized Phase 2 planning/audit scope or a later explicitly authorized E5 implementation phase; this register does not authorize implementation. Do not represent the corpus as complete.

**E. Final disposition**

The final specification-level traceability review found no unresolved ownership conflict, F1–F4 allocation discrepancy, component-suite identity gap, integration-suite ownership conflict, or L1/L2/L3 scope contradiction that prevents specification-audit closure. The previously identified C2 approval blocker, F1–F4 allocation discrepancy, legacy L1/L2 taxonomy ambiguity and L3-P/L3-A test-scope ambiguity are reconciled in the controlling sections cited above.

**Disposition: CLOSED — specification audit only.**

- **E5 functional specification audit:** CLOSED as of 2026-11-30.
- **Implementation:** OPEN; no implementation completion is asserted.
- **Executable test authoring/execution, CI and Android/device/PDF/print evidence:** OPEN and unverified.
- **L2 curriculum coverage evidence:** OPEN; actual source corpus, topic fixtures, C2/C3 supported-content matrices and C4 rule/source inventory remain required before L2 coverage acceptance. Their completion belongs to a later explicitly authorized implementation/evidence phase, not this Phase 2 planning record.
- **Technology selection and measured performance budgets:** OPEN under their separately classified evaluation/measurement gates.
- **Engine transition:** No transition to E6 is made or authorized by this closure record. E5 remains the sole active engine-audit work until the user explicitly confirms E5 closure and authorizes the next engine. This record does **not** authorize E5/E6 implementation, Phase 2.5, Phase 3, or any phase-boundary change.

This closure is specification-level only. It does not claim that code has been implemented, tests have been authored or run, CI has passed, curriculum coverage is complete, or any device/PDF/print output has been verified.

### 8.13 Historical E5 cross-level consistency snapshot — superseded by §8.0-K

**Status:** This table preserves the former C1–C6 maturity allocation for audit history only. It is not a current architecture or release-one scope matrix. The owner-approved C1–C4 architecture and L1/L2/L3 boundaries in §8.0-K control wherever the old rows conflict; molecular structures, apparatus/diagrams and advanced quantitative chemistry remain separately governed L3-A candidates, not automatic L2 capabilities.

| Historical concern | Historical L1 | Historical L2 | Historical L3-P |
|---|---|---|---|
| C1 formulas | Typed model and invariants | Complete curriculum formula authoring/validation | Large/compound formula robustness |
| C2 reactions | Reaction model and validation boundaries | Editing, balancing and teacher-intent preservation | Complex reaction robustness |
| C3 structures | Atom/bond/connectivity model | Editable validated 2D structures | Complex 2D stability and future 3D extension readiness |
| C4 diagrams | Structured component/connector model | Editable apparatus and diagrams | Composite apparatus scale and relationship robustness |
| C5 quantitative | Quantity/unit model and service boundaries | Curriculum calculations and reference-verified results | Numerical edge cases and reference-data maturity |
| C6 authoring | Typed embedding/integration contracts | Full question authoring and output lifecycle | Large-document performance and fidelity |
| Persistence | Schema, round-trip and Core contracts | Operational save/restore/migration | Large/legacy document compatibility |
| Presentation | Canonical source/render separation | Correct preview, layout and output | Fidelity, scale and resource stability |
| Offline/curriculum | Architecture and metadata foundation | Operational local workflows and target curriculum coverage | Production hardening and safe updates |

**Consistency findings:** No current-curriculum function may be deferred from L2 to L3; L3-P hardens L2 rather than replacing it; operational 3D/simulation/specialist analysis remain separate L3-A options; L1 approval does not imply L2/L3 approval; specified tests are not execution evidence; and no renderer/library/CAS/WebView choice is made here. Flutter remains the application foundation and E5 does not acquire page, text, math, asset, question, document, persistence or PDF ownership.

**Historical audit-status snapshot (2026-11-29; superseded by §8.14):** The register contains individual working procedures for L2-T01…T70, L2 criterion/domain/cross-cutting traceability, an operational L2 exit gate and L3-C01…C16 to L3-T01…T48 mapping. L2 descriptions are an owner-approved engineering elaboration of the previously grouped test ranges, not recovered historical worksheet text. The detailed L2 specification and L3-P proposal are owner-approved; no implementation, execution, CI, device, PDF or print pass is claimed. The earlier statement that the E5 functional specification audit was CLOSED is a historical snapshot from the former six-domain design. The subsequent final C1–C4/E5-I01…I20/L1–L2–L3 specification traceability closure is recorded in §8.14.9 (2026-11-30). Implementation and execution-evidence closure remain OPEN separately.



#### 8.14.10 Bounded E5 renderer PoC — CI execution and artifact evidence — 2026-11-30

**Evidence source:** GitHub Actions workflow [E5 Renderer PoC run 46346332442](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442), branch `phase-2-engine-map`, exact source commit `122e35df7ee2601ebffe4bdb41799e4f5be2b345`, workflow `.github/workflows/e5-renderer-poc.yml`, job `verify` (ID `141609386456`).

**CI result:** Workflow and job completed with conclusion **success**. The following bounded PoC steps each completed successfully:
- Flutter stable environment resolved as **3.50.1**.
- Isolated PoC dependency resolution.
- Chemistry renderer corpus: **20 tests passed**.
- Android scaffold generation.
- Android release APK build: `build/app/outputs/flutter-apk/app-release.apk`, reported size **63.4 MB**.
- **PoC APK artifact upload: SUCCESS — CLOSED for this run.**

**Uploaded artifact record:**
- Name: `e5-renderer-poc-apk`
- Artifact ID: `15344701061`
- Compressed artifact size: **31,281,151 bytes**
- SHA-256 digest: `32dbf7ee4e006e9ad2df3c448759e21fa4c6da3d66a73d24a42e2bbde4ad0ce8`
- Created: 2026-11-30 03:25:19 UTC
- Expiry: 2027-02-28 03:19:24 UTC
- [Download artifact from the GitHub Actions run](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442/artifacts/15344701061)

**Warning observed:** The build log reports `Caught exception: Already watching path: .../poc/e5_renderer/android`. It did not fail scaffold generation, APK build, artifact upload, or the overall job. Record it for awareness; it is not a failed gate in this run.

**Exact closure boundary:** The CI sub-gate **“PoC Android release APK build and artifact upload” is PASSED/CLOSED** for this exact run and commit. Do not leave artifact upload itself marked open for run 46346332442. This closure is specific to the isolated renderer PoC artifact; it does not close or replace the separate product/release APK, signing, distribution, or remote-update gates.

**What this evidence proves:** isolated dependency resolution, execution of the 20-test renderer PoC corpus in CI, Android scaffold generation, successful Android release APK compilation, and successful publication of the resulting PoC artifact.

**What it does not prove:** physical-device installation/launch or visual acceptance; Arabic/RTL visual fidelity on target devices; runtime performance or memory behavior; offline behavior under real network isolation; PDF/export/print parity; integration with the main application; production adoption of `val_latex_flutter`; completion of C1–C4 or E5-I01…I20 production acceptance suites; or closure of E5 implementation and curriculum-coverage gates. The test count above belongs only to the bounded renderer PoC corpus and must not be represented as 20 production E5 acceptance tests.

**Phase boundary:** This is bounded Phase 2 technology/renderer feasibility evidence. It does not start Phase 3, authorize production implementation, select a production renderer, or change the approved phase roadmap. The renderer decision remains open pending the remaining Phase 2 evaluation criteria and evidence.



# 9. E6 — Assets Engine

**Audit status:** Detailed functional audit drafted from the approved lifecycle decision and current-source review; owner review of the proposed L1/L2/L3 boundaries remains pending. This is a Phase 2 specification/audit record only. No production implementation, schema migration, dependency adoption, or test pass is authorized or claimed.

**Controlling architecture decision:** The owner-approved “Assets Engine — approved image lifecycle decision” dated 2026-11-19 in the historical research record, §46, remains controlling. It adopts a managed, ID-based asset lifecycle and explicitly supersedes path-only asset identity as the target architecture.

**Current research authority:** The E6 research in UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md, dated 2026-11-28, reconciles that decision against the current production source and records the current implementation gaps. The historical repository Xhdkxnnd/exam-editor-pro is consulted as a read-only historical reference; all current work and any subsequent edits belong to mmnmmn3232-stack/exam-editor-pro-build, branch phase-2-engine-map.

**Phase boundary:** This audit defines E6 responsibilities, contracts, levels, dependencies and acceptance evidence. It does not begin Phase 3 implementation or alter production behavior.

## 9.0 Authority, source hierarchy and interpretation

1. The owner-approved 2026-11-19 lifecycle decision in PHASE-2_ENGINE_MAP_RESEARCH.md §46 controls E6 asset identity, intake, validation, managed storage, metadata, references, backup/restore, deletion safeguards and recovery.
2. UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md §“Phase 2 — Assets Engine (E6) Research” is the current source-level reconciliation. Its verified implementation findings are observations about the existing application, not approvals of the existing path-based design.
3. PROJECT_HANDOFF_AND_CONTINUITY.md §4.2 records the approved storage responsibility split: application data/database under Android/data, and media assets plus backup/restore files under Android/media. Platform/scoped-storage feasibility and exact directory mechanics remain implementation gates; this audit does not invent a concrete path or bypass Android storage rules.
4. PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md §3 records the teacher-requested image-editing interaction as a Phase 2 architecture requirement and a Phase 3 implementation work package after E6 and related contracts stabilize.
5. The historical repository is evidence of prior decisions and research only. It is not the working target, and no changes are to be made there.

**Interpretation rules:**
- A stable Asset ID is the document-facing identity. A filename, picker URI, temporary cache path or current managed-file path is not identity.
- Asset identity is distinct from document ID, page/element ID and question ID.
- E6 owns the lifecycle and resolution of asset bytes/metadata. Document Core remains the authority for canonical document state and accepted document mutations.
- An authored or historically passing in-memory PoC is not proof of Android filesystem lifecycle, backup/restore, device portability or production integration.
- The engine maturity levels below are proposed capability boundaries for owner review. They are not yet owner-approved. They must not be confused with the separate Level 1 / Level 2 legacy architectural-impact and feature-parity review checkpoints.

## 9.1 Engine identity and responsibility

E6 is a **content-resource lifecycle engine**. It manages the identity, acquisition, validation, durable storage, metadata, resolution, variants, portability, recovery and reference lifecycle of images and other explicitly supported external or generated media resources used by exam content.

**E6 owns:**
- Acquisition adapters for gallery, camera and supported file sources.
- Recovery of interrupted Android picker operations, including lost-result recovery.
- Validation of file readability, supported type/MIME, byte size, pixel dimensions and decodability.
- Copying accepted bytes into managed durable application media storage.
- Stable Asset IDs and the asset metadata catalog/registry.
- Safe internal filenames and relative managed-storage locations.
- Original and derived asset relationships where image processing creates a new variant.
- Optional pixel-level image operations such as crop, rotate, flip, resize and evidence-driven optimization, behind a replaceable service boundary.
- Central asset resolution with explicit available, missing and corrupt states.
- Reference tracking, safe deletion, orphan detection and recovery.
- Asset manifest/byte provision to shared Backup/Restore for referenced resources.
- Offline access to locally managed assets.

**E6 does not own:**
- Canonical document state, document schema authority or document commits.
- Page-space coordinates, object placement, selection, hit testing, viewport transforms or page layout.
- Image drawing/rendering or presentation chrome.
- Question identity, question structure, grouping, ordering, marks, numbering or page flow.
- Text, mathematics, chemistry or geometry semantics.
- PDF parsing, page extraction/rasterization policy, PDF composition or print orchestration.
- The overall backup archive workflow or database transaction policy.

A crop/rotate operation that changes image pixels or creates an image variant is an E6 capability. Moving/resizing an image object on the exam page is E1 placement/presentation behavior. The two must not be conflated.

## 9.2 Verified current implementation baseline

The following findings are source-level observations recorded in UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md. They do not establish device behavior beyond the inspected code.

### 9.2.1 Bundled application resources
- The official exam template and default school logo are declared in the Flutter asset bundle and rendered through Image.asset.
- These package resources are not user-imported document assets and must not be inserted into the user asset registry merely because they are images. Their lifecycle remains controlled by the application package/build.

### 9.2.2 Custom school logo
- The current editor selects a logo from the gallery, copies it to the application documents area under ProfessionalExamEditor/Branding, and stores an absolute path in ExamSheetSettings.logoPath.
- The destination uses a shared fixed basename. Different exams can therefore retain paths that resolve to the same physical file; replacing one logo can overwrite the file another exam references. This is a confirmed source-level cross-document aliasing risk.
- The same custom logo can be used as a watermark. The default bundled logo is used when the custom path is absent or cannot be loaded.
- The inspected flow does not establish camera selection, lost-picker recovery, general page-image import, crop/rotate editing or asset metadata registration.

### 9.2.3 Page images and imported PDF backgrounds
- The renderer contains an ExamElement image branch that reads a file path from generic element content. The inspected production source does not establish a connected general image-picker-to-page-element creation workflow; rendering code alone is not proof of a usable insertion flow.
- The implemented imported-PDF path copies the source PDF, rasterizes pages to PNG and stores generated page-image paths in pdf_background elements. This is a PDF import workflow that produces E6-managed resources; PDF selection, parsing, page extraction and rasterization remain PDF & Print responsibilities.
- The existing three-page generic PDF import limit is a legacy PDF-import behavior, not an E6 asset-engine limit.

### 9.2.4 Backup and embedded-project portability
- BackupService exports image and pdf_background bytes by reading files and embedding a backup-image|filename|base64 payload; it separately handles the custom logo.
- Restore writes image bytes into application-managed folders and rewrites document paths before saving through ExamDatabase.
- The PDF embedded-project path also packages image/pdf_background bytes and the custom logo, then restores files under a per-import directory and rewrites paths.
- These are useful existing portability mechanisms, but the document-facing identity remains path-based. They do not constitute the approved stable-ID registry.
- The inspected backup behavior is not uniformly failure-safe: missing page image files can fail backup export, while a missing logo may be omitted; embedded-project packaging may skip absent files and leave a stale path in the serialized content. These are source-level risks requiring explicit tests and safe behavior.

### 9.2.5 Current-state conclusion
The current application has distributed asset-related behavior across the editor, model, template renderer, backup service and PDF import/export path. It has no production asset catalog, stable asset ID or centralized resolver in the inspected source. The current ExamElement.content and ExamSheetSettings.logoPath path strings are compatibility inputs to migrate through an explicit adapter, not the target identity model.

## 9.3 Required functional invariants

The following requirements derive from the approved lifecycle decision and current E6 research.

1. **Stable identity:** every managed asset receives a generated stable ID independent of source filename, picker URI, temporary path and managed path. Moving or renaming the managed file must not change the ID.
2. **Separate identities:** an asset ID is not an element ID or question ID. Multiple document elements may reference one asset where sharing is intended; one question may reference multiple assets if E7's content model permits it. E7 owns question-level cardinality and ordering.
3. **Managed bytes:** accepted asset bytes are copied into durable app-managed media storage. Cache/picker paths are acquisition inputs only and must not survive as canonical document references.
4. **Metadata:** the catalog records at least stable ID, relative managed path, MIME/type, dimensions, byte length, checksum/integrity value, import/creation source and optional original/derived-variant relationships.
5. **Acquisition recovery:** gallery, camera and supported file intake use a common validation/import pipeline. Android lost picker data is recovered at startup and passed through that same pipeline. User cancellation is not treated as a corrupt-file error.
6. **Validation:** unreadable, unsupported, malformed, oversized or dimension-invalid files are rejected or surfaced with a recoverable explanation; they must not crash the editor or create a canonical reference.
7. **Safe import order:** validate candidate bytes; write to a managed staging/durable location; verify the written bytes; register metadata; then request a Document Core mutation that adds the stable reference. On failure, rollback or safely clean unreferenced staged data. Never commit a dangling reference.
8. **Central resolution:** consumers resolve Asset IDs through E6. Resolution returns a typed state such as available, missing or corrupt; a renderer must not silently fabricate a resource or crash when resolution fails.
9. **Reference-aware deletion:** an asset may be physically deleted only after checking all relevant references, including documents, reusable content, active operations and undo/redo history that can restore a reference. Uncertain reference state blocks deletion.
10. **Original/derived integrity:** transformations must have explicit original/derived semantics. A derived variant must not silently destroy the only recoverable original unless a separately approved destructive-edit policy allows it.
11. **Quality preservation:** compression, downscaling or format conversion is optional and evidence-driven. Preserve diagrams, small labels, transparency and print clarity; record variant metadata and avoid unintended upscaling.
12. **Portable backup:** the package includes metadata and bytes for assets actually referenced by the exported document/package, including relevant page backgrounds and custom branding references. It must not depend on the source device's absolute paths.
13. **Safe restore:** validate the complete manifest and asset bytes before committing restored document references. Preserve stable IDs across device migration; use staging/rollback so a failed restore cannot corrupt an existing valid document or leave partial references.
14. **Integrity and deduplication:** checksum verification is required for integrity. Content-based deduplication is optional and may be used only if reference semantics remain correct; checksum must not replace stable identity.
15. **Offline operation:** locally stored assets remain resolvable without network access. Remote URLs are not a substitute for managed local bytes in the offline exam workflow.
16. **Storage ownership:** respect the approved Android/data versus Android/media responsibility split in the continuity handoff, subject to verified Android storage/API constraints. Do not silently revert the target architecture to the current documents-directory path arrangement.
17. **Bundled-resource separation:** app-bundled template/default-logo resources remain distinct from user-managed assets, unless a later explicit requirement promotes a resource into a document-owned asset.

## 9.4 Cross-engine and shared-system ownership

| Boundary | E6 responsibility | Other owner responsibility | Required contract |
|---|---|---|---|
| E6 ↔ E1 Page & Canvas | Supply a resolved image resource by stable reference; report missing/corrupt state | E1 owns page coordinates, placement, object bounds, selection, movement, resize, viewport and drawing | Placement mutations reference Asset IDs; E1 never stores a temporary picker path or deletes asset bytes |
| E6 ↔ E2 Text | Supply optional image resources referenced by text content where supported | E2 owns text, spans, shaping, cursor and text editing | Text source/structure remains E2-owned; image bytes and lifecycle remain E6-owned |
| E6 ↔ E3 Mathematics & Matrix | Supply optional referenced media | E3 owns math/matrix semantics and editor state | A raster illustration is an asset, not a replacement for structured math |
| E6 ↔ E4 Geometry | Supply raster references used alongside diagrams | E4 owns editable geometric primitives, measurements and constraints | Editable geometry remains E4 data; imported raster illustrations remain E6 assets |
| E6 ↔ E5 Chemistry | Supply optional referenced images/diagrams | E5 owns chemical notation, structures and scientific semantics | A diagram image does not transfer chemical semantics or validation to E6 |
| E6 ↔ E7 Exam & Question | Resolve and preserve asset references attached to question content | E7 owns question identity, content structure, ordering, marks, numbering and page flow | Question movement/reorder preserves every asset reference; E7 decides allowed reference count/order |
| E6 ↔ Document Core | Own asset bytes and asset metadata; expose stable references/resolution | Document Core owns canonical document state, schema, element IDs, revision acceptance and document mutations | Document stores stable Asset references, not absolute paths as sole identity; E6 is not a second document database |
| E6 ↔ Command & History | Provide safe asset staging/retention needed by accepted mutations and undo/redo | Command & History owns logical mutation, command grouping, undo/redo and coalescing | Preview/cancel does not create permanent document references; undo must not lose bytes needed to restore a reference |
| E6 ↔ Persistence | Provide managed file/registry operations and integrity metadata | Persistence owns database transactions, document snapshot storage, autosave and recovery | Cross-store failure handling must prevent document references to unregistered or absent bytes |
| E6 ↔ Backup/Restore | Supply manifest, metadata and bytes for referenced assets; resolve restored IDs | Shared Backup/Restore owns archive format, package orchestration and document recovery policy | Validate/stage assets before committing document references; no partial restore |
| E6 ↔ PDF & Print | Supply resolved image bytes and lifecycle for generated raster page assets | PDF & Print owns PDF import, parsing, rasterization, composition, page geometry, output and printing | PDF output consumes resolved assets; E6 does not become the PDF renderer or page extractor |

### 9.4.1 Teacher-requested image-editing interaction

The dedicated image-editing mode is a cross-engine workflow, not an E6-only feature:
- E6 supplies the original asset, safe derived variants and pixel-level crop/rotate/flip operations where required.
- E1 owns page-space placement, transform geometry and interaction/presentation state.
- E7 owns the question context and question-content relationship.
- The workflow must allow explicit entry into image edit mode, resize/reposition within the question field, confirmation/exit, return to text editing, and protection against accidental image movement until the user explicitly re-enters edit mode.
- The implementation schedule places this user-facing work package in Phase 3 after E6 and related contracts stabilize. Phase 2 defines the ownership and data contracts only.

## 9.5 Canonical dependency and lifecycle flow

1. A platform adapter acquires a candidate from gallery, camera or supported files.
2. On Android startup, pending/lost picker data is recovered and routed through the same intake pipeline.
3. E6 validates the candidate and rejects or safely reports unsupported/corrupt/oversized data.
4. E6 copies accepted bytes into managed staging storage and verifies the result.
5. E6 generates a stable Asset ID and registers metadata/variant relationships.
6. The content owner (E1 placement, E7 question content, or another supported engine) requests a typed document mutation containing the Asset reference.
7. Document Core validates and accepts the canonical document mutation; Command & History records the logical change; Persistence saves the accepted document state.
8. E1 and output consumers resolve the Asset ID through E6 and render the bytes.
9. Backup/Restore asks E6 for the manifest and bytes of referenced assets, validates them, restores them under managed storage and preserves stable IDs before committing the restored document.
10. E6 performs conservative orphan cleanup only after reference and history checks; failed or cancelled operations clean up staged resources safely.

This flow separates asset identity, document identity, question semantics, visual placement and file bytes. No engine may bypass the shared mutation boundary by directly writing unrelated engine state.

## 9.6 Initial L1/L2/L3 draft — superseded by §9.11

**Historical review note:** This was the first-pass E6 level decomposition. Its original allocation is retained for traceability, but the controlling current recommendation is the reconciled review in §9.11. The §9.11 recommendation remains pending explicit owner approval. No current-release capability may be silently deferred from L2 to L3.

### 9.6.1 L1 — Integrated asset foundation

L1 must establish a real, end-to-end, safe asset lifecycle rather than an in-memory registry demonstration.

| Domain | Minimum capability | Exit evidence |
|---|---|---|
| Stable identity and catalog | Product-owned Asset ID; metadata catalog; ID/path separation; duplicate-ID rejection | Contract/schema and stable-ID/metadata fixtures |
| Intake | Gallery, camera and supported file acquisition through one pipeline; Android interrupted-picker recovery | Source-specific intake tests and lost-result recovery evidence |
| Validation | Readability, MIME/type, byte size, dimensions and decode validation | Valid/invalid/corrupt/oversized corpus with deterministic outcomes |
| Durable storage | Managed app media storage, safe filenames, staging and verified writes | Cache cleanup/restart tests; no canonical temporary paths |
| Resolution | Central resolver with available/missing/corrupt states | Resolution and recoverable-placeholder tests |
| References | Document elements/questions store stable IDs; safe multi-reference behavior | Save/reopen, shared-reference and no-dangling-reference tests |
| Mutation safety | Import/cancel/failure and undo/redo do not leave invalid references or prematurely delete bytes | Command/history and failure-injection tests |
| Portability | Backup manifest and bytes for referenced assets; restore preserves IDs and validates before commit | Export/import round-trip and failed-restore rollback tests |
| Offline baseline | Existing assets resolve without network access | Offline save/reopen/render test |
| Ownership boundaries | E1/E7/Document Core/Command & History/Persistence/Backup/Restore contracts are explicit | Cross-engine contract review and traceability |

**L1 exit gate:** A supported image can be acquired, validated, durably stored, assigned a stable ID, referenced by a canonical document mutation, resolved after restart, exported and restored with the same ID, and safely handled when missing or corrupt. No canonical reference depends on a temporary or absolute device path. Import/restore failure cannot leave a dangling reference or damage an existing valid document. Every row has executable acceptance fixtures; authored-only tests do not close the gate.

### 9.6.2 L2 — Complete release-one asset capability

L2 includes all L1 guarantees and completes the approved release-one teacher-facing asset workflows:
1. Complete gallery, camera and supported-file intake with permission/cancellation/error handling and interrupted-picker recovery on representative Android versions.
2. Complete asset lifecycle for page images, question-attached images, custom branding and generated PDF page-image resources, while keeping bundled application resources separate.
3. Complete image replacement and supported pixel-level editing operations (crop, rotate, flip, resize/aspect-ratio handling and optional optimization) with explicit original/derived semantics and preserved print quality.
4. Complete integration with E1 placement and the E7 question model, including preservation of references when questions or content are moved, reordered, copied or restored.
5. Complete the dedicated image-editing interaction contract across E6/E1/E7: explicit entry/confirmation, edit/transform, exit/lock and prevention of accidental movement in ordinary text-editing mode.
6. Complete reference-aware deletion and cleanup across multiple documents, reusable content, in-progress operations and undo/redo history.
7. Complete backup/export/restore portability for all referenced asset categories, including branding and imported PDF page images, with deterministic handling of duplicates, missing/corrupt files and restore conflicts.
8. Complete preview/PDF/print integration for orientation, alpha/transparency, resolution, image quality, multi-page consistency and bounded memory behavior.
9. Complete offline operation and save/close/reopen workflows for all release-one asset types.
10. Pass the applicable E6 L2 acceptance suite in CI and record separate Android-device, backup/restore, PDF and physical-print evidence. A successful generic CI run or APK build alone does not close these gates.

**L2 exit gate:** No approved release-one asset workflow is deferred to L3. Every asset reference survives the required edit, move/reorder, save/reopen, backup/restore and output paths without identity loss or unintended deletion. All applicable executable tests pass; representative Android, PDF and print evidence is recorded separately; no critical/high-severity data-loss or asset-corruption defect remains.

### 9.6.3 L3 — Production maturity and separately governed extensions

L3 hardens the complete L2 capability; it is not a place to defer required release-one behavior.

| Area | L3 production maturity | Evidence expectation |
|---|---|---|
| Scale and performance | Large/high-resolution images, many references, multi-page exams and large backup archives | Reproducible CPU, memory, latency, storage and APK measurements on named devices |
| Reliability | Process death during import/restore, disk-full, permission revocation, partial writes and corrupted files | Fault-injection and recovery tests proving canonical document integrity |
| Storage/migration | Storage-root changes, schema/catalog version evolution and old path-based document adapters | Versioned migration matrix and non-destructive legacy fixtures |
| Integrity | Checksum verification, duplicate/collision handling and repair/relink workflows | Corruption/duplicate corpus and deterministic recovery evidence |
| Lifecycle safety | Concurrent references, undo/redo retention, cleanup races and interrupted operations | Repeated concurrency/failure tests; no live reference deletion |
| Compatibility | Android versions, OEM picker behavior, scoped storage and backup destinations | Device/OS matrix and permission/recovery evidence |
| Output quality | Difficult image orientation, alpha, fine text/diagrams and printer variation | Visual regression plus PDF/physical-print comparison |
| Supportability | Clear diagnostics for missing/corrupt assets without exposing private file contents | Reviewed error taxonomy and privacy-safe diagnostic evidence |

**L3-A candidates, not approved by this audit:** document scanning/perspective correction, OCR, cloud asset sync/sharing, remote media libraries, AI image processing, video/audio assets and other advanced media classes. Each requires a separate product-scope decision, ownership review, security/privacy assessment and acceptance specification. They are not implied by E6's name.

**L3 exit gate:** L2 remains fully passing while approved performance, reliability, compatibility, migration and recovery targets are met. L3-A candidates are assessed independently and are not automatic commitments.

## 9.7 Acceptance-test specification and evidence mapping

The following IDs define required acceptance coverage. They are specifications, not claims that tests have been authored or executed, except where the historical PoC evidence is explicitly identified.

### 9.7.1 L1 acceptance tests

| Test ID | Scenario | Required expected result |
|---|---|---|
| E6-L1-T01 | Create an asset from gallery, camera and supported file input | Each source enters the same validation/managed-import pipeline and returns a stable Asset ID |
| E6-L1-T02 | Android activity interruption during picker operation | Lost picker result is recovered at startup and processed once; no silent loss or duplicate registration |
| E6-L1-T03 | Unsupported type, corrupt image, unreadable file, excessive bytes/dimensions | Safe rejection or explicit recoverable status; no crash and no canonical reference |
| E6-L1-T04 | Import from a temporary picker/cache path | Bytes are copied to managed durable storage; temporary path is not persisted as identity |
| E6-L1-T05 | Rename/move the managed file while preserving catalog metadata | Asset ID remains stable; resolver uses updated managed metadata |
| E6-L1-T06 | Duplicate Asset ID in catalog/manifest | Duplicate identity is rejected or handled by an explicit approved collision policy; no silent overwrite |
| E6-L1-T07 | Save, close, process restart and reopen | Stable references resolve to the same asset bytes after restart |
| E6-L1-T08 | Delete or replace an image referenced by multiple elements/documents | Live references remain valid; physical deletion is blocked until all relevant references/history are cleared |
| E6-L1-T09 | Resolve unknown, missing and corrupt Asset IDs | Resolver returns distinct explicit states; consumer shows recoverable feedback/placeholder |
| E6-L1-T10 | Export a document with referenced and unreferenced assets | Package includes required referenced assets and metadata; unrelated orphan bytes are not silently included |
| E6-L1-T11 | Restore on a different storage root/device path | Stable Asset IDs and document references survive; no dependency on source absolute paths |
| E6-L1-T12 | Corrupt or interrupt restore during asset write | Existing valid document remains intact; no committed dangling reference; staged files are safely rolled back or recoverable |
| E6-L1-T13 | Offline reopen/render of restored assets | All restored local assets resolve without network access |
| E6-L1-T14 | Cancel import or fail before Document Core acceptance | No permanent document reference is created; staged bytes are safely cleaned or quarantined |

### 9.7.2 L2 acceptance tests

| Test ID | Scenario | Required expected result |
|---|---|---|
| E6-L2-T01 | Apply each pixel-edit operation that has an explicit owner-approved release-one scope entry | Each approved operation produces the specified derived output without silently destroying original bytes; page placement geometry remains E1-owned. Crop, rotate, flip and resize are examples, not an approved mandatory set unless individually confirmed |
| E6-L2-T02 | Edit a derived variant repeatedly | Original/derived relationships remain explicit; no unintended cumulative quality loss or original destruction |
| E6-L2-T03 | Replace an image used in one question | Only the intended reference changes; other questions/documents remain unchanged |
| E6-L2-T04 | Exercise the dedicated image-edit interaction only after its cross-engine workflow contract is approved | Entry/exit, confirmation, lock and return-to-text behavior match that approved contract; this test does not invent unapproved UI details |
| E6-L2-T05 | Move/swap/reorder a question containing images | E7 preserves question and asset relationships; E6 references remain resolvable; no orphaning |
| E6-L2-T06 | Share one asset across multiple elements/documents | Each reference resolves consistently; deleting one use does not delete bytes still in use |
| E6-L2-T07 | Export/restore custom logo and PDF page backgrounds | All referenced categories restore correctly with stable identity; no fixed-basename cross-document overwrite |
| E6-L2-T08 | Render images through preview and PDF/print | Orientation, transparency, resolution and quality remain within approved tolerances |
| E6-L2-T09 | Import large images on representative devices | UI remains responsive; memory behavior and any background processing meet measured budgets |
| E6-L2-T10 | Offline editing, replacement, save/reopen and backup | Core asset workflows remain available without network dependency |

### 9.7.3 L3 acceptance tests

| Test ID | Scenario | Required expected result |
|---|---|---|
| E6-L3-T01 | Large multi-page exam with many/high-resolution assets | Measured memory, latency and storage remain within owner-approved budgets |
| E6-L3-T02 | Process termination during import, transform or restore | Recovery is deterministic; document state remains valid and staged data is reconciled |
| E6-L3-T03 | Disk full, permission loss or partial filesystem failure | Explicit error and safe rollback/recovery; no silent data loss |
| E6-L3-T04 | Storage-root/catalog migration from legacy path-based documents | Versioned adapter preserves old documents and does not silently reinterpret paths |
| E6-L3-T05 | Concurrent references and cleanup/undo race | No referenced asset is deleted; cleanup is repeatable and safe |
| E6-L3-T06 | Corruption/checksum mismatch and repair/relink | Corruption is detected, reported and recoverable without fabricated content |
| E6-L3-T07 | Android/OEM picker and scoped-storage matrix | Intake, lost-result recovery and managed-storage behavior remain correct across the supported matrix |

### 9.7.4 Existing PoC evidence — narrow and historical

The research-only test file test/engine_poc/assets_registry_poc_test.dart exists in both repositories' phase-2-engine-map branches with the same blob SHA: 5b8e223c536ba8b33e686df10e4e817eb674525f. It defines an in-memory PoC record/registry and three cases:
- export/import preserves asset ID and bytes;
- duplicate stable IDs are rejected;
- an unknown reference resolves as missing rather than fabricated.

Historical CI run 44600789278 on Xhdkxnnd/exam-editor-pro, exact head commit 91af349445c7f8912650d41ceaba52b4d400ad8d, completed successfully. Its log explicitly records all three asset PoC cases passing within 89 passing tests; Analyze, Test, release APK build and artifact upload also succeeded for that exact historical commit.

**Evidence limitation:** this proves only the three in-memory PoC assertions on that historical commit. It does not prove managed filesystem storage, camera/gallery picker behavior, Android lost-result recovery, backup/restore atomicity, cross-device portability, reference-aware deletion, image editing, PDF quality or production integration.

The current new-repository branch head at this audit checkpoint is c09744fd80fd745fbe09697223f3117b7386d544. Workflow run 46352147175 failed at Analyze because the isolated E5 renderer PoC imports package:val_latex_flutter/val_latex_flutter.dart without that package being resolvable. Test and APK build were skipped. This is an E5/branch Analyze blocker, not evidence of an E6 defect; equally, it means the current branch's E6 PoC has not been re-executed on that head. Do not count the old repository's run as a pass for the new repository head.

## 9.8 Dependencies, gates and parallelizable work

**Required before production asset mutations:**
- Document Core must define the typed Asset reference admission/final-acceptance contract and revision behavior.
- Command & History must define accepted import/replace/delete commands, undo/redo retention and cancellation semantics.
- Persistence must define document/catalog/file consistency and recovery behavior.
- Backup/Restore must define the versioned manifest/package contract and transaction boundary.

**Required for integrated L1:**
- E1 image placement/render-consumption contract.
- E7 question-content reference and relationship contract.
- Android picker/storage adapter and local managed-storage contract.
- PDF & Print resource-resolution interface for image output.

**Required for L2 acceptance:**
- E1 placement/transform and interaction-state integration.
- E7 question image ownership, movement/reorder preservation and dedicated edit-mode workflow.
- PDF & Print preview/output fidelity.
- Android-device and restore portability evidence.

**Can proceed in parallel after interfaces are agreed:**
- Asset metadata/catalog schema proposal.
- Gallery/camera/file intake adapter tests.
- Validation and image-decoding corpus.
- Backup manifest and restore-failure test design.
- E1/E7 integration fixture design.
- Performance corpus preparation.

No implementation order is approved by this audit. The dependency gates above identify prerequisites for safe integration, not a command to begin production coding.

## 9.9 Open decisions and risks

The following items require explicit technical disposition before production implementation; this audit does not guess the answers:
1. Asset ID format/generation strategy and collision policy.
2. Exact catalog persistence model and whether metadata is stored in a dedicated table, versioned manifest or another Document Core-approved structure.
3. Exact managed storage layout under the approved Android/media responsibility, including scoped-storage and backup access behavior.
4. Supported image/file MIME types, maximum byte size, pixel dimensions and decompression-bomb safeguards.
5. EXIF orientation, color profile, alpha/transparency and metadata-retention policy.
6. Original/derived variant model and whether any destructive edit is permitted.
7. Compression/normalization thresholds and image-quality acceptance tolerances for diagrams and small text.
8. Checksum algorithm and safe duplicate-content/deduplication semantics.
9. Reference accounting across documents, reusable content, in-progress operations and undo/redo history.
10. Missing/corrupt asset placeholder, relink and repair interaction.
11. Versioned backup manifest, restore collision handling and policy for partial/legacy packages.
12. Custom-logo sharing semantics: per-document copy versus intentionally shared asset reference.
13. PDF-background identity/variant representation and relationship to the original imported PDF.
14. E7's supported number/order of image references within a question; E6 must not decide question semantics.
15. Exact split between E6 pixel-edit operations and E1/E7 edit-mode/placement interaction.
16. Whether non-image media types are in the current release-one scope; no video/audio or remote/cloud asset scope is assumed.

### 9.9.1 Confirmed risks requiring explicit closure

- Shared fixed-basename logo storage can overwrite another exam's logo.
- Path-only references are fragile across restore, relocation, migration and cleanup.
- Missing page-image files, missing logos and skipped embedded assets currently have inconsistent backup behavior.
- A renderer branch for image elements does not prove a complete production insertion workflow.
- The in-memory PoC does not test filesystem durability or Android lifecycle.
- The current branch CI Analyze failure prevents interpreting the current branch's E6 test source as executed evidence.

## 9.10 E6 audit exit conditions

The E6 functional/specification audit may be closed only when:
- The approved 2026-11-19 lifecycle decision is reconciled without weakening it.
- E6 responsibilities and exclusions are explicit.
- E1/E2/E3/E4/E5/E7, Document Core, Command & History, Persistence, Backup/Restore and PDF & Print boundaries are unambiguous.
- Proposed L1/L2/L3 capability allocation and exit gates are reviewed and explicitly approved by the owner.
- Every acceptance criterion maps to one or more test IDs and an evidence class.
- Historical PoC evidence is accurately scoped; current branch CI status and unexecuted/device evidence are not overstated.
- Open decisions have an owner disposition: decided, deferred with reason, or excluded.
- Phase 2 versus Phase 3 work is explicit. Phase 2 audit/contract preparation does not authorize production implementation.

**Current disposition (closed by §9.11.12):** E6 architecture/lifecycle contract, L1/L2/L3 allocation, requirement-to-test/evidence mapping and open-decision dispositions have passed the specification consistency review. The E6 functional/specification audit is **CLOSED at specification level**. Production implementation, schema migration, dependency changes, test execution, Android/device acceptance, backup/restore verification, PDF/print evidence and release readiness remain OPEN and are not authorized by this closure.


## 9.11 Three-level reconciliation review — 2026-11-30

**Review status:** Engineering review completed; L1/L2/L3 allocation was explicitly approved by the owner on 2026-11-30, subject to the three scope safeguards recorded in §9.11.9. This is specification-level approval, not implementation authorization.

**Controlling architecture:** `docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on the repository `main` branch is the accepted E6 architecture/lifecycle contract:
https://github.com/mmnmmn3232-stack/exam-editor-pro-build/blob/main/docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md

The accepted contract controls asset identity, managed-copy default, storage classes, references, import integrity, deletion/restore, 30-day retention, backup/restore safety, reconciliation and security. This section controls only the recommended allocation of functional capabilities across maturity levels. Where older §9.6 wording conflicts with this review, §9.11 is the current recommendation; the historical draft is retained for traceability.

### 9.11.1 Reconciliation findings

The review found that the original §9.6 draft mixed three different questions: minimum safe lifecycle, completeness of teacher-facing release-one workflows, and production hardening. The replacement classification follows the same maturity principle as the owner-approved E5 §8.0-K model:

- **L1 — Integrated foundation:** the smallest technically complete, safe and recoverable asset lifecycle. It is not an in-memory demo or disposable prototype.
- **L2 — Complete release-one capability:** every approved teacher-facing asset workflow and every mandatory integration needed for release one. No required release-one behavior may be deferred to L3.
- **L3 — Production maturity and separately governed extensions:** hardening, scale, compatibility and recovery beyond the complete L2 functional baseline. New media classes or cloud/AI features are not automatic commitments.

The levels describe completeness, not a mandated implementation sequence. Dependency gates determine when production mutations and release acceptance are safe.

### 9.11.2 Recommended L1 — Integrated asset foundation

| Domain | Minimum capability | Required exit evidence |
|---|---|---|
| Identity and catalog | Immutable unique Asset ID; catalog metadata; ID distinct from filename, path, URI and hash; SHA-256 integrity value; identical imports remain distinct logical assets by default | Schema/contract fixtures; ID collision and duplicate-byte tests; checksum verification |
| Intake | A common import pipeline for gallery/photo picker, camera capture and supported file selection; cancellation and access errors handled explicitly | Source-specific intake tests; camera/gallery/file fixtures; no duplicate or lost import |
| Validation | Readability, supported content type/signature, byte-size and image-dimension limits, decoding and malformed-input handling | Valid, unsupported, corrupt, truncated, oversized and wrong-extension corpus |
| Managed storage | Default import-by-copy into durable app-managed storage; unique opaque internal key; staging and verified writes; no canonical temporary URI or absolute path | Source deletion/move test; cache-cleanup/restart test; staged-write failure injection |
| Resolution | One E6 resolver returning explicit available, missing or corrupt state | Resolver tests and non-crashing recoverable consumer behavior |
| References | Typed stable asset references; multiple distinct assets can be represented without E6 imposing question cardinality/order; active references protect bytes from deletion | Save/reopen and shared-reference fixtures; no dangling-reference test |
| Mutation safety | Import/cancel/failure, replacement and undo/redo retention coordinated with Document Core and Command & History; no partial canonical reference | Cancel, rollback, stale-revision and one-action undo/redo tests |
| Basic lifecycle | Managed asset trash, restore, manual permanent deletion and 30-day expiry semantics from the accepted contract; no purge while referenced or in-flight | Restore/integrity, manual purge, expiry-boundary and idempotent cleanup tests |
| Minimum portability | Consistent backup/restore round-trip for managed assets referenced by the supported document baseline; restore validates bytes/IDs before document references are committed | Same-ID round-trip, clean destination restore and failed-restore rollback tests |
| Offline and ownership | Local managed assets resolve offline; E1/E7/Document Core/Command & History/Persistence/Backup & Restore/PDF & Print ownership contracts are explicit | Offline reopen test and cross-engine contract review |

**L1 exit gate:** A teacher can acquire an image from each supported baseline source (gallery, camera and file), validate and import it as a managed copy, receive a stable ID, attach the reference through the canonical document mutation boundary, save/close/reopen and resolve the same bytes, and complete the minimum backup/restore and safe deletion lifecycle. A failure or cancellation cannot leave a committed dangling reference or damage previously valid content. Every row has executable fixtures; authored-only tests do not close the gate.

### 9.11.3 Recommended L2 — Complete release-one asset capability

L2 includes every L1 guarantee and completes the approved release-one teacher-facing workflows:

1. **Complete acquisition:** gallery, camera and supported file intake across representative supported Android versions, including permission/cancellation/error handling and interrupted-picker recovery.
2. **All release-one asset categories:** question/page images, custom school branding, and generated PDF page-image resources. Bundled application resources remain separate from user-managed assets.
3. **Question and multi-asset integration:** support all asset references admitted by E7, including multiple distinct images associated with one question where the approved E7 question model permits them. E7 alone owns question-level cardinality, ordering, grouping and question semantics; E6 preserves every supplied reference through save, copy, move, reorder, restore and deletion.
4. **Image replacement and editing workflow:** safe replacement and the approved dedicated image-edit workflow across E6/E1/E7. Pixel operations such as crop, rotate, flip and resize must create explicit derived variants or follow a separately approved destructive-edit rule; original bytes must not be silently destroyed. Page placement and transform geometry remain E1-owned. Any operation not yet confirmed in the product scope remains a decision gate, not an assumed commitment.
5. **Reference-aware lifecycle:** safe shared use across questions/documents, reusable content and undo/redo history; remove one relation without deleting shared bytes; reconcile orphan and missing/corrupt assets without destructive guessing.
6. **Complete portability:** backup/export/restore of every referenced release-one asset category, including branding and PDF page images, with stable IDs, manifest/version handling, duplicate-name safety, corruption detection, relink/repair behavior and failed-restore rollback.
7. **Output fidelity:** preview, PDF and print integration for orientation, alpha/transparency, resolution, diagrams and small labels, multi-page consistency and bounded memory. E6 supplies bytes; PDF & Print owns composition/output.
8. **Offline and lifecycle completeness:** all release-one asset workflows remain available offline after installation, including save/close/reopen, replacement, restore and output resource resolution.
9. **Release evidence:** all applicable L2 acceptance tests pass in CI; Android-device, backup/restore, PDF and physical-print evidence are recorded separately. A generic CI pass or APK build alone is insufficient.

**L2 exit gate:** No approved release-one asset workflow is deferred to L3. Every E7-admitted asset reference survives editing, replacement, question/content movement, save/reopen, backup/restore and output without identity loss or unintended deletion. All applicable tests and separate device/backup/PDF/print evidence are present, with no unresolved critical/high-severity data-loss or asset-corruption defect.

### 9.11.4 Recommended L3 — Production maturity and separately governed extensions

| Area | Production-maturity capability | Evidence expectation |
|---|---|---|
| Performance and scale | Large/high-resolution images, many assets/references, multi-page exams and large backup archives | Reproducible CPU, memory, latency, storage and package measurements on named devices |
| Reliability | Process death at import/transform/restore stages, disk-full, permission revocation, partial writes and corrupted files | Fault-injection and repeatable recovery tests proving canonical document integrity |
| Compatibility | Wider Android/API/OEM picker and scoped-storage matrix | Device/OS compatibility matrix and permission/recovery evidence |
| Migration | Storage-root/catalog evolution and adapters for legacy path-based documents | Versioned migration fixtures and non-destructive compatibility results |
| Integrity and repair | Checksum mismatch, collision, missing/corrupt asset repair and relinking | Deterministic corruption/repair corpus and privacy-safe diagnostics |
| Lifecycle concurrency | Concurrent reference changes, undo/redo, backup, restore, cleanup and expiry races | Repeated concurrency tests; no live reference or in-flight asset is purged |
| Output maturity | Difficult orientation, alpha, fine diagrams/text and printer variation | Visual regression plus PDF/physical-print comparisons |
| Supportability | Actionable missing/corrupt/permission diagnostics without exposing private paths or contents | Reviewed error taxonomy and privacy-safe operational evidence |

**L3-A candidates — not approved by this review:** cloud synchronization/sharing, remote media libraries, OCR, document scanning/perspective correction, AI image processing, video/audio and other new media classes. Each requires a separate product-scope decision, ownership/security review and acceptance specification. None is an automatic E6 commitment.

**L3 exit gate:** L2 remains fully passing while approved scale, reliability, compatibility, migration, recovery and supportability targets are met. L3-A candidates are evaluated independently.

### 9.11.5 Contract-to-level mapping

| Accepted contract requirement | Recommended level | Disposition |
|---|---|---|
| Stable Asset ID, ID/path/URI/hash separation, SHA-256, no automatic identity merge | L1 | Fixed by accepted contract |
| Import-by-copy default and app-managed persistent originals | L1 | Fixed by accepted contract |
| External Link as optional advanced class with missing/revoked/relink states | L2 if shipped | Architecture permitted; shipping decision remains optional |
| Staged import, verification, rollback/recovery journal | L1 | Fixed by accepted contract |
| Explicit references, no silent cascade delete, block deletion while referenced | L1 | Fixed by accepted contract |
| Deleted lifecycle, restore, manual permanent delete and 30-day retention | L1 | Fixed by accepted contract |
| Full versioned manifest, managed bytes, hashes and staged safe restore | Minimum round-trip L1; complete release-category coverage L2; stress/fault hardening L3 | Contract requirement allocated by maturity, not deferred wholesale |
| Reconciliation, orphan quarantine, schema migration and diagnostics | Basic safe reconciliation L1; complete release-one repair flows L2; broad migration/concurrency hardening L3 | Detailed policies remain subject to shared-system contracts |
| Secure SAF/Photo Picker/FileProvider and least privilege | L1 baseline; representative compatibility L2; broad OEM/API matrix L3 | Fixed principles; device evidence staged by level |
| Exported PDF independent of managed asset/project lifecycle | L2 output integration | PDF & Print owns exported deliverable behavior; E6 preserves resource independence |

### 9.11.6 Open decisions retained — not silently resolved by the architecture contract

The accepted contract closes architectural principles but intentionally does not settle every implementation parameter. The following remain explicit decision/evidence gates:

| Item | Current disposition | Required owner/system |
|---|---|---|
| Asset ID concrete format and generation/collision implementation | UUID or equivalent is allowed; exact strategy deferred | E6 technical contract + Document Core |
| Catalog persistence schema and transaction boundary | Stable catalog/reference behavior fixed; table/manifest schema and cross-store transaction details deferred | Persistence + Document Core |
| Exact managed storage root/layout under Android app-specific storage | Durable app-specific storage and relative opaque keys fixed; exact internal/external app-specific root and migration mapping deferred pending Android/API validation | E6 + Persistence |
| Supported MIME/file types, maximum bytes/pixels and decompression safeguards | Validation required; numerical limits and exact allowlist deferred | E6 product/technical limits |
| EXIF orientation, color profiles, alpha and retained metadata | Preserve output correctness; exact normalization/metadata policy deferred | E6 + PDF & Print |
| Original/derived variant schema and permitted destructive edits | Original preservation and explicit derived semantics fixed; exact operation set and destructive policy deferred | E6 + owner |
| Compression/normalization thresholds and quality tolerances | No silent quality loss; any optimization must be evidence-driven; exact thresholds deferred | E6 + PDF & Print |
| Missing/corrupt placeholder, relink and repair UX | Explicit states and relink principle fixed; final interaction details deferred | E6 + E1/E7 |
| Custom-logo per-document copy versus intentional sharing | Stable IDs/references required; sharing semantics deferred | E6 + Document Core/E7 |
| Imported PDF background identity/variant model | E6 manages generated page-image bytes; PDF parsing/extraction remains PDF & Print; exact relationship to source PDF deferred | PDF & Print + E6 |
| Number/order of images in a question | E6 supports multiple references; cardinality/order is not an E6 decision | E7 |
| Dedicated image-edit interaction details | Ownership split is defined; exact UX and mutation commands require cross-engine approval | E1 + E7 + Command & History |
| Non-image media classes | Excluded from current commitment unless separately approved | Product owner |

### 9.11.7 Dependency gates and sequencing

**Before any production asset mutation:** Document Core must define typed Asset-reference admission and final acceptance; Command & History must define reversible import/replace/delete and retention; Persistence must define catalog/document/file consistency and recovery; Backup/Restore must define the versioned package and transaction boundary.

**Before L1 integration acceptance:** E1 must consume resolved image resources; E7 must define the minimum question-content reference contract; the Android intake/storage adapter must be specified; PDF & Print must consume resolved asset bytes; offline save/reopen must be covered.

**Before L2 release acceptance:** complete E1 placement and image-edit integration; complete E7 multi-image question behavior and movement/reorder preservation; complete branding and PDF-background portability; complete preview/PDF/print fidelity; Android device and restore portability evidence.

**Parallelizable after contracts are agreed:** catalog/schema proposal, intake adapter fixtures, validation corpus, backup manifest tests, E1/E7 integration fixtures and performance corpus preparation.

This review does not approve an implementation order or authorize production code. The gates define required contracts and evidence, not permission to begin coding.

### 9.11.8 Evidence and audit disposition

- The historical in-memory PoC remains narrow evidence only; it does not satisfy L1 filesystem, Android lifecycle, backup/restore or device gates.
- The recorded current-branch Analyze failure is an E5 dependency/CI blocker and prevents treating the current E6 PoC source as executed evidence on that branch head. It is not an E6 defect finding.
- Existing test IDs E6-L1-T01…T14, E6-L2-T01…T10 and E6-L3-T01…T07 remain the acceptance baseline. Supplemental mandatory IDs E6-L1-T15…T20 and E6-L2-T11…T12 now specify the additional accepted-contract and owner-safeguard coverage; §9.11.10 maps all level criteria to test IDs and evidence classes. None of these additions is execution evidence.
- No test is marked authored, executed, passed, device-verified or print-verified merely because its expected result is documented.
- E6's L1/L2/L3 allocation is **owner-approved at specification level** as recorded in §9.11.9. The functional/specification audit is not declared closed by that approval alone: the test mapping and remaining decision dispositions must still be checked and recorded. Production implementation and release acceptance remain separate gates.



### 9.11.9 Owner approval and binding scope safeguards — 2026-11-30

**Owner decision:** The owner explicitly approved the recommended E6 L1/L2/L3 allocation in §§9.11.2–9.11.4 on 2026-11-30. The approved allocation is recorded as follows:

- **L1 — Integrated asset foundation: APPROVED.**
- **L2 — Complete release-one asset capability: APPROVED.**
- **L3 — Production maturity and separately governed extensions: APPROVED.**
- **L3-A candidates:** remain unapproved optional candidates. Their listing in this audit is not authorization or a commitment to deliver them.

The approval is subject to these binding scope safeguards:

1. **Backup/restore at L1 must be a real round-trip:** it must export and restore the managed asset bytes and stable IDs referenced by the supported document baseline, validate integrity, and demonstrate restoration into a clean destination. A database-only backup, manifest-only export, or unverified file copy does not satisfy L1. L2 expands coverage to every approved release-one asset category; L3 adds scale and fault-injection hardening.
2. **Image editing at L2 is limited to the approved product scope:** this allocation does not require a professional or feature-rich image editor. Only image operations explicitly included in the approved release-one requirements are mandatory. Any additional editing operation requires a separate scope decision. Original-byte preservation and explicit derived-variant/destructive-edit rules remain binding.
3. **PDF-derived image storage must avoid unnecessary duplication:** the implementation contract must define the relationship between the retained source PDF and generated page-image resources, reuse or regenerate derived data where safe, and avoid storing duplicate bytes without a documented reason. PDF extraction/composition ownership remains with PDF & Print; E6 owns the identity/lifecycle of any managed asset resources it is asked to retain.

**Approval boundary:** This approval settles the proposed maturity-level allocation and the three safeguards above at specification level. It does not close outstanding technical decisions listed in §9.11.6, satisfy test/evidence gates, approve a concrete schema/API/dependency, authorize production code or migration, or establish release readiness. Those require their own documented decisions and evidence.

### 9.11.10 Requirement-to-test traceability and evidence classes — 2026-11-30

**Purpose and status:** This is the controlling specification-level traceability matrix for the approved L1/L2/L3 allocation. It maps each capability row and exit-gate obligation in §§9.11.2–9.11.4 to the acceptance-test IDs in §9.7, including supplemental tests added below. A mapped test is a required specification, not evidence that a test has been authored or executed.

**Evidence vocabulary used below:**
- **C — Contract/schema evidence:** approved versioned interface, invariant, schema or decision record.
- **F — Executable fixture evidence:** deterministic automated test and fixture corpus; authored and executed status must be recorded separately.
- **A — Android evidence:** actual supported Android versions/devices, picker/storage permissions and lifecycle.
- **B — Backup/restore evidence:** real package export and restore, stable IDs/bytes/hash verification and rollback.
- **O — Output evidence:** preview/PDF comparison and, where required, physical-print comparison.
- **R — Recovery/fault evidence:** injected interruption/failure and verified recovery/idempotency.
- **P — Performance/compatibility evidence:** measured workload and named device/OS matrix.
- **X — Cross-engine integration evidence:** verified contracts and end-to-end behavior across the named owners.

#### A. L1 criterion-to-test map

| §9.11.2 capability / exit obligation | Primary acceptance IDs | Required evidence class and closure interpretation |
|---|---|---|
| Identity and catalog: stable immutable ID, metadata, ID/path/URI/hash separation, duplicate-byte distinction | E6-L1-T05…T07, T15 | C + F; stable identity and duplicate-byte behavior are distinct from checksum integrity |
| Intake: gallery, camera, file, cancellation and lost-picker recovery | E6-L1-T01…T02, T16 | A + F + R; each source and interrupted activity path must be exercised |
| Validation: signature/type, readability, size, dimensions, decode and malformed input | E6-L1-T03, T16 | F + A; corpus includes valid, unsupported, corrupt, truncated and over-limit cases |
| Managed storage: import-by-copy, opaque key, staged verified write, durability and source independence | E6-L1-T04…T05, T16 | F + R + A; source deletion/move and app restart/cache cleanup must not invalidate managed bytes |
| Resolution: available/missing/corrupt states and recoverable consumer behavior | E6-L1-T09, T17 | F + X; all states are distinct and non-crashing |
| References: typed stable references, multiple assets, active-reference protection | E6-L1-T07…T09, T18 | C + F + X; E6 permits multiple references but E7 alone decides question cardinality/order |
| Mutation safety: canonical Document Core admission, cancellation, rollback, undo/redo retention | E6-L1-T12, T14, T18 | C + F + R + X; no committed dangling reference or loss of bytes needed by history |
| Basic lifecycle: trash, restore, manual permanent deletion, 30-day expiry, no purge while referenced/in-flight | E6-L1-T08, T18…T20 | C + F + R; expiry, restore and manual purge are independently tested; shared/in-flight bytes are protected |
| Minimum portability: actual export/restore round-trip of referenced managed bytes and IDs into a clean destination | E6-L1-T10…T12, T15, T19 | B + F + R; must restore bytes and stable IDs and verify hashes; DB-only or manifest-only backup is insufficient |
| Offline and ownership: local resolution offline and all cross-engine authorities respected | E6-L1-T13…T14, T18 | X + F + A; E1/E7/Core/History/Persistence/Backup & Restore/PDF & Print contracts are reviewed and exercised on the minimum path |

**L1 exit rule:** Every row above requires its listed evidence classes. C/F evidence alone cannot substitute for A or B where those classes are explicitly required. L1 is not closed by a test description, mock filesystem, in-memory registry or APK build.

#### B. L2 criterion-to-test map

| §9.11.3 capability / exit obligation | Primary acceptance IDs | Required evidence class and closure interpretation |
|---|---|---|
| Complete acquisition across supported Android versions and picker recovery | E6-L1-T01…T03, T16; E6-L2-T09 | A + F + R; representative version/device matrix |
| All release-one categories: question/page images, custom branding and PDF-derived page-image resources | E6-L2-T07, T11 | C + F + B + X; bundled app resources remain outside the user asset catalog |
| E7 multi-image question integration and preservation across movement/reorder/copy/restore | E6-L2-T03, T05…T07 | C + F + X; E7 defines count/order/grouping, E6 preserves every accepted reference |
| Approved-scope image replacement/editing and original/derived integrity | E6-L2-T01…T04, T12 | C + F + O; only explicitly approved release-one pixel operations are mandatory; no professional editor is implied |
| Shared-reference lifecycle, undo/redo, orphan/missing/corrupt handling | E6-L1-T08…T09, T14, T18, T20; E6-L2-T03, T06 | F + R + X; removing one relation must not delete bytes still referenced or retained by history |
| Complete portability for every approved release-one asset category | E6-L1-T10…T12, T15, T19; E6-L2-T07, T11 | B + F + R; manifest, duplicate-name safety, corruption detection, relink/repair and rollback |
| Preview/PDF/print fidelity and bounded memory | E6-L2-T08…T09, T11 | O + P + X; E6 supplies bytes, PDF & Print owns composition/output |
| Offline save/reopen/replacement/restore/output resource resolution | E6-L1-T13, T18; E6-L2-T10 | F + A + X; no live network dependency after required resources are installed |
| Release evidence and exit gate | All applicable E6-L1 and E6-L2 tests | CI execution plus separate A/B/O evidence; no critical/high-severity data-loss or corruption defect; generic CI/APK build is insufficient |

#### C. L3 criterion-to-test map

| §9.11.4 production-maturity area | Primary acceptance IDs | Required evidence class |
|---|---|---|
| Performance and scale | E6-L3-T01 | P; named devices, representative document/asset corpus, CPU/memory/latency/storage measurements |
| Reliability and interrupted operations | E6-L3-T02…T03 | R + F; process death, disk-full, permission loss and partial-write injection |
| Compatibility | E6-L3-T07 | A + P; named Android/API/OEM matrix |
| Migration | E6-L3-T04 | C + F + R; versioned legacy fixtures and non-destructive results |
| Integrity and repair | E6-L3-T06 | F + R; checksum mismatch, missing/corrupt bytes and deterministic repair/relink |
| Lifecycle concurrency | E6-L3-T05 | F + R; concurrent reference, history, backup, restore, expiry and cleanup races |
| Output maturity | E6-L3-T01, T06 plus E6-L2-T08, T11 | O + P; visual regression and physical-print evidence where the supported output path requires it |
| Supportability/privacy-safe diagnostics | E6-L3-T06…T07 | F + A; actionable states without leaking private paths or asset contents |

#### D. Supplemental acceptance IDs required by the accepted contract and owner safeguards

The original E6-L1/L2 test lists did not independently isolate every lifecycle and archive-safety invariant in the accepted contract. The following IDs extend the existing suites; they are specified now and are **not authored or executed evidence**.

| Test ID | Level | Scenario and required expected result |
|---|---|---|
| E6-L1-T15 | L1 | Export a real backup package containing a referenced managed asset; restore it into a clean destination; preserve Asset ID and verify exact byte length and SHA-256 before document references are committed |
| E6-L1-T16 | L1 | Exercise gallery, camera and file intake with cancellation, permission denial, truncated input and process/activity interruption; recover or report each outcome exactly once without dangling references |
| E6-L1-T17 | L1 | Resolve available, missing and corrupt assets through the common resolver; consumers receive distinct typed outcomes and recoverable non-crashing behavior |
| E6-L1-T18 | L1 | Attempt deletion/purge while live references, undo/redo history, import/export/backup/restore or recovery journal entries exist; deletion is blocked or safely deferred |
| E6-L1-T19 | L1 | Validate backup manifest version, IDs, required metadata, sizes, hashes, reference closure and archive paths; reject zip-slip/path traversal and malformed or incomplete packages before promotion |
| E6-L1-T20 | L1 | Exercise soft delete, restore, manual permanent deletion and automatic expiry at the 30-day boundary; verify idempotent cleanup, UTC expiry handling and no removal of shared/in-flight assets |
| E6-L2-T11 | L2 | Round-trip every approved release-one asset category, including custom branding and PDF-derived page images; verify source-PDF/derived-resource relationship and ensure no unnecessary duplicate bytes are stored |
| E6-L2-T12 | L2 | Verify only owner-approved image-edit operations are exposed; original bytes remain recoverable and each derived variant has explicit identity/provenance; no unapproved professional-editor scope is assumed |

**Supplemental-suite rule:** E6-L1-T15…T20 are mandatory for L1 closure; E6-L2-T11…T12 are mandatory for L2 closure. If a scenario is covered by an existing test, the execution record may link both IDs to the same fixture only if it proves every stated assertion. No ID is marked authored, executed, passed or device-verified by this specification.

#### E. Evidence ledger requirements

For each test ID, the future evidence ledger must record: requirement row(s), test source/path and fixture identity, status (specified / authored / CI-executed / manually verified / Android-device verified / backup-restore verified / PDF verified / physical-print verified), repository commit, workflow/run/job where applicable, device and OS, exact result, artifact or report reference, known limitations, reviewer and date. A single aggregate “passed” label is prohibited when only some evidence classes ran.



### 9.11.11 Open-decision disposition and audit closure review — 2026-11-30

**Purpose:** Give every item in §9.11.6 an explicit owner/system disposition without inventing implementation details. “Decided” means the governing principle or ownership is fixed; “deferred” means a concrete technical/product parameter still requires a named contract or evidence; “excluded” means it is not part of the current approved release-one commitment.

| §9.11.6 item | Disposition | Binding decision / reason and remaining gate |
|---|---|---|
| 1. Asset ID format and generation | **Principle decided; concrete format deferred** | IDs must be stable, unique and independent of filename/path/URI/hash. UUID or equivalent is permitted by the accepted contract. Exact generation and collision implementation belongs in the E6 technical contract with Document Core; test collision handling before adoption. |
| 2. Catalog persistence schema | **Deferred** | Stable catalog/reference behavior is fixed; table layout, manifest representation and transaction details require the Persistence + Document Core contract. |
| 3. Android managed storage layout | **Responsibility split decided; exact root/layout deferred** | The owner-approved split remains app-private database/working data versus user-visible managed media/backup files under Android/media, subject to Android scoped-storage/API validation. Exact subdirectories, migration mapping and access mechanics require platform evidence; do not silently revert to legacy documents-directory paths. |
| 4. Supported MIME types and numeric limits | **Deferred** | Validation of actual content/signature, readability, bytes, dimensions and safe decoding is mandatory. Exact allowlist, byte/pixel limits and decompression safeguards require a product-supported format list and measured device constraints. |
| 5. EXIF, color profile, alpha and metadata policy | **Deferred** | Output correctness and preservation of transparency/print clarity are mandatory. Exact normalization and metadata-retention rules require representative fixtures and PDF & Print agreement. |
| 6. Original/derived model and destructive edits | **Core rule decided; operation policy deferred** | Original bytes must not be silently destroyed; derived variants require explicit identity/provenance. Destructive editing is not authorized by this audit. Exact schema and approved pixel-operation allowlist require owner/product confirmation and E6/E1/E7 contract. E6-L2-T01 may cover only operations individually added to that allowlist; examples in the test description are not scope approval. |
| 7. Compression and quality thresholds | **Principle decided; thresholds deferred** | No silent quality loss; optimization is optional and evidence-driven. Numeric thresholds require representative diagram/small-text/alpha fixtures and output comparison; do not invent values. |
| 8. Checksum and deduplication | **Checksum decided; deduplication policy constrained** | SHA-256 is the accepted integrity mechanism. Hash is not identity; identical bytes remain distinct logical assets by default. Any optional physical deduplication must preserve distinct Asset IDs/reference semantics and be separately justified/tested. |
| 9. Reference accounting | **Safety invariant decided; implementation mechanics deferred** | All live document, reusable-content, in-flight and undo/redo references protect bytes. Exact reference index/accounting and cross-store transaction behavior require Document Core, Command & History and Persistence contracts. |
| 10. Missing/corrupt UX and relink | **States decided; detailed UX deferred** | Available/missing/corrupt are distinct resolver outcomes; external-link access-revoked/missing states apply only if optional External Link ships. Placeholder, relink and repair interactions require E1/E7 UX contract. |
| 11. Backup manifest and restore conflicts | **Safety requirements decided; schema/policy details deferred** | Versioned manifest, stable IDs, metadata, bytes, size/hash validation, staged restore and rollback are mandatory. Exact schema evolution, duplicate-ID/name conflict UX and legacy-package policy require Backup/Restore + Persistence contract. Zip-slip/path traversal and incomplete-manifest rejection are mandatory tests. |
| 12. Custom-logo sharing | **Deferred** | The system supports stable shared references, but whether a logo is copied per document or intentionally shared is a product decision. No fixed-basename overwrite is permitted; the current aliasing risk must be eliminated in implementation. |
| 13. PDF source/derived relationship | **Principle decided; representation deferred** | PDF & Print owns parsing/extraction/rasterization; E6 owns identity/lifecycle for retained generated page-image resources. Preserve the source/derived relationship where the source is retained, avoid unnecessary duplicate bytes, and define safe regeneration/reuse in the integration contract. |
| 14. Number/order of question images | **Ownership decided; E7 contract pending** | E7 alone decides question-level cardinality, order, grouping and semantics. E6 supports and preserves all references admitted by E7. This is a required E7 dependency, not an E6 design choice. |
| 15. Pixel editing versus placement/edit-mode interaction | **Ownership decided; detailed workflow deferred** | E6 owns pixel-derived asset operations; E1 owns page placement/transform geometry; E7 owns question context. Only explicitly approved release-one operations are mandatory. The dedicated interaction is allocated as a required capability in L2, while the existing schedule places its implementation work package in Phase 3 after contracts stabilize; it cannot be claimed complete or used to close release-one acceptance until implemented and evidenced. |
| 16. Non-image media classes | **Excluded from current commitment** | Video/audio and other new media classes are not included in the approved E6 release-one scope. Any future class requires a separate product, security, storage and acceptance decision; L3-A listing is not approval. |

#### Audit closure checklist after owner approval

| Closure condition from §9.10 | Current disposition |
|---|---|
| Accepted 2026-11-19 lifecycle contract reconciled | **SATISFIED at specification level** by the controlling contract and §§9.11.1–9.11.9 |
| E6 responsibilities, exclusions and cross-engine boundaries explicit | **SATISFIED at specification level** by §§9.1, 9.3–9.5 and dependency mapping |
| L1/L2/L3 allocation and exit gates owner-approved | **SATISFIED at specification level** by §9.11.9 |
| Every capability criterion mapped to test IDs and evidence classes | **SATISFIED at specification level** in §9.11.10; final check confirmed all 39 defined IDs are unique and every referenced ID has a definition; mapped scenarios and evidence classes were reviewed |
| Historical PoC and current CI evidence accurately scoped | **SATISFIED as an audit record** in §§9.7.4 and 9.11.8; no current E6 execution pass claimed |
| Every open decision has an explicit disposition | **DISPOSITION RECORDED** above; deferred items remain implementation/integration gates, not hidden approvals |
| Phase 2/Phase 3 boundary explicit | **SATISFIED at specification level** in §§9.0, 9.4.1 and 9.11.7 |

**Consistency finding resolved:** The earlier L2 pixel-edit test wording could be read as mandating crop, rotate, flip and resize before an owner-approved operation list existed. E6-L2-T01 and T04 have been narrowed to the approved-operation allowlist and the subsequently approved cross-engine interaction contract. The L2 capability allocation is retained; the schedule's Phase 3 implementation work package remains a sequencing note, not a reclassification to L3 or permission to waive the L2 exit gate.

**Final consistency result:** The final review verified that all 39 E6 acceptance-test IDs (L1: 20, L2: 12, L3: 7) have exactly one definition, every ID referenced by the traceability matrix is defined, and no duplicate or missing test definition remains. The mapped scenarios were checked against the criteria and evidence classes; the image-edit scope inconsistency was corrected above. The owner-approved allocation, safeguards, all 16 open-decision dispositions, historical evidence limitations, branch status and phase boundaries are consistent with the summary and change log.



### 9.11.12 E6 functional/specification audit closure — 2026-11-30

**Status: CLOSED — specification level only.**

**Closure basis:**
1. The accepted E6 architecture/lifecycle contract is owner-approved and remains controlling.
2. The owner explicitly approved L1, L2 and L3 allocation in §9.11.9, including the three binding scope safeguards.
3. Every L1/L2/L3 capability row and exit obligation is mapped to acceptance-test IDs and evidence classes in §9.11.10.
4. The final identifier check found 39 unique E6 test definitions (20 L1, 12 L2, 7 L3), with no duplicate definitions and no referenced IDs missing a definition.
5. The 16 open decisions in §9.11.6 have explicit decided/deferred/excluded dispositions in §9.11.11. Deferred items remain visible technical/integration gates; they are not treated as resolved implementation choices.
6. The L2 image-edit test wording was reconciled with the approved-operation scope and the existing Phase 3 implementation schedule.
7. Historical PoC and current branch CI evidence remain accurately scoped; no current production E6 test pass is claimed.
8. The repository summary, current transition record and change log have been reconciled to this closure.

**Audit disposition:** The E6 Assets Engine functional/specification audit is **CLOSED**. This closure confirms the completeness and internal consistency of the approved functional specification, maturity allocation, test specification mapping, ownership boundaries and decision ledger.

**Explicit exclusions from this closure:** It does not mean production implementation is complete or authorized; it does not mean any new acceptance test has been authored or executed; it does not close CI, Android/device, filesystem durability, backup/restore, PDF/print, physical printer, performance, migration or release-readiness gates. No schema, API, dependency or storage implementation is approved merely by closing this audit. The separate E7 audit remains pending its own authorization.


# 10. E7 — Exam & Question Engine

**Audit status:** CLOSED — functional/specification audit (2026-12-02), by explicit owner decision recorded in §55. The detailed audit and owner-approved product requirements are preserved; implementation and execution/acceptance evidence remain separate open gates.

The detailed E7 functional audit is consolidated in §15 of this register.

Current verified findings and proposal boundaries:
- Existing source uses generic `ExamElement` page elements and reconstructs logical questions using `questionGroupId`; this is not yet a complete typed question aggregate.
- Current create flow asks for exam language and creates a generic document; it does not yet implement the owner-approved Test/Exam → grade → filtered subject → period → unique name workflow in §10.1.
- Existing image insertion at page level does not satisfy the owner requirement for multiple images associated with one logical question.
- **Owner-confirmed on 2026-11-30:** the teacher may interleave text and images freely within one question (e.g. text → image → text → image) and move each image horizontally/vertically in the image-editing interface. Images are not restricted to an attachment group or fixed location.
- E7 owns mixed content block membership/sequence; E1 owns coordinate space, drag interaction and geometry; E6 continues to own AssetId identity, bytes, storage and lifecycle. Resize, rotate, crop, overlap/z-order, snapping and boundary constraints remain unapproved/open.
- Proposed levels and acceptance tests in the detailed audit are DRAFT only. No E7 level allocation is owner-approved, no implementation is authorized, and no test execution/CI/device evidence is claimed.
- Remaining detailed decisions include mixed-block serialization, image overlap/z-order/snapping/crop/rotation/boundary behavior, any justified technical image-count/resource limits, image sharing versus copy semantics, support for deeper-than-one-level sub-question nesting, integer-mark automatic-distribution remainder behavior, manual-number collision/validation rules, grade/subject catalog source and versioning, and legacy schema/migration details. The question-library direction and starter taxonomy, integer-only grading policy, and numbering styles/optional behavior are already owner-approved in §13.


### 14.1 Document Core contract and grade-integrity findings — 2026-11-30

**Status:** Requirements recorded for the future Document Core contract; source-level revalidation and technical contract approval remain OPEN. This entry does not claim a code defect has been re-confirmed on the current branch, does not claim a fix or test execution, and does not authorize implementation or migration.

#### A. Investigation findings to revalidate

The Document Core handoff investigation recorded these two grade-integrity concerns:

1. **Possible grade loss during question creation.** The investigation identified `lib/features/editor/exam_editor_page.dart`: the new-question path in `_edit()` reportedly did not transfer `result.sideLabelLeft` to the newly created question element, while the existing-question edit path did transfer it. Re-check both paths on the current branch head and trace the field's actual semantics and consumers. If confirmed, add a regression test proving that a mark entered during creation survives question creation, save and reopen.
2. **Possible grade reassignment after reorder.** If `questionGrades` or equivalent grade data is keyed by visible position/list index/page order rather than stable question identity, moving or reordering questions may attach a mark to the wrong question. Inspect all reads, writes, serialization and reorder operations. A test with differently graded questions must prove each mark remains attached to its original logical question after any supported reorder.

These are investigation findings/risks, not newly verified current-HEAD defects. The documentation update itself has not changed application code or run tests.

#### B. Mandatory Document Core contract requirements

**1. Stable question identity**
- Every logical question has a unique, stable identifier with an explicit uniqueness scope.
- The identifier does not change on move, reorder, page-flow/reflow, save/reopen or other presentation changes.
- Main questions and subordinate parts preserve explicit parent-child relationships.
- Display numbering, labels, page indexes, list indexes, y-coordinates and fragment positions are not persistent identifiers.
- Page fragments and visual elements point back to the logical question identity.

**2. Grade ownership and single source of truth**
- A grade belongs to its question or subordinate part, never to a page or current visual/list position.
- Each mark has one canonical source of truth. Legacy/display fields are compatibility projections until explicitly evaluated; they must not compete with the canonical value.
- Question, part, section and exam totals are derived from accepted question/part data. Any stored total is a validated projection, not a second authority.
- Marks remain optional and integer-only. Decimal/fractional values are rejected, including partial marks and totals; automatic distribution handles integer remainders without producing fractions.
- Grade changes and structural question changes pass atomically through the shared Document Core and Command & History lifecycle.
- Save/reopen preserves the exact question-to-mark association.

**3. Legacy compatibility and non-destructive migration**
- Trace the exact semantics, read/write sites and serialization behavior of `questionGrades` and `sideLabelLeft`.
- Specify how legacy values map to canonical question/part IDs; do not assume `sideLabelLeft` is the final grade source of truth.
- Keep legacy values available until transfer, consistency validation and rollback/recovery are proven. No premature deletion or overwrite.
- Support legacy and new documents, including repeated open/save and idempotent migration without loss, duplication or mark reassignment.

**4. E7 integration**
- E7 can add, edit, delete, move and reorder questions through proposed mutations; Document Core preserves IDs, hierarchy, grade ownership and canonical order on acceptance.
- A rejected/stale mutation leaves the previous canonical document and grade associations unchanged.
- Reorder changes order only; it never transfers a mark to the question occupying a previous index.
- New-question creation and existing-question editing follow the same grade-preservation contract.

#### C. Required acceptance coverage

The detailed E7 audit adds E7-CORE-T01…T08 for: mark persistence on creation; mark preservation through reorder; parent/child and part-grade preservation; page reflow; legacy `questionGrades`/`sideLabelLeft` migration; rejection atomicity; migration idempotence; and integer-only validation. These are specified acceptance cases, not authored or executed test evidence.

#### D. Gate and ownership

- Document Core remains the sole canonical-state admission and final acceptance authority.
- E7 owns question identity, hierarchy, order semantics and question/part grade meaning; Document Core enforces canonical document invariants and accepts/rejects proposed mutations.
- Command & History coordinates atomic logical changes and undo/redo; Persistence stores only Core-accepted state.
- The Document Core contract must include these invariants before the affected E7 mutation/grade contracts are frozen for production integration.
- No production code, schema migration or test execution is authorized or claimed by this record.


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
| E7 functional audit draft | Added the E7 Exam & Question Engine audit draft with repository baseline, owner-confirmed creation/lifecycle decisions, proposed domain boundaries and L1/L2/L3 capabilities, multi-image question relation requirements, acceptance-test definitions, dependencies, risks and open owner decisions. Product requirements were subsequently owner-approved separately in §13; the proposed level allocation remains draft. No implementation or test execution is claimed. |
| E7 owner-approved product requirements | Recorded owner approval (2026-11-30) of the open-ended 90+ starter question-template catalog and extensibility, ready-made/custom/free-writing/saved-question workflows, structured parent/sub-question composition, interleaved multiple images and mixed content, optional integer-only grading with partial marks and manual/automatic distribution, optional numbering styles and continuation/restart behavior, and preservation of question identity/hierarchy/marks during moves. Full requirements are in §13 and reconciled into the detailed E7 audit; this does not approve a level allocation, implementation, schema migration, or test execution. |
| E7 Document Core grade-integrity contract | Added the two grade-integrity investigation findings (creation-path mark transfer and possible index-coupled grade reassignment), explicitly marked for current-head source revalidation; recorded stable question identity, parent-child preservation, canonical question/part grade ownership, derived totals, integer-only marks, non-destructive legacy handling for `questionGrades`/`sideLabelLeft`, E7/Core mutation invariants and E7-CORE-T01…T08 acceptance coverage. No code change, test execution, defect re-confirmation or implementation authorization is claimed. |
| E2 audit | Added E2 responsibilities, three proposed capability levels, acceptance tests, cross-engine boundaries, requirement statuses, evidence limitations and the Phase 2 scope warning. |
| E2 owner decisions | Recorded owner approval of the conceptual TextBlock/TextRun model, eleven mandatory PoC capabilities, and Flutter/PDF comparison policy with tolerances deferred until measured evidence; added an execution ledger, explicit non-evidence status, remaining open decisions and E2 closure conditions. |
| E3 functional audit | Added the E3 Mathematics & Matrix Engine audit specification: owner-approved scope, three-part architecture, Method D L1/L2/L3 boundaries, completion criteria, acceptance tests, cross-engine contracts, WebView/offline/persistence/accessibility/PDF constraints, dependencies, open decisions and evidence/closure ledger. CAS selection remains deferred to technology evaluation; calculus remains deferred. No PoC or runtime test is represented as executed or passed. |
| E4 functional audit | Recorded the owner-approved ten-domain responsibility map, Dynamic Geometry and Geometric Validation cross-cutting systems, cross-engine ownership boundaries, and Method D L1/L2/L3 scope. L2 is the complete dynamic 2D editor; L3 includes hardening and a non-operational 3D architectural foundation only. Operational 3D, loci, theorem/proof automation, CAD and projective/non-Euclidean systems are excluded from pre-launch scope. Evidence closure remains open; no implementation, package adoption or test pass is claimed. |
| E4 acceptance specification | Added detailed L1-C01…16 / E4-L1-01…15, L2-C01…18 / E4-L2-01…24, and L3-C01…13 / E4-L3-01…13 criteria and test procedures to the controlling E4 research specification; added level exit rules, evidence vocabulary, Phase 2/Phase 3 boundary and performance-threshold governance. Test procedures are specified only; no execution or pass is claimed. |
| E4 dependency audit approval | Added the owner-approved E4 dependency/integration matrix for E1, E2, E3, E6, E7, Document Core and PDF & Print; clarified Command & History/Persistence boundaries, parallelizable work, contract gates and Phase 2/Phase 3 evidence limits. No implementation or test pass is implied. |
| E5 L2/L3 owner approval | Recorded the owner's explicit approval (2026-11-29) of the detailed L2 specification and the L3-P maturity/traceability proposal. Approval is specification-level only; it does not imply implementation, test execution, technology selection or approval of L3-A operational extensions. |
| E5 L2/L3 traceability elaboration | Added individual E5-L2-T01…T70 working procedures, L2 criterion/domain/cross-cutting traceability, T62 curriculum/offline subcases, an operational L2 exit gate and L3-C01…C16 to L3-T01…T48 mapping. Detailed L2 specification and L3-P proposal owner-approved 2026-11-29; no execution or pass is claimed. |
| E5 L1 source reconciliation and D-series elaboration | Preserved the owner-supplied original E5-L1-T01…T33 cases in §8.3; kept T34–T39 as separate additions; assigned the distinct E5-L1-D01…D39 namespace to detailed engineering procedures; added T-to-D reconciliation and updated criterion/domain traceability. The separate external worksheet file/path remains unlinked. No execution or pass is claimed. |
| E5 functional audit | Replaced the E5 placeholder with the detailed Chemistry Engine audit: C1–C6 responsibilities; canonical-source, offline, curriculum, Flutter/WebView and Document Core invariants; L1 foundation criteria and 39 tests; L2 complete functional scope and 70-test coverage; L3-P maturity criteria and 48 acceptance procedures; separately scoped L3-A extensions; dependency/integration matrix; L1/L2/L3 consistency review; phase boundaries and explicit evidence/closure ledger. No implementation, technology adoption, test execution or pass is claimed. |
| E5 C4 detailed specification proposal | Added a proposed C4 Validation Engine specification covering staged validation, separate scientific status/severity, explainable findings, teacher intent and overrides, non-destructive corrections, curriculum-aware offline knowledge packs, integration boundaries and C4-T01…T20. The details and suite are pending owner review; no implementation or execution is claimed. |
| E5 C1 specification approval | Owner approved the detailed C1 Chemical Editor specification and C1-T01…C1-T15 acceptance-test elaboration on 2026-11-29. Approval is at specification level only; implementation, test authoring/execution, CI and device/PDF/print verification remain unclaimed and separately tracked. |
| E5 C4 specification approval | Owner approved the detailed C4 Validation Engine specification and C4-T01…T20 acceptance-test suite on 2026-11-29. Approval is at specification level only; implementation, test authoring/execution, CI and device/PDF/print verification remain unclaimed and separately tracked. |
| E5 cross-engine integration approval | Owner approved the E5 cross-component/cross-engine integration contracts, end-to-end workflows and E5-I01…I20 acceptance suite on 2026-11-29. Approval is specification-level only; implementation, executable test authoring/execution, CI, Android/device and PDF/print verification remain unverified and separately tracked. Release-one consistency, dependency reconciliation and replacement L1/L2/L3 boundaries remain subsequent audit decisions. |
| E5 release-one scope/dependency reconciliation approval | Owner approved the release-one F1–F4 scope within C1–C4, F5 shared-service boundary, mandatory/conditional/non-blocking dependency classifications, sequencing gates and non-destructive treatment of legacy C1–C6/L1-L2-L3 material on 2026-11-29. This is a specification/scope decision only; replacement maturity-level boundaries remain pending separate approval, and no implementation or execution evidence is claimed. |
| E5 replacement maturity-level approval | Owner approved the replacement L1/L2/L3 definitions, capability allocation, dependency mapping and exit gates in §8.0-K on 2026-11-29. All approved F1–F4 release-one functions are assigned to L2; L1 is the minimum integrated foundation; L3 covers production maturity and separately approved extension candidates. Historical level material is retained but non-controlling where inconsistent. Approval is specification-level only; no implementation or execution evidence is claimed. |
| E6 specification audit closure | Closed the E6 functional/specification audit on 2026-11-30 after owner approval, complete requirement-to-test/evidence mapping, explicit disposition of all 16 open decisions, identifier integrity checks and register/status reconciliation. Implementation, test execution and device/output/release evidence remain OPEN and unauthorized. |
| E6 image-edit scope consistency | Narrowed E6-L2-T01/T04 so illustrative pixel operations are not mistaken for an approved mandatory feature list; retained the L2 capability allocation while reconciling its Phase 3 implementation work package and release-acceptance gate. |
| E6 specification traceability and decision disposition | Added the complete L1/L2/L3 requirement-to-test/evidence-class matrix, mandatory supplemental lifecycle/manifest/zip-slip/backup tests, and explicit decided/deferred/excluded disposition for all 16 open decisions. The final consistency check subsequently verified all 39 test definitions and closed the specification audit; no tests are claimed authored or executed. |
| E6 owner approval | Recorded the owner's explicit 2026-11-30 approval of the E6 L1/L2/L3 specification allocation and three binding safeguards for L1 backup/restore round-trip, bounded L2 image-edit scope, and non-duplicative PDF-derived asset storage. Approval remains specification-level; test/evidence closure and implementation authorization remain separate. |
| E5 final redesign review | Reconciled current status labels and recorded the final review checklist. Confirmed approval of release-one scope/dependencies and L1/L2/L3; identified the missing detailed C2 Formula Processor specification and elaborated C2-T01…T17 suite as the sole remaining component-specification blocker. E5 specification audit remains open pending C2 owner approval; implementation/execution evidence remains separately open. |
| E5 F1–F4 L2 traceability reconciliation | Corrected §8.0-K.3 to align L2 identifiers and capability descriptions with the owner-approved F1–F4 definitions in §8.0-H: F1 chemistry question authoring/C1; F2 formulas and symbols/C2; F3 equations and reactions/C3; F4 scientific validation/C4. Preserved curriculum and track/edition/grade coverage as cross-cutting L2 criteria and retained integrated question authoring/lifecycle requirements. Updated §8.14.1, blocker disposition, closure gate and current status. This is a traceability alignment only; approved scope is unchanged, and implementation/test execution evidence remains unverified. |
| E5 C2 detailed specification approval | Owner explicitly approved the detailed C2 Formula Processor specification and C2-T01…C2-T17 expected outcomes on 2026-11-29. Recorded approval of the canonical typed formula model; element/group/count/isotope/state/hydrate boundaries; positive/negative and multivalent charge semantics; parse/edit/serialization/projection contracts; C3/C4 hand-offs; offline/version/recovery rules; and the 17 acceptance outcomes. Updated §8.14 to close the C2 owner-approval blocker and retain the final traceability review as the remaining specification-audit gate. Approval is specification-level only; no implementation or test execution evidence is claimed. |
| E5 replacement maturity-level approval | Owner approved the replacement L1/L2/L3 definitions, capability allocation, dependency mapping and exit gates in §8.0-K on 2026-11-29. All approved F1–F4 release-one functions are assigned to L2; L1 is the minimum integrated foundation; L3 covers production maturity and separately approved extension candidates. Historical level material is retained but non-controlling where inconsistent. Approval is specification-level only; no implementation or execution evidence is claimed. |
| E5 C3 specification approval | Owner approved the detailed C3 Equation Processor specification and C3-T01…T20 acceptance-test suite on 2026-11-29. Approval is at specification level only; implementation, test authoring/execution, CI and device/PDF/print verification remain unclaimed and separately tracked. |
| E5 C3 detailed specification proposal | Added a proposed C3 Equation Processor specification covering typed reaction structure, separate parse/check/balance operations, coefficient-only balancing, teacher approval, redox/curriculum boundaries, diagnostics, offline/source invariants and C3-T01…T20 acceptance cases. The previously approved C3 release-one direction is preserved; the detailed proposal and test suite are marked pending owner review. No implementation or test execution is claimed. |
| E5 final traceability closure | Completed the final C1–C4/F1–F4/E5-I01…I20/L1–L2–L3 specification traceability review; reconciled the closure gate so actual Aden/Sana'a textbook-corpus acquisition and content fixtures remain explicit L2 coverage gates but do not block specification-audit closure under the approved parallel research/implementation principle. Marked the E5 functional specification audit CLOSED as of 2026-11-30. Implementation, executable tests, CI, Android/device/PDF/print evidence, curriculum coverage and technology/performance gates remain OPEN and unverified. No implementation or test pass is claimed. |\n| E5 redesign restart | Reopened E5 for a clean functional redesign; recorded the owner-approved identity, Yemeni Grades 1–9 scope, scientific-validation and teacher-intent rules, release-one F1–F5 scope, offline-first requirements, Flutter/WebView boundaries, current C1–C4 decomposition, C1 hybrid editor and test baseline, C2 ions/charges, and C3 local balance-checking/automatic balancing including redox. Reassigned feedback to the shared application service. Explicitly marked the previous E5 six-domain and L1/L2/L3 audit material as historical/non-controlling pending reconciliation; deferred new three-level classification until the functional audit is complete. No implementation or test pass is claimed. |
| E5 status and historical reconciliation | Corrected the stale E5 section status to CLOSED — specification audit only; marked conflicting §§8.1–8.9 material historical/non-controlling without deleting it; corrected curriculum and E6 transition wording so it authorizes only Phase 2 audit/planning, not implementation or Phase 2.5/Phase 3; recorded the reconciliation in §8.14.11. |
| E5 renderer PoC CI evidence | Recorded the successful bounded Phase 2 renderer PoC run 46346332442 at commit `122e35df7ee2601ebffe4bdb41799e4f5be2b345`: 20 renderer corpus tests passed, isolated dependencies resolved, Android scaffold generated, 63.4 MB release APK built, and artifact `15344701061` uploaded with its SHA-256 digest. Closed only the PoC APK build/upload sub-gate for that run. Explicitly retained production renderer selection, physical-device/RTL/performance/offline/PDF/print verification, main-app integration, production-engine acceptance, and curriculum coverage as open; no Phase 3 start or production adoption implied. |
| E6 functional audit | Reconciled the owner-approved 2026-11-19 ID-based asset lifecycle decision, the 2026-11-28 current-source audit, the prior in-memory registry PoC and its exact historical CI evidence; added E6 ownership, invariants, cross-engine boundaries, lifecycle flow, proposed L1/L2/L3 capability boundaries, acceptance tests, dependencies, open decisions and closure gates. Recorded the user's 2026-11-30 authorization to audit E6 and corrected current transition status while preserving earlier hold entries as historical snapshots. Proposed levels remain pending owner approval; no implementation or test pass is claimed. |
| Current seven-engine status reconciliation — 2026-12-02 | Corrected the current summary to reflect the later owner-reviewed/approved and ready E1–E4 specification baselines without editing or reopening their detailed sections; preserved E5 and E6 as CLOSED at functional/specification-audit level only; retained E7 as OPEN with product requirements approved but final level allocation unresolved. Explicitly separated specification disposition from implementation and execution/acceptance evidence, and marked the 2026-11-30 §38 snapshot historical/superseded for current status. No implementation, tests, CI, build or runtime acceptance is claimed. |
| E7 functional/specification audit closure — 2026-12-02 | Recorded the owner's explicit declaration that E7 is closed. Updated the current summary, §10, §15.11 and §54, while preserving the detailed E7 audit, approved product requirements and historical closure checklist. Closure is limited to the functional/specification audit; production implementation, executable tests, CI, integration and Android/device/PDF/print/release acceptance remain separate open gates. No implementation or test pass is claimed. |

#### 8.14.11 Current-status and phase-boundary reconciliation — 2026-11-30

This entry resolves the remaining stale status and phase-boundary wording found during the post-closure register review.

| Location | Conflict found | Controlling reference | Disposition |
|---|---|---|---|
| E5 section status immediately below §8 | Said final C1–C4/integration/level-exit traceability review was still in progress | §8.14.9, final disposition | Corrected to **CLOSED — specification audit only**; implementation and evidence gates remain open. |
| §§8.1–8.9 | Retained the former C1–C6 architecture, legacy level allocations and prior closure snapshots without one clear controlling banner | §8.0 and §8.14.5–§8.14.9 | Preserved as historical material; explicitly marked **HISTORICAL — SUPERSEDED — NOT CURRENTLY APPROVED** where conflicting. No historical evidence or test identifiers were deleted. |
| §8.8 current-disposition paragraph and §8.9 closure conclusion | Could be read as current independent authority for the former six-domain design | §8.14.9 | Reclassified as historical snapshots; the current specification-audit closure is solely the disposition recorded in §8.14.9. |
| §8.14.9 curriculum continuation wording | Could be read as directing or authorizing implementation to begin | Current Phase 2 owner constraint; §8.14.9 | Reworded to keep curriculum work within authorized Phase 2 planning/audit activity or a later explicitly authorized implementation phase. |
| §8.14.9 engine-transition wording | Could be read as automatically advancing to E6 after specification closure | User's explicit sequencing instruction | Corrected: E5 remains the only active audit until the user explicitly confirms closure and authorizes the next engine. |

**Current E5 state after reconciliation:**
- Specification audit: **CLOSED** (§8.14.9).
- E5 implementation and production acceptance: **NOT AUTHORIZED BY THIS RECORD; OPEN**.
- Production-engine executable tests and device/PDF/print evidence: **OPEN; not established by the renderer PoC**.
- Curriculum source corpus and coverage fixtures: **OPEN**.
- Bounded renderer PoC: only its specific 20-test CI corpus, Android APK build and artifact-upload sub-gate are evidenced as closed in §8.14.10; this is not production-engine acceptance.
- Next activity: finish and verify E5 closure consistency. E6 remains parked and inactive until the user explicitly confirms E5 closure and authorizes the transition.

**Authority:** This reconciliation updates document status and interpretation only. It does not change approved E5 scope, reopen C1–C4/F1–F4 decisions, authorize implementation, or authorize Phase 2.5/Phase 3.

#### 8.14.12 E5 register-wide closure consistency and transition hold — 2026-11-30

This entry completes the remaining document-level reconciliation required by the §8.14.4 closure checklist. It does not expand E5 scope or imply implementation/test execution.

| Location | Stale or conflicting wording | Controlling decision/evidence | Final disposition |
|---|---|---|---|
| §8.0 opening disposition | Said the current redesign controlled legacy descriptions only “until the audit is reconciled” | Owner-approved authority rule in §8.0 and completed reconciliation in §§8.14.3, 8.14.5–8.14.9 and this entry | Reworded so §8.0 remains the controlling E5 baseline; legacy material is historical where conflicting. |
| §8.0-C release-one exclusions | Said specialist/future capabilities still needed exact disposition before audit closure | §8.0-K.4 and §8.14.7 | Explicitly classified molecular structures, apparatus/experiment diagrams and advanced typed quantitative chemistry as L3-A candidates, not L2/L3-P gates; question bank, AI generation and secondary-stage support remain outside F1–F4 current release-one scope. |
| §8.0-F component decomposition | Called C1–C4 boundaries “working” and said detailed contracts/acceptance criteria remained to be completed | Owner-approved C1, C2, C3 and C4 detailed specifications and test suites in §8.0 | Corrected to owner-approved component boundaries/specifications; execution and implementation contracts remain separately open. |
| C1 test table | Labeled approved test outcomes as “Proposed verification” | Owner-approved C1-T01…T15 expected outcomes | Corrected table heading to “Owner-approved expected outcome”; thresholds/device evidence remain open. |
| §8.14 heading and §8.14.1 | Exposed the 2026-11-29 OPEN review status without making its historical status explicit | Final closure in §8.14.9 | Marked the earlier review and checklist as historical snapshots superseded by §8.14.9. |
| §8.14.4 | Closure criteria could be read as an outstanding open gate | Final review and disposition in §8.14.9 | Explicitly retained as historical criteria checklist whose completion was recorded in §8.14.9. |
| E6 transition status | E6 could be interpreted as the automatic next audit after E5 specification closure | User's explicit instruction that E5 must be closed before moving to E6 | E6 remains PARKED/INACTIVE and not owner-approved; no E6 work or transition until E5 closure is explicitly confirmed by the user and proceeding is separately authorized. |

**E5 closure checklist result:**
- Owner-approved current scope and C1–C4 architecture: reconciled.
- Detailed C1–C4 specifications and component test suites: owner-approved at specification level.
- F1–F4 allocation and F5 shared-service boundary: reconciled.
- E5-I01…I20 integration ownership and conditionality: reconciled in §8.14.9.
- L1/L2/L3 and L3-P/L3-A boundaries: reconciled in §8.0-K and §8.14.5–§8.14.7.
- Legacy C1–C6 and former level/test taxonomies: preserved as historical/non-controlling where conflicting; current scope crosswalk recorded.
- Curriculum-source discovery versus verified coverage: accurately separated; source corpus and fixtures remain open L2 coverage evidence, not a blocker to specification-audit closure.
- Technology selection, numeric performance thresholds and implementation/runtime/device/PDF/print evidence: explicitly classified as separate open gates; no pass is claimed.
- Historical interim OPEN/CLOSED snapshots: marked as superseded or historical; current specification-audit status is controlled by §8.14.9.

**Current E5 disposition:** **CLOSED — specification/functional audit only (2026-11-30).** This closure is not production implementation, L2 curriculum coverage acceptance, executable-test completion, CI/device/PDF/print acceptance or release readiness.

**Transition hold:** Although the E5 specification audit is now recorded closed, no next-engine transition is automatic. E6 remains parked. The user must explicitly confirm E5 closure and authorize moving to E6. No implementation, Phase 2.5 or Phase 3 work is authorized by this record.


#### 8.14.13 Formal closure declaration, evidence inventory and remaining gates — 2026-11-30

**Date:** 2026-11-30  
**Branch:** `phase-2-engine-map`  
**Register type:** Formal closure declaration and evidence/gate ledger  
**Controlling audit record:** §§8.14.9–8.14.12 of this document  
---

##### 1. Formal closure declaration

**E5 FUNCTIONAL / SPECIFICATION AUDIT: CLOSED — 2026-11-30.**

The E5 Chemistry Engine functional audit is formally closed at the level of functional scope, architecture, component responsibilities, acceptance specifications, integration ownership, maturity-level allocation, traceability, and audit-register consistency.

This closure confirms that the audit has reconciled and recorded:

- The current release-one scope and the F1–F5 responsibility boundary.
- The C1–C4 component architecture and owner-approved detailed specifications.
- The C1–C4 specification-level acceptance suites.
- The E5-I01…I20 cross-engine / cross-component integration contracts and acceptance definitions.
- The controlling L1/L2/L3 allocation and the distinction between L3-P and L3-A.
- Historical C1–C6 and superseded maturity/test taxonomies as historical, non-controlling material where inconsistent.
- Curriculum source discovery versus actual curriculum coverage evidence.
- The distinction between a bounded renderer PoC and production-engine acceptance.
- The remaining evidence gates and the prohibition on automatic engine transition.

This is a formal **functional/specification audit closure**, not a declaration that the E5 production engine is implemented, production-accepted, release-ready, or fully tested.

##### 2. Closure boundary — what this declaration does not mean

The closure does **not** claim or authorize:

- Completion or approval of production implementation.
- Completion or execution of the full C1–C4, F1–F4, or E5-I01…I20 executable acceptance suites.
- Production-engine CI acceptance.
- Android physical-device acceptance.
- PDF/export/printing parity or printer acceptance.
- Verified coverage of the Yemeni curriculum corpus for Aden and Sana'a.
- Completion of offline knowledge-pack/versioning, persistence, recovery, or production integration gates.
- Approval of technology selection or unmeasured performance thresholds.
- Release readiness.
- Starting Phase 2.5 or Phase 3.
- Starting E6 or treating E6 as the automatic next step.

The only test/build evidence currently closed below is the specifically bounded renderer PoC run. It must not be generalized to the production engine.

##### 3. Evidence ledger — verified existing evidence

Evidence statuses use these meanings:

- **Verified:** directly confirmed from a repository record or GitHub Actions run/artifact metadata.
- **Specified / approved:** accepted as a design or test specification; not evidence of execution.
- **Open:** required evidence has not been established by the records cited here.
- **Not authorized:** work is outside the current authorization boundary.

| ID | Evidence item | Status | Evidence / scope | Limitation |
|---|---|---|---|---|
| EV-01 | E5 functional scope, architecture and responsibility boundaries | **Specified / approved** | Main audit register §§8.0 and 8.14.5–8.14.9 | Specification closure only |
| EV-02 | C1 detailed specification and C1-T01…T15 expected outcomes | **Specified / owner-approved** | Main audit register §8.0 and approval/change-log entries | Does not prove implementation or test execution |
| EV-03 | C2 detailed specification and C2-T01…T17 expected outcomes | **Specified / owner-approved** | Main audit register §8.0 and C2 approval entry | Does not prove implementation or test execution |
| EV-04 | C3 detailed specification and C3-T01…T20 suite | **Specified / owner-approved** | Main audit register §8.0 and C3 approval entry | Does not prove implementation or test execution |
| EV-05 | C4 detailed specification and C4-T01…T20 suite | **Specified / owner-approved** | Main audit register §8.0 and C4 approval entry | Does not prove implementation or test execution |
| EV-06 | F1–F4 allocation, F5 shared-service boundary, and E5-I01…I20 integration contracts | **Specified / reconciled** | Main audit register §§8.0-H, 8.0-K and 8.14.9 | Executable integration evidence remains open |
| EV-07 | L1/L2/L3, L3-P/L3-A and traceability | **Specified / reconciled** | Main audit register §8.0-K and §§8.14.5–8.14.9 | Does not imply implementation maturity |
| EV-08 | Bounded chemistry renderer corpus CI run | **Verified — PASS** | GitHub Actions run [46346332442](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442), job `verify`, commit `122e35df7ee2601ebffe4bdb41799e4f5be2b345` | Isolated PoC corpus only; not production engine |
| EV-09 | Renderer PoC Android release APK build | **Verified — PASS** | Same run; log records `flutter build apk --release` and successful 63.4 MB APK build | Build artifact is a PoC scaffold, not integrated production app |
| EV-10 | PoC APK artifact upload | **Verified — uploaded** | Artifact [e5-renderer-poc-apk](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442/artifacts/15344701061), artifact ID `15344701061`; ZIP size 31,281,151 bytes; SHA-256 `32dbf7ee4e006e9ad2df3c448759e21fa4c6da3d66a73d24a42e2bbde4ad0ce8` | Upload success proves artifact storage, not device installation or app acceptance |
| EV-11 | E5 audit consistency and E6 transition record | **Satisfied — authorization recorded in §8.14.14** | Main audit register §§8.14.12–8.14.14 | Historical hold is preserved as a dated snapshot; current E6 audit authorization is recorded separately |

###### 3.1 Exact interpretation of the PoC CI evidence

Run 46346332442 completed with job conclusion **success**. The job steps recorded successful dependency resolution, renderer corpus test execution, Android scaffold generation, release APK build, and artifact upload.

The workflow log shows the chemistry renderer corpus exercised formula/reaction examples including water, carbon dioxide, charged species, grouped formulas, and reaction notation. The audit record counts the bounded corpus as **20 passing tests**.

The APK build log reports a successful 63.4 MB release APK. The artifact service separately reports a 31,281,151-byte ZIP upload and the SHA-256 digest recorded above.

The run log also contains non-fatal environment/tooling warnings, including an “Already watching path” exception during scaffold generation and Node deprecation warnings. The workflow nevertheless completed successfully. These warnings are retained as observations; they are not silently represented as production validation.

##### 4. Remaining evidence gates

All gates below remain **OPEN** unless a later evidence record explicitly closes them. Their status is independent of the functional/specification audit closure.

| Gate | Required evidence to close | Current status |
|---|---|---|
| G-01 Production implementation | Approved production architecture/technology decision, integrated C1–C4 implementation, and traceable implementation evidence | **OPEN — not established** |
| G-02 Component executable acceptance | Authored and executed C1–C4 executable suites against the actual production implementation, with results and defects recorded | **OPEN — specification suites are not execution evidence** |
| G-03 End-to-end functional acceptance | Executed F1–F4 workflows and E5-I01…I20 integration suite across the real application boundaries | **OPEN** |
| G-04 Curriculum corpus acquisition | Traceable authoritative curriculum/textbook source corpus for the targeted Yemeni grades and tracks, including Aden and Sana'a where available | **OPEN** |
| G-05 Curriculum coverage fixtures | Verified coverage matrix, extracted examples, expected outputs, edge cases and regression fixtures derived from the acquired corpus | **OPEN — source discovery is not coverage proof** |
| G-06 Offline behavior and knowledge packs | Executed offline tests for pack availability, version compatibility, deterministic behavior, update/recovery and missing-data handling | **OPEN** |
| G-07 Android device verification | Physical-device testing on the agreed representative Android device matrix, including rendering, editing, input, stability and resource behavior | **OPEN** |
| G-08 RTL and text/IME integration | Verified mixed Arabic/Latin context, bidirectional layout, keyboard/IME interaction and chemistry notation inside the actual question/editor flow | **OPEN** |
| G-09 PDF/export/print parity | Executed output comparison for formulas, subscripts, superscripts, charges, brackets, equations, page breaks, PDF export and physical printing | **OPEN** |
| G-10 Scientific correctness and validation behavior | Executed validation corpus with expected scientific findings, severity/status separation, teacher intent/override behavior and documented expert review where required | **OPEN** |
| G-11 Persistence and recovery | Save/reopen, serialization round-trip, interrupted-edit recovery, version compatibility and non-destructive legacy preservation evidence | **OPEN** |
| G-12 Performance and resource thresholds | Owner-approved numeric thresholds followed by reproducible measurements on representative devices and realistic curriculum documents | **OPEN — thresholds/measurements not established** |
| G-13 Accessibility and interaction robustness | Executed accessibility and interaction tests for core chemistry authoring/inspection flows | **OPEN** |
| G-14 Production integration and release acceptance | Evidence that the production engine is integrated with Document Core, Command & History, Persistence, Page Flow, and PDF & Print under their approved ownership contracts; final release acceptance | **OPEN** |

##### 5. Evidence admission rules

No gate may be marked closed solely because:

1. A specification or test procedure exists.
2. A test was authored but not executed.
3. A renderer PoC test passed outside the production application.
4. An APK was built or uploaded without physical-device verification.
5. A source or curriculum reference was found without extracted, reviewed and tested coverage fixtures.
6. A screenshot or manual observation exists without a reproducible test identity, build/commit reference, environment and result.
7. A CI run passed a narrower scope than the gate being claimed.

Every future evidence entry should identify, as applicable: evidence ID, requirement/test IDs, repository commit, workflow/run and job, device/OS or output environment, exact result, artifact/link and digest, known limitations, reviewer, and date.

##### 6. Governance and transition status

- E5 functional/specification audit is **CLOSED** as declared in §1; E5 implementation and production acceptance gates remain independently **OPEN**.
- The user explicitly confirmed E5 closure and authorized transition to the E6 functional audit on 2026-11-30. The authorization is recorded in §8.14.14.
- E6 functional/specification audit is active and its detailed draft is recorded in §9. The proposed E6 maturity boundaries remain pending owner review.
- This register is an evidence/gate ledger, not an implementation authorization.
- No production implementation, schema migration, dependency adoption, Phase 2.5 or Phase 3 work is authorized by this transition.

##### 7. Controlling references

1. E5 scope and controlling audit decisions in this document — §§8.0 and 8.14.9–8.14.12.
2. E6 authorization and current transition status — §8.14.14.
3. E6 functional audit specification — §9.
2. [Renderer PoC CI run 46346332442](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442).
3. [Renderer PoC APK artifact 15344701061](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46346332442/artifacts/15344701061).

---

**Final disposition:** E5 functional/specification audit CLOSED. Existing evidence is inventoried with its exact scope. Production implementation, curriculum coverage, end-to-end execution, device, PDF/print and release gates remain OPEN. The user authorized the E6 functional audit on 2026-11-30; E6 implementation and E7/later-engine transitions remain unauthorized pending their separate gates and instructions.

---

#### 8.14.14 User-confirmed E6 audit authorization and transition — 2026-11-30

**Date:** 2026-11-30  
**Working repository:** mmnmmn3232-stack/exam-editor-pro-build  
**Working branch:** phase-2-engine-map  
**Historical reference repository:** Xhdkxnnd/exam-editor-pro — read-only reference; no files or refs changed.

The user explicitly confirmed the E5 functional/specification audit closure and separately authorized proceeding to the E6 Assets Engine functional audit. The earlier transition holds in §§8.14.11–8.14.12 are retained as accurate historical snapshots of the state before this authorization; they are superseded for current transition status only by this entry.

| Item | Verified state | Disposition |
|---|---|---|
| E5 specification audit | CLOSED as declared in §8.14.9 | Remains closed; implementation and production acceptance remain open |
| E6 transition authorization | User explicitly authorized E6 review on 2026-11-30 | Authorization satisfied; E6 functional audit may proceed |
| Historical E6 architecture | Owner-approved 2026-11-19 ID-based image lifecycle decision in the historical phase-2-engine-map research record, §46 | Remains controlling; not reopened or weakened |
| Current E6 research | UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md §“Phase 2 — Assets Engine (E6) Research” reconciles the approved lifecycle with current production-source findings | Used as the current source-reconciliation baseline |
| E6 functional audit | Detailed draft entered in §9 of this register | Active for owner review; proposed L1/L2/L3 boundaries are not yet owner-approved |
| Historical PoC | Three in-memory registry tests passed in old-repository CI run 44600789278 at exact commit 91af349445c7f8912650d41ceaba52b4d400ad8d | Historical narrow evidence only; not production lifecycle acceptance |
| Current new-repository branch CI | Run 46352147175 for head c09744fd80fd745fbe09697223f3117b7386d544 failed during Analyze due unresolved val_latex_flutter imports in the isolated E5 renderer PoC; Test and APK build were skipped | E5/branch-wide Analyze blocker, not an E6 defect; no E6 test execution is claimed for that head |
| E6 implementation | No implementation authorization was given by the audit transition | Not authorized; no production code/schema/dependency changes are implied |
| E7 and later engines | No transition instruction for E7 was given | Remain pending separate user authorization |

**Current transition state:**
- E5 functional/specification audit: **CLOSED**.
- E6 Assets Engine functional audit: **AUTHORIZED — ACTIVE — DRAFT FOR OWNER REVIEW**.
- E6 proposed L1/L2/L3 maturity boundaries: **PENDING OWNER APPROVAL**.
- E6 production implementation, schema migration, dependency adoption and device acceptance: **NOT AUTHORIZED / NOT ESTABLISHED**.
- E7 audit and later-engine transitions: **NOT STARTED; separate authorization required**.
- Phase 2.5 and Phase 3: no start authorization is implied by this E6 audit transition.

**Repository discipline:** All ongoing E6 work and any approved documentation changes are to be made only in mmnmmn3232-stack/exam-editor-pro-build, branch phase-2-engine-map. Xhdkxnnd/exam-editor-pro is retained solely as a historical decision/evidence reference.

**Authority:** This entry records the user's explicit transition authorization and corrects the current status. It does not amend the approved 2026-11-19 E6 lifecycle contract, approve the proposed maturity levels, authorize production implementation, or close any E6 evidence gate.

 
#### 8.14.15 Subsequent E6 owner approval and specification-audit progress — 2026-11-30

This entry supersedes only the outdated E6 owner-review status in §8.14.14. The earlier entry remains a valid record of the state at the time it was written.

| Item | Current verified state | Disposition |
|---|---|---|
| E6 architecture/lifecycle contract | Owner-approved and controlling | Remains approved |
| E6 L1/L2/L3 allocation | Owner explicitly approved all three levels in §9.11.9 | **APPROVED at specification level** |
| Binding safeguards | L1 real backup/restore round-trip; L2 image editing limited to approved product scope; PDF-derived resources avoid unnecessary duplicate storage | Recorded as binding constraints in §9.11.9 |
| Requirement-to-test mapping | Added in §9.11.10, including evidence classes and supplemental E6-L1-T15…T20 / E6-L2-T11…T12 | Specification mapping recorded; test execution not claimed |
| Open-decision disposition | All 16 §9.11.6 items classified as decided, deferred or excluded in §9.11.11 | Disposition recorded; deferred implementation contracts remain open |
| E6 specification audit | Final consistency verification still required under §9.11.11 | **ACTIVE — NEAR CLOSURE — NOT YET DECLARED CLOSED** |
| Production implementation, schema migration, dependencies and device/output acceptance | No such authorization or evidence is recorded by this approval | **NOT AUTHORIZED / NOT ESTABLISHED** |
| E7 audit | No E7 audit authorization is implied | Remains pending separate transition |

**Authority:** This update records the later owner approval and specification-audit progress. It supersedes the earlier “pending owner approval” wording in §8.14.14, but does not close E6's specification audit, authorize production implementation or change the separate E7 transition gate.

#### 8.14.16 E6 specification audit closure status — 2026-11-30

This entry supersedes the “near closure” status in §8.14.15 only. The historical state in §§8.14.14–8.14.15 is retained.

| Item | Current verified state | Disposition |
|---|---|---|
| E6 L1/L2/L3 allocation | Owner-approved in §9.11.9 | Approved at specification level |
| Test/requirement traceability | §9.11.10; 39 unique definitions, no missing referenced IDs or duplicate definitions | Consistency check passed |
| Open-decision disposition | All 16 items classified in §9.11.11 | Recorded; deferred implementation gates remain open |
| E6 functional/specification audit | Closure recorded in §9.11.12 | **CLOSED — specification level only** |
| E6 production implementation and technical contracts | No implementation authorization or completion evidence is implied | OPEN / not authorized by audit closure |
| CI, Android/device, backup/restore, PDF/print and release acceptance | No new execution evidence recorded by this closure | OPEN |
| E7 audit | Not included in E6 closure | Pending separate authorization |

**Authority:** This is the current E6 audit status as of 2026-11-30. It closes only the functional/specification audit and does not authorize implementation or claim execution evidence.




## 9.11 Owner-confirmed storage and document-file decisions — 2026-11-30

**Status key:** The entries below distinguish owner-confirmed functional decisions from preliminary storage-layout rules. They record product/architecture constraints; they do not authorize production implementation, schema migration or dependency changes.

### 9.11.1 Storage boundary decisions

The owner confirmed the following storage principles for E6:

- Structured exam data and the application database remain in the application's private internal data area; the user does not need direct access to the database.
- Application-private working data, temporary imports, generated previews/thumbnails and reproducible derived files remain in app-private storage (using the app's supported Android private-storage locations, including Android/data where appropriate).
- Files the user is expected to browse, copy, move, share or manage belong in the app's user-visible media area under Android/media/com.exam.editor.pro/.
- Asset references stored in the database use stable Asset IDs, not absolute or device-specific file paths. The asset registry resolves each ID to its managed storage location and metadata.
- The proposed user-visible category separation includes Exams/, Question_Images/, Logos/, Imported_PDF/, Exported_PDF/, Backups/ and Deleted/. This directory tree is a preliminary organization proposal; exact nesting, naming, collision handling and Android storage implementation remain to be specified.
- The preliminary retention rule is non-destructive deletion: move deleted user files to a managed Deleted/ area and retain identity/metadata/relationship information for later recovery or permanent deletion. Deleting an exam must not delete a shared asset while any live reference remains.

### 9.11.2 File-category placement decisions

| File/data category | Intended storage | Rationale / qualification |
|---|---|---|
| Database and structured exam/question data | App-private internal data | Not directly user-managed |
| Question images and reusable logos/branding | User-visible Android/media area | User may need to browse or manage these assets |
| Original imported PDF files | User-visible Android/media area | Source files may need to be copied or restored |
| Final exported PDF files | User-visible Android/media area | Open, share and print |
| Backup packages | User-visible Android/media area | User must be able to transfer them |
| Extracted PDF page images and other reproducible derivatives | App-private storage | Regenerable from the retained source PDF where possible |
| Temporary files, previews and thumbnails | App-private storage | Internal working artifacts |
| Built-in templates, fonts and default resources | Application resources/private installation assets | Shipped with the application, not user content |

This table records the owner's preliminary storage direction. It does not replace Android-version-specific permission, scoped-storage, SAF, durability or recovery analysis.

### 9.11.3 Lifecycle invariants

- A file's name or directory is not its identity; Asset ID remains the stable identity.
- A database record must not point to an incomplete, missing or unregistered asset after a failed import/restore.
- An asset may be permanently removed only after checking all live references, including references not currently visible in the editor.
- A deleted exam and its assets are separate lifecycle entities; shared assets remain available to other exams.
- Original files, managed copies, derived files, editable project files, exports and backup packages must remain distinguishable.

### 9.11.4 Authorization boundary

These decisions are architecture/specification inputs only. They do not approve E6 L1/L2/L3 boundaries, production implementation, database migration, storage API adoption, or closure of any E6 acceptance/evidence gate.

---

## 10.1 Owner-confirmed exam creation and saved-document decisions — 2026-11-30

**Status:** Owner-confirmed functional/product decisions recorded ahead of the detailed E7 audit. This subsection is not an E7 audit closure and does not authorize implementation.

### 10.1.1 Creation entry point and document types

When the user selects **Create Exam**, the application presents two distinct document types:

1. **Test (اختبار):** linked to a selected grade, a subject belonging to that grade, a month and a year.
2. **Exam (امتحان):** linked to a selected grade, a subject belonging to that grade, a semester (first or second) and an academic year.

The selection flow for both types is:

- Select the grade.
- Show only the predefined subjects belonging to that grade.
- Select the subject.
- Select the type-specific time/academic period fields.
- Enter a valid document name.
- Only then begin creating the editable document.

### 10.1.2 Grade and subject catalog

- The built-in grade catalog covers first primary through third secondary.
- Each grade has its own predefined subject list; the subject list is filtered by the selected grade.
- The user interface does not provide a free-text subject field or user-facing add/edit/delete controls for subjects.
- The catalog/data model must be extensible to support post-secondary stages later without redesigning the creation workflow.

### 10.1.3 Naming and uniqueness

- A valid name is mandatory before document creation begins.
- A saved exam/test name must not duplicate the name of another saved exam/test, including a name such as “علوم خامس”.
- The original display name is retained as document metadata.
- The name is the basis for the final PDF filename. Filename sanitization and collision handling must not alter the stored display name.
- Grade, subject and the applicable month/year or semester/academic-year values are stored as independent structured metadata, not inferred only from the document name.

### 10.1.4 Editable project file and PDF export are separate deliverables

The owner explicitly approved the following distinction:

- Each saved exam/test has its own editable project document, stored and managed independently so the user can reopen it and continue editing in the application.
- The exported PDF is a separate final-output file generated from that editable project.
- The project file and PDF must not be conflated or treated as interchangeable formats. Their names may be derived from the same user-entered document name, subject to safe filename generation and collision handling.
- Saving the editable project does not by itself imply PDF export; exporting a PDF does not replace or discard the editable project.

### 10.1.5 Implementation boundary

These decisions define the intended user-facing workflow and document lifecycle for the later E7 audit and relevant cross-engine contracts. They do not yet define the full project-file serialization format, extension, versioning/migration policy, save cadence/autosave behavior, conflict policy, or PDF export implementation. Those details require separate specification. No implementation authorization is implied.

### 10.1.6 Deleted-project retention

The owner confirmed the following lifecycle for a saved editable exam/test project when the user deletes it:

- Deletion is a recoverable action, not immediate permanent removal.
- The deleted project is moved to the user-visible Deleted area and retained there for **30 days**.
- During that 30-day retention period, the user may restore the project; restoration returns it to the saved-project area and makes it available for editing again.
- If the project has not been restored by the end of the 30-day period, it is permanently deleted automatically.
- The application must track the deletion timestamp and enforce the retention deadline reliably, including after app restarts.
- Permanent cleanup must not remove shared assets that are still referenced by other live projects. The exact cleanup/retention behavior for project-exclusive assets and related exports must be coordinated with E6 asset-reference rules and specified without breaking restore integrity.

This is an owner-confirmed product rule. The precise expiry boundary, user warning/confirmation UX, restore conflict handling, and treatment of associated exclusive assets/exports remain detailed-specification items.


### 10.1.7 User-directed permanent deletion from Deleted

The owner additionally confirmed that permanent deletion before the 30-day expiry is an explicit user choice:

- While a project remains in Deleted during its 30-day retention period, the user may choose to permanently delete it immediately.
- Choosing **Delete permanently** from Deleted is irreversible; the project is not retained for another recovery window and cannot be restored through the application.
- The 30-day automatic expiry remains in force for projects the user does not manually delete or restore.
- The application must distinguish **Restore** from **Delete permanently** in the Deleted interface and must make the irreversible consequence clear before executing the user's permanent-delete choice.
- This user-directed permanent deletion applies to the project file and its project record. Shared assets must still be retained while referenced by other live projects; cleanup of project-exclusive assets and associated exports follows the separately specified reference and retention rules.

This subsection records the owner's explicit decision. It does not authorize implementation or settle the detailed confirmation UX, exact expiry boundary, or asset/export cleanup mechanics.


### 10.1.8 Exported PDF retention is independent of project deletion

The owner confirmed that an exported PDF is an independent user deliverable and must not be deleted as a side effect of deleting its editable project:

- Once an exam/test has been exported to PDF and the PDF has been saved, deleting the editable project—whether moving it to Deleted, automatic permanent deletion after 30 days, or user-directed permanent deletion from Deleted—must not delete or modify that exported PDF.
- The exported PDF remains in the user-visible export area until the user explicitly chooses to delete the PDF itself.
- Project deletion and PDF deletion are separate user actions with separate lifecycle records; no cascade-delete from a project to its exported PDF is permitted.
- The application must preserve the PDF even if the editable project no longer exists or has been permanently deleted.

This is an owner-confirmed retention rule. It does not authorize implementation or define PDF version naming, duplicate-export handling, or the detailed PDF deletion interface.

---

## 11. Owner-approved architectural principle — extensibility without a predetermined engine count

**Decision date:** 2026-11-30  
**Status:** OWNER-APPROVED ARCHITECTURAL PRINCIPLE  
**Scope:** Governing direction for the product architecture and future engine proposals. This entry records an architectural principle; it is not an implementation authorization.

### 11.1 Decision

Exam Editor Pro shall use an extensible modular architecture that can accommodate future independent engines or modules without imposing a predetermined maximum engine count or requiring the complete future engine inventory to be defined now.

The architecture must preserve clear ownership boundaries and stable, narrow integration contracts so that a genuinely new domain capability can be added with limited impact on existing, unrelated engines.

### 11.2 Current engine-map boundary

- E1–E7 remain the seven engines currently defined and audited by this Phase 2 register. This decision does not renumber, split, merge, expand, or otherwise change their currently recorded responsibilities or audit status.
- Document Core remains the sole final document-state acceptance authority. Command & History, Persistence, PDF & Print, and Page Flow retain the ownership and coordination boundaries recorded in §1.
- Page Flow remains a cross-engine capability, not an additional engine.
- The number of future engines is intentionally not fixed. An engine number or name is assigned only when a distinct domain responsibility has been justified and its charter has been reviewed and owner-approved.
- Not every new feature is automatically a new engine. Capabilities that properly belong to an existing engine must remain within that engine's ownership boundary.

### 11.3 Requirements for a future engine

Before a future engine is accepted into the architecture, its proposal must define and pass review of:

1. A distinct purpose, owned domain, responsibilities, and explicit exclusions.
2. Its own data/state ownership and rules preventing unauthorized mutation of another engine's state.
3. Narrow, documented, version-conscious contracts with the Core and any peer engines it must use.
4. Explicit dependencies, inputs, outputs, failure behavior, and compatibility expectations.
5. Level 1, Level 2, and Level 3 capability boundaries, with completion criteria and acceptance tests using the register's standard audit method.
6. Requirement-to-test traceability and evidence status. Specified, authored, CI-executed, manually verified, and physical-device/output-verified tests must remain distinct.
7. Security, privacy, performance, storage, lifecycle, and operating-cost implications where relevant.
8. A migration and backward-compatibility assessment if existing data or contracts are affected.

A future engine must use the established shared authorities and services rather than bypassing them. In particular, it must not write directly to Persistence or bypass Document Core's final acceptance authority.

### 11.4 Extensibility strategy and anti-overengineering constraint

- Design for extension through cohesive modules and stable boundaries where a real change seam exists.
- Prefer the simplest architecture that supports the current release and the foreseeable integration boundary.
- Do not introduce a generic plugin registry, dynamic plugin loading, microservices, or a universal engine framework merely to anticipate hypothetical requirements.
- Add extension infrastructure only when a concrete engine or integration requirement demonstrates its need and the proposed mechanism has been reviewed.
- A new engine should not require unrelated engines to be rewritten. If a shared contract must change, document the compatibility impact and obtain the required owner approval before implementation.
- Future engines may be developed or released separately where technically justified, but independent deployment is not assumed or required by this principle.

### 11.5 Future AI assistant direction

The AI assistant remains a candidate future engine, provisionally referred to as E8 for planning only. The owner-approved product direction for that future capability is a multi-model assistant offering:

- A genuinely usable model/tier that is completely free to the teacher.
- More capable advanced models offered through paid tiers or paid usage.
- A clear model-choice experience so the teacher can understand and choose the model/tier being used; model selection must not be hidden behind an opaque provider decision.
- Provider isolation through separate provider adapters/integration boundaries, so provider-specific APIs and behavior do not leak into the question/document domain or become hard dependencies of the editor.
- Centralized model routing and controls for quotas, usage limits, cost monitoring and cost containment, rather than scattering provider calls and spending rules throughout the application.
- An architecture that can accommodate more than one provider/model and allow providers/models to be changed without redesigning the core exam editor.

The exact providers, model catalog, routing policy, free-tier limits, paid pricing, billing flow, backend topology, security/privacy controls and implementation contracts require a separate specification and explicit approval. No provider, model, price, quota value or API commitment is approved by this high-level direction.

This decision does not create E8 as an audited or implementation-ready engine, add AI functionality to Release 1, authorize API spending, or authorize production implementation. E8 implementation is deferred until after Release 1. Release 1 must remain fully usable without an AI provider, AI network dependency or AI account.

### 11.6 Scope and authorization safeguards

This principle:

- Does not alter the current Phase 2 seven-engine audit scope or the recorded status of E1–E7.
- Does not close any open audit, test, implementation, CI, device, PDF/print, or release gate.
- Does not authorize a new engine, production code, schema migration, dependency adoption, plugin infrastructure, or a change to the release plan.
- Requires each future engine to receive its own explicit scope, audit, dependency review, acceptance evidence, and owner authorization before implementation.

**Owner decision:** The extensible modular architecture principle above is approved. The architecture must not impose a fixed future engine count; future engines remain subject to separate justification, specification, audit, and approval.



---

## 13. Owner-approved E7 product requirements — question library, question composition, marks and numbering

**Decision date:** 2026-11-30  
**Status:** OWNER-APPROVED PRODUCT / FUNCTIONAL REQUIREMENTS  
**Scope:** Requirements for the E7 Exam & Question domain and its integration with E1–E6, Document Core, Persistence and PDF & Print. This section records approved product behavior; it does not close the E7 audit or authorize production implementation.

**Owner confirmation:** The requirements below were explicitly approved by the owner on 2026-11-30. They are controlling product decisions for E7 and must be reflected in the detailed E7 audit and traceability. Approval is at the product-requirements level only; it does not approve a specific schema, engine-level allocation, production implementation, or test result.

### 12.1 Open-ended question library

The application shall provide an extensible question-template library with no predetermined maximum number of question types. The starter catalog is broad (90+ question forms) and is illustrative rather than a closed enum or exhaustive limit. New templates and genuinely new question forms must be addable without redesigning the foundational question engine or changing unrelated engines.

The teacher must have four equally valid entry paths when adding a question:

1. **Ready-made question library:** searchable, categorized templates that can be inserted and then edited.
2. **Custom question builder:** compose a question from the content blocks and tools selected by the teacher.
3. **Free writing:** start from an unrestricted blank editing area without selecting a template.
4. **My saved questions:** save teacher-created templates/questions for reuse in other exams.

Templates are starting points, not locked formats. Every inserted template remains editable. Question types may be categorized and suggested by grade or subject, but no type is exclusively bound to one grade or subject; the teacher may use an appropriate type in another context.

The initial catalog must cover, at minimum, these families and representative forms:

- **Selection and identification:** single-answer multiple choice; multiple-select; true/false; circle the answer; choose the suitable word; choose the suitable term; identify the correct statement; identify the incorrect statement; choose from pictures.
- **Completion:** fill in the blank; complete a statement; complete a table; complete a verse/text where curriculum-appropriate; complete solution steps; continue a sequence; complete a diagram; supply the missing word; complete sentences using a word bank.
- **Matching and classification:** match two columns; match a word to its meaning; match a picture to its name; classify items; group items; order items; sequence events chronologically; match a term to its definition; identify the odd item; identify common elements.
- **Written, explanatory and language questions:** define; state/list; enumerate; give reasons; explain; clarify; compare; state what is meant by; state importance; identify consequences; give causes; give results; infer; discuss; analyze; summarize; parse/grammatically analyze; extract; correct an error; rephrase; compose a sentence.
- **Problems and applications:** calculate; find the result; solve an equation; prove a relation; prove a statement; draw a geometric figure; measure; convert units; complete problem-solving steps; extract given data; interpret results; read a graph; construct a graph/table; apply a formula; find the unknown.
- **Image- and diagram-based:** label diagram parts; annotate an image; identify a marked location; recognize an image; compare two images; extract information from an image; draw a required figure; complete a drawing; interpret a diagram; identify a direction or path.
- **Geography, history and document analysis:** locate on a map; state a geographic location; read a map; complete a timeline; order historical events; match a person to an achievement; identify a time period; extract information from a source/document; compare two events.
- **Expression and skills:** write an essay; write a letter; write a paragraph; describe a scene; describe an image; state an opinion; propose solutions; complete a dialogue; reorder sentences into a paragraph; write a report.

The catalog must remain data/configuration-driven and extensible. Adding a template must not require a new hard-coded question-engine branch for every template. Where a form needs specialized behavior, that behavior must be introduced through an explicit, reviewed capability contract rather than by silently treating all templates as plain text.

### 12.2 Structured questions and unrestricted composition

A question is a structured domain object with stable identity and explicit relationships; it must not be represented solely as a text snippet inserted into the editor.

The teacher must be able to:

- Create a main question with multiple subordinate questions/parts, preserving explicit parent-child relationships.
- Mix text, one or more images, tables, diagrams, mathematical symbols/equations and other supported content blocks within the same question.
- Interleave content in any order, for example text → image → text → another image.
- Edit and rearrange the question content after inserting a template.
- Create a question entirely by free writing without the library or custom builder.
- Save a teacher-authored question/template and reuse it later.

Question identity and parent-child relationships must remain independent of visual position, displayed numbering and page location.

### 12.3 Image insertion and placement inside questions

For question content, image insertion must support both the device gallery/internal storage and the camera, and a single question must support multiple images.

The teacher controls image placement within the question/editor. Images must be movable horizontally and vertically (left, right, up and down) and must not be forced into one fixed location or one fixed sequence relative to text. The editing experience must allow text and images to be interleaved as described in §13.2.

These requirements must use E6's approved Asset ID, registry, storage, reference-protection and lifecycle rules. Image placement/transform interaction belongs to the appropriate editor/interaction contracts; E7 owns the question-to-content relationship, not E6 asset identity or E1 generic canvas mechanics.

### 12.4 Optional integer-only marks and grading

Marks are optional. The application must not force every question or exam to have marks, nor force the teacher to use automatic distribution.

Approved requirements:

- A main question may have its own mark value.
- Each subordinate part may have an independent mark value.
- Partial marks are supported.
- Marks may be assigned manually or distributed automatically when the teacher requests it.
- The application calculates totals for parts, questions, sections and the complete exam.
- A question or part may be designated as practice/non-scored and excluded from the scored total.
- The teacher may specify the exam's target/final total and distribute marks across questions.
- Changing marks must not alter question content, identity or parent-child relationships.
- **All mark values are integers only. Fractional and decimal marks are explicitly unsupported**, including question marks, sub-question marks, partial marks and section/exam totals. A distribution operation must preserve this integer-only rule and must not silently create fractional values.

### 12.5 Optional numbering

Numbering is optional and must support both automatic and teacher-entered/manual numbering. The supported numbering styles include:

- Arabic-Indic digits: ١، ٢، ٣.
- Western digits: 1, 2, 3.
- Arabic letters: أ، ب، ج.
- Latin letters: A, B, C.
- Roman numerals: I, II, III.
- Hierarchical numbering for main questions and subordinate parts.

The teacher must be able to choose whether numbering continues across pages or restarts at a section boundary, and may configure a separate numbering style for subordinate parts. Changing numbering style must not change question content or identity.

Moving a question must not break its child relationships, marks, identity or numbering configuration. Displayed numbers are derived/presentation identifiers and must not be used as persistent question IDs. The implementation must define deterministic collision and manual-number validation behavior during the detailed E7 audit.

### 12.6 Required architectural boundaries

- Keep question semantics, identity, hierarchy, marks and numbering rules in the E7 domain.
- Keep template/catalog definitions separate from the core question data model so the library can grow without a closed type enum.
- Keep content blocks and their rendering/layout separate from question identity and semantics.
- Use E6 for stable asset identity and lifecycle; do not store device-specific absolute paths as question identity.
- Use E1 for generic page/canvas interaction and placement; do not move question semantics into E1.
- Route accepted document mutations through Document Core and the established Command & History authority; do not write directly to Persistence.
- Preserve schema-v1 documents and existing document semantics; any migration or compatibility change requires a separate explicit specification and evidence.
- Keep the grading engine and numbering engine logically separate, while integrating both with the structured question model.
- Keep all features offline-capable in accordance with the product's Offline-first principle.

### 12.7 Audit and authorization boundary

These requirements are owner-approved product direction and must be incorporated into the E7 audit, requirement-to-test traceability, engine contracts and acceptance-test plan. They do **not** mean E7's functional audit is complete, do not approve a particular schema or library implementation, and do not authorize production code, dependency adoption, schema migration or release.

E7 remains **DRAFT / audit in progress** until its responsibilities, exclusions, Level 1/2/3 boundaries, dependencies, acceptance tests and evidence are reviewed under the register's standard method and explicitly closed. The three capability levels must not be inferred or approved from this product-requirements section.


## 4.8 E1 source-to-requirement evidence — preliminary pass (2026-11-30)

**Scope of this pass:** read-only inspection of the production editor page, page/document model, the standalone editor tools page, and the canvas-related PoC tests. No tests were executed and no production code was changed. E1 remains **OPEN**; this is not an E1 closure review.

| E1 requirement | Source evidence | Current classification |
|---|---|---|
| Finite page presentation | `ExamEditorPage` lays out an A4-sized page surface using a `Stack`, `Positioned` elements and a `RepaintBoundary`. | **Partially implemented** — a fixed single-page viewport surface exists. |
| Page-local element geometry | `ExamElement` stores x/y/width/height; render placement multiplies these values by a display scale. | **Partially implemented** — page-space-like coordinates exist, but the approved unit/origin/precision contract and full transform service are not evidenced. |
| Multi-page navigation | The editor stores a list of pages and exposes page tabs; page add/delete is supported with a current hard limit of three pages. | **Partially implemented** — page navigation exists, but not a general multi-page scene/workspace or virtualization policy. |
| Viewport camera: pan/zoom/focal zoom | The inspected editor page uses a vertically scrolling view and a scale derived from available width. No persistent camera state, pan gesture, focal zoom, centering or camera bounds controller was found in the production editor path. | **Not implemented in inspected production path** |
| Hit testing and selection | Each positioned element is wrapped in a `GestureDetector` with a child only; no tap/selection callbacks or selected-element state are wired there. | **Not implemented in inspected production path** |
| Generic move/resize | The same production `GestureDetector` has no drag/resize callbacks, handles or transform commit path. Element coordinates are rendered but not interactively transformed there. | **Not implemented in inspected production path** |
| Gesture arbitration | No production interaction router or explicit ownership arbitration among text, page, geometry and canvas gestures was found in the inspected editor path. | **Not implemented / not evidenced** |
| Scene rendering and overlays | Page background/template, watermark and positioned elements are rendered. No separate selection/transform overlay layer is present in the inspected page. | **Partially implemented** — basic scene composition only. |
| Shared document/change authority | Editor mutations use local `setState` and call `_save()`/SQLite; the audited path does not show a Document Core acceptance boundary or Command & History commit contract. | **Not implemented in inspected path** |
| Multi-select, marquee, z-order, lock, snapping, guides, culling, accessibility and cache invalidation | No corresponding production E1 feature path was identified in the inspected editor source. | **Not implemented / not evidenced** |

### 4.8.1 PoC evidence must remain separate

The branch contains several `test/engine_poc/canvas_*_poc_test.dart` files covering isolated coordinate transforms, hit testing, pointer/drag accumulation, selection/resize handles, snapping and viewport ideas. For example, `canvas_gesture_poc_test.dart` explicitly describes itself as a widget-level canvas prototype and tests a standalone prototype widget. These files are **PoC/test scaffolding**, not the production `ExamEditorPage` interaction layer.

The presence of these PoCs supports the conclusion that individual E1 concepts have been explored. It does not establish that the production editor imports, invokes or integrates them, nor that E1 acceptance criteria are implemented. Their authored assertions have not been executed in this audit.

### 4.8.2 Standalone tool page boundary

`lib/features/editor/exam_tools_page.dart` contains a local geometry drawing surface with draw/move/resize behavior, alongside math, chemistry and matrix authoring widgets. It is a specialized tool page and its geometry state is serialized into a geometry payload or returned as a captured image. It is not the page-wide generic canvas interaction system described by E1. Its existence must not be counted as production E1 selection/move/resize for arbitrary document elements.

### 4.8.3 Current E1 disposition

- **Confirmed present:** A4 page composition, page-local element coordinates, basic positioned rendering, page tabs, page add/delete, and raster capture boundary.
- **Partially present:** basic scene rendering and multi-page navigation.
- **Not evidenced in the inspected production editor path:** camera pan/zoom, selection, generic drag/move/resize, transform handles, hit testing, gesture arbitration, multi-selection, snapping/guides, z-order controls, locks, viewport culling and accessibility alternatives.
- **PoC only:** coordinate conversion, canvas drag/selection prototypes, transform/resize/snap experiments.
- **Architecture gap:** the current editor mutates local page state and persists it directly; the E1 specification requires changes to pass through shared document/change authority and a commit/cancel lifecycle.

This is a preliminary source-to-requirement pass. It does not settle coordinate origin/unit/precision, legacy compatibility, PDF mapping, or the E1/E2/E4/E6/E7/Document Core integration contracts. Those remain open for the complete Phase 2 cross-engine audit.


# 5.8 E2 source-to-requirement evidence — preliminary production pass (2026-11-30)

**Scope:** Static inspection of the production question editor, question measurement helper, document schema, locale direction wrapper, math-symbol insertion flow, RTL PoC source, text-engine research notes, and coordinate-contract review. No tests or device checks were executed. E2 remains **OPEN**.

## 5.8.1 Production implementation evidence

| Requirement / capability | Source evidence | Classification |
|---|---|---|
| Basic editable text | `_QuestionEditorPage` uses a multiline `TextField` backed by one `TextEditingController`; text is saved as `ExamElement.content`. | **Present — basic plain-text editing** |
| Arabic RTL input | The question editor and question renderer explicitly use `TextDirection.rtl`; `QuestionLayout` measures with RTL direction. | **Present for the current question path**; does not prove full bidi correctness. |
| English/LTR exam content | The outer page direction follows app locale, but the question input, question renderer and question measurement remain explicitly RTL. `ExamDocument` has no persisted exam language or per-paragraph direction field in this branch model. | **Not implemented as a persisted E2 contract** |
| Mixed Arabic/Latin text | A single plain `String` can contain mixed characters and Flutter text primitives render it. | **Partially present**; no authored production-level bidi policy, per-run direction or robust boundary behavior evidence. |
| Whole-question formatting | Font size, bold, italic and alignment are editable and persisted on `ExamElement`. | **Present — element-level only** |
| Inline/range formatting | The source editor exposes whole-question style toggles; content is a single string and no persisted text-run/range schema exists. | **Not implemented** |
| Caret and basic editing | Native `TextField` supplies platform editing primitives; math symbols/templates are inserted at the current selection. | **Partially present**; no product-level acceptance evidence for RTL/LTR cursor navigation, selection extension, paste, IME composition or undo/redo. |
| Constrained measurement | `QuestionLayout.measureHeight` uses `TextPainter` with a constrained width, RTL direction, style and line height 1.45. | **Present — current simple text measurement** |
| Long text and pagination | Question height is measured, but `_buildQuestionSegments` returns one segment and rejects a question taller than the available page area. | **Partial / known limitation** — whole-question page splitting is not implemented. |
| Persisted typography | Font size, bold, italic and alignment are serialized. | **Partial** — no font family, paragraph direction, inline runs, line-height, baseline or shaping metadata. |
| Font resolution/fallback | A font asset is declared in `pubspec.yaml`, but the inspected question TextStyles do not explicitly select a product-owned font family or record font resolution in the document schema. | **Not established** |
| Screen/PDF text parity | PDF export captures the rendered page as PNG. | **Not implemented as semantic text parity**; raster output can preserve appearance but does not validate selectable text, embedded fonts or an independent PDF shaping path. |
| Stable text source serialization | Text is stored as `ExamElement.content` and included in document JSON. | **Present for the current plain-string schema**; any richer format requires versioned compatibility. |

## 5.8.2 Measurable source-level inconsistencies and limits

1. **Editor/render line-height mismatch:** the question input TextField uses `height: 1.55`, while the question renderer and `QuestionLayout` measurement use `1.45`. This is a concrete source-level difference. Its actual visual impact has not been measured; it should be treated as a preview/editing metric parity risk, not a proven clipping defect.
2. **Direction is not canonical text metadata:** RTL is hard-coded in the question editor, renderer and measurement helper. The app-level locale changes the outer UI direction, but does not make the question content direction persist with the document.
3. **Single-string content:** a question body is one string. There is no production ordered TextBlock/TextRun representation for mixed inline images, paragraph direction, independent inline styles or structured content.
4. **Style scope:** font size/bold/italic/alignment apply to the entire question. There is no range selection or inline style persistence.
5. **Question overflow:** the current page reflow can move whole questions between pages; it does not split one long question into multiple text segments. A too-tall question is rejected.
6. **PDF is raster:** current PDF output captures the visible page. It is a visual snapshot, not a semantic text export. It cannot establish text extraction, font embedding, vector glyph shaping or accessible/searchable text.

## 5.8.3 PoC and test evidence — kept separate from production

- `test/engine_poc/text_rtl_poc_test.dart` contains authored tests for RTL constrained measurement, styled TextSpan runs and a TextField accepting a mixed Arabic/Latin value with a caret-at-end assertion.
- These tests are prototype-level and do not demonstrate that the production question editor uses structured text runs or that real Android IME/cursor behavior is correct.
- The Text Engine research note records a historical CI pass for a different branch commit. That is not evidence that this audited branch head has passed the same tests, and no current-branch test run was executed in this audit.
- The research note keeps Flutter native text as the baseline and Flutter Quill as a conditional challenger. Neither a Quill dependency nor a PDF shaping dependency is approved in the inspected `pubspec.yaml`.

## 5.8.4 E2 disposition

**Confirmed present:** plain-text question editing, RTL question rendering/measurement, whole-question font size/bold/italic/alignment, native symbol insertion at caret, constrained TextPainter measurement, and JSON persistence of the current simple text fields.

**Partially present:** mixed-script display, basic native caret/editing, long-question reflow across pages, and bundled-font availability.

**Not implemented or not established:** canonical persisted paragraph direction, English/LTR question direction, structured text blocks/runs, inline formatting, robust RTL/LTR selection and IME acceptance, kashida acceptance, explicit font-resolution metadata, semantic PDF text output, and a versioned rich-text contract.

**Open integration gates:** E2 must agree with E1 on page-space measurement constraints; with Document Core on versioned source serialization; with Command & History on editing/undo semantics; and with PDF & Print on independent shaping, font embedding, page metrics and extraction behavior. The coordinate contract explicitly leaves text metrics and paragraph-direction persistence open.

This is a preliminary evidence record only. It does not approve a text schema, dependency, implementation, migration, or engine closure.


# 6.8 E3 Math Engine — preliminary source-to-requirement evidence (2026-11-30)

**Scope:** Static inspection of the math candidate research, `ExamToolsPage`, production page rendering/insertion paths, document element schema, and math-renderer PoC tests. No tests were run. E3 remains **OPEN**.

## 6.8.1 Production source findings

| Capability | Evidence | Classification |
|---|---|---|
| TeX/LaTeX preview renderer | `ExamToolsPage.mathView()` uses `Math.tex` from the existing `flutter_math_fork` dependency and provides a source TextField plus preview. | **Present in a standalone tool page** |
| Canonical math source | `finishMath()` returns `kind: 'math'` and the trimmed TeX source as `content`; the generic `ExamElement` can store it. | **Partially present** — source representation exists, but no dedicated versioned Math model/schema. |
| Production math element rendering | `ExamEditorPage._elementContent()` recognizes `type == 'math'` and renders its content with `Math.tex`. | **Present as a renderer branch** |
| Integrated add/edit workflow | The inspected production editor's `_add(type)` is called for questions; no caller for `ExamToolsPage`, no `_add('math')`, and no result handler for `ExamToolResult` were found in the inspected production source. | **Not integrated / not evidenced** |
| Source editing after insertion | The standalone tool can initialize from `initialKind == 'math'`, but no production navigation path passes an existing math element into it. | **Not integrated** |
| TeX diagnostics and recovery | `Math.tex` supplies an `onErrorFallback` in the production renderer and preview. | **Partial** — fallback is present; structured diagnostics, error locations and validation policy are absent. |
| Formula layout/measurement | Preview uses a fixed font size and centered container; no MathEngine measurement contract tied to question/page constraints was found. | **Not established** |
| Inline/display mode and direction | Current math renderer uses a centered widget with a fixed font size; no persisted display/inline mode, direction, macro context or style metadata exists. | **Not implemented in canonical schema** |
| Formula selection/editing | Source is edited in a plain TeX TextField in the standalone tool. | **Basic source editing only**; no source-aware formula selection or visual formula editor. |
| PDF parity | PDF export rasterizes the page capture. | **Not established** — no vector/text math export adapter or PDF-specific formula acceptance evidence. |

## 6.8.2 Important integration finding

The repository contains a math authoring screen and a math rendering branch, but the inspected production editor does not connect them into a user workflow. The tool returns an `ExamToolResult`, while the production editor has no observed navigation/result-consumption path for that type. Therefore, the existence of the tool and renderer must not be reported as an end-to-end implemented math engine.

The generic document element type can serialize a `math` element if one is already present, but that is storage compatibility, not proof that a teacher can create, reopen, edit and export such an element through the current production UI.

## 6.8.3 PoC evidence

`test/engine_poc/math_renderer_poc_test.dart` contains authored widget tests for a TeX corpus, an explicit distinction between ordinary TeX chemical projections and direct mhchem syntax, Arabic RTL widget coexistence, and recoverable malformed-TeX fallback. These are source-level test cases only; they have not been executed in this audit. They do not prove complete school-math coverage, integrated insertion/editing, width-aware layout, or PDF fidelity.

The candidate research retains `flutter_math_fork` as the baseline because it is already a dependency, with `val_latex_flutter` and `flutter_tex` as challengers only. No renderer replacement or new package is approved by this evidence pass.

## 6.8.4 E3 disposition

**Confirmed present:** standalone TeX source input and preview, a production rendering branch for generic `math` elements, TeX source storage compatibility, and an error fallback.

**Partially present:** TeX source editing and diagnostics in isolation.

**Not implemented / not established:** an integrated create/open/edit workflow, dedicated versioned math source model, explicit inline/display/direction/style metadata, constrained formula measurement, formula pagination, renderer-neutral adapter contract, and semantic/vector PDF output.

**Open boundaries:** E3 must consume E1 page-space constraints without owning page geometry; coordinate formula/text alignment with E2; use Document Core for canonical source/versioning; use Command & History for atomic edit/undo; and supply a PDF & Print adapter that does not use the editor screenshot as the sole semantic representation.

This is a preliminary production-source audit. It does not approve a new renderer, package dependency, schema, migration, or implementation.


# 7.8 E4 Geometry Engine — preliminary production-source evidence (2026-11-30)

**Scope:** Static inspection of the E4 research note, intersection test matrix, standalone geometry authoring UI, production geometry renderer, document schema, and geometry PoC source. No tests were executed. E4 remains **OPEN**.

## 7.8.1 Production evidence

| Capability | Evidence | Classification |
|---|---|---|
| Basic shape authoring UI | `ExamToolsPage.geometryView()` lets a user draw line/rectangle/circle/triangle, move a selected shape and resize it using a corner handle. | **Present in standalone tool only** |
| Geometry payload | `finishGeometry()` serializes a canvas size and shape list containing kind and rectangle bounds. | **Partial** — generic drawing payload, not semantic geometry schema. |
| Production geometry rendering | `ExamEditorPage._elementContent()` parses a `geometry` JSON payload and paints line, circle, triangle, or rectangle fallback through `CustomPainter`. | **Present — limited renderer** |
| Integrated create/edit workflow | The inspected production editor has no observed navigation/result-consumption path for `ExamToolsPage` / `ExamToolResult`; no geometry insertion caller was found. | **Not integrated / not evidenced** |
| Semantic points and stable references | Geometry payload stores primitive shape kinds and rectangle bounds; no stable point IDs, vertex graph, constraints or dependent-object references. | **Not implemented** |
| Educational constructions | No production construction operations for midpoint, perpendicular/parallel, bisector, projection, triangle centers or intersection-derived points were identified. | **Not implemented / not evidenced** |
| Measurements and units | No geometry-owned length, angle, area, perimeter or unit model is present in the payload or renderer. | **Not implemented** |
| Robust predicates/intersections | No production kernel for segment/line/ray/circle/polygon intersections or degeneracy classification was identified. | **Not implemented** |
| Shape-aware hit testing | The standalone tool performs rectangular selection/move/resize for shapes; the production renderer has no semantic hit-test API. | **Partial in isolated UI only** |
| Deterministic vector export | The page renderer paints basic paths, but PDF export captures the whole page as a raster image. | **Not established for PDF/print** |
| Versioning and persistence | Geometry is stored as an opaque string in generic `ExamElement.content`. | **Partial storage only**; no dedicated geometry schema/version adapter. |

## 7.8.2 Important distinction: tool prototype vs product engine

The standalone geometry screen contains real local pointer interactions and a small set of drawing primitives. However, its result is returned through `ExamToolResult(kind: 'geometry', content: ...)`, and no production caller was found in the inspected editor source. Its local mutable shape list is not the canonical document geometry model, does not establish stable semantic identities or construction dependencies, and does not participate in the shared Document Core / Command & History lifecycle.

The production `_GeometryElementPainter` is also narrower than the standalone tool: it interprets stored rectangles as line endpoints, oval bounds, a fixed triangle derived from the rectangle, or a rectangle. It does not reconstruct a rich geometric construction graph.

## 7.8.3 PoC evidence

`test/engine_poc/geometry_primitives_poc_test.dart` contains authored pure-Dart prototypes for line/circle/rectangle/triangle/angle/arc hit testing, angle calculation, tolerance behavior and immutable control-point movement. The separate intersection matrix documents expected outcomes for segment/segment, segment/circle, circle/circle, ray and polygon cases. These are prototype code and authored specifications, not production integration or executed test evidence. The matrix itself records the runtime status as pending.

## 7.8.4 E4 disposition

**Confirmed present:** isolated drawing UI for four basic shape kinds; local shape movement/resizing; generic JSON storage compatibility; a limited production renderer for line/circle/triangle/rectangle; and exploratory geometry primitives/acceptance specifications.

**Partially present:** shape drawing and hit testing in a standalone authoring surface; generic rendering of pre-existing geometry payloads.

**Not implemented / not established:** integrated geometry creation/editing in the exam workflow, semantic point/shape identities, construction/dependency graph, constraints, measurements/units, robust intersection kernel, degeneracy policy, geometry-specific selection contract, and vector PDF output.

**Open boundaries:** E4 consumes page-space geometry and interaction routing from E1; delegates label text to E2 and formulas to E3; stores typed geometry through Document Core and Command & History; and supplies semantic/vector output to PDF & Print. Geometry must not be flattened into a screenshot as its canonical representation.

This is a preliminary source audit, not approval of a geometry model, third-party package, migration or production implementation.


# 8.8 E5 Chemistry Engine — preliminary production-source evidence (2026-11-30)

**Scope:** Static inspection of the E5 chemistry research note, standalone chemistry authoring UI, production element renderer, renderer PoC project and generic document schema. No tests or release builds were run. E5 remains **OPEN**.

## 8.8.1 Production evidence

| Capability | Evidence | Classification |
|---|---|---|
| Reactant/product authoring | `ExamToolsPage.chemistryView()` provides editable reactant/product rows, coefficients and a reaction-arrow selector. | **Present in standalone tool only** |
| Source payload | `finishChemistry()` serializes reactants, products, coefficients and arrow into JSON. | **Partial** — generic opaque content payload, no dedicated versioned chemistry schema. |
| Formula formatting in tool preview | A local helper converts digits to subscript glyphs and terminal +/- to superscript charge glyphs. | **Partial visual heuristic** — not a chemistry parser or complete notation model. |
| Production chemistry rendering | `ExamEditorPage._elementContent()` parses reaction JSON and concatenates raw formula/coefficient strings into a basic LTR `Text` widget with a rendered arrow. | **Present as a limited renderer branch** |
| Integrated create/open/edit workflow | No production caller for `ExamToolsPage` or `ExamToolResult` was found in the inspected editor source. | **Not integrated / not evidenced** |
| Formula semantics | Formula strings remain unparsed strings; no atom/group/charge/state-symbol structure or source-span model exists in the inspected production schema. | **Not implemented** |
| Equation validation/balancing | No atom-count validation, charge conservation, reaction validation or coefficient-balancing engine was found in production source. | **Not implemented** |
| Chemical notation coverage | The tool handles simple strings and a small arrow set. No production support is evidenced for full ionic notation, state symbols, conditions, organic structures or broad mhchem syntax. | **Not established** |
| Error diagnostics | JSON parse failures fall back to displaying the raw content; no chemistry-specific parse diagnostics or source locations exist. | **Not implemented / minimal fallback only** |
| PDF/print | Current page export is raster capture. | **Not established** for chemistry-specific vector or semantic output. |

## 8.8.2 Preview/output mismatch risk

The standalone chemistry preview formats formula digits into subscript glyphs and terminal charges into superscript glyphs. The production renderer branch currently concatenates the stored formula strings directly into a plain `Text` widget. Therefore the authoring preview's visual treatment is not demonstrably reproduced by the production document renderer. This is a source-level discrepancy; its rendered impact has not been measured.

The current chemistry arrow handling is also limited to three recognized arrow values, with a default forward arrow. The research corpus requires broader conditions/arrow behavior and chemistry-specific edge cases.

## 8.8.3 PoC evidence and candidate status

The repository contains `poc/e5_renderer`, a separate renderer comparison app showing the incumbent `flutter_math_fork` and the `val_latex_flutter` candidate. This is an isolated PoC project, not the primary application workflow. The chemistry research explicitly treats package claims as candidates requiring corpus validation and does not approve a renderer or dependency. The current app `pubspec.yaml` contains `flutter_math_fork` but no `val_latex` or `flutter_tex` dependency.

The research note defines a broader C1-C3 validation suite and release gates, including formula semantics, reaction processing, diagnostics, source preservation and PDF output. The authored PoC and candidate documentation do not prove those gates have passed. No test or build was executed in this audit.

## 8.8.4 E5 disposition

**Confirmed present:** isolated reactant/product row editor, coefficients and a small arrow selector; JSON serialization of that limited equation payload; a production renderer branch for pre-existing chemistry payloads; and a separate renderer comparison PoC.

**Partially present:** simple formula display and limited subscript/superscript visual formatting in the standalone preview.

**Not implemented / not established:** integrated creation/editing in the main exam flow, typed formula model, robust subscript/superscript/charge/state-symbol semantics, chemical parsing, equation validation, balancing, diagnostics, broad school-level notation coverage, and PDF parity.

**Open boundaries:** E5 owns chemistry semantics and reaction processing; E3 may provide math-rendering infrastructure but must not silently substitute generic TeX rendering for chemical semantics; E2 owns surrounding Arabic text/labels; E1 owns page interactions; Document Core/Command & History own versioned persistence and edits; PDF & Print consumes semantic chemistry output through a dedicated renderer adapter.

This is a preliminary source audit only. It does not approve F1-F4 implementation, a renderer package, a schema migration or production changes.


## 9.12 E6 production-source evidence reconciliation — 2026-11-30

**Purpose:** Reconcile the already owner-approved E6 lifecycle/specification contract (§§9.11.9–9.11.12) with the actual production source on this branch. This is an implementation-evidence addendum, not a reopening or replacement of the approved E6 specification. No code, tests or builds were executed.

### 9.12.1 Production evidence

| Approved E6 concern | Current production evidence | Classification |
|---|---|---|
| Stable AssetId identity | `ExamElement.content` stores filesystem paths for images/backgrounds; `ExamSheetSettings.logoPath` stores a path. No stable asset ID or central registry exists in the production model. | **Not implemented** |
| Managed copy for school logo | Gallery-selected logo is copied into app-owned `ProfessionalExamEditor/Branding/school_logo<extension>`. | **Partially present** — one dedicated branding path. |
| Gallery/camera import for document images | The inspected `ImagePicker` call uses `ImageSource.gallery` only for the school logo. No production image-element gallery/camera insertion flow was found. | **Not implemented for page/question images** |
| File import | `FilePicker` is used for PDF import and JSON backup import. | **Present for those workflows only**; not a general image-asset import contract. |
| Asset metadata | No production registry records MIME type, byte length, dimensions, source, checksum, variants, ownership or references. | **Not implemented** |
| Asset references in document | Page image and PDF-background elements store a path in generic `content`; logo path is stored separately in sheet settings. | **Legacy path references only** |
| Backup portability | Backup export embeds image and PDF-background bytes as Base64 keyed by their paths and imports them into app-managed directories. Missing referenced page image files abort backup export. | **Partially present** — path-based backup mechanism, not the approved ID/manifest lifecycle. |
| Embedded PDF project restore | PDF project payload restores path-keyed image/background bytes into a generated `RestoredAssets` directory; logo is handled separately. | **Partially present** — legacy compatibility behavior. |
| Missing/corrupt asset handling | Backup detects missing files for referenced page images; rendering shows a broken-image fallback. No central resolver, typed missing-reference state or repair workflow was found. | **Partial** |
| Crop/resize/rotate/flip and derived variants | No integrated image editing/variant lifecycle was found in the production editor path. | **Not implemented / not evidenced** |
| Deletion/reference-count/reconciliation | No central asset ownership graph, reference count, safe shared-asset deletion or orphan reconciliation was found. | **Not implemented / not evidenced** |
| Retention/security lifecycle | The approved E6 contract contains explicit retention and safe lifecycle requirements; the inspected production path does not show the full governed retention/reconciliation/security service. | **Not implemented / not evidenced** |

### 9.12.2 PoC evidence — separate from production

`test/engine_poc/assets_registry_poc_test.dart` defines a research-only `PoCAssetRecord` with ID, filename, MIME type and bytes, plus a small in-memory registry that rejects duplicate IDs, resolves known IDs and returns null for unknown IDs. Authored tests cover ID/byte round-trip, duplicate-ID rejection and unknown-reference behavior.

The PoC source explicitly states that it is not the production asset schema. It does not yet demonstrate filesystem-managed lifecycle, import from camera/gallery/files, image transformations, variant provenance, durable registry persistence, reference ownership, deletion/garbage collection, 30-day retention, transactional restore, or PDF integration. Its tests were not executed in this audit.

### 9.12.3 Approved contract versus current implementation

The E6 functional/specification audit and L1/L2/L3 allocation are already **CLOSED at specification level** by §9.11.12. This source review does not reopen that approval. It establishes that the current production app remains on the legacy path-based asset mechanism and does not yet implement the approved stable-ID lifecycle.

The approved binding safeguards remain controlling:
- L1 must demonstrate a real backup/restore round-trip, not merely an in-memory registry.
- L2 image editing must stay within the explicitly approved product scope.
- PDF-derived resources must avoid unnecessary duplicate storage while preserving the approved recovery/portability behavior.

### 9.12.4 E6 disposition

**Confirmed present:** app-managed copy of the school logo; path-based rendering of existing image/background elements; path-keyed Base64 backup and embedded-project restore; and a research-only stable-ID registry PoC.

**Partially present:** managed storage for branding, backup portability and basic missing-image fallback.

**Not implemented / not evidenced:** production AssetIds, central registry/resolver, general image import into page/question content, camera support, metadata/variant pipeline, crop/rotate/flip lifecycle, reference ownership/deletion safety, orphan reconciliation, retention enforcement, and complete restore-integrity guarantees.

**Boundary reminder:** E6 owns asset identity, payload, managed storage and lifecycle. E1 owns placement/selection/transform interaction; E7 owns question composition/semantics; Document Core owns acceptance of references; Command & History owns reversible reference changes; Persistence owns durable registry/document storage; PDF & Print consumes resolved assets and controls output embedding.

This source evidence does not authorize production implementation or schema migration and does not change the specification-level closure status.


# 14. Shared Systems — independent cross-engine audit register (2026-11-30)

**Purpose:** Record cross-engine integration facts that affect the seven engine findings. These shared systems are not extra engines. This is a static source review; no runtime tests, CI, print jobs or PDF visual comparisons were executed.

## 14.1 Document Core

**Active companion working audit:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md) contains the detailed Document Core chronology, source reconciliation, owner gates and closure-readiness record. It remains an active companion artifact and is not scheduled for deletion. The comprehensive register remains the controlling cross-engine evidence register; the dedicated [Document Core Functional Audit](PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md) and [Owner Decision Brief](PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md) are also active companion records within their stated scopes.

| Required responsibility | Current source evidence | Classification |
|---|---|---|
| Canonical document/page/element model | `ExamDocument`, `ExamPage`, `ExamElement` provide a basic generic document model. | **Partially present** |
| Typed domain content | `ExamElement.type` and `content` are generic string fields; specialized math, chemistry, geometry, images and questions are not represented through dedicated typed payloads in the canonical model. | **Not implemented** |
| Sole acceptance authority | Editor changes are applied through local state and saved; home creation, legacy import and backup restore also save directly. No shared Core acceptance service is present in inspected production paths. | **Not implemented / not evidenced** |
| Document-wide invariant validation | No central validation boundary for IDs, page bounds, typed references, cross-engine relationships or question/page-flow invariants was found. | **Not implemented / not evidenced** |
| Versioned migration adapters | Document schema version is persisted, but the inspected model primarily reads/writes current generic JSON; database v1→v2 migration adds only the `grade` column. | **Partial version metadata; no full domain migration layer evidenced** |
| Atomic document + asset acceptance | No transaction boundary coordinating document state and related asset writes/references was found in the inspected flows. | **Not implemented / not evidenced** |

**Finding:** A serializable document model exists, but it is not yet the approved Document Core authority. Generic serialization and direct database persistence must not be mistaken for canonical validation/acceptance.

## 14.2 Command & History

- The inspected editor mutates local page/document state using `setState`, then calls `_save()` or a direct database save.
- No production command model, command dispatcher, reversible mutation record, undo/redo stack, command coalescing or shared mutation gateway was found in the tracked source tree reviewed.
- Legacy import and backup restore independently call `ExamDatabase.instance.save()`; these flows do not demonstrate a shared command/acceptance hand-off.

**Classification:** **Not implemented / not evidenced in production.** This is a cross-cutting architecture gap, not an E1-only omission. E1–E7 interactions, imports, restore and other mutation sources need a common command lifecycle while Document Core remains the sole acceptance authority.

## 14.3 Persistence

| Capability | Current source evidence | Classification |
|---|---|---|
| Durable local storage | SQLite via `sqflite`, table `exams`. | **Present** |
| Document retrieval | Query all rows ordered by `created_at`, deserialize to `ExamDocument`. | **Present for current schema** |
| Schema migration | Database version 2; upgrade from v1 adds `grade` column. | **Present but narrow** |
| Save semantics | `insert` with `ConflictAlgorithm.replace`. | **Present; replace-style write** |
| Transactional multi-resource lifecycle | No coordinated transaction with asset registry, document acceptance or history was found. | **Not implemented / not evidenced** |
| Revision history/recovery | No accepted revision journal, autosave snapshot history or crash-recovery protocol was found in the inspected database service. | **Not implemented / not evidenced** |

Persistence exists as a working storage service for the current document shape. It is not evidence of the approved accepted-state persistence architecture or transactional consistency.

## 14.4 Page Flow

- Current question placement uses fixed start/bottom Y values, fixed width and gap, and a maximum of three pages in the editor path.
- Reflow orders logical question groups from page contents and Y positions, then moves whole question segments to later pages.
- The current segment builder returns exactly one segment per question; a question exceeding the available page height is rejected rather than split.
- Non-question elements are retained in the per-page rebuild list, but the inspected reflow logic is question-centric and does not establish a general flow/layout engine for all typed content.
- No shared page-flow service with E2 text break data, E7 logical-question constraints, E1 page geometry and Document Core acceptance was found.

**Classification:** **Partial, specialized legacy question reflow only.** Page Flow is a cross-engine capability, not an eighth engine, and remains an integration gap.

## 14.5 PDF & Print

| Capability | Current source evidence | Classification |
|---|---|---|
| Visual PDF creation | Editor captures each visible page via `RenderRepaintBoundary.toImage()`; export service places PNG images into fixed A4 PDF pages. | **Present — raster visual export** |
| Print hand-off | Generated PDF bytes are passed to `Printing.layoutPdf`. | **Present** |
| Editable project portability | PDF attachment `exam_editor_project.json` embeds document JSON and path-keyed Base64 assets; restore recognizes that attachment format/version. | **Partially present** |
| Semantic text/vector output | Page content is represented as page PNGs in the PDF. | **Not implemented** |
| Page-specific physical geometry | Export uses `PdfPageFormat.a4` for every page regardless of each `ExamPage.width/height`. | **Not implemented as source-page-specific mapping** |
| Font embedding/text extraction parity | Raster output does not establish selectable/searchable text, embedded font correctness or PDF shaping parity. | **Not established** |
| Independent canonical renderer | Export depends on the active editor widget tree and its RepaintBoundary capture. | **Not implemented** |
| Output clipping/print acceptance | No physical printer or page-size comparison was performed in this audit. | **Unverified** |

**Finding:** PDF & Print is operational for visual export and print hand-off, but it is not yet an independent semantic renderer consuming canonical typed document state. Its raster output and embedded recovery payload serve different purposes and must remain separately assessed.

## 14.6 Cross-system disposition

| Shared system | Current disposition | Critical dependency for engine completion |
|---|---|---|
| Document Core | Basic serializable model only; acceptance authority absent | Required for typed content, document invariants and safe mutation acceptance |
| Command & History | No shared production lifecycle evidenced | Required for consistent edits, undo/redo, import/restore and atomic commit/cancel |
| Persistence | SQLite storage exists; accepted-state/asset transaction contract absent | Required for versioned state, migrations, recovery and asset consistency |
| Page Flow | Fixed question-only reflow; one segment per question | Requires E1 page constraints + E2 measurement + E7 logical question semantics + Core acceptance |
| PDF & Print | Raster export and print hand-off exist; project attachment supports recovery | Requires canonical typed state, page-specific geometry, E2/E3/E4/E5 render adapters and E6 resolved assets |

These findings reinforce the approved Document Core precedence decision with an important status distinction: settle the minimum E1 page-space contract; **consume and integrate the already owner-approved E6 AssetId/reference/lifecycle boundary** rather than reopening its specification approval; complete the remaining E7 logical-question/Part/fragment technical contract; and resolve the Command & History hand-off before freezing Core's spatial/content invariants. Persistence may proceed in parallel but must store only Core-accepted state. Specialized E2–E5 content semantics integrate through typed adapters; PDF & Print consumes canonical accepted state without redefining it.

This section records current implementation gaps only. It does not authorize Document Core implementation, schema migration, Command & History implementation, a new PDF renderer, or Phase 3 commencement.


## 14.7 Three-level audit crosswalk for the five shared systems

**Status:** Source-to-requirement audit draft, not an owner-approved expansion or reclassification of Phase 2 scope.

The existing shared-system register (§14.1–§14.5) did not allocate each shared system's requirements to L1/L2/L3. The general audit template in §2 defines the levels as minimum integrated capability, complete foundational capability, and advanced/future capability. E7 §15.6 provides a concrete cumulative L1/L2/L3 example, but it does not automatically approve the same detailed scope for every shared system.

For traceability, this audit uses the following **provisional crosswalk**:
- **L1 — minimum integrated foundation:** the smallest end-to-end contract needed for a valid, safe document workflow.
- **L2 — complete foundational capability:** complete cross-engine lifecycle and acceptance coverage for the approved release scope.
- **L3 — production maturity/future readiness:** measured reliability, recovery, scale, diagnostics and safe extension seams.

These labels are an audit organization aid derived from the register's common level vocabulary. They are **not a new owner-approved feature scope**. Any capability not grounded in an existing approved requirement or architectural boundary is marked "scope not defined" rather than silently promoted to a requirement.

### 14.7.1 Document Core — requirement-to-source trace

| Requirement / boundary | Level mapping | Production source inspected | Finding |
|---|---|---|---|
| REQ-DATA-001 — canonical model independent of PDF | L1 | lib/models/exam_document.dart:4–52 | **Partial:** serializable ExamDocument exists, but it is a generic data carrier, not a Core acceptance service. |
| REQ-DATA-002 — Document/Page/Question/Element/Asset/Style relationships | L1–L2 | lib/models/exam_document.dart:170–238 | **Partial/absent:** Document, Page and Element classes exist; Page has no stable ID; Question and Asset are not first-class canonical entities; style is embedded as fields. |
| REQ-DATA-003 — stable identity | L1 | lib/models/exam_document.dart:4–20, 191–222 | **Partial:** document and element IDs exist; page IDs and dedicated logical-question identity are not first-class. questionGroupId is optional fragment metadata, not a complete question entity. |
| REQ-DATA-004 — persisted formatting | L1–L2 | lib/models/exam_document.dart:191–238 | **Partial:** basic font size, bold/italic, alignment and side labels serialize; font family, persisted text direction, rich runs and specialized typed style contracts are not represented here. |
| REQ-DATA-005 — legacy database compatibility | L1–L2 | ExamDocument.fromMap(); lib/data/exam_database.dart:15–33 | **Partial:** schema version defaults to 1 and database v1→v2 adds grade; no general document-schema migration adapter or profile-aware migration pipeline is evidenced. |
| Sole final acceptance authority (governance boundary §1.9) | L1 | exam_editor_page.dart:97–123, 351–358; exam_database.dart:47–50 | **Absent:** editor saves directly to SQLite; no Core validate/accept/reject service is called. |
| Document-wide invariants and typed-content admission | L1–L2 | exam_document.dart; editor save path | **Absent:** no central validation for unique IDs, page geometry, typed payloads, asset references, logical question relations or cross-engine invariants was found. |
| Atomic acceptance of document plus related assets | L2 | backup_service.dart:15–55, 64–108 | **Absent:** asset files are written before reconstructed document save; no shared transaction/rollback with canonical document acceptance is evidenced. |
| Revision, migration and recoverability hardening | L3 | No production revision journal or Core migration adapter found in inspected source | **Not evidenced; detailed L3 Core requirements are not separately specified.** |

**Document Core level disposition**
- **L1:** not met. The generic serializable model is a partial substrate; stable page/question identities, typed admission, central invariants and sole acceptance are missing.
- **L2:** not met. Cross-engine typed validation, atomic document/asset acceptance and complete non-destructive migration are not evidenced.
- **L3:** not assessable as a closed requirement set. Production revision/recovery maturity is absent, but the exact shared-Core L3 acceptance budget has not been approved as a separate specification.

### 14.7.2 Command & History — requirement-to-source trace

| Requirement / boundary | Level mapping | Production source inspected | Finding |
|---|---|---|---|
| REQ-PDF-005 — centralized Undo/Redo | L1–L2 | exam_editor_page.dart:68–75, 97–123, 351–358 | **Absent:** local setState and direct save are used; no command or history API appears in the production mutation path. |
| REQ-UI-002 — prevent accidental edits / clear editing operations | L1 | exam_editor_page.dart | **Partial:** UI-specific edit screens exist, but no shared mutation gateway or accepted command lifecycle is evidenced. |
| REQ-Q-001/002/003 — reorder/swap while preserving content and identity | L2 | exam_editor_page.dart:761–895 | **Partial/absent:** logical questions are reconstructed and reflowed during edit; no general reorder/swap command API, undo record or preservation contract is evidenced. |
| Preview → one accepted logical change; cancel leaves no mutation (E1 boundary §4.2) | L1 | Editor mutation/save paths | **Absent:** no shared transient-preview/commit/cancel command contract is evidenced in production. |
| Import/restore through the same mutation boundary | L2 | legacy_import_service.dart final save; backup_service.dart:106–108 | **Absent:** import and restore save directly to ExamDatabase, bypassing a shared command/Core acceptance hand-off. |
| Undo/Redo grouping, coalescing and cross-engine command coverage | L2 | Tracked production source tree | **Not implemented / not evidenced.** |
| Persisted history, crash-safe replay and advanced diagnostics | L3 | Tracked production source tree | **Not evidenced; separate L3 acceptance requirements are not specified.** |

**Command & History level disposition**
- **L1:** not met; no common command dispatch/acceptance boundary is present.
- **L2:** not met; undo/redo, reversible operations, coalescing and import/restore integration are absent from production evidence.
- **L3:** not assessable as a formally defined shared-system scope; no persisted command journal or replay mechanism was found.

### 14.7.3 Persistence — requirement-to-source trace

| Requirement / boundary | Level mapping | Production source inspected | Finding |
|---|---|---|---|
| REQ-DATA-005 — SQLite and legacy compatibility | L1 | lib/data/exam_database.dart:14–33 | **Partial/present:** SQLite table and v1→v2 migration exist; migration only adds grade. |
| Durable save/read/delete | L1 | exam_database.dart:47–61 | **Present for current schema:** save uses ConflictAlgorithm.replace; all deserializes records; delete is available. This does not prove accepted-state authority. |
| Save/reopen persistence | L1 | test/exam_database_test.dart | **Test authored:** test covers save, close/reopen, update and delete. Execution status was not established in this static audit. |
| Versioned domain migrations and legacy preservation | L1–L2 | exam_document.dart:10, 39–52; exam_database.dart:30–33 | **Partial:** document schema version field exists; no domain migration chain, validation adapter or multi-version fixture matrix is evidenced by this service. |
| Atomic document + asset lifecycle | L2 | backup_service.dart:64–108; exam_pdf_export_service.dart:72–103 | **Absent:** asset extraction/writes and database save are sequential operations without a coordinated transaction or rollback boundary. |
| Backup/restore portability | L2 | backup_service.dart:15–55, 64–108 | **Partial:** path-keyed Base64 export/restore exists; missing source image can fail export; restore writes files then saves document. This is not the approved ID-based asset lifecycle. |
| Revision journal, crash recovery, conflict/recovery semantics | L2–L3 | exam_database.dart | **Not evidenced:** no accepted revision history, autosave snapshot journal or crash-recovery protocol in the inspected database service. |
| Integrity and failure-injection coverage | L3 | Current tests listed in repository tree | **Not established:** tests exist for basic persistence/backup-related round trips, but no executed failure-injection evidence was reviewed here. |

**Persistence level disposition**
- **L1:** partially met for local SQLite CRUD and basic save/reopen; not met as the persistence layer for Core-accepted state because the Core boundary is absent.
- **L2:** not met; complete migration, atomic document/asset operations and recovery are missing.
- **L3:** not evidenced; no measured crash-recovery, revision integrity or failure-injection acceptance result is available.

### 14.7.4 Page Flow — requirement-to-source trace

| Requirement / boundary | Level mapping | Production source inspected | Finding |
|---|---|---|---|
| REQ-PAGE-001/002 — preserve page dimensions and support page presets | L1 | exam_document.dart:170–188; exam_pdf_export_service.dart:27–35 | **Partial/contradictory:** page model stores width/height, but PDF export forces A4; per-page physical mapping is not honored. |
| REQ-PAGE-003 — page-space geometry independent of screen | L1 | exam_document.dart:170–188, 191–238 | **Partial:** stored numeric geometry exists; a complete conversion/measurement/flow contract is not evidenced by the inspected Page Flow path. |
| REQ-Q-005 — move questions between pages (proposed) | L1–L2 | exam_editor_page.dart:810–895 | **Partial:** automatic question reflow across pages exists, but it is not a general teacher-directed move/reorder service. |
| Question continuation and logical identity | L1 | _buildQuestionSegments() at exam_editor_page.dart:734–759 | **Partial:** questionGroupId metadata exists, but the production builder always returns one segment; oversized questions are rejected. |
| Multi-page question composition with text measurement | L2 | exam_editor_page.dart:734–895; lib/features/editor/question_layout.dart | **Partial:** question height uses local measurement and whole questions are moved between pages; no break-aware E2 measurement contract or cross-engine flow service is evidenced. |
| Flow of typed text/math/geometry/chemistry/assets and non-question content | L2 | Editor reflow path | **Absent as a general service:** non-question elements are retained, not composed/reflowed by a shared typed-content flow engine. |
| Deterministic overflow, fragmentation, page capacity and recovery | L2–L3 | exam_editor_page.dart:734–895 | **Partial/absent:** hard three-page cap and single-segment policy; no general overflow/fragmentation or recovery contract. |
| Performance, large-document virtualization and flow diagnostics | L3 | Tracked production source tree | **Not evidenced; detailed shared Page Flow L3 requirements are not separately specified.** |

**Page Flow level disposition**
- **L1:** partial; basic question-only placement/reflow exists, but logical fragmentation and page geometry/output mapping remain incomplete.
- **L2:** not met; no general cross-engine flow service, typed content measurements or robust fragmentation/overflow handling.
- **L3:** not assessable as an approved scope; large-document/performance hardening is not evidenced and needs explicit acceptance criteria.

### 14.7.5 PDF & Print — requirement-to-source trace

| Requirement / boundary | Level mapping | Production source inspected | Finding |
|---|---|---|---|
| REQ-PDF-001 — preserve original editable content; no default flattening | L1 | exam_editor_page.dart:289–305; exam_pdf_export_service.dart:27–35 | **Partial/contradictory:** project JSON is attached for recovery, but visual PDF pages are rasterized page captures. Editable attachment does not make visible PDF content semantic/editable. |
| REQ-PDF-002 — Original+Overlay / Selective Reconstruction / Full Rendering | L1–L2 | Export service and editor capture path | **Not evidenced as an integrated hybrid policy:** current export captures rendered page images; no per-content selective reconstruction strategy was found. |
| REQ-PDF-003 — unified preview/PDF/print reference | L1–L2 | exam_editor_page.dart:289–348; exam_pdf_export_service.dart:27–35 | **Partial:** PDF is captured from the editor widget, which gives a visual source relationship, but fixed A4 wrapping and raster output do not prove physical geometry or semantic parity. |
| REQ-PDF-004 — centralized fonts and PDF font fidelity | L2 | Export service | **Not established:** raster output cannot prove embedded fonts, selectable text or text-extraction/shaping parity. |
| REQ-PAGE-001/002 — preserve source page size; support A4 without forced conversion | L1 | exam_pdf_export_service.dart:27–35 | **Not met:** every generated page uses PdfPageFormat.a4, independent of ExamPage.width/height. |
| Print hand-off | L1 | exam_editor_page.dart:328–333 | **Present:** generated PDF bytes are passed to Printing.layoutPdf; physical printer fidelity remains unverified. |
| Editable project portability | L1–L2 | exam_pdf_export_service.dart:38–67, 72–103 | **Partial:** project JSON and path-keyed Base64 assets are embedded; restore compatibility is not equivalent to a semantic PDF renderer. |
| Semantic text/vector output, page boxes and independent canonical renderer | L2 | exam_pdf_export_service.dart | **Not implemented:** renderer consumes editor screenshots; output pages are PNGs placed on fixed A4 pages. |
| Physical print fidelity, font/image clipping and device/environment verification | L2–L3 | test/exam_pdf_export_integration_test.dart | **Not established:** test source checks PDF signature, page count and attachment round-trip; it does not prove page-box dimensions, text extraction, font embedding, 100% physical print or visual parity. |
| Performance, output diagnostics and deterministic regression corpus | L3 | Current PDF test source | **Not established:** no measured output/performance or physical print evidence was produced in this audit. |

**PDF & Print level disposition**
- **L1:** partial; visual PDF creation, project attachment and print hand-off exist, but source page geometry and non-destructive visual semantics are not satisfied.
- **L2:** not met; independent semantic/vector rendering, font/asset adapters and output parity are absent.
- **L3:** not evidenced; physical print, performance, diagnostics and regression acceptance are not demonstrated.

## 14.8 Test-evidence ledger — shared systems

| Test / evidence source | Related system | What the source proves if executed | Evidence status in this audit |
|---|---|---|---|
| test/exam_document_test.dart | Document Core / Persistence / PDF attachment | JSON round-trip for current model, imported pages, basic text/style fields, question fragment metadata and PDF attachment byte round-trip | Authored; not executed in this audit; does not test Core acceptance or invariant rejection |
| test/exam_database_test.dart | Persistence | SQLite create/save/reopen/update/delete against disk-backed test database | Authored; execution not verified in this audit |
| test/question_layout_test.dart | Page Flow | Height measurement responds to explicit lines, wrapping and basic style flags | Authored; does not test multi-page fragmentation/reflow or cross-engine flow |
| test/exam_pdf_export_integration_test.dart | PDF & Print / Persistence | PDF file creation, two-page count, embedded project JSON and path-keyed asset bytes | Authored; does not test page MediaBox correctness, semantic text/vector output or physical printing |
| test/legacy_document_fixtures_test.dart | Document Core / Persistence / Page Flow | Legacy fixture compatibility behavior, subject to actual assertions and execution | Authored source exists; execution not verified in this audit |
| Production source inspection | All five systems | Static evidence of actual call paths and ownership | Completed; not runtime evidence |

**Execution rule:** no test is marked passed merely because its source exists. No test command or GitHub Actions run was initiated for this audit round.

## 14.9 Consolidated three-level disposition

| Shared system | L1 minimum integrated foundation | L2 complete foundational capability | L3 production maturity/future readiness |
|---|---|---|---|
| Document Core | **Not met** — generic model only; no sole acceptance/validation authority | **Not met** — typed cross-engine validation, atomic asset/document acceptance and migration adapters absent | **Not assessable as approved scope** — revision/recovery maturity not specified or evidenced |
| Command & History | **Not met** — no common mutation/commit/cancel gateway | **Not met** — no reversible command, Undo/Redo, coalescing or import/restore integration | **Not assessable as approved scope** — persisted history/replay criteria not separately defined |
| Persistence | **Partial** — SQLite CRUD and basic save/reopen source/test exist | **Not met** — complete migrations, accepted-state writes, atomic assets and recovery absent | **Not evidenced** — crash recovery, integrity diagnostics and measured reliability absent |
| Page Flow | **Partial** — question-only reflow and local measurement exist | **Not met** — general typed cross-engine flow, fragmentation and overflow absent | **Not assessable as approved scope** — scale/performance criteria not defined |
| PDF & Print | **Partial** — raster PDF and print hand-off exist; page geometry is forced to A4 | **Not met** — semantic/vector renderer, page-specific mapping and font/asset parity absent | **Not evidenced** — physical print, performance and diagnostics absent |

## 14.10 Open specification and classification gaps

1. The shared-system register previously recorded current gaps but did not allocate each system's requirements to L1/L2/L3. §14.7–§14.9 supplies a **provisional audit crosswalk**, not owner approval.
2. The exact L3 acceptance criteria for Document Core, Command & History, Persistence, Page Flow and PDF & Print are not independently specified. Do not treat generic engineering maturity language as approval for new product features.
3. REQ-DATA-001–004 remain marked PROPOSED in the controlling Requirements Specification; their presence is not user approval of every schema detail.
4. REQ-PDF-002 is approved provisionally; its three rendering strategies need a concrete applicability/selection contract before implementation.
5. REQ-PDF-004 retains VERIFY items for actual font assets, licensing and embedding.
6. REQ-Q-005 is PROPOSED; existing automatic reflow must not be mistaken for approval of every teacher-directed cross-page operation.
7. Source-level findings are not runtime outcomes. The tests listed in §14.8 remain authored evidence unless a recorded execution result is attached.
8. This audit does not authorize implementation, schema migration, new renderer adoption, test execution or Phase 3 commencement.

## 14.11 Shared-system source audit conclusion

The five shared systems are now traced against the available controlling requirements and the production source paths reviewed. The current code has useful foundations—serializable document data, SQLite CRUD, question measurement/reflow, visual PDF creation and print hand-off—but these do not establish the intended shared architecture.

The strongest systemic blocker is the missing **single accepted-state lifecycle**: editor changes, imports and restore can reach Persistence directly, while Document Core acceptance and Command & History are absent from those paths. Persistence is therefore operational for the current model but cannot yet be classified as persistence of Core-accepted canonical state. Page Flow and PDF & Print consume current UI/model behavior rather than a complete cross-engine canonical contract.

The L1/L2/L3 dispositions above are audit classifications, not closure approvals. All five shared systems remain open. No implementation, test execution, CI run or APK build was performed in this round.


## 14.12 Isolated Document Core audit track

Document Core is the first shared system receiving an isolated working audit, following the per-system approach used for E1–E7. The active detailed working ledger is [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md); it is an ongoing companion record, not a temporary file awaiting deletion. The [Document Core Functional Audit](PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md) and [Owner Decision Brief](PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md) remain active companion artifacts. The comprehensive register controls cross-engine evidence and engine status; the working ledger controls the detailed Core audit chronology and owner-gate trace within its scope.

The working audit records requirement approval status, system boundaries, provisional L1/L2/L3 decomposition, production source/call-path findings, test/fixture/PoC evidence, external dependencies, open owner decisions and a closure checklist. Pass 1 and Pass 2 are recorded; the isolated audit remains **OPEN**. The earlier §14.7.1 table is retained as the preliminary cross-system snapshot only; findings are being revalidated against the current branch before consolidation.

**Pass 2 current-branch source trace (2026-11-30):** all 19 tracked Dart files under `lib/` and all 20 tracked Dart test files were scanned. Direct persistence callers were found in editor save, new-document creation, legacy import and backup restore; embedded PDF project restore is called by `_importPdf()`, installs restored content in editor state and then uses the ordinary save path. Neither the inspected import/restore paths nor the other traced mutation paths showed a Core acceptance call. No production or test `questionGrades` symbol was found on this branch. The ordinary phase-2 `_add('question')` path inserts a placeholder before `_edit()`, so its matching-group branch copies both side labels; the `!inserted` fallback still omits both fields. **New hand-off reconciliation:** the supplied `docs/grades-investigation-document-core-handoff.md` is from `main`. In that branch, `_add('question')` calls `_edit()` without inserting a placeholder, and the `!inserted` branch omits `sideLabelLeft`; the hand-off's source-level diagnosis is therefore supported on `main`, but must not be misreported as the ordinary phase-2 path. The main and phase-2 editor implementations have materially diverged in side-panel and question-flow behavior. The hand-off's second issue—positional grade association versus stable question identity—remains an architectural risk requiring legacy evidence and a Core ownership contract; no `questionGrades` structure was found in the active branch scan. Backup and embedded-PDF restore write assets before final document save without observed encompassing transaction/cleanup, creating source-level orphan-file risks. Authored tests cover serialization, SQLite CRUD/reopen, synthetic legacy map fixtures and PDF export attachment round-trip, but not a canonical Core validator, complete invariant suite or authentic historical DB migration. Database schema version 2 and document `schemaVersion` 1 remain distinct scopes; no document JSON migration dispatch is evidenced. Detailed cross-branch trace and limits are in the active Document Core working audit. No code or tests were changed, and no tests, CI or APK were run.

No implementation, schema change, test execution, CI run or APK build is authorized or claimed. The next work remains within Document Core until its audit is closed or an explicit owner decision records why a specific closure gate cannot be met.


# 11. Preliminary cross-engine dependency and integration-gap matrix — 2026-11-30

**Status:** Derived audit matrix; engineering synthesis, not an owner-approved implementation sequence. It must be reconciled with the controlling engine specifications and any later owner decisions before becoming an execution plan.

| Consumer / capability | Required upstream contract | Current source-level gap | Integration consequence |
|---|---|---|---|
| E1 page scene and interaction | E1 page-space contract; Document Core acceptance; Command & History lifecycle | Basic scene exists, but production camera/selection/transform and shared mutation gateway are not evidenced. | Specialized engines cannot rely on a stable host placement/interaction/commit contract yet. |
| E2 text layout in questions | E1 page-space width/bounds; E7 logical question context; Document Core text serialization | Plain-string content and local TextPainter measurement exist; paragraph/run model and persisted direction are absent. | Question composition and multi-page flow cannot reliably consume rich text layout. |
| E3 math/matrix in questions | E1 placement/bounds; E2 surrounding text/labels; E7 typed content composition; Core versioning | Tool is disconnected; math/matrix are generic type/content strings; no integrated lifecycle. | Mathematical content cannot be created/reopened/edited through the main exam flow as a first-class object. |
| E4 geometry in questions | E1 coordinate/gesture contract; E2 labels; Core typed geometry; PDF vector adapter | Standalone drawing payload and limited renderer; no semantic construction model or integrated insertion. | Geometry remains a drawing snapshot-like primitive payload, not a dependable editable construction graph. |
| E5 chemistry in questions | E7 question orchestration; E2 surrounding text; Core/History lifecycle; PDF output; E3/E6 only where approved use cases require | Current editor has a limited renderer branch and standalone editor; no integrated C1–C4 authoring/validation lifecycle. | Approved chemistry specification is not represented by the current production workflow. |
| E6 asset use by content engines | Stable AssetId and resolver; Core reference validation; Persistence lifecycle; Command & History; PDF embedding | Production uses filesystem paths; no central registry or reference graph. | Cross-document portability, safe shared references, deletion and recovery cannot meet the approved lifecycle yet. |
| E7 logical question composition | E2 text; E3 math; E4 geometry; E5 chemistry; E6 assets; E1 page constraints/Page Flow; Core IDs and acceptance | Generic ExamElement/questionGroupId is partial; no typed question/content model or complete fragments/marks/numbering contract in production. | Question structure and embedded content are not yet a coherent canonical exam model. |
| Page Flow | E1 page bounds; E2 break-aware measurements; E7 logical question/fragment semantics; Core acceptance | Fixed question reflow, maximum three pages, one segment per question; oversized questions rejected. | Multi-engine content cannot yet flow predictably across pages. |
| PDF & Print | Accepted canonical document; E2/E3/E4/E5 render adapters; E6 asset resolver; page-specific geometry | Raster capture of current widget tree; fixed A4 output; no independent semantic renderer. | Visual PDF works, but semantic/vector fidelity and consistent output across all engine types are unproven. |
| Import / backup / restore | Core staging/acceptance; E6 managed assets; Persistence transactions; Command & History boundary | Legacy import and backup restore save directly; asset references are path-based; no shared staged commit/rollback contract. | Partial failure, duplicate import, asset/document atomicity and restore conflict behavior remain unresolved. |

## 11.1 Critical integration gaps evidenced by more than one engine

1. **No shared canonical acceptance boundary:** E1–E7-related mutations and import/restore paths do not demonstrate the sole Document Core acceptance service required by the architecture.
2. **No shared mutation/history boundary:** no production command gateway or undo/redo lifecycle was found; editor, import and restore can reach persistence through separate paths.
3. **Generic content model:** specialized math, chemistry, geometry, images and questions are represented through generic element type/content fields rather than stable typed domain payloads and references.
4. **No production AssetId registry:** E6's approved ID-based lifecycle is not implemented, affecting image insertion, backup, restore, PDF and question-owned media.
5. **No general Page Flow service:** current reflow is a narrow question-only routine and does not coordinate E2 measurements or typed multi-engine content.
6. **PDF output is coupled to editor rendering:** raster capture prevents the output path from independently validating semantic source, vector geometry, font shaping and resolved asset references.
7. **Tool integration gap:** E3/E4/E5 authoring screens return tool results but are not connected to the main editor workflow in the inspected production source.

## 11.2 Dependency principles — not an execution order

- Document Core can be founded after minimum contracts are settled; the precedence decision identifies E1 page-space, E6 asset references, E7 logical-question identity and Command & History hand-off as prerequisite contracts. Persistence can proceed in parallel but must store Core-accepted state.
- E2–E5 remain content-domain owners. Their full implementation is not a prerequisite to the general Core foundation, but each must provide typed validation/layout/rendering adapters before its content is accepted and exported.
- E5's approved release-one specification treats E3 and E6 as conditional dependencies for the specific use cases described in §8.14.9; do not silently turn them into universal E5 L2 blockers.
- Page Flow is cross-engine. It must not be assigned as a hidden responsibility to E1 or E7 alone.
- PDF & Print is a shared output system, not an eighth engine. It consumes accepted canonical state and resolved assets; it does not own source semantics.
- The order in which these records appear in this register is an audit/documentation order only. It does not approve implementation sequencing or change Phase 2 scope.

**Disposition:** The seven-engine source audit now has enough evidence to identify major integration gaps, but it is not yet a Phase 2 closure decision. Remaining work is to reconcile each row with controlling requirements/owner approvals, classify all open decisions, and derive a dependency-aware roadmap only after that reconciliation.


---

# 15. E7 — Exam & Question Engine detailed functional audit (migrated from standalone document)

**Migration date:** 2026-11-30  
**Migration provenance:** Consolidated from the former standalone E7 audit; the standalone file was removed after the integrated content was verified.  
**Migration rule:** The detailed audit content is consolidated here. Owner-approved product decisions remain governed by the current register's dedicated E7 decision sections; proposed technical models and level allocations remain proposals unless separately approved.  
**Audit status:** OPEN — this migration is documentation consolidation, not audit closure, implementation approval, test execution, or Phase 2 closure.

## 15.1. Audit purpose and evidence rules

Define E7's owned domain, three cumulative capability levels, acceptance criteria, cross-engine contracts, dependencies, risks, and unresolved owner decisions. Keep repository evidence, engineering assessment, proposed classification, and owner-approved decisions distinct.

Evidence vocabulary:
- **Specified:** a requirement or test procedure is written.
- **Authored:** an executable test exists in the repository.
- **CI executed:** a named workflow ran the test at a named commit.
- **Manually verified:** a reproducible manual procedure was completed.
- **Device/output verified:** verified on named Android hardware or through PDF/print output.
A test definition is not an executed test. Source inspection is not runtime evidence.

## 15.2. Repository baseline

The following observations were verified by source inspection on the repository default branch (`main`) and the Phase 2 audit register branch where stated.

| Evidence | Verified observation | Audit implication |
|---|---|---|
| `lib/models/exam_document.dart` | `ExamDocument` currently stores id, title, subject, createdAt, schemaVersion, a free-form grade string, pages, sheet settings and exam language. | It does not yet represent the approved Test/Exam document type and period metadata as independent typed fields. |
| `ExamElement` in the same file | Generic page element with type/content/geometry/style and optional questionGroupId/segmentIndex/segmentCount. | A logical question is currently reconstructed from page elements/fragments rather than represented as a complete domain aggregate. |
| `lib/features/exams/exam_home_page.dart` | Current create flow asks for exam language and creates a generic document with placeholder title/subject. | It does not implement the owner-approved grade → grade-filtered subject → period → unique name workflow. |
| `lib/features/editor/exam_editor_page.dart` | Question editing is text-oriented; logical questions are grouped from elements; reflow and numbering are derived across pages. | Question identity/order and page-fragment identity need an explicit contract independent of page coordinates. |
| `_QuestionEditorPage` in the same file | Editor exposes text, font size, bold/italic, alignment, a side label, text templates and math-symbol insertion. | No question-owned multi-image collection/editor was found in this inspected path. |
| `lib/features/editor/question_side_panels.dart` | Logical questions are coalesced by questionGroupId/id and sorted by y; question labels are resolved across pages. | Current visual order is substantially coupled to page layout and must be reconciled with canonical question order. |
| `lib/data/exam_database.dart` | SQLite stores document rows and versioned document JSON; current schema version is 2. | Any future E7 schema change requires an explicit non-destructive migration and legacy round-trip plan. |
| `test/models/exam_document_test.dart` | Tests cover document map round-trip, page elements and legacy defaults. | The inspected test file does not establish coverage for typed question aggregates, multi-image question relations, or the approved creation metadata. |
| `README.md` | Describes current implementation as a basic offline-first editor with page elements/questions and image insertion into the page. | General page-image insertion must not be misrepresented as question-owned multi-image support. |

The E7 engine-audit slot in §10 of the register remains a placeholder pending the detailed audit. The register separately records owner-approved E7 product requirements in §13. This document is the detailed E7 functional audit draft; it is not a closure record.

## 15.3. Owner-confirmed product decisions already recorded

The following are controlling product decisions from §§10.1 and 12 of the audit register, not new proposals:

### 3.1 Create flow and document identity

- Selecting **Create Exam** presents two document types: **Test (اختبار)** and **Exam (امتحان)**.
- Both flows select grade first, then show only the predefined subjects for that grade.
- The built-in grade catalog covers first primary through third secondary. The data/catalog design must remain extensible for post-secondary stages.
- A Test records month and year.
- An Exam records first/second semester and academic year.
- A valid user-entered document name is required before the editable document is created.
- The saved name must be unique across saved exams/tests. Grade, subject and period fields are stored independently as structured metadata, not inferred from the name.
- The UI does not offer a free-text subject field or teacher-facing subject-catalog CRUD controls.

### 3.2 Project and export lifecycle

- Each exam/test has its own editable project document.
- PDF export is a separate deliverable; saving the project is not PDF export, and exporting PDF does not replace the project.
- Deleted editable projects are recoverable for 30 days, with restore and explicit irreversible permanent-delete actions.
- A saved exported PDF is independent of the editable project and must survive project deletion, including permanent deletion.
- Exact serialization, autosave, conflict and filename-collision mechanics remain open.

### 3.3 Question images

The owner has explicitly required that a question support **multiple images**. E7 must therefore model question-owned ordered content blocks and image relations, not merely permit arbitrary image elements somewhere on the page. The teacher may interleave text and images in any sequence and move images horizontally and vertically within the question's content area. Images are not restricted to a fixed attachment strip or one fixed position relative to text.

The owner has not set a numeric maximum image count. The implementation must support multiple images and must not invent a low fixed limit; any technical/resource limit must be justified, documented and surfaced clearly. Detailed overlap/z-order, snapping, crop, rotation, aspect-ratio and boundary behavior remain separate engineering decisions.

### 3.4 Owner-approved question library, composition, marks and numbering

The owner approved the complete E7 product-requirements package recorded in §13 of the audit register on 2026-11-30. The controlling decisions include:

- An open-ended, extensible question-template library with no predetermined maximum type count; the starter catalog contains 90+ representative forms across selection, completion, matching/classification, written/language, problem-solving, image/diagram, geography/history/document analysis, and expression/skills families.
- Four teacher entry paths: ready-made editable templates, a custom question builder, unrestricted free writing, and the teacher's saved/reusable questions.
- Templates are editable starting points. Question types may be suggested by grade/subject but are not exclusively bound to a grade or subject.
- Structured main questions and subordinate parts, with stable identity and parent-child relationships. Exact support for deeper-than-one-level nesting remains open.
- Mixed content within one question, including text, multiple images, tables, diagrams and mathematical notation; text and images may be interleaved in teacher-selected order.
- Optional grading with independent marks for main questions and parts, integer partial marks, manual or requested automatic distribution, section/question/exam totals, non-scored practice questions, and an optional target exam total.
- **Integer-only marks:** fractional and decimal marks are not supported anywhere, including partial marks and totals. Automatic distribution must never silently produce fractional values.
- Optional manual or automatic numbering, supporting Arabic-Indic and Western digits, Arabic and Latin letters, Roman numerals, hierarchical numbering, continuation across pages, section restarts and separate sub-question styles.
- Moving or reordering a question must preserve its identity, parent/child relationships, marks and numbering configuration. Displayed numbering is not a persistent identifier.

These are approved product requirements, not evidence of implementation and not approval of a particular schema or detailed algorithm. The full controlling wording and architectural boundaries are in the audit register §13.

## 15.4. E7 purpose and ownership

E7 owns the semantic structure of exams/tests and their questions.

### 4.1 E7 responsibilities

- Exam/test document type and structured academic identity metadata.
- Question identity and lifecycle within a document.
- Canonical question order, independent of page coordinates.
- Question grouping, parent/child and sub-question relationships where supported.
- Question content composition and typed content-slot relationships.
- Question-owned ordered heterogeneous content blocks, including multiple interleaved image blocks referencing E6 assets, with E1-managed free spatial placement.
- Question marks, per-question grading metadata and total/consistency rules.
- Visible numbering and numbering policy, including continuation across pages.
- Question-level authoring workflows and reusable question-template insertion semantics.
- Relationship between logical questions and their visual/page-flow fragments.
- Question-level copy, move, duplicate, delete, reorder and undo/redo intent contracts.
- Legacy question import/adaptation without destructive reinterpretation.

### 4.2 Explicit exclusions

E7 does not own:
- Asset identity, file bytes, import/storage, deletion/retention or backup lifecycle — E6.
- Page coordinate system, canvas camera, hit testing, generic visual transforms or editor overlays — E1.
- Text shaping, bidi, typography, caret, text selection and text layout internals — E2.
- General mathematical/matrix semantics — E3.
- Geometry construction semantics — E4.
- Chemistry semantics — E5.
- Final canonical document acceptance — Document Core.
- Command/history coordination — Command & History.
- Durable database/file writes — Persistence.
- Final PDF file generation and print I/O — PDF & Print.

E7 owns the semantic question-content relationship: block membership, order and question-level role/placement intent. E6 owns AssetId, the normalized owner-to-asset reference record, reference tracking, asset bytes and lifecycle. Document Core validates consistency between the accepted document reference and the E6-owned relation. E7 must never use a file path as asset identity. This is the layered distinction explicitly approved in §51; it does not assign the same reference record to two owners.

## 15.5. Proposed canonical domain model

This is a proposed model boundary for owner review, not an approved schema or serialization format.

### 5.1 Exam/Test document metadata

Represent document identity with explicit typed fields, conceptually:
- documentId
- documentType: Test | Exam
- displayName
- gradeId
- subjectId
- testPeriod: month + calendar year, applicable only to Test
- examPeriod: semester + academic year, applicable only to Exam
- schema/model version and creation/update metadata

Validation must reject invalid combinations (for example, a Test carrying an Exam semester as its primary period) and preserve the original display name independently from safe filesystem names.

### 5.2 Logical question aggregate

A logical question should have a stable questionId and explicit document ownership. Its canonical order must not be derived solely from y-coordinate or page index.

Proposed conceptual members:
- questionId and documentId
- optional parentQuestionId / child ordering for supported sub-question structures
- canonical order key
- question kind/type metadata, only where the selected type has defined semantics
- an ordered heterogeneous content sequence with stable block identities (for example text block → image block → text block → image block)
- image blocks containing E6 AssetId references, never raw file paths
- per-block layout/placement intent, with spatial mechanics delegated to E1
- marks and grading metadata
- numbering/display policy metadata where needed
- schema version and provenance/legacy metadata

**Owner-confirmed authoring freedom (2026-11-30):** A teacher may interleave text and images in any chosen sequence within one question (for example text → image → text → image). Images are not constrained to an attachment strip, a fixed end position, or a single fixed position in the question. In the image-editing interface, the teacher can move an image horizontally and vertically (right/left/up/down) to the desired location within the question's content area. This is an approved product decision.

Each content block has stable identity and sequence position. Each image block/relation preserves its own identity and points to an E6 AssetId. Removing/reordering a relation must not delete the underlying E6 asset if another live reference exists. Reordering questions must not mutate asset identity. Exact resizing, rotation, crop, overlap/layering, snapping and boundary behavior are not approved by this decision and remain separate decisions.

### 5.3 Content and visual fragments

A logical question and its visual fragments are not the same entity:
- The logical question remains one identity even when its content flows across pages.
- Page fragments are derived layout/presentation records and must point back to the logical question.
- Page coordinates and fragment geometry are not canonical question order.
- Reflow must preserve question identity, content, image relationships, marks and order.
- A question must not be silently split into multiple logical questions merely because it crosses a page boundary.

### 5.4 Multiple-image relation

Minimum invariant:
- One question may reference zero, one or multiple images.
- Each image relation points to an E6 AssetId, never a raw path.
- Each relation has deterministic order and stable identity.
- The same asset may be referenced by more than one question/document if E6 permits the reference policy; E7 cannot assume exclusive ownership.
- Missing, revoked or corrupt assets are represented as unresolved references/placeholders; they do not silently disappear from the question.
- Save/restore, duplicate, move, reorder, backup and restore preserve relation order and identity according to the approved copy semantics.
- Image import cancellation/failure must not leave a dangling question relation.
- Question deletion removes its relation records only through the shared accepted change path; E6 decides whether any now-unreferenced asset can be retained or purged.

**Resolved by owner:** image blocks are interleaved with text in the question content and are freely positionable horizontally and vertically. E7 owns semantic block sequence and question membership; E1 owns coordinate space, drag interaction, transforms and geometry; E6 owns AssetId identity, bytes, storage and lifecycle.

Still open: resizing, rotation, crop, overlap/z-order, snapping, aspect-ratio lock, boundary constraints and exact coordinate units.

## 15.6. Three-level capability proposal

The levels are cumulative and proposed for owner approval. They classify functional completeness, not implementation order.

### Level 1 — Integrated exam/question foundation

Purpose: establish correct document/question identity and safe round-trip integration.

Capabilities:
1. Typed Test/Exam document metadata and validation of mutually exclusive period fields.
2. Grade-first, grade-filtered subject selection using a versioned built-in catalog.
3. Mandatory unique display name before document creation.
4. Stable document and logical question identities.
5. Canonical question order independent of page y-coordinate.
6. Basic logical question authoring/editing and preservation of legacy text questions.
7. Ordered heterogeneous question content blocks, including multiple interleaved image blocks referencing E6 assets; E1-managed free horizontal/vertical image placement.
8. Logical question versus page-fragment separation.
9. Basic question marks and deterministic total/consistency calculation, subject to the approved grading policy.
10. Versioned save/restore round-trip through Document Core/Persistence.
11. Non-destructive legacy adapter for existing page-element/questionGroupId data.
12. Basic PDF/print handoff contract preserving question order and image relationships.

L1 exit criteria:
- New Test and Exam metadata cannot be confused and round-trips exactly.
- Subject options are filtered by grade and invalid grade/subject pairs are rejected.
- Duplicate display names are rejected before project creation.
- A question with interleaved text/image/text/image blocks round-trips with stable block IDs, sequence and image AssetIds; image placement metadata is preserved.
- Reflow/page continuation does not change logical question identity or canonical order.
- Existing legacy documents load without silent data loss or semantic reinterpretation.
- Core rejects invalid mutations without partial canonical-state changes.

### Level 2 — Complete release-one question authoring

Purpose: deliver the complete teacher-facing question workflow required by the approved product scope.

Capabilities:
1. Full create/open/rename/edit/save/delete/restore lifecycle integration for Test/Exam projects, honoring the 30-day project retention rule and independent PDF retention.
2. Complete question add/edit/delete/duplicate/copy/move/reorder workflows.
3. Multiple images per question with gallery and camera intake through E6, preserving order and references.
4. A teacher-usable workflow to add, remove and reorder a question's images; no fixed maximum is assumed until approved and tested.
5. Clear visual distinction between question content and attached/inline image content according to the approved presentation model.
6. Stable question numbering across pages and after reorder/insert/delete.
7. Parent/sub-question and option structures only for the approved question kinds; do not treat text templates as typed question schemas.
8. Per-question marks, section totals and document total with explicit validation and no silent rounding/coercion.
9. Question-level content composition with E2 text and typed E3/E4/E5 content references where those engines expose approved contracts.
10. Reflow across pages without losing question identity, asset order, marks, or reading order.
11. Undo/redo for logical question actions through Command & History.
12. Complete save/reopen, backup/restore and PDF/print integration tests for question content and asset references.
13. Offline operation for all core authoring actions.

L2 exit criteria:
- Every approved release-one question workflow is executable and round-trips.
- Multi-image questions survive add/remove/reorder, save/reopen, copy/move, backup/restore and PDF export.
- Numbering, marks and totals remain correct after every supported structural edit.
- Page reflow is deterministic and does not alter canonical question order.
- No image relationship is lost or points to a different asset after migration/restore.
- Android gallery/camera paths are manually and device verified.
- PDF/print output is checked against reference fixtures on supported environments.

### Level 3 — Production maturity and future readiness

Purpose: harden the approved L1/L2 capabilities and provide safe extension seams without adding unapproved features.

Capabilities:
1. Large-document and high-image-count performance profiling with measured budgets.
2. Fault recovery for interrupted image imports, app termination, failed save and restore.
3. Robust schema evolution and migration across supported project versions.
4. Accessibility and usable non-gesture alternatives for question/image management.
5. Advanced integrity diagnostics for orphaned questions, invalid order keys, broken asset references and inconsistent marks.
6. Regression corpus for Arabic/English mixed direction, complex question structures, large diagrams and multi-page flow.
7. Deterministic export fidelity and recovery diagnostics.
8. Extension seams for future question kinds or assessment formats without a universal plugin framework.

L3 exit criteria:
- Reliability/performance budgets are measured and frozen against representative documents/devices.
- Recovery and migration tests demonstrate no silent loss.
- No critical/high-severity integrity defects remain.
- All L1/L2 regressions pass on named environments.
- Future extension mechanisms remain narrow and justified by concrete requirements.

Not included automatically: AI question generation, cloud question banks, collaboration, analytics, adaptive assessment, OCR authoring, audio/video questions or a dynamic plugin marketplace. These require separate scope and approval.

## 15.7. Acceptance test specification (proposed)

All IDs below are test definitions only. They are not claimed authored or executed.

### L1 tests

| ID | Acceptance scenario |
|---|---|
| E7-L1-T01 | Test document requires month/year and rejects Exam-only semester metadata. |
| E7-L1-T02 | Exam document requires semester/academic year and rejects Test-only month metadata. |
| E7-L1-T03 | Grade selection filters subjects to the selected grade; invalid pairs are rejected. |
| E7-L1-T04 | Duplicate saved display name is rejected before document creation; original name remains unchanged. |
| E7-L1-T05 | Document type, grade, subject and period metadata survive serialization round-trip. |
| E7-L1-T06 | Stable question identity survives text edit and save/reopen. |
| E7-L1-T07 | Multiple E6 AssetId relations on one question survive round-trip in the same order. |
| E7-L1-T08 | Removing one relation does not delete an asset referenced elsewhere. |
| E7-L1-T09 | Reordering questions changes canonical order without relying on page coordinates. |
| E7-L1-T10 | A logical question crossing pages remains one question with one identity. |
| E7-L1-T11 | Legacy questionGroupId/segment records adapt without losing text, marks or page fragments. |
| E7-L1-T12 | Invalid Core acceptance leaves canonical question/document state unchanged. |
| E7-L1-T13 | Question order and image references are handed to PDF & Print without editor viewport dependence. |

### L2 tests

| ID | Acceptance scenario |
|---|---|
| E7-L2-T01 | Teacher creates a Test through the approved grade → subject → month/year → unique-name flow. |
| E7-L2-T02 | Teacher creates an Exam through the approved grade → subject → semester/year → unique-name flow. |
| E7-L2-T03 | User can interleave text and multiple images in one question, adding images from gallery and camera at chosen positions in the content sequence. |
| E7-L2-T04 | User can move each image horizontally and vertically within the question content area; positions persist after reopening. |
| E7-L2-T05 | User can remove one image block without affecting other blocks or shared assets. |
| E7-L2-T06 | Cancelled/failed image import leaves no dangling relation or partial question mutation. |
| E7-L2-T07 | Question duplicate/copy follows explicit block-ID, question-ID and asset-reference copy rules. |
| E7-L2-T08 | Question reorder updates visible numbering deterministically across pages. |
| E7-L2-T09 | Question marks and totals remain consistent after add/edit/delete/reorder. |
| E7-L2-T10 | Supported parent/sub-question ordering is preserved through save/reopen. |
| E7-L2-T11 | Reflow after a long text or image change preserves all logical question content, block sequence and image placement intent. |
| E7-L2-T12 | Undo/redo restores question content, order, marks and image relations atomically. |
| E7-L2-T13 | Backup/restore round-trip preserves question IDs, mixed block IDs, image AssetIds and sequence/placement metadata. |
| E7-L2-T14 | PDF output preserves approved question/content sequence and image placement without using editor viewport pixels as canonical source. |
| E7-L2-T15 | Project deletion/restore follows 30-day policy and never deletes exported PDF files. |
| E7-L2-T16 | Core question authoring and image management work offline. |
| E7-L2-T17 | Teacher can add a question through each approved path: ready-made library, custom builder, unrestricted free writing, and saved questions. |
| E7-L2-T18 | The starter catalog covers the approved question families (90+ representative forms), remains extensible, and permits adding templates without redesigning the core question model. |
| E7-L2-T19 | Inserted templates remain editable and reusable; grade/subject suggestions do not prevent use in another grade or subject. |
| E7-L2-T20 | Marks are optional and integer-only across questions, parts, partial marks and totals; decimal/fractional input is rejected and automatic distribution never creates fractional marks. |
| E7-L2-T21 | Main-question and subordinate-part marks, non-scored questions, manual/automatic allocation, target totals and section/document totals remain consistent after edits. |
| E7-L2-T22 | Optional manual/automatic numbering supports all approved styles: Arabic-Indic digits, Western digits, Arabic letters, Latin letters, Roman numerals and hierarchical numbering. |
| E7-L2-T23 | Numbering continuation, section restart and sub-question styles behave as configured; moving/reordering questions preserves identity, hierarchy, marks and numbering settings. |

### L3 tests

| ID | Acceptance scenario |
|---|---|
| E7-L3-T01 | Stress test a representative large exam with many questions and multiple images per question. |
| E7-L3-T02 | Termination during image import/save recovers to a valid pre- or post-commit state, never a partial relation. |
| E7-L3-T03 | Migration from each supported legacy schema preserves question and asset relationships. |
| E7-L3-T04 | Integrity scan identifies orphaned relations, duplicate order keys and invalid mark totals. |
| E7-L3-T05 | Accessibility tests cover question and image operations without drag-only interaction. |
| E7-L3-T06 | Mixed Arabic/English content and numbering remain stable across page flow and export. |
| E7-L3-T07 | Performance and memory budgets are measured on named low/mid-range Android devices. |
| E7-L3-T08 | New question-kind extension does not require unrelated E1–E6 ownership changes. |

## 15.8. Cross-engine contracts and dependencies

| Party | E7 consumes | E7 provides | Boundary |
|---|---|---|---|
| E1 Page & Canvas | Page-space and placement/interaction contracts | Logical question layout intents and fragment metadata | E1 owns geometry/camera/visual interaction; E7 owns semantic order |
| E2 Text | Text source, shaping, bidi, layout and measurement | Question text slots and semantic reading order | E2 owns text behavior |
| E3 Mathematics & Matrix | Typed math/matrix objects and measurements | Question content-slot relationships | E3 owns math semantics |
| E4 Geometry | Typed geometry objects and measurements | Question content-slot relationships | E4 owns geometry semantics |
| E5 Chemistry | Typed chemistry objects and measurements | Question content-slot relationships | E5 owns exam/question semantics |
| E6 Assets | AssetId resolution, availability and lifecycle outcomes | Question-owned ordered asset references and usage metadata | E6 owns bytes and asset lifecycle; E7 owns relations |
| Document Core | Admission/revision/final-acceptance contract | Proposed typed document/question mutations | Core alone accepts/rejects canonical state |
| Command & History | Command grouping and undo/redo protocol | Logical question and image-relation intents | Shared coordinator owns history |
| Persistence | Versioned save/load and migration contracts | Versioned serializable E7 state | E7 never writes directly to storage |
| PDF & Print | Output/page mapping and resource resolution | Semantic question order, marks and content relations | Output is independent of editor viewport |
| Page Flow | Page measurement, fragmentation and continuation protocol | Ordered logical questions and content requirements | Cross-engine capability, not an eighth engine |

### 8.1 Document Core contract — question identity and grading integrity

Document Core is the sole authority that admits mutations and accepts/rejects canonical document state. The following are mandatory E7↔Document Core contract requirements to carry into the Document Core contract when it is completed. They are requirements for the contract, not a claim that the contract or implementation already exists.

**Stable question identity**
- Every logical question has a unique, stable question ID within the defined identity scope; the exact global/document-scoped uniqueness rule must be explicit.
- The ID must not change when a question is moved, reordered, paginated, reflowed, copied under the defined copy semantics, or reopened.
- A subordinate question/part retains an explicit parent relationship to its main question; moving or reordering either must not silently detach or re-parent it.
- Display numbers, visible labels, list indexes, page indexes, y-coordinates and fragment positions are presentation/order data, never persistent question identity.
- Page fragments and visual elements refer back to the logical question ID; they do not become replacement question identities.

**Grade ownership and canonical source of truth**
- A mark belongs to its logical question or subordinate part, not to a page, page element position, visible number or current list index.
- There must be one canonical source of truth for each mark. Legacy/display fields may be retained as projections or compatibility data, but must not become a competing authoritative grade store.
- Question, part, section and exam totals are derived from the accepted question/part grade data and the approved integer-only grading rules; stored totals, if any, must be validated projections rather than conflicting authorities.
- Marks remain optional and integer-only. Fractional/decimal marks are invalid, including partial marks and derived totals; automatic distribution must resolve integer remainders without creating fractions.
- Accepted grade changes and question structural changes must be committed atomically through the shared mutation/Command & History path. Reopening a document must reproduce the same question-to-mark associations.

**Legacy compatibility and migration**
- Inspect and document the exact semantics and current consumers of `questionGrades` and `sideLabelLeft` before choosing a migration.
- Define a non-destructive mapping from each legacy representation to the canonical question/part grade owner. Do not assume `sideLabelLeft` is the final source of truth; treat it as legacy/display data until its meaning and usage are verified.
- Preserve old values and original document readability until migration has been validated. Do not delete, overwrite or discard legacy grade data before successful transfer, consistency checks and rollback/recovery coverage.
- Support opening and saving both legacy documents and documents created under the new typed question model. Repeated open/save/migration must be idempotent and must not duplicate or shift marks.

**E7 integration invariants**
- E7 may propose add/edit/delete/move/reorder operations, but Document Core must preserve question IDs, parent-child relationships, grade ownership and canonical ordering when accepting them.
- A rejected or stale mutation must leave the prior canonical document and all question-grade associations unchanged.
- Reordering a question changes order only; it must not transfer a mark to the question now occupying the old index.
- Question creation must persist the mark entered in the question editor; creation and edit paths must obey the same grade-transfer contract.

### 8.2 Recorded grade-integrity investigation findings

The related Document Core handoff investigation recorded two concrete concerns. They are carried here as audit findings requiring source-level revalidation on the current `phase-2-engine-map` head before implementation or defect closure:

1. **Grade lost on new-question creation:** the investigation identified `lib/features/editor/exam_editor_page.dart` and reported that the new-question path in `_edit()` did not transfer `result.sideLabelLeft` into the newly created question element, while the existing-question edit path did transfer it. If still present, a teacher can enter a mark and lose it when creating the question. Required action: re-check both branches on the current head, trace the field's semantics/consumers, and add a regression test proving the entered mark survives creation, save and reopen.
2. **Grade potentially coupled to visible order/index:** the investigation warned that if `questionGrades` or equivalent grade data is keyed by question position/index, moving or reordering questions can associate a mark with a different question. This is a data-integrity risk until the actual keying and mutation paths are inspected. Required action: trace all reads/writes/serialization of `questionGrades`, reorder a set of differently graded questions, and prove each mark remains with its original stable question ID.

These findings are not claims that either defect has been re-confirmed against the current branch head. No code fix or test execution is claimed by this documentation update.

### 8.3 Required E7↔Document Core acceptance coverage

Add the following cases to the E7/Core acceptance suite and trace each to executable tests when authored:

| Test ID | Scenario | Required expected result |
|---|---|---|
| E7-CORE-T01 | Create a new question with an integer mark | The mark is attached to that question's stable ID and survives save/reopen |
| E7-CORE-T02 | Reorder questions carrying different marks | Every mark remains attached to its original question ID; no index-based transfer occurs |
| E7-CORE-T03 | Move a main question with subordinate parts | Stable IDs, parent-child relationships and each part's mark remain unchanged |
| E7-CORE-T04 | Reflow a question across pages | Page fragments change as needed but question identity and mark ownership do not |
| E7-CORE-T05 | Open, migrate, save and reopen a legacy document containing `questionGrades` and/or `sideLabelLeft` | All recoverable grade data is mapped, verified and preserved without destructive loss or duplication |
| E7-CORE-T06 | Reject a stale/invalid question or grade mutation | Canonical state and all existing grade associations remain unchanged |
| E7-CORE-T07 | Repeatedly open/save a migrated document | Migration is idempotent; marks do not shift, duplicate or disappear |
| E7-CORE-T08 | Enter a decimal/fractional mark or calculate a total | Invalid fractional input is rejected; all accepted marks and totals remain integers |

Mandatory gates before production mutation:
- Document Core typed admission/final acceptance and revision behavior.
- Command & History transaction/undo/redo lifecycle.
- E6 AssetId relation and reference-accounting contract.
- E1/E2 page/text measurement and fragment contracts.
- PDF & Print semantic output/resource-resolution contract.
- Persistence schema migration and round-trip rules.

Parallelizable audit/design work: specialized behavior contracts for question forms, grade/subject catalog source and versioning, migration fixtures, image-relation test fixtures, integer-mark distribution/remainder rules and PDF reference corpus. Parallel work must not freeze an unapproved contract.

## 15.9. Open decisions requiring owner review

The audit deliberately leaves these unresolved:

1. Specialized semantic/interaction contracts for question forms that need behavior beyond editable templates. The owner-approved open-ended catalog and its 90+ starter forms are settled product requirements; this does not mean every form already has a distinct typed runtime implementation.
2. Exact heterogeneous block serialization and content-sequence mutation protocol for interleaved text and images.
3. Image overlap/z-order, snapping, aspect-ratio and content-boundary behavior for freely positioned images.
4. Maximum image count per question, if any; no limit is assumed in this draft.
5. Whether images may be shared between questions or are copied by default; coordinate with E6's asset reference/copy rules.
6. The owner approved main questions with subordinate parts. Whether arbitrary multi-level nesting is supported, and which specialized question forms require nested structures, remains open.
7. Detailed grading allocation algorithm and validation behavior for integer-only marks, including how automatic distribution handles remainders when the target total is not evenly divisible. The policy itself is resolved: marks are optional and integers only; fractional/decimal marks are prohibited.
8. Detailed manual-number collision, duplicate-label validation and ordering behavior. The numbering policy and supported styles are owner-approved; these implementation details remain to be specified.
9. Whether question order is always teacher-controlled or may include explicit section/group ordering.
10. Grade/subject catalog source, localized labels, stable IDs and update/version policy.
11. Exact project schema format/version migration, autosave and conflict behavior.
12. Question copy/duplicate semantics for IDs, asset references, marks and child questions.
13. PDF behavior for large/missing images, scaling, captions and page breaks.
14. Limits and performance budgets for question count, image size, total project size and page count.
15. How the new typed question model coexists with legacy free-form page elements and imported PDF/OCR text.

## 15.10. Risks and audit findings

- **High — grade lost on question creation (investigation finding; current-head revalidation pending):** the Document Core handoff investigation reported that the new-question `_edit()` path may fail to transfer `result.sideLabelLeft` into the created question element. Revalidate both create and edit paths on the current branch and add E7-CORE-T01 before declaring the defect confirmed or fixed.
- **High — grade ownership may be coupled to visible order/index:** if `questionGrades` is indexed by list position or page order, reordering can transfer marks between logical questions. Inspect all reads/writes and serialization; canonical ownership must be by stable question/part ID.
- **High — legacy grade migration:** `questionGrades` and `sideLabelLeft` require explicit semantic tracing and a non-destructive, idempotent migration/compatibility plan. Neither field is assumed to be the final canonical grade authority.
- **High — Document Core contract gap:** stable question identity, parent-child preservation, single-source grade ownership, derived totals, and atomic E7 mutation acceptance must be explicit before production integration.


- **High — model mismatch:** current generic page-element model is not sufficient by itself to express all approved E7 semantics safely.
- **High — image ownership gap:** generic page images do not establish question-owned mixed text/image blocks with stable relations and editable placement.
- **High — metadata gap:** current creation UI/model do not implement the owner-approved Test/Exam metadata workflow.
- **High — ordering/reflow coupling:** deriving logical order from y-coordinates risks changing semantics when pages reflow.
- **High — legacy compatibility:** migration must preserve existing documents and questionGroupId fragment semantics.
- **Medium — grading implementation gap:** the owner-approved policy is optional, integer-only grading with partial marks and totals; the inspected implementation's visible-order keyed marks remain fragile under reorder and do not demonstrate the approved semantic model.
- **Medium — question-type implementation gap:** the extensible 90+ starter catalog and teacher workflows are owner-approved, but specialized interactive behavior still needs explicit capability contracts; text templates alone do not implement those semantics.
- **High — cross-engine placement contract:** free image movement is owner-approved, but E1 coordinate/transform ownership and page-flow reflow behavior must be specified so moving an image does not corrupt E7 semantic block sequence.
- **Medium — output fidelity:** current PDF export path inspected captures page widgets as raster images; E7 output contract must coordinate with PDF & Print and must not treat editor pixels as canonical question data.

## 15.11. Proposed audit disposition and closure gate

**Historical disposition at the time of drafting: DRAFT / OPEN. Superseded by the explicit owner closure recorded in §55 on 2026-12-02.** The original closure checklist is retained as historical audit material and does not represent a current OPEN status.

E7 functional/specification audit may close only when:
1. Responsibilities and exclusions are approved and consistent with E1–E6 and shared authorities.
2. The three levels are approved with no release-one essential capability deferred to L3.
3. Owner decisions in §9 are either resolved or explicitly classified as deferred/excluded with rationale and impact.
4. Every approved requirement maps to acceptance tests and evidence classes.
5. Test IDs are unique and all references resolve.
6. Legacy compatibility, multi-image relation semantics, page-flow ownership and PDF/print boundaries are consistent.
7. Register summary, E7 section, change log and decision records are reconciled.
8. No implementation, test execution or CI pass is claimed without evidence.

**No implementation authorization is implied by this draft.**

## 15.12. Source references

- Audit register, E7 governing rules, owner-approved question-library/marks/numbering requirements: `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`, §§1–3, §10 and §13.
- Owner-confirmed exam/test creation and project lifecycle decisions: same register, §10.1.
- E6 question-image boundary and unresolved count/order ownership: same register, §§9.8–9.9.
- Current model: `lib/models/exam_document.dart`.
- Current create flow: `lib/features/exams/exam_home_page.dart`.
- Current question editing/reflow: `lib/features/editor/exam_editor_page.dart`.
- Current logical grouping and numbering: `lib/features/editor/exam_editor_page.dart` (`_logicalQuestions`, `_edit`, `_buildQuestionSegments`). The previously cited `lib/features/editor/question_side_panels.dart` is absent from the audited branch tree and is not evidence for the current implementation.
- Current persistence: `lib/data/exam_database.dart`.
- Existing model tests: `test/models/exam_document_test.dart`.


---

## 15.13. Source-audit addendum — 2026-11-30

**Audit state:** E7 remains **OPEN**. This addendum records further source inspection on `phase-2-engine-map`. It supersedes any earlier statement in this draft that treats the current editor as providing multi-image question authoring, automatic question fragmentation, or a complete E7 model. No source code was changed, and no tests, CI workflows, or APK builds were run.

### 13.1 Confirmed editor-path findings

| Area | Current source evidence | Classification | Consequence |
|---|---|---|---|
| Image intake | `ImagePicker().pickImage(source: ImageSource.gallery)` in `exam_editor_page.dart` is called by `_pickExamLogo()` and writes to the Branding directory. No question-image picker flow is present in the inspected editor path. | **Not implemented for E7** | Gallery/camera intake for question images remains a release requirement, not an existing feature. |
| Generic image display | Page elements with type `image` render through `Image.file(File(element.content))`; PDF backgrounds also render as files. | **Partially implemented** | This proves generic page-level image display, not question-owned image blocks or multiple-image question editing. |
| Free image positioning | Elements are displayed at their stored x/y/width/height in a `Positioned` widget. The displayed `GestureDetector` has no drag callback in this path. | **Not implemented in inspected editor path** | Stored coordinates and static placement must not be described as teacher-usable drag/move support. E1 must own the eventual generic transform interaction. |
| Question content sequence | The production model stores one string in `ExamElement.content`; it has no ordered heterogeneous block collection or stable block IDs. | **Not implemented** | Text/image/text/image interleaving within one logical question is not representable as an E7-owned content sequence. |
| Logical question aggregation | `_logicalQuestions()` groups page elements by `questionGroupId ?? id`, sorts fragments by `segmentIndex`, and joins their text. Its reconstructed `ExamElement` does not copy `sideLabelRight` or `sideLabelLeft`. | **Confirmed data-loss defect** | Any path that uses this reconstructed object and rebuilds the full question collection can drop both side labels from questions other than the one actively edited. |
| New-question side labels | In `_edit()`, the existing-question branch copies both returned side labels. The `!inserted` branch that creates a new question omits both fields. | **Confirmed asymmetry / data-loss defect** | A side label entered while creating a new question is not copied into the new element. Its exact business meaning must be confirmed before calling it a lost mark; the code alone establishes loss of the side-label value. |
| Question reflow | `_buildQuestionSegments()` measures the complete question and returns exactly one `ExamElement` with `segmentIndex: 0` and `segmentCount: 1`. If it exceeds the available single-page height, it throws an error asking the teacher to shorten the question or reduce font size. | **Not implemented for cross-page question fragmentation** | Existing segment fields do not prove automatic fragmentation. The later reflow loop can place separate logical questions on later pages, but an individual oversized question is rejected. |
| Page capacity | The current editor explicitly caps the exam at three A4 pages in page-add, import and question-rebuild paths. | **Current-product constraint** | This is an implementation constraint, not an approved E7 domain rule. It must be reconciled with document/page-flow requirements before release. |
| Question ordering | `_logicalQuestions()` traverses pages in current list order and questions sorted by y; `_edit()` rebuilds in that derived sequence. There is no independent canonical order field in the production model. | **Partially implemented / architectural gap** | Page order and coordinates currently influence logical ordering; canonical order must be represented independently before reorder/reflow is reliable. |
| Question management | The question management page exposes add, edit and delete. No reorder, duplicate, copy or move action was found in the inspected page. | **Partially implemented** | The complete approved question lifecycle remains unimplemented. |
| Templates | `question_template_picker.dart` provides fixed legacy text templates and markers; selection returns editable text. | **Partially implemented** | This is a text-snippet picker, not the extensible 90+ question-form library or typed semantic question catalog. |

### 13.2 Corrected interpretation of side labels and marks

The production `ExamElement` fields `sideLabelRight` and `sideLabelLeft` are serialized and rendered as narrow side columns. The editor exposes them as editable side-label values. Their presence does **not**, by itself, prove that they are the approved canonical question-mark model.

Accordingly:
- The confirmed defect is loss of side-label values in the aggregation/reconstruction paths described above.
- Do not label this conclusively as “question marks lost” until all consumers and the legacy `questionGrades` representation have been traced and their semantics established.
- The approved E7 grading model remains absent from the production question domain: there are no stable question/part grade owners, integer-only validation, derived totals, optional non-scored state, or manual/automatic allocation service in the inspected production model.
- The separate PoC uses `double marks` for both questions and parts. It is test-only scaffolding and conflicts with the owner-approved integer-only rule; it is not a production implementation and must not be reused unchanged.

### 13.3 Persistence, backup, restore and import

**Current document persistence**
- `ExamDocument.toMap()` serializes page elements and sheet settings into `document_json`; the model has no typed E7 question aggregate or typed document Test/Exam metadata.
- SQLite stores document rows and JSON; the current schema version is 2. The existing `grade` column is a legacy grade/class label for the document, not a question mark.
- JSON round-trip tests cover the current generic document model and legacy defaults. They do not prove typed question, question-part, mark, numbering, or ordered image-block round-trips.

**Backup and restore**
- `BackupService.exportBackup()` walks page elements of type `image` and `pdf_background`, reads their files and replaces the content path with an embedded `backup-image|...` payload. A missing referenced page-image file causes backup export to throw.
- Backup import restores those files into app-managed directories and rewrites element content paths before saving the document. The custom school logo is handled separately.
- This is file-path-based page-element backup. It does not preserve E6 AssetIds or E7 question-to-asset relations because those entities do not exist in the current production model.
- The PDF embedded-project payload follows a similar page-element path scan, embeds image bytes and logo bytes when files exist, and restores them into a new app directory on import. This provides a portable representation of the current project format, not proof of the future E6/E7 relation contract.

**Legacy import**
- `LegacyImportService` reads the old SQLite `Tuall` table and `save.xml` / `saveX.xml` preferences, then constructs generic `ExamElement(type: 'question')` records with text and two side-label values.
- It estimates question height and starts a new page when needed. It does not create typed question IDs/parts, grading records, numbering policy, or image relations.
- This is a legacy text-question adapter with a useful preservation path for the fields it imports. It is not a migration into the approved E7 domain model.

### 13.4 PDF & Print boundary — confirmed implementation shape

`ExamEditorPage._exportPdf()` captures each visible paper widget using `RenderRepaintBoundary.toImage()`. `ExamPdfExportService` places each captured PNG as a full-page image in an A4 PDF and attaches `exam_editor_project.json` containing the serialized document and embedded file assets.

Classification:
- **Implemented for current visual export:** raster page capture, A4 PDF creation, editable-project JSON attachment, and image asset embedding.
- **Not implemented for E7 semantic export:** structured question order, typed question/part data, marks, numbering rules, and semantic content-block rendering are not independently consumed by the PDF service.
- **Boundary requirement:** PDF & Print must eventually consume an accepted semantic document/layout result and resolved E6 assets. It must not use editor viewport pixels as the canonical source for question semantics. The current raster path may remain as a compatibility/export mode if separately approved, but it cannot satisfy the semantic E7 output contract alone.

### 13.5 Test evidence status — read-only inspection only

The inspected test sources establish the following authored coverage, not execution:
- `test/models/exam_document_test.dart`: current generic document map round-trip, OCR text element round-trip, and legacy sheet-setting defaults.
- `test/legacy_document_fixtures_test.dart`: legacy page dimensions, fractional geometry preservation, imported-PDF page/background restoration, and PDF page-size fixtures.
- `test/exam_pdf_export_integration_test.dart`: a two-page PDF with raster page images, embedded project JSON and a base64 image asset that can be read back.
- `test/question_template_picker_test.dart`: legacy text template selection.
- `test/engine_poc/question_model_poc_test.dart`: PoC-only typed question/part serialization and simple validation, with decimal-capable `double` marks.

No test execution is claimed. No CI run is claimed. There is no inspected production acceptance test proving E7's approved typed question model, multi-image sequence, question-level placement, integer-only marks, optional/manual/automatic numbering, or complete question lifecycle.

### 13.6 Repository-path correction

The earlier source-reference entry to `lib/features/editor/question_side_panels.dart` is stale for this branch: that file is absent from the audited branch tree. The relevant current grouping, reconstruction, reflow and question-edit code is in `lib/features/editor/exam_editor_page.dart`. No conclusions in this addendum rely on the absent file.

### 13.7 Updated E7 disposition

| Capability family | Current classification |
|---|---|
| Test/Exam typed metadata and approved creation flow | **Not implemented** |
| Production logical question aggregate and stable semantic identity | **Not implemented** |
| Open-ended 90+ question-form library and four teacher entry paths | **Not implemented**; legacy text templates only |
| Main/sub-question typed relationships | **Not implemented** |
| Mixed ordered text/image/table/diagram content blocks | **Not implemented** |
| Multiple question-owned images and E6 AssetId relations | **Not implemented** |
| Free image movement within question content | **Not implemented in inspected editor path** |
| Canonical question ordering independent of page geometry | **Not implemented** |
| Per-question/part optional integer grading and totals | **Not implemented**; legacy side labels are not proven canonical grades |
| Optional manual/automatic numbering policy | **Not implemented** |
| Current generic question add/edit/delete | **Partially implemented** |
| Current legacy document save/restore and backup of generic image elements | **Partially implemented** |
| Current PDF visual export and embedded project recovery | **Implemented for current raster/project format; insufficient for semantic E7** |
| Legacy import adapter | **Partially implemented** |
| Cross-page fragmentation of one logical question | **Not implemented**; oversized question is rejected |
| Side-label preservation during aggregation/new-question creation | **Confirmed defect** |

**Closure remains blocked** by unresolved source tracing for the semantics and consumers of legacy grade fields, by the absence of production E7 domain implementation, and by the need to reconcile E7 with E1, E6, Document Core, Persistence, Page Flow, Command & History and PDF & Print contracts. The proposed three-level decomposition and acceptance matrix remain proposals, not an approved implementation plan.

### 13.8 Next audit actions (no implementation)

1. Trace every read/write of `sideLabelLeft`, `sideLabelRight` and any `questionGrades` identifier across the complete current branch, then map legacy semantics without assuming side labels are canonical marks.
2. Complete the same specification-to-source evidence matrix for E1–E6, distinguishing production code, PoC, tests authored, CI executed and device/output verified.
3. Reconcile the seven-engine register with the detailed E7 findings and correct any stale paths or unsupported claims.
4. Only after the cross-engine audit is complete, prepare the final Phase 2 roadmap and the separate integer-only grading/optional-numbering design for owner review.
5. Do not implement, migrate schemas, run tests/Actions, or build APK until the roadmap and the grading/numbering design have been explicitly approved.



### 13.9 Follow-up trace — legacy fields, model round-trips and backup behavior (2026-11-30)

This follow-up narrows the remaining ambiguity around the legacy fields and the evidence provided by current tests.

**A. Exact meaning of `grade` and side labels in the legacy importer**
- `LegacyImportService` reads `grade` from legacy document-level sources (`N3` or the legacy preference key `<id>_save`) and assigns it to `ExamDocument.grade`. The model documents this field as a legacy class/grade label retained as document metadata.
- For each legacy question, the importer reads map keys `'1'`, `'2'`, `'3'`, and `'4'` as question body, right-side label, left-side label, and font size respectively. It maps keys `'2'` and `'3'` to `sideLabelRight` and `sideLabelLeft`.
- The importer does not map a typed numeric mark, a mark policy, a sub-question mark, or a grade-total record. Therefore the old `grade` document field is conclusively class/grade metadata; the two side-label strings are legacy display fields whose precise semantic meaning is not established as an authoritative grading model by this code.

**B. Correct scope of the existing document tests**
- `test/exam_document_test.dart` contains a serialization test that manually constructs two page fragments with the same `questionGroupId`, `segmentIndex` values 0 and 1, and `segmentCount` 2, then checks JSON round-trip preservation.
- The same test file separately checks round-trip preservation of `sideLabelRight` and `sideLabelLeft`.
- These tests prove that the generic document serializer can preserve explicitly supplied fragment metadata and side-label fields. They do **not** exercise `ExamEditorPage._buildQuestionSegments()`, `_logicalQuestions()`, `_edit()`, multi-page reflow, or the lossy reconstruction path. They therefore do not invalidate the editor-path defects recorded in §13.1.
- `test/exam_pdf_export_integration_test.dart` exercises a generic page image element and the embedded asset payload. It does not establish question-owned asset identity, ordered image/text blocks, or E7 semantic PDF output.
- No test was executed during this audit. The findings describe authored test source only.

**C. Backup/restore contract, more precisely**
- Backup export rewrites the content path of page elements whose type is `image` or `pdf_background` into a base64-bearing `backup-image|...` value; it fails if a referenced file is missing.
- Backup import recreates those files under app-managed `Assets/Images` or `ImportedPdf/PageImages` folders and restores the element content path. It handles the sheet logo separately under Branding.
- The code identifies assets by their current file paths and element types. It has no stable asset ID, ownership record, deduplication policy, or explicit reference graph. The current path-based backup is useful compatibility behavior, but it is not the approved E6 asset registry/identity contract.
- Since question images are not currently authored as ordered question content blocks, this backup behavior must not be presented as proof that future E7 question media is fully backed up.

**D. Branch-wide source inventory and limits**
- The branch tree was fetched recursively and contained 93 tracked files at the audited commit. The production source paths reviewed for this trace include the document model, editor, question management page, backup service, legacy importer, PDF export service, database and relevant test files.
- The exact identifiers `sideLabelRight` and `sideLabelLeft` are defined on `ExamElement`, serialized/deserialized there, populated by the legacy importer and edited/rendered in the current editor. Their critical reconstruction path is `_logicalQuestions()` and the creation branch in `_edit()`.
- No production `questionGrades` model/service or typed `marks` field was found in the inspected production model/editor/data files. The only explicit `marks` model found in the E7 PoC is `double`-typed and test-only.
- The recursive tree and selected source review are not equivalent to a successful execution of a full static-analysis/search suite. Absence claims are limited to the inspected branch tree and files; they should not be inflated into a claim that every possible dynamic/serialized legacy key has been exhaustively decoded.

**Updated interpretation:** there are two separate preservation truths. The generic serializer can preserve fragment and side-label values when they are already present in the document object; the current editor's logical-question reconstruction can still discard side-label values before saving. The legacy importer preserves two side-label strings as display fields, but does not establish that either one is the approved question-grade record. This distinction is now explicit and supersedes any broader reading of the earlier findings.



---

# 37. Three-Level Audit Progress Map — checkpoint (2026-11-30)

**Purpose:** Provide a compact navigation checkpoint after the Document Core failure/recovery mapping. This section distinguishes specification progress from production-source reconciliation and evidence closure. It does not approve new contracts, redefine the three levels, or authorize implementation.

## 37.1 Seven-engine status

| Engine | Level 1 | Level 2 | Level 3 | What is actually complete | What remains open |
|---|---|---|---|---|---|
| E1 — Page & Canvas | Proposed | Proposed | Proposed for Phase 3 | Preliminary source audit and functional decomposition are recorded | Owner review of level boundaries; production interaction/commit-path evidence; coordinate and PDF contracts; full dependency/evidence trace |
| E2 — Text | Proposed | Proposed | Proposed for Phase 3 | Preliminary source audit and functional decomposition are recorded; selected owner decisions are recorded | Owner review of level boundaries; canonical text/runs and editing evidence; IME/caret/font behavior; semantic PDF parity |
| E3 — Mathematics & Matrix | Defined | Defined | Defined for Phase 3 | Functional level decomposition is recorded; standalone tool/rendering evidence is identified | Integrated production lifecycle, typed model, layout, PDF hand-off and full acceptance trace |
| E4 — Geometry | Defined | Defined | Defined | Functional level decomposition and limited source evidence are recorded | Integrated semantic construction, constraints, measurement/predicates, vector output and complete acceptance trace |
| E5 — Chemistry | Approved | Approved | Approved | Functional/specification audit and C1–C4/F1–F4 traceability are closed at specification level | Production integration, chemistry semantics, curriculum coverage and device/PDF evidence |
| E6 — Assets | Approved | Approved | Approved | Functional/specification audit and approved ID-based lifecycle direction are recorded | Production reconciliation and implementation/evidence; current path-based behavior remains a gap |
| E7 — Exam & Question | Proposed | Proposed | Proposed | Detailed functional audit is consolidated in §15 | Owner review of level classification; production typed-question and mixed-content trace; marks/numbering and cross-engine integration |

**Interpretation:** no engine is fully closed as a production/evidence audit. E5 and E6 have closed specification-level work only. “Defined” or “Approved” in a level column must not be read as production implementation or runtime verification.

## 37.2 Shared-system status

| Shared system | Level-map status | Completed audit material | Remaining unknowns / closure work |
|---|---|---|---|
| Document Core | OPEN | Focused working audit; three-level capability model; initial model, persistence and lifecycle-path findings; FR-01…FR-23 roadmap mapping | Complete production call-site inventory; stable identity and typed relationships; mutation acceptance coverage; legacy migration evidence; cross-system ownership and recovery dependencies |
| Command & History | OPEN | Shared-system source-audit track and lifecycle dependencies identified | Production command boundary, reversible mutation semantics, history finalization, undo/redo and import/restore trace |
| Persistence | OPEN | SQLite presence and current database/document-version distinction identified | Accepted-state transaction boundary, document migration, atomic document/asset persistence, concurrency and recovery evidence |
| Page Flow | OPEN | Legacy question-only reflow limitation identified | Cross-engine flow model, logical question/page-fragment relationships, measurement, overflow and multi-page acceptance |
| PDF & Print | OPEN | Raster export and print hand-off identified | Canonical output path, page mapping, semantic/vector output, asset resolution and physical print fidelity |

## 37.3 Three-level model — current interpretation

- **Level 1:** minimum integrated capability. Its boundary must be traceable across the owning engine and the shared systems it depends on.
- **Level 2:** complete foundational capability. It must not be treated as “Level 1 plus optional polish”; cross-engine integrity and lifecycle completeness remain part of its audit.
- **Level 3:** advanced/future capability. Its planning placement in Phase 3 does not remove the need to preserve architectural compatibility during Phase 2.

The level labels are not a percentage-completion score and do not determine implementation order. Level 1/Level 2 sequencing remains undecided pending the dependency audit.

## 37.4 Next audit focus and exit condition

The next work remains within the **Document Core** track, not a transition to another system. The immediate task is to finish the Core roadmap inventory by separating:

1. Confirmed repository facts and inspected production paths.
2. Owner-approved requirements and decisions.
3. Proposed architectural requirements awaiting owner approval.
4. Unknowns that cannot be resolved from the available repository evidence.
5. Future evidence obligations that are specified but not executed.

Document Core remains OPEN until its production mutation paths, stable identity/relationship model, legacy/version behavior and shared-system hand-offs are traceable at the required three levels. This checkpoint does not close Core or authorize a new contract.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK or runtime behavior was changed or executed.


---

# 38. Three-Level Roadmap — Historical checkpoint: Completed Audit vs Unknowns (2026-11-30)

**Status note (2026-12-02):** This is a dated historical checkpoint. Its E1–E4 proposed/open labels and E5/E6/E7 snapshots are superseded for current engine disposition by §54. Preserve this section as historical audit evidence; do not use its earlier E1–E4 labels to reopen their approved specifications. The production-source findings and evidence limitations recorded here remain historical observations, not claims of implementation completion.

**Purpose:** Replace a simple status snapshot with an explicit distinction between (a) work completed at specification/audit level, (b) production behavior evidenced by source inspection, and (c) unknowns or evidence that remain open. This is a roadmap assessment only. It does not approve new contracts, implementation, test execution, CI, schema migration or a change in Phase 2 scope.

## 38.1 Reading rules

- **Specification complete** means the functional scope and its traceability have been reviewed/approved at the stated level. It does not mean production code implements it.
- **Source-audited** means the current branch's inspected production paths support the stated finding. It is static evidence, not runtime proof.
- **Authored evidence** means test or acceptance descriptions exist. It is not a passing result.
- **Unknown** means the available register/source inspection does not establish the fact. Do not fill the gap by assumption.
- **L1/L2/L3** classify capability completeness. They do not establish implementation order, percentage completion or permission to build.

## 38.2 Seven-engine roadmap

| Engine | L1 audit position | L2 audit position | L3 audit position | Completed audit work | Remaining unknowns / blockers |
|---|---|---|---|---|---|
| **E1 — Page & Canvas** | Proposed boundary; production only partial | Proposed boundary; production capabilities largely absent | Proposed future scope; not evidenced | Functional decomposition, ownership boundaries, acceptance outline and preliminary production-source pass. Confirmed page composition, page-local numeric geometry, tabs and basic rendering. | Owner approval of exact L1/L2 split; canonical coordinate unit/origin/precision; production camera, hit testing, selection, move/resize and gesture arbitration; multi-page scene policy; shared Core/Command mutation path; runtime/device evidence. PoCs remain separate. |
| **E2 — Text** | Proposed boundary; basic plain-text/RTL path present | Proposed boundary; structured/rich text and complete editing foundation absent | Proposed future scope; not evidenced | Functional decomposition, cross-engine boundaries, three owner-approved decisions in §5.8, preliminary source audit. Confirmed plain-string editing, hard-coded RTL question path, whole-question styles and constrained TextPainter measurement. | Owner approval of level split; canonical paragraph direction and mixed bidi policy; TextBlock/TextRun schema and migration; inline formatting; IME/caret/selection acceptance on Android; font resolution/fallback; edit-vs-render metric parity; semantic PDF shaping and extraction. |
| **E3 — Mathematics & Matrix** | Defined as a functional foundation; not integrated in production | Defined as complete current capability; production evidence insufficient | Defined for Phase 3; future readiness not evidenced | Functional decomposition, completion/acceptance criteria, dependency and risk registers, preliminary source pass. Confirmed standalone TeX input/preview and generic math renderer branch. | Integrated create/open/edit workflow; typed/versioned math and matrix model; matrix-specific production behavior; constrained measurement and pagination; error/diagnostic policy; Core/History/Persistence hand-off; semantic/vector PDF adapter; executed evidence. |
| **E4 — Geometry** | Defined; only isolated/basic production pieces evidenced | Defined; complete semantic construction foundation not evidenced | Defined; advanced maturity not evidenced | Functional ownership and level boundaries, acceptance specification, dependency/integration matrix, preliminary source pass. Confirmed standalone basic-shape tool and limited generic geometry renderer. | Integrated authoring workflow; stable point/vertex identities; construction graph and constraints; measurements/units; robust intersections and degeneracy rules; semantic hit testing; deterministic vector output; Core/History integration and executed evidence. |
| **E5 — Chemistry** | Owner-approved; specification audit closed | Owner-approved; specification audit closed | Owner-approved; specification audit closed | Product scope and authority hierarchy, C1–C4 component specifications, F1–F4 traceability, cross-component integration, release-one boundaries, level consistency and evidence-state discipline are recorded. Preliminary production-source reconciliation is also recorded. | Production integration and semantic behavior; reconciliation of each approved requirement with actual editor/runtime path; curriculum coverage evidence; device/offline behavior; preview/output/PDF parity; tests authored/executed and physical/PDF evidence. Specification closure must not be restated as implementation closure. |
| **E6 — Assets** | Owner-approved; specification audit closed | Owner-approved; specification audit closed | Owner-approved; specification audit closed | Approved ID-based identity/lifecycle direction, storage and file-category decisions, lifecycle invariants, retention/restore boundaries, requirement-to-test traceability and specification audit closure. Production-source reconciliation confirms current app remains path-based. | Production registry and AssetId relations; managed image import and multiple references; lifecycle journaling; deletion/retention/purge concurrency; external permission loss; backup/restore integrity; migration from path-based records; verified crash/recovery evidence. |
| **E7 — Exam & Question** | Functional decomposition proposed; core typed foundation absent | Functional decomposition proposed; broad release-one capability absent in production | Proposed future maturity; not approved as a final level allocation | Detailed functional audit, owner-confirmed creation and project lifecycle decisions, approved question library/composition/media/marks/numbering product requirements, source-audit addenda, legacy-field trace and grade-integrity requirements. | Owner approval of E7 L1/L2/L3 boundaries; canonical typed Test/Exam and Question/Part model; stable identity/order independent of page coordinates; ordered mixed content blocks and multi-image relations; integer-only grade ownership/totals; numbering implementation; legacy grade semantics/migration; copy/reorder/reflow; Core/E6/History/PDF integration. |

### 38.2.1 Engine-level conclusion

- **Specification-level closure:** E5 and E6 only, within the explicit scope recorded in their sections.
- **Detailed audit material but not final level approval:** E1–E4 and E7.
- **Production implementation closure:** none of E1–E7 is established by this register.
- **Runtime/CI/device evidence:** no new execution evidence is claimed in this audit checkpoint.

## 38.3 Five shared systems — three-level roadmap

The shared-system L1/L2/L3 mapping in §14.7–§14.9 remains a **provisional audit crosswalk**, not owner-approved feature scope.

| Shared system | L1 | L2 | L3 | What is established | What remains unknown/open |
|---|---|---|---|---|---|
| **Document Core** | Not met | Not met | Not assessable as approved scope | Generic serializable model; partial document/element identity; SQLite save path; initial lifecycle inventory; FR-01…FR-23 failure/recovery roadmap; requirement-to-source crosswalk. | Complete mutation-source inventory; stable Page/Question/Part identities; typed payload and relationship model; sole validation/acceptance boundary; legacy document migration; revision/snapshot semantics; exact Core L3 scope. |
| **Command & History** | Not met | Not met | Not assessable as approved scope | Current editor's local state/direct-save behavior and absence of a shared command gateway are source-audited. Required lifecycle touchpoints are mapped. | Command identity and dispatch boundary; preview/commit/cancel; atomic cross-engine mutations; undo/redo and grouping; import/restore integration; history durability and completion semantics; L3 scope. |
| **Persistence** | Partial | Not met | Not evidenced | SQLite CRUD and database v1→v2 grade-column migration; basic save/reopen test source; current distinction between DB version and document schema version. | Domain migration chain; accepted-state write boundary; atomic document/asset persistence; revisions/CAS; recovery journal; concurrency and failure-injection evidence; L3 reliability criteria. |
| **Page Flow** | Partial | Not met | Not assessable as approved scope | Existing question-only height measurement and whole-question reflow; known one-segment behavior and oversized-question rejection. | Canonical page-size mapping; logical question/page-fragment identity; cross-engine measurement; typed content flow; fragmentation/continuation; overflow policy; deterministic recovery; L3 scale/performance criteria. |
| **PDF & Print** | Partial | Not met | Not evidenced | Current raster page capture, A4 PDF generation, embedded project payload and print hand-off; corresponding test source is identified. | Page-specific physical dimensions; canonical semantic renderer; vector/selectable text and font embedding; asset resolution; preview/PDF parity; incomplete-output recovery; physical printer verification and L3 diagnostics/performance. |

## 38.4 Cross-cutting unknowns that block a reliable final roadmap

These are not new requirements or decisions. They are the unresolved facts/dependencies that prevent the roadmap from being called complete:

1. **Canonical mutation route:** the production editor, legacy import and backup restore paths currently reach persistence without a demonstrated shared Core acceptance and Command & History lifecycle.
2. **Identity graph:** Page identity and canonical Question/Part identity are not first-class in the current generic production model; the relationship between logical content and page fragments is incomplete.
3. **Order versus presentation:** E7 order must not be inferred from page coordinates, y-position or visible numbering. The canonical source and migration behavior remain to be established.
4. **Grade truth and legacy semantics:** document-level `grade` is class/grade metadata in the inspected importer; `sideLabelLeft/Right` are legacy display strings, not proven canonical marks. Any remaining `questionGrades` consumers and historical representations require exact trace before migration decisions.
5. **Asset relation truth:** current backup and editor behavior is path-based; it does not establish the approved AssetId/reference graph or atomic relation lifecycle.
6. **Page geometry and output:** model dimensions, editor display scaling and fixed-A4 raster export do not yet form one evidenced page-space/output contract.
7. **Evidence state:** existing tests and PoCs are authored artifacts unless a matching current-branch execution result is recorded. This audit round ran none.

## 38.5 What is complete enough to carry forward

The following work can be treated as established roadmap material, without treating the underlying production capabilities as complete:

- The seven-engine ownership map and the five separate shared-system responsibilities.
- The common meaning of L1 (minimum integrated), L2 (complete foundation) and L3 (advanced/future), while preserving owner review where level allocations remain proposed.
- E5 and E6 specification-level closure and their separately recorded production gaps.
- E7 owner-approved product requirements for Test/Exam creation, question composition, multiple images, optional integer-only marks and optional numbering.
- The Document Core failure/recovery roadmap FR-01…FR-23 and its open dependency list.
- The current production-source findings and the explicit separation of production code, PoCs, authored tests and executed evidence.

## 38.6 Next action — remain on the roadmap, do not switch systems

The next audit action is to reconcile **Document Core's remaining roadmap unknowns** against the already-recorded E7 identity/grade requirements, E6 AssetId boundaries, Page Flow fragmentation and Persistence migration findings. The output should be a short dependency/unknown register, not a new Core contract.

Do not begin a separate Command & History, Persistence, Page Flow or PDF & Print audit until the owner has reviewed the consolidated three-level roadmap and decided that the remaining Core unknowns are sufficiently mapped. No implementation, test execution, CI or APK build is authorized by this section.

**Change boundary:** documentation only. No application code, database schema, tests, CI, APK or runtime behavior was changed or executed.


---

# 39. Document Core dependency / unknown reconciliation — 2026-11-30

**Purpose:** Record the current cross-system dependency map for the three-level roadmap. This is an audit/navigation update only; no new contract, level allocation, implementation sequence or owner decision is approved here.

The detailed register is in [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §15](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 39.1 Reconciled dependency areas

| Core area | Current established position | Related systems | Unresolved point |
|---|---|---|---|
| Identity graph | Production has document/element IDs; no first-class Page ID or complete typed Question/Part aggregate evidenced. | E1, E7, Page Flow | Stable identity scopes, parent/part graph, fragment IDs and legacy mapping. |
| Mutation authority | Several production mutation/import/restore paths reach SQLite save without an evidenced shared Core acceptance step. | Command & History, Persistence, E1–E7 | Complete acceptance/revision route and any remaining mutation origins. |
| Grade truth | **Active phase-2 SOURCE FACT:** no production `questionGrades` symbol in the scanned `lib/`; `sideLabelLeft/Right` remain generic strings, not proven canonical marks. **Historical code evidence:** the main-branch/history trace identifies `ExamSheetSettings.questionGrades` as positional `List<int?>`, serialized as `question_grades`, with later score-grid label precedence; this is not active phase-2 production code and is not proof of the shape of authentic user databases/backups. | E7, Persistence | Provenance-backed historical data shapes, authoritative grade ownership, and safe non-destructive mapping; see Document Core working audit §§18.3, 18.4 and 42.3. |
| Asset relations | AssetId direction is owner-approved; current production remains path-based. | E6, E7, Persistence, PDF & Print | Reference graph, sharing/cardinality, migration and restore atomicity. |
| Semantic order | Current logical groups are ordered by Y position; fragment order uses `segmentIndex`. | E1, E7, Page Flow | Canonical order independent of layout and numbering. |
| Page fragmentation | Existing grouping/segment fields are partial; complete logical question-to-page-fragment graph is not evidenced. | Page Flow, E1–E4, E7 | Continuation, cross-page integrity, mixed-content measurement and overflow behavior. |
| Version/migration | DB version 2 and document schemaVersion 1 are distinct; no document JSON migration dispatch evidenced. | Persistence, E6, E7 | Revision semantics, compatibility matrix, authentic legacy corpus and rollback. |
| PDF/output mapping | Raster A4 output is present; canonical coordinate/resource mapping is not established. | PDF & Print, E1–E7, E6 | Page geometry parity, semantic output and reliable asset resolution. |

## 39.2 Status discipline

- E7 owner-approved product requirements do not approve a typed persistence schema.
- E6 AssetId approval does not establish that production has implemented AssetId references.
- Source-observed fragment/order behavior is not an approved semantic-order contract.
- Historical Git/source evidence for positional `questionGrades` is distinct from both active phase-2 production implementation and authentic user database/backup evidence; do not collapse these evidence classes or infer a migration mapping.
- SQLite migration and CRUD are not proof of document-schema migration or atomic document/asset recovery.
- Authored tests and PoCs are not executed integration or device/output evidence.

## 39.3 Disposition

The main cross-system dependencies are now mapped for roadmap review. The canonical identity graph, mutation acceptance/revision authority, legacy grade semantics, asset-reference lifecycle, semantic order, fragmentation rules, document migration policy and PDF mapping remain unknown or require future evidence.

Document Core remains **OPEN**. This update does not authorize implementation, contract approval, tests, CI or APK work. Documentation only.


---

# 40. Document Core cross-level boundary audit — 2026-11-30

**Purpose:** Record the L1/L2/L3 overlap and omission review. Detailed analysis is in [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §16](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 40.1 L1 versus L2 — cumulative boundary

| Repeated topic | L1 meaning | L2 meaning |
|---|---|---|
| Identity | Minimum required identity and uniqueness | Stable semantic graph and lifecycle preservation |
| Typed content | Safe discriminator/version admission | Complete approved E1–E7 payload and reference coverage |
| Assets | Minimum document-reference safety | AssetId lifecycle, sharing, migration, restore and deletion integrity |
| Legacy/versioning | No silent loss or reinterpretation; separate version scopes | Authentic historical corpus, migration chain, idempotence and rollback |
| Persistence | Accepted-state save/reopen boundary | Cross-resource commit, history, recovery and stale-revision integrity |
| Ordering/fragmentation | Minimum page membership and representation | Independent semantic order and stable fragment continuity |
| Evidence | Minimum admission and round-trip proof | Full cross-engine lifecycle and recovery proof |

## 40.2 Findings

- The repeated topics are cumulative rather than inherently duplicated, provided the L1 minimum and L2 lifecycle-complete outcomes remain distinct.
- Engine owners retain domain semantics; Core owns document envelope, admission and graph integrity. E6 owns asset bytes/lifecycle; Persistence owns durable storage; Command & History owns command lifecycle; Page Flow owns fragmentation; PDF & Print owns output.
- No additional Core-owned functional domain was established by this review.
- L3 remains a proposal; its mandatory scope and measurable thresholds are not owner-approved.

## 40.3 Status

Document Core remains **L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE**. This is a roadmap consistency checkpoint, not contract approval or implementation authorization.


---

# 41. Document Core requirement-to-evidence traceability audit — 2026-11-30

**Purpose:** Record the consolidated result of the requirement-level traceability round. The detailed ten-row matrix is in [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §17](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 41.1 Authority and level disposition

| Requirement | Authority | Core primary level | Current trace disposition |
|---|---|---|---|
| REQ-DATA-001 | PROPOSED | L1 provisional | Generic model and serializer exist; no independent Core admission authority or executed acceptance evidence. |
| REQ-DATA-002 | PROPOSED | L2 provisional | Document/Page/Element substrate only; complete typed entity/relationship graph absent; PoCs are not production. |
| REQ-DATA-003 | PROPOSED | L1 provisional, extended L2 | Document/Element IDs exist; Page and logical Question identities are not first-class; no uniqueness/continuity test evidence. |
| REQ-DATA-004 | PROPOSED | L2 provisional | Basic formatting serializes; complete typed formatting lifecycle and output parity are not evidenced. |
| REQ-DATA-005 | APPROVED + VERIFY | L1, extended L2 | SQLite v1→v2 and synthetic legacy fixtures exist; no document migration chain or authentic legacy corpus evidence. |
| REQ-DATA-006 | APPROVED — PLANNED | L2 | No canonical Grade Record/owner in current production model; historical positional list is migration input only; no grade-owner/reorder execution evidence. |
| REQ-LEGACY-001 | APPROVED | L2 Core contribution only | Core can preserve document data/semantics; whole-app function parity remains untraced. |
| REQ-LEGACY-002 | APPROVED | L2 Core contribution only | Current Core matrix is partial; whole-product function → implementation → file → test → compatibility matrix remains incomplete. |
| REQ-LEGACY-003 | PROPOSED | L2 candidate only | Not a mandatory gate; no promotion by mapping. |
| REQ-LEGACY-004 | APPROVED | L2 Core contribution only | Core data/identity preservation is partial; whole-product non-regression requires engine-level evidence. |

## 41.2 Evidence-state normalization

- Relevant production paths are identified in the Core working ledger §17 and shared-system source crosswalk §14.7.1–§14.7.3.
- Current model, database, legacy-fixture and PDF integration tests are **authored sources**, not verified passing runs in this audit.
- DC-L1/DC-L2 and E7-CORE test IDs are acceptance specifications unless separately linked to authored test code and a recorded run.
- Existing legacy fixtures are synthetic, not authentic production database samples.
- No tests, CI, APK, device or physical-output checks were run for this round.

## 41.3 Material traceability gaps

1. Retrieve authentic anonymized historical SQLite/document/backup samples and verify REQ-DATA-005 plus the approved legacy safeguards.
2. Complete the whole-application function inventory and the explicit REQ-LEGACY-002 function-to-file-to-proof-test-to-compatibility matrix.
3. Define and later verify stable grade ownership for REQ-DATA-006; do not infer canonical grades from positional indices or legacy side-label text.
4. Add explicit formatting-preservation trace assertions if the owner later approves the corresponding Core scope; current tests cover only basic formatting fields.
5. Keep REQ-DATA-001…004 and REQ-LEGACY-003 proposed until an owner decision changes their authority.
6. Do not assign mandatory L3 acceptance scope from these requirements.

## 41.4 Disposition

The traceability structure is now row-complete for the ten original REQ-DATA/REQ-LEGACY identifiers, but evidence closure is not achieved. **Document Core remains OPEN; L1 NOT MET, L2 NOT MET, L3 NOT ASSESSABLE AS APPROVED SCOPE.** This is a documentation checkpoint only and does not approve a contract, implementation sequence or new requirement.


---

# 42. Focused legacy-component and historical-grade source reconciliation — 2026-11-30

**Detailed evidence:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §18](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 42.1 Legacy source inventory recovered

A bounded component inventory is available in the historical repository snapshot `Xhdkxnnd/exam-editor-pro` at `c19c812240860829660ee26c32b1469bb970260c`, file `docs/legacy-app-recovery/README.md`. It records:
- `HomeActivity`: exam list and metadata lifecycle;
- `EnterOneActivity`: question editor, text, mark/side fields, formatting and math-symbol insertion;
- `ExzamVActivity`: preview, continuation, question management and PDF;
- `DatabaseHelper`: legacy SQLite CRUD;
- `tarwesah.xml`, `enter_one.xml`, `exzam_v.xml`: legacy forms/layouts;
- recovered font and formatting behavior.

The README says the APK was reverse-engineered using APKTool/JADX and warns that the decompiled output is not a clean source project. The component inventory is therefore a bounded recovery reference, not a complete feature-by-feature parity catalogue.

## 42.2 Boundary and traceability status

- The historical project explicitly assigns a focused legacy architectural-impact review to Phase 2, consolidation to Phase 2.5, and full legacy parity implementation/acceptance to Phase 3.
- §18.2 maps recovered components to candidate current paths and existing authored tests for Core-facing concerns only.
- REQ-LEGACY-002 remains **OPEN**: a complete function → new implementation → responsible file → proof test → compatibility status matrix is not present. Generic model/database/PDF tests do not prove whole-app parity.
- No Phase 3 feature inventory or parity implementation was started in this round.

## 42.3 Historical grade-source clarification

- Historical commit `5339652ba17e04fcdf2d2d44a838e3a04db199e8` introduced positional `List<int?> questionGrades` / `question_grades` in `ExamSheetSettings`.
- Later historical commit `8b9f15f27168bdf204fe9dd7b2c8eb08b78002a7` made capsule `questionGradeLabels` the preferred score-grid source when supplied, retaining the positional list as a fallback for older callers.
- Legacy importer fields `item['2']` / `item['3']` are text values mapped to `sideLabelRight` / `sideLabelLeft`; they are not proven canonical numeric marks.
- The active phase-2 model still has no canonical Grade Record/owner. No automatic positional reassignment or side-label numeric coercion is justified.
- Authentic historical SQLite/document JSON/backup samples remain unavailable in this evidence set.

## 42.4 Disposition

The legacy component-source gap is narrowed, but whole-product REQ-LEGACY-002 traceability is not closed. Historical grade source is better understood at Git-history level, but real-data verification and stable grade ownership remain open. **Document Core remains OPEN; L1 NOT MET, L2 NOT MET, L3 NOT ASSESSABLE AS APPROVED SCOPE.** No contract, implementation, test execution or CI was authorized or performed.


---

# 43. Document Core criterion-to-authority crosswalk — 2026-11-30

**Detailed matrix:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §37](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 43.1 Scope and result

The crosswalk covers all **14 DC-L1 criteria, 20 DC-L2 criteria and 10 DC-L3 proposal domains**, and separates original requirement authority, owner boundary, current production/test evidence and normalized disposition.

Key outcomes:

- REQ-DATA-001…004 and REQ-LEGACY-003 remain proposed; no criterion promotes them to approved scope.
- REQ-DATA-005 remains approved + verify; REQ-DATA-006 remains approved — planned; REQ-LEGACY-001/002/004 remain approved.
- E7's approved Question/Part identity, hierarchy and integer-only grading behavior are preserved as approved product constraints, without treating detailed schemas or persistence contracts as approved.
- E6 AssetId and asset lifecycle architecture remains accepted at specification level; current production path-based behavior is not implementation evidence.
- Some criteria are split-owner or program-level dependencies rather than Core-owned implementation: coordinate/page-space, asset lifecycle, grade semantics, reflow, transaction coordination, deletion policy and PDF rendering.
- DC-L1-13 structured acceptance-result API, DC-L2-11 universal identity remapping and DC-L2-14 snapshot-isolation mechanism have no direct approved original requirement defining their exact contract.
- DC-L3-01…10 and DC-L3-T01…T08 remain proposal/conditional future scope, not mandatory closure gates.

## 43.2 Evidence and closure status

- Existing production-source and authored-test mappings remain in Core §§29–32; the new Core §37 adds authority and ownership normalization.
- DC-L1-T01…T12 and DC-L2-T01…T20 are acceptance specifications, not execution records.
- No tests, CI, APK, physical-device or PDF/print verification were run for this round.
- REQ-LEGACY-002 remains open for its whole-product function → implementation → file → proof-test → compatibility matrix; this Core crosswalk does not substitute for the later full parity phase.

**Disposition:** Document Core remains **OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE**. This checkpoint does not approve the criteria set, a new contract, implementation, or a change of audit phase.

**Change boundary:** documentation only. No application code, schema, tests, CI, APK or runtime behavior was changed or executed.


---

# 44. Document Core L2 minimum-gate boundary audit — 2026-11-30

**Detailed findings:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §38](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 44.1 Result

The five proposed C-L2-A…E gates remain a useful minimum Core decomposition only with explicit owner splits:

- Core owns document envelope/version admission, document-wide invariants, Core-owned identity integrity and final candidate accept/reject.
- E1 owns page-space; E2–E7 own typed domain payload semantics; E6 owns AssetId/bytes/lifecycle; E7 owns Question/Part/Grade semantics; Page Flow owns fragmentation/reflow; Command & History owns command lifecycle; Persistence owns durable transactions/migrations; PDF & Print owns output.
- All candidate-producing paths must be shown to pass through Core before canonical acceptance, but route orchestration is integration evidence jointly owned with Command & History and operation owners, not Core dispatch ownership.
- Snapshot/revision isolation is a coordinated interface, not a presumed Core-only mechanism.
- Unknown payload preservation must follow explicit owner-schema policy; Core must not reinterpret domain data.
- Authentic legacy corpus acquisition and whole-product REQ-LEGACY-002 parity remain shared/later-phase dependencies.
- Atomicity, rollback, asset retention, grading calculations, semantic deletion, pagination and PDF fidelity are not Core-only closure duties.

## 44.2 Criteria coverage and status

All DC-L2-01…20 remain represented in the cross-system traceability index. DC-L2-14, 15, 17, 18, 19 and 20 are expressly separated as coordinated or external/program-level dependencies rather than silently treated as Core-only deliverables.

**Disposition:** the five gates remain proposals, not approved contracts. **Document Core remains OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.** No tests, CI, APK or runtime verification was run.

**Change boundary:** documentation only; no application code or schema changed.

---

# 45. Document Core lifecycle route-coverage audit — 2026-11-30

**Detailed operation matrix:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §39](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 45.1 Coverage result

The lifecycle audit reconciles creation, load, edit, page/question operations, settings, assets, save, import, backup/restore, copy, append/insert, reflow, deletion, history and PDF/output paths. It separates an observed production route from an API, a proposal, a roadmap failure scenario or an authored test.

- **Observed:** new-document construction; database list/load and deserialization; editor mutation and save; page add/delete/replace; question add/edit/delete; settings mutation; legacy import; generic PDF extraction and page insertion/replacement; embedded editable-PDF replace-content; backup export/restore; question reflow; PDF export.
- **Partially evidenced:** single-document open path; asset add/replace/delete lifecycle; semantic append/merge; cross-page fragmentation; PDF preview and full recovery cleanup.
- **Not evidenced as production operations in the inspected 19-file Dart source set:** autonomous autosave; manual question/page reorder; document/question duplication; a caller for whole-document database deletion; undo/redo; print hand-off.
- The existence of `ExamDatabase.delete(id)` and a database CRUD delete test does not establish a user-facing whole-document deletion workflow.
- Queued editor saves do not establish autonomous autosave.
- FR-07/09/10 undo/redo scenarios are roadmap failure cases, not production implementation evidence.
- Generic PDF page insertion is not proof of semantic question append or whole-document merge.
- Backup restore is same-ID restore/upsert; embedded PDF project import is replace-content under the destination Document ID; neither is duplicate.

## 45.2 Core and system ownership

- Document Core owns the document envelope, document-wide invariants, candidate acceptance/rejection and reference-graph integrity.
- E1 owns page-space and canvas interaction; E2–E7 own their domain semantics; E6 owns AssetId/bytes/asset lifecycle; E7 owns Question/Part/grade semantics.
- Page Flow owns reflow/fragmentation; Command & History owns undo/redo; Persistence owns durable storage/deletion transactions; PDF & Print owns preview/render/export/print.
- The inspected production routes do not demonstrate a common Core acceptance boundary before persistence. This remains the central Core integration gap, not a reason to assign other systems' operations to Core.

## 45.3 Evidence and disposition

- Existing authored evidence is limited to model serialization/round-trip, SQLite CRUD, synthetic legacy fixtures, widget/layout slices and PDF export integration. These do not establish full lifecycle acceptance, authentic legacy migration, cross-resource recovery or undo/redo.
- No test, CI, APK, device or print execution was performed for this round.
- The route matrix is an inventory of what is known and unknown, not a statement that all lifecycle requirements are implemented or approved.
- **Document Core remains OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE.**
- This is documentation-only. No code, schema, tests, CI, APK, runtime behavior, operation contract or ownership decision was changed or approved.


---

# 46. Document Core failure-to-lifecycle route reconciliation — 2026-11-30

**Detailed FR-01…FR-23 mapping:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §40](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

## 46.1 Result

The Failure & Recovery Matrix is now reconciled item-by-item against the production lifecycle inventory in Document Core §39. The reconciliation distinguishes an observed initiating operation from an implemented recovery path.

- **Observed route, recovery unproven:** database save/commit (FR-04), backup export (FR-11), restore/import (FR-12/13), and PDF export (FR-21).
- **Observed mutation routes, but Core/history stages not evidenced:** FR-02/03/06/07/08. These remain required architectural interruption boundaries, not proof of an existing shared acceptance/history pipeline.
- **Partial neighboring routes only:** FR-01/05/16/18/19/20/22/23. Asset staging/deletion, provider failure, document migration, concurrency, backup finalization and rollback are not demonstrated end-to-end.
- **No corresponding production route evidenced:** undo/redo (FR-09/10), unified recovery execution (FR-15), and permanent asset purge (FR-17).

## 46.2 Lifecycle distinctions preserved

- FR-16/17 describe E6 asset deletion/purge, not a user-facing whole-document deletion workflow. The inspected source set contains an uncalled database delete API only.
- Page/question visual deletion does not prove semantic Question/Part/Grade deletion or asset-reference cascade.
- Backup restore, embedded-PDF replace-content and generic PDF page insertion are distinct from duplication or semantic append/merge.
- Queued saves do not prove autonomous autosave.
- PDF export (FR-21) remains distinct from restorable backup creation/finalization (FR-11/22).
- The central integration gap remains: no inspected production mutation route demonstrates a common Document Core accept/reject boundary before durable persistence.

## 46.3 Disposition

The 23 FR entries are now individually classified against known production routes, but this is **route traceability, not recovery implementation or proof**. Document Core remains **OPEN — L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE**.

Next audit artifact: a route-specific recovery coverage index for observed routes only, tracing trigger/call site, candidate data, durable resources, interruption points, current fallback/cleanup and missing evidence. Do not invent production routes for capabilities marked not evidenced.

**Change boundary:** documentation only. No application code, schema, tests, CI, APK, runtime behavior or device state was changed or executed.


---

# 47. Owner decision — audit depth boundary and next Document Core review — 2026-11-30

**Decision: APPROVED.** The owner accepts the FR-01…FR-23 lifecycle-route reconciliation as sufficient at the current roadmap stage. Failure & Recovery mapping is closed at the functional/architectural map level, with known gaps retained; the proposed route-by-route recovery coverage index is not required in this phase.

From this point, record only major lifecycle routes, principal failure/recovery risks and material gaps. Avoid exhaustive call-site tracing and detailed recovery design unless necessary to establish a missing capability or resolve a material map ambiguity. Do not create implementation contracts, algorithms, coordinators, state machines or code changes as part of this audit.

**Next step:** a concise final completeness review of Document Core's three levels, verifying clear scope separation and essential lifecycle coverage. Document the result before considering transition to another engine.

**Status:** failure/recovery mapping closed for this phase; Document Core remains open pending the concise three-level review. Documentation only; no code, tests, CI or runtime work.


---

# 48. Final concise Document Core three-level review — 2026-11-30

**Result:** The three-level Document Core map is structurally clear enough for roadmap planning, but the audit and the system itself are not closed.

| Level | Map boundary | Final status |
|---|---|---|
| L1 — Minimum Integrated Foundation | Minimum canonical document authority, invariant admission and safe Persistence hand-off | **NOT MET** |
| L2 — Complete Foundational Core | Complete approved release-scope identity/relationship graph, typed-owner integration, compatibility and lifecycle acceptance | **NOT MET** |
| L3 — Production Maturity and Future Readiness | Additional measurable diagnostics, resilience, scale and evolution maturity | **NOT ASSESSABLE AS APPROVED SCOPE** |

The cumulative separation is clear: L1 establishes the minimum safe canonical workflow; L2 expands it across approved release scope; L3 is a separately approved maturity layer, not a route for introducing unapproved product features. The lifecycle inventory distinguishes observed, partial and unproven routes, and the cross-system ownership split keeps domain semantics, assets, history, persistence, page flow and PDF/print responsibilities outside Core where appropriate.

**Material blockers retained:** (1) the exact approved Core entity/field and identity ownership register is not fully settled; (2) some criteria remain proposals or external dependencies rather than approved Core obligations; (3) source-to-test and executed acceptance evidence is incomplete; (4) authentic historical samples required for legacy compatibility are not present in the current evidence set. These are approval/evidence/ownership gaps, not a reason for another deep exploratory pass now.

**Disposition:** the three-level map is sufficiently separated for roadmap planning, but Document Core must not be marked complete and transition as a completed system. Preserve **L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE**. Next work, when authorized, should address the already identified owner decisions and evidence gaps without expanding Core ownership or reopening exhaustive source tracing.

Documentation only; no application code, schema, tests, CI, APK or runtime behavior was changed or executed.


---

# 49. Four remaining Document Core gaps — bounded roadmap dispositions — 2026-11-30

The four gaps identified in §48 have been dispositioned without reopening deep source exploration or claiming implementation/evidence that does not exist.

1. **Core entity/owner boundary — closed at ownership-map level.** Document Core owns canonical Document and Page identity, Page membership/order and document-wide integrity; E1 owns page geometry/interaction; E7 owns semantic Question/Part identity and grading/numbering meaning; E6 owns AssetId and asset lifecycle; E2–E5 own typed payload semantics. Core accepts the complete document graph and checks references; it does not absorb those owners' behavior. Exact ID formats, uniqueness scopes, migration maps and APIs remain later owner-contract details.
2. **Requirement authority — closed at classification level.** Preserve official v1.2 states: REQ-DATA-001…004 **PROPOSED**; REQ-DATA-005 **APPROVED + VERIFY**; REQ-DATA-006 **APPROVED — PLANNED**; REQ-LEGACY-001/002/004 **APPROVED**; REQ-LEGACY-003 **PROPOSED**. The recovered wording/Core-contribution mapping in working audit §27.6 supersedes the earlier missing-source note. No proposal is promoted by repetition; whole-product legacy obligations remain cross-engine.
3. **Source/test evidence — audit classification closed, execution gate open.** Source inspection and authored tests are not executed acceptance evidence. No tests, CI, APK or runtime/device checks were run in this phase. L1/L2 remain **NOT MET** until later authorized implementation and execution evidence is available. REQ-LEGACY parity/traceability needs whole-product proof, not Core-only evidence.
4. **Authentic legacy corpus — compatibility claim conservatively bounded.** No authentic anonymized historical database/backup corpus is established; existing fixtures are synthetic. Do not claim broad historical compatibility. Limit claims to specifically inspected formats/cases. REQ-DATA-005 remains **APPROVED + VERIFY**; representative authentic samples or an explicitly narrowed supported-version boundary are required before broader compatibility claims.

| Gap | Roadmap closure | Remaining technical gate |
|---|---|---|
| Ownership | Closed at map level | Exact IDs/scopes/contracts |
| Requirement authority | Closed at status classification | Explicit approval for proposals; cross-engine legacy proof |
| Evidence | Closed as classification | Authorized implementation/test/CI/runtime evidence |
| Authentic corpus | Closed by conservative claim boundary | Samples or explicit supported-version limit; REQ-DATA-005 verification |

**Overall Document Core status is unchanged:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**. The four roadmap ambiguities are now dispositioned; this does not mark Document Core complete. Documentation only; no code, schema, tests, CI, APK or runtime behavior was changed or executed.

---

# 50. Focused Document Core entity-ownership contradiction audit — 2026-11-30

The first gap in §49.1 was reopened because the earlier “closed at ownership-map level” disposition did not reconcile several contradictory descriptions of the same entities and relations.

## 50.1 Confirmed specification contradictions

1. Working Document Core §16.1 depicts Logical Questions beneath Pages, while §§23–24 and E7 §15.5 describe document-scoped logical Questions that can span pages. Page-bound fragments, not semantic Questions, belong to Pages.
2. E7 §15.4 assigns the question-to-asset relationship to E7, while the accepted E6 contract and §9 assign normalized owner-to-asset reference records, reference tracking and lifecycle authority to E6. The two statements must refer to different layers, not duplicate ownership of one record.
3. “Element” is used for semantic content, typed payloads, visual placements and fragments without a consistent qualifier. This risks confusing E7 content-block identity, E2–E5 payload identity, E1 placement, Page Flow fragments and Core graph integrity.
4. Grade semantics are E7-owned, but a separate Grade Record entity/ID is not yet an approved schema decision.

## 50.2 Recommended normalized ownership

| Concern | Semantic owner | Core boundary |
|---|---|---|
| Document, Page identity/membership/order | Document Core | Canonical graph and integrity |
| Question/Part identity, hierarchy, semantic order, question content-block membership/order, grade meaning | E7 | Validate identity, relationships and accepted-state integrity; do not redefine E7 semantics |
| E2–E5 typed payload meaning/identity | Corresponding domain engine | Admit typed envelope/version and cross-graph references |
| Page coordinates, placement and visual interaction | E1 | Validate document-level geometry/reference invariants |
| Page-bound fragmentation/reflow | Page Flow, coordinated with E1/E2/E7 | Validate fragment-to-owner and page references; never own semantic Question/Part identity |
| AssetId, asset metadata/bytes, normalized owner-to-asset reference records and asset lifecycle | E6 | Validate consistency of document AssetId references; no duplicate Core registry |
| Command/history, durable persistence, PDF/print | Their respective shared-system owners | Consume/coordinate Core-accepted state without becoming another acceptance authority |

### 50.3 Required distinction for question images

- E7 owns the semantic question-content block: question membership, order and placement intent.
- E6 owns the AssetId and normalized asset-reference record used for lookup, reference accounting, retention and deletion safety.
- Core validates consistency between the canonical document content reference and the E6-owned relation.
- Persistence stores the respective owner records; it does not become their semantic authority.

This preserves the existing owner-approved requirement for multiple interleaved images and teacher-controlled placement without assigning asset lifecycle to E7.

## 50.4 Corrected conceptual relationship

A Document contains a Page collection and a document-scoped E7 Question collection. Pages contain page-bound placements/fragments that reference semantic Questions/Parts. Questions own semantic Parts and ordered content blocks. Typed payload meaning remains with E2–E5; media references resolve through E6. Page Flow may regenerate fragments without changing semantic identity.

This is a conceptual ownership map, not a physical schema or API decision.

## 50.5 Explicitly deferred details

ID formats/scopes, physical schema/nesting, Grade Record entity shape, fragment-ID persistence, ordering representation, revision/transaction protocol, and deletion/copy policies remain separate owner-contract decisions. They must not be inferred from this map.

**Disposition:** the previous high-level owner map is directionally sound but was not sufficiently precise to close the gap. The contradiction audit and normalized recommendation are now recorded. **Gap 1 remains OPEN pending owner confirmation of the corrected conceptual relationship and the E7/E6 relation split.** Document Core remains **L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE AS APPROVED SCOPE**.

Documentation only; no application code, schema, tests, CI, APK or runtime behavior was changed or executed.

---

# 51. Owner approval — normalized Document Core entity ownership map — 2026-11-30

**Decision: APPROVED.** The owner approves the normalized conceptual ownership model recorded in Document Core working audit §44.

The approval confirms these boundaries:

1. **Document Core** owns Document identity and the canonical Page collection, Page identity/order, document-wide graph integrity and candidate-state acceptance.
2. **E7** owns document-scoped logical Question identity, Question/Part hierarchy and semantic order, ordered question-content membership, and grading meaning/ownership.
3. **Pages do not own semantic Questions or Parts.** A Page owns its own identity/order and page-bound visual placements/fragments. Those representations refer back to their semantic owners. A Question may span multiple Pages without changing identity.
4. **E1** owns page-space geometry, placement, visual transforms and direct manipulation; **Page Flow** owns pagination/reflow and page-bound fragmentation. Neither may redefine semantic Question/Part identity.
5. **E2–E5** own their respective typed domain payload meaning/identity.
6. **E6** owns AssetId, asset metadata/bytes/lifecycle and normalized owner-to-asset reference records. **E7** owns the semantic question-content block, its membership/order and its question-level role/placement intent. Document Core validates consistency and does not maintain a duplicate asset registry.
7. **Command & History, Persistence, and PDF & Print** retain their respective shared-system responsibilities and consume/coordinate Core-accepted state; none becomes a competing canonical acceptance authority.

This approval is a **conceptual ownership-map decision only**. It does not approve physical schema/nesting, ID formats or uniqueness scopes, a standalone Grade Record entity, visual-fragment ID persistence, transaction/revision protocol, deletion/retention policy, or copy/import semantics. Those remain deferred to the appropriate later owner-contract work.

**Gap 1 disposition: CLOSED at the conceptual ownership-map level.** The earlier §50 “pending owner confirmation” status is superseded by this explicit owner approval. Do not interpret this closure as Document Core completion or implementation acceptance.

**Overall Document Core status remains:** L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

**Next audit target:** Gap 2 — requirement authority and approval provenance. Do not reopen Gap 1 unless new contradictory evidence appears.

Documentation only; no application code, schema, tests, CI, APK or runtime behavior was changed or executed.

---

# 52. Focused audit — requirement authority and approval provenance — 2026-11-30

**Purpose:** Reopen the second roadmap gap beyond status classification. Reconcile the actual controlling requirements source, later owner approvals, and the authority of the audit register. No requirement status is changed by this entry.

## 52.1 Controlling baseline and source divergence

The ten REQ-DATA / REQ-LEGACY statuses are grounded in the official `REQUIREMENTS_SPEC_v1.2.md`:

- Read-only historical source repository: `Xhdkxnnd/exam-editor-pro`.
- Exact commit: `c19c812240860829660ee26c32b1469bb970260c`.
- Exact blob SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Sections: §2, §4, §11, §§17–20.
- Immutable source link: https://github.com/Xhdkxnnd/exam-editor-pro/blob/c19c812240860829660ee26c32b1469bb970260c/REQUIREMENTS_SPEC_v1.2.md

The current build repository contains only `docs/requirements/REQUIREMENTS_SPEC.md` v1.1 (blob SHA `20bf11a6977187366d823523805e35c9335df4b4`); it has no v1.2 copy. The v1.1 copy is an earlier snapshot and must not be cited as the latest controlling source for the ten-ID status matrix. The stale v1.1 citation in Document Core §31.1 has been corrected to the exact v1.2 source pointer.

## 52.2 Controlling per-ID states

| IDs | v1.2 state | Correct interpretation |
|---|---|---|
| REQ-DATA-001…004 | PROPOSED | Not mandatory approved scope; no implicit promotion from inclusion in the final document |
| REQ-DATA-005 | APPROVED + VERIFY | Approved preservation obligation; compatibility proof remains open |
| REQ-DATA-006 | APPROVED — PLANNED | Approved grade-persistence requirement; implementation is planned, not complete |
| REQ-LEGACY-001/002/004 | APPROVED | Whole-product obligations; Core contributes but cannot close them alone |
| REQ-LEGACY-003 | PROPOSED | Gradual migration mechanism is not a mandatory gate |

The source explicitly distinguishes document-level final approval from per-requirement labels. The official v1.2 document defines PROPOSED as requiring owner approval and PLANNED as an approved requirement scheduled for later implementation.

## 52.3 Later approvals and scope limits

- E6 §9.11.9: owner-approved E6 capability allocation and safeguards; no promotion of DATA-001…004 as a whole.
- E7 §13: owner-approved product requirements for question composition, multi-image content, optional integer-only marks/totals and numbering; this is scoped E7 approval, not approval of a universal Core schema or promotion of all DATA requirements.
- Core ownership map §51: approved conceptual ownership only; no promotion of proposed requirement IDs or implementation contracts.
- E5 §8.0 precedence rule: applies only to E5 material and is not an already-approved project-wide rule.

Prior-conversation review found no explicit user approval after v1.2 promoting DATA-001…004 or LEGACY-003. “دربك أخضر” is authorization to continue the audit, not approval of a requirement ID.

## 52.4 Defects found

1. A project-wide requirement authority/precedence hierarchy is not yet recorded; only an E5-specific precedence rule exists.
2. The comprehensive register is the controlling audit record, not an independent source of product approval. A register entry can supersede a status only when it records an explicit owner decision with scope/date/provenance.
3. The earlier Document Core §3.2 wording was too broad and has been corrected to require explicit provenance for any superseding register entry.
4. The current repository's v1.1 requirements copy and the external v1.2 source were not consistently distinguished.
5. Requirement-status transitions lack a normalized provenance record containing prior/new status, approved wording, scope, approver, date, source and supersession pointer.

## 52.5 Recommended authority hierarchy — pending owner approval

1. Latest explicit owner decision with recorded scope; it supersedes earlier authority only within that exact scope.
2. Latest owner-approved official Requirements Specification, including each requirement's individual status.
3. Owner-approved engine-specific specifications/contracts within their domain; no automatic promotion of broader requirements.
4. Comprehensive register as audit/traceability authority, not a source of approval by classification alone.
5. Working documents, proposals, tickets, code and tests as analysis/planning/evidence only; their existence does not create approval.

Future status changes should record requirement ID, previous/new status, exact approved wording, scope/exclusions, explicit owner approver, decision date, source reference, affected engines/levels and superseded item.

**Disposition: Gap 2 remains OPEN pending owner approval** of the project-wide authority hierarchy and the v1.2 source-control treatment (immutable external pointer or read-only snapshot in the new repository). The ten requirement statuses remain unchanged. Document Core remains L1 **NOT MET**, L2 **NOT MET**, L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

Documentation only; no code, schema, tests, CI, APK, runtime behavior or historical repository content was changed.

---

# 53. Owner approval — project-wide requirement authority and v1.2 source control — 2026-11-30

**Owner decision: APPROVED.** The owner approved the project-wide authority hierarchy in §52.5 and selected the immutable external-pointer treatment for the official v1.2 requirements source.

## 53.1 Binding authority hierarchy

1. Latest explicit owner decision with recorded scope; supersedes earlier authority only within that exact scope.
2. Latest owner-approved official Requirements Specification, with each requirement's own status preserved. Document-level approval does not promote a row marked PROPOSED.
3. Owner-approved engine-specific specifications/contracts within their own domains; no automatic promotion of broader REQ-DATA / REQ-LEGACY identifiers.
4. Seven-engine register as controlling audit/traceability record, not independent product-approval authority. A status can be superseded only by an explicit owner decision with scope, date and provenance.
5. Working documents, technical crosswalks, proposals, tickets, code and tests remain analysis/planning/evidence sources; their existence, implementation or repetition does not create product approval.

## 53.2 Binding v1.2 source treatment

Keep `REQUIREMENTS_SPEC_v1.2.md` as an immutable external reference in the read-only historical repository:

- Repository: `Xhdkxnnd/exam-editor-pro`.
- Commit: `c19c812240860829660ee26c32b1469bb970260c`.
- Blob SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.

Do not modify the historical repository and do not duplicate v1.2 into the active build repository as part of this decision. The active repository's v1.1 copy remains an earlier snapshot.

## 53.3 Requirement-state preservation

No requirement status is changed by this governance approval. Preserve:

- DATA-001…004: **PROPOSED**.
- DATA-005: **APPROVED + VERIFY**.
- DATA-006: **APPROVED — PLANNED**.
- LEGACY-001/002/004: **APPROVED**.
- LEGACY-003: **PROPOSED**.

The approval does not freeze physical schemas/contracts, authorize implementation, claim verification, or close implementation/evidence gates.

**Gap 2 disposition: CLOSED at the project-wide authority/governance and source-control level.** Approved requirements still retain their separate verification, implementation and whole-product proof obligations. Document Core remains L1 **NOT MET**, L2 **NOT MET**, L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

Documentation-only; no code, schema, tests, CI, APK, runtime behavior or historical repository content was changed.


## 16. Cross-cutting evidence provenance audit — 2026-11-30

**Disposition: OPEN — evidence states must remain separate.** This section records an evidence reconciliation, not an implementation or test-execution authorization.

### 16.1 Required evidence classes

Every capability and acceptance claim must be classified independently:

1. **Source inspected:** the relevant production source was directly read at a named branch/commit and the observed implementation path is described. This proves only what the inspected source contains; it does not prove runtime behavior.
2. **Test specified:** an acceptance/test case exists in an approved specification or audit register. This does not prove a test file exists.
3. **Test authored:** an executable test source and its fixtures exist in the repository. This does not prove the test ran or passed.
4. **Test executed:** a named command/run actually executed the test, with result, exit status and run/commit reference. A skipped test is not executed.
5. **CI verified:** the relevant CI job and step completed successfully for the exact identified commit. A successful earlier commit cannot be inherited by a later commit.
6. **Acceptance verified:** the actual user-facing outcome was checked on the required surface (Android device, PDF, printer, etc.) against explicit criteria, with reproducible evidence. Unit tests, source inspection and a successful build do not substitute for this.

Use **not inspected**, **not authored**, **not executed**, **skipped**, **failed**, **passed**, or **not applicable with rationale** as explicit states. Do not collapse them into a generic “tested” or “verified” label.

### 16.2 Document Core — evidence snapshot

The dedicated Document Core audit at `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` records a static source-to-requirement trace and explicitly states that no tests or CI were executed as part of that audit pass. Its source findings identify the generic `ExamDocument/ExamPage/ExamElement` model, direct editor/create/import/restore writes to SQLite, and the absence of an identified production Document Core validator/acceptance service in the inspected inventory.

The same audit identifies these repository test sources: `test/models/exam_document_test.dart`, `test/exam_document_test.dart`, `test/legacy_document_fixtures_test.dart`, `test/engine_poc/question_model_poc_test.dart`, `test/engine_poc/assets_registry_poc_test.dart`, and `test/exam_database_test.dart`. Their recorded scopes are serialization/round-trip, synthetic legacy fixtures, SQLite persistence, and research PoCs. They are not tests of a production Core acceptance boundary. The audit classifies them as authored and not executed in that audit; synthetic legacy fixtures are explicitly not authentic production database exports.

### 16.3 Current-commit CI evidence

At the audit snapshot, branch `phase-2-engine-map` points to commit `0d9a7bdc99dc94866a69ca5610169ee7c0582e91` (2026-11-30 11:32:28 UTC). Its latest Flutter CI run is [46410272314](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46410272314).

Observed job-step results:
- Checkout, Flutter setup, Android scaffold/configuration and dependency resolution: **passed**.
- Analyze: **failed**.
- Test: **skipped**.
- Build APK: **skipped**.
- Upload APK: **skipped**.

Therefore this current-commit run provides evidence that CI started and failed at analysis; it provides **no test-pass evidence, no APK-build evidence and no artifact-upload evidence** for this commit. Do not describe this run as a passing CI run. The failure's diagnostic output has not yet been reconciled in this audit; no cause is inferred.

### 16.4 Acceptance evidence boundary

The register contains extensive acceptance-test specifications, including owner-approved specifications for some subsystems. Specification approval is not implementation approval and is not test execution. The current evidence snapshot does not establish Android-device interaction, gallery/camera behavior, backup/restore recovery, semantic/visual PDF parity, physical print fidelity, or per-engine L1/L2 acceptance completion.

### 16.5 Required reconciliation before closing this gap

For each E1–E7 engine and each shared system, reconcile the accepted capability/criterion against:

- exact production source path(s) and branch/commit inspected;
- executable test file(s) and fixture(s), or explicit “not authored”;
- exact CI run/commit and per-step result, or explicit “not executed/skipped”;
- manual/device/PDF/print acceptance surface, evidence reference and outcome, or explicit “not performed”;
- uncovered criteria, exceptions and owner decision.

A single green suite is not sufficient if relevant criteria have no corresponding tests; a test file is not sufficient if it is a PoC disconnected from production paths; and a successful CI run is not sufficient for device/PDF/print acceptance.

**Current conclusion:** the evidence model is now explicit and the Document Core/current-commit CI snapshot is reconciled. The project-wide E1–E7 and shared-system evidence matrix remains **OPEN** until the above per-capability mapping is completed. No code, tests, CI workflow or APK was changed or executed by this audit.


## 17. Scope safeguard and next evidence-audit sequence — 2026-11-30

### 17.1 No transfer of Document Core findings

The depth of the isolated Document Core investigation is specific to Document Core. Its findings, missing-boundary conclusions, lifecycle gaps, and closure status must **not** be projected onto E1–E7 or the other four shared systems. A shared dependency on Document Core does not make another system's implementation absent, defective, or audited.

For every system other than Document Core, use only its own recorded source/test/acceptance evidence. Where no focused investigation has been performed, classify the matter as **not yet audited** or **unknown**, not “missing”, “not implemented”, or “failed”. Where only a preliminary source pass exists, preserve that limited scope and do not upgrade it into a full functional/evidence audit.

The current register's preliminary E1–E6 source notes, E7 source addendum, and §14 shared-system source review are distinct evidence snapshots. They are not equivalent to the isolated Document Core investigation and do not establish full acceptance closure.

### 17.2 E1 — first bounded test-evidence inventory

This is an inventory of authored test-source presence only; no test was executed during this pass.

The repository contains these E1-related PoC test files under `test/engine_poc/`:

- `canvas_gesture_poc_test.dart`
- `canvas_resize_handle_poc_test.dart`
- `canvas_selection_resize_poc_test.dart`
- `canvas_snap_move_poc_test.dart`
- `canvas_transform_poc_test.dart`
- `canvas_viewport_poc_test.dart`

**Classification:** test source authored (PoC). These filenames and their presence do not establish that the tests cover the approved E1 acceptance suite, are connected to the production `ExamEditorPage`, or have passed. The prior E1 source audit explicitly separates these prototypes from the production page interaction path.

**Execution status:** not executed in this evidence pass. The latest completed CI run previously inspected for commit `0d9a7bdc99dc94866a69ca5610169ee7c0582e91` failed at Analyze; its Test step was skipped. That run cannot be used as E1 test-pass evidence. No physical-device, pointer/gesture, PDF parity, or manual acceptance result is established here.

**E1 disposition remains OPEN.** This inventory does not reclassify production E1 capabilities, close E1 acceptance criteria, or infer anything about E2–E7 or shared systems.

### 17.3 Sequence for the remaining evidence work

Proceed one system at a time, beginning with E1's criterion-to-test mapping, then E2–E7, and only afterward the shared systems not yet individually investigated. For each, record separately: source inspected; test specified; test authored; test actually executed and result; CI result on the exact commit; and manual/device/PDF/print acceptance. Preserve “not yet audited” wherever the evidence has not been collected.

**Boundary:** this is roadmap and evidence classification only. No production code, test source, test execution, CI command, build, or acceptance exercise is authorized by this entry.


## 18. Owner-approved architectural classification — engines vs shared systems — 2026-11-30

**Owner decision: APPROVED.** The Phase 2 architecture map is explicitly divided into two distinct architectural groups. This is a binding classification rule for all subsequent audits and documentation.

### 18.1 Seven functional engines

The seven engines are:

1. **E1 — Page & Canvas Engine**
2. **E2 — Text Engine**
3. **E3 — Mathematics & Matrix Engine**
4. **E4 — Geometry Engine**
5. **E5 — Chemistry Engine**
6. **E6 — Assets Engine**
7. **E7 — Exam & Question Engine**

These are the seven functional/content-and-interaction engines. Their count remains exactly seven.

### 18.2 Five shared systems

The shared systems are:

1. **Document Core**
2. **Command & History**
3. **Persistence**
4. **Page Flow**
5. **PDF & Print**

These are cross-engine systems and responsibilities. They are not engines, are not numbered E8–E12, and must not be added to the seven-engine count.

### 18.3 Binding separation and audit rules

- The seven engines and five shared systems must be represented as two separate architectural groups in registers, summaries, maps, dependency views and audit reports.
- Do not refer to the five shared systems as engines or combine all twelve components into a single engine list.
- Record each engine's responsibilities, requirements, source evidence, tests, acceptance criteria and audit disposition within its own scope.
- Record each shared system's responsibilities, requirements, source evidence, tests, acceptance criteria and audit disposition independently of the engines.
- Dependencies and integration points may be mapped between the two groups, but a dependency does not merge ownership or audit scope.
- Findings from one engine or shared system must not be generalized to another without direct evidence.
- The detailed Document Core investigation remains specific to Document Core; it does not establish the audit status or implementation state of the other four shared systems or any of E1–E7.
- Existing audit statuses are not changed by this classification decision. In particular, this decision does not declare any unaudited component complete, incomplete, implemented, missing, tested or accepted.

### 18.4 Scope and authority

This is an owner-approved architectural classification and documentation rule. It does not authorize production-code changes, schema changes, implementation, test authoring or execution, CI/build execution, or runtime/device/PDF/print acceptance work.

**Disposition: CLOSED — classification boundary approved.** Individual engine and shared-system audits retain their own existing OPEN/CLOSED states and evidence requirements.


## 19. Per-engine four-axis evidence audit — method and E1 result — 2026-11-30

**Method approved for this audit sequence:** apply the same four evidence questions independently to each of E1–E7, without rewriting the engine specification or expanding its design:
1. What does the production code actually establish?
2. Which authored tests cover the behavior, and are they production tests or isolated PoCs?
3. Which tests were actually executed, on what exact commit/run, and with what result?
4. Which user-facing behavior has documented acceptance evidence, and on what platform/surface?

For each engine, distinguish **not evidenced in inspected scope**, **not located in inspected test inventory**, **not executed**, **skipped**, **failed**, and **accepted on a named platform**. Lack of evidence is not proof of implementation failure. Do not promote a PoC result into production acceptance.

### 19.1 E1 — Page & Canvas Engine

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, current commit `1f3f9fef01ee584d83bf674e76b7b333192dd6b4`. Production files inspected include `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`) and `lib/models/exam_document.dart` (blob `3c66573780d71ad7ac9b8b61fceddb81a7534cd1`). The complete `test/` file inventory at this commit contains 20 Dart test files.

#### A. What the production code establishes

- `ExamPage` represents page dimensions (default 595 × 842), imported-PDF state and a list of elements. `ExamElement` stores an ID, type, x/y, width/height and content/style fields.
- `ExamEditorPage` renders a page surface with a `Stack`, a `RepaintBoundary`, page template/background layers and positioned page elements.
- The visible page is scaled from available width and placed in a vertical `SingleChildScrollView`; this is not evidence of a dedicated pan/zoom camera or focal-zoom controller.
- Page tabs and page-index selection are present. Page addition and deletion are present, with a production limit of three pages and a one-page minimum.
- In the inspected generic element-rendering path, each element is wrapped in a `GestureDetector` with a child but without tap, drag or resize callbacks. No generic production selection/move/resize path is established by that wrapper.
- The inspected path uses local `setState` updates and calls `_save()`/SQLite. This records current behavior only; it is not evidence of a unified E1 command/commit/cancel integration.
- The code contains a page capture/export path through `RepaintBoundary`; this establishes a raster capture mechanism, not user acceptance of PDF fidelity or print output.

**Source conclusion:** basic page composition, element placement, page tabs, add/delete and raster capture are present in the inspected production path. Generic canvas camera, hit testing/selection, move/resize, transform handles and gesture arbitration are not evidenced in that inspected path. This conclusion is limited to the inspected production files and does not claim a repository-wide implementation failure.

#### B. Authored tests and actual coverage

**Production-linked widget test located:**
- `test/widget_test.dart`: constructs the production `ExamEditorPage` and checks the A4 artwork, visible editor controls, page-add tooltip and presence of painting widgets. Its other cases test page-template semantics and question side labels. It does not invoke page addition/deletion, page switching, generic element selection, move/resize or viewport gestures. The tooltip assertion proves the control is present, not that its action succeeds.

**Six isolated E1 PoC test files located under `test/engine_poc/`:**

| Test file | Authored behavior covered | Evidence boundary |
|---|---|---|
| `canvas_transform_poc_test.dart` | Page/viewport forward-inverse mapping, transformed bounds and hit-test edges | Isolated math helpers; not production editor integration |
| `canvas_gesture_poc_test.dart` | Tap selection after inverse transform and accumulated drag movement | Standalone `CanvasGesturePrototype`; not production UI |
| `canvas_viewport_poc_test.dart` | Viewport mapping, zoom clamping, one-pointer pan and two-pointer pinch | Standalone viewport prototype |
| `canvas_selection_resize_poc_test.dart` | Reverse-Z hit test, grid helper, resize bounds/minimums and a multi-select fixture | Isolated fixture/helpers; not production selection |
| `canvas_resize_handle_poc_test.dart` | Resize-handle dragging and page-edge constraints | Standalone resize prototype |
| `canvas_snap_move_poc_test.dart` | Grid snapping, fractional movement, page-bound clamping and negative values | Isolated movement helper |

The PoC sources explicitly identify themselves as prototypes or isolated helpers. Their presence proves that these concepts have authored test scaffolding; it does not prove they are wired into `ExamEditorPage`.

**Not located in the inspected 20-file test inventory:** dedicated production tests for E1 page add/delete behavior, page switching/state isolation, generic element hit testing and selection, production move/resize, commit/cancel, gesture arbitration with peer editors, camera behavior in the production page, accessibility alternatives, or manual PDF/print fidelity. This is an inventory finding, not a claim that no such evidence can exist outside the inspected inventory.

The existing `test/exam_pdf_export_integration_test.dart` concerns PDF export and portable project data. It is not counted as a production E1 interaction test.

#### C. Tests actually executed and results

Two different evidence snapshots must be kept distinct:

1. **Historical passing CI evidence:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`. The CI `Analyze` and `Test` steps passed; the log reports **89 tests passed**. The log contains passing results for all six E1 PoC files: 22 E1 PoC assertions/test cases are reported as passed (transform 4, snap-move 4, selection/resize 6, resize-handle 2, gesture 2, viewport 4). The production editor source blob and all six PoC test blobs were compared with the current branch head and are identical. This is valid historical execution evidence for those exact source/test files, but it remains PoC evidence and is not production interaction acceptance.
2. **Current-head CI evidence:** run [46412819779](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46412819779), commit `1f3f9fef01ee584d83bf674e76b7b333192dd6b4`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. Therefore no test was executed by this run. The failure cause is not inferred here.

No test command, CI run, build or runtime exercise was initiated manually as part of this audit.

#### D. User-facing acceptance and platform

- The inspected repository evidence establishes widget-test execution in CI, not manual acceptance by a user.
- No documented E1 acceptance result was located for a physical Android device, a specific Android version/device class, a production touch/gesture session, exported PDF visual parity, or physical printer output.
- Accordingly, user-facing E1 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

#### E1 disposition

E1's four evidence questions are now reconciled to the extent supported by the inspected source, full test-file inventory, historical/current CI records and acceptance documentation. The engine audit remains **OPEN**: the production page path has basic page composition/navigation, six PoC test files have historical passing execution evidence, but those PoCs do not prove generic production canvas interaction, and device/PDF/print user acceptance remains unestablished.

**Boundary:** this entry records evidence only. It does not rewrite E1 requirements, approve implementation, change production code, author tests, run tests/CI/builds, or perform device/PDF/print acceptance. The same four-axis method is to be applied independently to E2–E7; no E1 conclusion is transferable to another engine or to any shared system.


## 20. E2 — Text Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `89fd8bd8594ad90c7b2d90f6883b4c7160a548a3`. Production files inspected: `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`), `lib/features/editor/question_layout.dart` (blob `7d6f41fdc2eb3576cd9f5d779e0270456dded05b`) and `lib/models/exam_document.dart` (blob `3c66573780d71ad7ac9b8b61fceddb81a7534cd1`). No source was changed.

### A. What the production code establishes

- The current question body is stored as a single `String` in `ExamElement.content`; the model serializes that string with the element. It also persists whole-element font size, bold, italic and text alignment.
- The production question editor uses Flutter's native `TextField` with a `TextEditingController`, RTL direction and selectable right/center/left alignment. Font size, bold and italic controls operate on the whole question.
- The question renderer also explicitly uses RTL direction. The measurement helper `QuestionLayout.measureHeight` uses `TextPainter` with constrained width and RTL direction.
- The production input supports insertion of selected symbols/templates at the current text selection. This establishes the insertion code path, not end-to-end acceptance of caret behavior across Android keyboards.
- Direction is not persisted as a per-question or per-paragraph text property in the inspected model. The application locale changes the outer editor direction, while the inspected question editor/render/measurement path is explicitly RTL.
- The inspected source has a line-height difference: the editing field uses 1.55, while the question measurement helper uses 1.45. This is a source-level mismatch; no visual failure or clipping is inferred without runtime evidence.
- The inspected model does not establish structured text blocks/runs or persisted inline formatting ranges. Whole-question styles are present.
- The current PDF path captures the rendered page as a raster image. This does not establish semantic/searchable PDF text, font embedding or an independent PDF text-shaping path.

**Source conclusion:** basic plain-text question editing, RTL rendering/measurement, whole-question style controls, native selection-based insertion, constrained text measurement and serialization of the current simple text fields are present. Rich structured text, inline formatting, persisted direction metadata, and device-level IME/caret behavior are not established by the inspected source/evidence.

### B. Authored tests and actual coverage

**Production-linked tests located:**

| Test file | Actual authored coverage | Boundary |
|---|---|---|
| `test/question_layout_test.dart` | Three tests for explicit newlines, natural wrapping, and measurement with bold/italic styles | Tests the production measurement helper; does not test editor typing or platform text input |
| `test/widget_test.dart` | Four widget tests, including production editor rendering and visible question text/side labels | Does not type into the question editor or verify caret, selection, IME, clipboard or inline formatting |

**PoC test located:**
- `test/engine_poc/text_rtl_poc_test.dart`: three tests for RTL paragraph measurement, styled `TextSpan` runs, and a standalone RTL `TextField` accepting mixed Arabic/Latin text with the caret at the end. The file is an isolated PoC, not a test of the production `_QuestionEditorPage`.

**Related model/persistence tests:** `test/exam_document_test.dart`, `test/models/exam_document_test.dart` and `test/legacy_document_fixtures_test.dart` contain round-trip assertions for editable text strings, question fragments and legacy extracted text. They support the limited claim that current string content is serialized/restored; they are not text-editor interaction tests and are not counted as E2 UI coverage.

**Not located in the inspected test inventory:** production tests for mixed RTL/LTR caret navigation, selection extension, Android IME composition, paste/clipboard behavior, undo/redo, inline style ranges, paragraph direction persistence, font fallback/resolution, kashida acceptance, or semantic PDF text parity. This is a test-inventory finding, not proof that such behavior fails.

### C. Tests actually executed and results

1. **Historical passing CI:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`. The `Analyze` and `Test` steps passed and the full test log reports **89 tests passed**. The log records 10 direct E2-related passing cases: four in `widget_test.dart`, three in `question_layout_test.dart`, and three in `text_rtl_poc_test.dart`. The production editor, question-layout helper, document model and these three test files were compared with the current branch head; their blob SHAs are identical. The result therefore proves historical execution of these exact source/test files, while the PoC cases remain prototype-only.
2. **Current audited head:** run [46413718050](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46413718050), commit `89fd8bd8594ad90c7b2d90f6883b4c7160a548a3`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. No tests were executed by this current-head run. The failure cause is not inferred.

No tests, CI, builds or runtime/device exercises were initiated manually during this audit.

### D. User-facing acceptance and platform

- The historical results are automated Flutter tests in CI, not manual end-user acceptance.
- No documented E2 acceptance result was located for real Arabic/English editing on a physical Android device, device keyboard/IME behavior, cursor/selection correctness, or PDF text fidelity.
- Accordingly, user-facing E2 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E2 disposition

E2's four evidence questions are reconciled to the inspected production source, test inventory, historical/current CI records and available acceptance evidence. The engine audit remains **OPEN**. The repository has basic production text editing and measurement, relevant production helper/widget tests and a separate RTL PoC; the historical test run passed those test files, but it does not establish full text-engine acceptance on Android or PDF output.

**Boundary:** evidence recording only. No E2 specification was rewritten; no schema, code, test source, dependency or implementation was changed or approved. No tests or builds were run manually. This E2 finding is not transferable to E1, E3–E7 or any shared system.


## 21. E3 — Mathematics & Matrix Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `0db6abbe83b0c2f6c538bd3b79ede2530d1d7941`. Production files inspected: `lib/features/editor/exam_tools_page.dart` (blob `3e56fffaa25c04dedee59df732564ee8d45ac073`), `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`) and `lib/features/editor/math_symbol_picker.dart` (blob `8c497d6ada084b97a12c49231e0fa29396b2f8e0`). No source was changed.

### A. What the production code establishes

- `exam_tools_page.dart` contains a standalone math authoring view with a LaTeX text field, symbol insertion at the current selection, a live `Math.tex` preview, and a result that returns a math kind and TeX source.
- `exam_editor_page.dart` contains a rendering branch for elements whose type is `math`, using `Math.tex` with a fallback text display if rendering reports an error.
- The main `ExamEditorPage` inspected import list does not import `exam_tools_page.dart`; the inspected files do not establish an end-to-end connection from the standalone math authoring view to creation, editing and persistence of a math element in the production document workflow.
- The symbol picker is a separate UI component that returns a selected symbol. Its presence does not establish a complete symbolic expression editor.
- `exam_tools_page.dart` also contains a matrix entry UI with row/column controls and cell fields, plus a matrix preview and a serialized matrix payload. The inspected evidence does not establish a production matrix model/operation engine, matrix arithmetic, or a connected matrix lifecycle in the main editor.
- A generic `Math.tex` rendering branch proves that the editor can render a math-typed element if such an element reaches that path. It does not by itself prove the complete authoring, editing, validation, persistence and PDF lifecycle.

**Source conclusion:** a standalone LaTeX authoring/preview tool, a generic math rendering branch, a symbol picker, and a standalone matrix entry/preview view are present in the inspected source. Full integrated E3 authoring and matrix-operation behavior are not established by those source paths.

### B. Authored tests and actual coverage

**Authored test files located:**

| Test file | Actual authored coverage | Evidence boundary |
|---|---|---|
| `test/math_symbol_picker_test.dart` | Opens the symbol picker and verifies that selecting π returns π | Tests the picker component only; not insertion into a production math expression or saved document |
| `test/engine_poc/math_renderer_poc_test.dart` | Ordinary TeX projection corpus, explicit unsupported-mhchem cases, Arabic text with inline formula, and recoverable malformed-TeX behavior | PoC-level renderer tests; not the production math authoring/document lifecycle |

The current `math_renderer_poc_test.dart` includes separate ordinary-TeX and mhchem corpora. The mhchem-specific unsupported-input assertions belong to chemistry renderer evidence and are not counted as E3 coverage.

**Not located in the inspected test inventory:** dedicated E3 production tests for connecting the standalone math tool to the main editor, creating/editing/persisting math elements, expression parsing/AST or structured source validation, matrix shape validation and operations, matrix save/reopen, symbolic computation, offline behavior, or editor-to-PDF math parity. The absence of such tests in this inventory is not a claim that the corresponding functionality has failed.

### C. Tests actually executed and results

1. **Historical full-suite run:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`, reports 89 tests passed. The unchanged `test/math_symbol_picker_test.dart` was logged as passed. However, the `math_renderer_poc_test.dart` blob at that historical commit was `bbc166c66d44b5f1376141dd88dbb0d7f84a2c96`, which differs from the current file blob `d29b8612fccc14d7c526a4fe72a3bc10aa099770`. Therefore the old renderer-PoC pass log is **not** execution evidence for the current renderer test source. The production files `exam_tools_page.dart`, `exam_editor_page.dart`, and `math_symbol_picker.dart`, and the symbol-picker test file, have identical blobs at the historical and current commits.
2. **Separate chemistry-renderer PoC run:** run [46349389706](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46349389706), commit `7e799e9130d3d8a011b4d407240e8859f797c4fc`, executed a separate isolated chemistry renderer corpus and reported 20 tests passed. Its log identifies `val_latex` / `val_latex_flutter` chemistry-renderer cases; this is not evidence that the current E3 `math_renderer_poc_test.dart` or the main application E3 workflow passed.
3. **Current audited head:** run [46414061492](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46414061492), commit `0db6abbe83b0c2f6c538bd3b79ede2530d1d7941`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. No test was executed by this current-head run. The failure cause is not inferred.

No test command, CI run, build or runtime exercise was initiated manually during this audit.

### D. User-facing acceptance and platform

- The available passing evidence is automated Flutter test execution in CI, including a symbol-picker widget test and a separate chemistry-renderer PoC run. It is not manual user acceptance.
- No documented E3 acceptance result was located for a physical Android device, a complete math authoring/edit/save/reopen workflow, matrix operations, or exported PDF/print fidelity.
- Accordingly, user-facing E3 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E3 disposition

E3's four evidence questions are reconciled to the inspected source, test inventory and CI records. The engine audit remains **OPEN**. The source contains standalone authoring/preview and rendering components, but the inspected evidence does not establish a complete integrated E3 workflow. The symbol-picker test has historical passing evidence; the current math-renderer PoC test version does not have a matching execution record in the inspected CI evidence; and device/PDF acceptance remains unestablished.

**Boundary:** evidence recording only. No E3 specification was rewritten; no code, schema, test source, dependency or implementation was changed or approved. No tests or builds were run manually. E3 findings are not transferable to E1, E2, E4–E7 or any shared system.


## 22. E4 — Geometry Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `0db6abbe83b0c2f6c538bd3b79ede2530d1d7941`. Production files inspected: `lib/features/editor/exam_tools_page.dart` (blob `3e56fffaa25c04dedee59df732564ee8d45ac073`) and `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`). No source was changed.

### A. What the production code establishes

- `exam_tools_page.dart` contains a standalone geometry drawing view with four basic shape modes: line, rectangle, circle and triangle.
- The view includes pointer-drag drawing, selection of an existing shape, basic movement/resize interaction, deletion of the selected shape and clearing the drawing surface.
- The tool serializes a simple payload containing canvas dimensions and a list of shape kinds and rectangular bounds, then returns it as a geometry result.
- `exam_editor_page.dart` contains a geometry rendering branch that reads this payload and paints line/rectangle/circle/triangle primitives through a `CustomPainter`.
- The inspected `ExamEditorPage` does not import `exam_tools_page.dart`. The existence of the separate tool and a geometry renderer does not, by itself, establish a connected production authoring-to-document lifecycle.
- The inspected production code does not establish a semantic geometry model with stable construction identity, constraints, dependency graph/recomputation, geometric validation, measurement/construction operations, or a vector-neutral renderer contract.

**Source conclusion:** basic drawing-tool UI and a corresponding payload renderer are present in separate production source files. Their complete integration into the main editor/document workflow and the broader dynamic 2D geometry behavior are not established by the inspected source. This is a scoped evidence statement, not a claim that all geometry functionality has failed.

### B. Authored tests and actual coverage

**PoC test file located:**
- `test/engine_poc/geometry_primitives_poc_test.dart` contains 17 tests for line/circle/rectangle/triangle hit testing, positive/negative/zero/full-circle arc sweeps, angle hit testing and angle measurement, degenerate cases, tolerance behavior and immutable control-point movement.
- The file defines its own `GeometryPrimitive`, `GeometryLine`, `GeometryCircle`, `GeometryRect`, `GeometryTriangle`, `GeometryAngle`, `GeometryArc` and `GeometryControlPoints` types inside the test source. It does not import or exercise the production geometry tool or production geometry painter.
- Therefore these tests prove authored PoC calculations and edge-case assertions only. They are not production geometry integration tests.

**Not located in the inspected test inventory:** production widget tests for drawing/moving/resizing shapes in `ExamToolsPage`, tests for the returned geometry payload flowing into `ExamEditorPage`, tests for saving/reopening geometry, semantic construction/constraint/dependency tests, measurement/construction tests, validation diagnostics, dynamic recomputation, or PDF vector parity. This is an inventory result, not proof of a failed implementation.

### C. Tests actually executed and results

1. **Historical passing CI:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`. The full CI `Analyze` and `Test` steps passed and the run reports **89 tests passed**. Its log records all **17** tests from `geometry_primitives_poc_test.dart` as passed. The geometry PoC test blob and both inspected production source blobs are identical at that historical commit and the current branch head. This is valid historical execution evidence for those exact PoC/source files, but it remains a test of types defined inside the PoC test file, not of the production drawing tool or its integration.
2. **Current audited head:** run [46414061492](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46414061492), commit `0db6abbe83b0c2f6c538bd3b79ede2530d1d7941`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. No tests were executed by this current-head run. The failure cause is not inferred.

No test command, CI run, build or runtime exercise was initiated manually during this audit.

### D. User-facing acceptance and platform

- The available passing evidence is automated execution of the isolated Geometry PoC tests in CI. It is not manual acceptance of the production drawing tool.
- No documented E4 acceptance result was located for a physical Android device, touch drawing/move/resize in the actual editor workflow, saved/reopened geometry, or PDF/print output.
- Accordingly, user-facing E4 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E4 disposition

E4's four evidence questions are reconciled to the inspected production source, PoC test source, historical/current CI records and available acceptance evidence. The engine audit remains **OPEN**. Basic geometry drawing and rendering source exists; the 17 PoC tests passed historically but exercise types defined within the test file, not production integration. User-facing Android and PDF/print acceptance remains unestablished.

**Boundary:** evidence recording only. No E4 specification was rewritten; no code, schema, test source, dependency or implementation was changed or approved. No tests or builds were run manually. E4 findings are not transferable to E1–E3, E5–E7 or any shared system.


## 23. E5 — Chemistry Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `6407a0b5b63a6bb00077f39b8413ebf00e573b89`. Production files inspected: `lib/features/editor/exam_tools_page.dart` (blob `3e56fffaa25c04dedee59df732564ee8d45ac073`) and `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`). Isolated PoC files inspected under `poc/e5_renderer/`. No source was changed.

### A. What the production code establishes

- The standalone chemistry authoring view has separate reactant and product entries, formula and coefficient fields, selectable reaction arrows, a preview and a serialized result containing reactants, products and arrow choice.
- Its preview converts digits in the displayed formula string to Unicode subscript digits and a trailing plus/minus sign to superscript characters. This is a simple display transformation, not evidence of a chemistry parser, balancing engine or semantic validation.
- The main editor's `chemistry` rendering branch reads the JSON payload and composes a left-to-right text string from coefficients, formula strings and the arrow. The inspected branch does not apply the preview's subscript/superscript transformation.
- The inspected `ExamEditorPage` does not import `exam_tools_page.dart`. The existence of the standalone authoring view and a chemistry render branch does not establish a complete connected path for authoring, insertion, editing, persistence, restore and PDF output.
- The isolated renderer PoC is deliberately separate from the production application and evaluates formula/equation rendering only. Its README explicitly excludes canonical C1–C4 models, parsing/editing contracts, validation, document state, persistence and PDF/print.

**Source conclusion:** basic reaction composition and a simple production text-rendering branch are present in source. The isolated renderer experiment supplies separate candidate-rendering evidence. A complete integrated chemistry lifecycle and semantic validation are not established by the inspected production path.

### B. Authored tests and actual coverage

**Isolated E5 renderer PoC:**
- `poc/e5_renderer/test/renderer_poc_test.dart` contains 20 tests: nine mhchem expressions are parsed/laid out and rendered by the candidate, plus Arabic text with inline chemistry and malformed-input diagnostics.
- `poc/e5_renderer/README.md` states that this is an isolated technology evaluation, not a replacement for the product's typed models, editing/validation contracts, document state or PDF/print system.
- The PoC compares the incumbent `flutter_math_fork` behavior with the isolated `val_latex_flutter` candidate. It does not import or test the production chemistry authoring page or main editor chemistry renderer.

**Production-app test inventory:**
- `test/engine_poc/math_renderer_poc_test.dart` contains a current baseline corpus for ordinary TeX projections and explicit unsupported direct-mhchem behavior in `flutter_math_fork`. Its five mhchem cases are useful negative renderer evidence, not a test of the production chemistry authoring workflow.
- No dedicated production widget test was located for reactant/product entry, coefficient editing, reaction-arrow selection, chemical validation/balancing, insertion into the main editor, save/reopen, or PDF/print chemistry fidelity.

### C. Tests actually executed and results

1. **Isolated E5 PoC CI:** run [46349389706](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46349389706), commit `7e799e9130d3d8a011b4d407240e8859f797c4fc`. Its `Run chemistry renderer corpus` step executed `flutter test` in `poc/e5_renderer`; the log reports **20 tests passed**. The same run completed the isolated PoC's Android release APK build successfully. The PoC app source, pubspec, README and test-file blobs were compared with the current branch and are identical. This proves the isolated candidate PoC tests and build ran on that commit; it does not prove the candidate was adopted or accepted in the production application.
2. **Historical main-app suite:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`, reports 89 tests passed. The current `test/engine_poc/math_renderer_poc_test.dart` has a different blob from that historical commit, so the old renderer-test results are not attributed to the current version.
3. **Current audited head:** run [46414759457](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46414759457), commit `6407a0b5b63a6bb00077f39b8413ebf00e573b89`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. No main-app tests were executed by this current-head run. The failure cause is not inferred.

No test command, CI run, build or runtime exercise was initiated manually during this audit.

### D. User-facing acceptance and platform

- The 20 passing tests and APK build belong to an isolated CI-hosted PoC. They are not proof that the APK was installed or exercised on a physical Android device.
- No documented E5 user-acceptance result was located for chemistry authoring in the main editor, semantic validation, save/reopen, offline operation on device, or PDF/print fidelity.
- Accordingly, user-facing E5 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E5 disposition

E5's four evidence questions are reconciled to the inspected production source, isolated PoC source/tests, CI run records and available acceptance evidence. The engine's functional/specification audit remains as previously recorded; this evidence pass does not change that status. The isolated renderer PoC has 20 historically passing tests and a successful CI APK build, while the production chemistry path remains only partially evidenced and has no documented user/device/PDF acceptance.

**Boundary:** evidence recording only. No E5 specification was rewritten; no production code, schema, test source, dependency or implementation was changed or approved. No tests or builds were run manually. E5 findings are not transferable to E1–E4, E6–E7 or any shared system.


## 24. E6 — Assets Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `4b8ead3b8a844e886bbb16f55a847279caa29952`. Production files inspected: `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`), `lib/data/exam_pdf_export_service.dart` (blob `2070f34d6647238741094df9eb55190e0f90d0bc`) and `lib/data/exam_database.dart` (blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`). No source was changed.

### A. What the production code establishes

- The inspected document model stores image and imported-PDF background references as file paths in element content; the editor renders image elements with `Image.file(File(path))`.
- The gallery picker usage identified in `ExamEditorPage` is for selecting/replacing the school logo. It copies the selected file into an application-owned Branding directory and stores the resulting path in sheet settings.
- The inspected `FilePicker` path imports PDF files: it copies the source PDF into an application-owned ImportedPdf/Originals directory, renders pages to PNG files under PageImages, and creates page background elements referring to those paths.
- The PDF export service scans image and PDF-background element paths and the logo path, reads available files, base64-encodes their bytes into an `assets` map keyed by the original path, and embeds the project JSON as a PDF attachment.
- The PDF import/restore path reads that project attachment, extracts embedded asset bytes into a RestoredAssets directory, and rewrites element/logo paths to the restored files.
- The inspected SQLite database stores exam records; the inspected production asset references remain path-based. The separate ID-based registry PoC is not used by these production files.
- No generic gallery/camera image insertion path for arbitrary question content was identified in the inspected `ExamEditorPage`; the gallery picker occurrence inspected is for the school logo.

**Source conclusion:** production code establishes path-based image/PDF asset references, logo selection, imported-PDF page rasterization, PDF project-attachment packaging and path-rewriting restore. It does not establish a canonical ID-based asset registry/lifecycle in the inspected production path.

### B. Authored tests and actual coverage

**PoC test:**
- `test/engine_poc/assets_registry_poc_test.dart` defines its own research-only `PoCAssetRecord` and `PoCAssetRegistry` inside the test file.
- Its three tests cover asset ID/byte export-import round-trip, duplicate-ID rejection and unknown-reference resolution. The test source explicitly states that this is not the production asset schema.

**Production-linked integration test:**
- `test/exam_pdf_export_integration_test.dart` creates a temporary PNG, references it as an image element and school logo, exports a multi-page PDF through `ExamPdfExportService`, reopens the PDF and verifies the embedded editable-project JSON contains the asset bytes.
- This is meaningful automated evidence for the export attachment path. It does not test OS gallery/camera selection, the production image-picker UI, missing-file recovery, asset replacement/deletion/retention, or visible image fidelity on a physical PDF/printer surface.

**Related storage test:**
- `test/exam_database_test.dart` verifies SQLite save/reopen/update/delete of exam records and element content. It does not verify that referenced asset files remain present or that asset bytes are transactionally coordinated with the document record.

### C. Tests actually executed and results

1. **Historical passing CI:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`. The full CI `Analyze` and `Test` steps passed and the log reports **89 tests passed**. The log records all three `assets_registry_poc_test.dart` tests, the `exam_pdf_export_integration_test.dart` case and the `exam_database_test.dart` case as passed. The production editor, export service and these three test files were compared with the current branch head; their blob SHAs are identical. The PoC results remain tests of test-local registry classes, while the PDF export test exercises the production export service.
2. **Current audited head:** run [46415093908](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46415093908), commit `4b8ead3b8a844e886bbb16f55a847279caa29952`, was still in progress at the time of this evidence snapshot. No Test-step result was available at that snapshot; do not infer a pass or failure from an unfinished run.

No test command, CI run, build or runtime exercise was initiated manually during this audit.

### D. User-facing acceptance and platform

- The historical passing evidence is automated Flutter/SQLite/PDF-file testing in CI. It does not prove that gallery selection, permissions, imported files or restore were accepted on a physical Android device.
- No documented E6 acceptance result was located for gallery/camera insertion of question images, missing or moved file recovery, asset replacement/deletion/retention, backup/restore on device, or visual PDF/print fidelity.
- Accordingly, user-facing E6 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E6 disposition

E6's four evidence questions are reconciled to the inspected production source, test inventory, historical/current CI records and available acceptance evidence. The previously recorded functional/specification audit status remains unchanged. Production path-based asset packaging/restoration has a passing automated PDF integration test; the ID-based registry exists only as a separate PoC test model, and physical-device/PDF/print user acceptance remains unestablished.

**Boundary:** evidence recording only. No E6 specification was rewritten; no code, schema, test source, dependency or implementation was changed or approved. No tests or builds were run manually. E6 findings are not transferable to E1–E5, E7 or any shared system.


## 25. E7 — Exam & Question Engine: four-axis evidence audit — 2026-11-30

**Audit scope:** read-only inspection at branch `phase-2-engine-map`, commit `93066bcf544f6ca93e8e01ef3e0910912c10fea1`. Production files inspected: `lib/features/editor/exam_editor_page.dart` (blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`), `lib/features/editor/exam_management_pages.dart` (blob `095fdc0d866dede7a8504f99395851847ead6b85`), `lib/features/editor/question_template_picker.dart` (blob `891b4b20fbca5de8e74844335e2255e0bed7a8d2`), `lib/features/editor/question_layout.dart` (blob `7d6f41fdc2eb3576cd9f5d779e0270456dded05b`) and `lib/models/exam_document.dart` (blob `3c66573780d71ad7ac9b8b61fceddb81a7534cd1`). No source was changed.

### A. What the production code establishes

- The current production question representation is a generic `ExamElement` with `type: question`, one string `content`, geometry and whole-question style fields. It also carries optional `questionGroupId`, `segmentIndex` and `segmentCount` fields.
- The editor provides a question-management page to list, add, edit and delete logical questions. The question editor supports plain-text entry, whole-question font size/bold/italic/alignment, two string side labels, legacy template insertion and math-symbol insertion.
- The production model stores side labels as strings. The inspected question model does not contain typed question parts/options or structured mark fields.
- `_logicalQuestions` groups question fragments by `questionGroupId` (or element ID) and joins their content. The model can represent multiple fragments.
- However, the current `_buildQuestionSegments` implementation returns exactly one segment with `segmentIndex = 0` and `segmentCount = 1`. If one question is taller than the available single-page question area, it rejects the edit with a message asking the user to shorten the question or reduce font size. Reflow moves whole questions between pages; the inspected path does not split one long question across pages.
- The inspected question editor uses one text controller/string. No ordered mixed-content model for text blocks and multiple images inside one logical question was identified. The image-picker usage in the inspected editor page is for the school logo, not for inserting question images.
- The production page can render generic image elements separately, but that does not establish image membership/order/placement as part of a question's own content sequence.

**Source conclusion:** basic plain-text question management/editing, whole-question styling, legacy template insertion, side-label strings, logical grouping metadata and whole-question page reflow are present. A typed question model, structured parts/options/marks, mixed text-image composition, multi-image insertion within a question and actual multi-fragment question splitting are not established by the inspected production path.

### B. Authored tests and actual coverage

**Production-linked tests located:**

| Test file | Actual authored coverage | Boundary |
|---|---|---|
| `test/question_template_picker_test.dart` | Opens the production legacy template picker and verifies a selected template is returned | Tests template selection, not question composition or persistence |
| `test/question_layout_test.dart` | Three tests for explicit lines, natural wrapping and bold/italic measurement | Tests the production measurement helper, not the full question editor |
| `test/widget_test.dart` | Includes a production editor rendering case that verifies question text and side labels; other cases cover page template rendering | Does not test add/edit/delete flows, marks, question numbering, images or multi-page splitting |
| `test/exam_document_test.dart` | Tests logical-fragment identity/order and side-label serialization across document round-trip | Model serialization evidence, not editor interaction |
| `test/models/exam_document_test.dart` | Includes editable OCR question/choice text and document map round-trip coverage | General document serialization; not a typed E7 question model |

**PoC test located:**
- `test/engine_poc/question_model_poc_test.dart` defines its own `PoCExamQuestion`, option and part types inside the test source. Its four tests cover typed multiple-choice JSON round-trip, separate part marks, invalid option count, duplicate option IDs and negative marks.
- These are test-local PoC types. They are not imported by the production editor or production document model and must not be counted as implementation of a typed E7 question model.

**Not located in the inspected test inventory:** production tests for typed question kinds, ordered question parts/options, question-level and part-level marks, numbering rules, multiple-image question composition, text-image-text ordering, camera/gallery insertion within questions, image positioning within a question, question split/continuation behavior, or end-to-end reflow/save/reopen across multiple pages. This is an inventory finding, not proof that the corresponding requirements have failed.

### C. Tests actually executed and results

1. **Historical passing CI:** run [46310241915](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46310241915), commit `8e27ae23d8b3f7d840cd37f17a6418c97b09c1a2`. The full CI `Analyze` and `Test` steps passed and the log reports **89 tests passed**. The log records four passing `question_model_poc_test.dart` PoC cases, one passing `question_template_picker_test.dart` case, three passing `question_layout_test.dart` cases, four passing `widget_test.dart` cases, and question/document serialization cases in `exam_document_test.dart` and `models/exam_document_test.dart`. The inspected E7 production files and these test-file blobs were compared with the current branch head and are identical. This is historical execution evidence for the exact files; the typed question model remains PoC-only because its types are defined inside the test.
2. **Current audited head:** run [46415388809](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46415388809), commit `93066bcf544f6ca93e8e01ef3e0910912c10fea1`. Checkout, Flutter setup, Android scaffold/configuration and dependency resolution passed; **Analyze failed**; **Test, Build APK and Upload APK were skipped**. No tests were executed by this current-head run. The failure cause is not inferred.

No test command, CI run, build or runtime exercise was initiated manually during this audit.

### D. User-facing acceptance and platform

- The historical passing evidence is automated Flutter/widget/helper/model testing in CI. It is not manual acceptance of the full question-authoring workflow.
- No documented E7 acceptance result was located for a physical Android device, multiple images inside one question, camera/gallery interaction, mixed text-image ordering, typed marks/parts/options, numbering, question overflow/reflow, or PDF/print fidelity.
- Accordingly, user-facing E7 acceptance is **not established in the inspected evidence**. This is an evidence gap, not a failed acceptance test.

### E7 disposition

E7's four evidence questions are reconciled to the inspected production source, test inventory, historical/current CI records and available acceptance evidence. The previously recorded detailed functional audit and owner-approved requirements remain unchanged. Production supports basic text-question management and page reflow; the typed question model exists only as a test-local PoC; and the inspected production path does not establish the approved mixed-content/multi-image question workflow or manual/device/PDF acceptance.

**Boundary:** evidence recording only. No E7 specification was rewritten; no code, schema, test source, dependency or implementation was changed or approved. No tests or builds were run manually. E7 findings are not transferable to E1–E6 or any shared system.


## 26. Document Core Gap 3 — evidence-classification revalidation (2026-11-30)

**Detailed record:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §47](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

- The evidence taxonomy is sufficient for roadmap classification when the Core source/test traces, lifecycle-route inventory, failure/recovery reconciliation and evidence-state rules are read together.
- Preserve separate states for specified criteria, inspected production source, authored tests, executed test/CI results, and manual/device/PDF/print acceptance.
- Execution claims are revision- and step-specific: historical runs, skipped steps and unfinished runs must not be promoted to current-head passing evidence.
- A production route does not prove Core admission; a neighboring engine/shared-system result does not prove Core integration; an authored test does not prove execution or user acceptance.
- The remaining work is the underlying L1/L2 implementation and authorized proof obligations, not another evidence-category redesign.

**Gap 3 disposition: CLOSED at roadmap evidence-classification level only.** L1 remains NOT MET; L2 remains NOT MET; L3 remains NOT ASSESSABLE AS APPROVED SCOPE. No test was run or newly marked passed. No implementation or acceptance gate was waived.

**Boundary:** documentation-only. No application code, schema, tests, CI, APK or runtime/device behavior was changed or executed.


## 27. Document Core Gap 4 — historical compatibility boundary revalidation (2026-11-30)

**Detailed record:** [PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §48](PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md).

- §43.4's conservative claim rule is sound and is reaffirmed: no broad historical compatibility claim; REQ-DATA-005 remains APPROVED + VERIFY.
- The inspected active source identifies SQLite DB schema version 2 and one explicit v1→v2 migration (adding `grade`), plus document schema marker/default 1. These are source observations, not a certified historical support range.
- `test/fixtures/legacy_documents/README.md` explicitly describes its four inputs as synthetic, source-shaped model regression fixtures. Placeholder asset paths and model round-trips do not prove authentic SQLite DB, importer, backup-package or external-asset compatibility.
- No provenance-backed catalogue of supported historical app releases, DB schemas, document JSON versions or backup/container revisions is established in the inspected evidence.
- Distinguish observed source markers, synthetic regression shapes and authentic supported historical formats. Only the first two are evidenced; do not label them as certified compatibility.
- **Gap 4 disposition: ROADMAP DECISION CLOSED BY CONSERVATIVE CLAIM LIMITATION; HISTORICAL COMPATIBILITY VERIFICATION OPEN.** No exact supported historical range may be claimed until authentic samples are verified or the owner explicitly approves a narrower boundary excluding unverified history.
- No samples were requested from the owner in this round; no tests, migrations, CI, builds, backup/restore operations or code changes were performed.

**Core status unchanged:** L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. This closes only the roadmap decision ambiguity, not REQ-DATA-005 verification or Document Core.


# 19. Document Core cross-system ownership reconciliation — 2026-11-30

**Disposition: RECONCILED AT THE CONCEPTUAL OWNERSHIP LEVEL; technical integration remains OPEN.** This section reconciles the current Document Core companion records with the controlling seven-engine register, the independent five-shared-system audit in §14, the approved engines-versus-shared-systems classification in §18, and the owner-approved normalized entity map in §51.

## 19.1 Binding classification preserved

The seven functional engines remain exactly E1–E7. The five shared systems remain Document Core, Command & History, Persistence, Page Flow, and PDF & Print. They are not additional engines and are audited independently. A dependency or hand-off does not transfer ownership or merge audit scope.

## 19.2 Reconciled responsibility map

| Concern | Authoritative owner | Document Core's permitted role | Explicit exclusion |
|---|---|---|---|
| Document identity, canonical Page collection, Page identity/order, document-wide graph and candidate acceptance | Document Core | Own and validate the canonical document envelope and accept/reject candidate state | Does not absorb domain semantics, orchestration, durable commit, pagination or output |
| Page-space geometry, placement, transforms and direct manipulation | E1 — Page & Canvas | Consume the approved page-space contract; validate only applicable document-level invariants/references | Does not define viewport, gesture, geometry-editing or placement behavior |
| Text source, shaping, typography and text measurement | E2 — Text | Admit the owner-declared typed envelope/version and validate graph references | Does not shape, edit, measure or validate text semantics in place of E2 |
| Mathematical/matrix source and semantics | E3 — Mathematics & Matrix | Admit typed payload/version and validate references | Does not solve, normalize or interpret mathematical meaning |
| Geometry construction semantics and predicates | E4 — Geometry | Admit typed payload/version and validate references | Does not own construction rules or geometry operations |
| Chemical notation/model semantics | E5 — Chemistry | Admit typed payload/version and validate references | Does not become the chemistry validator or authoring engine |
| AssetId, metadata/bytes, normalized owner-to-asset reference records, registry and lifecycle | E6 — Assets | Validate document-side AssetId references and graph consistency | No second Core asset registry, byte store, staging or retention lifecycle |
| Logical Question/Part identity, hierarchy, semantic order, content-block membership/order and grading meaning | E7 — Exam & Question | Enforce document-wide uniqueness/reference integrity and accept/reject the whole candidate | Does not define question semantics, grading policy, numbering or authoring UX |
| Question-to-asset relation | Layered: E7 owns semantic content-block membership/order and question-level role/placement intent; E6 owns the normalized owner-to-asset reference record and asset lifecycle | Validate consistency between the canonical content reference and E6-owned relation | No duplicate relation-record authority; no path-based asset identity |
| Change lifecycle, command grouping, undo/redo, cancellation | Command & History | Provide the single canonical accept/reject authority to which proposed mutations are submitted | Does not own command dispatch/history semantics; Core acceptance is not history recording |
| Durable database state, transactions, migration and recovery | Persistence | Supply accepted document state and validate document graph before acceptance | Core acceptance is not a database commit or cross-resource transaction guarantee |
| Pagination, reflow, continuation and page-bound fragments | Page Flow | Validate accepted fragment/page/semantic-owner references | Does not calculate pagination or redefine Question/Part identity |
| Preview, PDF construction, export and print fidelity | PDF & Print | Supply canonical accepted document state and resolvable references | Does not render PDF/print output or own physical page mapping |

## 19.3 Contradiction and supersession check

1. The earlier §50 contradiction audit identified ambiguity between E7's semantic question-to-content relation and E6's normalized owner-to-asset reference record. Owner decision §51 explicitly approved the layered split. The §15.4 wording has now been clarified to reflect that decision; §50's earlier pending status is superseded by §51.
2. The earlier depiction of logical Questions beneath Pages is superseded by §51: Questions are document-scoped semantic entities; Pages own page-bound placements/fragments that refer back to semantic owners.
3. Core ownership of Document/Page identity does not confer ownership of E1 page geometry or E7 Question/Part identity. Each domain owner issues/defines its own identity contract; Core checks document-level graph integrity within the approved boundary.
4. Command & History, Persistence, Page Flow and PDF & Print remain distinct shared-system owners. Their dependencies on Core acceptance do not make them alternative acceptance authorities or Core sub-responsibilities.
5. E6 specification approval and E7 product-level approvals remain in force. Their production integration, concrete schemas/IDs, transaction boundaries and execution evidence remain separate and open.

## 19.4 Audit result and non-claims

- No unresolved conceptual ownership contradiction was found after applying the explicit owner decision in §51 and the classification rule in §18.
- The E7/E6 question-media relationship wording was clarified in §15.4 to prevent a duplicate-owner reading.
- The five shared systems remain independently OPEN under §14.11; this reconciliation is not a full audit or closure of the other four systems.
- Document Core remains **OPEN**: L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- C-L2-A…E remain proposed pending explicit owner disposition. This reconciliation does not approve those gates, promote requirements, authorize implementation or permit transition to Command & History.
- No code, schema, tests, CI, build, APK, migration, backup/restore, runtime/device/PDF/print acceptance was changed or executed.

**Change boundary:** documentation-only cross-system ownership reconciliation and wording clarification.


# 20. Document Core gate-boundary owner decision — 2026-11-30

**Decision authority:** Project owner, Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي).  
**Decision:** **APPROVED — SCOPE BOUNDARY ONLY** for C-L2-A…E.

The project owner has explicitly approved the five-gate Document Core L2 decomposition as a roadmap/scope boundary. The approved split is the one already reconciled in §19.2, read with the controlling engine/shared-system classification and the owner-approved E6/E7 decisions. This approval does not modify the conceptual responsibility map in §19.2 or transfer any domain responsibility.

**Current governance interpretation:**
- C-L2-A…E: **APPROVED — SCOPE BOUNDARY ONLY**.
- Evidence/closure state for every gate: **OPEN / NOT MET or NOT VERIFIED as recorded in the companion evidence register**.
- Document Core: **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**.
- E6 and E7 previously approved boundaries remain preserved; no re-approval is requested.
- The twenty DC-L2 criteria remain a cross-system traceability index, not twenty Core-owned deliverables.
- The five shared systems remain distinct from engines E1–E7.

This approval does not approve detailed technical contracts, promote proposed requirements, close Document Core or any gate, authorize implementation/execution, or permit transition to Command & History. Code/schema changes, tests, CI, builds, APKs, migrations, backup/restore, runtime/device and PDF/print acceptance remain outside this authorization.

**Supersession:** Any earlier statement in this register that C-L2-A…E are pending owner disposition is superseded by this explicit decision record. Earlier evidence findings and OPEN/NOT MET outcomes are not superseded.

**Change boundary:** documentation/governance update only; no implementation or execution performed or authorized.

## 21. Document Core evidence fulfillment plan — cross-system reference (2026-11-30)

The owner-approved C-L2-A…E roadmap boundary now has a gate-by-gate evidence fulfillment plan in PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md §15. The plan preserves the cross-system ownership map in §§19 and 51: Core evidence remains limited to Core-owned document structure, Document/Page identity, document-wide reference integrity, document-schema behavior and final candidate acceptance; E1–E7 and the other shared systems provide their own separately attributed contracts/attestations.

The plan does not convert external-owner evidence into Core deliverables, reopen settled E6/E7 decisions, promote proposed v1.2 requirements, or authorize implementation or verification.

**Disposition:** C-L2-A…E are **APPROVED — SCOPE BOUNDARY ONLY** and remain OPEN pending their own evidence. Document Core remains OPEN (L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE). No transition to Command & History.

**Change boundary:** documentation-only cross-reference.


## 22. Document Core admission authority — owner-approved architectural principle (2026-11-30)

The project owner approved **DC-ADM-001**, recorded in [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md). Document Core is the sole coordinator/authority for the final document-candidate accept/reject decision. E1–E7 retain ownership of their own validation rules and semantics. Persistence may commit a document as accepted only when the exact immutable/versioned candidate is bound to a valid Core admission decision; Persistence retains durable storage integrity, transaction, concurrency, recovery and technical consistency responsibilities.

The detailed contract must bind the decision to candidate identity/revision, schema/ruleset context and immutable snapshot identity; any mutation invalidates the decision. Persistence must verify the exact candidate at commit under concurrency-safe semantics to prevent stale-decision/TOCTOU races. The four mandatory producer paths are new-document creation, editor mutation/save, Legacy Import and Backup Restore. The current repository's integration of these paths remains unproven; this owner decision is not implementation evidence.

**Approval boundary:** architectural principle and responsibility split only. Detailed technical contract, implementation, tests, CI, builds, migrations, restore execution and runtime acceptance remain unauthorized. Document Core remains OPEN (L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE). C-L2-A…E remain APPROVED — SCOPE BOUNDARY ONLY and OPEN. No transition to Command & History.

**Change boundary:** documentation/governance only; no implementation or verification performed.

 
## 23. Document Admission and Identity Contracts — controlling approval status (corrected 2026-12-01)

The detailed Document Core design baselines are recorded in:
- [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), DAC-DC-001 v0.1.
- [DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md](DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md), DIR-DC-001.

**Controlling status — do not use the superseded proposal wording below earlier in the audit history:**
- **DC-ADM-001:** APPROVED — architectural principle and responsibility split.
- **DAC-DC-001 v0.1:** OWNER-APPROVED ENGINEERING BASELINE — DESIGN ONLY.
- **DAC-03…DAC-07:** their Round 1 design policies are APPROVED by the project owner. This supersedes the earlier “OPEN / pending owner approval” wording for the policy decisions only.
- **DIR-DC-001:** APPROVED — DESIGN BASELINE; all eight owner defaults in its §14 are frozen at conceptual-policy level.
- **DIR-01…DIR-16 and DAC-01…DAC-32:** specification/evidence obligations only; none is thereby an authored or executed test.
- **Implementation, physical schema, migrations, concrete APIs, tests, CI, builds, APKs, runtime/device/PDF/print verification:** not authorized or evidenced by these design approvals.

The ownership boundaries remain:
- Document Core owns the canonical document envelope, document/page identity and order, document-wide integrity, validation coordination and the sole final admission decision.
- E1–E7 retain their domain semantics and owner validation; Core consumes applicable, versioned owner attestations rather than duplicating engine rules.
- E6 owns AssetId issuance, asset references/registry, bytes and asset lifecycle. The approved restore coordination policy does not transfer asset ownership to Core.
- E7 owns Question/Part identity, hierarchy, content and grading semantics.
- E1/Page Flow own page-space placement and fragment/reflow semantics.
- Persistence owns durable storage, revision comparison, transactions, concurrency and recovery; it commits only the exact Core-admitted candidate.

The DAC and DIR companion files remain the detailed design sources. Their approvals settle conceptual policy, not implementation detail or evidence completion. The current production integration gap and all C-L2-A…E OPEN states remain unchanged.

# 27. Owner-approved audit objective, stopping rule and transition to level-based execution planning — 2026-11-30

## 27.1 Controlling objective

This register exists to support a reliable implementation-priority decision across the seven functional engines and five shared systems. The project is to be executed in maturity-level waves (L1, then L2, then L3), while respecting prerequisite dependencies and allowing genuinely independent workstreams to proceed in parallel. The register must therefore identify, for each material capability, its required behavior, maturity level, accountable owner, contract/invariants, current evidence-supported implementation gap, prerequisites, parallelization constraints and acceptance method.

The audit must answer **what must be implemented and in what dependency-aware order**. It must not become an end in itself.

## 27.2 Mandatory stopping rule for each audit track

An audit track is sufficiently complete for execution planning when its material implementation items can be converted into a reliable work breakdown and dependency map containing:
- authoritative requirement/decision source and approval state;
- L1/L2/L3 placement and required behavior;
- contract, data identity, invariants and hand-off boundaries;
- one accountable owner and relevant consumers/dependents;
- current implementation status/gap, limited to what inspected evidence establishes;
- prerequisites, blockers and work that can safely run in parallel;
- implementation boundary and required acceptance tests/evidence;
- unresolved owner decisions that could materially change any of the above.

Once these are sufficiently clear, stop expanding that audit track and move to the next required track. Do not open another round, sub-audit, evidence campaign or deeper source investigation solely to increase audit completeness.

## 27.3 Materiality gate for additional investigation

Further investigation is permitted only where the answer could change at least one of:
1. implementation scope or required behavior;
2. maturity-level placement;
3. accountable ownership or authority;
4. a contract, interface, identity rule or invariant;
5. a prerequisite, blocker, dependency or parallelization decision;
6. acceptance criteria or the method needed to prove completion.

If none applies, record the uncertainty, bounded impact and responsible owner, then defer it. Do not allow a non-material unknown to create an indefinite audit branch.

## 27.4 Evidence and verification boundary

Execution-planning readiness is a definition threshold, not a claim that the work has passed. Authored tests, executed tests, CI, physical-device checks, PDF/print validation, runtime evidence, authentic historical production samples and owner acceptance must remain separately classified. Their absence does not by itself prevent a sufficiently precise implementation plan. They remain mandatory at the appropriate implementation, integration, verification or acceptance gate when applicable.

## 27.5 Document Core-specific application

Document Core is the current first shared-system track. Its audit must stop when its implementation requirements, level placement, authority/contracts, ownership, current gaps, dependencies with the other four shared systems and E1–E7, parallelization constraints and acceptance tests are sufficiently precise to plan. The 38-contract-family versus 44-criterion discrepancy is investigated only as far as needed for a trustworthy requirement-to-contract-to-owner crosswalk; if the historical source for 38 cannot be recovered but the implementation scope and dependencies can be defined reliably, preserve the discrepancy as a bounded traceability limitation and stop pursuing it.

The previously approved Document Core stopping rule in `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` remains aligned with and is governed by this register. Round 8 remains the last technical closure assessment; this rule does not create another audit round.

## 27.6 Five shared systems and seven-engine transition

After Document Core reaches execution-planning readiness, apply the same bounded method to Command & History, Persistence, Page Flow, and PDF & Print. Do not start a new shared-system track until the current one has reached this definition threshold, except where a narrowly scoped cross-system fact is necessary to resolve a material dependency. Once the five shared-system definitions and the seven engine definitions are sufficiently mapped, consolidate them into one dependency graph and derive the L1, L2 and L3 execution waves. A level wave is not a mandate for simultaneous work: prerequisites and integration gates determine which workstreams can actually run in parallel.

## 27.7 Status and authority safeguards

- **AUDIT SUFFICIENT FOR EXECUTION PLANNING** does not mean an engine/shared system is technically closed.
- It does not mean L1 or L2 is met, does not approve L3 scope, and does not certify production implementation.
- It does not authorize code changes, schema changes, migrations, builds, CI runs or device/output testing.
- Existing evidence states, technical dispositions and owner-approved decisions remain unchanged unless separately supported and explicitly approved.
- The project owner retains final authority to approve the consolidated execution priorities and any implementation authorization.

## 27.8 Required audit outcome

The final audit outcome is a concise, actionable implementation-priority package—not an indefinitely expanding audit archive. It must show:
1. L1/L2/L3 implementation scope for the five shared systems and seven engines;
2. prerequisite and cross-system dependency graph;
3. accountable ownership and contract boundaries;
4. current evidence-supported implementation gaps;
5. parallelizable workstreams and mandatory sequencing gates;
6. acceptance tests/evidence for each material work item;
7. owner decisions still required.

**Decision status:** Owner-approved governing audit rule, 2026-11-30.  
**Change boundary:** Documentation/governance only. No application code, schema, tests, CI, build, migration, runtime, device, PDF/print or production data was changed or executed.



# 28. Document Core — Package 1, Round 1: approved contract baseline and remaining engineering decisions (2026-12-01)

**Round purpose:** Start Package 1 by reconciling the approved DAC/DIR design decisions, removing stale approval language from the controlling register, and separating settled owner policy from the remaining technical work. This is a documentation-only round; it does not implement or execute any part of Document Core.

## 28.1 Authoritative decision baseline

| Contract area | Controlling decision | Frozen by owner | Still open |
|---|---|---|---|
| Admission authority | DC-ADM-001 | Core is the sole final admission authority; E1–E7 own domain validation; Persistence owns durable commit/recovery | Concrete API and production enforcement |
| DAC-01 | DAC-DC-001 owner decision | Versioned canonical representation `exam-document-c14n-v1`, RFC 8785 canonical JSON rules, SHA-256 over trusted canonical UTF-8 bytes | Canonical field inventory implementation, serializer and independent verification evidence |
| DAC-02 | DAC-DC-001 owner decision | Persistence-owned revision pair `(generationId, sequence)`; fresh generation on create/recreate; atomic expected-revision comparison | Physical schema, transaction/CAS implementation and concurrency evidence |
| DAC-03 | DAC-DC-001 Round 1 | Core-derived, versioned E1–E7 applicability manifest; producers cannot self-declare N/A | Owner-declared payload/version coverage, manifest format/version governance, validator contracts and integration attestations |
| DAC-04 | DAC-DC-001 Round 1 | Opaque Core-issued receipt bound to exact candidate/context; single successful consumption, same-operation reconciliation; bounded in-process threat model | Concrete capability/API representation, Persistence verifier and commit-boundary enforcement |
| DAC-05 | DAC-DC-001 Round 1 | E6 stages, verifies and promotes assets; Core admits the candidate; Persistence commits; E6 performs reference-aware compensation/recovery | E6 owner protocol/attestation, registry integration, failure-point recovery implementation and evidence |
| DAC-06 | DAC-DC-001 Round 1 | Versioned owner/code/severity policy; only explicitly permitted warnings are non-blocking; E5 scientific warnings remain advisory | Owner issue catalogues, exact allowed-warning entries and policy-version integration; unknown policy/code/severity must fail closed as BLOCKED |
| DAC-07 | DAC-DC-001 Round 1 | Independent per-candidate admission/commit and explicit partial-success accounting by default; one-document restore remains atomic at its acceptance boundary | Importer/Persistence result contracts, reconciled counters, retry/resume and recovery evidence; all-or-nothing multi-document import is not the default |
| DIR-01…DIR-16 | DIR-DC-001 §14 | All eight identity/relationship policy decisions are APPROVED — DESIGN BASELINE | Concrete ID encoding/library, rank-key algorithm, physical schema/API, migration mapping and owner integration evidence |

The five C-L2-A…E gates remain **APPROVED — SCOPE BOUNDARY ONLY** and **OPEN**. The table above must not be read as gate closure.

## 28.2 DIR-DC-001 — approved policy translated into bounded technical work

1. **Identity issuance and uniqueness:** Document ID is application-wide; Page IDs are Core-owned and unique within the Document; Question/Part/Content Block IDs are E7-owned and unique within the Document; AssetIds remain E6-owned; fragment/placement IDs remain with E1/Page Flow. IDs are opaque and issued by their owner. Remaining work: select a collision-safe encoding/library per owner, define validation hooks and prove uniqueness/reference integrity. No central Core ID minting for E6/E7 objects.
2. **Semantic ordering:** persist explicit semantic order for Pages, Questions, Parts/child questions and heterogeneous content blocks, independently of coordinates, page assignment, fragment index or displayed numbering. Remaining work: select a deterministic physical rank representation and reorder/update protocol; the rank algorithm and manual-reorder UI were deliberately not selected by owner approval.
3. **Marks and grading ownership:** optional typed integer, non-negative marks belong to Question or Part; no separate Grade Record ID by default. A Question uses either its own aggregate mark or the sum of Part marks under an explicit grading mode, never both by default. Remaining work: E7 typed payload/schema contract, validation and total calculation evidence. This is assessment-design metadata, not learner result records.
4. **Copy/import semantics:** duplicate Question/document copies mark allocations as initial values but issues new semantic IDs; import into an existing document preserves marks only where source-owner mapping is unambiguous, otherwise retains values for review rather than guessing. Remaining work: deterministic old-to-new ID map, reference rewriting, provenance binding and owner-side integration.
5. **Same-ID restore conflict:** require an explicit replace-existing or recover-as-independent-copy outcome; the latter remaps owned IDs. No silent overwrite, merge or duplicate same-ID record. Remaining work: connect this decision to restore orchestration and Persistence concurrency/revision checks.
6. **Deletion and history boundary:** Question/Part plus owned mark/content relationships are removed in one accepted mutation; prior accepted state remains recoverable through Command & History. Page deletion removes placements only; if a Question would lose all valid placements, require an explicit move, retain-orphan or delete choice. No permanent tombstone by default. Remaining work: define Core/E7 mutation invariants and the Command & History hand-off; do not make Core the history owner.
7. **Operation provenance:** restore/import/duplicate records source Document ID when present, operation ID, origin/source kind, timestamp and mapping/compatibility version. This is audit metadata, not proof that source data is authentic. Remaining work: define typed provenance envelope, propagation and retention at producer boundaries.
8. **Operation scope:** backup restore and embedded-project replace-content remain distinct operations. Append/insert and duplicate/import-as-new may have safe technical contracts, but their product/UI availability remains separately approved. Remaining work: define operation semantics without silently adding UI or release scope.

## 28.3 DAC-DC-001 — contract completion split by authority

- **Core-owned engineering specification:** canonical candidate/snapshot envelope; schema and policy context; applicability-plan derivation; document-wide invariants; receipt lifecycle; structured ACCEPTED/REJECTED/BLOCKED result semantics; and proof that all producer routes converge on Core.
- **E1–E7 owner inputs:** declared payload types and versions, validator identity/version, owned validation rules, issue codes/severity and explicit N/A behavior. Core checks completeness and consistency; it does not author domain rules for the engines.
- **E6-specific input:** concrete asset stage/verify/promote, collision, registry, reference-aware compensation and interruption-recovery protocol, plus an owner attestation. The approved division of responsibility is not reopened.
- **Persistence-specific input:** revision storage and atomic compare-and-swap, receipt verification/consumption inside the commit boundary, transaction result semantics and indeterminate-commit reconciliation.
- **Producer/orchestrator inputs:** stable candidate construction and operation identity for new-document, editor-save, Legacy Import, Backup Restore, and any additional write path; parse/conversion success must not be reported as Core acceptance.
- **Project-owner decisions still potentially required:** only a new choice that would alter approved product behavior, threat model, warning defaults, batch atomicity or UI/release scope. Do not request re-approval of DAC-03…07 or DIR-DC-001 §14. Stronger hostile-device cryptographic protection is excluded from the approved default threat model unless separately proposed and approved.

## 28.4 Work that can proceed in parallel versus prerequisite order

- Core can draft the canonical envelope, invariants, candidate identity and admission-result contract in parallel with E1–E7 preparing their versioned payload/validator declarations.
- E6 can detail its restore asset protocol in parallel with Core admission-interface specification, provided the agreed ownership sequence remains E6 staging/verification → Core admission → Persistence commit → E6 finalization/compensation.
- Persistence can detail revision/CAS and receipt-consumption enforcement in parallel with Core receipt specification, but the final hand-off contract must be jointly reconciled before implementation planning is frozen.
- DIR identity/semantic-order contracts for E7 and E1/Page Flow can be specified in parallel with Core's document/page identity contract; cross-owner graph validation cannot be finalized until the owner-issued ID and reference declarations are available.
- No production implementation or execution is authorized by this round. This parallelization is a design-work recommendation, not permission to modify code or schema.

## 28.5 Evidence and acceptance boundary

The following remain specification/evidence obligations, not completed tests: DAC-01…DAC-32 and DIR-01…DIR-16. Their existence in a document does not mean test source has been authored or run. Acceptance will require revision-bound source traces, owner attestations, authored and executed positive/negative tests, receipt/revision concurrency and replay tests, producer-route no-bypass proof, E6 restore fault/recovery evidence, authentic legacy samples where compatibility is claimed, and the applicable Persistence/Core integration evidence.

No CI, build, APK, migration, database mutation, backup/restore run, Android-device check, PDF/print test or production acceptance is claimed or authorized here.

## 28.6 Round 1 result and next bounded action

**Completed this round:** the controlling register's stale §23 status has been corrected; DAC-03…07 and DIR-DC-001 are now recorded with their actual owner-approved design status and the correct implementation/evidence boundary. The remaining Package 1 work is now divided by accountable authority in §§28.2–28.4.

**Not claimed complete:** Package 1 as a whole; final concrete APIs; owner validator contracts; E6/Persistence attestations; implementation planning sufficiency; Document Core closure; L1/L2 completion.

**Current disposition unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E all OPEN; no transition to Command & History.

**Change boundary:** documentation-only. No application code, schema, migration, tests, CI, build, APK, runtime, backup/restore, device, PDF or print operation was changed or executed.


## 28.7 Package 1 — Round 2: contract-detail work register and authority split (2026-12-01)

**Round objective:** Convert the remaining DAC/DIR design gaps into bounded contract deliverables, identify which details can be specified by the responsible owner and which require cross-owner declarations, and avoid reopening the already-approved policy baseline. This is still design/documentation work only.

### A. DAC-DC-001 — remaining contract deliverables

| Work item | Contract detail to be produced | Accountable authority | Required inputs / dependency | Planning disposition |
|---|---|---|---|---|
| DAC-A — Candidate and canonical snapshot | Define the candidate's required identity, schema/compatibility context, immutable semantic snapshot, operation correlation, expected create/update revision, canonicalization identifier and fingerprint binding. Specify the point at which malformed/unknown input is detected before permissive defaults can erase evidence. | Document Core | Producer route inventory; current document fields and schema interpretation; Persistence revision contract | Core can specify the logical envelope now. Concrete Dart types, storage columns and API signatures remain implementation-design choices. |
| DAC-B — Applicability manifest and validator reports | Define the manifest's required declarations: owner, payload types, supported versions, applicability predicate/version, validator contract/version, mandatory/advisory status, attestation fields and fail-closed behavior. Define report binding to the exact candidate and structured issue identity. | Document Core coordinates; E1–E7 own declarations and rules | Versioned payload/type inventories and validator declarations from each engine; explicit legacy-adapter coverage | Core can specify the manifest/report contract. Each engine must supply its own domain declaration; Core must not invent domain rules or treat missing declarations as N/A. |
| DAC-C — Admission result and warning semantics | Define stable ACCEPTED / REJECTED / BLOCKED outcomes, structured reason/issue fields, warning retention and policy-version binding. BLOCKED remains an evaluation state with no receipt and no persistence eligibility. | Document Core; each engine owns issue meaning | Owner issue catalogues, severities, advisory/mandatory classification and version declarations | Core can specify result structure and fail-closed behavior. Exact code catalogues and allowlists require owner input. |
| DAC-D — Receipt and commit handshake | Define the logical receipt claims, exact-candidate binding, expected revision, policy/manifest context, validator attestations, one-successful-commit rule and same-operation reconciliation. Define the Persistence verification/consumption boundary and indeterminate-result handling. | Core owns admission receipt; Persistence owns commit verification/consumption | DAC-A/B/C; Persistence transaction, revision and idempotency contract | Can be specified jointly at contract level. No producer-facing raw-save bypass may remain in the target architecture; actual enforcement awaits implementation authorization. |
| DAC-E — Restore asset coordination | Define E6 restore-operation states and attestations across stage, verify, promote, Core admission, Persistence commit, finalization, compensation and interruption recovery. Include same-ID/same-content and same-ID/different-content collision outcomes without destructive overwrite. | E6 owns assets; Persistence owns document commit; Core owns admission | E6 registry/reference model and owner protocol; Persistence revision/commit behavior; restore producer operation identity | Sequence and safety invariants are settled. E6 must provide the concrete owner protocol and attestations; this is not a Core-owned asset implementation. |
| DAC-F — Batch result contract | Define per-item candidate identity, admission/commit result, batch/item operation IDs, resumability and reconciled counters for discovered, parsed, failed, admitted, committed, rejected, blocked, skipped and indeterminate outcomes. | Import producer/orchestrator; Core and Persistence for their respective outcomes | Existing importer behavior and Persistence idempotent commit/reconciliation semantics | Partial success per candidate is the approved default. Exact result types and producer integration remain to be specified; batch-wide atomicity is not implied. |
| DAC-G — Producer route hand-off | Define the required Core submission and result handling for new-document creation, editor mutation/save, Legacy Import and Backup Restore, plus any additional write path found in the route inventory. | Each producer/orchestrator for construction; Core for admission; Persistence for commit | Complete route inventory and the DAC-A…F contracts | Route inventory and hand-off specification can proceed in parallel with owner declarations. Production no-bypass proof remains a later implementation/evidence gate. |

### B. DIR-DC-001 — remaining contract deliverables

| Work item | Contract detail to be produced | Accountable authority | Required inputs / dependency | Planning disposition |
|---|---|---|---|---|
| DIR-A — ID issuance and graph validation | Record each owner's ID declaration, namespace/scope, stability and reference types; define Core's document-wide uniqueness/reference checks without minting E6/E7/E1/Page Flow IDs. | Core for Document/Page; E1, E6, E7 and Page Flow for their IDs | Owner-issued identity declarations and reference shapes | Ownership and uniqueness scopes are approved. Exact encoding/library is an owner implementation choice; Core validates declarations and graph integrity. |
| DIR-B — Semantic ordering | Specify logical ordered relations and reorder invariants for Pages, Questions, Parts/child Questions and heterogeneous content blocks. Define the contract between semantic order and Page Flow fragments/display numbering. | Core for Pages; E7 for semantic question/content order; Page Flow consumes order | E7 semantic model and Page Flow fragment mapping; E1 placement boundary | Explicit semantic order is approved. The physical rank-key/data structure and update algorithm remain technical choices; no manual-reorder UI is authorized by this contract. |
| DIR-C — Marks and totals | Specify typed optional integer marks, owner links, explicit grading mode, aggregate-versus-Part anti-double-counting, unset-versus-zero semantics, and total derivation/validation. | E7 | E7 typed Question/Part payload and grading rules | Ownership and default representation are approved. Any remaining unset/zero or allocation edge case must be resolved by E7 within the approved product rules, not by Core. |
| DIR-D — Copy/import/restore mapping | Define operation-specific old-to-new identity maps, reference rewrite coverage, idempotency and mark-value preservation/review behavior. Preserve the approved distinction between same-record restore, embedded replace-content, and independent-copy/import operations. | Producer/orchestrator; E7 for semantic entities; E6 for asset policy; Core for document graph | Operation provenance contract; E7 mapping rules; E6 asset sharing/copy rules | Policy defaults are approved. E6 asset sharing/copy details and producer-specific mapping hand-offs remain owner inputs. UI/release availability of append/insert and duplicate/import-as-new remains out of scope. |
| DIR-E — Deletion and history hand-off | Specify the accepted mutation boundary for Question/Part deletion, owned content/mark relationships, Page placement removal, and the explicit resolution when a semantic Question would lose all valid placements. Define the hand-off to undo/redo without making Core the history owner. | E7 for semantic deletion; E1/Page Flow for placements; Command & History for history; Core for final graph acceptance | Command & History mutation contract and E7 relationship declarations | Owner policy is approved. Exact command/history representation and final-fragment edge handling require the responsible owners' contract input. |
| DIR-F — Provenance and legacy preservation | Define the typed provenance fields and propagation for restore/import/duplicate; define preservation/quarantine behavior for ambiguous legacy grades, side labels, IDs and order. | Producer/orchestrator for provenance capture; Core for document-owned mapping; Persistence for source/version evidence; E6/E7 for domain payloads | Source-version inventory and authentic historical samples when making compatibility claims | Provenance fields are approved conceptually. Field representation and propagation are contract work; authentic samples remain a later compatibility/verification prerequisite, not a reason to invent mappings. |

### C. What is settled versus what still needs an owner response

1. **No repeat project-owner approval is required** for DC-ADM-001, DAC-03…DAC-07, or the eight DIR-DC-001 §14 policy decisions. Their approved scope must be treated as fixed.
2. The next required inputs are **technical declarations from accountable system owners**, not another vote on the same policy: E1–E7 payload/identity/validator declarations; E6 asset restore and copy/share protocol; Persistence revision/commit/reconciliation contract; E7 typed question/part/mark contract; Page Flow fragment mapping; and producer route/provenance hand-offs.
3. Document Core can specify its logical candidate, invariant, admission-result, manifest and receipt obligations without selecting concrete APIs or physical schema. The Core contract must explicitly consume owner declarations and must not fill missing domain semantics by assumption.
4. A new project-owner decision is needed only if a technical proposal would change an approved product/policy boundary—for example, a stronger hostile-device threat model, all-or-nothing multi-document import, a change to warning defaults, a new grading behavior, or UI/release scope for optional import/duplicate operations.
5. Physical ID libraries, rank-key algorithms, Dart/API shapes, database columns/indexes and migration mechanics remain implementation-design choices. They are not silently selected by this audit and cannot be implemented under the current authorization boundary.

### D. Dependency and parallelization result

- **Parallel design inputs:** E1–E7 can prepare owner payload/validator/identity declarations in parallel; E6 can detail its asset protocol; Persistence can detail revision/CAS and commit reconciliation; E7 can detail typed marks and semantic ordering; producers can map their candidate/provenance hand-offs.
- **Core integration dependency:** Core's final manifest, graph-integrity and admission hand-off contracts depend on receiving the relevant owner declarations, but the Core logical envelope and result/receipt obligations can be drafted in parallel.
- **Mandatory restore sequence:** E6 stage/verify/promote and establish resolvability → Core admission of the exact candidate → Persistence commit against the expected revision → E6 finalization or reference-aware compensation/recovery.
- **Mandatory save sequence:** producer constructs immutable candidate and expected revision → Core evaluates applicable invariants/validators and issues receipt only on ACCEPTED → Persistence verifies/consumes the receipt and atomically checks revision while committing.
- **No premature closure:** missing owner declarations that could change validator coverage, graph references, restore safety, or commit semantics remain material blockers to finalizing the corresponding contract. Missing runtime/test evidence alone remains assigned to the later implementation and verification gates.

### E. Round 2 disposition and next bounded action

**Round 2 result:** Package 1 is now decomposed into owner-bounded contract deliverables. The remaining work is no longer an undifferentiated list of open questions: it is assigned to Core, E1–E7, E6, Persistence, Page Flow, Command & History and the relevant producer/orchestrator boundaries as shown above.

**Package 1 status:** IN PROGRESS — contract-detail inputs and cross-owner reconciliation remain outstanding. The approved DAC/DIR policy baseline is not reopened.

**Document Core status unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. This round does not establish AUDIT SUFFICIENT FOR EXECUTION PLANNING and does not authorize code/schema changes, migrations, tests, CI, builds, APKs, runtime/device checks, backup/restore execution, PDF or print testing.

**Next bounded action:** reconcile the existing owner/evidence requests against work items DAC-B, DAC-E, DAC-D and DIR-A…DIR-F, identify which technical declarations are already present in the repository, and record only the genuinely missing owner inputs. Do not create duplicate requests or reopen approved policy.

**Change boundary:** documentation-only. No application code, schema, migration, tests, CI, build, APK, runtime, backup/restore, device, PDF or print operation was changed or executed.


## 28.8 Package 2 — Document model and schema evolution, Round 1: current-source baseline (2026-12-01)

**Round objective:** Begin Package 2 using current branch source, not the earlier efbb119 snapshot. Establish what the document model and serialization actually provide, separate the different version domains, and define the bounded contract work still needed. This is a static source/documentation review only; no tests were executed and no model, schema, migration or application code was changed.

### A. Exact source snapshot inspected

Branch: phase-2/engine-map  
Branch head at review: 50ff1d88f3850525fd87e34962c064354c7c4b7b

| Source | Blob SHA | Inspection purpose |
|---|---|---|
| lib/models/exam_document.dart | 3c66573780d71ad7ac8b9b61fceddb81a7534cd1 | Document/page/element model, map serialization and decoding |
| lib/data/exam_database.dart | 5f30513263c4ba2f590436e06f084b65e43f0e5c | SQLite database version, row schema and persistence boundary |
| test/exam_document_test.dart | 6f87656449f154dee4cc7c12bb12fcad7d62a3fb | Round-trip and selected document serialization coverage |
| test/legacy_document_fixtures_test.dart | ebf8ab54522722b6b79cd331cf7d875cf7c18234 | Schema-v1 fixture and repeated round-trip coverage |
| test/fixtures/legacy_documents/README.md | 73e3affc899b156e6eb74618839a73491cbd129f | Fixture provenance and limits |

### B. Current-source findings — established facts

1. **There are already two distinct version values, but they are not a complete versioning contract.**
   - ExamDocument.schemaVersion defaults to 1.
   - ExamDatabase opens SQLite at database version 2; its v1→v2 migration adds the grade column.
   - The document's schema_version is stored in the SQLite row map. It is not included in the nested document_json body.
   - Therefore SQLite database version and document schema version are already separate in practice and must remain separate contract domains. A database migration must not be mistaken for a document-schema migration.

2. **The current JSON body is not yet a self-describing canonical document envelope.**
   - document_json currently contains pages and sheet_settings.
   - Document ID, title, subject, creation timestamp, grade and schema version are held in separate row columns.
   - No explicit document-format discriminator, envelope version, canonicalization identifier, or embedded candidate/revision binding is present in the nested JSON body.
   - DAC-01's approved exam-document-c14n-v1, RFC 8785 canonical JSON and SHA-256 policy remains controlling; this source does not implement or prove that canonicalization contract.

3. **Serialization is ordinary model mapping plus JSON encoding, not a verified canonicalization pipeline.**
   - toMap() constructs a Dart map and jsonEncode serializes the nested body.
   - fromMap() directly decodes and casts expected values.
   - No canonical byte representation, SHA-256 computation, canonical-field inventory enforcement or independent hash verification was found in the inspected model.
   - No document-schema adapter chain or explicit migration dispatch by document schema version was found in the inspected model.

4. **Decoding currently applies permissive defaults in several places.**
   - Missing pages becomes an empty list; missing page dimensions default to 595 × 842; missing element content/style/segment values use defaults.
   - Missing sheet settings produce default settings; several legacy header/semester/year/time values are rewritten to current defaults.
   - Some malformed or incompatible values fail through casts/JSON parsing, while unknown map keys are generally not explicitly classified or preserved as a compatibility policy.
   - This behavior is not a defined unknown-version/unknown-field policy and can erase the distinction between an intentionally absent value and a legacy/defaulted value. Do not broaden these defaults or change them until a versioned compatibility contract is approved.

5. **The current semantic and visual models remain coupled.**
   - ExamPage contains visual dimensions, imported-PDF status and ExamElement instances, but no stable Page ID.
   - ExamElement combines semantic-looking content/type and questionGroupId with x/y/width/height, font/style, side labels and visual segment indices/counts.
   - The existing questionGroupId is a partial logical grouping of visual fragments, not proof of the approved E7-owned Question/Part semantic graph.
   - This confirms the need for a canonical semantic model distinct from page placements/fragments, while respecting the approved Core/E7/E1/Page Flow ownership map. It does not authorize a physical schema redesign in this round.

6. **Existing tests prove a limited set of serialization behaviors only.**
   - exam_document_test.dart checks selected map round-trips, imported pages, text/settings, question continuation grouping, side fields and a PDF attachment payload round-trip.
   - legacy_document_fixtures_test.dart checks schema-v1 defaults, fractional geometry, imported-PDF page data, page ordering and repeated map round-trips.
   - The fixture README explicitly classifies the JSON fixtures as synthetic, source-shaped regression inputs, not production database/backup copies; referenced asset paths are placeholders.
   - These tests do not establish canonical JSON/SHA-256, unknown-version handling, unknown-field preservation/rejection, malformed-input classification, schema adapter execution, non-destructive migration, full graph invariants or authentic historical compatibility.

7. **Persistence currently accepts and stores the model directly.**
   - ExamDatabase.save(ExamDocument) serializes with toMap() and inserts/replaces the row.
   - This is consistent with the previously recorded absence of a Core-admitted canonical snapshot and must not be mistaken for a canonical document persistence contract.
   - The exact Core admission/receipt and Persistence commit handshake remains a Package 1 dependency.

### C. Package 2 contract work breakdown

| Work item | Required definition | Primary owner | Material dependency |
|---|---|---|---|
| M2-A — Canonical document envelope | Define the logical envelope fields and their ownership: format discriminator, document schema version, stable Document identity, document metadata, ordered semantic content, owner-typed payloads and references, layout/placement data, and compatibility/provenance metadata where applicable. Bind it to DAC's approved canonicalization rules without duplicating Persistence revision ownership. | Document Core coordinates; E1–E7 own payload semantics | DAC-A candidate/snapshot contract; DIR identity graph; engine payload declarations |
| M2-B — Version-domain separation | Specify separate meanings and authorities for SQLite database version, document schema version, canonicalization version, owner payload versions, validator/ruleset versions and Persistence DocumentRevision (generationId, sequence). No field may silently substitute for another. | Core + Persistence + domain owners | DAC-01/02 approved policies; Persistence contract details |
| M2-C — Canonical serialization and fingerprint | Specify the canonical field inventory, normalization/encoding constraints, exact UTF-8 byte source, list/string preservation, non-finite-number rejection and independent SHA-256 verification. Use the already-approved RFC 8785 / exam-document-c14n-v1 policy; do not reopen its algorithm choice. | Document Core; Persistence consumes the bound result | M2-A envelope; DAC-A immutable snapshot identity |
| M2-D — Decode and unknown-input policy | Define behavior for malformed JSON, missing required fields, unsupported document versions, unknown fields, unknown owner payload versions, invalid enum/type values and ambiguous legacy defaults. Distinguish REJECTED from BLOCKED where the candidate cannot be safely interpreted; define any lossless unknown-field preservation only where it is demonstrably safe. | Document Core coordinates; payload owners declare compatibility | E1–E7 version declarations; approved owner policy for forward compatibility; DAC-B manifest |
| M2-E — Schema adapters and evolution | Define a deterministic, ordered adapter chain from each explicitly supported source document version to the canonical current model; require idempotent conversion, explicit source/target versions, preservation of source data until verified, and no silent positional/semantic guesses. Keep document adapters separate from SQLite migrations and engine-owned payload migrations. | Core for document envelope; Persistence for DB migrations; E1–E7 for payload adapters | Authentic supported-version inventory; M2-B/D; DIR-F legacy preservation |
| M2-F — Canonical invariants and validation layers | Define envelope-level required fields, identity uniqueness, reference integrity, finite geometry/positive dimensions, valid ordering, page/placement membership and typed payload boundaries. Allocate each invariant to one owner; Core coordinates cross-document integrity but does not duplicate E1–E7 domain semantics. | Core + relevant domain owner | DIR-A/B; DAC-B owner-validator declarations; E1/Page Flow placement contract |
| M2-G — Semantic/layout separation | Define the canonical semantic graph independently of Page Flow pagination and E1 placements/fragments; specify stable semantic IDs/order and reference mapping from layout fragments to semantic owners. Preserve the approved E7 question graph and E6 asset ownership. | E7 for semantic question/content graph; Core for document root/pages; E1/Page Flow for placements/fragments | DIR-DC-001; E7 and Page Flow declarations; E1 placement contract |
| M2-H — Compatibility and preservation boundary | Establish which document versions and source forms are actually supported, which legacy fields are preserved/quarantined/rejected, and what authentic evidence is needed before a support claim. Synthetic fixtures remain regression examples, not proof of historical production coverage. | Core + Persistence + E1–E7 owners; project owner approves support boundary | Authentic provenance-backed DB/document/backup samples; DIR-F; persistence migration inventory |

### D. Preliminary level allocation — planning only

- **L1 minimum:** one explicit, self-describing canonical document envelope; separate document schema version from SQLite DB version and Persistence revision; deterministic serialization/fingerprint binding under the approved DAC-01 rule; minimum required-field/type/identity/finite-geometry checks; semantic identity not derived from visual coordinates or array positions; round-trip of the declared minimum payload set.
- **L2 full foundation:** explicit supported-version matrix; deterministic adapters/migrations with non-destructive preservation and recovery; explicit unknown-version/unknown-field/unknown-payload behavior; cross-owner graph/reference validation; owner payload evolution contracts; authentic legacy compatibility range and evidence; comprehensive negative and repeated-migration proof.
- **L3:** no additional Document Core schema capability is approved by this round. Future extensibility, broader forward-compatibility guarantees or multi-generation interoperability must be separately scoped and owner-approved; do not invent an L3 requirement to fill the gap.

This is a preliminary allocation for execution planning. It does not mark any level as met.

### E. Dependencies and parallelization

- M2-A, M2-B and M2-C can be specified in parallel at the logical-contract level, with DAC-A as the exact candidate/snapshot boundary.
- E1–E7 can independently declare typed payloads, versions and owner validation/adapter responsibilities while Core defines the envelope and common invariant categories.
- E7 semantic graph and E1/Page Flow placement mapping can be specified in parallel, but the final reference contract requires their cross-owner reconciliation.
- Persistence can specify DB migration and revision-storage responsibilities independently, provided its database version and revision remain distinct from document schema and canonicalization versions.
- M2-D and M2-E cannot be finalized until the supported source-version inventory and owner payload compatibility declarations are known. Authentic historical samples are required before claiming a production legacy support range.
- No physical schema, API, migration, data mutation or implementation is authorized by this package review.

### F. Round 1 disposition and next bounded action

**Established:** current source has a basic schema-v1 model and row-based SQLite version-2 migration, selected serialization round-trip coverage, and synthetic legacy fixtures. It does not establish a self-describing canonical envelope, RFC 8785/SHA-256 implementation, explicit document-schema adapter chain, unknown-input policy, full semantic/layout separation or production historical compatibility.

**Not established:** complete current-branch route inventory; all model consumers; engine payload/version declarations; exact supported historical version range; owner-approved unknown-field/forward-compatibility policy; implementation or runtime behavior.

**Package 2 status:** IN PROGRESS — current model and serialization baseline reviewed; envelope/evolution contract and cross-owner declarations remain open.

**Package 1 dependency:** Package 1 remains IN PROGRESS. Package 2 can proceed with logical envelope and version-domain specification, but final candidate binding, validator manifest, receipt/commit integration and asset/owner hand-offs must reconcile with DAC-A…G. This does not close Package 1 or imply that it is complete.

**Document Core status unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. No tests were executed. No application code, schema, migration, test, CI, build, APK, runtime, backup/restore, device, PDF or print operation was changed or executed.

**Next bounded action:** draft the logical canonical envelope and version-domain crosswalk from M2-A/M2-B, then reconcile the draft against DAC-01/02 and DIR-DC-001 before proposing any physical representation or unknown-version policy.

**Change boundary:** documentation-only. Static source review and register update; no implementation or verification execution.


## 28.9 Package 2 — Logical document envelope and version-domain crosswalk, Round 2 (2026-12-01)

**Round objective:** Draft the logical canonical document envelope and distinguish every version/revision domain used by Document Core, Persistence and owner engines. Reconcile the draft against the approved DAC-01, DAC-02 and DIR-DC-001 decisions. This is a conceptual contract draft only: it is not a physical JSON schema, database schema, Dart API, migration plan or implementation authorization.

### A. Controlling decisions rechecked

The following source documents were re-read on branch `phase-2-engine-map`:

| Authority | Current status | Binding consequence for this round |
|---|---|---|
| DAC-DC-001 §OPEN-DAC-01 / DAC-01 | RESOLVED AT DESIGN LEVEL; owner-approved | Use the dedicated versioned canonical representation `exam-document-c14n-v1`, RFC 8785 JSON Canonicalization Scheme, and SHA-256 over the exact trusted canonical UTF-8 bytes. The field mapping and product constraints sit above RFC 8785. Do not hash the current nested `toMap()/jsonEncode()` storage output as a substitute. |
| DAC-DC-001 §OPEN-DAC-02 / DAC-02 | RESOLVED AT DESIGN LEVEL; owner-approved | Persistence owns `DocumentRevision = (generationId, sequence)`, assignment and durable concurrency. Core may bind the expected base revision into the admission context/receipt; it must not mint or advance it. Commit-time comparison and write are atomic. |
| DIR-DC-001 §§2, 4, 14 | APPROVED — DESIGN BASELINE | Preserve the approved ownership graph: Core owns Document and Page identity/order; E7 owns document-scoped Question/Part/content semantics and semantic order; E6 owns assets and normalized asset-reference records; E1/Page Flow own placements, fragments and pagination/reflow. IDs are opaque and issued by their owning authorities. |
| DC-ADM-001 / DAC candidate boundary | OWNER-APPROVED DESIGN PRINCIPLE | Candidate snapshot is isolated and exact; admission is distinct from durable commit; the receipt binds the admitted candidate and context; Persistence commits only that exact candidate. |

**Source-version note:** DAC-DC-001 §5.1 contains earlier pre-resolution wording that canonicalization rules and fingerprint algorithm remain open. That wording is superseded by the later resolved decision in §§OPEN-DAC-01 and its disposition. This round follows the resolved decision and does not reopen it.

### B. Logical envelope — conceptual draft M2-A

The envelope below names logical responsibilities and boundaries. It deliberately does not prescribe JSON key spelling, nesting, nullability, database columns, class names, or a physical serialization layout.

| Logical component | Required meaning | Authority / ownership | Boundary |
|---|---|---|---|
| Format identity | Identifies the kind/family of canonical document representation so unrelated JSON payloads cannot be mistaken for this document format | Document Core contract | Stable format discriminator; not a version number |
| Document schema identity/version | Identifies the document structural contract used to interpret the document envelope and its Core-owned structure | Document Core | Independent from SQLite DB version, canonicalization identifier, owner payload versions and Persistence revision |
| Document identity | Stable opaque identity of the document record | Core identity contract; issuer under approved DIR | Application-wide uniqueness; not derived from title, filename, page index or content |
| Document metadata | Persisted descriptive document properties, with explicit ownership and defined inclusion in the canonical field inventory | Core for Core-owned metadata; domain owners for their fields | Metadata edits change the candidate content/fingerprint where those fields are canonical persisted state; they do not mint a new Document ID |
| Ordered Page collection | Stable Page identities and explicit Core-owned Page order | Document Core | Page identity/order is independent of visual coordinates and array-position identity |
| Semantic content graph | Document-scoped Questions, Parts/child relations, content blocks, semantic membership and explicit semantic order | E7 | Questions are not children owned by Pages; their identities/order survive page transfer and reflow |
| Owner-typed payloads | Typed domain payloads with an explicit owner and declared payload contract/version | E1–E7 respective owners | Core coordinates envelope and graph integrity; it does not absorb or redefine owner semantics |
| Asset references | References to E6-owned AssetIds and normalized owner-to-asset relationships | E6 | No duplicate Core asset registry; asset bytes, lifecycle and registry remain E6-owned |
| Layout/placement projection | Page-bound placements and visual fragments that refer to semantic owners | E1 / Page Flow | Layout is not semantic identity; fragment regeneration must not replace Question/Part/Block identity |
| Compatibility/provenance context | Where applicable, source format/version, source identity, operation kind/ID, timestamp and mapping/compatibility version | Core coordinates; Persistence and domain owners supply their facts | Provenance is traceability metadata, not proof of source authenticity and not a substitute for identity or revision |
| Canonicalization descriptor | Identifies the canonical representation rules used to derive the fingerprint | DAC-01 / trusted Core boundary | `exam-document-c14n-v1` is a canonicalization identifier, not the document schema version |
| Admission candidate context | Candidate/attempt identity, source kind, validation context and expected base revision/create expectation | Document Core coordinates; Persistence owns revision | Bound to the candidate/receipt; not a substitute for Document identity or durable revision |

#### B.1 Canonical content boundary

For design purposes, the canonical document candidate comprises the complete persisted document state covered by the DAC-01 canonical field inventory: Core-owned document identity/metadata and Pages, E7 semantic content, owner-typed persisted payloads, required cross-owner references, and persisted layout/placement data where those are part of the saved candidate.

The following are not interchangeable with that content:

- The SQLite database version is a database migration domain.
- The Persistence revision is a durable concurrency token. The expected base revision is bound to admission/receipt and checked atomically at commit; Persistence assigns the resulting revision.
- Candidate/attempt ID identifies one admission attempt, not the durable Document.
- Validator, manifest and policy versions identify the validation context, not the document schema.
- Canonicalization ID identifies the byte-generation contract, not the document's structural schema.

Whether each proposed metadata/provenance field is persisted inside the canonical document payload or carried in a surrounding operation/receipt context requires the relevant owner declaration and final DAC field inventory. This round does not silently include or exclude disputed fields.

#### B.2 Identity and ordering constraints inherited from DIR-DC-001

1. Document ID is application-wide; Page IDs are unique within the owning Document.
2. Question, Part and Content Block IDs are E7-owned and unique within the owning Document.
3. E6 AssetIds and E1/Page Flow placement/fragment IDs remain in their respective owner namespaces.
4. Explicit Page, Question, Part/child-question and heterogeneous content-block order is semantic persisted state, independent of coordinates, page assignment, fragment index and displayed numbering.
5. Page placements/fragments refer to semantic owners; they do not become semantic owners.
6. No ID or semantic order is derived from filenames, labels, page/array positions, coordinates, displayed numbering or fragment indices.
7. Copy/import/duplicate identity remapping and restore preservation follow DIR-DC-001 §14; ambiguous legacy relationships are preserved for review or explicitly rejected/quarantined, never guessed.

### C. Version-domain crosswalk — conceptual draft M2-B

| Domain | What it versions | Authority | Changes when | Must not be confused with |
|---|---|---|---|---|
| SQLite database version | Physical database structure and DB migration state | Persistence | A database-level schema migration is introduced | Document schema version or canonicalization version |
| Document schema version | Logical document envelope/structural contract | Document Core | A document-format structural contract changes incompatibly or requires a new supported interpretation | SQLite version, payload version, canonicalization ID or revision |
| Canonicalization identifier/version | Exact canonical representation and byte-generation rules used for fingerprinting | DAC-01 / trusted Core | Canonical field mapping/normalization/encoding contract changes under explicit version governance | Document schema version; a schema change does not automatically imply a canonicalization change, and vice versa |
| Owner payload version | Structure and interpretation of a typed E1–E7 payload | Respective E1–E7 owner | That owner's payload contract evolves | Document schema version; one document may contain several independently versioned owner payloads |
| Validator version | Implementation/contract version of a validator producing an attestation | Validator owner | Validator behavior or contract changes | Payload version or document schema version |
| Validation policy / applicability-manifest version | Ruleset, severity policy and required owner-validator applicability set used for admission | Core governance with owner declarations | Admission policy or owner applicability declaration changes | Schema version or validator implementation version |
| DocumentRevision generationId | Durable document-record generation identity | Persistence | First durable creation and any delete/recreate generation boundary | Document ID; generation is not a new semantic document identity |
| DocumentRevision sequence | Monotonic successful replacement count within one generation | Persistence | Each successful replacement/commit | Schema migration count, candidate ID or editor revision |
| Candidate / admission-attempt identity | One exact candidate evaluation attempt | Producer proposes; Core validates/records | Each distinct candidate/admission attempt | Durable Document ID or Persistence revision |
| Backup/container format version (if present) | Outer backup package/container encoding and manifest | Backup/restore contract owner to declare | Backup container contract evolves | Embedded document schema version or SQLite DB version |

**Current source baseline (not a target design):** `ExamDocument.schemaVersion` defaults to 1; SQLite database version is 2. The document schema value is currently persisted in a row column while nested `document_json` contains pages and sheet settings. These observed locations do not establish the final envelope representation. No claim is made that backup/container, owner payload, validator or manifest versions are currently implemented.

#### C.1 Required version rules

- Every version value must have one named domain, one authority and one defined compatibility meaning.
- A value from one domain must never be copied into another domain as a shortcut.
- A database migration does not by itself upgrade a document schema version.
- A document schema upgrade does not by itself change the SQLite database version.
- A canonicalization change requires an explicit canonicalization identifier/version transition; old receipts cannot be reinterpreted under new canonicalization rules.
- Owner payload evolution is declared and adapted by the payload owner; Core validates the declared envelope/version boundary without inventing owner semantics.
- Validator and manifest versions are bound to the admission context/receipt so a result cannot be silently reused under a different validation contract.
- Persistence alone assigns/advances `(generationId, sequence)`; Core binds the expected revision and exact candidate context but never assigns the committed revision.
- A create operation has no expected existing base revision; an update/replace operation must bind the expected persisted revision. The exact request/receipt representation remains a DAC/Persistence interface detail.

### D. Reconciliation and disposition

| Decision / requirement | Draft reconciliation | Status |
|---|---|---|
| DAC-01 canonicalization | Envelope carries/identifies the canonicalization contract; canonical bytes are generated from the dedicated canonical representation under `exam-document-c14n-v1`, RFC 8785 and SHA-256. Do not hash arbitrary storage JSON. | ALIGNED — design only |
| DAC-02 revision ownership | Revision is Persistence-owned and separate from document content/schema. Core binds expected base revision/create expectation to admission; Persistence performs atomic compare-and-swap and returns the new revision. | ALIGNED — design only |
| DIR Document/Page identity | Stable Core-owned IDs; Page order explicit and independent from page geometry/index. | ALIGNED — design only |
| DIR semantic graph | E7-owned document-scoped Question/Part/Block graph and semantic order; Questions are not nested under Pages as semantic children. | ALIGNED — design only |
| DIR assets | E6 remains sole owner of AssetIds, asset lifecycle and normalized asset-reference records. | ALIGNED — design only |
| DIR layout | E1/Page Flow own placements/fragments and pagination/reflow; these refer to semantic owners and cannot replace semantic identity. | ALIGNED — design only |
| DAC admission boundary | Candidate snapshot, candidate identity, validator context and receipt are admission concepts; admission is not durable commit. Persistence commits only the exact admitted candidate. | ALIGNED at logical boundary; Package 1 technical integration remains OPEN |
| Unknown fields / unsupported versions | No policy is selected in this round. Do not infer preservation, dropping, defaulting or forward compatibility from current permissive deserialization. | DEFERRED to M2-D and owner declarations |
| Physical representation | No JSON shape, DB columns, Dart classes, ID encoding or API signature selected. | NOT AUTHORIZED / NOT SELECTED |

### E. Gaps and dependencies exposed

1. **DAC field inventory dependency:** the final canonical field inventory must enumerate every persisted field/reference and explicitly resolve the boundary for provenance/compatibility metadata. The logical envelope above is not itself that inventory.
2. **Persistence interface dependency:** the exact receipt binding and atomic revision comparison/commit handshake remain Package 1 deliverables. The crosswalk does not define a transaction or storage schema.
3. **Owner declaration dependency:** E1–E7 must declare their payload type identities, payload versions, canonical inclusion, reference semantics and owner migration/validation responsibilities. No owner payload version is invented here.
4. **Page Flow/E1 dependency:** the exact placement/fragment-to-semantic-owner reference contract remains to be reconciled with the approved graph.
5. **Backup format dependency:** the existence and authority of an outer backup/container version must be confirmed from the backup/restore contract; it must not be assumed equal to document schema version.
6. **Legacy support dependency:** supported historical document versions and any adapter chain remain unselected until authentic provenance-backed DB/document/backup samples and owner compatibility declarations are inventoried.
7. **Stale wording cleanup:** DAC-DC-001 §5.1's pre-resolution statement that canonicalization/fingerprint choices remain open conflicts with its later resolved OPEN-DAC-01 disposition. The later decision is controlling; a separate documentation cleanup may be needed to remove ambiguity, without changing the approved policy.

### F. Round 2 disposition

**Completed:** logical envelope draft M2-A; version-domain crosswalk M2-B; reconciliation against DAC-01, DAC-02 and DIR-DC-001; explicit separation of document content, canonicalization identity, admission candidate context and Persistence revision.

**Not completed:** final canonical field inventory; owner payload declarations; physical representation; unknown-field/unsupported-version policy; supported historical version range; adapter chain; Persistence receipt/commit integration; implementation or evidence.

**Package 2 status:** IN PROGRESS. M2-A and M2-B have a reviewable logical draft, not an approved physical schema or implementation contract. M2-C remains dependent on the final field inventory and DAC candidate boundary. M2-D/M2-E remain deferred as recorded in §28.8.

**Package 1 dependency:** remains IN PROGRESS and open. No admission receipt, manifest, validator, asset hand-off or Persistence commit integration is declared complete by this round.

**Document Core status unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. No tests were executed. No application code, schema, migration, CI, build, APK, runtime, backup/restore, device, PDF or print operation was changed or executed.

**Change boundary:** documentation-only. No physical schema was selected; `schema v1` was not changed; no code, tests or migration were run.

**Next bounded action:** review the logical envelope and crosswalk for owner-boundary conflicts, then prepare the M2-A canonical field-inventory worksheet from the inspected source and approved ownership map. Do not decide unknown-field behavior or migration support until M2-D/M2-E prerequisites are available.


## 28.10 Package 2 — Canonical Field Inventory, Round 3 (2026-12-01)

**Round objective:** Inventory the fields and serialized boundaries actually visible in the current production source, then classify observed ownership and canonical-fingerprint questions without silently turning the inventory into an approved schema. This is a static source inspection only.

**Inspected branch:** `phase-2-engine-map`  
**Source files and blob SHAs:**
- `lib/models/exam_document.dart` — `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`
- `lib/data/exam_database.dart` — `5f30513263c4ba2f590436e06f084b65e43f0e5c`
- `lib/data/backup_service.dart` — `304d595c89871e8f42ba301863e8a103be9b3a55`
- `lib/data/legacy_import_service.dart` — `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`
- `test/engine_poc/question_model_poc_test.dart` — `a6cb987b47e829f64794257bd0ecf86e5af9ecc9`
- `test/engine_poc/assets_registry_poc_test.dart` — inspected as a research-only PoC; not production schema evidence.
- `docs/architecture/DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` — `127d3b605d0faeb9d73c650189ca73eb98a75fef`
- `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` — `8962271faa5eb7332de4594c0f71b22a98dba146`

### A. Production persistence boundary observed

The current production row has these columns:

| SQLite column | Observed type / constraint | Source mapping | Initial ownership classification | Canonical candidate treatment |
|---|---|---|---|---|
| `id` | TEXT PRIMARY KEY | `ExamDocument.id` | Document Core identity boundary | Persisted identity; must be represented in the canonical field inventory. Exact canonical inclusion is a DAC field-mapping decision, not a DB-column shortcut. |
| `title` | TEXT NOT NULL | `ExamDocument.title` | Core document metadata | Persisted metadata; candidate content. |
| `subject` | TEXT NOT NULL | `ExamDocument.subject` | Core metadata or E7-owned domain metadata; ownership declaration needed | Persisted value; final owner and canonical mapping require explicit resolution. |
| `grade` | TEXT NOT NULL DEFAULT '' | `ExamDocument.grade` | Potential E7 semantic grade/level versus descriptive Core metadata | Persisted value; cannot assume it is the same as question/part marks. Owner classification remains OPEN. |
| `created_at` | TEXT NOT NULL | `ExamDocument.createdAt` as ISO-8601 string | Core creation metadata / provenance | Persisted value. DAC-01 requires UTC instant at microsecond precision in canonical form; legacy timestamps without offset need explicit compatibility interpretation. |
| `schema_version` | INTEGER NOT NULL | `ExamDocument.schemaVersion` | Document Core schema domain | Document schema version; distinct from SQLite DB version and canonicalization ID. |
| `document_json` | TEXT NOT NULL | Nested JSON string from `ExamDocument.toMap()` | Mixed Core, E1/Page Flow, E7 and E6-adjacent legacy fields | Container for persisted page/settings data, but not a canonical envelope and not itself proof of canonical bytes. |

**Database-version distinction:** `ExamDatabase` opens SQLite with `version: 2`; its v2 upgrade adds the `grade` column. This is a database migration version, not the `ExamDocument.schemaVersion` value (currently default 1). Save uses SQLite `ConflictAlgorithm.replace`; no Persistence-owned generation/sequence revision is present in the inspected table or model.

### B. Model-field inventory

The classifications below are source-observed and provisional. “Canonical candidate” means a field appears to be persisted state that may affect document meaning or validity; final inclusion/exclusion must be reconciled against the approved DAC-01 canonical field inventory. No field is declared excluded merely because it is a default or currently absent from some records.

#### B.1 ExamDocument

| Field | Current persisted location | Provisional owner | Canonical candidate? | Finding / open question |
|---|---|---|---|---|
| `id` | Row `id` | Core | YES — identity | Stable identity contract applies; current source only enforces SQLite row primary key. |
| `title` | Row `title` | Core metadata | YES | String; no model-level normalization/validation observed. |
| `subject` | Row `subject` | OPEN: Core metadata vs E7 domain metadata | YES | Must not confuse subject label with semantic question content; owner must be declared. |
| `createdAt` | Row `created_at` | Core metadata/provenance | YES, subject to DAC date mapping | Current `toIso8601String()` does not itself establish the DAC canonical UTC-microsecond rule for all legacy values. |
| `schemaVersion` | Row `schema_version` | Core schema domain | Version descriptor; canonical treatment must be explicitly specified | Not the SQLite version and not the canonicalization ID. |
| `grade` | Row `grade` | OPEN: Core descriptive metadata vs E7 academic classification | YES if persisted semantic metadata | Added in SQLite v2; separate from E7 question/part marks. |
| `pages` | `document_json.pages[]` | Core owns Page identity/order; E1/Page Flow own geometry and placements; E7 owns semantic entities | YES | Current production Page has no stable Page ID; order is implicit in list position. |
| `sheetSettings` | `document_json.sheet_settings` | Mixed: Core document metadata/template-like values; E6 logo asset; E1/text rendering consumption | YES for persisted settings, subject to owner split | Must not let presentation ownership obscure persisted user-authored content/branding values. |

#### B.2 ExamSheetSettings

| Field | Current serialized key | Provisional owner | Canonical candidate? | Finding / open question |
|---|---|---|---|---|
| `headerLines` | `header_lines` | Core document metadata / template ownership unresolved | YES | Ordered string list; preserve order. Defaults and legacy placeholder rewriting occur in deserialization. |
| `gradeLabel` | `grade_label` | Presentation/text owner; persisted document setting | YES if persisted setting | Label text is distinct from `ExamDocument.grade`. |
| `subjectLabel` | `subject_label` | Presentation/text owner; persisted document setting | YES if persisted setting | Distinct from `ExamDocument.subject`. |
| `dateLabel` | `date_label` | Presentation/text owner; persisted document setting | YES if persisted setting | Persisted label. |
| `examTitle` | `exam_title` | E7 domain semantics / document presentation; owner confirmation required | YES | Must distinguish the exam's semantic title from a rendered heading string only if the product contract defines both. |
| `semester` | `semester` | E7 academic metadata or Core metadata — OPEN | YES | Deserializer maps legacy value `الأول` to empty string; this is lossy compatibility behavior requiring explicit policy. |
| `academicYear` | `academic_year` | E7 academic metadata or Core metadata — OPEN | YES | Deserializer maps legacy value `1448هـ` to empty string; this is lossy compatibility behavior requiring explicit policy. |
| `instruction` | `instruction` | E7 exam instruction semantics / text owner | YES | Persisted authored instruction string; not merely transient UI state. |
| `examTime` | `exam_time` | E7 exam metadata or Core metadata — OPEN | YES | Deserializer maps legacy value `ساعتان` to empty string; compatibility decision needed. |
| `studentNameLabel` | `student_name_label` | Presentation/text owner; persisted setting | YES if persisted setting | Distinguish label from student identity/data, which is not modeled here. |
| `managerName` | `manager_name` | Core/E7 institutional metadata — OPEN | YES | Persisted string; no normalized person entity/reference. |
| `teacherName` | `teacher_name` | Core/E7 institutional metadata — OPEN | YES | Persisted string; no normalized person entity/reference. |
| `logoPath` | `logo_path` | E6 asset identity/lifecycle; current value is a filesystem path | YES as a stable asset reference, NOT as a machine-local path | Backup service embeds logo bytes in a backup-specific string and restore rewrites to a new local path. Current path is not a portable stable AssetId. |
| `showWatermark` | `show_watermark` | Presentation/layout owner; persisted display setting | YES if it changes saved output semantics | Persisted boolean. |
| `watermarkOpacity` | `watermark_opacity` | Presentation/layout owner | YES if persisted output-affecting setting | Double; no finite/range validation observed. |
| `watermarkScale` | `watermark_scale` | Presentation/layout owner | YES if persisted output-affecting setting | Double; no finite/positive/range validation observed. |

#### B.3 ExamPage

| Field | Current serialized key | Provisional owner | Canonical candidate? | Finding / open question |
|---|---|---|---|---|
| `width` | `width` | E1 page-space | YES | Double, default 595; coordinate unit/precision/finite/positive rules are not settled by this model. |
| `height` | `height` | E1 page-space | YES | Double, default 842; same unresolved coordinate contract. |
| `isImportedPdf` | `is_imported_pdf` | E1/Page Flow or PDF import provenance — OPEN | YES if it affects page behavior/meaning | A boolean flag does not itself identify the source PDF or imported page asset. |
| `elements` | `elements[]` | Mixed E1/Page Flow placements, E7 semantic content and E6 path-based assets | YES as a persisted collection | Current model conflates semantic content with visual element geometry; order is implicit in list order. |

**Identity gap:** production `ExamPage` has no ID. The approved DIR-DC-001 requires stable Page identity independent of order and geometry. This is a contract-to-source gap, not authorization to add a field now.

#### B.4 ExamElement

| Field | Current serialized key | Provisional owner | Canonical candidate? | Finding / open question |
|---|---|---|---|---|
| `id` | `id` | Owner unresolved by `type`; potentially E1 placement/fragment or legacy element identity | YES, but identity domain must be clarified | Cannot assume it is simultaneously a stable semantic Question ID and visual Fragment ID. |
| `type` | `type` | Typed payload owner / adapter registry — OPEN | YES | Free-form string; no declared payload type identity/version registry. |
| `x` | `x` | E1/Page Flow placement | YES | Persisted geometry; coordinate-space contract and precision open. |
| `y` | `y` | E1/Page Flow placement | YES | Same; must not be used as semantic order. |
| `width` | `width` | E1/Page Flow placement | YES | No positivity/finite/page-bound validation observed. |
| `height` | `height` | E1/Page Flow placement | YES | Same. |
| `content` | `content` | Mixed E2–E7 payload and E6 path/backup data | YES, typed and owner-scoped | Overloaded string stores content and asset paths; must be decomposed by owner contract, not guessed from arbitrary strings. |
| `fontSize` | `font_size` | E2 text owner | YES if persisted text style | Numeric field; exact units/range and applicability to non-text types need owner declaration. |
| `isBold` | `is_bold` | E2 text owner | YES if persisted text style | Persisted text style flag. |
| `isItalic` | `is_italic` | E2 text owner | YES if persisted text style | Persisted text style flag. |
| `textAlignment` | `text_alignment` | E2 text owner | YES if persisted text style | Free-form string default `right`; enum/domain not declared in this model. |
| `sideLabelRight` | `side_label_right` | E7 semantic legacy fields or E2 text content — OPEN | YES | Raw arbitrary strings; DIR requires preservation and prohibits assuming they are numeric marks. |
| `sideLabelLeft` | `side_label_left` | E7 semantic legacy fields or E2 text content — OPEN | YES | Same; do not reinterpret positionally as marks. |
| `questionGroupId` | `question_group_id` | E7 logical-question association or legacy fragment grouping | YES as a reference if retained | Optional string; current model does not prove referential integrity or a first-class Question record. |
| `segmentIndex` | `segment_index` | E1/Page Flow fragment ordering | YES if persisted fragment state; not semantic order | Default 0; current model lacks uniqueness/range/consistency validation with segmentCount. |
| `segmentCount` | `segment_count` | E1/Page Flow fragment grouping | YES if persisted fragment state | Default 1; no validation that count is positive or indices form a valid set. |

### C. Related structures observed but not part of the production ExamDocument model

| Structure | Source | Fields / behavior observed | Classification |
|---|---|---|---|
| Backup envelope | `backup_service.dart` | `format`, `version`, `exported_at`, `documents` | Separate outer backup-container version (currently 1), not document schema or SQLite version. |
| Backup asset encoding | `backup_service.dart` | Replaces image/PDF/logo path strings with `backup-image|filename|base64`; restore writes files and replaces values with new local paths | Backup transport encoding; not a stable E6 AssetId/reference contract. |
| Legacy import source | `legacy_import_service.dart` | Old SQLite `Tuall` rows (`ID,N1,N2,N3`) plus `save.xml` / `saveX.xml` preference keys and JSON question arrays | External legacy source format; mapping creates synthetic page/element structure and `legacy-` IDs. |
| Question PoC | `question_model_poc_test.dart` | Question ID/type/prompt/marks/options/parts; option and part IDs; PoC-local `schema_version: 1`; basic validation | Research-only E7 direction, not production persisted fields and not an approved owner payload contract. |
| Asset registry PoC | `assets_registry_poc_test.dart` | Asset ID, filename, MIME type, bytes; duplicate-ID rejection; missing-reference returns null | Research-only E6 direction, not production schema or lifecycle implementation. |

### D. Canonical field classification rules for the next design pass

1. A persisted field that can affect document meaning, validity, rendered output, references or recovery is a canonical-field candidate unless an approved owner contract explicitly classifies it otherwise.
2. Defaults do not justify omission from canonicalization. DAC-01 explicitly prohibits omitting a persisted field merely because its current value equals a default.
3. Machine-local paths must not be treated as portable asset identity. The eventual canonical representation must use the approved E6 stable reference semantics; those semantics are not yet present in this production model.
4. Geometry and placement values are persisted candidate state, but E1 must define canonical coordinate units, origin, precision and numeric constraints before Core freezes validation.
5. Semantic identity/order and visual fragment/placement identity/order must remain distinct under DIR-DC-001. Current `ExamElement.id`, `questionGroupId`, `segmentIndex` and list order do not yet prove the normalized graph.
6. Unknown JSON keys are not preserved by the inspected model's deserializers; unsupported/missing values can be defaulted or discarded. No forward-compatibility policy can be inferred from this behavior.
7. Legacy conversion is not a canonical field authority: importer-generated positions, IDs, and defaults must retain source provenance and mapping rules; ambiguous source values cannot be promoted by guess.
8. Backup envelope `version` is a separate domain and must not be copied into `schemaVersion` or the SQLite DB version.

### E. Findings, blockers and unresolved ownership

**Confirmed source findings**
- The production model serializes 7 top-level row fields (including nested `document_json`) and 8 Page/Element-level collection/field groups as described above; the model is not a self-contained versioned document envelope.
- The actual persisted payload mixes document metadata, page geometry, placement, generic content strings, basic text styling, legacy question-fragment metadata and sheet/template-like settings.
- Production asset references are filesystem paths in generic string fields, while E6's stable AssetId/registry exists only as a PoC in the inspected source.
- Production logical Questions/Parts/options/marks are not represented as first-class typed entities in the inspected model; the E7 typed model exists only as a PoC.
- Backup format v1 is distinct from document schema v1 and SQLite DB v2.
- Deserialization applies defaults and special legacy rewrites; unknown keys are not retained in the returned model.
- Current `ExamDatabase.save` is a direct replace write; no generationId/sequence revision is visible in the production persistence row/model.

**Open ownership questions**
- Is `subject` descriptive Core metadata or E7-owned exam metadata?
- Is `grade` a descriptive class label, an E7 academic classification, or a legacy mixed field?
- Who owns `examTitle`, semester, academicYear, examTime, managerName and teacherName as domain values versus presentation labels?
- Is `ExamElement.id` a placement/fragment identity, a legacy element identity, or a semantic entity identity? It cannot be treated as multiple identities without an explicit mapping.
- Are `sideLabelRight/Left` raw text-only legacy fields, or do any source-backed cases establish a semantic E7 relation? DIR's preservation rule controls; no mark inference is allowed.
- Which sheet settings are document content, template identity/configuration, E2 text settings, E1 layout/output settings or E6 asset references?
- Which persisted provenance fields belong inside the canonical document candidate versus the admission/operation receipt context?

### F. Round 3 disposition

**Completed:** source-backed row/model field inventory; provisional owner classification; backup/legacy/PoC boundary inventory; canonical-candidate flagging; explicit ownership and canonical-mapping questions.

**Not completed:** final canonical field allowlist/denylist; final owner sign-off for disputed fields; stable E6 asset references; production E7 semantic graph; E1 coordinate contract; exact canonical JSON field mapping; unknown-field policy; migration/adapter chain; historical production DB sample audit.

**Package 2 status:** IN PROGRESS. M2-A field inventory is SOURCE-INVENTORIED, NOT OWNER-FROZEN. M2-C cannot be finalized until the canonical field mapping and E1/E6/E7 owner payload boundaries are resolved. M2-D and M2-E remain deferred.

**Package 1 dependency:** remains OPEN. This round identifies current producer and Persistence source boundaries but does not implement or prove the DAC candidate/receipt/commit protocol.

**Document Core status unchanged:** OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN. No tests were executed. No application code, database schema, migrations, CI, build, APK, runtime, backup/restore, device, PDF or print operation was changed or executed.

**Change boundary:** documentation-only. `schema v1` is unchanged. No physical schema, class/API, migration, unknown-field policy or implementation decision is approved by this inventory.

**Next bounded action:** owner-boundary adjudication for the disputed metadata/settings/element identity fields, then reconcile the resulting field ownership against DAC-01's canonical field inventory before drafting the concrete canonical mapping. Do not infer unknown-field behavior or legacy migration policy from current deserialization defaults.


## 28.11 Package 2 — Owner-Boundary Adjudication, Round 4 (2026-12-01)

**Round objective:** Adjudicate the ownership disputes exposed by the persisted-field inventory against the current owner-approved conceptual contracts. This round freezes only boundaries already supported by explicit project-owner approval; it does not infer field ownership where the contracts remain broad or ambiguous.

**Method / evidence baseline:** Read-only cross-document contract review. No application source, tests, database, schema, migration, CI, build, APK or runtime behavior was changed or executed.

**Reviewed documents and exact blob SHAs on `phase-2-engine-map`:**
- `docs/architecture/DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` — `127d3b605d0faeb9d73c650189ca73eb98a75fef` (DIR-DC-001; status APPROVED — DESIGN BASELINE; §14 records project-owner approval).
- `docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` — `dc241c7732998dca1f04369a2f167cb8726c7e01` (DC-ADM-001; approved architectural principle).
- `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` — `8962271faa5eb7332de4594c0f71b22a98dba146` (detailed admission design; implementation not authorized).
- `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md` — `63607dd390bd85b2a330223032b8c9158876f3c1` (research and requirements alignment; no final dependency/schema selected).
- This register §§9.11–9.12 (E6 approved specification and production reconciliation), §§15.4–15.5 and §25 (E7 ownership and production evidence), §20 (E2 evidence), and §28.10 (source field inventory).

### A. Adjudicated ownership boundaries

| Dispute | Adjudication | Authority and limits |
|---|---|---|
| Document Core vs E7 — logical questions, Parts, marks and semantic order | **RESOLVED. E7 owns** document-scoped Question/Part identity, hierarchy, semantic order, content-block membership/order, question semantics and grade/mark meaning. Core owns Document/Page identity and Page order, and validates graph uniqueness, ownership and references without reimplementing E7 semantics. | DIR-DC-001 §§1–4 and §14. Page placements/fragments are not Questions and cannot replace semantic IDs. |
| E7 vs E1/Page Flow — semantic question vs visible page fragment | **RESOLVED.** E7 owns the logical question and ordered semantic content. E1 owns page-space geometry, placement/interaction and generic visual transforms; Page Flow owns pagination/reflow and page-bound fragments. Fragments refer to semantic owners and may not redefine question identity/order. | DIR-DC-001 §§2–5; E7 §15.5. Page/y-coordinate/fragment index is not canonical question order. |
| E6 vs Core/E7 — assets and references | **RESOLVED. E6 owns** AssetId, asset metadata/bytes, registry/reference tracking, normalized owner-to-asset reference records, resolution and lifecycle. E7 owns the semantic content block and its membership/order; it refers to an E6 AssetId but does not own the asset reference registry. Core validates document graph/reference consistency and consumes E6 validation/attestation; it must not create a second asset registry. | DIR-DC-001 §§1–4; E7 §15.4 and §15.5; E6 §§9.11–9.12. Existing production paths remain filesystem-path based; this is a design boundary, not an implementation claim. |
| E2 vs Core — text meaning/payload vs document structure | **BOUNDARY RESOLVED, FIELD MAPPING PARTLY OPEN.** Core owns document/page identity, aggregate structure, canonical acceptance and document-wide reference integrity. E2 owns text-payload semantics and text-engine behavior: direction/bidi, shaping, typography, editing, caret/selection, text layout/measurement and text payload validity. Core validates the typed payload envelope/version and owner relationships; it does not reimplement text shaping or decide E2 text semantics. | DC-ADM-001 and DIR-DC-001 §4 establish owner-domain validation and Core acceptance; E2 research establishes text-engine concerns. The precise typed text payload and field-by-field settings split are not approved by this round. |

### B. Persisted-field disposition after adjudication

| Source field / family from §28.10 | Round 4 disposition | Status |
|---|---|---|
| `id`, `title`, `createdAt`, `schemaVersion` | Document identity/metadata/schema boundary remains Core. | Boundary resolved; canonical field encoding remains DAC work. |
| `pages` / page order | Core owns stable Page identity and explicit Page order; E1 owns geometry; Page Flow owns generated pagination/fragments. | Boundary resolved; production Page ID is absent and implementation remains open. |
| `ExamElement.id`, `questionGroupId`, `segmentIndex`, `segmentCount` | Do not classify these legacy fields as canonical Question/Part IDs or as approved Fragment IDs without a versioned mapping. Semantic identity belongs to E7; placement/fragment identity belongs to E1/Page Flow. | **OPEN mapping**; current legacy identifiers are ambiguous. |
| `ExamElement.content` for question text | The current string is legacy text content, not proof of a typed E7 content-block graph or a versioned E2 text payload. E7 owns its question membership/order; E2 owns text payload semantics; the adapter relationship must be specified. | Boundary resolved; canonical representation/migration open. |
| Image/PDF-background path strings and `logoPath` | Treat as legacy path references only. Future managed asset identity/reference records belong to E6. Core owns neither file bytes nor a duplicate asset registry. | Boundary resolved; production implementation gap confirmed in §9.12. |
| `subject`, `grade` | E7's approved responsibility includes structured academic identity metadata, while Core owns general document identity/metadata. However, the current contracts do not explicitly classify these exact legacy fields or define whether `grade` is a descriptive label, academic classification ID, or mixed legacy value. Do not infer equivalence with Question/Part marks. | **OPEN exact field ownership and semantics.** |
| `examTitle`, `semester`, `academicYear`, `examTime` | E7 is the likely owner where these encode exam-domain identity/period; Core remains the aggregate/acceptance owner. The exact current fields, their allowed applicability by document type, and their relationship to display labels are not frozen by the reviewed owner-approved contract. | **OPEN exact field mapping.** Preserve source values; do not silently normalize or discard legacy values. |
| `instruction` | Exam instruction meaning is E7-domain content; E2 owns the text payload behavior/representation used to express it. Core retains envelope and graph validation. | Boundary direction established; exact field/payload contract open. |
| `headerLines`, `gradeLabel`, `subjectLabel`, `dateLabel`, `managerName`, `teacherName`, `watermarkOpacity`, `watermarkScale`, `showWatermark` | These are persisted sheet/presentation settings, not automatically Core identity fields. Their owner split among document/template configuration, E2 text styling, E6 branding assets and output/presentation policy is not sufficiently specified in the reviewed approved contracts. | **OPEN by field family**; do not force all settings into E2 or Core. |
| `fontSize`, `isBold`, `isItalic`, `textAlignment` | Existing whole-element style fields are legacy presentation data. E2 owns text style semantics when applied to text; E1 owns placement geometry. Their canonical typed representation and treatment for non-text elements require an adapter contract. | Boundary direction established; field mapping open. |
| `sideLabelLeft`, `sideLabelRight` | Preserve as raw legacy strings. They are not proof of marks, numbering, or E7 grade records. E7 owns future typed question/grade semantics; legacy conversion requires provenance-backed mapping. | **OPEN conversion**; no numeric interpretation permitted. |

### C. Binding rules for the next design pass

1. Apply the approved owner map as the controlling conceptual boundary; do not reopen it merely because the production model is still generic or path-based.
2. Core is the sole final accept/reject authority for the exact immutable candidate. E1–E7 validate their own domains. Persistence commits only the exact Core-admitted candidate. This is not a transfer of owner-domain semantics to Core.
3. E7 content blocks may refer to E6 AssetIds. The semantic block/relation membership and order remain E7; the normalized asset-reference record, AssetId and asset lifecycle remain E6. Avoid duplicate ownership of the same reference record.
4. A Page placement/fragment is not a Question, Part or content block. Reflow may change fragments without changing semantic identity or order.
5. Text direction, shaping, typography, caret/selection and text measurement are E2 concerns. Page coordinate transforms and visual placement remain E1/Page Flow concerns. A rendered string or geometry record is not a substitute for the typed semantic payload.
6. Legacy strings, paths, array positions and fragment metadata must not be promoted to stable semantic IDs or typed grade values without an explicit, deterministic, versioned adapter and adequate provenance.
7. All unresolved fields remain persisted canonical candidates pending DAC-01 field-by-field classification. No default value, current rendering use, or convenient implementation owner is sufficient reason to omit or reinterpret a field.
8. No physical JSON shape, SQLite column, Dart class, API, identifier library, migration algorithm or production implementation is selected by this round.

### D. Round 4 outcome and impact

- **Resolved for design/planning:** Core vs E7 semantic ownership; E7 vs E1/Page Flow semantic-vs-visual separation; E6 asset identity/reference/lifecycle ownership vs E7 content membership and Core integrity; E2 text-domain ownership vs Core document acceptance.
- **Still OPEN:** exact legacy academic-field ownership (`subject`, `grade`, period/title fields); sheet/template/presentation settings split; legacy element/group/segment ID mapping; side-label conversion; typed E2 payload mapping; exact canonical field inventory.
- **Planning impact:** the normalized ownership map is now a usable constraint for decomposing the next conceptual model pass. The OPEN field mappings must remain explicit work items, but they do not justify inventing a competing owner or reopening the already approved top-level boundary.
- **M2-A:** source-inventoried; owner boundary partly adjudicated; **not field-frozen**.
- **M2-C:** remains OPEN pending exact canonical field mapping and owner-specific payload boundaries.
- **M2-D / M2-E:** remain deferred; no unknown-field policy, adapter chain or migration contract is approved here.
- **Package 1:** remains OPEN. **Document Core:** remains OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN.
- **Evidence class:** design/source-document review only. No tests were authored or executed; no CI, build, APK, device, PDF or print evidence was generated.

**Round 4 disposition:** OWNER-APPROVED TOP-LEVEL BOUNDARIES RECONFIRMED; FIELD-LEVEL ADJUDICATION PARTIAL; NO SCHEMA OR IMPLEMENTATION APPROVAL.


## 28.12 Package 2 — Canonical Field Mapping Draft, Round 5 (2026-12-01)

**Round objective:** Convert the source inventory (§28.10) and owner-boundary decisions (§28.11) into a field-by-field canonical mapping draft. Distinguish (a) state that belongs to the canonical document candidate, (b) operational/transport context outside the document fingerprint, and (c) legacy fields whose target mapping is not yet safe to freeze.

**Controlling policy rechecked:**
- DAC-01 remains the approved canonicalization decision: `exam-document-c14n-v1`, RFC 8785 JSON Canonicalization Scheme, and SHA-256 over the exact canonical UTF-8 bytes. The product's canonical field mapping and normalization rules sit above RFC 8785. Current `toMap()/jsonEncode()` output is not the canonical byte contract.
- DAC-02 remains controlling: Persistence owns `DocumentRevision = (generationId, sequence)`; the revision is not a substitute for document content identity. Core binds the expected base revision into the admission context/receipt; Persistence assigns the committed revision.
- DIR-DC-001 owner-approved identity/order rules remain controlling: Core owns Document/Page identity and Page order; E7 owns Question/Part/Content Block identity and semantic order; E6 owns AssetIds and normalized asset-reference records; E1/Page Flow own placements/fragments and pagination/reflow.
- §28.11 adjudicates the top-level E2/E6/E7/Core boundaries but leaves several exact legacy-field mappings open.

**Evidence basis:** Current source inventory and blob SHAs recorded in §28.10, including `exam_document.dart` (`3c66573780d71ad7ac8b9b61fceddb81a7534cd1`), `exam_database.dart` (`5f30513263c4ba2f590436e06f084b65e43f0e5c`) and `backup_service.dart` (`304d595c89871e8f42ba301863e8a103be9b3a55`); DIR-DC-001 (`127d3b605d0faeb9d73c650189ca73eb98a75fef)); DC-ADM-001 (`dc241c7732998dca1f04369a2f167cb8726c7e01)); and Text Engine research (`63607dd390bd85b2a330223032b8c9158876f3c1`). This is documentation/source analysis only. No application code, tests, database, schema, migration, CI, build, APK, device, PDF or print operation was changed or executed.

### A. Canonical boundary: draft rules

1. The canonical candidate represents the complete persisted document state: Core-owned identity/metadata and ordered Pages; E7 semantic entities and explicit semantic order; owner-typed persisted payloads; required E6 asset references; and persisted E1/Page Flow layout/placement state where it is part of the saved candidate.
2. A persisted field that can affect document meaning, validity, rendered output, references or recovery remains a canonical candidate unless an approved owner contract explicitly excludes it. A default value is not an exclusion reason.
3. Canonicalization must use a stable, portable representation. Machine-local filesystem paths and backup-specific inline encodings are not portable identity; canonical content must reference E6-owned stable AssetIds and the approved reference relationship.
4. Persisted geometry and placement are part of the candidate when saved, but their canonical units, origin, numeric precision, finite/range constraints and ordering rules must be declared by E1/Page Flow before field normalization can be frozen.
5. Semantic identity/order is independent of page placement, coordinates, fragment index and displayed numbering. A fragment or placement may refer to a Question/Part/Block; it cannot replace that semantic identity.
6. The canonical field mapping is a product contract above RFC 8785. RFC 8785 defines deterministic JSON canonicalization; it does not decide which product fields exist, their owner, their meaning, or legacy normalization.
7. The mapping below is a **design recommendation for owner review**, not an approved allowlist/denylist, physical JSON shape, or implementation schema.

### B. Proposed field-by-field canonical mapping

| Existing field / target concept | Canonical-candidate treatment | Owner / canonical meaning | Required mapping rule or unresolved item |
|---|---|---|---|
| Document `id` | **INCLUDE** | Core — stable opaque Document ID | Use the Core-issued ID; never derive from title, filename or content. Current SQLite primary key is not proof that the complete DIR identity lifecycle is implemented. |
| Document `title` | **INCLUDE** | Core metadata | Preserve exact authored value under a declared Unicode/string policy. Do not normalize or trim without an approved semantic rule. |
| Document `createdAt` | **INCLUDE** | Core creation metadata | Canonical representation must be a UTC instant at microsecond precision per the recorded DAC mapping rule. Legacy timestamps without an explicit offset need a deterministic compatibility rule; do not guess local timezone. |
| Document `schemaVersion` | **ENVELOPE VERSION DESCRIPTOR** | Core — structural document contract | Must be explicit in the canonical envelope/interpretation context and remain distinct from SQLite DB version, owner payload versions, canonicalization ID and Persistence revision. Exact byte placement is not frozen here. |
| Document `subject` | **INCLUDE CANDIDATE; OWNER OPEN** | Core descriptive metadata or E7 exam-domain metadata | Preserve as a persisted value. Owner must decide whether it is a display label, stable subject classification, or both; do not invent a subject ID. |
| Document `grade` | **INCLUDE CANDIDATE; OWNER OPEN** | Core descriptive class label or E7 academic classification | Preserve source value and distinguish from Question/Part marks. Decide whether it remains free text or maps to a typed catalog reference; no inferred conversion. |
| Page identity | **INCLUDE — TARGET REQUIRED** | Core stable Page ID | Production Page ID is absent. Add only through a separately approved versioned contract; do not use page array index as identity. |
| Page order | **INCLUDE** | Core explicit Page order | Persist explicit stable order independent of Page ID, coordinates or current list position. |
| Page `width`, `height` | **INCLUDE CANDIDATE** | E1 page-space geometry | E1 must declare units, origin/frame, precision, finite/positive constraints and compatibility with existing schema-v1 values before normalization is frozen. |
| Page `isImportedPdf` | **INCLUDE CANDIDATE; SEMANTICS OPEN** | Page behavior and/or PDF-import provenance | Determine whether this flag changes page rendering/behavior or is merely provenance. If provenance only, define its owner and placement in document vs operation context; do not drop it meanwhile. |
| E7 Question / Part / child relationships | **INCLUDE — TARGET REQUIRED** | E7 semantic graph | Stable owner-issued IDs, explicit hierarchy, canonical order, typed question/part semantics and integer non-negative marks under the approved grading rules. These entities are not first-class in the inspected production model. |
| E7 content blocks and order | **INCLUDE — TARGET REQUIRED** | E7 membership/order and block semantics | Persist stable Content Block IDs and heterogeneous order (e.g. text/image interleaving). Image block references point to E6 AssetIds. |
| E7 numbering/display policy | **INCLUDE WHEN PERSISTED AS DOCUMENT STATE** | E7 numbering semantics | Distinguish semantic order from visible numbering. Decide whether visible number is derived or an explicit override; never derive semantic order from displayed number. |
| Element `type` | **INCLUDE AS TYPED DISCRIMINATOR** | Owner payload/type registry | Replace unconstrained generic string interpretation with a declared owner/type and payload-version contract. Unknown type handling is deferred to the compatibility policy. |
| Element `content` | **INCLUDE AFTER OWNER-TYPED DECOMPOSITION** | E2 text, E7 semantic content, other E1–E7 payloads, or E6 references according to type | Do not canonicalize one overloaded string as if all values had the same semantics. Preserve legacy raw values/provenance until deterministic type mapping is approved. |
| Element `x`, `y`, `width`, `height` | **INCLUDE AS PERSISTED PLACEMENT CANDIDATES** | E1/Page Flow | Canonical units, coordinate frame, numeric normalization, bounds, finite checks and placement identity must be supplied by E1. Coordinates never define semantic order. |
| Element `id` | **LEGACY VALUE PRESERVED; TARGET ID OPEN** | Could be legacy element ID, E1 placement/fragment ID, or another owner ID | Do not map one legacy ID to both semantic and visual identities. Require a deterministic versioned adapter and provenance; target IDs are issued by the respective owners. |
| Element `questionGroupId` | **LEGACY RELATIONSHIP CANDIDATE** | Possible E7 question association / legacy fragment grouping | Preserve raw value and source mapping. Do not treat as approved Question ID until uniqueness, ownership and relationship semantics are proven. |
| Element `segmentIndex`, `segmentCount` | **LEGACY FRAGMENT CANDIDATE** | E1/Page Flow fragment ordering | These are not Question order. Determine whether fragments are persisted source state or reproducible layout output. Preserve source values until mapping is approved. |
| Element `fontSize`, `isBold`, `isItalic`, `textAlignment` | **INCLUDE WHEN APPLICABLE TO TEXT PAYLOAD** | E2 text style semantics | Move into a typed/versioned E2 text payload or style representation. Define units, valid ranges, alignment domain and applicability. Do not apply text-only fields indiscriminately to non-text payloads. |
| Element `sideLabelRight`, `sideLabelLeft` | **INCLUDE AS RAW LEGACY CONTENT UNTIL RESOLVED** | E7 grading/legacy question semantics or E2 text | Preserve literal strings. No numeric marks, numbering or grade meaning may be inferred from position or content. |
| Sheet `headerLines` | **INCLUDE** | Persisted document/header content; exact template owner open | Preserve order and literal values. Deserialization's legacy placeholder rewrite must not silently erase source values in a future adapter. |
| Sheet `gradeLabel`, `subjectLabel`, `dateLabel`, `studentNameLabel` | **INCLUDE** | Persisted output-affecting labels; presentation/text owner | Keep distinct from the underlying grade/subject/date/student data. Define E2 text payload/formatting mapping without changing label meaning. |
| Sheet `examTitle` | **INCLUDE; DOMAIN/PRESENTATION SPLIT OPEN** | Could be E7 semantic exam title and/or rendered heading | Decide whether one value serves both roles or whether semantic title and display heading are distinct fields. Preserve the current value. |
| Sheet `semester`, `academicYear`, `examTime` | **INCLUDE CANDIDATE; E7/CORE FIELD MAPPING OPEN** | Likely E7 exam-domain metadata, subject to approved document-type semantics | Preserve exact legacy strings. Current special rewrites (`الأول`, `1448هـ`, `ساعتان` → empty) are lossy and must not be repeated without an explicit adapter decision. |
| Sheet `instruction` | **INCLUDE** | E7 exam instruction meaning; E2 text payload behavior | Preserve authored content and order. E7 owns the instruction's domain role; E2 owns text direction/shaping/style representation. |
| Sheet `managerName`, `teacherName` | **INCLUDE CANDIDATE; OWNER OPEN** | Institutional/domain metadata or presentation text | Preserve literal values; determine whether these are document-specific authored names, reusable institutional metadata or display-only labels. |
| Sheet `logoPath` | **REPLACE PATH WITH E6 REFERENCE IN TARGET MODEL** | E6 AssetId and normalized asset-reference record | A local path is not canonical portable identity. Canonical document stores the stable E6 reference semantics; bytes, metadata and lifecycle remain E6-owned. |
| Sheet `showWatermark`, `watermarkOpacity`, `watermarkScale` | **INCLUDE** | Persisted output-affecting presentation settings; exact E1/template owner open | Define finite/range/scale constraints and output semantics. Do not omit because values equal current defaults. |
| Image/PDF background `content` path | **REPLACE PATH WITH E6 ASSET REFERENCE** | E6 AssetId plus E6-owned reference record; E1/Page Flow placement where applicable | Asset reference identity/order and placement must remain separate. The path-keyed backup Base64 string is transport encoding, not canonical document content. |
| Backup `format`, `version`, `exported_at` | **EXCLUDE FROM DOCUMENT FINGERPRINT** | Backup/container contract | These describe the outer transport package and export operation, not the embedded document's content. Preserve and validate them in the backup-container contract. |
| Operation/import/restore provenance | **OPERATION/RECEIPT CONTEXT BY DEFAULT; FIELD PLACEMENT OPEN IF PERSISTED** | Core coordinates; Persistence/owners supply facts | DIR requires source ID (when present), operation ID, origin/source kind, timestamp and mapping/compatibility version for import/restore/duplicate. Decide which facts are durable document provenance versus per-operation receipt context; do not conflate with document identity. |
| Persistence `generationId`, `sequence` revision | **EXCLUDE FROM DOCUMENT CONTENT FINGERPRINT** | Persistence | Durable concurrency/replacement token; bind expected base revision and commit result in admission/receipt/storage protocol, not as semantic document content. |
| Candidate/admission attempt ID, decision ID, validator/manifest/policy versions | **EXCLUDE FROM DOCUMENT CONTENT FINGERPRINT; BIND TO ADMISSION CONTEXT** | Core admission governance; validator owners | These identify an evaluation/decision context, not the document's authored content. DC-ADM-001 requires the exact candidate, schema/ruleset context and fingerprint to be bound to the decision. |
| SQLite DB version | **EXCLUDE FROM DOCUMENT FINGERPRINT** | Persistence | Physical DB migration domain only. |
| Canonicalization identifier | **FINGERPRINT ALGORITHM CONTEXT, NOT BUSINESS CONTENT** | DAC-01 / trusted Core boundary | Identify which canonical byte rules produced a digest; do not confuse with document schema or payload version. Exact envelope/receipt placement remains part of the canonicalization/admission contract. |

### C. Canonicalization normalization and preservation gates

| Concern | Required rule before mapping can be frozen | Current disposition |
|---|---|---|
| Strings / Unicode | Define whether each field is semantically literal; do not trim, case-fold, rewrite Arabic, normalize tatweel/diacritics or change Unicode normalization form without an approved field-specific rule. | OPEN |
| Timestamps | Convert approved instant fields to UTC with microsecond precision; define interpretation/quarantine of legacy timestamps lacking an offset. | Rule recorded; legacy compatibility OPEN |
| Numbers | Define finite-number policy, precision and canonical numeric normalization for E1 geometry and presentation settings; reject or explicitly handle NaN/infinity/out-of-range values. | E1 contract OPEN |
| Ordered collections | Persist explicit order for Pages, Questions, Parts and content blocks. Preserve header-line order. Define whether any other collection's order is semantic or merely storage order. | Owner rule partly approved; field-level mapping OPEN |
| IDs | Preserve opaque owner-issued identities and namespaces. No ID from array index, coordinates, filename, visible numbering or fragment index. | DIR rule approved; production mapping OPEN |
| Assets | Canonical references use E6 AssetIds and owner-to-asset relationships; local path and backup Base64 wrapper are not canonical identity. | Owner boundary approved; production E6 gap remains |
| Text | Canonical text payload must preserve paragraph/run structure and applicable direction/style semantics under a versioned E2 payload. Do not infer that the existing single string plus whole-element style fields already expresses this contract. | E2 owner boundary established; payload contract OPEN |
| Legacy rewrites/defaults | Preserve original source values and provenance where current deserialization substitutes defaults or empties values. Any normalization must be deterministic, versioned and non-destructive. | Adapter/preservation policy OPEN |
| Unknown fields / future versions | Define reject, preserve opaque extension, or quarantine behavior by version and owner payload. Current deserializers dropping unknown keys are not an approved policy. | Deferred to M2-D |
| Hash verification | Independently regenerate canonical UTF-8 bytes and SHA-256 from the exact admitted immutable candidate; never hash current storage JSON or a mutable object after admission. | DAC-01 approved; implementation/proof not present |

### D. Explicit non-canonical operational context (draft)

The following values are not part of the document's semantic/presentation candidate fingerprint **when they exist solely as operation or storage metadata**: SQLite DB version; Persistence generation/sequence revision; candidate/admission attempt ID; decision/receipt ID; validator and applicability-manifest versions; backup export timestamp and outer backup-container version; and canonicalization algorithm identifier as a business-data field. The relevant version/decision identifiers must still be recorded and bound in their own governing contexts. If any such value is deliberately promoted into persisted document content by a future owner-approved requirement, its classification must be revisited rather than silently assumed.

### E. Unresolved owner decisions and impact

1. **Core/E7:** exact semantics and owner for `subject`, `grade`, `semester`, `academicYear`, `examTime`, and whether `examTitle` is semantic, display-only or dual-purpose.
2. **Core/E2/template:** owner and role for `headerLines`, labels, `managerName`, `teacherName`, and the separation between authored institutional content and presentation labels.
3. **E1/Page Flow:** coordinate units/frame/precision; whether fragments are durable canonical state or derived projections; and the target identity/order for placements.
4. **E2:** exact versioned text payload and style applicability; direction, paragraph/run boundaries, font resolution, line metrics and kashida semantics remain subject to the text contract.
5. **E6:** exact stable AssetId/reference representation and asset-content integrity binding; current production filesystem paths are not a target mapping.
6. **Legacy adapter:** deterministic mapping for `ExamElement.id`, `questionGroupId`, `segmentIndex/count`, side labels, legacy timestamps and the lossy sheet-setting rewrites, with provenance and ambiguity handling.
7. **DAC-01:** final owner-approved canonical field allowlist/denylist and exact canonical envelope byte mapping remain to be signed off; this round does not freeze either.

### F. Round 5 outcome and status

- **Completed:** a field-by-field mapping draft for all currently inventoried Document, SheetSettings, Page, Element, backup and admission/revision fields; a proposed separation between canonical document content and operational/transport context; and normalization/preservation gates.
- **Not approved by this round:** final canonical allowlist/denylist, disputed field ownership, physical JSON shape, schema/class/API, payload encodings, unknown-field policy, adapter/migration behavior, asset-byte hashing policy, coordinate normalization, or production implementation.
- **M2-A:** source inventory complete; field-level owner freeze remains OPEN.
- **M2-B:** version-domain separation drafted; physical envelope representation remains OPEN.
- **M2-C:** canonical field mapping drafted but **NOT OWNER-APPROVED / NOT FROZEN**.
- **M2-D / M2-E:** remain deferred; no unknown-field policy or migration/adapter chain is approved.
- **Package 1:** remains OPEN. **Document Core:** remains OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E remain OPEN.
- **Evidence class:** static source/document review only. No tests authored or executed; no CI, build, APK, runtime, backup/restore, physical Android, PDF or print evidence was generated.
- **Change boundary:** documentation-only. `schema v1`, production model, database, templates, migrations and application behavior remain unchanged.

**Round 5 disposition:** CANONICAL FIELD MAPPING DRAFTED; OPERATIONAL/CONTENT BOUNDARY PROPOSED; OWNER SIGN-OFF AND LEGACY MAPPING STILL REQUIRED. NO SCHEMA OR IMPLEMENTATION APPROVAL.


---

# 46. Document Core — clarification of the 38-family / 44-criterion count (2026-12-01)

The 44 count is now resolved on the criterion side: the existing Document Core crosswalk in PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §37 covers **14 DC-L1 criteria + 20 DC-L2 criteria + 10 DC-L3 proposal domains = 44**. This is a mixed-status inventory; the ten L3 domains are expressly proposal-only, and the L1/L2 criteria do not all represent approved Core-owned deliverables.

The existing crosswalk maps these 44 criterion IDs to original requirement authority, owner boundaries, source/test observations and evidence disposition. It does **not** map 38 named contract families to the criteria.

No complete, named 38-family source list was identified in the inspected controlling records. The 38-to-44 mapping therefore remains **NOT ESTABLISHED**. Do not infer contract families from section numbers, test IDs, C-L2-A…E gates, or DC-L1/L2/L3 criterion IDs.

**Bounded next action:** locate the authoritative source of the 38-family inventory only if doing so can materially change the requirement-to-contract-to-owner crosswalk. If the source is unavailable but implementation scope, ownership and dependencies remain reliable from approved sources, record the historical count as a bounded traceability limitation under §27.5 and stop pursuing it.

**Disposition unchanged:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. Documentation-only; no implementation or test evidence is claimed.


---

# 47. Final disposition — 38 contract-family count vs 44 criteria (2026-12-01)

The 44 Document Core criteria are verified as 14 L1 + 20 L2 + 10 L3 proposal-only domains, already crosswalked in `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` §37. The crosswalk records authority/approval, accountable owner boundaries, source/test observations and evidence state; §§29–32 retain source trace and §38 audits the five proposed Core L2 gates against shared-system and E1–E7 ownership.

No complete authoritative list naming all 38 contract families was located in the inspected controlling records. The historical count is therefore **UNVERIFIED / SOURCE NOT LOCATED**; the 38-to-44 mapping is **NOT ESTABLISHED**. Do not infer 38 families from criteria, section numbers, tests or gate IDs.

Applying the approved bounded stop rule, this is a **closed investigation with a recorded traceability limitation**, not 38 missing implementation tasks. Do not open another search round or Round 9 unless a newly surfaced authoritative artifact materially changes scope, contract, owner, dependency, sequencing or acceptance.

Document Core technical status is unchanged: OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN. No new approval or implementation/test evidence is implied.


# 48. Final bounded inventory — Document Core audit stopping work (2026-12-01)

The detailed residual checklist is recorded in PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md §70. The remaining audit-only deliverable is a single consolidated implementation-definition/dependency matrix. For every material work package it must record: (1) authoritative source, approval state and level; (2) behavior/invariant/contract/hand-off; (3) one accountable owner and consumers; (4) source-supported production gap; (5) prerequisites and parallelization; (6) implementation boundary and later acceptance evidence; and (7) material unresolved owner decisions or an explicit deferral.

The matrix must preserve the L1 minimum foundation, L2 cross-owner integration, and L3 proposal-only separation; distinguish Core-owned admission/graph/serialization responsibilities from E1–E7 and shared-system dependencies; and carry forward the lifecycle/FR-01…FR-23 map without reopening it.

Already bounded: requirement authority and v1.2 provenance; conceptual ownership; DC-ADM-001; DAC-DC-001 and approved DAC-03…07 design policies; DIR-DC-001 conceptual baseline; 44-criterion crosswalk; 38-family traceability limitation; lifecycle and failure/recovery roadmap mapping; C-L2-A…E scope boundaries. No Round 9 or further broad source-discovery pass.

Deferred to separately authorized design/implementation/verification gates: owner validator contracts and attestations; concrete receipt/API and Persistence verification; E1/E2–E7 technical integrations; E6 production asset/catalog evidence; physical schema/ID/order choices; migration adapters and authentic legacy corpus; production no-bypass implementation proof; executed tests/CI/device/PDF/print evidence. The thirteen OER requests remain PREPARED — NOT ISSUED.

**Target audit status:** AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT, once §70's seven-field matrix is consolidated and verified. This is not Document Core technical closure: OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE; C-L2-A…E OPEN; Command & History on PHASE HOLD. Documentation-only; no implementation or verification authorized.


# 49. Document Core final implementation-definition matrix — audit stopping point achieved (2026-12-01)

**Controlling artifact:** PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md

The final matrix consolidates eight accountable work packages, DC-PLAN-01…08, with all seven execution-definition fields: authoritative source/approval/level; required behavior/contract; single accountable lead and consumers; source-supported production gap; prerequisites and parallelization; implementation boundary and later acceptance evidence; and unresolved decisions with impact and resolution gate.

It preserves L1/L2/L3 separation, the Core versus E1–E7/shared-system ownership split, the v1.2 authority statuses, the 44-criterion crosswalk, C-L2-A…E scope boundaries, lifecycle and FR-01…FR-23 roadmap maps, DAC/DIR approvals and Package 1/2 design findings. It does not reopen the bounded 38-family investigation or request another Core audit round.

**Stopping test: SATISFIED.** The material implementation breakdown, owner boundaries, source-backed gaps, dependencies, parallelization and later acceptance methods are sufficiently defined for execution planning. Remaining exact field/API/validator/migration decisions are assigned to their owner design gates; missing tests, CI, device/PDF/print and authentic historical samples remain later verification/acceptance obligations.

**Audit disposition: AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT.**

**Technical status remains:** Document Core OPEN; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN — SCOPE BOUNDARY ONLY; Command & History PHASE HOLD. No contract beyond the recorded design baselines is newly approved. No implementation or verification is claimed or authorized.


---

# 50. Governing architectural standard — Future Expansion Without Core Rebuild (OWNER-APPROVED — 2026-12-02)

**Decision status: APPROVED.** The owner approves **Future Expansion Without Core Rebuild** as a governing architectural standard for E1–E7 and their shared-system integration boundaries.

## 50.1 Purpose

The current release must remain a focused exam editor. Its architecture must nevertheless accommodate the known, explicitly identified post-release capabilities without requiring a foundational rewrite of an engine, replacement of its canonical data model, destructive migration of existing user content, or redesign of shared-system ownership boundaries.

This is a forward-compatibility requirement, not authorization to implement deferred features now. It does not promise that unknown future requirements can never require internal redesign; it requires that known and foreseeable extensions are not needlessly blocked by current decisions.

## 50.2 Mandatory design rules

1. **Stable identity:** persistent entities and cross-engine references use stable, owner-controlled identities. Identity must not depend on array position, visible numbering, coordinates, filenames, or transient UI state.
2. **Versioned evolution:** persisted payloads, schemas, serialized engine content, and cross-engine contracts have explicit versioning and a defined compatibility/migration policy. Unknown or newer data must not be silently discarded or rewritten to defaults.
3. **Explicit extension points:** known future domains and content variants are introduced through declared, testable extension points or adapters rather than scattered engine-specific conditionals.
4. **Ownership preservation:** each engine remains authoritative for its own semantics. Shared systems coordinate lifecycle, document acceptance, persistence, assets, page flow and output through explicit contracts; no engine bypasses those authorities.
5. **Semantic/rendering separation:** canonical authored meaning and source data remain distinguishable from derived layout, preview, rendering, viewport, export and other transient state.
6. **Non-destructive evolution:** adding a capability must preserve existing documents, assets, references, ordering and user-authored source. Migration must be deterministic, recoverable, versioned and testable.
7. **Offline and lifecycle continuity:** future connected, subscription-based or service-backed capabilities must not make core authoring, access to owned data, or recovery dependent on an active subscription or network connection unless a separately approved product decision explicitly defines otherwise.
8. **Bounded implementation:** establish only the minimum architectural foundation justified by identified future requirements. Do not add speculative abstractions, ship inactive UI, select vendors prematurely, or implement deferred product functionality as part of this standard.
9. **Evidence, not assertion:** each material extension point must have an architecture test, contract test, schema/serialization test or migration test appropriate to its risk. A design note alone is not proof that extension is possible.

## 50.3 Required application to E1–E7

For each engine, a separate future-compatibility assessment must record:

- the known future capability and its source/approval status;
- whether it is a committed requirement, an approved deferral, a candidate, or an unapproved idea;
- the engine and shared-system owners affected;
- the minimum foundation required now, with the exact contract/data-model/identity/versioning implications;
- the functionality explicitly deferred and its planned delivery phase or approval gate;
- compatibility risks to existing documents and assets;
- the architecture or migration tests that demonstrate the extension path;
- any unresolved decision that genuinely blocks freezing the affected contract.

The assessment must cover cross-engine consequences, not only the engine named by a feature. A capability may require coordinated contracts across E1–E7, Document Core, Command & History, Persistence, Page Flow, Assets and PDF & Print.

## 50.4 Known future scope and treatment

Known future capabilities already recorded in this register and related owner-approved project decisions are inputs to the assessment. Examples include, without changing their existing approval status:

- advanced page/canvas interactions and large-document handling;
- richer text spans and formatting, including approved character/span enlargement;
- additional mathematical domains and future computation/rendering adapters;
- the non-operational 3D architectural foundation, with operational 3D remaining post-launch and separately approved;
- specialized chemistry editors, advanced scientific capabilities and later curriculum expansion;
- larger asset collections, lifecycle/recovery and media-heavy documents;
- future question/content types, cloud question-bank capabilities, collaboration, analytics and other separately approved product extensions;
- a possible future AI-assistant capability outside the seven-engine count, whose provider, commercial and operational design remains subject to separate approval.

This list is an assessment input, not a blanket approval of the listed features. Existing exclusions, phase assignments, owner approvals and candidate-only classifications remain controlling.

## 50.5 Relationship to the approved engine audit

This standard does **not** reopen or alter the functional audit of E1–E7, their approved responsibilities, their L1/L2/L3 boundaries, acceptance criteria, dependencies, or the established seven-engine count. It is a distinct architecture-compatibility check against known future requirements.

Any proposed change to an already approved engine boundary or contract must be isolated, supported by a demonstrated incompatibility, and submitted for owner approval before the controlling specification is changed. The standard must not be used as a reason to silently expand release-one scope or to move deferred functionality into an earlier phase.

## 50.6 Required deliverable and exit conditions

The required consolidated **Future Compatibility Matrix (E1–E7)** has been authored as the separate artifact `PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md`. It records requirement classification, engine/shared-system ownership, minimum Phase 2 foundations, deferred delivery gates, compatibility risks and proposed architecture verification cases. Its initial disposition is MATRIX AUTHORED — OWNER REVIEW / REQUIREMENT TRACEABILITY AND CONTRACT DETAIL REMAIN OPEN; it does not change engine levels or authorize implementation.

The matrix is acceptable when:

- every known, material future capability in scope has been classified;
- no current engine or shared-system contract unnecessarily blocks those capabilities;
- required foundations are assigned to the correct Phase 2 work package;
- deferred implementation is explicitly kept out of the current release;
- data compatibility, migration, recovery and ownership risks have a disposition;
- architecture tests are defined for the critical extension points;
- unresolved owner decisions are visible rather than silently assumed.

**Implementation boundary:** documentation, contract design and justified architecture tests may be completed in Phase 2. Deferred product functionality remains assigned to its existing phase or a separate owner-approved plan. No production feature implementation is authorized by this standard alone.

**Final rule:** build the extension foundations now where the known requirements justify them; implement the extensions only when their approved roadmap stage arrives. The objective is to avoid a foundational engine rebuild, not to prohibit all future internal refactoring.


---

# 54. Current seven-engine functional-audit status reconciliation — 2026-12-02

**Purpose:** Establish one current, owner-aligned status view after the subsequent E1–E4 reviews and approvals and the specification-audit closures of E5 and E6. This section controls the current functional-specification/audit status wherever older dated snapshots in this register conflict with it.

## 54.1 Current disposition

| Engine | Current specification / functional-audit state | Approval boundary | What remains open |
|---|---|---|---|
| E1 — Page & Canvas | **READY — owner-reviewed and approved baseline** | Preserve the accepted three-level specification. This reconciliation does not edit, redesign or reopen E1. | Production implementation/integration and the separately required test, Android, PDF and print evidence. |
| E2 — Text | **READY — owner-reviewed and approved baseline** | Preserve the accepted three-level specification. This reconciliation does not edit, redesign or reopen E2. | Production implementation/integration and the separately required text/RTL, Android, PDF and print evidence. |
| E3 — Mathematics & Matrix | **READY — owner-reviewed and approved three-level baseline** | Preserve the accepted scope and level boundaries. CAS/library selection remains deferred to technology evaluation; this status update does not select a technology. | Integrated production authoring/model lifecycle, matrix behavior, renderer/output integration and the separately required execution/device/PDF evidence. |
| E4 — Geometry | **READY — owner-reviewed and approved three-level baseline** | Preserve the accepted scope, exclusions and level boundaries. | Integrated production geometry behavior and the separately required test, Android, PDF and print evidence. |
| E5 — Chemistry | **CLOSED — functional/specification audit (2026-11-30)** | The controlling closure and traceability record remains §8.14.9, read with §8.0 and the subsequent reconciliation entries. | Implementation, curriculum coverage, technology evaluation, executable tests, CI, Android/device, PDF/print and production acceptance. |
| E6 — Assets | **CLOSED — functional/specification audit (2026-11-30)** | The owner-approved L1/L2/L3 specification and closure record remain in §9.11 and its closure/traceability entries. | Production AssetId registry/lifecycle, path-based migration, managed import, retention/deletion, backup/restore integrity, executable tests and runtime acceptance. |
| E7 — Exam & Question | **CLOSED — functional/specification audit (2026-12-02)** | Closure is established by the explicit owner decision in §55. Existing approved requirements and detailed audit decisions remain preserved; no scope is silently expanded. | Production implementation, executable tests, CI, integration and user-facing Android/device/PDF/print acceptance remain separate open gates. |

## 54.2 Required distinction: specification status is not implementation status

1. **E1–E4:** “READY” means their reviewed specification baselines and three-level definitions are to be treated as accepted and preserved. It does not mean their production implementations or runtime acceptance are complete.
2. **E5–E6:** “CLOSED” means only that their functional/specification audits are closed. It does not close implementation, test execution, CI, curriculum/device/output or release-acceptance gates.
3. **E7:** remains the only engine whose detailed functional audit and final level allocation remain open. Its already owner-approved product requirements are not to be treated as unapproved merely because the audit remains open.
4. Across all seven engines, source inspection, authored test definitions, executed tests, CI verification and user-facing acceptance remain distinct evidence classes under §16. No historical CI result or PoC is promoted into current production acceptance by this status reconciliation.

## 54.3 Preservation and supersession rules

- This section supersedes earlier **current-status labels** that described E1–E4 as preliminary, proposed or awaiting owner approval, including the dated roadmap snapshot in §38 and the initial status row in §3 before this update.
- The detailed E1–E4 sections and their accepted scope, levels, criteria, dependencies and decisions are preserved without rewriting them in this update. Their older OPEN/proposed wording is historical status text, not authority to reopen or alter the approved baselines.
- E5 and E6 closure records remain controlling; no E5/E6 scope or level is reopened.
- E7 functional/specification audit is closed by explicit owner decision (§55); implementation and acceptance remain separate gates.
- The five shared systems remain a separate mandatory audit track. Their status is not inferred from the engine statuses, and this entry does not close or reclassify any shared system.
- This is a documentation/status reconciliation only. It does not authorize production implementation, schema migration, dependency adoption, test authoring/execution, CI, APK builds or runtime/device/PDF/print acceptance.

**Current engine-level conclusion:** E1–E4 are READY and preserved; E5–E7 are CLOSED at functional/specification-audit level. Implementation and acceptance evidence remain separate gates for every engine.


---

# 55. Owner-declared E7 functional/specification audit closure — 2026-12-02

**Owner decision: CLOSED.** The owner explicitly confirmed that the E7 — Exam & Question Engine functional audit is closed. This section records that decision as the controlling current disposition and supersedes earlier OPEN/DRAFT audit-status wording in §§3, 10 and 15.11 and the earlier E7 status in §54.

## 55.1 Closure scope

- E7's **functional/specification audit is CLOSED** as of 2026-12-02.
- Preserve the detailed E7 audit material in §15 and the owner-approved product requirements in §13. This status correction does not delete, rewrite or reopen those decisions.
- Preserve E7's scope and ownership boundaries as recorded. No additional feature, schema, dependency, implementation sequence or technology decision is introduced by this closure entry.
- Earlier OPEN/DRAFT wording in §10 and §15.11 is historical and superseded for current audit status.

## 55.2 Separate implementation and evidence gates

Closing the functional/specification audit does **not** claim or imply that:
- E7 production implementation or cross-engine integration is complete;
- executable tests have been authored or executed, or that CI has passed;
- Android/device behavior, PDF/print fidelity or release acceptance has been verified;
- any unrecorded technical choice, schema migration or production implementation is authorized.

Those matters remain governed by their respective implementation, verification and owner-authorization gates. Evidence must continue to be recorded using the classifications in §16.

## 55.3 Current engine audit disposition

- E1–E4: READY; preserve their accepted specification baselines.
- E5–E7: functional/specification audits CLOSED.
- Implementation and production acceptance remain separate from functional/specification audit closure for all engines.
- The five shared systems remain a separate mandatory audit track and are not closed by this decision.

**Authority:** Explicit owner decision, 2026-12-02. Documentation/status reconciliation only; no code, schema, test, CI, build or runtime behavior was changed.
