

## Official plan update — latest approved timing for YouTube, WebView, and teacher requests (2026-11-21)

This section consolidates the latest user-approved timing decisions and **supersedes earlier conflicting schedule wording** in this document.


### 1. YouTube features — Phase 2 architectural preparation, no implementation
- All YouTube-related capabilities that do **not** require WebView are architecturally prepared during Phase 2 and distributed across the seven engines according to ownership.
- Phase 2 preparation includes research/feasibility, library selection where needed, data contracts, integration boundaries, persistence and restore, offline behavior, and output requirements.
- Do not implement these features in Phase 2.
- Do not defer this architectural preparation to Phase 2.5, and do not create a separate post-Phase-2 re-preparation stage.
- This timing correction supersedes earlier wording that placed YouTube-derived features' consolidation or architectural preparation in Phase 2.5. Phase 2.5 may still scope/sequence feature work as needed, but it is not a prerequisite to architectural preparation already required in Phase 2.
- YouTube features requiring WebView, if any, are not authorized outside the existing E3/E5 WebView restriction; identify and validate their engine/technology requirements rather than expanding WebView's scope.

### 2. WebView — E3 Math & Matrix and E5 Chemistry only
- During Phase 2, after foundational contracts for E3 and E5 are established, complete the bounded WebView integration and proof-of-concept gate for these two editors.
- Evaluate MathLive/KaTeX for E3 and JSME or a verified alternative for E5; validate offline/local assets, lifecycle, structured-data round trip, recovery/error handling, Android performance/resource use, and feasibility.
- This gate must be completed, documented, and dispositioned before Phase 2 closes; it is non-skippable.
- Full specialist-editor feature implementation remains incremental Phase 3 work. WebView is forbidden outside E3 and E5; Flutter/Dart owns canonical exam data, application state, persistence, assets, page composition, and final PDF/print.

### 3. Teacher-requested features — architecture in Phase 2, implementation early in Phase 3
Prepare contracts, architectural accommodation, dependencies, and test/acceptance requirements during Phase 2. Do not implement the features themselves during Phase 2.

- **Image editing inside a question:** dedicated edit mode to resize/reposition; confirm/exit to text mode and lock the image against accidental touch movement; re-enter only by explicit action. Implement early in Phase 3 after E6 asset lifecycle and relevant contracts stabilize.
- **Move/swap questions:** move or swap whole question entities while preserving content, formatting, assets, math/chemistry/geometry, child parts, options, marks, and answer-key relationships; canonical renumbering and synchronization of question/mark capsules and score grid; totals recalculated where applicable. Implement early in Phase 3 after E1/E2/E6/E7 contracts stabilize.
- **Enlarge a character/text span:** independently size a selected character or text span without changing surrounding text; preserve Arabic RTL/Bidi, wrapping, mixed content, and save/reopen fidelity. Treat as a text-run/model capability. Implement early in Phase 3 after relevant E2 text contracts stabilize.
- Track each as a separate Phase 3 work package with explicit acceptance tests. Do not forget, silently skip, or move these items into Phase 2.5 merely because their timing was approved earlier.

### 4. Multi-page exam total — approved behavior, architecture prepared in Phase 2
- For exams with more than one page only, remove the final question slot on the last page and repurpose it for the overall exam-total label; the penultimate score-grid cell carries “المجموع”, and the final cell carries the overall total value.
- Under the current seven-question/page baseline, Q14 is replaced on a two-page exam and Q21 on a three-page exam. Single-page exams retain the original template and all seven question slots.
- The exact Arabic wording of the total label remains undecided. No circle/line below the grid. Preserve locked template geometry and styling except for the explicitly approved slot/cell semantics.
- Phase 2 must verify architecture/contracts accommodate this behavior; implementation and print verification are scheduled in Phase 3 when page/layout contracts are stable.


### 5. Non-skippable tracking
The items above are binding plan commitments, not evidence of implementation. Keep each feature visible in phase tracking and close it only with implementation evidence and acceptance tests. Phase 2 closure is blocked by the E3/E5 WebView gate and all other approved Phase 2 exit requirements.


## Official plan clarification — Level 1 and Level 2 (2026-11-21)

These two levels are binding checkpoints with distinct scope and timing. They must not be merged, skipped, or treated as interchangeable.

### Level 1 — Phase 2: Legacy Architectural Impact Review
**Timing:** During Phase 2; required before Phase 2 closure.

- Conduct a focused review of known legacy requirements and prior feature inventory—not a fresh full legacy-parity audit from zero.
- Map known requirements and relevant workflows to the seven engine contracts, shared Document Core/schema, persistence and asset lifecycle, page/layout, PDF/print, validation, integration, and test strategy.
- Identify architectural impacts on ownership, data/model, interfaces, rendering, storage, dependencies, and Future-Proof Architecture.
- Record decisions, gaps, risks, required accommodations, and dispositioned follow-up items in the Phase 2 documentation.
- Level 1 is an architecture-capability review. It does **not** implement the legacy feature backlog or prove functional parity.

**Phase 2 exit condition:** Level 1 findings are incorporated into the contracts/architecture or explicitly dispositioned; the review is documented and complete.

### Level 2 — Phase 3: Functional Implementation, Legacy Parity & Teacher Workflow Acceptance
**Timing:** Phase 3, after Phase 2 and the Phase 2.5 scope checkpoint have satisfied their exit conditions.

- Perform the comprehensive feature-level legacy audit/refresh as needed, then implement required capabilities or approved improved equivalents.
- Verify legacy parity and the teacher workflows end-to-end, feature by feature, using explicit acceptance criteria and evidence.
- Maintain a traceability matrix from each requirement to engine ownership, implementation/work package, tests, and acceptance evidence.
- Include relevant integration, save/reopen, offline/recovery, asset integrity, page composition, PDF/print, and regression verification where each requirement demands them.
- Level 2 is implementation and functional verification—not merely research, contracts, skeletons, or planning.

Level 2 does not repeat Level 1 as a separate architectural exercise unless new findings materially change the architecture and require review.

### Separation and anti-skip rule
Level 1 establishes whether the architecture can accommodate the known legacy requirements; Level 2 proves that the required capabilities actually work. Completion of one does not imply completion of the other. Level 1 is a Phase 2 gate; Level 2 is a Phase 3 implementation and acceptance obligation. Neither level may be silently omitted or marked complete without documented evidence.


## Official timing correction — multi-page overall total alongside grading Issue #22 (2026-11-21)

**User-approved scheduling decision:** The multi-page overall-exam-total behavior is not to be postponed to a later independent stage. Schedule its implementation together with **Issue #22 — question grade inputs**, as one coordinated grading/score-grid work package in the first applicable implementation build after the required Phase 2 / Phase 2.5 gates. Do not defer it beyond Issue #22 or create a separate later milestone for it.

### Combined work-package scope
- Implement Issue #22's seven independent integer grade inputs, no default values, Arabic singular/plural wording, automatic total in the approved total cell, persistence and restore, and its specified blank/manual row behavior.
- In the same work package, implement the approved multi-page overall-total behavior:
  - Single-page exam: preserve the existing template and all seven question slots without change.
  - Two-page exam: on the final page replace Q14's final question slot with the overall-total label/value area.
  - Three-page exam: on the final page replace Q21's final question slot with the overall-total label/value area.
  - The penultimate score-grid cell on the final page is labeled “المجموع”; the final cell displays the whole-exam total value.
  - Keep the exact Arabic wording for the overall-total value label undecided until separately approved.
- Integrate question-capacity/page-count logic, mark-entry values, total calculation, persistence/reopen, numbering, and PDF/print verification in the same acceptance package.

### Protected-template constraint and status
This is the already-approved, narrowly scoped semantic use of the final question slot on multi-page exams. It does not authorize changes to grid dimensions, geometry, colors, fonts, typography, header, or unrelated placement/design. No additional circle or line is to be introduced below the grid.

**Tracking rule:** Track the multi-page total as an explicit acceptance sub-item under the Issue #22 grading work package. It must not be omitted when Issue #22 is implemented, and the combined package closes only when both grade-input behavior and multi-page total behavior pass their respective acceptance checks. This scheduling correction supersedes any earlier wording that deferred multi-page total implementation to a later general Phase 3 page/layout pass.


## Canonical work-package identity — GRADING_AND_MULTI_PAGE_TOTAL

**User-facing recall keyword (Arabic):** «حزمة الدرجات والمجموع الكلي».

When the user says **«استدعِ حزمة الدرجات والمجموع الكلي»** or uses the exact package ID `GRADING_AND_MULTI_PAGE_TOTAL`, retrieve and apply this complete coordinated work package:
1. Issue #22 — independent grade inputs for every actual question slot.
2. Multi-page overall-exam-total behavior, replacing Q14 or Q21 on the final page as specified.
3. The reconciled input-count rule, whole-exam aggregation, persistence/reopen, Arabic degree wording, and PDF/print acceptance requirements.
4. The shared implementation timing: first applicable implementation opportunity after the required Phase 2 and Phase 2.5 gates; neither sub-feature is to be separated, skipped, or deferred beyond the other.

**Canonical source of truth:** this schedule section plus GitHub Issue #22. If either source is revised, keep both aligned. The recall keyword identifies the whole package, not only one of its two sub-features.

## Mandatory specification reconciliation — grading inputs vs. final-page total (2026-11-21)

This section resolves a capacity conflict between the original Issue #22 wording (“seven independent grade inputs”) and the approved multi-page final-page total rule. It supersedes any interpretation that requires seven question-grade inputs on every page, including the final page of a multi-page exam.

### Canonical rule: one grade input per actual question
- Grade inputs in row 2 (“درجة السؤال”) are created for **each actual question slot**, not as an unconditional fixed count of seven per page.
- Single-page exam: all seven question slots remain; all seven may have independent grade inputs, and the existing single-page total behavior/position remains unchanged.
- Two-page exam: page 1 retains Q1–Q7; final page retains Q8–Q13. Q14 is replaced by the approved overall-total area and has no question-grade input.
- Three-page exam: page 1 retains Q1–Q7, page 2 retains Q8–Q14, and final page retains Q15–Q20. Q21 is replaced by the approved overall-total area and has no question-grade input.
- The overall total is calculated from the grade values of **all actual questions across all pages**, not merely from the final page and not from a removed question slot.
- On the final page of a multi-page exam, the penultimate score-grid cell is labeled “المجموع” and the final cell displays the whole-exam total value. The final Arabic wording accompanying the total value remains undecided pending explicit approval.
- Row 3 (“الدرجة المستحقة”) remains blank for manual marking, subject only to its already-approved fixed heading and the approved total-cell semantics. No student grade-management workflow is introduced.

### Acceptance and implementation linkage
Issue #22 and the multi-page total remain one coordinated grading/score-grid work package at the already-approved timing. Its acceptance tests must cover one-, two-, and three-page exams; question-slot capacity and numbering; exactly one grade input per actual question; absence of an input for Q14/Q21 when replaced; whole-exam aggregation across pages; Arabic singular/plural wording; persistence/reopen; and PDF/print output.

**Non-negotiable:** Do not preserve a seventh grade input on the final page by overlapping, relocating, or silently retaining the removed question slot. The removed slot belongs to the overall-total area. Do not alter grid geometry or redesign the protected template. This reconciliation is part of the current approved work-package definition, not a new feature or a later phase.


## Update — YouTube Source 01 features: Phase 2 architectural preparation (2026-11-22)

**Package name:** YouTube Source 01 features. Eight capabilities derived from YouTube/reference material. This package is separate from the three teacher-requested features and Level 1/Level 2 legacy audit checkpoints.

### Phase 2 (preparation only; no feature implementation)
Prepare the eight capabilities across their owning engines: research/feasibility, candidate libraries and licensing, engine ownership, data/model contracts, integration boundaries, persistence/restore, offline behavior, output requirements, dependencies, and acceptance-test requirements. Do not implement user-facing features in Phase 2 and do not defer this architectural preparation to Phase 2.5.

1. Question Builder — question types, structure, options, subquestions, marks and components (Flutter/E7/shared contracts).
2. RTL Math Editor — math notation/equation authoring (E3; bounded WebView evaluation).
3. Matrix Generator — matrix construction/insertion (E3; canonical data and integration remain Flutter-owned).
4. Chemistry Editor — chemical notation, formulas and molecular structures (E5; bounded WebView evaluation).
5. Geometry Canvas — geometric objects, construction, measurement and editing (E4 coordinated with E1).
6. Multi-Version Exams — controlled alternate forms/question variation and relationship preservation (E7/shared document model).
7. Header & Layout — compatibility with protected approved template; no redesign or geometry changes (E1/E7).
8. A4 PDF Export & Print — page/output contracts, A4 mapping and fidelity requirements (shared PDF & Print system).

### Mandatory E3/E5 WebView gate within Phase 2
After foundational contracts for E3/E5 are established, complete and document a bounded PoC/integration gate: evaluate MathLive/KaTeX for E3 and JSME or a verified alternative for E5; validate local/offline assets, lifecycle, structured-data round trip, recovery/error handling, Android performance/resource use and feasibility. Complete and disposition this gate before Phase 2 closes. WebView is forbidden outside E3 and E5.

### Phase 2 tracking/exit
Track this package explicitly. Architectural preparation is not implementation evidence. Do not close the package or Phase 2 without evidence or formal disposition of required gates.

**Phase 3 implementation reference:** All actual implementation packages and acceptance tracking for Level 2, the three teacher-requested features, and the eight YouTube Source 01 features are consolidated in the single canonical document: `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` (branch `phase-2-engine-map`). The former standalone YouTube Phase 3 document has been removed.


## E5 redesign scope reconciliation and mandatory Phase 2 technology gate — 2026-11-30

This addendum aligns the earlier E5/WebView schedule wording with the owner-approved current E5 architecture and release-one scope in `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md`, §§8.0 and 8.14.9. It does not close Phase 2 or open Phase 3.

### 1. Current E5 release-one scope controls

- **C1:** Chemical Editor / question-authoring orchestration.
- **C2:** Formula Processor — typed formula structure, symbols, groups, counts, subscripts/superscripts and ionic charges.
- **C3:** Equation Processor — typed reactions, conservation checking and teacher-approved coefficient-only balancing.
- **C4:** Validation Engine — explainable scientific findings, local rule provenance and teacher-intent handling.
- **F1–F4** are the approved release-one functions owned by C1–C4. F5 remains shared application feedback functionality.
- Operational molecular-structure drawing, apparatus/experiment-diagram editors and advanced typed quantitative chemistry are not current release-one requirements; they remain separately governed L3-A candidates. Ordinary textual chemistry questions remain authorable.

### 2. JSME disposition

JSME is a JavaScript molecular-structure editor for drawing/editing molecules and reactions, with outputs such as SMILES and Molfile. That capability belongs to the separately governed molecular-structure extension, not the current F1–F4 release-one scope. Therefore:

- JSME is **not** an E5 release-one dependency or a required candidate for the current E5 PoC.
- It may be reconsidered only if the molecular-structure L3-A extension receives a separate scope approval.
- This scope correction supersedes the earlier named JSME suggestion for the current E5 technology gate; it does not remove the requirement to evaluate and disposition the E5 technology gate.

Reference: https://jsme-editor.github.io/

### 3. What the E5 Phase 2 gate must prove

The mandatory E5 gate is a bounded renderer/editor feasibility evaluation, **not a requirement to adopt WebView**. Evaluate the current C1–C4 formula/equation authoring needs against a shared corpus and preserve canonical typed chemical source independently from every renderer.

Current candidates for a controlled comparison:
- Existing `flutter_math_fork` 0.7.4 — incumbent Flutter/Dart rendering baseline; verify chemistry command coverage rather than assuming it.
- `val_latex_flutter` / `val_latex` — pure-Dart/native Flutter challenger advertising mhchem, source spans, RTL math, diagnostics and render-agnostic layout. Current published line requires Dart 3.9; treat it as a promising but young candidate and do not raise the app's minimum SDK without an explicit compatibility decision.
- `flutter_tex` — evaluate its `Math2SVG` path separately from its `TeXView` WebView path. Its documentation advertises offline MathJax rendering and both non-WebView and WebView widgets; Android release compatibility and dependency/platform metadata must be proven in this repository before acceptance.

No package is selected or added by this schedule update. References:
- https://pub.dev/packages/flutter_math_fork
- https://pub.dev/packages/val_latex_flutter
- https://pub.dev/packages/val_latex
- https://pub.dev/packages/flutter_tex

### 4. Mandatory shared PoC corpus and acceptance

All candidates must be exercised against the same versioned fixtures derived from the approved C2/C3 test suites:
- Formula elements and counts; nested groups/brackets; polyatomic ions; positive/negative charges including magnitude greater than one; simultaneous count and charge.
- Curriculum-evidenced state/isotope/hydrate notation only; unsupported forms must remain preserved and diagnosed.
- Reaction participants, coefficients distinct from formula subscripts, forward/reversible arrows, conditions, ionic cases and curriculum-evidenced redox examples.
- Arabic RTL paragraphs with Latin symbols, numerals, punctuation and inline formula/equation objects.
- Narrow/wide constraints, line wrapping, baseline/measurement stability and long expressions.
- Malformed, ambiguous and unsupported input with source preservation and recoverable diagnostics.

Required evidence: offline/airplane-mode operation after installation; Android debug and release builds; semantic source round-trip; measurable bounds; repeatable screen/preview/PDF output; error recovery; package/font/license/dependency review; startup, memory, APK-size and repeated-render measurements.

**Gate disposition rule:** If a Flutter-native/non-WebView candidate meets the approved requirements, record **WebView not required for E5 release one** and close the mandatory evaluation gate with that evidence. If it does not, run a narrowly scoped WebView PoC for the specific unmet requirement only. WebView must never own canonical chemical data, document state, persistence or app lifecycle.

### 5. Phase boundary and parallel research

- Phase 3 remains closed until Phase 2 closure, the Phase 2.5 scope checkpoint and the mandatory monetization-ready architecture checkpoint are completed and recorded, in accordance with the canonical Phase 3 roadmap.
- Full F1–F4 chemistry implementation and release acceptance remain Phase 3 work.
- Curriculum research (Aden first, Sana'a when Aden sources are unavailable) continues in parallel with implementation after the applicable implementation phase opens. The actual textbook corpus and topic fixtures remain L2 coverage gates; they must not be used to delay independent implementation start or to claim coverage before evidence exists.
- The next authorized E5 activity in the current Phase 2 state is to execute and document this bounded technology/renderer PoC gate, while continuing the Phase 2 closure work. No production dependency adoption or Phase 3 implementation is implied by this addendum.
