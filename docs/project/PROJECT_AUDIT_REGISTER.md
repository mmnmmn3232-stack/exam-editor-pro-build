# PROJECT AUDIT REGISTER — Exam Editor Pro

**Audit snapshot:** 2026-11-20  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Branch audited for current application state:** `main`  
**Main head at initial audit snapshot:** `d5e0a17d1067152cf966fedea27fadad61fa646f`  
**Current repository-inventory comparison head:** `6a8120a04f243e2c0058fd4be2f00b481693534b` (subsequent commits are documentation-only).  
**BASELINE 01:** `f9262d223f78e7f15d7898201ce00cb87fce2b2b`  
**Status:** Working audit; not a Phase 2 closure approval.

This register separates verified repository facts from user-confirmed device evidence, authored tests, executed CI, and unresolved work. It is read-only analysis unless a future change is explicitly authorized.

---

## 1. Evidence vocabulary

| Label | Meaning |
|---|---|
| Source verified | Relevant source/document was fetched and inspected at the stated branch/ref |
| Test authored | Test source exists; no claim that it was executed |
| CI executed | GitHub Actions reports the relevant job/step completed |
| User/device confirmed | User explicitly confirmed a behavior on their installed Android build |
| PDF/print verified | Actual exported PDF or physical print was inspected; do not infer from CI |
| Open/unverified | Evidence is missing, incomplete, stale, or conflicting |
| Deferred | Intentionally assigned to a later phase or build |

A test file existing is not a passing test. A successful build is not visual acceptance. A PR description is not proof that its code is in `main`.

## 2. Approved requirements and protected baseline

Authoritative requirements document: `REQUIREMENTS_SPEC_v1.2.md` on `main`.

- Requirements 1.2 are approved.
- School name: **مدرسة الحذل للتعليم الأساسي**.
- Official instruction phrase: **«أجب مستعينًا بالله على جميع الأسئلة الآتية:»** (use «على», not «عن»).
- Question grades are whole integers only; decimal fractions are prohibited.
- The official template is protected. No design, geometry, dimensions, colors, typography, or element placement may change without explicit user approval.
- Existing functionality from the legacy application must be preserved.
- A successful build does not establish acceptance completion.

Baseline facts:
- BASELINE 01 code commit: `f9262d223f78e7f15d7898201ce00cb87fce2b2`.
- Requirements documentation commit: `d5e0a17d1067152cf966fedea27fadad61fa646f`.
- Requirements file SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Branch `reference/baseline-2026-11-20` resolves to the baseline code commit and is one documentation commit behind `main`; no code delta was reported in the comparison.
- User confirms BASELINE 01 is installed and tested on their handset and the template coordinate/placement issue was resolved in practice. Do not reopen that work merely because historical GitHub issue/documentation remains open.

## 3. Phase separation

### Phase 1 — Requirements
**Status: closed.** Requirements 1.2 are approved. Do not reopen approved decisions without an explicit change request.

### Phase 2 — Seven engines and ten review steps
**Status: not closed.** The research and closure records are on branch `phase-2-engine-map`, not on `main`.

The seven engines:
1. E1 — Page & Canvas Engine.
2. E2 — Text Engine.
3. E3 — Mathematics & Matrix Engine.
4. E4 — Geometry Engine.
5. E5 — Chemistry Engine.
6. E6 — Assets Engine.
7. E7 — Exam & Question Engine.

PDF & Print is a critical shared output/integration system, not an eighth engine. Document Core/schema, command/history, persistence, asset storage, fonts, export/print, and test infrastructure are shared systems. Page & Canvas and Geometry have separate responsibilities.

The original ten-step review sequence recorded in `PHASE-2_ROADMAP_PROGRESS_AUDIT.md` and `PHASE-2_FINAL_CLOSURE_REVIEW.md`:
1. Understand project handoff and scope.
2. Verify repository, working branch, and protected scope.
3. Initial geometry_kit investigation.
4. Initial Ramanujan verification.
5. Review Canvas, PDF, and Text research/contracts.
6. Update and consolidate research documentation.
7. Audit remaining geometry_kit source files and upstream tests.
8. Final Ramanujan disposition.
9. Review shared contracts across engines.
10. Final evidence review and Phase 2 closure decision.

Recorded disposition in the branch's final closure review (2026-11-19): steps 1–9 complete as review activities; step 10 in progress. This does **not** mean the seven production engines are implemented or their acceptance gates have passed. Phase 2 is explicitly **NOT CLOSED**. Phase 3 must not begin until Phase 2 receives an explicit reviewed closure decision.

Cross-engine contract disposition in that review:
- P1: page-local top-left origin, +X right, +Y down, independent of RTL and viewport.
- P2: PDF points for a future explicitly versioned schema; schema v1 frozen and legacy values preserved exactly.
- P3: non-destructive legacy-preservation invariant.
- P4: mathematical angle frame open.
- P5: arc serialization deferred.
- P6: numeric precision/rounding open.
- P7: persisted text direction/metrics and preview/PDF parity open.
- P8: PDF page mapping blocked for final approval because the current visual export captures a raster image and embeds it on fixed A4 rather than rendering independently from canonical document data.

These are architecture findings/decisions on a separate research branch. They are not proof that adapters, schema v2, migration, or acceptance tests have been implemented on `main`.

### Phase 3 — Legacy feature parity
**Status: not started; deferred.** Branch `rebuild/feature-parity-audit` relates to this phase. Do not repeat the legacy feature inventory or implement Phase 3 work while closing Phase 2. Preserve legacy functionality as a requirement, but do not pull Phase 3 scope into Phase 2.

## 4. Seven-engine and shared-system evidence matrix

| Area | Repository evidence found | Evidence classification | Remaining work / limitation |
|---|---|---|---|
| E1 Page & Canvas | Research and PoC test sources on `phase-2-engine-map` cover transforms, viewport, gestures, selection, resize, snapping | Research + test authored; closure review reports CI suite pass for a specific commit | Device interaction, multi-device/zoom behavior, performance, and shared adapters need acceptance evidence |
| E2 Text | Native Flutter text baseline research; RTL PoC test source | Research + test authored; CI execution recorded for a specific branch commit | Persisted paragraph direction/runs/font metrics, cursor/IME device checks, Arabic/mixed-script visual matrix and PDF parity remain open |
| E3 Mathematics & Matrix | Candidate comparison and renderer corpus research | Research authored | Runtime rendering, editable source round-trip, matrices/nested expressions, PDF output and Android evidence remain open |
| E4 Geometry | Geometry source review and product-owned intersection test matrix | Static source review + test matrix authored, not executed | Full research, degeneracy/property/metamorphic runtime tests, precision policy and final contracts remain open; geometry_kit not approved as correctness authority |
| E5 Chemistry | Candidate and notation research | Research authored | Offline rendering, formula editing/source preservation, save/reopen and PDF/print PoC remain open |
| E6 Assets | ID-based asset lifecycle contract and PoC sources | Contract + test authored | Gallery/device lifecycle, backup/restore, portability, atomicity and reference cleanup remain open |
| E7 Exam & Question | Typed domain model research and PoC tests | Research + test authored | Ownership contracts, numbering/marks/page flow, migration, persistence and integration acceptance remain open |
| PDF & Print (shared) | Existing export path inspected on `main`; research branch documents vector/text target | Source verified | Current visual export is raster capture on fixed A4; independent canonical vector/text renderer, page MediaBox, font embedding, text extraction, preview/PDF parity and physical print checks remain open |
| Document Core / persistence | SQLite database and JSON document model inspected on `main` | Source verified | Schema migration strategy, stable typed IDs, recovery, command/history and robust backup/restore evidence require completion |
| Fonts | `FONT-INVENTORY.md` records 12 fonts and Noto Kufi Arabic registration | Inventory source verified | Licensing/redistribution review and preview/PDF metrics parity remain open |
| Test infrastructure | Multiple unit/widget/PoC test files found; Phase 2 closure review records successful CI test run for specific branch commits | Test sources + CI evidence for cited commit only | Must map each acceptance criterion to executed tests; device, visual, print and performance tests are not inferred |

## 5. Main-branch source inspection

Files fetched from `main`:
- `lib/data/exam_database.dart`
- `lib/features/editor/exam_editor_page.dart`
- `lib/models/exam_document.dart`
- `lib/widgets/exam_paper_template.dart`
- `lib/widgets/exam_grade_grid.dart`
- `test/exam_grade_grid_test.dart`
- `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md`
- `FONT-INVENTORY.md`
- `README.md`

Observed facts:
- SQLite database schema version 2, with exam metadata and JSON document payload.
- `ExamDocument` defaults to schema version 1 and carries grade metadata and exam language.
- Question elements support question group and segment metadata.
- The editor persists document JSON and supports PDF import.
- Current visual PDF export captures the rendered page as PNG and places it on a fixed A4 PDF page, with a separate editable project JSON attachment. This is not an independent vector/text renderer.
- `ExamGradeGridLayout` defines fixed 9×3 grid cell rectangles and page-dependent question labels.
- The grade-grid test covers label positions, continuation, right-to-left cell ordering and blank cells.
- These grid files do not implement the deferred independent mark-input fields, integer-only validation, Arabic degree/grades pluralization, automatic total, or persistence/reload of seven mark values.

These are source inspection findings. They do not imply local runtime execution during this audit.

## 6. Template and geometry status

- The user confirms the baseline's template positions/coordinates are fixed and visually tested on their handset.
- Treat that user confirmation as practical baseline device evidence.
- `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` on `main` records normalized A4 coordinates and the score-grid geometry, but also contains historical remaining-check notes. Keep this discrepancy as a documentation reconciliation item; do not restart completed coordinate work.
- Issue #3 remains administratively open. Its body describes historical defects. Do not infer the defects persist. An administrative comment/closure may be proposed later, but no issue state change is authorized here.
- The template remains locked against changes without explicit permission.

## 7. Deferred grading feature — Issue #22

Issue #22 is explicitly planned for a later build. It is not Phase 2 closure work and must not be treated as implemented.

Required behavior:
- Seven independent integer grade inputs in row 2.
- No default values.
- Correct Arabic singular/plural wording.
- Automatic total in the approved total cell.
- Persist and restore the values with the exam.
- Row 3 remains blank for manual writing except the fixed heading.
- No change to grid dimensions, geometry, colors, fonts or design.
- No student grade management.

The current main-branch grid layout source/tests establish only geometry and labels, not the above input workflow.

## 8. README and font documentation discrepancies

- `README.md` still uses the old instruction phrase with «عن» and has stale school/template identity details relative to approved requirements 1.2. This is a documentation inconsistency, not authorization to change the template or code.
- `FONT-INVENTORY.md` lists 12 font files and identifies Noto Kufi Arabic. It is an inventory, not licensing clearance.
- Do not update these files unless explicitly authorized.

## 9. Branch inventory and comparison to main (historical snapshot; superseded by Section 16.2)

GitHub branch search returned 25 branches; the next page was empty. Key branch comparisons:

| Branch | Ahead of main | Behind main | Interpretation |
|---|---:|---:|---|
| `main` | 0 | 0 | Default branch |
| `reference/baseline-2026-11-20` | 0 | 1 | Baseline code ref, one docs commit behind |
| `experiment/english-layout-and-purple-rules` | 85 | 4 | Large diverged experiment |
| `experiment/bilingual-exam-layout` | 23 | 4 | Bilingual language/direction work |
| `feat/automatic-question-numbering-and-side-dividers` | 12 | 4 | Numbering/divider work |
| `fix/preserve-side-panels-per-question` | 3 | 4 | Side-panel preservation |
| `fix/dynamic-side-panels-audit` | 15 | 4 | Side-panel continuation work |
| `feature/v2-background-on-44305341359` | 28 | 56 | Older template-background branch |
| `work/header-reference-alignment` | 6 | 50 | Older header alignment |
| `feature/exact-official-exam-template` | 12 | 56 | Older template branch |
| `feature/vector-pdf-export` | 22 | 133 | Older diverged PDF branch |
| `phase-2-engine-map` | 167 | 26 | Research/engineering branch; merge base `584393bc48ee25e2b31fd08186d62026211382ad` |
| `rebuild/feature-parity-audit` | 14 | 57 | Phase 3 feature-parity branch; defer |

Ahead/behind counts are relative to the current main snapshot and are not merge recommendations. Merge bases differ. Inspect exact commit ancestry and patches before any future merge decision.

## 10. Pull request audit (historical snapshot; superseded by Section 16.3)

19 historical PRs were individually fetched for detailed metadata.

| PR | State at audit | Merged | Subject |
|---:|---|---|---|
| #21 | Closed | Yes | Draft CI validation: English layout and unified purple template |
| #20 | Open, draft | No | Exam-specific Arabic and English question direction |
| #19 | Open | No | Automatic question capsule numbering and side dividers |
| #18 | Open | No | Preserve capsule pairs when adding questions |
| #17 | Open, draft | No | Dynamic side-panel continuation rendering |
| #16 | Open | No | Official v2 background |
| #15 | Open, draft | No | Header alignment and Arabic text fitting |
| #14 | Open, draft | No | Rebuild official exam sheet from approved reference |
| #13 | Open | No | Preserve long questions across A4 pages |
| #12 | Open | No | Vector A4 renderer |
| #11 | Closed | Yes | Programmatic A4 layout |
| #10 | Closed | No | Coordinate-driven template text layer; closed without merge |
| #9 | Open | No | XML dependency conflict fix |
| #8 | Closed | Yes | Legacy Android app import |
| #6 | Closed | Yes | Multi-line question clipping/page layout |
| #5 | Closed | Yes | Basic question formatting controls |
| #4 | Closed | Yes | Arabic template text fitting/line styling |
| #2 | Closed | Yes | Official A4 Arabic exam template |
| #1 | Open, draft | No | Vector-first searchable PDF export and project recovery |

Counts: **11 open, 7 closed/merged, 1 closed/unmerged** at the snapshot. Recheck live state before relying on these numbers.

Specific findings:
- PR #21 is merged to `main`; merge commit equals BASELINE 01 `f9262d223f78e7f15d7898201ce00cb87fce2b2`. It does not add a later code delta beyond that baseline commit.
- PR #19 and #20 are open and unmerged according to detailed PR fetches; ignore misleading compact metadata fields that appeared non-null in an earlier search result.
- PR #19 contains the earlier side-panel preservation fix associated with PR #18; this is potential overlap, not authorization to merge.
- PR #20 is separate bilingual language/direction work.
- PR #10 is closed without merge; its head was `feature/rebuild-template-text-layer`, base `fix/xml-dependency-resolution`.
- PR #11 is merged; PR #9 remains open.
- No PR was merged, closed, retargeted or otherwise modified during this audit.

## 11. CI and device evidence

The Phase 2 closure review records:
- CI run `44600789278` succeeded for commit `91af349445c7f8912650d41ceaba52b4d400ad8d`, including dependency resolution, analyze, Flutter tests, release APK build and artifact upload.
- The closure review does not evidence install/launch smoke testing of that artifact on a physical Android handset.
- The user independently confirms BASELINE 01 is installed and tested on their handset and that the template placement is resolved.

Do not conflate the Phase 2 research-branch CI artifact with the installed BASELINE 01 APK. Request a new handset test only for a specific new build or behavior; do not ask the user to repeat baseline checks.

## 12. Open audit actions

1. Complete exact commit ancestry and patch-overlap review for PRs, especially #18/#19/#20/#21 and the older template/PDF PRs. No merges or closures.
2. Reconcile `main`, BASELINE 01 and the research branch without moving commits.
3. Complete a criterion-by-criterion evidence matrix for the seven engines and shared systems, classifying each as source-present, test-authored, CI-executed, handset-tested, PDF-inspected or print-verified.
4. Review current live PR/branch state before making any recommendation.
5. Continue Phase 2 step 10 only after the evidence inventory is complete.
6. Keep Issue #22 and Phase 3 legacy feature parity out of Phase 2 closure.
7. Do not start Phase 3 until a reviewed Phase 2 closure decision is explicitly recorded.

## 13. Audit actions completed in this snapshot

- GitHub connector access confirmed.
- Repository, branches, PRs, issues, requirements, source files and tests inspected read-only.
- 25 branches enumerated; no additional branch page.
- 19 PRs fetched individually for state/head/base metadata.
- Key branch comparisons against `main` performed.
- Seven-engine map and original ten-step review ledger recovered from `phase-2-engine-map`.
- Main README, measurement map, font inventory, score-grid source and test inspected.
- No application code, template asset, baseline ref, branch, PR or issue changed.
- This register is a documentation-only audit artifact.

---

## 14. Handoff instructions

For the next session:
1. Read `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` for project continuity and operating rules.
2. Read this `PROJECT_AUDIT_REGISTER.md` for detailed evidence and status.
3. Refresh live GitHub branch/PR/issue state where relevant.
4. Resume at Section 12, action 1, unless the user sets a different priority.
5. After each substantive project response, update both the handoff document and this register with new decisions/evidence/actions, commit to `main`, and fetch both files to verify.
6. Keep documentation updates separate from application code changes. Never imply the user's instruction to maintain these records authorizes any other repository mutation.


---

## 15. Item-level evidence ledger — detailed Phase 2 results (2026-11-20)

**Purpose:** make each engine/system result, its evidence, its evidence class, and its remaining status independently traceable. This section supplements the summary matrix above; it does not change the Phase 2 closure decision.

### 15.1 Seven engines

| Item | Audited result / finding | Evidence on `phase-2-engine-map` | Evidence class | Status / remaining gate |
|---|---|---|---|---|
| E1 — Page & Canvas | Product-owned finite-page scene using Flutter native primitives is the preferred PoC direction; keep document coordinates separate from viewport/camera state. Formal transform, inverse hit-test, focal-point zoom, bounds, gesture ownership, selection/resize and snapping contracts are documented. Generic canvas/editor packages are not approved. | `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md`; `test/engine_poc/canvas_transform_poc_test.dart`; `canvas_viewport_poc_test.dart`; `canvas_gesture_poc_test.dart`; `canvas_selection_resize_poc_test.dart`; `canvas_resize_handle_poc_test.dart`; `canvas_snap_move_poc_test.dart` | Research + authored PoC tests; Flutter CI run 44600789278 reports suite success for commit `91af349445c7f8912650d41ceaba52b4d400ad8d`. No physical-device interaction/performance evidence is recorded for that branch head. | **OPEN.** Need Android gesture/hit-test/zoom/multi-page and performance acceptance on the intended devices; prove integration against canonical document state. |
| E2 — Text | Native Flutter text primitives are the baseline direction; Quill remains a challenger, not a selected dependency. RTL PoC explicitly exercises text direction/layout at widget-test level, but does not establish persisted paragraph direction/runs/font metrics or PDF parity. | `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md`; `docs/architecture/PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md`; `test/engine_poc/text_rtl_poc_test.dart` | Research + authored test; CI suite success recorded for the exact reviewed commit above. Manual Android cursor/IME and Arabic/mixed-script visual corpus are not evidenced. | **OPEN.** Define persisted text model, font resolution and line metrics; execute Android input/cursor/selection tests and same-corpus preview/PDF comparison. |
| E3 — Mathematics & Matrix | Owner-confirmed scope: complete linear-algebra editor plus symbolic solving, simplification and factorization. Responsibility is separated into Mathematical Editor; Symbolic & Linear Algebra Core; Mathematical Rendering. The D levels (L1 Foundation & Architecture; L2 Complete Current Capabilities; L3 Engineering Maturity & Future Readiness) are now reconciled with the Phase 2/3 boundary; see Section 35. Calculus remains deferred. | `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md`; math section in `PHASE-2_ENGINE_MAP_RESEARCH.md`; `test/engine_poc/math_renderer_poc_test.dart`; Section 35 of this register. | Owner-confirmed scope and architecture decisions + candidate research + authored PoC test. No runtime/device/PDF comparison or production implementation is evidenced. | **AUDIT SPECIFICATION DEFINED; production implementation remains Phase 3.** Phase 2 technology evaluation, bounded PoC and evidence gates remain open; CAS selection is deferred. |
| E4 — Geometry | Source review identified correctness risks in `geometry_kit`; it is not approved as correctness authority. Ramanujan is excluded pending verifiable source provenance. Product-owned intersection/degeneracy/metamorphic matrix exists, but is a specification, not executable passing evidence. | `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md`; `docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md`; `test/engine_poc/geometry_primitives_poc_test.dart` | Static upstream source/test inspection; product matrix authored only; geometry PoC test source exists. Upstream tests and product matrix were not executed in the recorded review. | **OPEN.** Define P4/P6 numerical and angle rules, implement product-owned kernel/adapter, convert matrix to executable tests, run degeneracy/property/metamorphic tests and record results. |
| E5 — Chemistry | Research compares the existing `flutter_math_fork` baseline with `flutter_tex`/MathJax paths and `val_latex` challengers. No package is selected. Required corpus includes chemical notation/mhchem and offline/export checks. | `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md`; chemistry sections in `PHASE-2_ENGINE_MAP_RESEARCH.md` | Research/shortlist only. No Chemistry PoC test file or executed runtime/offline result is evidenced in the reviewed inventory. | **OPEN.** Build and run shared chemistry corpus; verify editable source preservation, offline/airplane-mode behavior, Android release, PDF/print output and licensing. |
| E6 — Assets | Product-owned ID-based asset registry/lifecycle is the proposed direction. A registry portability PoC test is present; image-processing candidates and lifecycle safeguards are researched. Gallery/device lifecycle, backup/restore, atomicity, portability and reference cleanup remain unproven. | Assets sections in `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md`; `test/engine_poc/assets_registry_poc_test.dart` | Research + authored PoC test; CI suite pass is recorded for the cited commit, but no separate device/gallery/backup-restore acceptance evidence is recorded. | **OPEN.** Execute lifecycle tests and Android gallery flows; test missing files, import/export, backup/restore, atomic writes, orphan cleanup and recovery. |
| E7 — Exam & Question | Product-owned typed question/domain model is the preferred direction. A schema/model PoC and fixture test source exist. Ownership, numbering/marks, page flow, migration and persistence contracts are not fully accepted. | Exam/Question sections in `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md`; `test/engine_poc/question_model_poc_test.dart`; main-branch `lib/models/exam_document.dart`, `test/exam_grade_grid_test.dart` | Research + authored PoC and baseline tests; CI suite pass for the cited research-branch commit. Source inspection does not establish all workflow acceptance behavior. | **OPEN.** Approve typed ownership/serialization contracts; execute round-trip, legacy fixture, numbering, marks, pagination and migration tests. Keep Issue #22 grading-input workflow deferred as recorded above. |

### 15.2 Shared systems — separate from the seven engines

| Shared item | Audited result / evidence | Evidence class | Status |
|---|---|---|---|
| Document Core / schema / persistence | Main-branch SQLite schema v2 and JSON document payload inspected; model defaults to document schema v1. Research branch records versioned future schema direction and legacy preservation constraints. | Main source verified; authored model/database/legacy fixture tests; CI suite evidence applies only to cited commit. | **OPEN.** Versioned schema, stable IDs, migrations, recovery and backup/restore need explicit contracts and executed tests. |
| PDF & Print | Main export path captures a rendered widget/page as raster and embeds it on fixed A4; editable JSON is separate. Research branch identifies independent canonical vector/text renderer, page MediaBox, font embedding, extraction and print requirements. | Main source verified; PDF integration test source exists; CI evidence does not prove visual/PDF/print acceptance. | **BLOCKED for final approval.** Independent renderer and PDF/physical print evidence required. |
| Fonts | `FONT-INVENTORY.md` lists 12 font files and Noto Kufi Arabic registration. | Inventory/source verified only. | **OPEN.** Licensing/redistribution clearance and preview/PDF metrics parity remain. |
| Test infrastructure | PoC and baseline test sources are present. Closure review records Flutter CI run 44600789278 successful for commit `91af349445c7f8912650d41ceaba52b4d400ad8d`, including dependency resolution, analyze, tests, release APK build and artifact upload. | Executed CI for that exact commit only; no implication for other commits or manual acceptance. | **PARTIAL.** Map each acceptance criterion to executed test output; Android device, PDF inspection, print and performance evidence remain distinct gates. |

### 15.3 Ten-step Phase 2 review ledger

The ten steps below are review activities, not a percentage-complete measure of production implementation.

| Step | Review item | Recorded result | Evidence / limitation | Status |
|---:|---|---|---|---|
| 1 | Understand project handoff and scope | Handoff and protected scope reviewed; Phase 2/3 boundary established. | Handoff/continuity and roadmap records on `phase-2-engine-map`. | **COMPLETE — review activity** |
| 2 | Verify repository, working branch and protected scope | Work branch and `main` heads checked; no merge/write to main during that engineering audit. | Git/branch metadata recorded in closure review. | **COMPLETE — review activity** |
| 3 | Initial geometry_kit investigation | Candidate/source review initiated; risks recorded; no adoption. | Geometry research and source inspection; upstream tests not executed. | **COMPLETE — static review only** |
| 4 | Initial Ramanujan verification | Source provenance could not be verified; package excluded from current shortlist. | Linked source repository returned 404 in recorded review. | **COMPLETE — excluded pending provenance** |
| 5 | Review Canvas, PDF and Text research/contracts | Cross-engine review identified raster/fixed-A4 PDF limitation and incomplete persisted RTL/PDF parity. | Engine research and coordinate/unit/angle review. | **COMPLETE — review activity; findings remain open** |
| 6 | Update and consolidate research documentation | Engine, candidate, contract, test-matrix and closure documents consolidated on research branch. | Files under `docs/architecture/` listed in repository tree. | **COMPLETE — documentation activity** |
| 7 | Audit remaining geometry_kit source files and upstream tests | Expanded static inspection of primitive families and corresponding upstream test sources. | Source/test reading only; no Dart tests/benchmarks/fuzz tests executed. | **COMPLETE — STATIC REVIEW ONLY** |
| 8 | Final Ramanujan disposition | Excluded from geometry adoption shortlist until official source/provenance is verifiable. | Explicit decision in Geometry research. | **COMPLETE — disposition recorded** |
| 9 | Review shared contracts across engines | P1/P2 architecture decisions recorded; P3 preservation invariant; P4/P6/P7 open; P5 deferred; P8 blocked. | Coordinate/unit/angle contract review, especially decision update section 15. | **COMPLETE AS A REVIEW — implementation gates remain** |
| 10 | Final evidence review and Phase 2 closure decision | Evidence reconciliation still incomplete; no closure approval. | CI run 44600789278 passed for exact commit, but device, geometry, text/PDF, Assets, recovery and performance gates remain. | **IN PROGRESS — PHASE 2 NOT CLOSED** |

### 15.4 Cross-engine contract register

| Contract | Decision/result | Implementation/evidence status |
|---|---|---|
| P1 — page coordinate frame | **DECIDED:** top-left origin, +X right, +Y down. | Shared adapters and corner/round-trip/multi-page/RTL/hit-test acceptance tests still required. |
| P2 — canonical unit | **DECIDED FOR FUTURE VERSIONED SCHEMA:** PDF points; legacy schema v1 frozen. | Schema v2 serializer/renderer/migration are not implemented; no automatic migration. |
| P3 — legacy preservation | **MANDATORY INVARIANT.** | Must be proven by fixtures and non-destructive migration/recovery tests. |
| P4 — mathematical angle frame | **OPEN.** | Define local frame, signed-angle and reflection behavior; execute invariants. |
| P5 — arc serialization | **DEFERRED.** | No typed arc payload in current document schema; decide with typed geometry schema. |
| P6 — precision/rounding | **OPEN.** | Define finite/range validation, calculation precision, serialization bounds and PDF conversion error. |
| P7 — text direction/metrics | **OPEN.** | Persist direction/runs/font metrics and compare same corpus in preview/PDF. |
| P8 — PDF page mapping | **BLOCKED.** | Replace raster/fixed-A4 path with independent canonical renderer and prove MediaBox/vector/text/font/extraction/print behavior. |

### 15.5 Phase 3 — separate register; not part of Phase 2 closure

**Phase 3 status: NOT STARTED / DEFERRED.** The separate branch `rebuild/feature-parity-audit` is a Phase 3 reference only. The legacy feature inventory and parity implementation must not be counted as Phase 2 engine completion or mixed into its closure.

| Phase 3 item | Evidence currently known | Status / boundary |
|---|---|---|
| Legacy feature inventory | Branch `rebuild/feature-parity-audit` identified in branch inventory; detailed parity work belongs here. | **DEFERRED.** Do not repeat or implement during Phase 2 closure. |
| Legacy behavior preservation | Approved project-wide requirement and P3 invariant. | **REQUIRED CONSTRAINT**, not authorization to start parity implementation. |
| Feature parity implementation | No Phase 3 implementation is authorized or recorded as started by this audit. | **NOT STARTED.** Requires Phase 2 closure and a separate approved Phase 3 plan. |

### 15.6 Evidence integrity and traceability rules

1. Each status above is tied to the named branch/path and, where available, the exact commit/run. A branch's test source is not evidence that the same code exists on `main`.
2. CI pass is scoped to commit `91af349445c7f8912650d41ceaba52b4d400ad8d` and run `44600789278`; it must not be generalized to later commits, handset behavior, PDF fidelity or print output.
3. The user's handset confirmation applies to BASELINE 01 commit `f9262d223f78e7f15d7898201ce00cb87fce2b2b` and the approved template coordinate/placement behavior only.
4. No result is marked PDF/print verified without an inspected exported PDF or physical print; none is established by the cited CI run.
5. No test is marked executed unless an execution record identifies the exact commit/run and result.
6. Research branch evidence is not merged into `main`; no branch, PR, issue, source code or template asset was changed by this register update.


---

## 16. Repository inventory closure — verified snapshot (2026-11-20)

**Inventory status: CLOSED for this read-only snapshot.** This closes the repository inventory exercise only. It does not close Phase 2, close GitHub PRs/issues, delete branches, or approve any merge.

### 16.1 Snapshot identity and code-baseline reconciliation

- Repository visibility: `private`; GitHub access verified after the visibility change.
- Snapshot branch/head: `main` at `6a8120a04f243e2c0058fd4be2f00b481693534b`.
- BASELINE 01: `f9262d223f78e7f15d7898201ce00cb87fce2b2b`.
- The current main history from BASELINE 01 to the snapshot consists of six documentation commits only: approved requirements, handoff, audit register, handoff/register linkage, expanded evidence ledger, and this continuity update. No application source or template asset commit follows BASELINE 01 in that ancestry.
- `reference/baseline-2026-11-20` points exactly to BASELINE 01 and is 0 commits ahead / 6 behind current main; comparison reports no file delta. This confirms it is the code reference, while current main carries the subsequent documentation.
- PR #21 is closed and merged by repository owner `Xhdkxnnd`; its merge commit is exactly BASELINE 01. Its head branch descends from PR #20, which descends from PR #19, which descends from PR #18. Thus the changes in PRs #18, #19 and #20 are included in the merged PR #21 baseline even though those three PR records remain open.
- The user-confirmed installed-device acceptance applies to BASELINE 01, including the corrected template coordinates/positions. Do not re-open this work based solely on old branches or historical issue text.

### 16.2 Complete branch inventory

GitHub returned 25 branches in one page. The following ahead/behind counts were freshly calculated against the snapshot `main` head above. Counts describe graph divergence, not merge readiness.

| Branch | Ahead | Behind | Association / finding | Inventory disposition |
|---|---:|---:|---|---|
| `main` | 0 | 0 | Default branch; documentation updated after BASELINE 01 | **REFERENCE** |
| `reference/baseline-2026-11-20` | 0 | 6 | Exact BASELINE 01 code commit; no file delta against main | **PRESERVE** |
| `experiment/english-layout-and-purple-rules` | 85 | 9 | PR #21, closed/merged; merge commit is BASELINE 01 | **MERGED BASELINE HISTORY** |
| `experiment/bilingual-exam-layout` | 23 | 9 | PR #20; ancestor of merged PR #21 | **SUPERSEDED BY BASELINE; PR STILL OPEN** |
| `feat/automatic-question-numbering-and-side-dividers` | 12 | 9 | PR #19; ancestor of merged PR #21 | **SUPERSEDED BY BASELINE; PR STILL OPEN** |
| `fix/preserve-side-panels-per-question` | 3 | 9 | PR #18; ancestor of merged PR #21 | **SUPERSEDED BY BASELINE; PR STILL OPEN** |
| `fix/dynamic-side-panels-audit` | 15 | 9 | PR #17; distinct continuation-label behavior, conflicts with current main test expectation | **OPEN — DECISION REQUIRED** |
| `feature/v2-background-on-44305341359` | 28 | 61 | PR #16; old implementation differs from current main renderer | **OPEN — STALE / DO NOT MERGE AS-IS** |
| `work/header-reference-alignment` | 6 | 55 | PR #15; old header-alignment experiment | **OPEN — STALE / PROTECTED TEMPLATE** |
| `feature/exact-official-exam-template` | 12 | 61 | PR #14; older template rebuild | **OPEN — STALE / PROTECTED TEMPLATE** |
| `fix/core-question-pagination` | 4 | 61 | PR #13; old pagination fix | **OPEN — FAILED CI / REASSESS AGAINST BASELINE** |
| `feature/vector-a4-template-engine` | 10 | 62 | PR #12; draft vector A4 renderer | **OPEN — FAILED CI / PROTECTED TEMPLATE** |
| `feature/vector-pdf-export` | 22 | 138 | PR #1; draft vector PDF/export recovery | **OPEN — FAILED CI / SHARED PDF GATE** |
| `fix/xml-dependency-resolution` | 2 | 62 | PR #9; dependency change overlaps main, importer patch differs | **OPEN — PARTIALLY SUPERSEDED / DO NOT MERGE AS-IS** |
| `feature/rebuild-template-text-layer` | 6 | 62 | PR #10; closed without merge | **CLOSED UNMERGED / HISTORICAL** |
| `feature/rebuild-template-text-layer-main` | 19 | 62 | PR #11, merged | **MERGED HISTORY** |
| `feature/automatic-question-pagination` | 16 | 66 | PR #6, merged | **MERGED HISTORY** |
| `feature/legacy-data-import` | 31 | 64 | PR #8, merged | **MERGED HISTORY** |
| `feature/legacy-math-symbol-picker` | 17 | 64 | PR #7, merged | **MERGED HISTORY** |
| `feature/official-exam-template` | 17 | 102 | PR #2, merged | **MERGED HISTORY** |
| `feature/question-formatting-controls` | 0 | 66 | PR #5, merged | **MERGED HISTORY** |
| `fix/arabic-template-overflow` | 0 | 69 | PR #4, merged | **MERGED HISTORY** |
| `architecture/modular-editor-foundation` | 1 | 49 | Standalone architecture proposal; one documentation file; no PR | **UNASSOCIATED PROPOSAL — RETAIN FOR OWNER DECISION** |
| `phase-2-engine-map` | 167 | 31 | Seven-engine research, contracts and PoC/test artifacts; no PR | **PHASE 2 RESEARCH — KEEP SEPARATE** |
| `rebuild/feature-parity-audit` | 14 | 62 | Legacy feature parity audit; no PR | **PHASE 3 — DEFERRED** |

No branch was deleted, renamed, moved, rebased, or merged during this inventory.

### 16.3 Complete pull-request inventory

There are 20 pull requests. The earlier snapshot omitted PR #7; this table corrects that omission. Issue #3 is not a PR.

| PR | Current GitHub state | Head / key evidence | CI / mergeability | Inventory disposition |
|---:|---|---|---|---|
| #21 | Closed, merged | `experiment/english-layout-and-purple-rules`; merge commit `f9262d2` | Verify **success** | **MERGED — BASELINE 01** |
| #20 | Open, draft | `experiment/bilingual-exam-layout`; ancestor of #21 | Verify **success**; merge state **dirty** | **Already represented in #21 baseline; administratively open** |
| #19 | Open | `feat/automatic-question-numbering-and-side-dividers`; ancestor of #20/#21 | Verify **success**; merge state **dirty** | **Already represented in #21 baseline; administratively open** |
| #18 | Open | `fix/preserve-side-panels-per-question`; ancestor of #19/#20/#21 | Verify **success**; merge state **dirty** | **Already represented in #21 baseline; administratively open** |
| #17 | Open, draft | `fix/dynamic-side-panels-audit`; distinct continuation-label behavior | Verify **success**; merge state **dirty** | **Conflicting behavior; decision required** |
| #16 | Open | `feature/v2-background-on-44305341359` | Verify **success**; merge state **dirty** | **Old implementation; do not merge as-is** |
| #15 | Open, draft | `work/header-reference-alignment` | Verify **success**, two `analyze-and-test` checks **failure**; merge state **dirty** | **Old WIP; do not merge as-is** |
| #14 | Open, draft | `feature/exact-official-exam-template` | Verify **success**; merge state **dirty** | **Old template implementation; protected baseline takes precedence** |
| #13 | Open | `fix/core-question-pagination` | Verify **failure**; merge state **dirty** | **Reassess current baseline before any reuse** |
| #12 | Open, draft | `feature/vector-a4-template-engine` | Verify **failure**; merge state **dirty** | **Old renderer; do not merge as-is** |
| #11 | Closed, merged | `feature/rebuild-template-text-layer-main` | Merged | **MERGED HISTORY** |
| #10 | Closed, not merged | `feature/rebuild-template-text-layer`; base was `fix/xml-dependency-resolution` | Closed without merge | **HISTORICAL / NO ACTION** |
| #9 | Open | `fix/xml-dependency-resolution` | Verify **success**; merge state **clean** | **Dependency overlap only; importer patch is stale** |
| #8 | Closed, merged | `feature/legacy-data-import` | Merged | **MERGED HISTORY** |
| #7 | Closed, merged | `feature/legacy-math-symbol-picker` | Merged | **MERGED HISTORY** |
| #6 | Closed, merged | `feature/automatic-question-pagination` | Merged | **MERGED HISTORY** |
| #5 | Closed, merged | `feature/question-formatting-controls` | Merged | **MERGED HISTORY** |
| #4 | Closed, merged | `fix/arabic-template-overflow` | Merged | **MERGED HISTORY** |
| #2 | Closed, merged | `feature/official-exam-template` | Merged | **MERGED HISTORY** |
| #1 | Open, draft | `feature/vector-pdf-export` | Verify **failure**; merge state **dirty** | **Unmerged PDF proposal; shared PDF gate remains open** |

**Counts:** 11 open; 8 closed/merged; 1 closed/unmerged. No PR was changed during the inventory.

### 16.4 Verified overlap and conflict findings

1. **PR #18 → #19 → #20 → #21 ancestry:** GitHub commit comparison confirms each later branch descends from the prior one. PR #21 was merged as BASELINE 01. The main-branch `question_side_panels.dart` blob is identical to the PR #21 branch blob; main also contains exam-language persistence, English direction/ordinal behavior, question-group label preservation, dividers, and their tests. PRs #18–#20 are therefore not candidates for a second merge. Their open GitHub records are administrative leftovers; closure is an owner decision.
2. **PR #17 is not in that ancestry.** Its branch passes a CI run but changes continuation-page semantics: its test expects the side-panel labels to repeat on later-page fragments, while the current main test explicitly expects the continuation label to be empty. Its description also claims distinct left/right outline colors, but the branch code and test use one shared `outlineColor`. This PR needs a product decision and correction/rebase before it can be considered.
3. **PR #9:** main already declares `xml: ^7.0.1`, so the dependency constraint itself is present. However, the branch's `legacy_import_service.dart` differs from main: its import layout starts at y=275 and uses a bottom threshold of 805, while main starts at y=185 and uses 758. The branch also carries older logo asset declarations. Do not merge the whole PR merely to obtain a dependency change already present.
4. **PR #16:** the official v2 background asset exists on main and the current main template references it. The PR #16 template/editor implementation is not identical to current main and is dirty against main; the asset being present does not make the old PR patch safe to merge.
5. **PRs #1/#12/#13:** each has a failed verify check and a dirty merge state. Their branches are not approved substitutes for the current baseline.
6. **PRs #14/#15:** despite a successful verify check on #14 and one successful job on #15, both are dirty against current main and modify protected template/header code. PR #15 also has two failed analyze-and-test checks. Neither is merge-ready.
7. **PR #17/#18/#19/#20:** green CI on their historical heads does not override current merge conflicts or the main-branch behavior. In particular, #18–#20 are already included in #21's merged baseline.
8. **PDF & Print:** main's current export path captures each rendered page with `toImage`, encodes PNG, and embeds the bitmap on an A4 PDF page. The PDF also carries an editable project JSON attachment. It is not an independent vector/text renderer; PR #1 remains an unmerged, failed-CI proposal. PDF fidelity remains an open Phase 2 shared-system gate.

### 16.5 Complete issue inventory

| Issue | State | Verified meaning | Disposition |
|---:|---|---|---|
| #3 | Open | Historical report of template coordinate/text-layout defects. The user later confirmed the installed BASELINE 01 handset build corrected the coordinates/positions and was tested. | **Technically resolved for BASELINE 01 by user confirmation; administratively open. Do not reopen the fix.** |
| #22 | Open | Explicitly deferred request for seven independent integer question-grade inputs, Arabic singular/plural wording, automatic total and persistence; row 3 remains blank for handwriting. | **DEFERRED to a later build; keep out of Phase 2 and do not implement without the specified authorization.** |

The repository's issues endpoint returned only these two non-PR issues. No issue comments were present on #3 or #22 at the snapshot.

### 16.6 CI and evidence snapshot

- BASELINE 01 commit `f9262d2`: Flutter CI run `44748005901` — **success** (dependency resolution, analyze, tests, release APK build and artifact upload).
- PR #21 head `a165b0d`: verify — **success**; PR merged to BASELINE 01.
- Current main head at snapshot `6a8120a`: workflow run `44776042644` was **in progress** when inspected. This head contains documentation updates only; do not report that run as passed until GitHub reports completion.
- Earlier documentation head `22c7c10`: workflow run `44773999864` — **success**.
- Phase 2 research branch head `7b0be7b`: verify — **success** for that exact branch commit. This does not mean all seven engine acceptance gates passed or that the research branch is merged.
- Historical PR checks are recorded above and are scoped to the exact head commits inspected. A green historical check does not establish current mergeability, device acceptance, PDF inspection or print verification.

### 16.7 Inventory closure decision

**Repository inventory: CLOSED as a documented, read-only snapshot.**

The inventory now accounts for:
- all 25 branches and their exact ahead/behind relationship to main;
- all 20 PRs, including the previously omitted PR #7;
- both non-PR Issues (#3 and #22);
- the current main code baseline and its documentation-only commits;
- the #18/#19/#20/#21 ancestry and the distinct #17 behavior conflict;
- the dependency overlap and stale importer changes in #9;
- the CI evidence and its exact commit scope;
- the separate Phase 2 research and Phase 3 feature-parity branches.

No source code, template asset, branch ref, PR state, or issue state was changed. Open PRs/issues and historical branches remain on GitHub; their cleanup is not required to close this inventory and remains an explicit owner decision.

**Next project stage:** proceed to Phase 2 only. Phase 2 is still **NOT CLOSED**; the inventory closure is not a Phase 2 approval. Phase 3 remains **NOT STARTED / DEFERRED**.


---

## 17. Phase 2 kickoff — Text Engine v1.2 alignment (2026-11-20)

**Phase 2 is now the active stage following formal inventory closure.** This is a kickoff/research checkpoint, not a Phase 2 closure or production implementation approval.

### 17.1 Current Phase 2 branch state

- Research branch: `phase-2-engine-map`.
- Latest branch head after the documentation checkpoint: `2274520dba722aac8cc1ffbe85043ceb5bfa94b6`.
- Compared with main at `b2baf67ab157bdbd2460853117520b5163ec07a5`: **171 ahead / 35 behind**. It remains diverged and must not be merged wholesale.
- Four Phase 2 documentation files were refreshed and fetched back successfully: Text Engine Research, Roadmap Progress Audit, Final Closure Review, and Project Handoff/Continuity.
- The branch-local `docs/requirements/REQUIREMENTS_SPEC.md` is v1.1 and is historical. The authoritative approved specification is `REQUIREMENTS_SPEC_v1.2.md` on main (blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`). New Phase 2 work must follow v1.2.
- Latest CI for the new Phase 2 documentation head was in progress at inspection (run `44778284841`). Earlier code/research head `7b0be7bc` passed run `44625494862`, including Analyze, Test, release APK build and artifact upload; artifact ID `14579586553`, size 31,393,195 bytes. This earlier run is scoped to its exact commit and is not a handset/PDF/print acceptance result.

### 17.2 Text Engine source-backed gap assessment

| Requirement / concern | Current evidence | Status |
|---|---|---|
| Arabic RTL and English LTR | `ExamDocument.examLanguage` persists `ar`/`en` at exam level; editor uses that value for question direction. | **PARTIAL** — no per-paragraph direction or mixed-direction run model. |
| Mixed Arabic/Latin content | Text PoC covers a mixed string in a TextField; main renderer selects direction at exam level. | **OPEN** — cursor/selection/IME boundaries and nested runs not proven on physical Android. |
| Persisted rich text | Main `ExamElement` stores content, fontSize, bold, italic and textAlignment. | **OPEN** — no persisted text runs, font family, paragraph direction, line-height/baseline or shaping metadata. |
| Arabic kashida — REQ-TEXT-006 | Approved in v1.2 as verify-required. No source/test evidence of a kashida workflow was found in main. | **OPEN** — behavior and allowed insertion/justification policy must be specified and tested. |
| Preview/PDF shaping | Main PDF export captures the rendered widget as PNG on fixed A4. | **BLOCKED for parity evidence** — current output cannot prove selectable text, PDF shaping or embedded-font metrics. |
| Text renderer candidate | Native Flutter Text/TextSpan/TextPainter/EditableText is the baseline; Quill is a challenger; `pdf_text_shaper` is a PDF PoC candidate only. | **RESEARCH ONLY** — no package selected or installed. |

The existing `text_rtl_poc_test.dart` covers constrained Arabic RTL wrapping/measurement, styled spans and basic editable-field input. Phase 2 CI passed for an earlier exact branch head, but this does not prove physical Android cursor/IME behavior, kashida, persisted text semantics, or PDF/print parity.

### 17.3 Current next task

**Text Engine contract and corpus alignment against requirements v1.2.** Define a minimal versioned text-block/run contract while keeping schema v1 frozen; extend the shared corpus to Arabic punctuation/diacritics/kashida, mixed Arabic–Latin runs, English paragraphs in Arabic exams, numerals, narrow-width wrapping, selection/caret, paste and IME composition; compare native Flutter with Quill only if the baseline cannot satisfy the required editing operations; evaluate PDF shaping separately. Record authored tests, executed CI, Android device evidence, PDF inspection and physical print as separate evidence classes.

No production code, schema, package dependency, PDF exporter, template asset, branch merge, PR state or issue state was changed in this kickoff. Issue #22 remains deferred to its specified later build. The approved template remains protected.

**Phase 2 status: OPEN / IN PROGRESS. Phase 3: NOT STARTED / DEFERRED.**


---

## 18. Text Engine contract draft and candidate evidence (2026-11-20)

### 18.1 Clean Phase 2 work branch

- Created `phase-2/text-engine-v1.2` from main head `b482aed0d123cd825d827673df2fd4987f28cc60`.
- Current head: `81f621169e7b6fc858f3e5a499a931a4a8501230`; comparison to main: **3 ahead / 0 behind**.
- Its only changes are the new `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` and a branch-local CI workflow filter that enables pushes to `phase-2/**`. No application source, schema, dependency, asset or template file changed.
- The branch is cleanly based on the installed/tested baseline and the current approved requirements v1.2. The older `phase-2-engine-map` branch remains a separate, diverged research reference and is not merged.

### 18.2 Text Engine design findings

- The contract draft is explicitly **not approved for production implementation**. It preserves schema v1 and treats a richer text-block/run model as a future versioned design.
- Current candidates: Flutter native Text/TextPainter/EditableText remains the baseline; Quill is a challenger; PDF shaping is a separate evaluation.
- Current package metadata snapshot:
  - `flutter_quill` 11.6.0 is MIT and requires Dart 3.12.
  - `pdf_text_shaper` 1.1.1 is Apache-2.0, requires Dart 3.13+, documents `pdf ^3.13.0`, and uses `ffi`/`harfbuzz_ffi`. It supports Android, but the documentation says complex nested mixed-bidi is not a complete Unicode Bidi Algorithm implementation and that vector glyph paths can increase PDF size. The app currently uses `pdf ^3.11.3` and declares a lower Dart SDK bound of 3.4.0; adoption would require a deliberate SDK-floor and PDF dependency decision.
  - `arabic_pdf_fixer` 1.0.0 is an unverified-publisher wrapper over `pdf_text_shaper`; it is not selected.
  - Current stable Flutter 3.50.0 bundles Dart 3.14.0. The repository workflow uses an unpinned `stable` channel; record the exact toolchain on candidate PoC runs.
- Kashida evidence: Unicode classifies U+0640 as Join_Causing; W3C warns that naive Tatweel insertion can look poor and affect copy/paste/search. REQ-TEXT-006 therefore needs an explicit manual-source versus layout-time-justification policy. Do not mutate canonical source text silently.
- No package has been installed or selected. No production code, schema, PDF exporter or template was changed.

### 18.3 CI status and next gate

- Branch-local workflow filter now includes `phase-2/**`; it is not a main-branch workflow change.
- The run for the workflow-filter commit `db25c616` was in progress when checked; the latest run for the evidence addendum commit `81f62116` was pending. Do not report either as passed until GitHub records completion.
- Next Text Engine gate: review the contract, resolve the kashida policy, extend the shared corpus, then run candidate PoCs and device/PDF/print evidence separately.
- Phase 2 remains **OPEN**; Phase 3 remains **NOT STARTED / DEFERRED**.


---

## 19. Live repository and Phase 2 branch verification (2026-11-20)

This addendum supersedes only the live-head, branch-divergence and CI-in-progress statements in earlier snapshots. It does not reopen the closed inventory or change any project decision.

### 19.1 Current main and protected baseline

- Current `main` head verified: `9bd671698375a4c4279895ab94cd39be434c6f89`. Comparing `main` with this exact commit returns **identical**.
- Repository visibility remains **private**. The linked GitHub connection reports `pull=true`, `push=true`, and `admin=true`.
- `reference/baseline-2026-11-20` remains exactly BASELINE 01: `f9262d223f78e7f15d7898201ce00cb87fce2b2b`.
- Comparing that reference with current `main` returns **14 commits ahead / 0 behind**. The complete file delta contains exactly three added documentation files: `REQUIREMENTS_SPEC_v1.2.md`, `docs/project/PROJECT_AUDIT_REGISTER.md`, and `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md`. No application source, test, dependency, template asset or other runtime file differs from BASELINE 01.
- Section 16 remains the formal repository-inventory closure. Its `main` head `6a8120a` is the historical closure snapshot; the later commits are documentation-only and do not invalidate the inventory findings. Do not repeat or reopen the inventory absent a material repository change.

### 19.2 Current Phase 2 branch relationships

| Branch | Verified relationship to current `main` | Verified scope | Disposition |
|---|---|---|---|
| `phase-2/text-engine-v1.2` | **3 ahead / 2 behind**; its base `b482aed0` is 3 commits behind current main | Exactly `.github/workflows/flutter-ci.yml` (one-line workflow-filter change) and `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | Keep separate; review the contract and branch CI scope before any merge |
| `phase-2-engine-map` | **171 ahead / 39 behind** | Research docs plus application changes in `lib/data`, `lib/features/editor`, `pubspec.yaml`, and PoC/integration tests | Keep isolated as research; do not merge wholesale |

Both branch heads were checked against their recorded exact commits: `phase-2/text-engine-v1.2` matches `81f621169e7b6fc858f3e5a499a931a4a8501230`; `phase-2-engine-map` matches `2274520dba722aac8cc1ffbe85043ceb5bfa94b6`. The 3-ahead/0-behind figure for the clean Text Engine branch is valid only against its original base `b482aed0`, not against today's `main`.

### 19.3 Refreshed CI status

- Main documentation head run `44776042644` (the run previously recorded as in progress) is now **cancelled**. Do not describe it as a pass.
- Run `44778284841` is **success** for branch `phase-2-engine-map`, exact head `2274520dba722aac8cc1ffbe85043ceb5bfa94b6`; artifact `14652485993` (`professional-exam-editor-apk`) was produced.
- Run `44778284841` does **not** validate `phase-2/text-engine-v1.2`; it belongs to `phase-2-engine-map`. No CI pass is claimed here for the clean Text Engine branch's exact head.
- CI success remains limited to the exact workflow commit and does not establish physical Android editing acceptance, PDF parity, print output or production readiness.

### 19.4 Stage boundary and next gate

- **Repository inventory: CLOSED.**
- **Phase 2: OPEN / ACTIVE.** Current first gate remains Text Engine contract/corpus alignment against approved requirements v1.2, including mixed Arabic/Latin runs, paragraph direction, cursor/selection/IME behavior, kashida policy and separate PDF shaping evidence.
- **Phase 3: NOT STARTED / DEFERRED.** Keep `rebuild/feature-parity-audit` separate; do not mix Phase 3 parity work into Phase 2.
- BASELINE 01 and its user-confirmed template geometry remain protected. No template, geometry, application source, dependency, PR, issue or branch-ref change is authorized by this documentation update.


## 20. Native Flutter test expansion and CI evidence checkpoint (2026-11-20)

### 20.1 Owner-approved operating decision
- Record the green CI checkpoint for the exact validated commit; keep PR #24 open as a draft and do not merge it.
- Text Engine remains **not approved for production**.
- `schema v1`, production source and approved template geometry remain frozen.
- Expand the shared 102-case corpus incrementally, with independent evidence tracks for CI, physical Android, PDF/preview and print.

### 20.2 Test assets and current counts
- PR #24: `https://github.com/Xhdkxnnd/exam-editor-pro/pull/24`; state open, draft=true, merged=false; base `main`; head branch `phase-2/native-flutter-test-starter-verify`.
- Native starter: `test/engine_poc/native_text_engine_corpus_test.dart`; 33 test cases authored after adding 16 cases to the original 17.
- Shared matrix: `docs/architecture/PHASE-2_SHARED_TEXT_TEST_CORPUS.md`; 102 planned cases across ten suites; still open.
- Contract: `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md`; review disposition remains reviewed with open items, not production-approved.

### 20.3 CI evidence and limitations
- Original 17-case starter checkpoint: commit `a099abbc64e9f02f8d4ed98f7f9fef8f48936c13`; successful Flutter CI run `44788583066` (same exact head SHA). Analyze, Test, Release APK build and artifact upload passed.
- Expansion: 16 additional cases authored; total 33. These new cases are not passed until CI executes the latest head.
- Run `44791102491` on intermediate commit `a3af7a0db2be5a900197e6a27ef6c689331968db` was cancelled during rapid updates; it is not a test failure.
- Run `44791135088` was in progress on intermediate commit `3602ebe87dc8375ccfc9784d8c8c0ef8476ed6b2`. Contract text was subsequently updated, producing latest head `84f19bfae45bc2f33114b5cdb9cb0a97885228fc`; require a green run for that exact SHA before marking the expansion executed/passed.
- CI does not establish physical Android keyboard/IME/caret/selection, visual bidi correctness, automatic-kashida quality/performance, PDF shaping/extraction/parity or physical print.

### 20.4 Scope and next gate
- PR #24 changes only three paths: Text Engine contract draft, shared test corpus, and native test starter.
- No production source, dependency, schema, PDF pipeline, template geometry or Phase 3 feature was changed.
- Next: verify CI at the exact latest head, then continue adding bounded test coverage from the 102-case matrix. Keep device, PDF and print evidence separate.
- Repository inventory remains CLOSED; Phase 2 remains OPEN / ACTIVE; Phase 3 remains NOT STARTED / DEFERRED.


### 20.5 Count correction
A recount of test declarations confirms 17 newly added cases and **34 authored cases total** (17 original + 17 new), not 33. The latest 17 cases remain pending CI on the current branch head. This correction supersedes the earlier count above; do not mark the expansion passed until CI for the exact latest SHA is green.


## 16.8 Latest native Flutter corpus CI result (2026-11-20)

**Verified result: SUCCESS.** GitHub Actions run `44791398754` completed successfully for exact PR #24 head `e282615785abcab664a15226419d1d388d8a1a8b` on `phase-2/native-flutter-test-starter-verify`, targeting `main`.

- Job `verify` (ID `136479790579`): completed / success.
- Successful steps: checkout; Flutter setup; Android scaffold generation; Android compile SDK configuration; app display-name configuration; dependency resolution; Analyze; Test; Build APK; Upload APK.
- Artifact: `professional-exam-editor-apk`, ID `14656074765`, 33,640,937 bytes, SHA-256 `3b721fdf8bbe00a7ee90a50ad1a9b61313749f07f5cd05f54f7f345ddaa6498b`; not expired at time of verification.
- Test source count: **34 authored cases (17 original + 17 added)**. This is not the same as the 102 planned shared-corpus cases; cases not implemented remain Not run.
- This success supersedes the prior pending status for run 44791398754 and the earlier incorrect total-count wording in Section 20.2/20.3. The corrected count is 17 newly added / 34 total.
- Evidence scope: successful CI analysis, test command, APK build and artifact upload for this exact SHA only. It does not prove physical Android device/IME/caret/selection behavior, full visual bidi/shaping correctness, automatic-kashida quality or performance, PDF shaping/text extraction/font embedding/parity, or physical print output.
- PR #24 remains open, draft, unmerged. CI success is not merge approval.
- No production source, dependencies, schema, PDF pipeline, template geometry, or Phase 3 work was changed by this checkpoint. Schema v1 remains frozen.

**Disposition:** retain PR #24 for review; next evidence gates remain any required physical Android checks and separate PDF/print validation. Repository inventory CLOSED; Phase 2 OPEN / ACTIVE; Phase 3 NOT STARTED / DEFERRED.


## 21. Review of native text test results and handset evidence gates (2026-11-20)

### 21.1 Exact CI checkpoint
- PR #24 is open, draft=true, merged=false; head `e282615785abcab664a15226419d1d388d8a1a8b`.
- Workflow run `44791398754` completed successfully on the exact PR head. Job `verify` passed Analyze, Test, Build APK and Upload APK.
- The source contains 34 test declarations: 33 with shared-corpus IDs and one supporting probe `NATIVE-EDIT-01`. CI success proves execution of the Flutter test command on this commit, not acceptance of all 102 planned cases.

### 21.2 Traceability defects found
| Test declaration | Current assertion scope | Matrix definition | Disposition |
|---|---|---|---|
| T02-06 | Styled TextSpan/source retention | Nested mixed-direction punctuation | ID mapping mismatch; do not count as T02-06 coverage |
| T05-09 | Larger font size increases line-box height | Line-height variation | Partial/incorrect mapping; requires a distinct line-height fixture |
| T07-01 | TextField accepts mixed Arabic/Latin and checks end selection | Visual caret movement in Arabic | Widget smoke test only; not caret-movement acceptance |
| NATIVE-EDIT-01 | TextField accepts precomposed Arabic with tashkeel | No shared corpus ID | Supporting probe; keep separate from 102-case count |

### 21.3 Handset visual verification plan — not yet executed
- Arabic shaping/diacritics: T01-01, T01-02, T01-03, T01-04, T01-05, T01-09.
- Mixed bidi/URLs/email: T02-01, T02-03, T02-04. Matrix T02-06 additionally needs a new nested-punctuation visual fixture; the current test does not cover it.
- Digits and mathematical order: T03-01, T03-02, T03-03, T03-05, T03-06, T03-07, T03-09.
- Layout and wrapping: T05-01 to T05-05, T05-07, T05-08 and T05-09. Inspect exact line breaks, line boxes, whitespace and clipping.
- Physical editing: T07-01 and NATIVE-EDIT-01 need actual Android keyboard/IME follow-up. Also test visual caret movement in RTL/LTR runs, backspace/delete at grapheme boundaries, selection and keyboard-language switching; these behaviors are not proven by tester.enterText.
- Manual Tatweel: T04-01 requires visible shaping inspection as well as source preservation. Automatic kashida has no executable acceptance test in the current 34 declarations.
- Persistence on handset: T02-09, T08-01, T08-03 and T08-04 can be smoke-checked through save/close/reopen; do not confuse data round-trip with visual parity.

### 21.4 Separate evidence still missing
- Real-device keyboard/IME composition and language switching.
- Full visual bidi, Arabic shaping and selection/caret behavior.
- Font fallback and missing-glyph reporting.
- Automatic-kashida visual quality, source immutability and benchmark comparison.
- PDF glyph shaping, searchable text/extraction, font embedding and preview/PDF parity.
- Physical 100% print, margins and clipping.

No handset, PDF or physical-print test is claimed as executed by this review. Each result must record device/build/toolchain/font/fixture and an inspectable evidence artifact. Keep CI, Android, persistence, PDF and print evidence classes separate.

### 21.5 Controls and next gate
- No production code, template geometry, dependencies, schema v1, PDF pipeline or PR state was changed.
- PR #24 remains open/draft/unmerged; Text Engine is not production-approved.
- Repository inventory remains CLOSED; Phase 2 OPEN/ACTIVE; Phase 3 NOT STARTED/DEFERRED.
- Next: execute the handset visual checklist, correct the three traceability mismatches, then update the 102-case matrix only where the corresponding evidence exists.


## 22. Product vision clarification — seven-engine user value (2026-11-20)

The owner requested a product-level explanation before continuing device verification because the current application already supports editing and printing. This section records the intended value framing only; it is not an implementation approval or acceptance result.

| Engine | Intended user-visible outcome | Important boundary |
|---|---|---|
| E1 Page & Canvas | More precise page workspace, zoom/pan, selection, object movement/resizing and alignment | Preserve the approved template and legacy document geometry |
| E2 Text | Reliable Arabic shaping/RTL, mixed Arabic-English/numbers, formatting, cursor/IME and line layout | Schema v1 remains frozen; preview/PDF parity is unproven |
| E3 Mathematics & Matrix | Structured fractions, roots, powers, equations, nested expressions and matrices | Renderer candidate not selected; source round-trip and PDF output need evidence |
| E4 Geometry | Editable geometric constructions, measurements, intersections and constraints | Geometry kernel correctness/numerical policy remains open; no package approved |
| E5 Chemistry | Structured chemical formulas, subscripts/superscripts and reaction notation | Offline behavior, editable source and export remain unverified |
| E6 Assets | Stable image/asset references, replacement, portability and recovery | Gallery/device lifecycle, backup/restore and atomicity remain unverified |
| E7 Exam & Question | Typed question/fragment structure, ordering, numbering, marks and page-flow semantics | Contracts, persistence and migration acceptance remain open |

PDF & Print is a shared output/integration system, not an eighth engine. Its intended role is to render the canonical document consistently and independently of the editor viewport. The current main-branch export is raster capture on fixed A4; vector/text rendering, page mapping, font embedding, text extraction, preview parity and physical print acceptance remain open.

The target vision is an integrated exam-authoring application in which these engines cooperate behind the existing product experience; they do not necessarily appear as seven new menu items. The current working baseline and approved template are protected. This clarification authorizes no production changes, schema migration, dependency adoption, PR merge or Phase 3 work. Phase 2 remains OPEN; Phase 3 remains DEFERRED.


## 23. Strategic completeness review — engine count versus product capability (2026-11-20)

**Finding:** Seven specialist engines are a reasonable domain decomposition for a professional exam-authoring application, but engine count is not a measure of competitive completeness. No distinct eighth specialist engine is justified at this point.

### Shared platform foundations already identified
The engine-map research explicitly lists these as shared infrastructure, not extra engines: Document Core/schema and stable IDs/migrations; Command & History (Undo/Redo); persistence/autosave/recovery/integrity; managed asset storage and references; independent PDF/Print renderer; font registry/embedding/measurement consistency; and test infrastructure. These are critical workstreams and must not be treated as optional glue.

### Capability coverage recommendations
| Capability | Initial ownership recommendation | Status |
|---|---|---|
| Question bank, reusable items, taxonomy, exam blueprint, marks/difficulty rules, exam assembly | E7 Exam & Question | Candidate scope expansion; not approved implementation |
| Exam validation (missing marks, numbering, overflow, missing assets, unsupported glyphs) | Cross-engine validation service coordinated with E7 and Document Core | Candidate platform service |
| Templates/document library and sharing | Platform/workspace service | Future strategic option |
| Cloud sync, collaboration, conflict resolution and version history | Platform service, only if multi-device/team workflow is a product goal | Future strategic option |
| Accessibility and localization | Cross-cutting product requirements | Needs requirements audit |
| Exam analytics and institutional workflow | Separate product capability only if target customers require it | Future strategic option |

### Recommendation and boundaries
1. Define target customers and workflows before adding another engine.
2. Conduct a capability-to-owner matrix across all seven engines and shared services; identify gaps, overlaps and acceptance evidence.
3. Prefer extending E7 with assessment-design capabilities or creating a bounded shared service over adding an eighth engine solely for symmetry.
4. Treat collaboration/cloud, analytics and institutional workflows as strategic options, not mandatory scope for the current offline-capable editor.
5. Preserve the working baseline, approved template and frozen schema v1. No production implementation, dependency adoption, PR #24 merge or Phase 3 start is authorized by this review.

**Disposition:** seven engines retained as the current architecture map; no eighth engine selected. Phase 2 remains OPEN; Phase 3 remains DEFERRED.


## 24. Proposed first application update scope (2026-11-20)

Recorded a provisional first-update scope for planning: stabilize the existing editor baseline; complete Arabic text editing validation; strengthen core E7 question authoring; add document-quality checks; improve PDF/print parity; and strengthen persistence/recovery. Usability refinements follow only after these foundations are verified.

This is a planning proposal, not implementation approval. Phase 2 remains open; Phase 3 remains deferred. No eighth engine, cloud collaboration, institutional administration, analytics, automatic exam generation, schema v1 change, template-coordinate change, production text-engine adoption, or PR #24 merge is authorized by this entry.

Evidence and acceptance must distinguish CI from physical Android, PDF, and printer validation. The scope remains provisional pending confirmation of the initial target user segment.


## 25. Assessment Design — strategic capability candidate (2026-11-20)

Recorded user interest in a potentially high-impact expansion of E7: searchable/classifiable question bank; learning-objective and topic tagging; assessment blueprint for marks and difficulty distribution; balanced question selection and exam assembly; multiple exam forms; and coverage/balance validation.

Classification: candidate E7 capability, not an approved eighth engine, not part of the committed first-update scope, and not implementation authorization. Its value is shifting the product from document composition toward assessment design. Dependencies include stable question/document models, metadata and validation contracts, and a defined target-user workflow.

Required sequence: close Phase 2 and stabilize core editor/text/persistence/PDF-print foundations first; then scope Assessment Design separately. No schema v1 or production code changes are authorized.


## 26. Real-device Arabic/diacritics session prepared (2026-11-20)

**Status: PREPARED / NOT YET EXECUTED.** First handset gate is T01-01, T01-02, T01-03, T01-04, T01-05, and T01-09 on the user's installed BASELINE 01 (f9262d223f78e7f15d7898201ce00cb87fce2b2).

Visual inspection targets: joining and non-joining letter forms, Arabic shaping, diacritic attachment/visibility, clipping/overlap, narrow-width wrapping, and long-paragraph layout. Prepared fixtures:
- T01-01: السؤال الأول: اشرح العلاقة بين الكتلة والطاقة، ثم اذكر مثالًا من الحياة اليومية.
- T01-02: بابٌ نورٌ
- T01-03: درس زار ورد
- T01-04: مُعَلِّمٌ يَقْرَأُ النَّصَّ
- T01-05: الشَّمْسُ مُشْرِقَةٌ
- T01-09: repeat the T01-01 paragraph several times in a narrow text area.

Use a temporary/disposable document, never the approved template or existing work. For each case record handset model, Android version, exact app/build identity, font if known, fixture, Pass/Fail/Blocked, and screenshot evidence. PR #24 widget tests and CI are separate evidence; source-string retention or TextPainter metrics do not prove visual shaping/diacritic placement.

No real-device test has been run yet. Do not mark any case passed until the user supplies clear device evidence. No app code, template, schema v1, or PR #24 status changed.


## 27. Handset Arabic shaping results — first visual batch (2026-11-20)

The user's two handset screenshots provide visual evidence for T01-01 and T01-02 through T01-05 on the installed BASELINE 01, as identified by the user. The user clarified that the newly created exam is only a test workspace; they have no real exams.

| Case | Result | Evidence summary |
|---|---|---|
| T01-01 | **Pass (visual)** | Arabic paragraph shaping and RTL wrapping appear correct; no visible clipping/overlap |
| T01-02 | **Pass (visual)** | Connected forms and tanween visible |
| T01-03 | **Pass (visual)** | Non-joining forms render as expected |
| T01-04 | **Pass (visual)** | Tashkeel and shadda visible without obvious collision |
| T01-05 | **Pass (visual)** | Shadda and vowel marks visible without obvious clipping |

Scope is limited to visual inspection of the supplied screenshots, not exhaustive glyph conformance. Handset model, Android version, exact build metadata read from the app, and font identity were not captured. T01-09 (long paragraph in a narrow field) remains not executed. PDF and physical-print evidence remain separate and untested. No application source, template, schema, dependency, PR or branch was changed; PR #24 remains draft/open/unmerged and the Text Engine remains unapproved for production.


## 28. T01-09 long-paragraph handset observation (2026-11-20)

The third handset screenshot shows the T01-01 paragraph repeated five times in the current question area. All five instances are visible, each wraps to two lines, and no obvious clipping, line overlap, or diacritic collision is apparent. Paragraph spacing remains legible.

**Disposition: PARTIAL PASS.** Evidence supports long-content wrapping in the displayed question area, but does not establish the planned narrow-field behavior because the field is not demonstrably narrow. Narrow-width wrapping/clipping remains open; do not mark T01-09 fully passed. PDF and physical-print checks remain separate and untested. Device model, Android version, exact build metadata, and font identity remain unrecorded. No app source, template, schema, dependency, PR or branch changed. PR #24 remains draft/open/unmerged; Text Engine is not production-approved.


## Handset mixed-script visual results — 2026-11-20

Evidence: three user-supplied screenshots from the installed BASELINE 01 handset session. Results are visual observations only; handset model, Android version, exact build metadata read from the app, and font identity were not captured.

| Case | Fixture / coverage | Result | Evidence and limits |
|---|---|---|---|
| T02-01 | Arabic RTL paragraph containing English identifiers TextPainter, RTL and LTR | **Pass (visual)** | Arabic/Latin runs remain readable and in expected visual order; paragraph wraps; no obvious clipping or overlap in the screenshot |
| T03-01 | Mixed Arabic and Western/Arabic-Indic digits with 25 + 17 = 42 | **Pass (visual)** | Digits and arithmetic operators are legible in the Arabic paragraph; no obvious reversal or collision. This case was temporarily called T02-02 in chat; normalized here to T03-01 to match the shared corpus suite for digits/math |
| T02-03 | Mixed Arabic/Latin text with (Hello World), quoted Text, digits, punctuation and RTL/LTR terms | **Pass (visual)** | Parentheses, quotation marks, Latin runs and punctuation remain visually readable; multi-line wrapping appears correct; no obvious clipping or overlap |

These passes are limited to the displayed fixtures and screenshots. They do not establish cursor/selection/IME behavior, nested TextSpan behavior, all bidi edge cases, PDF shaping/extraction, or print parity. Do not treat the exploratory fixture as proof of untested shared-corpus cases.

**Next handset fixture:** a combined Arabic diacritics/shadda/tanween/hamza and mixed-English case is prepared in chat but **not yet executed**; do not record a result until its screenshot is received. Continue using a disposable test document. No application source, template geometry, schema v1, dependency, PR, issue or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T01-COMBO-01 — handset diacritics/mixed-script visual check (2026-11-20)

Evidence: one user-supplied screenshot from the installed handset app. The displayed text contains Arabic with visible diacritics, shadda in the word الشدة, hamza-bearing forms, the English token "Education" in parentheses, and multi-line Arabic/Latin mixed text. Visual inspection shows readable Arabic shaping, legible Latin text, expected RTL/LTR presentation, and no obvious diacritic collision, clipping, or line overlap in the visible area.

**Disposition: PARTIAL PASS.** The screenshot does not show the complete prepared fixture: the intended examples كِتابٌ، كِتابًا، كِتابٍ and لَمْ يَكْتُبْ are absent from the rendered text. Therefore the three tanween forms and the targeted sukoon case were not actually exercised and must remain unverified. Do not record a full pass for tanween or sukoon. Other visible elements are visual passes only, not exhaustive shaping conformance.

Handset model, Android version, exact build metadata read from the app, and font identity remain unrecorded. No app source, template geometry, schema v1, dependency, PR, issue, or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T01-COMBO-02 — handset tanween/sukoon/shadda visual check (2026-11-20)

Evidence: one user-supplied screenshot from the installed handset app showing the targeted fixture: كِتابٌ، كِتابًا، كِتابٍ; لَمْ يَكْتُبْ، مُعَلِّمٌ، الشَّمْسُ. Visual inspection: the three tanween forms are visible and legible; sukoon in لَمْ يَكْتُبْ is visible; shadda in مُعَلِّمٌ and الشَّمْسُ is visible. The short two-line fixture is readable, with no obvious clipping, line overlap, or diacritic collision.

**Disposition: PASS (visual, fixture-scoped).** This closes the missing tanween and sukoon observations from T01-COMBO-01 for these exact examples only. It does not establish exhaustive Arabic diacritic coverage or PDF/print parity. Handset model, Android version, exact build metadata read from the app, and font identity remain unrecorded. No app source, template geometry, schema v1, dependency, PR, issue, or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T04-01 — handset long mixed Arabic/diacritics text visual check (2026-11-20)

Evidence: one user-supplied screenshot from the installed handset app. The rendered fixture includes multiple Arabic paragraphs, Arabic diacritics, mixed Latin terms (TextPainter, Flutter, Canvas, RTL), Western digits (12345), a percentage (75%), and a date (2026/11/20). Visual inspection shows multi-line wrapping across the paragraphs, readable Arabic shaping and diacritics, legible Latin runs, and readable numeric/date content. All visible fixture text appears within the question text area; no obvious clipping, line overlap, or diacritic collision is observed.

**Disposition: PASS (visual, fixture-scoped).** This confirms display and wrapping for this particular long mixed-script fixture on the handset. It does not validate the earlier untested narrow-field condition, cursor/selection/IME behavior, PDF shaping/extraction, print parity, or all possible bidi/diacritic combinations. Handset model, Android version, exact build metadata read from the app, and font identity remain unrecorded. No app source, template geometry, schema v1, dependency, PR, issue, or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T05-01 — multilingual handset fixture preparation (2026-11-20)

The initial proposed multilingual fixture was rejected by the handset editor because its content exceeded the one-page limit. The test was **not executed** and no rendering result is assigned. The fixture must be shortened while retaining Arabic, English, French (including accented characters), mixed-direction punctuation, and numeric/symbol content. Do not alter official page or template dimensions to accommodate the oversized fixture. Await the shortened fixture screenshot before recording a pass/fail result.


## T05-01 — first handset attempt invalidated by input-copy error (2026-11-20)

A screenshot was submitted, but the user clarified that they copied the entire assistant message rather than only the intended multilingual fixture. Mark this attempt **INVALID / NOT EVALUATED**; do not assign pass or fail to multilingual rendering from this screenshot. The intended fixture remains pending. No app source, template geometry, schema v1, dependency, PR, issue, or branch ref was changed. Do not alter official page dimensions to accommodate test content.


## T05-01 — correction: screenshot is valid multilingual fixture evidence (2026-11-20)

Correction to the preceding INVALID / NOT EVALUATED note: on reinspection, the user-provided screenshot does contain the multilingual test fixture (Arabic, English, French with accented characters, Western and Arabic-Indic digits, percentage, arithmetic symbols, parentheses, and quotation marks). The user clarified that the fixture had already been entered; the assistant incorrectly asked for it again. The screenshot is valid evidence and the attempt must not remain classified as invalid.

**Disposition: PARTIAL PASS (visual, fixture-scoped).** Arabic, English, and French text are legible; accented French characters render; numbers and symbols are visible; no obvious clipping or glyph collision is seen. However, continuation-line alignment/wrapping in the English and French runs merits a focused follow-up before claiming robust mixed-direction paragraph behavior. Do not request re-entry of the same fixture. No app source, template geometry, schema v1, dependency, PR, issue, or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T05-02 — mixed-direction continuation-line punctuation (2026-11-20)

Evidence: user-supplied screenshot from the installed Arabic handset editor, using one Arabic question containing wrapped English and French LTR paragraphs plus an Arabic RTL paragraph. Arabic paragraph remains readable and RTL. English and French glyphs, including French accented characters, render and wrap across lines. However, on the final wrapped lines the sentence-final full stop is visually placed before the continuation text (observed as `.order ...` and `.et ...` at the line's visual right edge) rather than appearing at the logical end of the LTR sentence. This is a reproducible visual bidi/punctuation-order defect for this fixture.

**Disposition: PARTIAL PASS / DEFECT OBSERVED (visual, fixture-scoped).** Mixed-language rendering and wrapping are present, but LTR continuation-line punctuation placement is incorrect. Preserve screenshot as evidence. Do not change official template dimensions or schema v1. No source code was changed. This finding should be addressed in the text-layout/bidi handling layer and then retested with the same fixture. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T05-03 — punctuation, brackets, and mixed-direction symbols (2026-11-20)

Evidence: user-supplied screenshot from the Arabic handset editor using English, French, and Arabic text with parentheses, square brackets, quotation marks, guillemets, dashes, full stops, numeric version `1.0`, and a short numeric/symbol expression. Brackets and quote glyphs are visible; French accented characters render. However, punctuation placement is visibly incorrect in mixed-direction lines: the English version string wraps as `1.0` with the full stop displaced to the visual start of the continuation line, and the French sentence full stop appears before `Français` at the visual line start. The lower numeric/symbol test line is only partially visible in the screenshot, so that part cannot be evaluated.

**Disposition: PARTIAL PASS / DEFECT OBSERVED (visual, fixture-scoped).** Bracket/quote glyph rendering is present, but punctuation and numeric-version bidi ordering are defective; the final numeric/symbol line is unevaluated due to incomplete visibility. This corroborates T05-02: the issue is not limited to ordinary paragraph wrapping and affects punctuation placement in mixed RTL/LTR content. Preserve screenshot as evidence. No app source, official template geometry, schema v1, dependency, PR, issue, or branch ref was changed. PR #24 remains open/draft/unmerged; Text Engine remains not production-approved.


## T05-02 / T05-03 / T05-04 — combined Bidi evidence analysis (2026-11-21)

**Scope:** Read-only analysis of the three handset screenshots; no code, template, schema, dependency, PR, or branch changes.

### Evidence synthesis
- **T05-02:** Mixed Arabic paragraph with wrapped English/French LTR text shows sentence-final punctuation displaced to the visual beginning/edge of continuation lines. This is the clearest line-wrap punctuation defect.
- **T05-03:** Mixed RTL/LTR punctuation and bracket fixture shows misplaced punctuation and a decimal-version 1.0 whose full stop is displaced in the wrapped presentation. The lower symbol line is not fully visible and remains unevaluated. This corroborates that the issue is not confined to one ordinary sentence fixture.
- **T05-04:** Western digits, dates, decimal values, percentage, and arithmetic operators are broadly legible in the Arabic paragraph. The screenshot does not isolate or clearly reproduce the same punctuation displacement for every arithmetic expression; it is therefore supporting mixed-direction coverage, not a new confirmed defect for every operator or number pattern.

### Engineering interpretation (hypothesis, not source-confirmed root cause)
The combined evidence points to a mixed bidirectional-text handling defect, especially around neutral punctuation and numeric punctuation at wrapped-line boundaries. Arabic/Latin glyph rendering and general wrapping work in the shown cases, so the evidence does not currently indicate a font-glyph or Arabic-shaping failure. A likely fault area is the text-layout pipeline's direction/run treatment and bidi resolution when line wrapping places punctuation or numeric tokens at line boundaries. Possible contributors include paragraph-level direction being applied without correctly isolated inline LTR runs, incorrect handling of neutral characters (periods, brackets, quotes), or line-level bidi recomputation/continuation handling. The screenshots cannot distinguish these mechanisms or identify a precise code location.

### Disposition
- T05-02 and T05-03 remain **PARTIAL PASS / DEFECT OBSERVED**, fixture-scoped.
- T05-04 remains **PARTIAL PASS**, fixture-scoped; it does not establish universal equation/operator bidi correctness and is not a clean reproduction of the punctuation defect.
- **Root cause is not confirmed.** Do not patch or adopt a dependency yet.
- Next engineering action is source-level tracing and a controlled, non-destructive comparison of the existing text pipeline: logical input string, paragraph direction, inline spans/runs and their directions, line breaking, and punctuation/neutral resolution. Use the existing screenshots and fixtures as evidence; do not ask the user to repeat these handset tests.
- Preserve schema v1, the official template, and BASELINE 01. Text Engine remains unapproved for production; Phase 2 remains OPEN.


## 29. Text Engine source trace — Bidi punctuation investigation (2026-11-21)

**Scope:** Read-only inspection of `main` at commit `67ab42b0a2161a84c665aeaa88f1c19be177c6c9`. No production code, templates, schema v1, dependencies, branches or PRs were changed during source tracing.

### Verified rendering path
- `lib/features/editor/exam_editor_page.dart`: `_elementContent()` renders question content through Flutter `Text(element.content)`, with exam-level explicit `TextDirection.rtl/ltr`, selected `TextAlign`, and a style. No custom TextSpan/run construction or punctuation rewriting is present in the question-rendering path inspected.
- The question editor's `TextField` also sets direction and alignment from exam language. Input is saved as `_controller.text`; the inspected save path does not rewrite punctuation.
- `lib/features/editor/question_layout.dart`: `QuestionLayout.measureHeight()` uses a single `TextSpan(text: value)` and `TextPainter`, passing direction and alignment; line height is 1.45. It does not pass the app theme's font family explicitly.
- `lib/app/exam_editor_app.dart`: app light/dark ThemeData declares `fontFamily: 'Arial'`. The question render Text style omits fontFamily and therefore inherits the ambient theme, while the standalone measurement TextPainter does not explicitly mirror that theme font family. This is a verified measurement/render configuration difference and a candidate contributor to metric mismatch, not a proven cause of punctuation displacement.
- `_measureQuestionHeight()` measures at `_questionWidth - 34` (475 - 34 = 441 page units). The actual question rendering is nested in a Positioned width of 475, a Container padding of 5 on each side, and a question Padding of 14 on each side, yielding approximately 437 page units available to the Text widget. The measurement width is therefore 4 page units wider than the current render width, assuming the same scale. This is a concrete measurement/render width mismatch that may affect line breaks or height allocation; it does not by itself explain bidi punctuation placement.
- `lib/widgets/exam_paper_template.dart`: template header/footer text is a separate CustomPainter/TextPainter path. It contains explicit Arabic kashida insertion/stretch helpers (`_withKashida`, `_stretchArabicToWidth`) for template text slots, not the question content path traced above. Do not conflate this template path with question rendering.
- `lib/features/editor/question_side_panels.dart`: side capsule labels use a separate TextPainter path; question body content is not painted by this painter.

### Flutter comparison
Flutter's official API documentation describes `TextDirection` as required context for disambiguating bidirectional text, including Arabic mixed with numerals, and describes `Text`/`TextPainter` as the native paragraph layout/rendering APIs. The main question path uses these native APIs rather than a custom bidi algorithm. This confirms the API usage pattern only; it does not prove that the observed fixture is free of framework/platform/font-specific behavior.

### Test evidence limitation
The native text-engine starter test file is on PR branch `phase-2/native-flutter-test-starter-verify`, not the default main branch. It uses isolated `TextPainter` source/metrics checks and source-preservation assertions. Those checks do not reproduce the production question widget's exact theme, padding, width constraints, or screenshot-based punctuation behavior. Test case naming/mapping issues already recorded in the handoff remain open.

### Current disposition
- **Confirmed:** production question body uses Flutter `Text` with explicit exam-level direction; no custom question-body bidi/punctuation rewriting was found in the inspected path.
- **Confirmed candidate discrepancy:** question height measurement and actual render width differ by about 4 page units; measurement also does not explicitly match the app's Arial theme font.
- **Not confirmed:** neither discrepancy has been demonstrated to cause the punctuation displacement. Flutter bidi line-break/neutral resolution, exact production constraints, and font/runtime interaction still require a focused reproduction.
- **Next:** build a non-destructive test that mirrors production `Text` widget, theme, scale, padding and width constraints, then compare with the isolated `TextPainter` starter and the recorded T05-02/T05-03 fixtures. Add a line-boundary punctuation fixture and test line metrics/visual output before proposing a patch. No handset retest is requested at this point.



## Monetization-Ready Architecture checkpoint — mandatory pre-Phase-3 gate

**Original scheduling:** 2026-11-21.  
**Product decisions approved:** 2026-11-23.  
**Timing:** After formal Phase 2 closure and completion of the Phase 2.5 Application Feature Consolidation & Scope Review exit gate; execute immediately before Phase 3. Phase 2 continues on its current track and must not be interrupted by implementation work for monetization.

**Gate:** Phase 3 must not start until this checkpoint is reviewed, documented, integrated into the roadmap, and formally signed off.

**Approved product model:**
- Trial is available only through a unique, one-time code issued by the administrator. The administrator sets duration and device limit; the trial starts on successful redemption using server time.
- Trial expiry changes the app to read-only: existing exams remain readable, editing/writing is disabled, and export/recovery access is retained.
- Base is purchased once through a one-time activation code and creates a permanent, non-expiring use license.
- Pro is optional and initially monthly or annual; Pro expiry returns the user to Base.
- The administrator configures the maximum active devices per license; controlled device transfer is supported.
- Initial distribution is direct APK. Initial payment is local/manual, confirmed by the administrator before issuing a Base code or granting Pro.
- Administration is through one mobile-first Arabic RTL web dashboard; no separate Android admin application is required.

**Architecture scope (checkpoint only):**
- Central Entitlements model consumed by all seven engines and shared systems.
- Versioned license/certificate contracts, one-time code redemption, secure validation and audit.
- Device-key binding, configurable device caps, transfer/revocation and signing-key rotation.
- Provider-independent Ads boundary only; core editing and saving must not depend on ads.
- Manual payment and future payment-provider integration boundaries.
- Offline verification and grace policy; 30 days is proposed, not yet finalized.
- Preserve user exams and data after trial expiry and Pro expiry.
- Compatibility review across all seven engines, identity/permissions, storage, backup/restore, migration, offline operation and future school-suite expansion.

**Implementation placement:** The actual License Center (dashboard, API, database, code issuance/redemption, device management, Flutter integration and security testing) is a distinct Phase 3 commercialization work package after core editor contracts/data protection are stable and before paid public launch. It must not displace legacy parity or teacher-workflow acceptance.

**Initial delivery target:** 7–10 working days for the first usable MVP after prerequisites and accounts are ready. This is a planning estimate, not a guarantee; it excludes Phase 2/2.5 completion and external service delays.

**Zero-cost implementation target:** GitHub + Cloudflare Pages + Cloudflare Workers + Supabase Free. No billing method, paid upgrade, custom domain or automatic charge is to be enabled. Free-tier quotas, inactivity rules and availability must be checked at provisioning; a zero-cost pilot is the target, not a guarantee of permanently free production hosting.

**Canonical decision record:** `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` is published on `main` and mirrored on `phase-2-engine-map`; the detailed Phase 2 and Phase 3 roadmap updates are on `phase-2-engine-map`. These are planning documents, not implementation evidence.

**Status:** User-approved product decisions and target architecture; mandatory checkpoint remains OPEN until Phase 2 and Phase 2.5 are complete and the cross-system review is formally signed off. No licensing/payment/dashboard code has been implemented.


## Update — legacy review levels and Phase 3 name (2026-11-21)
- **Level 1 / Phase 2 gate:** focused Legacy Architectural Impact Review using the existing legacy inventory. Map known legacy and teacher-requested capabilities to the seven engine contracts and shared architecture (document model, storage/assets, layout, PDF/print, validation, tests, future-proofing). Incorporate or explicitly disposition architecture-affecting findings before Phase 2 closure. No full feature implementation/parity audit is pulled into Phase 2.
- **Level 2 / Phase 3:** full feature-level parity audit, implementation or approved equivalent, traceability, and acceptance evidence. Phase 3 name is **Functional Implementation, Legacy Parity & Teacher Workflow Acceptance**; still deferred until formal Phase 2 closure.
- **Teacher-requested feature set explicitly recorded for Level 2:** MCQ, true/false, fill blank, essay/long and short answers, multi-part questions; automatic numbering/renumbering; question and subquestion marks, automatic totals, integer-only validation; reusable question library; copy/move/reuse; validation of missing marks, incomplete questions and assets; A/B/C forms, configurable question/option shuffling, deterministic/reproducible seed or saved permutation, preservation of marks/child/asset relationships, and per-form answer keys. Also include Arabic RTL/Bidi, math/matrix, chemistry, geometry, image/assets, page/layout, PDF/print, autosave/recovery, undo/redo, offline operation and save/reopen integrity.
- Some teacher-requested capabilities appeared in existing schedule entries, but were not consolidated as a clear acceptance set. This update explicitly tracks them and is not implementation evidence. Future school-management modules remain outside Phase 3 exam-editor parity.


## Update — teacher-requested interaction details and multi-page exam total (2026-11-21)
- **Image edit mode and lock:** provide a dedicated image-editing mode to resize and reposition an image inside its question field; exit/confirm the mode and return to text editing with the image locked against accidental touch/movement. Re-enter image editing only through an explicit action. This is a required interaction-state contract, not merely an image transform feature.
- **Move/reorder complete questions:** move or swap question entities while preserving all attached content and relationships (text, formatting, images/assets, math/matrix, child parts, options, marks). Renumber from canonical question order. Automatically synchronize question-number capsules, mark capsules, and the score grid. Totals recalculate as appropriate. No orphaned content or references.
- **Inline character/span sizing:** support selecting an individual character or text span (e.g., the letter ع in “ما اسم الحرف؟”) and enlarging it independently while the rest of the question remains at normal size; persist and reopen correctly. Intended use includes early-grade letter-identification questions. The user has confirmed the intended phrase is “أسئلة الصفوف الدنيا”; this character/span enlargement is specifically required for early-grade question authoring.
- **Multi-page total exam score:** current known behavior shows a total on a single-page exam, but on multi-page exams each page exposes only its page subtotal. The final page must provide a clearly visible total for the whole exam, not merely that page's subtotal.
  - **Preferred proposal (user leaning; not yet approved for template changes):** on the final page only, repurpose the penultimate score-grid cell (normally question 14 on page 2 or question 21 on page 3, according to the final page's question capacity) by removing its “question” label and moving the “total” label into that cell. The final cell is reserved for the overall exam total/grade. This avoids introducing a new circle/line field below the grid and is considered less disruptive to the approved layout.
  - **Alternative considered:** add a circle crossed by a line below the grid, with an upper blank area for the teacher to write the student's earned grade and a lower field showing the exam total (e.g., 70). This was rejected as less suitable because it distorts the approved template.
  - **Status:** this is a proposed behavior/layout change, not authorization to alter the locked template. Before implementation, confirm explicit approval and verify the grid-cell semantics, question capacity, page-count rules, grade-entry behavior, and PDF/print consistency. Do not change the approved header or score-grid geometry without explicit approval.


## Update — approved multi-page final-page score-grid rule (2026-11-21)
- User approval is explicit: on a multi-page exam only, remove the last question slot on the final page and use that slot for the overall-total label. The penultimate score-grid cell on the final page is labeled “المجموع”; the final cell displays the whole-exam total value. Arabic wording for the value label is deferred (e.g., “الدرجة الكاملة” or “الدرجة النهائية”); do not settle it yet.
- Page distribution: page 1 questions 1–7; page 2 questions 8–14; page 3 questions 15–21. For a two-page exam, final-page Q14 is removed/replaced; for a three-page exam, final-page Q21 is removed/replaced. Do not apply the change to a one-page exam: its template and existing total behavior remain exactly as-is.
- This narrowly scoped template change is approved. No extra circle/line beneath the grid, and no unrelated header/grid geometry or visual redesign. Implementation must verify page capacity, question numbering, marks, totals, and PDF/print output.


## Update — Text Engine Bidi/wrapping diagnosis checkpoint (2026-11-22)

- Verified diagnostic CI Run #583 on branch `phase-2/production-bidi-wrap-reproduction` (commit `bea8f7cc15ccb48d904c3723009518712811ccc8`): the suite passed (39 tests); T05-02 and T05-03 logs both contain RenderParagraph-derived and TextPainter comparisons.
- T05-02: both routes report six lines. Several line widths/left positions differ slightly; baselines show a consistent +1.68 px TextPainter offset. Punctuation boxes are near each other but not identical.
- T05-03: both routes report five lines, but per-line widths/left positions differ substantially (notably line 1: 392.75 vs 435 px; line 5: 166 vs 60 px). Period at text index 55 and quote at index 56 have vertical positions around 47.63 px in RenderParagraph-derived vs 27.31 px in manual TextPainter, indicating line-placement disagreement. This is evidence of geometry/line distribution mismatch, not yet proof of root cause.
- Source inspection identified a comparison limitation: the existing “RenderParagraph-derived” path reconstructs a TextPainter from RenderParagraph properties; it is not direct measurement of RenderParagraph's own line metrics. The manual path independently creates a new TextSpan/style and omits some inherited paragraph settings. Thus the current comparison does not isolate the cause.
- Next diagnostic (no production fix): add three distinct measurements—actual `RenderParagraph.computeLineMetrics()`, a TextPainter reconstructed from the RenderParagraph's exposed text/configuration/constraints as closely as possible, and the existing manually-configured TextPainter. Compare line geometry and punctuation selection boxes for T05-02 and T05-03. Record unavailable/non-exposed properties and avoid claiming perfect equivalence if the API does not expose them.
- Experimental branch created: `phase-2/textpainter-parity-isolation`. No production source or approved template changes.
- Status: diagnostic isolation is underway; no root cause has been finalized and no repair has been attempted.


## Update — parity-isolation test authored; CI pending (2026-11-22)
- Diagnostic branch `phase-2/textpainter-parity-isolation` now adds a test path for T05-02 and T05-03 to log: (1) direct `RenderParagraph.computeLineMetrics()`, (2) TextPainter rebuilt from exposed RenderParagraph properties/constraints, and (3) the existing manually configured TextPainter path; punctuation selection boxes are also logged for direct RenderParagraph and the matched painter.
- Draft PR #27 opened against main solely to trigger/observe CI. No production engine code or template changes. The test is authored but not yet validated by CI; results and root-cause conclusion remain pending.


## Update — diagnostic CI failure and test correction (2026-11-22)
- CI Run #640 for PR #27 failed during `flutter analyze`; tests and build were skipped. Dependency resolution and Flutter setup succeeded.
- Failure was a test/API assumption, not a production defect: `RenderParagraph.computeLineMetrics()` is not exposed by Flutter's RenderParagraph. The invalid calls were in the newly added diagnostic test (two analyzer errors).
- Corrected the diagnostic branch only: replace the unavailable direct line-metrics call with live RenderParagraph selection boxes, grouped by vertical extent to estimate rendered line rectangles. This records left/width/top/height; it does **not** claim direct baseline metrics. The matched TextPainter retains computeLineMetrics for baselines; the manually-configured painter remains the third comparison.
- Commit on diagnostic branch: `ad1305a6d674e7b11ebd9caa52134aab2389b8f2`. Await the rerun CI to verify compile/analyze and collect results.
- Still diagnostic-only: no production engine/template changes, no root-cause conclusion, no PR merge.


## Update — corrected PR description and rerun status (2026-11-22)
- PR #27 description corrected to accurately distinguish live RenderParagraph selection-box line rectangles (no baselines) from matched TextPainter line metrics. The earlier PR wording incorrectly claimed direct RenderParagraph line metrics.
- New CI Run #643 (`45007601433`) is active after commit `ad1305a6d674e7b11ebd9caa52134aab2389b8f2`; at last check, job `verify` was in progress at Flutter setup. No analysis/tests/build results yet.
- Diagnostic branch remains separate; production untouched.

## Update — Run #643 passed; parity-isolation findings (2026-11-22)
- CI Run #643 (45007601433) completed successfully. Flutter analyze: No issues found; Flutter tests: 40 tests passed; release APK built and uploaded as artifact. Diagnostic-only PR #27 remains open/draft, not merged.
- T05-02: live RenderParagraph selection-box grouping yields six rendered line rows. Reconstructed/matched TextPainter metrics also report six lines. Matched painter line metrics (left/width/baseline/height) and punctuation selection boxes match live RenderParagraph geometry in logged comparisons. Manual TextPainter also reports six lines, but line left/width differ on lines 2–4 and punctuation boxes are shifted vertically by +1.68 px consistently; lines 5–6 horizontal geometry match.
- T05-03: live RenderParagraph and matched TextPainter both report five lines, with exact agreement in line left/width/baseline/height and all tested punctuation selection boxes. Manual TextPainter also reports five lines, but line distribution/geometry differs markedly: line 1 392.75 vs 435.00 width; line 5 166.00 vs 60.00 width. Period at index 55 and quote at index 56 appear on live/matched line 3 (top≈47.63) but manual painter line 2 (top≈27.31), a vertical difference≈20.32 px. Other punctuation boxes also show horizontal/vertical disagreement.
- Evidence strongly isolates the mismatch to the existing manually configured TextPainter route/configuration versus the RenderParagraph-equivalent configuration; matched TextPainter reconstructed from RenderParagraph exposed settings behaves in parity. This is evidence of a configuration/parity mismatch, not proof yet of which individual omitted/defaulted property is causal. Do not label it a Flutter Bidi defect or production fix.
- Diagnostic branch/PR only. No production code touched and PR not merged. Next controlled experiment: isolate which configuration difference(s) in manual painter account for divergence, one variable at a time (settings/config/constraints), retain T05-02 and T05-03, log before/after geometry, then document causal confidence. Do not alter production until the specific cause is reproducibly established.
## Update — CI #643 evidence reviewed; next variable-isolation probe added (2026-11-22)
- Verified Run #643 successful: analyze clean, 40 tests passed, release APK build and artifact upload successful.
- Analysis: RenderParagraph live selection boxes and the matched TextPainter reconstruction agree across T05-02 and T05-03; manual TextPainter diverges. T05-02 manual route has small consistent vertical offset (~1.68 px) and line geometry differences. T05-03 has significant line geometry changes and punctuation indices 55 (period) and 56 (quote) shifted to another line (~20.32 px vertical). Exact individual property cause remains unproven.
- Added the next diagnostic on branch phase-2/textpainter-parity-isolation, commit fa6c58e7fa76e3b26bf41ec5ab2745f536f2d345: a set of one-exposed-property-at-a-time variants (textScaler, maxLines, locale, strutStyle, textWidthBasis, textHeightBehavior) applied to the manual painter, with line metrics and punctuation selection boxes logged for both fixtures. These are screening probes, not causal proof; if one variant shows parity, it must be re-tested in controlled isolation and interaction combinations before concluding.
- The new commit's workflow run was not yet returned by the commit-run lookup at this checkpoint; wait for CI before analyzing its results. Production remains untouched; PR #27 remains unmerged.

## Update — CI #650 passed; six-setting screening showed no geometry change (2026-11-22)
- Verified GitHub Actions Run #650 for diagnostic commit `fa6c58e7fa76e3b26bf41ec5ab2745f536f2d345`: `flutter analyze` clean; **41 tests passed**; release APK built successfully (69.1 MB) and artifact uploaded. Artifact: `professional-exam-editor-apk` (not expired).
- Individual additions tested against the manual TextPainter: `textScaler`, `maxLines`, `locale`, `strutStyle`, `textWidthBasis`, `textHeightBehavior`. For both T05-02 and T05-03, each variant's logged line counts/line geometry and punctuation selection-box coordinates were identical to the manual baseline; none individually moved the result toward the matched RenderParagraph geometry.
- Interpretation: these six properties are not individually sufficient to explain the observed mismatch under this experiment. This does not rule out interactions, another setting, or a different text-span/constraint/constructor detail. Continue isolating the manual-vs-matched differences with controlled combinations and explicit comparisons. Do not claim root cause yet.
- Diagnostic-only; no production code touched, PR #27 still unmerged.
- Run #650: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45008621641


## Update — Next constructor-source diagnostic added after CI #650 (2026-11-22)
- With the six individual property probes neutral, added a diagnostic test on PR #27 branch commit `fb870271a307bb004ce21ecdc4d7c9f1082d941b` to print the actual RenderParagraph TextSpan tree/styles and paragraph configuration, and compare two new probes: (a) manual TextSpan with all exposed RenderParagraph settings, (b) the original RenderParagraph TextSpan used in a manual-settings TextPainter. This specifically screens span/style-tree and constructor-source differences, rather than repeating neutral property probes.
- This commit is diagnostic only; CI result pending. Next retrieve run, check test/analyzer/build, then compare line geometry outputs. No production edits or merge.


## Update — CI #655 failed on one diagnostic-only lint; corrected (2026-11-22)
- Run #655 (`45010664120`) reached `flutter analyze` and failed before tests/build because one lint `unnecessary_brace_in_string_interps` was reported in `_describeSpanTree` (line 382). Later workflow steps were skipped, so it provided no test or build result.
- Corrected the string interpolation on the diagnostic branch; fix commit `9da1e1071c356fc3bc6a6d41353d041fdd2caa21`. Await the rerun CI for full validation before interpreting span-tree/constructor probes. Production remains untouched; PR #27 is draft/unmerged.
- Run #655: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45010664120


## Update — CI #658 pinpointed the remaining interpolation lint (2026-11-22)
- CI #658 (45011687197) failed at Analyze, with Tests/Build skipped. It still reported `unnecessary_brace_in_string_interps` at the span-tree helper line 382. Reviewing the exact merge-commit source identified the remaining unnecessary braces around `own` in the nested interpolation; the earlier fix had removed braces around `span.children` but not `own`.
- Removed the remaining `${own}` braces on the diagnostic branch in commit 576146173f5b83a6bbd92ab142a001c38dd8574f. This is a test-source lint fix only. No production code changed. Await a fresh CI run before drawing diagnostic conclusions.
- Run #658: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45011687197


## Update — CI #662 passed; TextSpan/source comparison narrowed the mismatch (2026-11-22)
- Verified GitHub Actions Run #662 (run ID `45011923456`) for diagnostic commit `576146173f5b83a6bbd92ab142a001c38dd8574f`: Analyze succeeded, all **42 tests passed**, release APK built (69.1 MB), and artifact upload completed. Artifact `professional-exam-editor-apk` is available; run: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45011923456
- New comparison logs the live RenderParagraph selection boxes, a TextPainter reconstructed from RenderParagraph's actual `p.text` and exposed configuration, a manually authored TextSpan/TextPainter, and then constructor-source/span comparisons.
- Both fixtures show exact agreement between live RenderParagraph punctuation selection boxes and the reconstructed painter. The TextPainter fed the original RenderParagraph TextSpan (`p.text`) with manually specified RTL/right alignment also matches the reconstructed/live line geometry. By contrast, the manually authored span using Arial 15 and height 1.45 continues to differ.
- Printed span/style details reveal a concrete candidate difference: the RenderParagraph text/style tree includes Arial 15 with letterSpacing 0.3, height 1.4, and inherited/style flags as shown by the log, whereas the manually created style explicitly uses height 1.45 and omits letterSpacing. This is a strong candidate explanation for wrapping/geometry divergence, but the combined style/tree differences are not yet causally isolated.
- Next controlled probe: preserve both fixtures and compare the original style/tree to a manual span by toggling letterSpacing, line-height, and span-tree construction individually and in a small interaction matrix; log line breaks, line geometry, and punctuation selection boxes. Confirm candidate(s) with a revert/on-off replication before stating cause.
- Diagnostic-only; no production code changed; PR #27 remains draft/open and unmerged.


## Update — Style-isolation matrix added; CI #666 running (2026-11-22)
- Added diagnostic style matrix on PR #27 branch in commit `aa6dc39d5ca076f4198bf9b7d36550b40f5555f6`: manual baseline; letterSpacing 0.3 alone; height 1.4 alone; both together; and paragraph root style applied to a plain manual span. It logs line count, line metrics and punctuation selection boxes for T05-02/T05-03.
- CI #666 (run ID `45013397099`) triggered for this commit and was still in progress at the latest check (Analyze running; tests/build/upload pending). Do not interpret the matrix until CI passes and logs are captured.
- This probe isolates style values, but a full original TextSpan-tree versus flattened/manual-span matrix remains necessary. After CI, expand or adjust the test to include original span tree as an explicit variant and evaluate interactions without changing production.
- No production edits; PR #27 remains draft/unmerged.


## Update — CI #666 failed at Analyze; test-only syntax fix committed (2026-11-22)
- CI #666 (`45013397099`, job `137180421725`) completed **failure** at `flutter analyze`; tests/build were skipped. Analyzer pinpointed malformed nested string interpolation in the style-matrix selection-box logging at line 403 and a malformed span-tree child count interpolation at line 411.
- Corrected both diagnostics-only issues in commit `7883f274d21c0ab10cf00c4d19098ddaf66dddcb` on `phase-2/textpainter-parity-isolation`. No production files changed.
- PR #27 verified open, draft, unmerged, head now `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`. The commit-workflow wrapper did not return a run for this new commit; the follow-up CI status still needs locating/checking.
- Matrix findings are not yet available: CI #666 never reached tests. Next: locate CI triggered for the syntax-fix commit, inspect its results/logs, then continue matrix analysis and explicitly compare original TextSpan tree vs flattened span.


## Update — Follow-up CI run located (2026-11-22)
- Verified CI #669 run ID `45013735020` for the test-only syntax-fix commit `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`; status is `in_progress`.
- PR #27 confirmed open, draft, unmerged. Await run completion before extracting style matrix measurements; no geometry conclusions yet.

 
## Update — confirmatory letterSpacing/height isolation probe (2026-11-22)
- Added a focused, diagnostic-only test file `test/engine_poc/letter_spacing_confirmatory_isolation_test.dart` on branch `phase-2/textpainter-parity-isolation`, commit `3b2ca3208f754062db42b18d627603b95177b205`. It probes T05-02 and T05-03 with baseline style, `letterSpacing=0.3`, and `letterSpacing=0.3 + height=1.4`, recording live RenderParagraph selection-box line rectangles and punctuation boxes. This isolates horizontal letter-spacing effects from the vertical height change.
- CI #674 (`45015513096`) failed at Analyze; Test and Build were skipped. The failure was confined to the newly added diagnostic file (a malformed closing parenthesis caused parse/URI cascade plus lint diagnostics). No application/production files touched.
- Corrected formatting and test syntax in commit `98e8f807cbb3ca0dda0254180d941c11b891766d`. The PR head is now this commit. CI #675 (`45015663377`) was verified `in_progress` at the latest check; results pending.
- This experiment is **not yet evidence** until CI completes and logs are examined. No production repair is proposed, no merge, no Phase 2 closure, and no root-cause claim.
- Next: inspect #675; if green, compare line count/geometry and punctuation-box changes across the three controlled variants on both fixtures. If Analyze fails, correct only the test file and repeat CI.

 
## Update — diagnostic syntax correction and CI #678 pending (2026-11-22)
- CI #675 (`45015663377`) failed at Analyze; the remaining error was an unterminated string in punctuation-box logging, with cascading Flutter test URI/type errors. Test and APK build did not run. This remains isolated to the new diagnostic probe.
- Simplified the punctuation logger to output selection boxes via `toString()` and committed `617ca20cce681e720f0e1e07db9f7f288b3ae302`; no application code was changed.
- CI #678 (`45015823373`) for that commit was located and verified `in_progress`. Wait for completion and inspect the actual test logs before interpreting geometry.
- Confirmatory comparison remains pending; no production changes, no merge, and no root-cause claim.


## Operating decision — zero-error diagnostic discipline (2026-11-22)
- Investigation speed is subordinate to correctness. Diagnostic tests and scripts are treated as engineering code: review syntax, types, API usage, lint rules, fixture assumptions, and expected output before committing or triggering CI.
- Do not create a probe by improvising unverified API calls or fragile nested string logging. Prefer minimal, already-validated constructs and separate data capture from formatting.
- Before any diagnostic commit: inspect the complete diff, verify scope is test/documentation-only, run the narrowest available local formatter/analyzer/test check when available, and record which checks were actually run. Never imply local checks ran if they did not.
- CI Analyze is a gate, not a debugging loop to discover basic syntax errors. If a diagnostic check fails, stop interpretation, identify the exact cause from logs, correct only the probe, review the correction, and rerun validation.
- Measurements are interpreted only after the diagnostic is verified to compile and execute. Log output must be sanity-checked for fixture identity, expected variant coverage, completeness, units, and plausible values; malformed/incomplete output is invalid evidence.
- Every hypothesis requires controlled isolation and a confirmatory on/off replication before being promoted to cause. A probe result cannot itself authorize a production edit.
- Target: zero avoidable mistakes in our workflow; if any error is detected, disclose it, contain it, correct it, and document its impact before proceeding. This is a process standard, not a claim that mistakes are impossible.


## Update — CI #678 failed at Analyze; diagnostic probe rejected (2026-11-22)
- Verified workflow Run #678 / ID `45015823373`: job `verify` failed at `flutter analyze`; Test, Build APK and Upload APK were skipped. The failure is limited to the newly added diagnostic file under `phase-2/textpainter-parity-isolation/test/engine_poc/letter_spacing_confirmatory_isolation_test.dart`. The run log reports: unresolved URI `package:flutter_test/flutter.dart`, undefined `testWidgets` and `find`, and `RenderParagraph` not recognized as a type. An info-level deprecated import notice is also reported; it is not the build-stopping error.
- Review of the exact diagnostic file confirms its import is mistyped as `package:flutter_test/flutter.dart` (expected Flutter test package import path is `package:flutter_test/flutter_test.dart`) and it lacks an explicit `package:flutter/rendering.dart` import for RenderParagraph. The unresolved test import explains the test symbols cascading as undefined. This is a verified test-source error, not evidence about the text-rendering hypothesis.
- No tests or geometry measurements ran in #678; this run contributes **zero diagnostic evidence**. No production files changed, no PR merge, no root-cause conclusion.
- Containment: do not interpret any output from #678. Before correcting, inspect and verify the exact diagnostic file and compare imports with established test sources; make only these minimal test-source corrections, then review the full diff and run available pre-CI checks. Avoid unrelated cleanup or style changes.
- PR #27 remains draft/open/unmerged; branch `phase-2/textpainter-parity-isolation`. CI link: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45015823373


## 17. Live continuation update — CI #678 diagnostic repair (2026-11-22)

**Scope:** PR #27 only; diagnostic-test source/path correction. No application or template implementation.

### 17.1 Failure evidence
- Run #678 / ID 45015823373, head 617ca20cce681e720f0e1e07db9f7f288b3ae302, failed in flutter analyze.
- Test, APK build and artifact upload were skipped. The log reports an invalid package:flutter_test/flutter.dart URI, undefined testWidgets/find, and unresolved RenderParagraph. This run contributes no executed test or geometry evidence.
- The diagnostic file was stored under the nested branch-name directory rather than the root Flutter test/ directory. It was moved to test/engine_poc/letter_spacing_confirmatory_isolation_test.dart, with imports corrected to package:flutter_test/flutter_test.dart and package:flutter/rendering.dart.

### 17.2 Correction and validation chain
- Intermediate commit cfa5dcea6fae60d49e1af437a7a61441c0434630 was superseded immediately after source read-back identified escaped Dart interpolation. Run #685 was cancelled; do not count it as validation.
- Commit 5f135cde35a9f37bd08c45670ecb09023ae5ff59 corrected interpolation and passed Analyze and Test in Run #686. Its APK build was still in progress when the next source review found that the baseline's unspecified letterSpacing could inherit the Material theme's 0.3 value. Thus Run #686 is not accepted as final evidence for the confirmatory hypothesis, and no APK artifact from it is used.
- Commit dd087cc31368571eca78ac5b5e684abffb91506b explicitly sets baseline letterSpacing: 0.0, preserving the 0.3 and 0.3+height-1.4 comparison variants.
- Run #687 / ID 45017393071 is pending for the exact latest head dd087cc31368571eca78ac5b5e684abffb91506b. Await Analyze, Test, Release APK build and artifact upload; only extract geometry after the final test run succeeds.

### 17.3 Current disposition
- PR #27 remains open, draft and unmerged.
- Current changed files: test/engine_poc/production_bidi_wrap_reproduction_test.dart and test/engine_poc/letter_spacing_confirmatory_isolation_test.dart. No production source or template asset is changed.
- The failure in #678 is a test-source/import/path issue, not evidence of a production Bidi/Text Engine defect. The suspected letter-spacing contribution remains a candidate only; the corrected confirmatory experiment has not yet produced accepted results.
- No production fix, merge, PR closure, Phase 2 closure or Phase 3 start is authorized or performed.
- Local Flutter/Dart executables were unavailable in the current execution environment. CI is the executable validation path; do not imply local Flutter checks were run.


## 18. Run #687 evidence and assertion-backed confirmatory gate (2026-11-22)

- Run #687 (ID 45017393071) completed SUCCESS for head dd087cc31368571eca78ac5b5e684abffb91506b. Analyze, Test, Release APK build and artifact upload all passed. Artifact ID 14752880966, name professional-exam-editor-apk, size 33,640,929 bytes, uploaded ZIP SHA-256 c0da66a963118834cccb80acda160f6f569c8247291bf95930f72bed853b8725.
- Review of the test source showed that the first confirmatory probe was diagnostic-only and had no assertions for effective style values or the punctuation line assignment. Its successful execution proves the test ran, not that the hypothesis was asserted.
- Preliminary log observations: T05-02 remained six lines across baseline, letterSpacing-only and combined variants. T05-03 remained five lines; the period at offset 55 moved to another wrapped line with letterSpacing 0.3, while the height-only control remained on the baseline line and the combined variant followed letterSpacing-only. Treat as measured observations only pending the stronger test.
- Added effective-style assertions, expected line-count assertions, a period line-assignment comparison, and a distinct height-only control (height 1.4, letterSpacing 0.0).
- Latest PR #27 head e93cb7ddf85a0ee327861b3d99b77a7d3e7e643d; Run #690 (ID 45018702030) is in progress for this exact commit. Run #689 (ID 45018684676) for superseded head 762eebefcfdb4505d087c26407be532b492d7eef was cancelled.
- PR #27 remains draft/open/unmerged; only diagnostic test files changed. No production source, template, schema, or approved geometry changes. No root-cause conclusion or production repair authorized.
- Next: inspect Run #690 Analyze/Test and logs; require APK build and artifact upload before accepting the full CI gate. A failed assertion means stop and correct the probe before interpreting causality.


## 30. Live root-cause investigation — CI #697 and document-first control (2026-11-22)

**Repository:** `Xhdkxnnd/exam-editor-pro`  
**PR:** [#27 — Diagnostic: isolate direct RenderParagraph and TextPainter parity](https://github.com/Xhdkxnnd/exam-editor-pro/pull/27)  
**Branch:** `phase-2/textpainter-parity-isolation`  
**Commit tested:** `ba4658d6df62769d3a9fcf50015f075537410524`  
**Workflow:** [Flutter CI Run #697 / ID 45023427308](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45023427308)

### 30.1 Primary CI evidence
- Commit message: `Fix missing closing parenthesis in diagnostic parity test`.
- The commit diff changes only the closing syntax in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`; no production source is changed by this commit.
- Run #697 completed with conclusion **failure**. The sole `verify` job completed setup, checkout, Flutter setup, Android scaffold, SDK/name configuration, and dependency resolution successfully.
- `Analyze` reported **21 info-level** `prefer_interpolation_to_compose_strings` diagnostics, all in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`. The command ended with `21 issues found` and process exit code 1.
- `Test`, `Build APK`, and `Upload APK` were skipped. Consequently, this run provides no executed diagnostic-test result, no `currentDiffs`/`exactDiffs` summary, and no word/punctuation coordinate evidence.
- PR #27 was checked through GitHub and remains **open, draft, and unmerged**.
- This is a diagnostic-test lint/CI gate failure, not evidence of a production text-rendering defect and not a result for or against the suspected letter-spacing/style hypotheses.

### 30.2 Eight-stage investigation status
| Stage | Current disposition |
|---|---|
| 1. Diagnostic test and CI integrity | **OPEN** — syntax correction committed; Run #697 Analyze failed; Test did not execute |
| 2. Measurement/render parity analysis | Comparison harness prepared; no new results from Run #697; analysis pending |
| 3. Word-wrap and punctuation analysis | Probe targets defined; no new geometry results from Run #697 |
| 4. Fonts and text-style configuration | Not started |
| 5. Dimensions, available width, and constraints | Not started |
| 6. Arabic/mixed-direction behavior | Not started |
| 7. Root-cause isolation and proof | Not started |
| 8. Repair validation and regression testing | Not started |

**Fully closed investigation stages: 0/8.** Preparation in Stages 2 and 3 is recorded separately and is not counted as stage closure. The current blocker remains Stage 1.

### 30.3 Mandatory document-first law
- Before every continuation, fetch and read both `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` and `docs/project/PROJECT_AUDIT_REGISTER.md` at the current relevant ref. These are the continuity and detailed audit authorities.
- Do not derive current progress, stage, commit, CI status, or next action from model memory or conversation summaries. Verify the documents and then verify live GitHub evidence where applicable.
- If the documents conflict, stop; inspect the repository history and primary CI/PR evidence; reconcile the discrepancy before proceeding.
- After each material action, synchronize both documents where needed and fetch them back to verify the recorded content.
- Distinguish authored, prepared, executed, passed, failed, skipped, and invalid diagnostic evidence. A skipped Test step is zero geometry evidence.

### 30.4 Open-ended but controlled search boundary
The eight stages are the initial investigation structure, not an exhaustive catalogue of causes. There is no fixed maximum number of stages. Add a stage/sub-stage only when evidence reveals an uncovered factor or a gap in the diagnostic method; document its rationale, falsifiable question, controlled experiment, and closure criterion. Keep the investigation bounded by evidence, avoid duplicate probes, and do not stop at the original eight if they do not explain the observations. Root cause must be reproducibly demonstrated before production changes; final closure requires successful repair and regression validation.

### 30.5 Next action / restrictions
- Correct the 21 lint findings in the diagnostic test only, inspect the complete diff, and trigger/verify a new CI run.
- Do not modify production code or merge PR #27 while Stage 1 is open.
- Close Stage 1 only after Analyze and the diagnostic Test step pass and the test captures the intended RenderParagraph/TextPainter measurements correctly.


## 31. Latest PR CI checkpoint — Run #698 (2026-11-22)

- A fresh query of the PR-triggered workflow list identified Run #698 / ID `45024282370` as newer than Run #697.
- Run #698 checked out merge commit `4af197b6f2ddc2b960f2e97e901913605dfb4f27`, combining PR head `2d87d29d72911d944a949aac1e98a85deae1aa66` with base `131ca1e80910ec78d9b758d7cfc7c0a934a0a1ef` (as reported by the workflow checkout log: `131ca1e80910ec78d9b758d7cfc7c0a934a0a1ef`; use the checkout log SHA as authoritative).
- The `verify` job again failed at `Analyze`. The analyzer reported the same **21 info-level** `prefer_interpolation_to_compose_strings` findings in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`, then exited with code 1.
- `Test`, `Build APK`, and `Upload APK` were skipped. Run #698 contributes no diagnostic geometry output and cannot be used to infer the cause of the rendering mismatch.
- Run #698 is the latest PR-triggered CI checkpoint found at this review. Run #697 remains the separately verified run associated with commit `ba4658d6df62769d3a9fcf50015f075537410524`; Run #698 is associated with PR head `2d87d29d72911d944a949aac1e98a85deae1aa66`. Keep these distinct.
- **Stage 1 remains OPEN; 0/8 investigation stages are fully closed.** PR #27 remains open, draft, and unmerged. Production code remains outside the diagnostic change scope.

### Required next action
Fix the 21 lint findings in the diagnostic test file only, inspect the complete diff, then verify the next PR CI run. Do not analyze geometry until Analyze and Test both execute successfully and the intended comparison output is captured.


## Update — 21 diagnostic lint findings corrected; CI pending (2026-11-22)

- Resumed only after fetching both continuity/audit documents from `main`; the latest recorded checkpoint was Run #698 (ID `45024282370`), which failed at Analyze with 21 `prefer_interpolation_to_compose_strings` findings in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`. Test/build/upload were skipped.
- Updated only that diagnostic test file on `phase-2/textpainter-parity-isolation`. Replaced string concatenation used for dynamic diagnostic labels, geometry formatting, test names, offset logs, and summary logs with Dart interpolation. No production source, template, or runtime behavior was intentionally changed.
- First lint-cleanup commit: `ce51e8b483aa8f32425947cc257c090e6f9870db`. Source read-back caught an unintended extra escape in the raw word-token regex before any CI interpretation; it was corrected in a follow-up commit.
- Corrected final commit: `529af572ab0bbeb043c5c61ec556f3ec4768ea15`. Read-back verified the regex is exactly `RegExp(r'\\S+')` in Dart source (one regex escape), and the file blob is `e9bb37829ca64237fc89de8515d0069da8223f2f`.
- Commit comparison from previous PR head `2d87d29d72911d944a949aac1e98a85deae1aa66` to final commit reports exactly one changed file: the diagnostic test file (6 additions, 15 deletions). No production files changed.
- The commit-associated PR workflow lookup returned no run for final commit `529af572ab0bbeb043c5c61ec556f3ec4768ea15` at the time of this update. This is **not** a CI pass and does not establish that Analyze/Test ran; locate and inspect the actual PR run before interpreting anything.
- Stage 1 remains **OPEN**; fully closed stages remain **0/8**. No geometry output is accepted, no root cause is identified, no production edit or merge is authorized. Next: verify the workflow run for the exact final head, then inspect Analyze and Test logs. If no run appears, diagnose the CI trigger/status without changing production code.


## CI checkpoint — Run #705 pending (2026-11-22)

- GitHub returned PR-triggered Flutter CI Run #705 / ID `45025737177` for final diagnostic commit `529af572ab0bbeb043c5c61ec556f3ec4768ea15`.
- The `verify` job is still in progress. Setup and checkout succeeded; Flutter SDK setup is in progress. Android scaffold, dependency resolution, Analyze, Test, APK build and upload have not yet run at this checkpoint.
- Do not classify the 21 lint findings as resolved until Analyze completes successfully. Do not interpret geometry until Test executes and emits the intended offset summary.
- Stage 1 remains OPEN; no stage closure, production change, root-cause claim or merge.


## 32. Live investigation update — source-level TextPainter parity evidence (2026-11-23)

**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Diagnostic PR:** [#28 — Diagnostic: trace inherited letterSpacing in question rendering](https://github.com/Xhdkxnnd/exam-editor-pro/pull/28)  
**Diagnostic head:** `712a1d8cc81817abcfd5b5f457e49cd8ee4af680`  
**CI:** [Run #817 / ID 45193839027](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45193839027)

### 32.1 Executed evidence
- Run #817 completed Analyze **success**, Test **success** (37 tests), and Build APK **success**. Only Upload APK failed because GitHub Actions artifact storage quota was exhausted. The overall run failure is an artifact-storage failure, not an Analyze/Test/build failure.
- The diagnostic test mounts a production-equivalent `Text` under `MaterialApp(locale: en_US, ThemeData(fontFamily: Arial)` and `Scaffold`; it does **not** instantiate the full `ExamEditorPage` or capture that page's actual RenderParagraph. The captured RenderParagraph is therefore a controlled equivalent-context sample, not a direct runtime capture from the user's full production screen.
- The diagnostic output recorded:
  - DefaultTextStyle: `letterSpacing=0.25`, `fontFamily=Arial`, `fontSize=14`, `height=1.43`.
  - RenderParagraph TextSpan: `letterSpacing=0.25`, `fontFamily=Arial`, `fontSize=15`, `height=1.45`.
  - QuestionLayout TextPainter source mirror: `letterSpacing=null`, `fontFamily=null`, `fontSize=15`, `height=1.45`.
- The test invokes the production `QuestionLayout.measureHeight()` path with the same fixture and parameters. The private local TextPainter instance is not exposed, so the test does not claim to inspect that exact runtime object.

### 32.2 Source-level proof and boundary
- Read-back of `lib/features/editor/question_layout.dart` confirms that `measureHeight()` constructs its TextPainter with a TextSpan whose TextStyle specifies fontSize, lineHeight, fontWeight and fontStyle, but does not specify `letterSpacing` or `fontFamily`. It does not obtain an ambient DefaultTextStyle.
- Read-back of `lib/features/editor/exam_editor_page.dart` confirms that the question body uses Flutter `Text` with a style that omits `letterSpacing` and `fontFamily`; it is rendered under the app's inherited style context. `lib/app/exam_editor_app.dart` declares Arial in ThemeData.
- Therefore the diagnostic's TextPainter source mirror matches the actual style construction in `QuestionLayout.measureHeight()`. Combined with the runtime RenderParagraph capture, this establishes a real configuration mismatch: rendered question text inherits Arial and letterSpacing 0.25, while the measurement TextStyle does not explicitly carry either property.
- Evidence boundary: the private TextPainter object was not instrumented or directly read at runtime; its exact configuration is established by source inspection of the constructor plus a mirror. Likewise, the RenderParagraph value 0.25/Arial comes from the production-equivalent MaterialApp/Scaffold test, not the full ExamEditorPage widget tree. No claim is made that either property alone is the unique root cause.
- This is a measurement/render configuration finding. It does not prove or explain the separately observed BiDi punctuation-order issue.

### 32.3 Scope and repository actions
- No production source or rendering behavior was modified for this finding. PR #28 remains open/draft pending review; no merge is authorized by this evidence.
- APK artifact upload was explicitly disabled in `.github/workflows/flutter-ci.yml` on `main` by commit `3a9e3c7f81c9b5bd959000db6bdf7f39c9807058` (`if: false` on the Upload APK step). Analyze, Test and APK build remain in the workflow. Keep upload disabled until explicitly requested.

### 32.4 Eight-stage status — supersedes the stale Stage 1 blocker recorded in sections 30–31
| Stage | Current disposition |
|---|---|
| 1. Diagnostic test and CI integrity | **CLOSED** — Run #817 Analyze/Test passed; output was reviewed and reconciled with the exact production source. Upload-only failure is non-blocking for diagnostic validity. |
| 2. Measurement/render parity analysis | **IN PROGRESS** — inherited-style mismatch is established (Arial and letterSpacing 0.25 versus unspecified in the measurement TextStyle); remaining parity dimensions still require review. |
| 3. Word-wrap and punctuation analysis | **PARTIALLY ESTABLISHED** — prior controlled letterSpacing probes remain accepted for their exact fixtures; do not rerun them. Broader wrap/punctuation behavior is not globally closed. |
| 4. Fonts and text-style configuration | **IN PROGRESS** — fontFamily and letterSpacing discrepancy now source- and runtime-supported; causal contribution of fontFamily is not independently isolated. |
| 5. Dimensions, available width, and constraints | **OPEN** — previously recorded 441 measurement versus approximately 437 rendered content width remains to be reconciled against actual constraints. |
| 6. Arabic/mixed-direction behavior | **OPEN** — BiDi punctuation/neutral resolution remains a separate track; do not infer it from this style mismatch. |
| 7. Root-cause isolation and proof | **OPEN** — no unique root cause has been demonstrated across all observed symptoms. |
| 8. Repair validation and regression testing | **NOT STARTED** — no production repair has been authorized or made. |

**Fully closed stages: 1/8.** Do not count a partially established stage as closed. The investigation remains open-ended if evidence exposes additional factors.

### 32.5 Next action and restrictions
- Continue with Stage 2/4/5 source and evidence reconciliation, beginning with the remaining measurement/render inputs and exact width constraints; do not repeat the 37-test suite or prior letterSpacing experiments.
- Keep production code untouched. No production fix, merge, or root-cause declaration until the remaining independent factors and symptom tracks are resolved.
- Keep APK artifact upload disabled until the user explicitly requests an APK artifact.


### 32.6 Repository-wide branch cross-check (2026-11-23)
- Enumerated all **32 branches** returned by GitHub for this repository and fetched `lib/features/editor/question_layout.dart` plus `lib/features/editor/exam_editor_page.dart` where present.
- Across the branches containing `QuestionLayout`, no inspected version explicitly sets `letterSpacing` or `fontFamily` in the question measurement TextStyle. The active main/diagnostic/Phase-2 branches share the same current `question_layout.dart` blob (`e99aa2f3d90f2556bcd69f4720fd48674fbdbf29`) and editor-page blob (`a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5`).
- Older relevant branches use the same basic TextPainter style construction but hard-code RTL/right alignment instead of accepting the current direction/alignment arguments; this is a historical implementation difference, not evidence that the active main path inherits theme styles.
- Several legacy/template branches do not contain `question_layout.dart` or do not call `QuestionLayout.measureHeight()`; they are not the active current measurement path. No alternate branch inspected provides a hidden implementation that explicitly supplies the missing font family or letter spacing.
- This is a targeted cross-branch audit of the two relevant production files, not a claim that every unrelated file in every historical branch has been line-by-line reviewed.

### 32.7 Immediate continuation
- The next distinct unresolved measurement input is the width constraint: `_measureQuestionHeight()` passes 441 page units, while the render tree applies 5 units of horizontal Container padding on each side and 14 units of question Padding on each side inside a 475-unit Positioned width, leaving 437 units for the Text. The same page scale multiplies both widths, so the relative 4-unit gap remains.
- Do not repeat letterSpacing probes or the 37-test suite. Continue by resolving the width/constraint discrepancy from the existing layout tree and the already captured geometry; if an additional experiment is necessary, isolate width alone in a narrowly scoped diagnostic and do not alter production behavior.


---

## 33. Investigation evidence checkpoint — source parity and width constraints (2026-11-23)

**Scope:** documentation-only evidence update. No production source, runtime behavior, test source, template, or schema changed in this section.

### 33.1 TextPainter construction — source-level proof
- Re-read `lib/features/editor/question_layout.dart` on the diagnostic branch. `QuestionLayout.measureHeight()` creates a standalone `TextPainter` and passes a `TextSpan` whose `TextStyle` explicitly sets `fontSize`, `height` (`lineHeight`), `fontWeight`, and `fontStyle`.
- That constructor does not set `letterSpacing` or `fontFamily`, and does not read or merge an ambient `DefaultTextStyle`.
- The diagnostic test's `QuestionLayout TextPainter source mirror` uses the same `TextStyle` construction. Its `letterSpacing=null` and `fontFamily=null` values therefore match the source-defined style configuration. This is source-level proof of the constructor inputs, not direct runtime inspection of the private local `TextPainter` instance.
- The diagnostic `RenderParagraph` sample logged `letterSpacing=0.25` and `fontFamily=Arial` for the production-equivalent `Text` mounted under `MaterialApp`/`Scaffold`. It did not instantiate the complete `ExamEditorPage`; preserve that qualification.
- Combined finding: the measurement path does not explicitly carry the two inherited typography values observed in the render-context sample. This establishes a measurement/render configuration mismatch; it does not establish that either property alone is the unique cause of all observed height, wrapping, or punctuation symptoms.

### 33.2 Width constraint — source trace
- `exam_editor_page.dart` declares `_questionWidth = 475.0`.
- `_measureQuestionHeight()` calls `QuestionLayout.measureHeight()` with `maxWidth: _questionWidth - 34`, i.e. **441 page units**.
- The question render path places the element in a `Positioned` of `element.width * scale` (the question element width is `_questionWidth`), then applies `Container(padding: EdgeInsets.all(5 * scale))`, followed by `_elementContent()`'s question `Padding(horizontal: 14 * scale)`.
- The resulting Text content width is `(475 - 10 - 28) * scale = 437 * scale` page units, while measurement uses `441 * scale` page units. The render content is therefore **4 page units narrower** under the same scale.
- This is a source-verified width/constraint discrepancy. Its independent effect on line breaks, height, or the user's observed punctuation placement has not yet been isolated. Do not infer that it explains the BiDi punctuation issue.

### 33.3 Eight-stage disposition — current
| Stage | Current disposition |
|---|---|
| 1. Diagnostic test and CI integrity | **CLOSED** — Run #817 Analyze and Test passed; the diagnostic output and source mirror were reconciled. APK artifact upload failure was storage-only. |
| 2. Measurement/render parity analysis | **IN PROGRESS** — typography configuration mismatch is source-verified; width mismatch is now source-verified; remaining effective constraints and metric consequences are not fully reconciled. |
| 3. Word-wrap and punctuation analysis | **PARTIALLY ESTABLISHED** — retain prior controlled letterSpacing findings only for their tested fixtures; do not repeat those experiments. General punctuation behavior is not closed. |
| 4. Fonts and text-style configuration | **IN PROGRESS** — Arial/letterSpacing discrepancy is established between the render-context sample and measurement constructor; independent causal contribution of fontFamily is not isolated. |
| 5. Dimensions, available width, and constraints | **PARTIALLY ESTABLISHED** — exact 441-versus-437 source geometry is traced; its isolated effect on wrapping/height remains untested. |
| 6. Arabic/mixed-direction behavior | **OPEN** — the handset BiDi punctuation/neutral-resolution observations remain a separate unresolved track. |
| 7. Root-cause isolation and proof | **OPEN** — no reproducible unique root cause has been demonstrated across the observed symptoms. |
| 8. Repair validation and regression testing | **NOT STARTED** — no production repair has been authorized or made. |

**Fully closed stages: 1/8.** Partially established stages are not counted as closed.

### 33.4 Constraints and next action
- Do not rerun the 37-test suite or the prior letterSpacing experiments.
- Do not modify production code or merge PR #28 on the strength of these findings.
- The next distinct measurement task is to resolve the 441/437 width effect from existing evidence first. If evidence is insufficient, use one narrowly scoped, test-only width comparison with all other inputs fixed; do not change production behavior.
- Keep the BiDi punctuation track separate. Continue only with evidence that distinguishes paragraph direction/neutral resolution from typography and width effects.
- APK artifact upload remains disabled on `main` by commit `3a9e3c7f81c9b5bd959000db6bdf7f39c9807058`; do not re-enable it unless an APK artifact is explicitly needed.


## 34. License Center planning update — approved product model and phase placement (2026-11-23)

**User approval:** Trial by administrator-issued one-time code; expiry to read-only; permanent Base license purchased once; optional Pro monthly/annual; administrator-configurable device count and controlled transfer; direct APK distribution.

**Roadmap placement:**
- Phase 1 remains closed.
- Phase 2 remains the active engineering phase; no licensing implementation is introduced there.
- Phase 2.5 — Application Feature Consolidation & Scope Review remains a mandatory post-Phase-2 gate.
- The Monetization-Ready Architecture checkpoint follows Phase 2.5 and is the final mandatory gate immediately before Phase 3.
- The actual License Center implementation is a distinct Phase 3 commercialization work package, after core editor contracts/data protection are stable and before paid public launch.

**Initial MVP target:** 7–10 working days after prerequisites/accounts are ready. This is a planning estimate, not a guaranteed delivery date.

**Mobile-only / zero-cost target:** GitHub source control, Cloudflare Pages admin UI, Cloudflare Workers API, and Supabase Free PostgreSQL/Auth. No separate Android admin app. No billing method, paid upgrade, custom domain, or automatic charge. Free-tier quotas, inactivity behavior and availability must be verified before provisioning; a zero-cost pilot is targeted, not permanently free production availability.

**Security/data constraints:** signed certificates, server-held Ed25519 private key, Android Keystore installation keys, one-time atomic code redemption, audit trail, configurable device transfer, offline verification, Trial read-only fallback, Pro-to-Base fallback, and no deletion/withholding of exam data due to expiry.

**Documentation branch commits:**
- ADR-001 created on `phase-2-engine-map`.
- Phase 2 engine-map architecture boundary and Phase 2 roadmap placement updated.
- Canonical Phase 3 roadmap updated with the License Center commercialization work package.
- These are documentation changes only; no app source, test, dependency, backend, dashboard, or deployment was changed.


## 20. Owner decision — permanent release control and free pilot (2026-11-24)

This section records the approved release/commercial strategy. It supersedes older roadmap notes that defer all release-control work until Phase 3 or impose a 7–10-working-day dashboard target.

- **Permanent release invariant:** no distributable Exam Editor Pro release may ship without a tested owner-controlled remote release/update path.
- **Phase 2:** add the minimum Remote Release & Update Gate as an early shared-system deliverable and a hard precondition for the first public APK. It includes stable HTTPS policy endpoint, latest/minimum supported version, mandatory/optional update policy, in-app APK download, digest and package/signature validation, Android installer handoff, and failure/offline recovery tests.
- **Free public pilot:** after the gate and release acceptance pass, distribute directly as APK outside Google Play. Pilot users receive full editing access without subscription or activation-code requirement. Target about 30 days, extendable at the owner's discretion; no automatic shutdown is authorized.
- **Phase 3 during pilot:** build the full mobile-first Arabic RTL administration dashboard and License Center, integrate release management into the dashboard, complete legacy parity and teacher-workflow acceptance, and prepare commercial operations.
- **Dashboard schedule:** the former 7–10-working-day target is withdrawn. Readiness, not a calendar deadline, governs paid launch.
- **Paid launch:** remains disabled until the dashboard, license lifecycle, device controls, audit, security, data protection, update control, legacy parity, and teacher acceptance pass a distinct commercial-readiness gate and the owner authorizes activation.
- **Android distribution:** Google Play and Telegram are not required. The app can download and verify its APK internally, then invoke Android's official installer; silent installation or bypassing OS consent is not promised. Keep applicationId and signing identity stable; increment versionCode.
- **Ownership and resilience:** owner controls provider accounts, stable endpoint, artifact hosting, and signing-key backup. Do not embed admin secrets in APK. Offline clients cannot receive new commands until reconnecting; cached policy must have bounded freshness. A network/update failure must not delete or corrupt exam data.
- **Reference ADRs:** `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` and `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md`.
- **Status:** Phase 1 CLOSED; Phase 2 OPEN / ACTIVE; Phase 2.5 required; Phase 3 NOT STARTED / DEFERRED. This is a documentation/roadmap decision only; no implementation or deployment is claimed.



## Update — Phase 2 roadmap reviewed; Phase 2.5 and Phase 3 roadmaps separated (2026-11-24)

- The user supplied the detailed proposed Phase 2 execution map. The working chat roadmap is being revised to distinguish minimum production E1 from research/contracts/PoCs for E2–E7, while retaining shared-system, PDF/Print, WebView, Level 1, future-feature preparation, evidence, and release-gate requirements.
- Confirmed engine naming from the research map: E1 = Page & Canvas; E2 = Text; E3 = Mathematics & Matrix; E4 = Geometry; E5 = Chemistry; E6 = Assets; E7 = Exam & Question. Do not label E1 as Text.
- Created docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md on main. It defines Phase 2.5 as a post-Phase-2 consolidation/exit review and mandatory pre-Phase-3 Monetization-Ready Architecture checkpoint; it does not authorize feature implementation.
- Created docs/architecture/PHASE-3_EXECUTION_ROADMAP.md on main. It consolidates production E1–E7, shared systems, independent PDF/Print, teacher features, YouTube Source 01/02/03 implementation, Level 2 legacy parity, and the full administration dashboard/License Center during the free pilot.
- The GRADING_AND_MULTI_PAGE_TOTAL / Issue #22 package retains its previously recorded owner-notification trigger; it is not automatically scheduled by this roadmap.
- The minimum Remote Release & Update Gate remains a Phase 2 prerequisite before the first public APK under ADR-002. The free pilot remains full-access and free, approximately 30 days as a planning target and extendable by the owner; paid activation remains separately gated and requires explicit owner approval.
- These are documentation changes only. No application source, template asset, dependency, CI workflow, branch ref, PR, or issue was changed. No CI or runtime test was run.


---

## 35. E3 — Mathematics & Matrix Engine audit (2026-11-29)

**Audit disposition:** The E3 responsibility boundaries and engineering levels are specified. The specification is consistent with the controlling Phase 2 roadmap when the D levels are treated as engine-level engineering maturity levels, not as project phases or permission to implement all capabilities during Phase 2. This section records the audit specification and its phase boundary; it does not claim production implementation, executed tests, or E3 production acceptance.

### 35.1 Owner-confirmed product scope and responsibility separation

**Approved E3 scope**
- A complete linear-algebra editor.
- Symbolic solving, simplification and factorization.
- The mathematical editor, symbolic/linear-algebra processing and mathematical rendering are distinct responsibility domains.
- Calculus/differentiation/integration is deferred; it is not silently included in the current E3 commitment.

**Three architectural responsibility domains**
1. **Mathematical Editor:** structured authoring and editing of mathematical expressions and matrix input.
2. **Symbolic & Linear Algebra Core:** canonical mathematical representation, symbolic operations and linear-algebra semantics.
3. **Mathematical Rendering:** conversion of canonical mathematical structures into a faithful visual representation.

The three domains are responsibility boundaries, not three implementation phases. Flutter/Dart remains the application and canonical data authority. WebView remains restricted to the specialized mathematics and chemistry editors; it must not become the owner of E3 canonical data or leak into unrelated application functions. The selected CAS is deliberately deferred to technology evaluation and is not a blocker for completing the architecture audit.

### 35.2 Adopted engine-level maturity method — D

The final consistency review against the active Phase 2 roadmap, this unified audit register and the Phase 2 closure requirements found the D method compatible subject to the following binding interpretation:

| Level | Name | E3 meaning |
|---|---|---|
| L1 | Foundation & Architecture | Define the stable expression/matrix models, parser/AST, core contracts, validation, editor/core/renderer separation and integration boundaries. |
| L2 | Complete Current Capabilities | Define and ultimately deliver the complete approved current E3 functionality: structured editing, symbolic solving/simplification/factorization, the approved linear-algebra operation set and faithful rendering. |
| L3 | Engineering Maturity & Future Readiness | Establish measurable performance, numerical/symbolic reliability, failure recovery, regression protection, extensibility and replaceable-CAS architecture. |

**Consistency conditions**
- D is an engine-level lifecycle and maturity model. It does not rename, reorder or replace project phases.
- L2 describes the complete approved capability target; it does **not** move E3 production implementation into Phase 2.
- L3 maturity work does not become a reason to defer any capability already committed to L2.
- Completing an engine's L1/L2/L3 specification or audit does not close Phase 2 automatically.
- D does not change the approved engine-wave order, dependencies or sequencing.
- Phase 2 remains limited for E3 to research, architecture/contracts, technology evaluation, bounded PoCs, test specifications and evidence/disposition. Full production E3 implementation and functional acceptance remain in Phase 3, consistent with the owner-approved Phase 2 scope amendment recorded in the handoff register.
- Phase 2.5 was canceled by the owner on 2026-11-29. Its contents are not redistributed by this E3 update; that work is deferred until the Phase 2 roadmap is completed and the owner authorizes the planned allocation.

**Method decision:** D is accepted as the common engineering maturity method for E1–E7, subject to the above phase-boundary interpretation. This does not alter the order of engine audits or implementation waves.

### 35.3 L1 — Foundation & Architecture

**Objective:** establish a stable mathematical foundation that supports the approved current capabilities without coupling the editor, computation and rendering layers.

**Required scope**
- Mathematical expression model and canonical internal representation.
- Parser and AST construction, including tokenization, parentheses and operator precedence.
- Separation of editor state, canonical mathematical data, symbolic computation and rendering.
- Symbolic-core interfaces and extension points, without prematurely selecting a CAS.
- Matrix model supporting variable dimensions, element types and dimension validation.
- Validation and typed error/reporting model for malformed expressions and invalid operations.
- Rendering boundary and mapping from canonical expression/matrix structures to visual output.
- Integration contracts with E1 and E2 and applicable shared document/persistence/PDF systems.
- CAS-independent contracts so a later technology choice does not force editor or data-model reconstruction.

**L1 completion evidence**
- Expression and matrix models are documented and internally coherent.
- Representative valid and invalid expressions parse to expected AST structures.
- Operator precedence, grouping and parenthesis rules are unambiguous.
- Matrix dimensions and invalid operations are validated consistently.
- Editor, computation and renderer can be tested independently.
- Integration contracts and error semantics are documented and contract-testable.
- The architecture does not depend on a selected CAS package.

**L1 acceptance-test groups**
- AST construction and structure.
- Operator precedence and associativity.
- Nested/grouped parentheses.
- Invalid syntax and error location/classification.
- Matrix dimensions and incompatible-operation rejection.
- Separation of editor, computation and renderer state.
- E1/E2 integration-contract tests.

### 35.4 L2 — Complete Current Capabilities

**Objective:** define the complete functional target for the currently approved E3 scope. The following is the Phase 3 production capability target; Phase 2 may research, contract and PoC these capabilities but must not be reported as having implemented them.

**Mathematical Editor**
- Create and edit structured mathematical expressions.
- Fractions, parentheses, exponents, roots, symbols, variables and functions.
- Compound/nested expressions without loss of mathematical structure during editing.

**Symbolic Core**
- Simplification and algebraic equivalence.
- Factorization, with reverse-expansion verification.
- Symbolic equation solving, with substitution-based solution verification.
- Constants, variables, rational/algebraic expressions, powers, roots and approved function scope.
- Solution steps where the selected implementation can produce reliable and meaningful steps.

**Matrix & Linear Algebra**
- Matrix creation/editing and dimension-aware operations.
- Addition, subtraction, multiplication and scalar multiplication.
- Transpose, inverse, determinant and rank.
- Linear-system solving, including no-solution and multiple-solution cases.
- Linear independence/dependence.
- Eigenvalues and eigenvectors.
- Other basic and advanced linear-algebra operations included in the approved current scope; any expansion beyond that scope requires explicit review.

**Mathematical Rendering**
- Faithful rendering of expressions, fractions, roots, exponents and compound structures.
- Rendering of matrices of supported dimensions.
- Correct ordering and visual grouping of symbols and operators.
- Consistent rendering of results and supported solution steps.
- Preservation through editing, persistence/recovery and PDF/export integration.

**L2 completion evidence and acceptance**
- Every approved capability has a requirement-to-test trace.
- Symbolic outputs are checked by substitution, equivalence or another independent mathematical oracle appropriate to the operation.
- Factorization is checked by expansion; matrix operations against independent reference results; inverse by identity multiplication; determinants and eigenvalues by independent identities/characteristic-polynomial checks.
- Linear-system tests cover unique, inconsistent and underdetermined systems.
- Rendering is compared against a reviewed reference corpus.
- Persistence/recovery and PDF/export tests demonstrate no loss or corruption of mathematical structure.
- Invalid input, singular matrices, incompatible dimensions, undefined operations and boundary cases are explicitly tested.

### 35.5 L3 — Engineering Maturity & Future Readiness

**Objective:** make the implemented E3 capabilities reliable, efficient and extensible.

**Required scope**
- Performance and memory behavior for large expressions and matrices.
- Numerical precision, stability and explicit handling of singular/undefined/ill-conditioned cases.
- Symbolic consistency and deterministic behavior where required.
- Cancellation, timeout/resource limits and safe recovery from expensive or failed operations.
- Regression, property-based and broader mathematical reference-corpus coverage.
- Stress and long-duration stability tests.
- Extensible mathematical domains and linear-algebra capability growth.
- CAS replacement/upgrade without rebuilding the editor or changing canonical document contracts.
- Diagnostics and measurable detection of performance or correctness regressions.
- Stable integration with the wider application.

**L3 completion evidence**
- Benchmarks and resource budgets are measured and documented.
- Numerical tolerances and accuracy policy are justified by the selected technology and test corpus.
- Stress, recovery, regression and compatibility tests pass on identified target environments.
- Extension and CAS-substitution tests demonstrate that stable contracts remain intact.
- No critical unresolved correctness or data-integrity defect remains.

### 35.6 Cross-level non-overlap rules

| Concern | Assigned level |
|---|---|
| Expression model, parser and AST foundation | L1 |
| Symbolic simplification/factorization/solving capability | L2 |
| Performance optimization of expensive symbolic operations | L3 |
| Matrix data model and dimension validation | L1 |
| Determinant, inverse, rank and linear-system capability | L2 |
| Large-matrix performance and numerical stability | L3 |
| Rendering architecture and canonical-to-visual boundary | L1 |
| Correct rendering of all approved expression/matrix forms | L2 |
| Advanced rendering performance and extensibility | L3 |

Architecture existing on paper is not evidence that the corresponding functional capability is implemented. L3 must not be used to postpone a capability committed to L2.

### 35.7 Technology decisions, thresholds and evidence integrity

- No CAS package is selected by this audit. Selection belongs to the planned technology-evaluation work and must compare correctness, coverage, license, SDK compatibility, Android release behavior, offline operation, performance, memory, APK impact and reversibility.
- Do not invent numeric latency, memory or precision thresholds. Define them during technology evaluation using representative workloads, target devices and measured baselines; record the rationale and acceptance limits before treating them as gates.
- The existing math renderer PoC test is authored evidence only. It is not represented as executed or passed by this audit.
- No runtime, Android-device, PDF-visual, performance or stress test was run as part of this documentation review.
- No CAS, renderer or other package was installed or approved by this record.
- No application source, dependency, template asset, workflow, branch ref, PR or issue was changed.

### 35.8 E3 audit result and next action

**E3 audit result:** the approved product scope, three responsibility domains, L1/L2/L3 boundaries, non-overlap rules, acceptance groups and technology deferrals are now specified. The D method has passed the consistency review and is adopted for E1–E7 under the phase-boundary conditions in Section 35.2.

**Status distinction**
- E3 audit specification: **READY FOR OWNER REVIEW / closure as an audit specification**, not production completion.
- Phase 2 E3 work: **OPEN** for roadmap-defined research, technology evaluation, bounded PoC and evidence/disposition gates.
- E3 production implementation: **NOT STARTED / Phase 3**.
- E3 L1/L2/L3 implementation acceptance: **NOT CLAIMED**.

The next engine audit is E4, preserving the approved engine order and dependency sequence. E3's remaining Phase 2 technology/PoC evidence is still tracked as Phase 2 work and must not be erased or silently marked complete by moving the audit focus to E4.


---

## 36. E5 — Chemistry Engine audit (2026-11-29)

**Audit disposition:** The six functional responsibility domains C1–C6 are defined as the stable scope taxonomy for E5. This is an engine audit specification, not production implementation, technology selection, or a claim that curriculum coverage has been verified against all official textbooks. The exact grade/topic/feature trace remains open pending authoritative curriculum evidence.

### 36.1 Controlling scope and architecture

- E5 is one Chemistry Engine serving the unified Yemeni curriculum taxonomy. Aden, Sana'a and teacher-customized curriculum paths are represented as curriculum metadata/filters; they do not create separate E5 implementations.
- Current educational coverage is limited to the Yemeni curriculum through Grade 9. All approved Grade 9 chemistry requirements remain in current scope. Secondary-school requirements are deferred to later application updates and must not be silently added to the current L2 commitment.
- The Phase 3 A5 scope is controlling for the existing project commitment: chemical formulas, subscripts, superscript charges, states of matter, reaction arrows, reaction conditions, balanced equations, and approved school-level organic structures where in scope; editable chemical source/model; stable persistence; Flutter integration; offline behavior; error recovery; and PDF output.
- The chemistry research note is a candidate/PoC plan, not a package decision. No renderer, CAS, chemistry editor library, or WebView implementation is selected by this audit.
- Flutter/Dart remains the application and canonical document-data authority. WebView is permitted only inside the specialized E3 mathematics and E5 chemistry editors, when justified; it must not own canonical chemical data, document persistence, or unrelated application behavior.
- E5 owns chemical semantics and its editable chemical source/model. Document Core owns canonical document lifecycle, persistence, schema migration and recovery. E1 owns page/canvas placement and interaction primitives; E2 owns surrounding general text behavior; the shared PDF & Print system owns final document export. E5 supplies a stable rendering/export adapter and must not become a duplicate PDF engine.
- The engine must operate offline after installation. Any technology choice must prove Android release behavior, source round-trip, error recovery, licensing, measurable layout, and PDF/print fidelity before adoption.

### 36.2 Final functional responsibility domains C1–C6

| Domain | Name | E5 responsibility boundary | Explicit exclusions / boundary |
|---|---|---|---|
| C1 | Chemical Notation & Formula Engine | Chemical symbols and notation; formulas; subscripts and superscripts; ionic charges; grouped ions and parentheses; isotope/atomic notation where taught; state labels; correct inline handling of Latin chemical notation within Arabic RTL text. | Does not own full reaction structure (C2), general Arabic paragraph editing (E2), or generic mathematical expressions (E3). |
| C2 | Chemical Equations & Reaction Engine | Reactant/product structure; reaction arrows (forward/reversible as required); coefficients; reaction conditions; balanced-equation authoring and display; ionic equations and gas/precipitate markers where taught; editable equation gaps/blanks for exam questions. | “Balanced equations” requires reliable authoring/representation; automatic equation balancing is not assumed unless separately justified by curriculum and approved requirements. Formula token semantics remain C1. |
| C3 | Molecular & Structural Representation Engine | Molecular representations at atom/bond level; simple molecular diagrams; condensed/structural formulas; school-level organic structures and common bonds/functional groups only to the extent required by the current curriculum. | Not the general educational-diagram domain (C4). The entire C3 domain is not deferred to secondary school; only specific structures not required through Grade 9 may be deferred. |
| C4 | Chemical Models, Diagrams & Apparatus Engine | Educational visual representations such as particle arrangements, atomic/electron-shell models, bonding models, laboratory apparatus, separation setups, pH scales and other chemistry-specific diagrams when verified in the current curriculum. | Does not imply unrestricted 3D molecular simulation, scientific visualization software, or advanced laboratory simulation. Exact templates and grade coverage require textbook traceability. |
| C5 | Chemical Quantitative Problems Engine | Chemistry-specific quantities, units, relationships and problem representations; curriculum-required concentration, mass/volume and percentage calculations; structured values and units; integration with mathematical expression services where needed. | E5 owns chemical meaning, units and problem semantics. E3 may provide general mathematical editing/processing/rendering. C5 is not a general-purpose calculator or replacement for E3. |
| C6 | Chemical Authoring & Integration Engine | Chemistry-specific authoring/editing workflow; insertion and editing within exam questions; selection, validation, preview and recoverable error presentation; integration contracts with Flutter, E1/E2, Document Core and shared PDF & Print; stable chemical source/model round-trip. | Does not own the whole application UI, canonical document persistence, page composition, or the shared PDF renderer. |

These six domains are functional responsibility boundaries, not six separate packages, widgets, or implementation phases. A single exam question may contain content from multiple domains.

### 36.3 Domain status and evidence discipline

| Domain | Scope status | Evidence / remaining verification |
|---|---|---|
| C1 | Required current E5 domain | Explicitly supported by A5 formulas, subscripts and superscript charges, and by the chemistry research corpus. Exact notation variants and grade mapping require curriculum trace. |
| C2 | Required current E5 domain | Explicitly supported by A5 reaction arrows, conditions and balanced equations, and by the research corpus. Automatic balancing is not committed. |
| C3 | Required bounded domain | A5 explicitly includes approved school-level organic structures where in scope. The Grade 1–9 curriculum must determine which structures are actually required; secondary-only content remains deferred. |
| C4 | Domain established; feature inventory open | The supplied comparative study proposes models, apparatus and pH representations, but its claims are not treated as textbook-verified. Confirm each diagram/model against authoritative books and exercises before adding it to current L2. |
| C5 | Domain established; feature inventory open | The supplied study identifies Grade 9 concentration and mass-percentage calculations. Confirm exact laws, units, examples and exercise forms against authoritative textbooks. Chemical calculation semantics remain E5; generic math services remain E3. |
| C6 | Required platform/integration domain | A5 requires editable source/model, stable persistence, Flutter integration, offline operation, error recovery and PDF output. Ownership is split across E5 and the shared systems as defined in Section 36.1. |

The Google-generated curriculum comparison is a discovery input only. Claims such as exact Aden/Sana'a textbook equivalence, “100%” or “95%” overlap, the exact grade at which a topic first appears, and the detailed lesson/page assignments remain unverified until checked against authoritative textbook editions and annual deletion/adaptation documents. Do not encode these claims as facts.

### 36.4 Cross-domain ownership rules

- C1 provides reusable notation primitives consumed by C2 and C3; C2 must not implement a second formula/charge parser.
- C3 models molecule/structure topology; C4 models pedagogical diagrams, apparatus and schematic teaching aids. A particle diagram or Bohr-style model is C4; a chemically meaningful atom/bond structure is C3.
- C5 references C1 notation and may use C2 reaction context. E5 retains chemical units, quantities and domain validation; E3 remains responsible for general mathematics.
- C6 coordinates authoring and integration but does not absorb the responsibilities of E1, E2, Document Core or PDF & Print.
- Chemical source/model is canonical within E5's domain. Rendered SVG/bitmap/HTML is a derived view/export representation and must never be the only persisted source.
- The rendering technology must be replaceable without changing the canonical chemical data contract.

### 36.5 Technology and evidence gates

The existing research shortlist remains unchanged: `flutter_math_fork` as the current baseline, `flutter_tex`/MathJax as a candidate, and `val_latex`/`val_latex_flutter` as a challenger. None is selected. The shared PoC corpus and gates in `PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md` remain mandatory, including formulas, charges, state symbols, reaction arrows/conditions, balanced equations, ionic/electron notation, approved organic notation, Arabic RTL/mixed LTR, wrapping, malformed-source diagnostics, offline/airplane-mode, Android release, exact source preservation, measurable layout, PDF/print comparison, license review and resource measurements.

No chemistry PoC execution, offline runtime result, Android release verification, PDF/print visual acceptance, package installation, or production implementation is claimed by this audit.

### 36.6 E5 audit result and next action

- C1–C6 responsibility domains: **DEFINED / READY FOR OWNER REVIEW**.
- Detailed Grade 1–9 curriculum-to-feature matrix: **OPEN / source verification required**.
- L1/L2/L3 boundaries and level-specific completion/acceptance criteria: **NEXT AUDIT STEP**.
- Technology selection and chemistry PoC: **DEFERRED to the planned technology-evaluation gate**.
- E5 production implementation: **NOT STARTED / Phase 3**.
- No application source, dependency, template, workflow, branch, PR or issue was changed by this audit update.


### 36.7 Owner decision — E5 L1/L2/L3 boundaries approved (2026-11-29)

The owner explicitly approved the proposed allocation of all six E5 responsibility domains across the three D maturity levels:

- **L1 — Foundation & Architecture:** establish the architecture, canonical models, validation contracts, editor/rendering separation and cross-system integration contracts for **all C1–C6**. No complete domain is excluded from L1 architecture.
- **L2 — Complete Current Capabilities:** complete the currently approved, curriculum-verified functionality of **all C1–C6** for the Yemeni curriculum through Grade 9. No complete domain is moved out of L2. The exact feature inventory remains controlled by authoritative textbook and curriculum evidence; unverified proposed features are not automatically committed.
- **L3 — Engineering Maturity & Future Readiness:** improve reliability, performance, diagnostics, compatibility, extensibility and future curriculum readiness across the six domains without using L3 to postpone current capabilities committed to L2.

**Binding interpretation and phase boundary**
- C1–C6 remain responsibility domains within one E5 engine, not six independent editors or packages.
- This decision follows the D interpretation recorded in Section 35.2: L1/L2/L3 are engine-level maturity levels, not project phases, and do not reorder engine waves or dependencies.
- During Phase 2, E5 work remains research, architecture/contracts, curriculum traceability, technology evaluation, bounded PoCs, test specifications and evidence/disposition. This approval does not authorize production implementation.
- Production implementation and functional acceptance of E5 remain in Phase 3, after the required project-phase entry gates. Phase 2.5 remains canceled and is not reinstated.
- No chemistry library is selected by this decision. The renderer shortlist and technology-evaluation gates in Section 36.5 remain unchanged.
- Curriculum evidence gaps for C3, C4 and C5 remain open; the owner approval of the level allocation does not convert unverified curriculum claims into requirements.

**Disposition:** E5 L1/L2/L3 responsibility allocation is **OWNER-APPROVED**. The detailed curriculum-to-feature matrix, technology selection, PoC evidence and production implementation remain open at their assigned gates. No application code, dependencies, workflows, branch refs, PRs or issues were changed by this decision.


## 2026-12-05 — Disabled image action placeholder

- Working branch: `fix/question-reflow-grade-grid-drag-drop`.
- Commit: `bb94ed3137609eb550f5a1f6edc0be10358ca66f`.
- Replaced the reserved 48px toolbar spacer in the question editor with a disabled image icon button (`onPressed: null`); localized tooltip indicates the feature is coming soon.
- No image insertion workflow was implemented; no schema or document model changes were made.
- CI run `47562492120` was still in progress at the time of this entry. No test, APK, or device-validation success is claimed.
- Branch remains unmerged.
