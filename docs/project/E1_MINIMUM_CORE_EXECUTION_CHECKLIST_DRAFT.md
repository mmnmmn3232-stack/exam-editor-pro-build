# E1 Minimum Core — Execution Checklist (Draft for Owner Review)

**Status:** DRAFT — NOT APPROVED FOR EXECUTION  
**Purpose:** Consolidate the approved Phase 2 workflow, minimum E1 requirements, current implementation evidence, and outstanding acceptance gaps before any further run or merge.  
**Repository of record:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Review branch:** `docs/e1-minimum-core-review`  
**Base:** `main` at `5a6e6bcc8ae3a7a160184f3dfcd039a2d8b24e2c`  
**Execution rule:** Do not dispatch CI, build, install, merge, cherry-pick, or modify production code from this checklist until the owner has reviewed and approved the execution scope.

---

## 1. Repository and source-of-truth rules

1. All project work, code changes, documentation, CI, and builds take place in this repository.
2. The former repository `Xhdkxnnd/exam-editor-pro` is read-only historical reference material only. Consult it only when a required document or fact cannot be found here.
3. The protected historical return point is BASELINE 01 / version 492, commit `f9262d223f78e7f15d7898201ce00cb87fce2b2b`. Do not alter or replace it.
4. The active development base is `main`; feature branches are inspected and reconciled before any merge. A branch is not merged merely because its CI passes.
5. Never report authored tests as executed tests, CI as handset acceptance, or APK creation as PDF/print acceptance.

## 2. Controlling documents found in this repository

| Document | Current location | Role |
|---|---|---|
| Requirements v1.2 | `REQUIREMENTS_SPEC_v1.2.md` on `main` | Approved product requirements |
| Phase 2 progress audit | `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` on `phase-2-engine-map` | Phase 2 scope and minimum E1 acceptance |
| Phase 2 schedule and gates | `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` on `phase-2-engine-map` | Binding sequence and phase boundaries |
| E1 research | `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md` on `phase-2-engine-map` | E1 architecture, contracts, PoC and test requirements |
| E1 minimum contract | `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md` on `feature/e1-minimum-core` | Exact scope of the initial E1 implementation |
| E1 handoff | `docs/project/E1_MINIMUM_CORE_HANDOFF.md` on `feature/e1-minimum-core` | Current branch evidence and owner-approved E1→E2 transition |
| Phase 2 closure review | `docs/architecture/PHASE-2_FINAL_CLOSURE_REVIEW.md` on `phase-2-engine-map` | Outstanding Phase 2 closure blockers |
| Project audit register | `docs/project/PROJECT_AUDIT_REGISTER.md` on `main` | Owner decisions, including the Issue #22 trigger |
| Phase 2.5 gate | `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md` on `main` | Mandatory post-Phase-2 gate |
| Phase 3 roadmap | `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` on `main` | Full E1–E7 implementation and later work |

**Documentation conflict to keep visible:** the current `README.md` on `main` still contains an older feature roadmap and wording that conflicts with the approved requirements v1.2 (including the instruction phrase and some template/branding defaults). For Phase 2/E1 decisions, use the approved requirements and the later owner-approved Phase 2 documents listed above; do not treat the README roadmap as the controlling execution plan. Record the README conflict for a separate documentation reconciliation rather than silently changing product requirements during E1.

The detailed Phase 2 documents are already present in this new repository on their named branches; there is no current need to consult the former repository to reconstruct the E1 plan.

## 3. Live Git and CI snapshot reviewed

### 3.1 E1 implementation branch

- Branch: `feature/e1-minimum-core`
- Head reviewed: `550d43485484daa4a952f9748dee4486a392b578`
- Comparison with `main`: **46 commits ahead / 9 behind; histories diverged**.
- This branch must not be merged wholesale. Review and isolate the exact approved E1 changes first.
- The branch includes E1 source, an E1 contract, an E1 handoff, and authored tests.

### 3.2 Latest CI for that exact E1 head

- Workflow: Flutter CI
- Run: [#11 / 45649497695](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45649497695)
- Head: `550d43485484daa4a952f9748dee4486a392b578`
- Result: **success** — dependency resolution, Analyze, Test, release APK build, and APK upload all completed successfully.
- Artifact: `professional-exam-editor-apk`, ID `15041130425`, size 33,714,434 bytes.
- SHA-256: `190d3e7eaf98a3ae4edd731f4e5add04195e00222678e3e7f1d1f2a8cfd7d64a`.
- Artifact expiry reported by GitHub: 2026-12-02.

This proves CI for this exact branch head only. It does not prove physical Android interaction, PDF fidelity, print fidelity, or owner acceptance.

## 4. Approved minimum E1 scope for Phase 2

E1 means **Page & Canvas Engine** (not Text Engine). Its Phase 2 delivery is a minimum usable foundation, not full production E1.

### 4.1 Canonical page coordinates and legacy safety

- Use the existing page-local coordinate values and schema-v1 model.
- Existing A4 dimensions remain 595 × 842 logical page units.
- Origin: top-left; +X right; +Y down.
- RTL changes text direction only; it never mirrors page geometry.
- Persist element x/y/width/height in page coordinates only.
- Never persist screen pixels, device density, zoom, pan, viewport translation, or gesture deltas as document geometry.
- Do not silently rescale, reinterpret, or migrate legacy coordinates.

### 4.2 Viewport and camera

- Stable zoom and pan.
- Zoom preserves the page point under the focal point unless an explicit finite-page bound is reached.
- Finite page bounds keep a usable part of the page reachable.
- Support the defined initial fit/center behavior and bounded scale (contract default 0.35–4.0).
- Camera state is transient and separate from canonical document data.
- Page↔viewport conversion and inverse hit-test conversion use one consistent transform.

### 4.3 Minimum interaction

- Tap an element to select it; tap empty page to clear selection.
- Hit testing uses canonical page coordinates and respects topmost z-order.
- Drag an unlocked element to move it.
- Resize the selected element using its bottom-right handle, preserving its top-left anchor.
- Keep move/resize inside page bounds; minimum initial element dimensions are 24 page units.
- Empty-page one-finger drag pans; two-finger gesture zooms and pans.
- If a second pointer joins an element drag/resize, discard the uncommitted preview before camera control takes over.
- Text-editing mode delegates pointer ownership to E2.
- Preview is transient; commit one final page-space rectangle through the host adapter at gesture completion. E1 does not write SQLite.

### 4.4 Host integration boundary

- Existing `ExamDocument`, `ExamPage`, and `ExamElement` remain canonical.
- The host supplies stable element IDs and page-space rectangles.
- E1 reports selection, transient transform preview, and one final transform commit.
- The host applies accepted mutations to its canonical model and persistence/command boundary.
- E2 must be able to place, display, select, and edit text using the same page↔viewport transform without E1 taking ownership of text semantics.

### 4.5 Explicitly not required for this minimum gate

The E1 contract leaves multi-selection, marquee/lasso, rotation, advanced snapping/alignment, full Undo/Redo policy, extensive performance profiling, and expanded accessibility as later E1 work unless a separate approved Phase 2 contract explicitly requires a subset. Do not expand the minimum scope without owner approval.

## 5. Current implementation and test inventory

### 5.1 Source files present on the E1 branch

- `lib/features/editor/canvas/page_coordinate_system.dart`
- `lib/features/editor/canvas/canvas_viewport_controller.dart`
- `lib/features/editor/canvas/page_canvas.dart`
- `lib/features/editor/exam_editor_page.dart` — host integration
- `lib/models/exam_document.dart` — canonical schema-v1 model

### 5.2 Authored test files present

- `test/page_coordinate_system_test.dart`
- `test/canvas_viewport_controller_test.dart`
- `test/page_canvas_test.dart`

The current test source covers coordinate conversion/round trips, rectangle mapping, invalid scale, focal zoom, pan, scale limits, selection, movement, resize anchoring, page bounds, text-editing delegation, and a two-pointer pinch scenario. These tests ran successfully as part of CI Run #11 for the exact head above.

### 5.3 Evidence still missing or requiring explicit confirmation

| Gate | Current evidence | Required before acceptance |
|---|---|---|
| Coordinate/viewport unit tests | Passed in CI #11 | Freeze exact test names/results against the accepted head |
| Canvas widget tests | Passed in CI #11 | Confirm cancellation, locked elements, overlapping z-order, empty-page deselection, and interrupted gestures have adequate tests |
| Analyzer and release APK | Passed in CI #11 | Retain exact run and artifact identifiers |
| Physical Android gestures | No handset evidence recorded in the handoff | Test pinch focal stability, one-finger pan, move, resize, pointer interruption/cancel, and page bounds on a real device; record model/OS |
| Canonical data preservation | Unit tests show camera-only transforms do not alter supplied geometry | Verify real host document values remain unchanged during zoom/pan and change only after accepted move/resize |
| Save/reopen | Host callback is wired to the editor's element-update path; no E1-specific end-to-end save/reopen evidence is recorded | Move/resize, save, close, reopen, and compare exact IDs/coordinates/dimensions |
| PDF regression | Handoff explicitly requires a regression check; no visual acceptance evidence is recorded | Compare page geometry, content placement, pagination and exported PDF before/after E1; zoom/pan must not affect output |
| E2 integration interface | API surface and text-editing delegation exist in source | Review and explicitly approve the interface and prove a text element can be inserted, selected, edited and saved through it |
| Phase 2 closure | Phase 2 closure review says NOT CLOSED | Keep Phase 2 OPEN until every Phase 2 gate is evidenced or explicitly dispositioned |

### 5.4 Targeted code-review checks before another run

These are review targets, not confirmed defects:

1. Verify that pointer cancellation discards a move/resize preview and cannot accidentally invoke the commit callback. The current pointer-cancel listener shares pointer cleanup behavior with pointer-up; cancellation semantics need a dedicated test.
2. Verify that a second pointer arriving during move/resize restores the original geometry and never commits the preview.
3. Verify hit-test precedence for overlapping elements and resize handles.
4. Verify locked elements cannot be moved/resized and still behave consistently with selection/pan policy.
5. Verify camera clamping and focal-point behavior at the edges of the permitted scale/page bounds.
6. Verify the host's save path and reopen path preserve exact page-local geometry without changing schema-v1 interpretation.

## 6. Scope contamination to isolate before any merge

The E1 branch diff against `main` includes files beyond the E1 canvas layer, including changes to:

- `lib/models/exam_document.dart`
- `lib/widgets/exam_grade_grid.dart`
- `lib/features/editor/exam_management_pages.dart`
- `lib/widgets/exam_paper_template.dart`
- related tests and editor-host integration.

The model and grade-grid changes appear to include the Issue #22 / question-grade package. The main audit register states that the grading and multi-page total package has an owner-notification trigger and must not be automatically scheduled. Therefore:

- Do not merge or carry the grading package as part of E1.
- Do not modify the approved exam template or score-grid geometry.
- Inspect the E1 branch diff file-by-file and hunk-by-hunk.
- Keep only changes necessary for the approved E1 minimum and its host integration.
- If an E1 dependency genuinely requires a related model change, document the dependency and obtain owner approval before changing scope.

## 7. Proposed execution sequence — not yet authorized

The following order is proposed for review. No step below is marked complete merely because it appears in this checklist.

1. **Scope isolation:** inspect the full E1 branch diff against `main`; separate E1 changes from unrelated grading/template changes.
2. **Static code review:** resolve the targeted cancellation, gesture ownership, hit-test, bounds, and host-persistence questions in Section 5.4.
3. **Owner review:** approve the exact files/hunks and acceptance cases to be tested.
4. **CI verification:** only after approval, run Flutter CI on the agreed E1 candidate head; if it fails, inspect logs, fix only within approved scope, and rerun.
5. **Freeze automated evidence:** record exact commit, run ID, test results, APK artifact ID and digest.
6. **PDF regression:** compare preview/export geometry and pagination; record evidence independently from CI.
7. **Physical Android verification:** execute the required gestures and persistence checks on the owner's handset; record device, Android version, steps, and observed results.
8. **E1→E2 interface approval:** freeze the host/document adapter and coordinate contract only after automated, PDF and handset evidence is reviewed.
9. **Owner acceptance:** explicitly accept the minimum E1 gate before beginning E2 integration.
10. **E1 extended backlog:** retain advanced E1 capabilities as follow-up work; do not misreport the minimum gate as full E1 completion.

## 8. Phase and release boundaries

- Phase 2 remains OPEN until all applicable Phase 2 closure gates pass with evidence and the owner accepts the closure record.
- Minimum E1 acceptance is one mandatory Phase 2 gate; it does not close Phase 2 by itself.
- E2–E7 remain within their approved Phase 2 research/contracts/PoC boundaries; full production implementations belong to Phase 3.
- Phase 2.5 must not start before formal Phase 2 closure.
- Phase 3 must not start before formal Phase 2 and Phase 2.5 closure and the signed Monetization-Ready Architecture checkpoint.
- The minimum Remote Release & Update Gate is a separate Phase 2 prerequisite before the first public APK; it is not replaced by E1 acceptance.
- The free public pilot remains full-access and free after its release gates; no subscription/activation-code gate or automatic expiry is introduced by this E1 work.

## 9. Owner review checklist

- [ ] This file accurately reflects the intended Phase 2/E1 scope.
- [ ] The branch/file/hunk isolation plan is approved.
- [ ] The targeted code-review checks are accepted.
- [ ] The automated test and CI scope is approved.
- [ ] PDF regression cases are approved.
- [ ] Physical Android checks are approved.
- [ ] The E1→E2 integration interface approval criteria are accepted.
- [ ] No Issue #22 grading work or protected template redesign is included without the separate owner trigger/approval.
- [ ] Explicit permission is given before any CI/build/device execution.

**Current disposition:** documentation draft only. No production source, template, dependency, branch merge, workflow dispatch, build, APK install, or Phase 2 closure has been performed by this checklist.
