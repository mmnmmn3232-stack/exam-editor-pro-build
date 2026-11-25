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



## Monetization-Ready Architecture checkpoint — scheduled mandatory gate (2026-11-21)

**Timing decision:** Execute immediately after Phase 2 is formally closed and before Phase 3 work begins. This is a mandatory pre-Phase-3 gate, not work to defer until release or monetization. Phase 2 must continue on its current track; this checkpoint does not interrupt or expand the current Text Engine/Bidi investigation.

**Gate:** Phase 3 must not start until this checkpoint is reviewed, documented, and its architectural requirements are integrated into the project plan.

**Scope at checkpoint (architecture only; no monetization implementation):**
- Central entitlement/feature-access model with free/base, Pro, license, and time-limited rewarded access sources.
- License architecture for one-time codes, duration/expiry, device binding, revocation/replacement, secure validation, and offline grace behavior; acknowledge that device binding is deterrence, not absolute anti-tamper protection.
- Provider-independent Ads integration boundary for rewarded ads, no-ad-available handling, reward grants, and avoiding ad dependencies in core editing/save flows.
- Subscription/renewal/payment integration boundaries; local/manual-payment workflow and future admin issuance/management are considered, not built now.
- Expiry behavior must preserve base functionality and all user data; Pro-only access may expire, but exams/data cannot be deleted or held hostage.
- Cross-check the design against all seven engines, identity/permissions, hybrid storage, backups/restore, offline operation, migration, and future school-suite expansion.

**Deliverables/exit criteria:** a decision record and updated architecture/roadmap specifying contracts, data boundaries, security/privacy considerations, offline policy, migration implications, and integration points; identify what is intentionally deferred. No SDK, ad network, payment processor, backend, subscription UI, activation-code issuing system, or paid feature implementation is added during this checkpoint unless separately approved and scoped.

**Status:** SCHEDULED — BLOCKS PHASE 3 START until completed and signed off. Not started; no code changes for monetization.


## 30. Diagnostic CI #705 — Phase 1 closure and first word/punctuation offset results (2026-11-22)

**Evidence source:** GitHub Actions run [#705 / 45025737177](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45025737177), branch `phase-2/textpainter-parity-isolation`, commit `529af572ab0bbeb043c5c61ec556f3ec4768ea15`. This is diagnostic-branch evidence only; it is not a production-source change or merge approval.

### Phase 1 — diagnostic harness and test integrity: CLOSED

- `flutter analyze`: passed; log reports `No issues found!`.
- `flutter test`: passed; 59 tests passed.
- Release APK build (`assembleRelease`): passed.
- Artifact upload: passed; `professional-exam-editor-apk`, 33,640,929 bytes. ZIP SHA-256: `40e5c567bb83a2b122526cb9061a20284cb1f4c062e8cfdc98b01850e532cbe9`.
- The production-mirroring parity test obtains the intended `RenderParagraph` by its keyed Text widget, reconstructs a `TextPainter` from the paragraph's effective configuration, and asserts geometry parity. The eight-case matrix covers T05-02/T05-03, font sizes 15/18, and widths 441/437.
- **Disposition:** Phase 1 exit criteria are met. This closes the diagnostic tooling/test-integrity phase only; it does not identify or confirm the root cause.

### Initial word/punctuation offset findings — analysis remains open

The executed offset test emitted 57 probes per matrix sweep: 28 for T05-02 and 29 for T05-03. In each of the eight matrix cases:
- T05-02: `currentDiffs=28`, `exactDiffs=0`.
- T05-03: `currentDiffs=29`, `exactDiffs=0`.

Thus the current measurement painter's geometry differs from the live `RenderParagraph` for every recorded word/punctuation probe, while the painter reconstructed from the live paragraph's effective settings matches it for every probe. This is strong evidence of a measurement/render configuration-parity problem. It is not yet a causal proof that any single configuration property explains the handset-visible bidi punctuation defect. Detailed coordinate patterns and controlled isolation remain required.

### Updated investigation disposition

- Phase 1: **CLOSED**.
- Phase 2: **OPEN / IN ANALYSIS** — exact-config parity control passes; current measurement path diverges in all 57 probes per sweep. Detailed coordinate analysis and attribution remain pending.
- Phase 3: **OPEN / IN ANALYSIS** — word and punctuation probes are now executed; the spatial direction and repeatability pattern of the differences still need to be characterized.
- Phases 4–8: **NOT STARTED**.
- Closed phases: **1 of 8**.
- No production source, template, schema v1, dependency, default branch, issue, or PR merge state was changed by this documentation update. PR #27 remains the active diagnostic workspace and unmerged.

### Next action

Inspect the per-probe coordinate output from run #705, classify the displacement by token type and line position, and relate it to the current measurement painter's effective text configuration. Continue with diagnostic-only changes; do not patch production code or merge PR #27 before the evidence establishes a reproducible root cause.

## Diagnostic investigation update — Run #705 coordinate classification (2026-11-22)

The diagnostic branch phase-2/textpainter-parity-isolation, PR #27, remains open and draft. No production code was changed and no merge was performed.

Run #705 / Job #137218250005 was re-parsed at the individual offset-record level. The matrix contains 57 unique probes (T05-02: 28; T05-03: 29), repeated over eight combinations (font sizes 15/18 and widths 441/437), yielding 228 probe-results.

| Fixture | Font | Width | Results | Vertical diffs | Horizontal diffs | Candidate line shifts (>10pt) | Multi-box selections | Box-count mismatches |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| T05-02 | 15 | 441 | 28 | 28 | 12 | 0 | 1 | 0 |
| T05-02 | 15 | 437 | 28 | 28 | 12 | 0 | 1 | 0 |
| T05-02 | 18 | 441 | 28 | 28 | 11 | 0 | 1 | 0 |
| T05-02 | 18 | 437 | 28 | 28 | 11 | 0 | 1 | 0 |
| T05-03 | 15 | 441 | 29 | 29 | 12 | 0 | 6 | 0 |
| T05-03 | 15 | 437 | 29 | 29 | 20 | 6 | 6 | 0 |
| T05-03 | 18 | 441 | 29 | 29 | 19 | 0 | 6 | 0 |
| T05-03 | 18 | 437 | 29 | 29 | 19 | 0 | 6 | 0 |
| **Total** | — | — | **228** | **228** | **116** | **6** | **28** | **0** |

Counts overlap: vertical and horizontal differences are independent measurements, not mutually exclusive categories. Six candidate line reassignments occur only for T05-03 at font size 15 and width 437: word «ثم», segment bien.", word «مع», word «النسبة», and punctuation at offsets 55 and 56. A multi-box selection is expected for some bidi ranges and is not itself an error; no box-count mismatch was observed. Across the 56 punctuation probe-results, vertical differences occurred in all 56 and horizontal differences in 46.

All eight cases continue to report exactDiffs=0. This is a coordinate classification, not root-cause proof. Next: compute per-probe Δtop/Δbottom/Δleft/Δright and correlate by script/punctuation, then isolate candidate configuration variables. Production code remains untouched; PR #27 is not merged.

Source: Run #705, Job ID 137218250005, test commit 529af572ab0bbeb043c5c61ec556f3ec4768ea15.
## Run #705 — detailed per-probe coordinate table

A machine-readable companion table is committed at [docs/offset_probe_deltas_run705.csv](../offset_probe_deltas_run705.csv). It preserves all **228 probe-results** and expands multi-box selections into **262 ordered box-level rows**. Each row reports Δtop, Δbottom, Δleft, and Δright as current measurement painter minus RenderParagraph, alongside fixture, font size, width, token, offset, script class, and box index/count. All 228 records parsed and all corresponding box counts matched; no records were dropped. Source coordinates in CI are rounded to 0.1 logical pixels. This is a quantitative displacement dataset, not root-cause proof. PR #27 remains open, draft, and unmerged; production source remains unchanged.

## Source configuration correlation — pending factorial CI (2026-11-22)

Current-branch source inspection confirms two production measurement/render input differences:
- The app theme sets Arial; the question `Text` inherits that theme font, while `QuestionLayout.measureHeight()` creates a standalone TextPainter without an explicit font family.
- The question's actual available text width is 437 page units (475 element width − 10 outer horizontal padding − 28 question padding), while the measurement path passes 441 (475 − 34).

Run #705 tested equal render/painter widths within each case, so it did not isolate the actual 441-vs-437 production pairing. A diagnostic-only 2×2 factorial test was added at `test/engine_poc/question_layout_config_factorial_test.dart`, commit `440cb2509bad36adde441c317855e0be65cf51a0`, comparing omitted/Arial font family against 441/437 painter width while rendering at 437. It retains the matched RenderParagraph reconstruction as the positive control. No production source was modified.

**CI is pending:** no workflow run for this commit is visible. Do not infer the factorial outcome or make a production change until this test is executed and its output is reviewed. PR #27 remains open/draft/unmerged.


## CI #669 — T05-02/T05-03 TextPainter style matrix (2026-11-23)

- Verified Flutter CI run #669 (45013735020) on test-only fix commit 7883f274d21c0ab10cf00c4d19098ddaf66dddcb; job 137181458381 (verify) completed successfully: Analyze, Test, APK build and upload all green. This resolves the earlier diagnostic syntax failure; CI #666 itself did not run the matrix.
- T05-02 matched/live width metrics: 390, 381.25, 320.25, 407.75, 345, 345 across 6 lines. Manual baseline widths: 390, 375, 315, 405, 345, 345. Manual letterSpacing=0.3 screening moved lines 2–4 close to matched (382.5, 321.3, 408.3), while baseline vertical positions remained 1.68 px lower in selection geometry than matched.
- T05-03 matched/live widths: 392.75, 348.5, 406, 345.75, 166 across 5 lines. Manual baseline: 435, 405, 345, 405, 60 (wrap mismatch). Manual letterSpacing=0.3 screening: 393.3, 349.2, 406.2, 345.9, 166.2, with punctuation indices 55/56 relocated from manual baseline line 2 to line 3, matching live wrap location. This is strong screening evidence that letter spacing is influential for T05-03, not yet a causal verdict.
- Paragraph-style flattened-span screening exactly matches the matched/live line metrics and punctuation selection geometry in both fixtures. The effective RenderParagraph.text.style dump includes Arial 15, letterSpacing 0.3, height 1.4, and leadingDistribution even (while manual baseline used height 1.45 without letterSpacing); style-root parity is a candidate explanation. Height=1.4 alone changes vertical metrics but does not fix T05-03 line wrapping.
- Next: diagnostic-only controlled isolation, including repeated letterSpacing OFF/ON/OFF while holding height=1.4 and leadingDistribution even, then explicit original TextSpan tree vs flattened effective-style span and parent-child inheritance probes. Root cause remains unconfirmed. No production edits; PR #27 remains draft/open/unmerged.


## Verified CI #666 follow-up and controlled style results (2026-11-23)

- Run #666 (45013397099) failed at Analyze; Test and APK steps were skipped. Test-only syntax was corrected in 7883f274d21c0ab10cf00c4d19098ddaf66dddcb; CI #669 (45013735020, job 137181458381) is verified green through Analyze, Test, APK build, and artifact upload.
- #669 screening: T05-02 matched widths (6 lines) 390/381.25/320.25/407.75/345/345; manual baseline 390/375/315/405/345/345, with letterSpacing=0.3 moving lines 2–4 near matched widths. T05-03 matched 392.75/348.5/406/345.75/166 (5 lines); manual baseline 435/405/345/405/60, while letterSpacing screening 393.3/349.2/406.2/345.9/166.2 moved punctuation offsets 55/56 to the live line. Flattened effective-style span matched live/matched geometry. Screening is not root-cause proof.
- Verified CI #729 (45060919920, job 137326442359) passed 95 tests. The 16-mask factorial test on T05-02/T05-03 × 15/18 px found mask 10 (letterSpacing + leadingDistribution.even) with zero probe/horizontal/vertical/shape differences and zero maxDx/maxDy in all four combinations; single factors did not achieve full parity.
- Verified CI #747 (45071654352, job 137359720727) passed 107 tests. The inherited-style isolation and letterSpacing-confirmation tests executed; letterSpacing alone eliminated horizontal differences but left vertical differences (maxDy 1.688 px at 15 px and 2.025 px at 18 px).
- Current branch head 3c5b922c6624ec5413cafdfe05a4558a07e9b147 contains the newer A-B-A and original-span/flattened/inheritance probes in production_bidi_wrap_reproduction_test.dart. They were not present at the tested #747 commit 8fb06e81cd4ceca27e78a2516f6c0d3bce3d7070; this exact expansion remains unverified. The connector exposed no PR-triggered run or combined status for the current head, so no run is claimed.
- **Next:** verify CI for the exact current branch head and inspect A-B-A plus original-span/flattened/parent-inheritance outputs. Keep root cause unconfirmed; no production edits and PR #27 remains open/draft/unmerged.


## Handset comparison + CI checkpoint — 2026-11-23 (Run 45158549016)

**Scope:** record the user's latest handset comparison for the original text-measurement investigation. This is observational evidence; it does not close any investigation stage or establish a root cause.

### Handset evidence (user-confirmed)
- The same newly authored Arabic measurement-focused test text was entered in the question editor and inspected in the saved paper preview.
- The user explicitly confirmed that the selected font size is **18 in both** the editor and the paper preview.
- The text appears slightly smaller in the editor than in the paper preview, despite the same selected size. Treat this as a visual observation only; display scale, available width, and actual text metrics have not been measured, so no cause is assigned.
- In the supplied screenshots, the paragraphs and lines are visibly rendered; no obvious overlap or clipping is apparent. The line wrapping/layout differs between editor and preview, but the screenshots alone cannot determine whether this is expected from differing viewport geometry or a true TextPainter/RenderParagraph metric discrepancy.
- This handset pass did **not** visually reproduce an obvious failure. It does not falsify the earlier numeric measurement/render mismatch findings.

### CI evidence
- GitHub Actions run [45158549016](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45158549016) completed successfully on branch `phase-2/textpainter-parity-isolation`, tested commit `cd95f185fd65f1694c179c2fdb9e20e5d8e41e44`.
- Job `verify`: Analyze **success**, Test **success**, Build APK **success**. Upload APK was **skipped** (not failed).
- This confirms the workflow's analyze/test/build gates for that commit; it does not by itself confirm the diagnostic root cause or prove handset visual acceptance.

### Disposition and next action
- Keep the original TextPainter/RenderParagraph measurement investigation open; root cause remains **UNCONFIRMED**.
- Preserve the user's fixed comparison: font size 18 in both views. Do not interpret the slightly smaller editor appearance as a font-size-setting mismatch.
- Continue with numeric comparison of the actual measurement and render inputs/metrics (including effective TextStyle, width, line metrics and word-box geometry) in the existing diagnostic harness. No production change is authorized by this evidence.
- The separate newly observed BiDi punctuation behavior and the intermittent `A+B=C` visibility at font sizes 18 and 21 remain separate handset observations pending controlled reproduction; do not merge them into the original root-cause conclusion without evidence.


## Separate handset findings retained — BiDi and equation visibility (2026-11-23)

These are **two separate observed symptoms**, not established causes of the original eight-stage TextPainter/RenderParagraph measurement investigation:

1. **BiDi punctuation/order disturbance**
   - A period appears visually before the English and French words/labels where it is not expected.
   - Parentheses, brackets, quotation marks, and punctuation exhibit incorrect visual ordering in mixed RTL/LTR text.
   - Keep this as a distinct BiDi reproduction track; do not infer that the measurement mismatch caused it.

2. **Equation visibility at selected font sizes**
   - The Latin-only expression `A+B=C` is reported by the user to disappear at font sizes **18 and 21**.
   - It is reported to reappear at smaller and larger font sizes (including the tested ranges outside 18 and 21).
   - This is a handset observation from the current test text and must be reproduced under controlled conditions before assigning a mechanism or root cause.

### Investigation separation / next step
- Resume the original eight-stage measurement investigation from its last documented checkpoint, retaining the latest handset comparison (font size 18 confirmed in both editor and paper; editor appears slightly smaller; no obvious visual clipping/overlap in the submitted screenshots).
- Continue the existing numeric TextPainter/RenderParagraph comparison. Do not substitute visual inspection for line metrics or word-box measurements.
- Track BiDi ordering and equation visibility independently. Do not combine the three symptoms into one root cause without experimental evidence.
- No production changes are authorized by these observations.


## CI #666 completion and TextPainter style-matrix evidence — 2026-11-24

### Run status and repair
- CI #666, run `45013397099`, associated with `aa6dc39d5ca076f4198bf9b7d36550f5555f6`, completed **failure** at Analyze. The diagnostic-only Dart logging/interpolation syntax prevented Test and Build from running; no production failure was exercised.
- Test-only syntax repair: commit `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`. CI #669, run `45013735020`, job `137181458381`, completed **success**: Analyze, Test (42 passed), Build APK, and upload all succeeded.
- PR #27 remains **open/draft/unmerged**. No production files changed.

### CI #669 style matrix (width 437, Arial 15)
The live RenderParagraph and matched TextPainter line metrics were identical. The arrays below are `left/width` by line; baseline is the first line baseline with the per-line increment, and height is per line.

| Fixture / variant | Lines | left/width by line | Baseline / height |
|---|---:|---|---|
| T05-02 live / matched / paragraph-style plain span | 6 | 47/390; 55.75/381.25; 116.75/320.25; 29.25/407.75; 92/345; 92/345 | 14.88 + 22/line; h=22 |
| T05-02 manual baseline | 6 | 47/390; 62/375; 122/315; 32/405; 92/345; 92/345 | 16.56 + 22/line; h=22 |
| T05-02 letterSpacing 0.3 only | 6 | 47/390; 54.50/382.50; 115.70/321.30; 28.70/408.30; 92/345; 92/345 | 16.56 + 22/line; h=22 |
| T05-02 height 1.4 only | 6 | same as manual baseline | 15.75 + 21/line; h=21 |
| T05-02 letterSpacing 0.3 + height 1.4 | 6 | same as letterSpacing-only | 15.75 + 21/line; h=21 |
| T05-03 live / matched / paragraph-style plain span | 5 | 44.25/392.75; 88.50/348.50; 31/406; 91.25/345.75; 271/166 | 14.88 + 22/line; h=22 |
| T05-03 manual baseline | 5 | 2/435; 32/405; 92/345; 32/405; 377/60 | 16.56 + 22/line; h=22 |
| T05-03 letterSpacing 0.3 only | 5 | 43.70/393.30; 87.80/349.20; 30.80/406.20; 91.10/345.90; 270.80/166.20 | 16.56 + 22/line; h=22 |
| T05-03 height 1.4 only | 5 | same as manual baseline | 15.75 + 21/line; h=21 |
| T05-03 letterSpacing 0.3 + height 1.4 | 5 | same as letterSpacing-only | 15.75 + 21/line; h=21 |

### Representative punctuation selection boxes
Coordinates are `(left,top-right,bottom)`; the plain-span paragraph-style variant matched the live boxes exactly.

- T05-02 comma index 68: live `(345.50,47.63-360.75,62.63)`; manual `(347.00,49.31-362.00,64.31)`; letterSpacing-only `(345.20,49.31-360.50,64.31)`; height-only `(347.00,46.50-362.00,61.50)`; combined `(345.20,46.50-360.50,61.50)`.
- T05-03 period index 55 / quote index 56: live `(361.00,47.63-376.00,62.63)` / `(346.00,47.63-361.00,62.63)`; manual `(47.00,27.31-62.00,42.31)` / `(32.00,27.31-47.00,42.31)`; letterSpacing-only `(360.80,49.31-375.80,64.31)` / `(345.80,49.31-360.80,64.31)`; height-only `(47.00,25.50-62.00,40.50)` / `(32.00,25.50-47.00,40.50)`; combined `(360.80,46.50-375.80,61.50)` / `(345.80,46.50-360.80,61.50)`.

### Interpretation and later factorial evidence
- The #669 screening shows letterSpacing 0.3 corrects the major horizontal wrapping/position differences, especially T05-03, but does not by itself reproduce the live vertical placement. Height 1.4 alone changes vertical metrics but leaves the manual wrapping pattern. Combining the two still leaves a vertical offset. Applying the paragraph's effective style to a plain span reproduces the live/matched metrics and punctuation boxes exactly.
- CI #747, run `45071654352`, job `137359720727`, completed successfully with **107 tests passed**. Its 2^4 style-factorial screen (font sizes 15 and 18) recorded mask 10 (`letterSpacing + leadingDistribution.even`) with zero probe, horizontal, vertical, and shape differences for both T05 fixtures at both sizes. LetterSpacing-only removed horizontal differences but left vertical differences. Treat this as a controlled screening result, not a complete production-path causal proof.
- The same run logged the RenderParagraph source span as one root TextSpan (150 chars for T05-02, 114 for T05-03), `children=null`, with effective Arial 15, letterSpacing 0.3, alphabetic baseline, height 1.4, and even leading distribution. This is direct evidence about that diagnostic widget's span tree; it does not establish every production widget tree.
- The branch now contains explicit A-B-A letterSpacing probes and original-tree / flattened-span / parent-style-child-inheritance comparisons. These were not present in the #747 tested commit `8fb06e81cd4ceca27e78a2516f6c0d3bce3d7070`, so #747 is not evidence that those confirmatory assertions passed.
- Strengthened the test-only A-B-A control in commit `8ef414bb84c77da199b0cc534a0d219db56577c0`: it now copies the effective metric-affecting TextStyle properties and asserts ON matches the original paragraph signature while OFF differs, with OFF-A/OFF-B repeatability and flattened/inherited parity retained. At the last check, no CI run/status had yet appeared for this new commit; keep this verification pending.
- Root cause remains **UNCONFIRMED**. No production edits; no PR merge. Next step: verify CI for `8ef414bb84c77da199b0cc534a0d219db56577c0`, inspect A-B-A and span/inheritance logs, and correct only test diagnostics if needed.


### A-B-A confirmation CI repair checkpoint (2026-11-25)

- The first CI for strengthened A-B-A/span-inheritance probe, run `45368443099` on test-only commit `8ef414bb84c77da199b0cc534a0d219db56577c0`, failed at Analyze before tests: `TextStyle.package` is not a supported getter in this Flutter SDK. No production code was touched; Test and Build were skipped.
- Diagnostic-only correction: removed the unsupported `effective.package` copy from `test/engine_poc/production_bidi_wrap_reproduction_test.dart`; commit `6ad4407a717d1767dbd4d4d149eac8f213102516`. The commit diff confirms one deletion in that test file only.
- Follow-up CI run `45586838220`, job `139110480985`, is **in progress** on the corrected commit. A-B-A and original/flattened/inherited span assertions remain unverified until that job completes.
- CI #666 remains resolved (failure was diagnostic syntax only; #669 passed 42 tests and APK build). Screening and #747 evidence remain non-causal; root cause stays **UNCONFIRMED**. No production edits; PR #27 remains open/draft/unmerged.
- Next: inspect run `45586838220` logs. If Analyze fails, fix test-only diagnostics and rerun; if green, verify OFF-A/ON/OFF-B repeatability and span-tree/inheritance signatures for both fixtures, then record measured results.
