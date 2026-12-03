# Round 51 — Semantic review of feature-bearing branch deltas

**Date:** 2026-12-03  
**Repositories:** `Xhdkxnnd/exam-editor-pro`; `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map` in the build repository  
**Status:** PARTIAL AUDIT COMPLETE — cumulative inventory remains OPEN

## 1. Scope

Continue the owner-directed feature/decision inventory by semantically reviewing branch-only source and documentation deltas after the Round 48 structural branch census and Round 50 source-omission reconciliation. This round does not switch to the separate Source of Truth → Document Core investigation.

The six paired branch families reviewed in both repositories are:
- `phase-2/native-flutter-test-starter`
- `phase-2/native-flutter-test-starter-verify`
- `phase-2/production-bidi-wrap-reproduction`
- `phase-2/shared-text-test-corpus`
- `phase-2/text-engine-v1.2`
- `phase-2/textpainter-parity-isolation`

## 2. Cross-repository branch comparison

All six branch families are diverged from `phase-2-engine-map` in both repositories and share merge base `584393bc48ee25e2b31fd08186d62026211382ad`. The comparison counts are branch-history counts, not counts of unique features; common changes repeated across paired branches must not be counted more than once.

| Branch family | Build repo ahead / behind | Legacy repo ahead / behind |
|---|---:|---:|
| native-flutter-test-starter | 45 / 1277 | 45 / 224 |
| native-flutter-test-starter-verify | 50 / 1277 | 50 / 224 |
| production-bidi-wrap-reproduction | 96 / 1277 | 96 / 224 |
| shared-text-test-corpus | 48 / 1277 | 48 / 224 |
| text-engine-v1.2 | 40 / 1277 | 40 / 224 |
| textpainter-parity-isolation | 286 / 1277 | 294 / 224 |

The build working branch head used by the comparison is `a35cbe4e700c30c093ba516dc75d1857b9f5e206`, the documentation-only Round 50 inventory append. The prior Round 50 code/source baseline remains unchanged. The large behind counts show that these are historical branch lines, not branches based on the current working head.

## 3. Native Flutter starter: semantic source review

The `native-flutter-test-starter-verify` source snapshot was inspected in both repositories. The following relevant source blobs match across the two repositories:

- `question_side_panels.dart`: `77450ea81c93444b9c84937da786915731133b29`
- `exam_grade_grid.dart`: `7c3388e98e53736178a022bcf413477ec4cdcf9c`
- `exam_editor_page.dart`: `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5`
- `exam_paper_template.dart`: `bf0263ae8fa30319a7ba853260e62b277494361a`
- `exam_management_pages.dart`: `caf366347279c8e797b28056e986d4d0cee3db42`
- `question_side_panels_test.dart`: `73d799642a3cdfccc665b0af4fe0642fe24a9189`
- `exam_grade_grid_test.dart`: `68da0983c16a84dbe6767afcf87bb26fac32653c`

### 3.1 Side panels and question management

- The branch contains a separate page-level vector painter for two rounded side capsules per logical question group. It uses the existing `sideLabelRight` / `sideLabelLeft` string fields, derives grouping from `questionGroupId` or element ID, and sizes the capsules from question height and rotated-label minimum height.
- `ExamEditorPage` imports the painter, aggregates logical questions through it, and connects question editing and the question-management screen. The template uses the side-panel layer separately from the stationery background.
- The management screen provides add, edit and delete actions. The inspected `ExamQuestionsPage` has no reorder callback or reorder control; do not describe this branch as implementing manual question reordering.
- In `_edit()`, the fallback `!inserted` creation branch does not copy `result.sideLabelLeft`. The ordinary add path generally creates/inserts a group before editing, so this source omission alone does not prove the reported ordinary-add loss. This matches the qualified historical finding: the fallback branch is incomplete; normal-path failure remains unproven.

### 3.2 Grade-grid behavior

- `ExamGradeGridLayout` defines 27 fixed cell rectangles in a 9-column × 3-row layout in 595 × 842 logical coordinates, with right-to-left cell order.
- Its page labels use fixed seven-question increments: 1–7, 8–14 and 15–21. This arithmetic is not a general variable-page-flow identity map.
- The inspected layout class returns cell geometry and static heading labels. The template paints non-empty labels into cells; this code path does not itself implement editable integer mark inputs, per-question grade-value binding, or a calculated total inside the grid.
- Question-side `sideLabelLeft` remains a separate string field. It must not be conflated with a typed canonical grade record.
- The two associated test files are authored source evidence. The grid tests cover label order and cell geometry; they do not prove grade-entry persistence, total calculation, variable page-flow mapping, handset appearance, PDF visual parity or physical print acceptance.

This evidence supplements existing records for protected template geometry, side panels, grade identity and the fixed-page-ordinal mismatch. It does not create a new approved feature or replace the later owner-approved dynamic page-flow requirements.

## 4. Text-engine and TextPainter branch families

### 4.1 Text Engine contract and shared corpus

- `REQUIREMENTS_SPEC_v1.2.md` exists in the branch and labels itself a final approved 1.2 specification. Its presence and self-declared status are source evidence only; this branch-local file is not, by itself, a new owner approval or authority to supersede the controlling requirements baseline.
- `PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` explicitly identifies itself as an engineering proposal, not approved for production implementation. It separates text semantics/layout from page placement, question identity, persistence and PDF assembly; proposes a source-preserving text-block model; and leaves several policies open, including kashida behavior and exact serialized representation.
- `PHASE-2_SHARED_TEXT_TEST_CORPUS.md` is a test-design document and explicitly says it has not been executed. It is not a pass report or a renderer selection.
- No text renderer/library is selected by these documents.

### 4.2 Bidi reproduction and parity investigation

- The production bidi fixtures T05-02/T05-03 cover mixed Arabic/English wrapping, punctuation, brackets, quotes and decimal/version text. The tests capture render geometry and compare it with manually configured TextPainter measurements.
- The TextPainter investigation records a source-level width discrepancy of 441 versus 437 page units and style differences in the measurement path. A `letterSpacing=0.25` candidate reduced horizontal differences in the recorded fixture set but did not remove all vertical differences.
- The investigation explicitly retains **ROOT CAUSE UNCONFIRMED**. Stage 1 is recorded closed; stages 2–5 are partial/in progress; stages 6–7 remain open; stage 8 has not started. No production source change or merge is authorized by the investigation.
- Authored diagnostic tests, diagnostic output, and a green CI run on a historical exact commit are separate evidence categories. They do not establish handset, PDF, print or universal BiDi acceptance.

## 5. Inventory reconciliation

No new feature or owner-approved decision was created in this round. Existing canonical items remain the controlling records:

- `INV-OLD-096`: native Flutter text baseline and open persisted text/PDF shaping contract.
- `INV-OLD-111` and `INV-OLD-112`: fixture-scoped BiDi defect and source-verified measurement/render discrepancies without a proven complete root cause.
- `INV-OLD-113`: separation of authored tests, exact-commit CI, handset, PDF and physical-print evidence.
- `INV-OLD-129`, `INV-OLD-133`, `INV-OLD-146`: measured template, side panels and protected score-grid requirements.
- `INV-NEW-126`: current-main fixed-seven grade-grid indexing mismatch against variable page flow.
- `INV-OLD-134`: requirement-status governance; branch-local status labels do not replace owner approval.

The branch-only implementation is not the current `phase-2-engine-map` implementation and is not merged acceptance. Legacy Run #532 remains the exact-head CI evidence already recorded under `SRC-OLD-044`; it does not establish physical-device or PDF/print acceptance. No exact-head Build-repository CI success is claimed for this branch snapshot.

## 6. New source pins

The source pins below identify the Build-repository branch snapshot. The same seven implementation/test blobs listed in §3 were also fetched from the legacy repository; the side-panel and grid source blobs already match legacy records `SRC-OLD-094` and `SRC-OLD-092`. The remaining five Legacy file/test pins are listed in §6.1 and in the cumulative register.

| Source ID | Repository / ref | File / evidence | Blob SHA | Evidence status |
|---|---|---|---|---|
| SRC-NEW-182 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/question_side_panels.dart` | `77450ea81c93444b9c84937da786915731133b29` | Branch-only vector side-panel painter and logical-question grouping |
| SRC-NEW-183 | Build / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_grade_grid.dart` | `7c3388e98e53736178a022bcf413477ec4cdcf9c` | Branch-only fixed 9×3 cell geometry and static label mapping |
| SRC-NEW-184 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_editor_page.dart` | `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5` | Branch-only editor integration; source gap in fallback side-label copy |
| SRC-NEW-185 | Build / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_paper_template.dart` | `bf0263ae8fa30319a7ba853260e62b277494361a` | Branch-only template projection of static score-grid labels and page content |
| SRC-NEW-186 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_management_pages.dart` | `caf366347279c8e797b28056e986d4d0cee3db42` | Add/edit/delete question management; no manual reorder action in inspected page |
| SRC-NEW-187 | Build / phase-2/native-flutter-test-starter-verify | `test/question_side_panels_test.dart` | `73d799642a3cdfccc665b0af4fe0642fe24a9189` | Authored panel geometry/label tests; no execution claim |
| SRC-NEW-188 | Build / phase-2/native-flutter-test-starter-verify | `test/exam_grade_grid_test.dart` | `68da0983c16a84dbe6767afcf87bb26fac32653c` | Authored label/cell-geometry tests; no grade persistence or dynamic-flow acceptance |
| SRC-NEW-189 | Build / phase-2/native-flutter-test-starter-verify | `test/engine_poc/native_text_engine_corpus_test.dart` | `a1a302495087877140dc175b69895c45131e6cc0` | Authored native text corpus tests; branch-only evidence |
| SRC-NEW-190 | Build / phase-2/native-flutter-test-starter-verify | `REQUIREMENTS_SPEC_v1.2.md` | `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e` | Branch-local document claiming final 1.2 approval; not treated as a new approval in this inventory |
| SRC-NEW-191 | Build / phase-2/native-flutter-test-starter-verify | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `0ffc55262fb43fa261e05bc59bfc35ee68e5a852` | Proposal only; no production contract approval or renderer selection |
| SRC-NEW-192 | Build / phase-2/native-flutter-test-starter-verify | `docs/architecture/PHASE-2_SHARED_TEXT_TEST_CORPUS.md` | `76bdd3f0be0b151e1deb235aae28d0121afc830a` | Test design only; explicitly not executed |
| SRC-NEW-193 | Build / phase-2/textpainter-parity-isolation | `docs/ROOT_CAUSE_INVESTIGATION.md` | `dc0cbc968e9f157812b7ba97746f916d4fee69d6` | Diagnostic investigation; root cause remains unconfirmed |
| SRC-NEW-194 | Build / phase-2/textpainter-parity-isolation | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `4fcf989242eda4345875d6d45157de897e6a49d6` | Authored diagnostic fixture tests; no universal/production acceptance claim |

### 6.1 Legacy repository source pins


### Legacy repository source pins — Round 51

| Source ID | Repository / ref | File | Blob SHA | Evidence status |
|---|---|---|---|---|
| SRC-OLD-097 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_editor_page.dart` | `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5` | Same source blob as Build branch; branch-only editor integration |
| SRC-OLD-098 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_paper_template.dart` | `bf0263ae8fa30319a7ba853260e62b277494361a` | Same source blob as Build branch; branch-only template projection |
| SRC-OLD-099 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_management_pages.dart` | `caf366347279c8e797b28056e986d4d0cee3db42` | Same source blob as Build branch; add/edit/delete question screen |
| SRC-OLD-100 | Legacy / phase-2/native-flutter-test-starter-verify | `test/question_side_panels_test.dart` | `73d799642a3cdfccc665b0af4fe0642fe24a9189` | Same authored test blob as Build branch; not an acceptance claim |
| SRC-OLD-101 | Legacy / phase-2/native-flutter-test-starter-verify | `test/exam_grade_grid_test.dart` | `68da0983c16a84dbe6767afcf87bb26fac32653c` | Same authored test blob as Build branch; label/cell geometry only |

## 7. Boundaries and next action

- No application code, test, workflow, schema, API, database, dependency or asset was changed.
- No test command or manual CI dispatch was run.
- No branch was merged; no L1/L2/L3 allocation or project phase transition was made.
- The inventory remains OPEN. This round closes only the native-starter and selected text-investigation source-review tranche.
- Next: Round 52 — deduplicate and semantically review the remaining branch-specific deltas in the production BiDi reproduction, shared text corpus and Text Engine v1.2 branches, including their exact source/commit and CI evidence. Continue the two-repository feature/decision inventory; do not change scope to Document Core authority investigation.
