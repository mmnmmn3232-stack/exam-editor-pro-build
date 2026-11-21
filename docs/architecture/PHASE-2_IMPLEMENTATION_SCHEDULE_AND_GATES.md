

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
