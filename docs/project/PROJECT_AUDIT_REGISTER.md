# PROJECT AUDIT REGISTER — Exam Editor Pro

**Audit snapshot:** 2026-11-20  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
**Branch audited for current application state:** `main`  
**Main head at snapshot:** `d5e0a17d1067152cf966fedea27fadad61fa646f`  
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

## 9. Branch inventory and comparison to main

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

## 10. Pull request audit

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
| E3 — Mathematics & Matrix | Candidate research and a shared equation-renderer corpus are documented. Existing `flutter_math_fork` remains a baseline candidate; `val_latex` and other options require measured comparison. No renderer winner or production math model is approved. | `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md`; math section in `PHASE-2_ENGINE_MAP_RESEARCH.md`; `test/engine_poc/math_renderer_poc_test.dart` | Candidate research + authored PoC test; no separate runtime/device/PDF comparison result is recorded. CI suite pass for the cited commit is not renderer acceptance. | **OPEN.** Execute the corpus across fractions, matrices, nested expressions, RTL/mixed content, source round-trip, Android release and PDF export; record measured results and license/package decision. |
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
