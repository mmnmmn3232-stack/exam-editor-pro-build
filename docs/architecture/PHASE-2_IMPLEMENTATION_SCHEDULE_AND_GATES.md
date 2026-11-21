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
