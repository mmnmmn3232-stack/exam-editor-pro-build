# Exam Editor Pro — Implementation Schedule & Non-Skippable Gates

**Status:** Approved planning baseline  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Branch:** `phase-2-engine-map`  
**Scope:** Phase 2 planning commitments and the implementation sequence that follows it.

## 1. Binding decisions

1. Flutter/Dart remains the application's foundation and owns application flow, exam data, persistence, assets, and final document output.
2. WebView is strictly limited to the specialist editors inside:
   - **E3 — Math & Matrix**
   - **E5 — Chemistry**
3. WebView must not participate in any other engine or application function. It must not become the source of truth for exam data, persistence, page composition, or final PDF generation.
4. HTML/CSS/JavaScript are supporting technologies used only inside those approved WebView editors. They are not an independent application layer.
5. A WebView/library integration is conditional on a successful proof of concept, offline operation, acceptable Android performance and memory use, data round-tripping, export fidelity, maintainability, and commercial licensing. If a candidate fails, evaluate a suitable alternative; do not silently drop the required editor capability.
6. Java/Kotlin native bridge work is deferred. Add it only when a concrete Android-native requirement cannot be met adequately through Flutter or an existing plugin.
7. **The approved header and grading layout are locked.** Their visual design, dimensions, arrangement, typography, spacing, colors, and structure must not be redesigned, replaced, or altered without the user's prior explicit permission. Data binding, calculations, rendering correctness, and print fidelity are allowed only while preserving the approved appearance exactly.

## 2. When each work package is scheduled

### Gate A — Current work: Phase 2 (seven-engine architecture and specifications)

Complete this work before starting Phase 3:

- Finalize the seven engine responsibilities, contracts, data ownership, and integration boundaries.
- Specify E3's mathematical content model and its boundary for a possible WebView-based editor.
- Specify E5's chemical structure model and its boundary for a possible WebView-based editor.
- Record how structured editor results cross into Flutter-owned exam data.
- Define offline asset packaging, lifecycle, error handling, and version compatibility requirements for embedded editors.
- Keep PDF/print output independent of WebView.
- Preserve the approved header and grading layout as immutable constraints in all relevant specifications.

**Important:** During Phase 2, define and verify the architecture and integration contracts. Do not let WebView implementation distract from or delay completion of the seven-engine Phase 2 deliverables.

**Phase 2 exit condition:** The complete Phase 2 documentation set is finished and reviewed. Phase 3 must not begin before this condition is met.

### Gate B — After Phase 2: implement Flutter-native capabilities incrementally

Once the responsible engine's contracts are stable, implement and test its features. These are not to be postponed until every other engine is implemented.

| Work package | Owner | Required implementation |
|---|---|---|
| Question authoring | E7 — Exam & Question | Multiple-choice, true/false, fill-in-the-blank, essay, and short-answer questions; editing, copying, moving, and reuse |
| Numbering and hierarchy | E7 + E1 | Dynamic question and sub-question numbering; correct renumbering after insertion, deletion, or reordering |
| Marks and totals | E7 | Marks per question/sub-question; automatic totals and validation; display through the existing approved grading layout without changing its appearance |
| Multi-version exams | E7 | Generate A/B/C and further versions; configurable question/option shuffling; stable generation seed or saved permutation; preserve question-child, asset, mark, and answer-key relationships |
| Page composition | E1 — Page & Canvas | Page size, margins, pagination, spacing, page breaks, overflow handling, and print preview, while preserving the locked header and grading layout |
| Answer spaces | E1 + E2 | Adjustable answer area and writing lines only in permitted content areas; no redesign of the locked template |
| Geometry editor | E4 — Geometry | Editable points, lines, shapes, axes, angles, labels, selection, transforms, zoom, and vector/SVG export |
| Assets and images | E6 — Assets | Import, validate, persist, identify, reuse, and restore images and other exam assets; preserve references through duplication and version generation |
| Arabic text | E2 — Arabic Text | RTL/Bidi correctness, shaping, line measurement, mixed Arabic/Latin/math content, and stable line wrapping |
| Editing reliability | Relevant engines + shared application layer | Autosave, recovery after interruption, undo/redo, validation, and safe editing operations |
| Question library | E7 + persistence layer | Reusable question storage, retrieval, duplication, and controlled insertion |
| Pre-export validation | E7 + E1 + specialist engines | Detect empty/incomplete questions, invalid marks/totals, missing assets, and other export-blocking defects |

### Gate C — Specialist WebView editors (only E3 and E5)

These integrations are scheduled **after Phase 2 has closed and after each engine's data/integration contract is stable**. They can proceed independently of one another; neither needs to block Flutter-native work in other engines.

#### E3 — Math & Matrix

- Evaluate MathLive as an interactive equation editor and KaTeX as a rendering candidate; confirm the final roles through proof of concept.
- Support Arabic mathematical symbols and RTL mixed-content behavior, Hindi/Arabic-Indic and Western digits as specified, fractions, roots, powers, matrices, and required advanced notation.
- Store a structured, editable mathematical representation; do not make a screenshot or raster image the canonical equation data.
- Verify round-trip editing, embedding in Arabic questions, line measurement, offline operation, Android performance, and PDF fidelity.
- Keep the WebView boundary inside E3 only.

#### E5 — Chemistry

- Evaluate JSME or another suitable specialist editor through proof of concept.
- Support atoms, bonds, rings, substituents, functional groups, and the required organic structures.
- Store structured, editable chemical data; SVG or another rendered image is an output, not the sole canonical representation.
- Verify round-trip editing, offline operation, Android performance, asset handling, and PDF fidelity.
- Keep the WebView boundary inside E5 only.

**Non-skippable rule:** E3's math editor and E5's chemistry editor are required product capabilities. The use of a particular WebView library is conditional; the capability itself is not optional. A failed library evaluation requires an alternative implementation decision, not omission of the feature.

### Gate D — PDF, print, and final integration

Build and validate the independent output pipeline once the shared data models and page-layout contracts are stable. Start foundational output work as soon as those dependencies are ready; do not wait unnecessarily for unrelated editor polish.

Required capabilities:

- Offline A4 PDF generation with explicit page dimensions and margins.
- Correct Arabic shaping, RTL/Bidi ordering, line wrapping, and mixed-script text.
- Accurate placement and rendering of math, matrices, chemistry structures, geometry/SVG, and images.
- Predictable pagination, answer areas, and page-break behavior.
- Font availability/embedding strategy and consistent output across supported Android devices.
- Print preview and final export validation.
- No dependency on WebView for final PDF generation.

## 3. Mandatory completion gates — no silent skipping

A work package may be marked complete only when all of the following are true:

1. Its specified functionality is implemented, not merely represented by a placeholder or architectural skeleton.
2. Its acceptance tests pass, including relevant edge cases and regression tests.
3. Its data survives save, close/reopen, and recovery flows where applicable.
4. Its output is verified in the actual exam preview and/or generated PDF where applicable.
5. Its integration with dependent engines is tested.
6. Known limitations, risks, and evidence are documented in the repository.

Do not:
- mark a feature complete because its parent engine exists;
- skip a work package because another technology/library was not selected;
- move to release readiness while required capabilities remain unimplemented or unverified;
- replace implementation evidence with a planning statement;
- alter the approved header or grading layout without explicit user permission.

Maintain a visible checklist/status for every work package in subsequent phase tracking documents. Any change to this approved sequence or removal of a required capability requires an explicit user decision recorded in the repository.

## 4. High-level sequence

1. **Now:** finish Phase 2 seven-engine research, specifications, and integration contracts.
2. **After Phase 2 closure:** begin Flutter-native implementation incrementally as each engine is ready.
3. **After E3/E5 contracts stabilize:** run separate math and chemistry editor proofs of concept, then integrate the selected solutions inside those engines only.
4. **As data and layout contracts stabilize:** implement and verify the independent PDF/print pipeline.
5. **Before release:** close every required work package and pass end-to-end regression and print-output verification.

This schedule is a binding implementation-tracking baseline. It does not claim that the listed features or integrations are already implemented.


## Plan update — legacy requirements levels and Phase 3 scope (2026-11-21)

### Level 1 — Phase 2: Legacy Architectural Impact Review (mandatory before Phase 2 closure)
This is a focused architecture review of the known legacy application and teacher-requested requirements, not the full legacy parity audit and not feature implementation. Review the existing legacy audit and requirement records; do not restart the inventory. Map each known requirement to the seven engine contracts, shared Document Core/schema, persistence and asset lifecycle, page/layout, PDF/print, validation, test strategy, and Future-Proof Architecture. Identify requirements that affect ownership, data structures, interfaces, rendering, storage, or integration; record decisions, gaps, and follow-up work. Phase 2 cannot close until this Level 1 review is complete and its findings are incorporated or explicitly dispositioned.


### Level 2 — Phase 3: Functional Implementation, Legacy Parity & Teacher Workflow Acceptance
This is the full feature-level audit, implementation, parity verification, and acceptance-testing level. It starts only after Phase 2 is formally closed. Refresh the legacy inventory where needed, implement required capabilities or approved improved equivalents, and close the feature-by-feature traceability matrix with evidence. Do not repeat Level 1 as a separate architecture exercise unless a new finding warrants it.


### Teacher-requested exam workflow requirements — explicitly tracked in Level 2
- Question types: multiple choice, true/false, fill-in-the-blank, essay/long-answer, short-answer, and multi-part questions.
- Question/part hierarchy, automatic numbering and renumbering after insertion, deletion, copying, moving, or reordering.
- Per-question and per-subquestion marks; automatic totals; integer-only mark validation; pre-export checks for missing/invalid marks and incomplete questions.
- Reusable question library; save, search/retrieve, duplicate, copy, move, and insert questions without losing their content, marks, or asset references.
- Multiple exam forms (A/B/C and extensible): configurable question and option shuffle; stable/reproducible seed or saved permutation; preserve subquestion, marks, images/assets, and relationships; generate a form-specific answer key.
- Rich authoring support required by exam content: Arabic RTL/Bidi and mixed scripts, math/matrices, chemistry, geometry, images/assets, page composition, answer areas, and reliable PDF/print output.
- Editing safety and reliability: autosave, recovery after interruption, Undo/Redo, offline editing, validation, save/reopen integrity, and failure/cancellation safety.
- Preserve the approved header and grading layout exactly. Grade input/automation must work within the locked design; no redesign or replacement.

The teacher-requested list is now an explicit Level 2 tracking set. Existing schedule entries may cover some items, but listing or planning them is not evidence of implementation or acceptance. Future school-management modules remain future scope and are not part of Level 2 exam-editor parity.



### Teacher-requested details — explicit acceptance items (2026-11-21)
- **Image edit mode and lock:** provide a dedicated image-editing mode to resize and reposition an image inside its question field; exit/confirm the mode and return to text editing with the image locked against accidental touch/movement. Re-enter image editing only through an explicit action. This is a required interaction-state contract, not merely an image transform feature.
- **Move/reorder complete questions:** move or swap question entities while preserving all attached content and relationships (text, formatting, images/assets, math/matrix, child parts, options, marks). Renumber from canonical question order. Automatically synchronize question-number capsules, mark capsules, and the score grid. Totals recalculate as appropriate. No orphaned content or references.
- **Inline character/span sizing:** support selecting an individual character or text span (e.g., the letter ع in “ما اسم الحرف؟”) and enlarging it independently while the rest of the question remains at normal size; persist and reopen correctly. Intended use includes early-grade letter-identification questions. The user has confirmed the intended phrase is “أسئلة الصفوف الدنيا”; this character/span enlargement is specifically required for early-grade question authoring.
- **Multi-page total exam score:** current known behavior shows a total on a single-page exam, but on multi-page exams each page exposes only its page subtotal. The final page must provide a clearly visible total for the whole exam, not merely that page's subtotal.
  - **Preferred proposal (user leaning; not yet approved for template changes):** on the final page only, repurpose the penultimate score-grid cell (normally question 14 on page 2 or question 21 on page 3, according to the final page's question capacity) by removing its “question” label and moving the “total” label into that cell. The final cell is reserved for the overall exam total/grade. This avoids introducing a new circle/line field below the grid and is considered less disruptive to the approved layout.
  - **Alternative considered:** add a circle crossed by a line below the grid, with an upper blank area for the teacher to write the student's earned grade and a lower field showing the exam total (e.g., 70). This was rejected as less suitable because it distorts the approved template.
  - **Status:** this is a proposed behavior/layout change, not authorization to alter the locked template. Before implementation, confirm explicit approval and verify the grid-cell semantics, question capacity, page-count rules, grade-entry behavior, and PDF/print consistency. Do not change the approved header or score-grid geometry without explicit approval.


## Update — approved final-page total behavior for multi-page exams (2026-11-21)
- **Explicitly approved by the user:** when an exam spans more than one page, remove the final question slot on the last page and repurpose that slot as the overall exam total label; reserve the final score-grid cell for the overall exam total value. The exact Arabic label (“الدرجة الكاملة” vs “الدرجة النهائية” or another wording) remains undecided and must be chosen later.
- Question distribution baseline: page 1 Q1–Q7; page 2 Q8–Q14; page 3 Q15–Q21. On a two-page exam, final page Q14 is removed and its slot becomes the total label; on a three-page exam, final page Q21 is removed and its slot becomes the total label. The second-to-last score-grid cell on the final page carries “المجموع”; the last cell carries the overall exam total value.
- This is final behavior, not merely a proposal. The user explicitly approved this limited template change. It applies **only when page count is greater than one**. A single-page exam must retain the original template, all seven question slots, and its existing total behavior without any alteration.
- Do not add the previously considered circle/line below the grid. Preserve page 1 and any non-final pages. Verify capacity, numbering, marks, totals, and PDF/print consistency during implementation. The exact total-label wording remains pending; no other template redesign is authorized.


## Update — Phase 2 architectural preparation and Phase 2.5 (2026-11-21)

### Deferred requirements registered now — implementation remains scheduled
These approved requirements must be considered during Phase 2 architecture, schema, engine-contract, pagination, persistence, and output reviews so their later implementation does not force expensive core changes:

- **Multi-page exam overall total:** only when the exam has more than one page, replace the final question slot on the last page (Q14 for a two-page exam; Q21 for a three-page exam under the current 7-question/page layout) with the overall-total label. The penultimate score-grid cell is labeled “المجموع”; the final cell shows the exam total value. Single-page exams retain the original template and behavior. The exact Arabic wording for the total label remains undecided. No extra circle/line below the grid. This approved behavior must not change the locked template geometry or styling beyond the explicitly approved slot/cell semantics.
- **Inline character/span sizing for early-grade questions:** E2 must eventually support independently sizing a selected character or text span, preserving Arabic RTL/Bidi, line wrapping, mixed text, and save/reopen fidelity. It is a text-run/model capability, not a visual workaround. Implementation is deferred to its scheduled work package.

Phase 2 must verify architectural compatibility and document required data/contract accommodations; it must not prematurely implement these features.


### Phase 2.5 — Application feature consolidation and scope review (new)
Phase 2.5 is a planned checkpoint **after Phase 2 is formally closed and before Phase 3 implementation begins**. It is not a reason to start Phase 3 early.

Its purpose is to consolidate and review the additional application features identified from YouTube/reference material and other approved product inputs, which were previously left ambiguously between Phase 2 and Phase 3. These features are assigned to Phase 2.5 for explicit scope, acceptance criteria, dependency/engine ownership, architecture impact, implementation order, and test/verification planning.

The YouTube-derived feature inventory has not been recovered in the current continuity context. Do not invent or infer its items. Retrieve/reconstruct that list from the source/reference material when available, then record each feature individually in the Phase 2.5 scope and traceability list.

**Phase 2.5 exit gate:** the feature inventory is reviewed and categorized; each item has a responsible engine/system, dependency and architectural impact, implementation priority/sequence, acceptance criteria, and verification plan; necessary architectural prerequisites are incorporated into the Phase 2 foundation or documented follow-up; and the Phase 3 implementation plan is updated. Phase 3 starts only after Phase 2 closure and Phase 2.5 review/exit.

### Updated phase sequence
1. Phase 2 — complete seven-engine research, contracts, shared architecture, and required future-feature compatibility review.
2. Phase 2.5 — consolidate and formally scope YouTube/reference-derived and additional approved application features; resolve sequencing, dependencies, and acceptance plans.
3. Phase 3 — implement the approved feature backlog incrementally under the updated plan; no implementation is implied by this documentation update.
## Update — Incremental implementation sequencing and WebView timing (2026-11-21)

The user clarified the project execution strategy: **Phase 2 does architecture/foundation; feature implementation is incremental and does not wait for all seven engines or all editors to finish.** Keep the research focused on completing the seven-engine specifications/contracts, while proactively defining E3/E5 WebView integration points and data contracts.

### Phase 2 — now (foundation only)
- Complete the seven-engine specifications, responsibilities, contracts, and shared interfaces.
- Define E3 and E5 WebView boundaries, structured data exchanged with Flutter-owned models, lifecycle, offline packaging, persistence/restore, error handling, and export interfaces.
- Ensure no other engine or shared application function depends on WebView.
- Do not implement the full feature backlog during Phase 2.

### Phase 2.5 — feature inventory and implementation planning
Keep Phase 2.5 as the consolidation/review checkpoint for the YouTube/reference-derived and other approved features. It must establish item-level scope, engine ownership, dependencies, architecture impact, acceptance criteria, verification, and implementation sequencing. Recover the exact YouTube-derived feature inventory from its original sources; do not invent missing items.

### Phase 3 — incremental, dependency-driven implementation
Phase 3 is not a single serial block that begins only after all seven engines and both specialist editors are complete. Once the responsible engine's architecture/contracts are stable and the work package is ready, begin implementing and testing that capability. Native Flutter work can proceed independently of E3/E5 editor integrations and must not be blocked by them.

Examples of dependency-driven sequencing:
- Question types, question hierarchy, numbering, marks/totals, and question movement/reordering: begin with E7 contracts stable; develop and validate incrementally.
- Page composition, pagination, layout, answer spaces/lines, and approved header/template data behavior: begin when E1/E2 contracts and dependencies are stable.
- Assets/image import, editing mode/lock, stable IDs, persistence and recovery: begin after E6 lifecycle contracts stabilize.
- Geometry editor: begin after E4 semantic and interaction contracts stabilize.
- Multiple exam forms/shuffling: after E7 entity/relationship contracts stabilize.
- Math editor: after E3 contract stabilizes, run MathLive/KaTeX evaluation/PoC and implement/ integrate the selected solution within E3 only.
- Chemistry editor: after E5 contract stabilizes, evaluate JSME or best supported alternative and integrate within E5 only.
- PDF/print foundation and validation: start as soon as canonical document, page-layout, text and renderer contracts are sufficiently stable; do not unnecessarily wait for unrelated editor polish. Final cross-engine verification follows integration.

### WebView timing — corrected
Do **not** postpone WebView research/architecture boundary definition until after all seven engines are completed. Its boundaries and integration contracts are Phase 2 work now. The actual MathLive/KaTeX and JSME/alternative PoCs and WebView implementation remain later Phase 3 work, after E3/E5 contracts stabilize. WebView remains restricted to E3 and E5; Flutter/Dart owns app state, canonical exam data, persistence, page composition, and final PDF/print.

### Integration/testing stage
Run engine/work-package tests continuously as implementation proceeds. The final integration stage is not the first time engines interact: continuously test dependencies and interactions, then perform a comprehensive cross-engine regression, Arabic/mixed-script, pagination, save/restore, offline, PDF A4 and print verification.

### Updated sequence
1. Phase 2 — seven-engine foundation/specifications/contracts; prepare E3/E5 WebView boundaries and future-feature architecture compatibility.
2. Phase 2.5 — consolidate YouTube/reference and approved feature inventory; scope, dependencies, ownership, acceptance and implementation order.
3. Phase 3 — incremental Flutter-native work and specialist E3/E5 editor work packages as each engine contract stabilizes; parallelize independent work and test continuously.
4. Integration/acceptance — continuous integration throughout Phase 3 plus final full regression, PDF/print and device acceptance.

This supersedes any prior wording implying that all seven engines must be completed before WebView work is considered, or that all native features must wait for both specialist editors.

## Binding user-approved correction — WebView timing (2026-11-21)

This correction supersedes any earlier schedule wording in this document that places actual WebView integration only after Phase 2 closure.

**Approved timing: WebView integration and proof-of-concept work for E3 and E5 is a Phase 2 gate, after the foundational contracts for E3 (Math & Matrix) and E5 (Chemistry) are established, and before Phase 2 is formally closed. It must not be skipped or carried past Phase 2 closure.**

- First establish the Flutter-owned foundations and stable integration/data contracts for E3 and E5; then embed and exercise WebView strictly within those two specialist engines.
- During Phase 2, perform the bounded integration/technology proof required to validate the boundary, local/offline assets, lifecycle, structured-data round trip, recovery/error handling, Android performance/resource behavior, and candidate-library feasibility. MathLive/KaTeX and JSME (or the best verified alternative) are evaluated at this gate.
- This gate is not authorization to implement every math or chemistry feature in Phase 2, and it must not derail or replace the seven-engine foundation work. Full editor feature implementation remains incremental Phase 3 work once the relevant contracts are stable and the Phase 3 work package is ready.
- WebView remains forbidden outside E3 and E5. Flutter/Dart remains the owner of canonical exam data, application state, persistence, assets, page composition, and final PDF/print output. WebView is not the source of truth.
- Phase 2 cannot close until this E3/E5 WebView integration gate has been completed, its evidence and decision recorded, and any failed library candidate has a documented alternative path. The required math and chemistry editing capabilities may not be dropped.

### Corrected sequence
1. Phase 2: establish all seven engines; stabilize E3/E5 foundations and contracts; **complete the E3/E5 WebView integration/PoC gate before Phase 2 closure**; verify future-feature architectural compatibility.
2. Phase 2.5: consolidate feature references, including the YouTube-derived list, into itemized scope, dependencies, acceptance criteria, verification, and implementation order.
3. Phase 3: implement feature capabilities incrementally and in parallel when dependencies allow. Full math and chemistry editor capabilities are developed within E3/E5; native Flutter work is not blocked by specialist editors.
4. Continuously integrate and test; complete final cross-engine, PDF/print, and device acceptance after feature integration.

**Non-skippable checkpoint:** E3/E5 WebView gate completed and documented before Phase 2 closure. Do not advance the phase gate while it remains outstanding.
