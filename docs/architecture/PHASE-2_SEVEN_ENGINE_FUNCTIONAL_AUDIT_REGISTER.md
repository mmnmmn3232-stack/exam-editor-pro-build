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
| E2 — Text | Detailed audit and three owner decisions recorded; evidence closure pending | Proposed | Proposed | Proposed for Phase 3 | PoC execution, Android editing/IME, PDF parity and print evidence remain outstanding; technical choices remain open |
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
- Three-level functional decomposition: remains a proposed audit classification pending any separate approval.
- Production engine/package/schema implementation: not authorized by these decisions alone.
- E2 audit closure: **OPEN** until the required evidence is executed, reviewed and recorded, and the remaining scope/technical issues are resolved or explicitly dispositioned.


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
| E2 audit | Added E2 responsibilities, three proposed capability levels, acceptance tests, cross-engine boundaries, requirement statuses, evidence limitations and the Phase 2 scope warning. |
| E2 owner decisions | Recorded owner approval of the conceptual TextBlock/TextRun model, eleven mandatory PoC capabilities, and Flutter/PDF comparison policy with tolerances deferred until measured evidence; added an execution ledger, explicit non-evidence status, remaining open decisions and E2 closure conditions. |
