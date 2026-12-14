# Project Handoff & Audit Register — Exam Editor Pro

**Snapshot date:** 2026-11-24  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Default branch:** `main`  
**Document status:** Living handoff and audit register  
**Update policy:** Update this document after every assistant response that advances or changes project work. Commit the updated document to GitHub `main`, verify the resulting file, and report only the upload status in chat unless the user asks to see its contents.

---

## 1. Operating rules

1. This document is the continuity record for future conversations. Read it before continuing project work.
2. Keep the approved template and its geometry protected. No design, dimension, coordinate, artwork, color, typography, or placement changes without the user's explicit approval.
3. Do not remove or regress existing application functionality. Legacy feature-parity work belongs to Phase 3 and must not be mixed into Phase 2.
4. Do not modify source code, template assets, branch refs, pull requests, or issues without explicit user authorization for that specific change.
5. This register is a documentation artifact. Updating it must not be represented as approval to merge branches, close issues, implement features, or alter the application.
6. Distinguish source inspection, authored tests, executed CI tests, APK build evidence, handset testing, PDF inspection, and physical print testing. Never infer one from another.
7. The user's confirmation that the installed BASELINE 01 APK has been tested and that the template coordinate/placement problem is resolved is accepted as practical user-device evidence. Do not reopen that work merely because an old GitHub issue or measurement note remains open.
8. When a fact is uncertain or a connector result is incomplete, record it as unverified rather than guessing.

## 2. Approved project decisions

Source of requirements: `REQUIREMENTS_SPEC_v1.2.md` on `main`.

- Approved requirements document: version 1.2.
- School name: **مدرسة الحذل للتعليم الأساسي**.
- Official instruction phrase: **«أجب مستعينًا بالله على جميع الأسئلة الآتية:»** (use «على», not «عن»).
- Question marks/grades: whole integers only; decimal fractions are not allowed.
- Preserve the official reference template. No changes to its geometry or visual design without explicit approval.
- Preserve legacy application functionality.
- A successful build does not by itself establish acceptance completion.
- Score grid: 9 columns × 3 rows = 27 cells. Row 1 has fixed headings/ordinals; row 2 contains the «درجة السؤال» heading and seven intended independent grade inputs plus the total; row 3 contains «الدرجة المستحقة» and remains blank for handwriting. No student grade-management system is in scope.

## 3. Repository and baseline state

- Repository: `Xhdkxnnd/exam-editor-pro`.
- `main` head at the initial requirements snapshot: `d5e0a17d1067152cf966fedea27fadad61fa646f`.
- Repository-inventory comparison snapshot: `6a8120a04f243e2c0058fd4be2f00b481693534b`; all commits after BASELINE 01 through this snapshot are documentation-only.
- BASELINE 01 code commit: `f9262d223f78e7f15d7898201ce00cb87fce2b2b`.
- Requirements-document commit: `d5e0a17d1067152cf966fedea27fadad61fa646f`.
- Requirements file SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Branch `reference/baseline-2026-11-20` points to the BASELINE 01 commit; comparison with `main` shows it is behind by the one documentation commit and has no code delta.
- The user's handset has BASELINE 01 installed and the user has tested it. The user confirms the template coordinate/placement issue was resolved in practice.
- No application code, template asset, or baseline commit was changed as part of this audit. The current document upload is a documentation-only change.

## 4. Phase boundaries

### Phase 1 — Requirements
Closed. Requirements 1.2 are approved. Do not reopen approved decisions without an explicit change request.

### Phase 2 — Seven engines, shared systems, and ten review steps
This is the current project phase. In addition to the seven-engine/shared-system scope, the minimum Remote Release & Update Gate is now an early shared-system workstream and a hard prerequisite for the first public APK. This is a bounded release-control capability, not the full License Center or administration dashboard. The authoritative research and review materials were found on branch `phase-2-engine-map`, not on `main`.

The seven engines are:
1. E1 — Page & Canvas Engine.
2. E2 — Text Engine.
3. E3 — Mathematics & Matrix Engine.
4. E4 — Geometry Engine.
5. E5 — Chemistry Engine.
6. E6 — Assets Engine.
7. E7 — Exam & Question Engine.

PDF & Print is a critical shared output/integration system, not an eighth engine. Document Core/schema, command/history, persistence, asset storage, fonts, export/print, and test infrastructure are shared systems. Page & Canvas and Geometry have distinct responsibilities and must not be collapsed into one engine.

The original ten-step review sequence recorded in `PHASE-2_ROADMAP_PROGRESS_AUDIT.md` / `PHASE-2_FINAL_CLOSURE_REVIEW.md` is:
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

**Recorded status in the branch's closure review (dated 2026-11-19):** steps 1–9 are complete as review activities; step 10 is in progress; Phase 2 is explicitly **NOT CLOSED**. This does not mean the seven production engines are implemented or complete. Phase 3 must not start until Phase 2 is explicitly closed.

The branch's closure review also records:
- P1 page frame: top-left origin, +X right, +Y down, independent of RTL and viewport.
- P2: PDF points for a future explicitly versioned schema; schema v1 is frozen and legacy values must remain unchanged.
- P3: non-destructive legacy-preservation invariant.
- P4 mathematical angle frame open.
- P5 arc serialization deferred.
- P6 numeric precision/rounding open.
- P7 persisted text direction/metrics and preview/PDF parity open.
- P8 PDF page mapping blocked for final approval because the current export is raster capture on fixed A4 rather than an independent canonical vector/text renderer.

These are architecture findings/decisions in the research branch; they are not proof that adapters, schema v2, migration, or acceptance tests have been implemented on `main`.

### Phase 3 — Functional completion, legacy parity, teacher acceptance, and commercialization
Not started. Branch `rebuild/feature-parity-audit` relates to later feature-parity work. During the free pilot, Phase 3 includes building the complete mobile-first Arabic RTL administration dashboard and License Center, integrating release management into that dashboard, completing legacy parity and teacher-workflow acceptance, and passing the commercial-readiness gate. Do not begin Phase 3 implementation before the required Phase 2 and Phase 2.5 gates are formally closed; the free pilot itself begins only after the Phase 2 release-control and public-release gates pass.

## 5. Branch inventory and relationship to main (historical snapshot; see audit register Section 16.2 for the closed inventory)

At the audit snapshot, 25 branches were returned by GitHub branch search (the next page was empty). Key branches and comparison results against `main`:

| Branch | Ahead | Behind | Interpretation |
|---|---:|---:|---|
| `main` | 0 | 0 | Current default branch |
| `reference/baseline-2026-11-20` | 0 | 1 | BASELINE 01 code reference, one documentation commit behind |
| `experiment/english-layout-and-purple-rules` | 85 | 4 | Large diverged experiment; not a main replacement |
| `experiment/bilingual-exam-layout` | 23 | 4 | Bilingual behavior work |
| `feat/automatic-question-numbering-and-side-dividers` | 12 | 4 | Numbering and divider work |
| `fix/preserve-side-panels-per-question` | 3 | 4 | Side-panel preservation fix |
| `fix/dynamic-side-panels-audit` | 15 | 4 | Dynamic side-panel audit |
| `feature/v2-background-on-44305341359` | 28 | 56 | Older template-background branch |
| `work/header-reference-alignment` | 6 | 50 | Older header-alignment branch |
| `feature/exact-official-exam-template` | 12 | 56 | Older template branch |
| `feature/vector-pdf-export` | 22 | 133 | Older, diverged PDF-export branch |
| `phase-2-engine-map` | 167 | 26 | Separate research/engineering branch; merge base `584393bc48ee25e2b31fd08186d62026211382ad` |
| `rebuild/feature-parity-audit` | 14 | 57 | Phase 3 feature-parity work; defer |

Do not merge branches based on ahead/behind counts alone. Their merge bases differ, and some PRs contain earlier fixes or unrelated inherited history. Inspect exact head/base SHAs and file patches before any future merge recommendation.

## 6. Pull request inventory (historical snapshot; see audit register Section 16.3 for the corrected 20-PR inventory)

Individual PR metadata was fetched for the historical set of 19 PRs returned in this audit.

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

Counts in this fetched set: **11 open, 7 closed/merged, 1 closed/unmerged**.

Important clarifications:
- PR #21 is merged. Its merge commit is exactly BASELINE 01 `f9262d223f78e7f15d7898201ce00cb87fce2b2b`; it does not represent a later code delta beyond the baseline commit.
- PR #19 and #20 are open and unmerged according to the detailed PR payloads. A compact search response previously showed confusing non-null merge SHA fields; those fields were not authoritative. The detailed fetch confirmed `merged=false` and no merge commit.
- PR #19 includes the earlier side-panel preservation fix associated with PR #18. This is a potential overlap, not a reason to merge either automatically.
- PR #20 is bilingual direction/language work and remains separate from the baseline.
- PR #10 is closed without merge; its head branch was `feature/rebuild-template-text-layer`, with base `fix/xml-dependency-resolution`.
- PR #11 is merged. PR #9 remains open, despite the dependency-fix history and dependencies described by older PRs.
- No PR was merged, closed, retargeted, or otherwise modified during this audit.

Recheck PR states before relying on these counts in a later session; GitHub state is live and may change.

## 7. Issues and application feature status

### Issue #3 — template layout/coordinates
Still administratively open in GitHub. The issue body describes the historical coordinate/text placement problems. The user has since confirmed that the reference build installed on their handset has the positions corrected and has been practically tested. Treat the technical fix as user-confirmed complete for the baseline. Do not reopen the geometry work merely because Issue #3 remains open. An administrative closure/comment may be proposed later, but do not change the issue without permission.

### Issue #22 — question grade inputs
Still open and explicitly planned for a later build. Do not claim it is implemented.
The code on `main` includes `lib/widgets/exam_grade_grid.dart` and `test/exam_grade_grid_test.dart`. These establish fixed cell rectangles, label positions/ordinal continuation, and geometry/label tests. They do **not** establish independent editable grade fields, integer-only validation, automatic sum, Arabic singular/plural wording, or persistence/reload of seven values. Preserve the row 3 blank cells and the approved grid geometry. This is not student grade management.

### README
`README.md` on `main` is stale relative to approved requirements 1.2. It still contains the old instruction phrase using «عن» and outdated school/template identity text. This is a documentation inconsistency only; no template change is authorized by it. Do not edit README without explicit permission.

### Measurement map
`docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` exists on `main` and records the A4 coordinate measurements and score-grid geometry. It still lists some historical visual checks as remaining. The user's later handset confirmation takes precedence for the practical coordinate fix; retain the stale-note discrepancy as a documentation reconciliation item, not a reason to redo the fix.

### Font inventory
`FONT-INVENTORY.md` records an initial inventory of 12 font files and the Noto Kufi Arabic registration. This is an inventory, not a full licensing/redistribution clearance.

## 8. Current verified code facts on main

Files directly inspected:
- `lib/data/exam_database.dart`
- `lib/features/editor/exam_editor_page.dart`
- `lib/models/exam_document.dart`
- `lib/widgets/exam_paper_template.dart`
- `lib/widgets/exam_grade_grid.dart`
- `test/exam_grade_grid_test.dart`

Observed:
- SQLite database schema version 2, with exam metadata and JSON document payload.
- `ExamDocument` schema version defaults to 1; it carries grade metadata and exam language.
- Question elements support group/segment metadata.
- The editor saves and restores document JSON and can import PDF content.
- The current visual PDF export captures a rendered page as PNG and places it on a fixed A4 PDF page, with a separate editable project JSON attachment. This is not an independent vector/text PDF renderer.
- The grade grid source and tests concern layout/labels, not the deferred mark-input workflow.

These are source-inspection findings. They do not imply runtime test execution during this audit.

## 9. CI and device evidence

The Phase 2 closure review on `phase-2-engine-map` records:
- Flutter CI run `44600789278` succeeded for commit `91af349445c7f8912650d41ceaba52b4d400ad8d`, including dependency resolution, analyze, tests, release APK build, and artifact upload.
- The closure review separately states that install/launch smoke testing on a physical Android handset was not evidenced there.
- The user has independently confirmed that BASELINE 01 is installed and tested on their handset, and that template placement is resolved in that baseline.

Do not conflate the Phase 2 branch's successful CI artifact with the installed BASELINE 01 APK. Ask the user to test on-device only when a specific new build or behavior genuinely requires it; do not ask them to repeat already completed baseline verification.

## 10. Detailed audit register\n\nThe detailed source/branch/PR/issue/evidence matrix is maintained separately in `docs/project/PROJECT_AUDIT_REGISTER.md`. That file is the detailed audit source of truth; this handoff document records continuity, operating rules, phase boundaries, and the current resume point. Keep both synchronized after substantive project responses.\n\n## 11. Open work — ordered next actions

1. **Repository inventory is closed.** The authoritative read-only snapshot is documented in `docs/project/PROJECT_AUDIT_REGISTER.md`, Section 16. Do not repeat branch/PR/issue discovery unless GitHub state changes.
2. **Next stage: Phase 2 only.** Resume the seven-engine and shared-system scope using the research and contract records on `phase-2-engine-map`; distinguish research/test source from code on `main`.
3. Treat BASELINE 01 (`f9262d223f78e7f15d7898201ce00cb87fce2b2`) as the installed, user-tested code baseline. Preserve the approved template and existing behavior.
4. Continue Phase 2 acceptance work from the first genuinely open engineering gate. Phase 2 is NOT CLOSED; the inventory closure is not an engineering or release approval.
5. Keep Issue #22 deferred to a later build. Do not merge historical branches or close PRs/issues/delete branches as inventory cleanup.
6. Keep `rebuild/feature-parity-audit` isolated as Phase 3. Do not start Phase 3 before an explicit Phase 2 closure decision.
7. After each substantive project response, update both documents on `main` and fetch them back to verify the upload.

## 12. Work performed in this audit snapshot

- GitHub connector access was confirmed.
- Read-only repository, branch, PR, issue, document, source, and test inspections were performed.
- 25 branches were listed; the branch endpoint returned the complete set.
- All 20 PRs were inventoried; the two non-PR issues (#3 and #22) were fetched and classified.
- Key branch comparisons against `main` were performed.
- The seven-engine map and original ten-step review ledger were recovered from `phase-2-engine-map`.
- The main-branch README, measurement map, font inventory, grade-grid source and grade-grid test were inspected.
- No application code, template asset, baseline ref, branch, PR, or issue was modified.
- The detailed audit register was created at `docs/project/PROJECT_AUDIT_REGISTER.md` on `main` as a separate document.

---

## 13. Continuation protocol

At the start of a new conversation:
1. Read this document from `main` and read Section 16 of `docs/project/PROJECT_AUDIT_REGISTER.md`.
2. Confirm the current `main` head and refresh only live facts that materially changed since the closed inventory snapshot.
3. Do not repeat the completed inventory or ask the user to repeat recorded project history.
4. Resume with Phase 2 only, preserving BASELINE 01 and the approved template. Do not treat the research branch as merged code.
5. Keep Phase 3 deferred until Phase 2 receives an explicit reviewed closure decision.
6. Do not merge/close PRs, close issues, or delete branches without explicit authorization for that specific action.
7. After each substantive project response, update both documents on `main`, fetch both back, and report the exact verification result. If upload verification fails, say so clearly.



## Update — Phase 2 started after inventory closure (2026-11-20)

- Repository inventory is closed; do not repeat it. The detailed closure is in `PROJECT_AUDIT_REGISTER.md`, Section 16.
- Phase 2 is now the active stage. The first active research gate is Text Engine alignment with approved requirements v1.2, especially paragraph direction/runs, mixed bidi behavior, Arabic kashida (REQ-TEXT-006), and preview/PDF shaping.
- The Phase 2 research branch `phase-2-engine-map` is at `2274520dba722aac8cc1ffbe85043ceb5bfa94b6`, 171 ahead / 35 behind main at `b2baf67ab157bdbd2460853117520b5163ec07a5`. It is a diverged research branch; do not merge wholesale.
- The branch-local requirements copy is v1.1. Use `REQUIREMENTS_SPEC_v1.2.md` on main as the authoritative requirements source.
- Refreshed four Phase 2 documents on the research branch: Text Engine Research, Roadmap Progress Audit, Final Closure Review and Project Handoff/Continuity. Each was fetched back and verified.
- CI run `44625494862` passed Analyze, Test, Release APK build and artifact upload for exact earlier Phase 2 head `7b0be7b`; artifact ID `14579586553`. The latest documentation-only branch head has a new CI run `44778284841` in progress. Neither result establishes physical Android, PDF or print acceptance.
- Text Engine current code gap: exam-wide `examLanguage` exists, but schema-v1 `ExamElement` has no persisted paragraph direction, structured runs, font family or line metrics. No kashida implementation/test was found. Current PDF remains raster capture.
- No production source, schema, dependency, PDF export, template, main branch, PR or issue was changed. Issue #22 remains deferred.
- Next: complete the Text Engine contract/corpus and renderer comparison. Keep schema v1 frozen, do not adopt a package until the PoC evidence and license/SDK review pass.
- Phase 2 remains NOT CLOSED; Phase 3 remains NOT STARTED / DEFERRED.



## Update — clean Text Engine work branch and contract draft (2026-11-20)

- Created `phase-2/text-engine-v1.2` from the then-current main head `b482aed0`. Current head `81f62116` is 3 commits ahead / 0 behind main; the only changed paths are the branch-local Flutter CI filter and `PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md`.
- The new contract draft maps approved requirements v1.2 to the existing source model, preserves schema v1, and proposes a future versioned text-block/run boundary without authorizing implementation.
- Candidate research found that `pdf_text_shaper` 1.1.1 needs Dart 3.13+ and `pdf ^3.13.0`, while the app currently declares Dart >=3.4 and uses `pdf ^3.11.3`. `flutter_quill` 11.6.0 requires Dart 3.12; `arabic_pdf_fixer` is an unverified-publisher wrapper and is not selected. No package was added.
- U+0640 Tatweel is a Join_Causing character; naive insertion can damage appearance and copy/search behavior. Manual authored Tatweel versus layout-time kashida remains an explicit open decision.
- The branch's latest CI was pending/in progress at the last check; do not claim a pass until the exact head is green.
- No application source, document schema, dependency, PDF export, template asset, main branch, PR or Issue was changed.
- Next: review the Text Engine contract and kashida policy, then build the shared test corpus. Phase 2 remains open; Phase 3 remains deferred.



---

## Update — live repository and Phase 2 branch verification (2026-11-20)

- Re-read both project documents from `main`. The repository remains private; the linked GitHub connection currently reports push and admin permissions. No additional account authorization was needed to update these documents.
- Current `main` head at verification: `9bd671698375a4c4279895ab94cd39be434c6f89`. Compared with `reference/baseline-2026-11-20` (BASELINE 01 `f9262d2`), main is 14 commits ahead / 0 behind, and the entire file delta is limited to `REQUIREMENTS_SPEC_v1.2.md` and the two project documentation registers. Application code, tests, dependencies and template assets remain identical to the installed/tested baseline.
- Repository inventory remains **CLOSED** under Audit Register Section 16. The later main commits are documentation-only; no inventory rerun is required.
- Phase 2 is **OPEN / ACTIVE**. The clean Text Engine branch `phase-2/text-engine-v1.2` is 3 ahead / 2 behind current main and contains only the branch-local CI filter change plus the Text Engine contract draft. Keep it separate pending review.
- The broader `phase-2-engine-map` research branch is 171 ahead / 39 behind current main and includes application/source and PoC changes. Keep it isolated; do not merge wholesale.
- CI refresh: run `44776042644` is **cancelled**. Run `44778284841` is **successful** for `phase-2-engine-map` at exact head `2274520d`; artifact `14652485993` was produced. This is not a CI result for `phase-2/text-engine-v1.2`, and neither run establishes handset, PDF or print acceptance.
- Phase 3 remains **NOT STARTED / DEFERRED**. Keep `rebuild/feature-parity-audit` separate from Phase 2.
- No application source, template, dependency, branch ref, PR state or issue state was changed. The approved BASELINE 01 geometry remains protected.
- **Resume point:** review the Text Engine v1.2 contract and settle the manual-authored Tatweel versus layout-time kashida policy; then define/extend the shared test corpus. Do not install a renderer package or implement schema/source changes before the relevant review gate is approved.
- The detailed live verification and evidence are recorded in Audit Register Section 19.


## Update — native Flutter test expansion after first green CI checkpoint (2026-11-20)

- Owner decision reaffirmed: record CI success for the validated commit, keep PR #24 open as draft/unmerged, do not approve the Text Engine for production, and keep schema v1 and template source frozen.
- PR #24 remains open, draft, unmerged; base `main`; head branch `phase-2/native-flutter-test-starter-verify`.
- The original 17-test starter had a green CI checkpoint on exact commit `a099abbc64e9f02f8d4ed98f7f9fef8f48936c13` (successful Flutter CI; Analyze, Test, Release APK build and artifact upload passed). This does not establish physical Android, IME, PDF or print acceptance.
- Expanded `test/engine_poc/native_text_engine_corpus_test.dart` by 16 authored cases, for 33 total. Added coverage is limited to source preservation, TextPainter layout/metrics and schema-v1 serialization/reopen probes. Do not mark these 16 as passed until the latest-head CI result is green.
- Updated `docs/architecture/PHASE-2_SHARED_TEXT_TEST_CORPUS.md` with the additional mappings and evidence qualifications. Updated `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` to reflect the 33 authored tests and separate execution status.
- Latest observed CI run `44791135088` was in progress on intermediate commit `3602ebe87dc8375ccfc9784d8c8c0ef8476ed6b2`; an earlier rapid-push run `44791102491` was cancelled, not failed. Contract documentation was subsequently updated at head `84f19bfae45bc2f33114b5cdb9cb0a97885228fc`; verify a CI run for that exact head before claiming the expanded batch passed.
- Only three PR paths are in scope: the contract draft, shared test corpus, and native test starter. No production code, dependency, schema, PDF pipeline, template geometry, Phase 3 feature, or main-branch application source was changed.
- Next gate: verify CI for exact latest head; then continue the 102-case matrix by adding testable pure/widget cases while keeping physical Android IME, visual bidi, kashida performance, PDF and print as separate evidence tracks.
- Phase 2 remains OPEN; Phase 3 remains NOT STARTED / DEFERRED.


## Count correction — native text test expansion (2026-11-20)

A recount of the actual test declarations found **17 newly added cases**, not 16. The native test file therefore contains **34 authored cases total** (17 original + 17 new). The latest 17 remain pending CI on the current branch head. This correction supersedes the earlier count in the preceding update; all other scope and evidence boundaries remain unchanged.


## Update — latest native Flutter corpus CI passed (2026-11-20)

- Verified GitHub Actions run **44791398754** completed with conclusion **success** for exact head commit `e282615785abcab664a15226419d1d388d8a1a8b` on `phase-2/native-flutter-test-starter-verify`, PR #24, base `main`.
- The single `verify` job succeeded. All reported steps passed: checkout, Flutter setup, Android scaffold generation, compile SDK/display-name setup, dependency resolution, Analyze, Test, Build APK, and Upload APK.
- Uploaded artifact: `professional-exam-editor-apk`; artifact ID `14656074765`; size 33,640,937 bytes; SHA-256 `3b721fdf8bbe00a7ee90a50ad1a9b61313749f07f5cd05f54f7f345ddaa6498b`. Artifact is not expired at verification time.
- The test source contains **34 authored test cases**: 17 original + 17 added. The successful Test step is CI execution evidence for the test command on this exact head; it does not mean all 102 shared-corpus cases are implemented or passed.
- This run supersedes the earlier pending/cancelled-run notes for this exact latest head. Intermediate cancelled runs remain cancellations, not failures.
- Evidence boundary remains strict: CI Analyze/Test/APK build/artifact success does **not** establish physical Android handset/IME/caret acceptance, full visual bidi/shaping quality, PDF text extraction/font embedding/parity, or physical print acceptance.
- PR #24 remains **open, draft, and unmerged**. Do not merge it as a consequence of CI success alone.
- No production source, dependency, schema, PDF exporter, template geometry, or Phase 3 scope was changed by this verification.
- Repository inventory remains **CLOSED**; Phase 2 remains **OPEN / ACTIVE**; Phase 3 remains **NOT STARTED / DEFERRED**; schema v1 remains frozen.


## Update — review of 34 native text tests and Android visual verification plan (2026-11-20)

- Re-verified PR #24: open, draft, unmerged; base `main`; head `e282615785abcab664a15226419d1d388d8a1a8b`. No PR state change was made.
- Re-verified GitHub Actions run `44791398754` on that exact head: completed successfully. The single `verify` job passed Analyze, Test, Release APK build and artifact upload. This is CI evidence only.
- Recounted the test source: 34 declarations = 33 corpus-labelled tests plus one supporting probe `NATIVE-EDIT-01`. Do not describe this as 34 distinct accepted corpus cases.
- Review finding: several tests prove source preservation or TextPainter measurability only, not visual Arabic shaping/Bidi. Specifically, `T02-06` is named/mapped to styled TextSpan source checks although the matrix defines T02-06 as nested punctuation; `T05-09` checks larger font size/line-box height whereas the matrix defines line-height variation; `T07-01` tests TextField entry and end selection rather than visual caret movement in RTL. These mappings must be reconciled before counting matrix coverage.
- Android handset visual checks required before any screen-rendering acceptance:
  1. Arabic joining and glyph forms: `T01-01`, `T01-02`, `T01-03`, `T01-04`, `T01-05`, `T01-09`; inspect joins, non-joins, diacritic attachment, clipping and narrow-width wrapping.
  2. Mixed bidi and punctuation: `T02-01`, `T02-03`, `T02-04`; add a visual nested-punctuation fixture for matrix `T02-06` because the existing test does not cover it.
  3. Digits/math: `T03-01`, `T03-02`, `T03-03`, `T03-05`, `T03-06`, `T03-07`, `T03-09`; inspect sign/operator association, slash/fraction order and mixed digit order.
  4. Layout: `T05-01` through `T05-05`, plus `T05-07`, `T05-08`, `T05-09`; capture line breaks, baseline/line height, whitespace, clipping and width changes.
  5. Editing: `T07-01` and `NATIVE-EDIT-01` require physical-device follow-up for actual keyboard, caret placement/movement, composition and tashkeel entry. The existing `tester.enterText` widget test is not IME evidence.
  6. Manual Tatweel: `T04-01` requires visual rendering review in addition to source preservation. Automatic kashida has no acceptance test in the 34-test file and remains unverified.
  7. Persistence: `T02-09`, `T08-01`, `T08-03`, `T08-04` require a device save/close/reopen smoke check if the screen editor integration is under test; visual parity must be recorded separately from serialization.
- Not represented by the 34 tests: real Android keyboard/IME switching and composition, full caret/selection/backspace behavior, font fallback/missing-glyph detection, automatic-kashida visual/performance acceptance, PDF extraction/font embedding/parity, and physical print.
- No phone test has been performed or claimed in this update. Record device model, Android version, app build/commit, font, fixture, screenshot/video and Pass/Fail/Blocked result when performed.
- Scope guard: no production source, template, dependency, schema v1, PDF pipeline or PR merge was changed. PR #24 remains draft/open/unmerged; Phase 2 remains open; Phase 3 deferred.
- Next action: prepare and execute the handset checklist above, then reconcile test-ID mappings and update the 102-case matrix only with matching evidence.


## Clarification — expected user-facing value of the seven engines (2026-11-20)

- The owner asked for a plain-language product vision before proceeding with handset visual checks: the current app already edits and prints, so Phase 2 must be justified by concrete capability/quality gains, not a rewrite for its own sake.
- The seven-engine map is: E1 Page & Canvas; E2 Text; E3 Mathematics & Matrix; E4 Geometry; E5 Chemistry; E6 Assets; E7 Exam & Question.
- PDF & Print remains a critical shared output/integration system, not an eighth engine.
- Expected product-level outcomes to communicate: more flexible page/object manipulation; robust Arabic/mixed-script text; structured math and matrices; editable/calculable geometry; proper chemical notation; reliable asset references and recovery; structured question/section/marks/page-flow semantics.
- These are intended capabilities, not claims that the engines are implemented or accepted. The existing baseline must remain functional and the approved template must remain unchanged. Current PDF export is still raster-based; independent vector/text output and preview/PDF/print parity remain open gates.
- No implementation, schema migration, dependency addition, PR merge, or change to production scope is authorized by this clarification. Phase 2 remains open; Phase 3 remains deferred.


## Strategic architecture review — seven engines and platform completeness (2026-11-20)

- The seven-engine set is a sound specialist-engine map for an exam authoring editor, but is not by itself a guarantee of market competitiveness or product completeness.
- The existing engine-map document already identifies shared infrastructure (not an eighth engine): Document Core/schema, Command & History, Persistence/autosave/recovery, managed Assets storage, Export/Print, Fonts and test infrastructure. These must be treated as first-class architecture workstreams and acceptance gates.
- No eighth specialist engine is currently justified. Candidate capabilities should first be mapped to existing ownership: question bank, exam blueprinting, reusable items, marks/difficulty/outcome rules and automated exam assembly belong initially under E7 Exam & Question; automated completeness/layout/marks checks are cross-cutting validation services.
- Potential future platform subsystems, subject to product strategy, include cloud sync/collaboration/version history, template/document library and sharing, accessibility/localization, and exam analytics/workflow. They are not authorized or selected by this review.
- Recommendation: before proposing a new engine, define the target product tier and user workflows, then perform a capability-to-engine coverage audit and dependency/ownership review. Prefer extending E7 or adding a bounded platform service over adding an engine by count.
- No code, schema v1, template, dependency, PR #24 or merge state changed. Phase 2 remains open; Phase 3 remains deferred.


## First application update — proposed scope (2026-11-20)

Status: proposal for product planning only; not implementation authorization. Phase 2 remains open and must be completed before Phase 3 or production implementation begins. No application code, template coordinates, schema v1, or PR #24 status is changed by this proposal.

Proposed first-update priorities:
1. Stabilize the current editor baseline: document/page handling, selection and editing flows, save/reopen reliability, and regression protection.
2. Complete and validate Arabic text editing: RTL and mixed-direction text, shaping/diacritics, cursor and selection behavior, keyboard/IME, line wrapping, and font fallback.
3. Improve core question authoring within E7: question types, parts, choices, marks, numbering, ordering, and consistent pagination.
4. Add document-quality checks: missing marks or numbering errors, page overflow/clipping, missing assets, and missing glyphs, with actionable warnings.
5. Strengthen PDF export and print parity: selectable/searchable text where feasible, correct Arabic/font handling, page-size/layout fidelity, and repeatable PDF/print tests.
6. Improve document persistence and recovery: autosave behavior, safe reopen/recovery, stable asset references, and non-destructive compatibility with existing documents.
7. Add focused usability improvements only after the above are verified; prioritize predictable editing over feature count.

Explicitly out of first-update scope unless separately approved: a new eighth engine, cloud sync, multi-user collaboration, institutional administration, analytics, automatic exam generation/assessment intelligence, schema v1 changes, template-coordinate changes, and production adoption of the experimental text engine.

Acceptance gate: each item must have a defined requirement, implemented status, regression tests, and evidence. CI, physical Android tests, PDF validation, and printer validation must be reported separately. The list is provisional and must be refined against the target user segment before implementation.


## Assessment Design — strategic E7 expansion candidate (2026-11-20)

The user identified Assessment Design as a potentially major product capability. Record it as a proposed expansion within E7 (Exam & Question Engine), not as an approved eighth engine and not as an implementation commitment.

Candidate capabilities:
- Searchable, classifiable question bank with reusable question records.
- Learning objectives, curriculum topics, and skill tagging.
- Assessment blueprint defining topic/objective coverage, marks, question types, and difficulty distribution.
- Question selection and balanced exam assembly against the blueprint.
- Multiple exam forms/versions with controlled variation and equivalent structure.
- Coverage, marks-balance, difficulty-balance, duplication, and completeness validation.

Strategic value: move beyond page-based exam composition toward assessment authoring and design, while retaining E7 as the owning engine. This could materially differentiate the product, but depends on stable question/document models, metadata, validation rules, and a clear target-user workflow.

Sequencing: do not add this to the first-update implementation scope by default. First complete Phase 2 and stabilize the core editor, text, persistence, and PDF/print foundations. Then define Assessment Design requirements and data contracts as a separate scoped capability. No schema v1 changes, new engine, or implementation is authorized by this note.


## Handset test session prepared — Arabic shaping and diacritics (2026-11-20)

Next active task: prepare and begin real-device visual verification of the installed BASELINE 01, starting with Arabic shaping/diacritics because these are prerequisites for later mixed-bidi, cursor/selection, wrapping, and editing checks.

Scope for the first handset session:
- Test IDs: T01-01, T01-02, T01-03, T01-04, T01-05, T01-09.
- Inspect Arabic letter joining and non-joining, glyph forms, diacritic placement/visibility, clipping/overlap, and narrow-width/long-paragraph wrapping.
- Use a temporary test document or disposable copy only. Do not edit the approved official template or overwrite existing user work.
- Record device model, Android version, app/build identity (BASELINE 01 commit f9262d223f78e7f15d7898201ce00cb87fce2b2), selected font if visible, exact fixture, result (Pass/Fail/Blocked), and screenshot evidence.
- Keep handset results separate from PR #24's authored Flutter widget tests and CI. The PoC test source checks source retention and layout metrics in several T01 cases; those checks do not prove rendered glyph shaping or visual diacritic placement.
- Do not infer a pass from opening the app or from a screenshot that does not show the tested fixture clearly.

Prepared visual fixtures:
1. T01-01 general Arabic paragraph / wrapping: السؤال الأول: اشرح العلاقة بين الكتلة والطاقة، ثم اذكر مثالًا من الحياة اليومية.
2. T01-02 joining-letter context: بابٌ نورٌ
3. T01-03 non-joining-letter context: درس زار ورد
4. T01-04 diacritics: مُعَلِّمٌ يَقْرَأُ النَّصَّ
5. T01-05 shadda and vowel marks: الشَّمْسُ مُشْرِقَةٌ
6. T01-09 long paragraph: repeat fixture 1 several times in a narrow text area; inspect line breaks, mark attachment, clipping, and paragraph height.

Current state: session protocol and fixtures prepared; no handset test has yet been executed or passed. Await user-provided device/build details and visual evidence for result recording. No production code, template geometry, schema v1, or PR #24 state changed.


## 27. Handset Arabic shaping results — first visual batch (2026-11-20)

**Evidence received:** two screenshots from the user's Android app session, showing T01-01 and the combined T01-02 through T01-05 fixtures on the installed BASELINE 01, as confirmed by the user. The user clarified they are not a teacher and have no real exams; the displayed new exam is a test workspace, not an existing production exam.

| Case | Fixture | Visual result | Evidence |
|---|---|---|---|
| T01-01 | Arabic paragraph about mass and energy | **Pass (visual)** — connected Arabic shaping and RTL paragraph wrapping appear correct; no visible clipping or overlap | User screenshot 1 |
| T01-02 | بابٌ نورٌ | **Pass (visual)** — connected forms and visible tanween | User screenshot 2 |
| T01-03 | درس زار ورد | **Pass (visual)** — separate word/letter forms render as expected | User screenshot 2 |
| T01-04 | مُعَلِّمٌ يَقْرَأُ النَّصَّ | **Pass (visual)** — tashkeel and shadda are visible; no obvious collision | User screenshot 2 |
| T01-05 | الشَّمْسُ مُشْرِقَةٌ | **Pass (visual)** — shadda and vowel marks are visible; no obvious clipping or collision | User screenshot 2 |

These are visual observations from the supplied screenshots, not a claim of exhaustive glyph-level conformance. The screenshots do not establish handset model, Android version, exact build metadata as read from the app, or font identity; those fields remain **not recorded**. The user identifies the installed app as BASELINE 01; no separate build-screen evidence was supplied.

**Still open:** T01-09 long-paragraph/narrow-field wrapping and clipping inspection. PDF and physical-print checks remain separate and untested. No app source, template, schema, dependency, PR or branch was changed. PR #24 remains draft/open/unmerged; Text Engine is not production-approved.


## 28. T01-09 long-paragraph handset observation (2026-11-20)

A third user screenshot shows the T01-01 paragraph repeated five times in the current question text area. All five paragraph instances are visible and each wraps onto two lines. No obvious text clipping, line overlap, or diacritic collision is visible. Spacing between paragraphs is legible.

**Disposition: PARTIAL PASS.** This screenshot supports long-content wrapping and visibility in the displayed question area. It does **not** establish the specifically planned narrow-field behavior because the displayed text area is not demonstrably narrow. Keep narrow-width wrapping/clipping acceptance open; do not upgrade T01-09 to full Pass until that condition is tested. PDF and physical-print checks remain separate and untested. The screenshot does not establish handset model, Android version, exact build metadata, or font identity. No app source, template, schema, dependency, PR or branch was changed. PR #24 remains draft/open/unmerged; Text Engine remains not production-approved.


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


## Text Engine investigation update — 2026-11-21

- Source tracing started on repository `Xhdkxnnd/exam-editor-pro`, main head inspected: `67ab42b0a2161a84c665aeaa88f1c19be177c6c9`.
- Question body path in `exam_editor_page.dart` uses native Flutter `Text` with explicit RTL/LTR direction; no custom question-body bidi or punctuation rewriting was found in the inspected path.
- `QuestionLayout.measureHeight()` uses `TextPainter` but its font configuration does not explicitly mirror the app ThemeData Arial font. Its measured width is 441 page units, while the rendered question's nested padding leaves about 437 units. This is a verified measurement/render mismatch candidate, not a confirmed root cause for punctuation displacement.
- Template header/footer `TextPainter` and kashida helpers are a separate rendering path; question-body rendering does not call them.
- Root cause remains **UNCONFIRMED**. Next: create a production-mirroring, non-destructive reproduction with exact theme, width, padding and direction; add line-boundary punctuation fixtures and compare before selecting any fix. Do not request another handset test yet.
- No application code, template, schema v1, dependency, branch or PR was changed. Documentation-only audit updates are recorded separately.


## Mandatory checkpoint: Monetization-Ready Architecture
- **When:** After Phase 2 closure and Phase 2.5 scope/exit completion, immediately before Phase 3.
- **Blocker:** Phase 3 cannot start until this checkpoint is reviewed, documented, integrated into the roadmap and formally signed off.
- **Approved model (2026-11-23):** admin-issued one-time Trial code; Trial expiry → read-only; one-time paid Base code → permanent non-expiring Base license; optional Pro Monthly/Annual layered on Base; configurable per-license device cap and controlled device transfer; direct APK; local/manual payment confirmation.
- **Administration:** one mobile-first Arabic RTL web dashboard usable from the owner's phone; no separate Android admin app.
- **Architecture:** central Entitlements service, signed license certificates, device-key binding, audit, offline verification, data protection, and provider-independent Ads boundary.
- **Implementation placement:** actual dashboard/API/database/activation/Flutter integration is a distinct Phase 3 commercialization work package after core contracts and data-protection behavior stabilize and before paid public launch; it must not displace legacy parity or teacher-workflow acceptance.
- **Initial delivery target:** 7–10 working days for a usable MVP after prerequisites/accounts are ready; estimate only, excluding Phase 2/2.5 and external service delays.
- **Zero-cost target:** GitHub + Cloudflare Pages + Cloudflare Workers + Supabase Free; no billing method, paid upgrade, custom domain or automatic charge. Verify free-tier limits/inactivity rules at provisioning; permanent free production hosting is not guaranteed.
- **Canonical ADR:** `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` is published on `main` and mirrored on `phase-2-engine-map`; detailed Phase 2 and Phase 3 roadmap updates are on `phase-2-engine-map`.
- **Deferred in the architecture gate:** no ad SDK, payment processor, live subscription UI, backend, license issuance, or monetization implementation.
- **Status:** product decisions approved; checkpoint remains OPEN until Phase 2 and Phase 2.5 gates are complete and the architecture review is signed off. No licensing/payment/dashboard code is implemented.


## Update — Legacy requirements split into two levels (2026-11-21)
- **Level 1 is assigned to Phase 2:** complete a focused Legacy Architectural Impact Review before Phase 2 closure. Use the existing old-app inventory; do not restart it. Map known legacy and teacher-requested requirements to engine/shared contracts, data model, storage/assets, page layout, PDF/print, validation, tests, and future-proofing. Incorporate or explicitly disposition architecture-impacting findings. This is a closure gate, not feature implementation or full parity.
- **Level 2 is assigned to Phase 3:** full feature inventory refresh as needed, feature-by-feature implementation (or approved improved equivalent), legacy parity traceability, and acceptance-test closure. Phase 3 is renamed **Functional Implementation, Legacy Parity & Teacher Workflow Acceptance**. It remains deferred until Phase 2 is explicitly closed.
- Teacher-requested features are explicitly tracked for Level 2: MCQ, true/false, fill-in-the-blank, essay/long-answer, short-answer and multi-part questions; hierarchy and automatic renumbering; question/subquestion marks, automatic totals and integer validation; reusable question library; copy/move/reuse; incomplete-question/mark/asset validation; multiple A/B/C forms with configurable question/option shuffling, reproducible seed or saved permutation, preserved scores/subquestion/asset relationships, and form-specific answer keys; plus Arabic/RTL, math/matrix, chemistry, geometry, image/asset, page, PDF/print, autosave/recovery, undo/redo, offline and data-integrity requirements.
- The teacher-requested features were partially present in earlier schedules and requirement notes, but were not reliably represented as one explicit acceptance-tracking set. This update makes them explicit; it does **not** claim implementation.
- Future school-management modules remain future scope; they are not included in Phase 3 exam-editor parity.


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


## Update — Phase 3 documents consolidated into one canonical roadmap (2026-11-22)

Phase 3 planning is consolidated in **docs/architecture/PHASE-3_EXECUTION_ROADMAP.md** on branch `phase-2-engine-map`. The standalone YouTube Source 01 Phase 3 document was removed after consolidation. The canonical roadmap contains all Phase 3 commitments in one place:
- Level 2 — legacy functional implementation, parity, traceability, and teacher-workflow acceptance.
- The three teacher-requested features: image edit mode/locking, move or swap questions, and independent character/text-span enlargement.
- The eight YouTube Source 01 features: Question Builder; RTL Math Editor; Matrix Generator; Chemistry Editor; Geometry Canvas; Multi-Version Exams; Header & Layout; A4 PDF Export & Print.
- Phase 3 entry gates, incremental/dependency-driven execution, bounded WebView scope (E3/E5 only), acceptance evidence, protected template, and approved multi-page overall-total behavior.

Phase 2 continues to track architectural preparation and the mandatory E3/E5 WebView gate in its own Phase 2 documents. Flutter remains canonical. This consolidation changes documentation organization only; it does not open Phase 3 or authorize feature implementation.

## Update — Video feature extraction: universal editing rule and Phase 2/3 split (2026-11-22)

### Cross-question editing rule (user-stated requirement)
**The same editing method and interaction model must apply consistently to ALL question types; it is not a table-only behavior.** The editing approach established in the shared editor foundation must be reusable across question types, with question-specific content/controls only where the content genuinely differs. Do not create a separate, inconsistent editing method for each question type. Phase 2 must define the common architecture/contracts and Phase 3 must implement and acceptance-test this consistency across every supported question type.


### Video features — Phase 2: foundation and architecture (place in the appropriate engine/shared-contract section, not as a random appendix)
- Shared editing/interaction architecture and edit-state contract that can be reused by all question types.
- Common element/table data model: rows, columns, cells/element identities and their relationships; stable selection/targeting of a row, column or element.
- Shared commands/contracts for creating and inserting table-like objects, adding/removing rows and columns, editing, deleting, copying and replacing content, and extending content with add controls.
- Shared style model and persistence contracts for backgrounds, borders, corners, fonts, text direction, dimensions and spacing (inner/outer and per-side values).
- Common selection, clipboard/structural-copy, independent element-property editing, validation, save/reload, and preview/output contracts as relevant to the seven-engine/shared-system design.
- Contract for applying the same editing interaction/mode across question types, while allowing content-specific tools to be specialized behind shared interfaces.
- Table/matching-question representation: two-column A/B matching structure, configurable row/column counts, per-column/row styling/spacing and extensibility; architecture foundation only, not UI implementation.

### Video features — Phase 3: user-facing feature implementation and acceptance (place within relevant execution feature/workflow sections)
- Create a matching question («صل») and insert a table within a question.
- Configure column and row counts; create a two-column, multi-row table.
- Add rows below; add elements/objects above, below, left or right where supported by the question workflow.
- Select and edit individual rows/columns/elements; insert a column before a selected column; delete a column; copy a column and replace from clipboard.
- Set text or numeric input mode for a column; implement any aggregation option shown in the source UI, after its semantics are confirmed.
- Independent per-element/row/column spacing: inside/outside and left/right/top/bottom/all; numeric entry and slider control; visually separate matching columns using spacing.
- Format backgrounds using a color palette (including no-color/clear); border thickness/color; corner rounding; text direction; font length/size/type/color/weight as exposed by the UI.
- Table-editor screen/workflow: title entry, help/back, numeric keypad/entry, add control, confirm and cancel.
- Question content workflow: create/add objects, remove objects, confirm/cancel changes, add further paragraphs/elements.
- Paper preview, first/second page tabs, final-layout preview and zoom control; ensure the editor changes are reflected consistently in preview and output.
- Acceptance must verify that the common editing method behaves consistently across **all question types**, not only the matching-table question shown in this video; also verify no data/style/assets/relationships are lost during edit, copy, replace, save/reopen or question reordering as applicable.


### Placement / document synchronization status
- **Phase 2 target:** the canonical engine-map/architecture document on branch `phase-2-engine-map`, in the shared editing contracts/data model/engine responsibilities sections.
- **Phase 3 target:** the canonical `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` on branch `phase-2-engine-map`, in the matching feature workflow and acceptance criteria, and the shared editor consistency/parity section.
- **Continuity:** this handoff on `main` now records the universal editing rule and both classified feature lists to prevent loss.
- The branch documents could not be fetched through the connected GitHub file-fetch operation in this session (the branch is visible, but branch-path reads returned 404). Therefore the Phase 2 and Phase 3 target files themselves have **not yet been modified or verified**. Do not claim the split is uploaded to those documents; resume by obtaining readable contents/branch access and inserting the above in the exact existing sections, preserving the rest of those documents.
- This feature extraction is documentation/planning only; it does not authorize Phase 3 start, application source changes, template changes, or feature implementation. Phase 2 remains active and Phase 3 deferred until Phase 2 is explicitly closed.

## Update — Source 02 feature split successfully inserted into Phase 2 and Phase 3 (2026-11-22)

**Supersedes the earlier placement-status note above that said the two target documents had not been modified.** The branch access issue was resolved by reading the files through the raw GitHub source at the exact branch head and then using the contents API with the verified blob SHAs.

- Phase 2: `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md`, section **48.1 — Source 02 shared editing foundation across every question type**. Includes universal editing-model requirement, shared edit-state lifecycle, stable targeting, common insertion/mutation/clipboard contracts, common styling/property model, persistence/history/preview/output contracts and engine boundaries. Verified after update.
- Phase 3: `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md`, section **10.6 — Source 02 matching-question workflow and feature completion list**. Includes the universal edit-pencil rule across all question types, matching-table creation workflow, object placement, formatting/spacing, editor affordances, paper preview/zoom, and acceptance evidence. Verified after update.
- Branch: `phase-2-engine-map`. Phase 2 file content SHA: `f4e4f062ae433adfec0c9f84fbab4ab762cb0487`. Phase 3 file content SHA: `93e595dced1a856d6e2c433d77cc0183256b7626`.
- Confirmed both sections exist on branch read-back. These are planning/documentation additions only: Phase 2 remains open; Phase 3 remains closed/not opened; no source-code or feature implementation was performed.


## Update — Text Engine diagnostic isolation in progress (2026-11-22)

The confirmed Run #583 (CI passed; 39 tests) revealed a limitation in the original comparison: the RenderParagraph-labeled route rebuilds a TextPainter from RenderParagraph properties rather than collecting RenderParagraph's direct line metrics. The manual TextPainter route uses a separately authored TextSpan/style and does not copy every exposed paragraph setting. T05-02 has equal six-line counts and relatively small horizontal differences with a consistent 1.68 px baseline shift; T05-03 has equal five-line counts but large per-line width/left-position differences and punctuation placement disagreements (period at index 55 and quote at 56 move vertically by about one line). These observations are signals, not a proven cause.

**Next experiment, intentionally diagnostic only:** record actual RenderParagraph.computeLineMetrics(), reconstruct a TextPainter with RenderParagraph's exposed text, direction, alignment, scaler, locale, strut, width basis, height behavior and width constraint, and retain the existing manual TextPainter as the third path. Compare line geometry and punctuation boxes in T05-02/T05-03; note API properties that cannot be replicated. Do not modify production engine or template.

Branch created: `phase-2/textpainter-parity-isolation`. Investigation not yet completed; no fix made.


## Progress update — diagnostic parity test submitted for CI (2026-11-22)
Added a diagnostic-only test on branch `phase-2/textpainter-parity-isolation` to compare T05-02/T05-03 across direct `RenderParagraph.computeLineMetrics()`, a TextPainter reconstructed from exposed paragraph settings, and the original manually configured TextPainter. It logs punctuation selection boxes for the direct render object and reconstructed painter. Draft PR #27 targets `main` to run the CI workflow. **CI has not yet been verified; the test may still require adjustment.** No production code/template fix has been made.


## Handoff — after Run #640 failure and diagnostic test correction (2026-11-22)
**Current active task:** continue the T05-02/T05-03 Bidi/wrapping isolation on PR #27, branch `phase-2/textpainter-parity-isolation`.

- Run #640 failed at `flutter analyze`; two errors were invalid calls to `RenderParagraph.computeLineMetrics()`. Test/build steps were skipped.
- API limitation confirmed: RenderParagraph does not expose direct line metrics. The diagnostic has been corrected to collect actual selection boxes from the live RenderParagraph and group them into line rectangles by vertical bounds. This is a direct render-object geometry observation, but it cannot provide baseline values; label it accurately.
- Matched TextPainter still logs line metrics/baselines and punctuation selection boxes; the original manually configured TextPainter remains as comparison path.
- Fix commit: `ad1305a6d674e7b11ebd9caa52134aab2389b8f2`. Next: inspect the new workflow run, verify analyze succeeds, then execute tests and extract T05-02/T05-03 geometry before drawing any conclusions.
- Do not touch production code, do not merge PR #27, and keep this diagnostic until evidence supports the next step.


## Handoff checkpoint — CI Run #643 active (2026-11-22)
- PR #27 description was corrected: live RenderParagraph selection-box rectangles grouped by vertical bounds (without baseline metrics), matched TextPainter line metrics/baselines, and the manually authored TextPainter are distinct evidence paths.
- New CI Run #643 / run ID `45007601433` is in progress; job `verify` was last seen at Flutter setup. Await its result before proceeding.
- Updated test commit: `ad1305a6d674e7b11ebd9caa52134aab2389b8f2`.
- Preserve the isolation-only scope: no production edits, no repair, no merge. On successful analyze/tests, capture T05-02 and T05-03 output and compare line rects, matched-painter metrics, and punctuation selection boxes. If failure, diagnose the test/workflow only and record before any further step.

## Handoff — Run #643 success and next isolation stage (2026-11-22)
- Verified CI Run #643 (45007601433): success. Flutter analyze reports No issues found; test suite reports 40 tests passed; release APK built and artifact upload completed. PR #27 remains draft/open and unmerged.
- Key finding: RenderParagraph live selection-box geometry and the matched TextPainter rebuilt from exposed RenderParagraph configuration agree for T05-02 and T05-03; matched line metrics/baselines also align. The prior manual TextPainter still diverges.
- T05-02: six lines in all; manual painter line 2–4 left/width geometry differs, and punctuation selection boxes are consistently vertically +1.68 px; line 5–6 horizontal geometry match.
- T05-03: five lines in all; manual geometry substantially changes line distribution (line 1 width 435 vs 392.75; line 5 width 60 vs 166). Dot at index 55 and quote at 56 move from matched/live top≈47.63 (line 3) to manual top≈27.31 (line 2), about 20.32 px. Other punctuation also differs.
- Current diagnosis: mismatch is narrowed to the manually configured TextPainter configuration/path relative to the RenderParagraph-matched configuration. The exact causal property (or combination) remains unisolated; this is not a proven engine/Bidi bug.
- Next: run a one-variable-at-a-time diagnostic experiment to identify which manual-vs-matched settings cause the observed divergence. Capture numerical before/after results, keep both fixtures and punctuation boxes. No production fix, no production/template changes, and no merge until the specific cause is demonstrated.
## Handoff — Run #643 passed; individual-setting screening added (2026-11-22)
- Run #643 is confirmed green: flutter analyze clean; 40 tests passed; release APK built/uploaded.
- Three-way comparison: live RenderParagraph selection boxes, TextPainter rebuilt from exposed RenderParagraph settings, and old manual TextPainter. First two align for T05-02/T05-03; manual route diverges. Cause is narrowed to configuration/path parity, but no specific property proven.
- Added screening variants on diagnostic branch commit fa6c58e7fa76e3b26bf41ec5ab2745f536f2d345: manual painter with exactly one exposed RenderParagraph setting added at a time (textScaler, maxLines, locale, strutStyle, textWidthBasis, textHeightBehavior). Each logs line metrics and selected punctuation boxes for T05-02/T05-03. This should help identify candidates, not prove a cause by itself.
- CI run for this newest commit was not yet visible at the last check. Next: wait for CI, confirm analyzer/tests pass, compare each variant numerically against matched/live geometry, select any candidate property, then perform a confirmatory test with that property toggled back off/on. Keep the branch diagnostic-only; do not touch production or merge.

## Handoff — Run #650 green; six individual setting probes were neutral (2026-11-22)
- Confirmed Run #650 on diagnostic commit `fa6c58e7fa76e3b26bf41ec5ab2745f536f2d345`: Analyze clean, **41 tests passed**, release APK built (69.1 MB) and uploaded. Artifact `professional-exam-editor-apk` is available.
- Screening tested adding one property at a time to the manual TextPainter: `textScaler`, `maxLines`, `locale`, `strutStyle`, `textWidthBasis`, `textHeightBehavior`. Across both T05-02 and T05-03, none changed the manual baseline's line geometry or selected punctuation-box coordinates; logs show each as geometry-neutral in this test.
- Therefore these six properties individually are not the cause. Still possible: combinations, a different omitted/configured property, TextSpan differences, constraint/layout inputs, or constructor/path differences. Do not overclaim.
- Next investigation: compare the manual painter's full construction inputs (TextSpan style tree, font resolution/fallback, direction/alignment, width constraints, height/strut and paragraph settings) against the matched painter, then design controlled interaction probes. Preserve both fixtures and numeric output. No production edits; PR #27 remains draft/unmerged.
- Run link: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45008621641


## Handoff — TextSpan tree / constructor-source probes added (2026-11-22)
- After CI #650 showed all six individually added settings neutral, added diagnostic test commit `fb870271a307bb004ce21ecdc4d7c9f1082d941b` on PR #27 branch. It logs RenderParagraph's TextSpan tree and effective exposed configuration, then tests two comparison paths: manual span + full exposed settings, and RenderParagraph's original span + manual constructor settings.
- Purpose: isolate whether divergence follows span/style-tree/source or constructor-setting pathway. Await CI; analyze numerical output after confirming green. Diagnostic-only, production untouched, PR still unmerged.


## Update — CI #655 failed on one diagnostic-only lint; corrected (2026-11-22)
- Run #655 (`45010664120`) reached `flutter analyze` and failed before tests/build because one lint `unnecessary_brace_in_string_interps` was reported in `_describeSpanTree` (line 382). Later workflow steps were skipped, so it provided no test or build result.
- Corrected the string interpolation on the diagnostic branch; fix commit `9da1e1071c356fc3bc6a6d41353d041fdd2caa21`. Await the rerun CI for full validation before interpreting span-tree/constructor probes. Production remains untouched; PR #27 is draft/unmerged.
- Run #655: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45010664120


## Update — CI #658 pinpointed the remaining interpolation lint (2026-11-22)
- CI #658 (45011687197) failed at Analyze, with Tests/Build skipped. It still reported `unnecessary_brace_in_string_interps` at the span-tree helper line 382. Reviewing the exact merge-commit source identified the remaining unnecessary braces around `own` in the nested interpolation; the earlier fix had removed braces around `span.children` but not `own`.
- Removed the remaining `${own}` braces on the diagnostic branch in commit 576146173f5b83a6bbd92ab142a001c38dd8574f. This is a test-source lint fix only. No production code changed. Await a fresh CI run before drawing diagnostic conclusions.
- Run #658: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45011687197


## Handoff — CI #662 green; span-tree probe exposes style candidates (2026-11-22)
- Run #662 (45011923456) confirmed successful: Analyze passed, 42 tests passed, release APK built (69.1 MB), artifact uploaded. Link: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45011923456
- The original RenderParagraph TextSpan (`p.text`) passed through a TextPainter configured for RTL/right alignment reproduces the live/matched geometry and punctuation boxes for both T05-02 and T05-03. The manually authored span remains divergent.
- The span/style dump reveals a concrete candidate mismatch to isolate: actual paragraph style reports Arial 15, letterSpacing 0.3, height 1.4, while the manual style uses Arial 15, height 1.45, and no explicit letterSpacing. Span-tree/inheritance details also differ. Candidate, not yet causal proof.
- Next diagnostic: controlled style/span construction probes toggle letter spacing, line-height, and span tree individually and as interactions; retain numerical line and punctuation outputs for both fixtures. Require an on/off replication before assigning cause.
- No production changes; PR #27 stays draft/unmerged.


## Handoff — Style matrix commit and CI pending (2026-11-22)
- Added diagnostic style matrix in commit `aa6dc39d5ca076f4198bf9b7d36550b40f5555f6`: manual baseline, letterSpacing 0.3 alone, height 1.4 alone, both combined, and paragraph root style applied to a plain manual span. Logs line metrics and punctuation selection boxes on T05-02/T05-03.
- CI #666 run `45013397099` was still in progress at latest check (Analyze running; test/build/upload pending). Recheck before interpreting data.
- Matrix must still be extended/confirmed with original TextSpan tree compared to manually flattened span; do not claim a cause until controlled toggles and replication show it.
- Diagnostic-only, no production changes, PR #27 draft/open/unmerged.


## Handoff — CI #666 analyzer failure and test-only correction (2026-11-22)
- Run #666 `45013397099` / job `137180421725` failed in Analyze; tests and APK build were skipped. Failure was diagnostic test syntax: nested quote/string interpolation in selection box debug print and span-tree child count.
- Fixed only `test/engine_poc/production_bidi_wrap_reproduction_test.dart` in commit `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`; no production edits. PR #27 remains open/draft/unmerged, verified head at this commit.
- Workflow run for the fix commit not yet surfaced by commit-run lookup; find the new run and verify CI. No matrix geometry results can be concluded until tests pass.


## Handoff — CI #669 located for diagnostic fix (2026-11-22)
- Follow-up Flutter CI #669 (`45013735020`) is running for commit `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`. Latest verified status: in progress.
- PR #27 remains draft/open/unmerged. Test diagnostics have not yet executed to completion; matrix findings pending.

 
## Handoff — Confirmatory letter-spacing/height probe added; CI #675 pending (2026-11-22)
- Diagnostic-only file added: `test/engine_poc/letter_spacing_confirmatory_isolation_test.dart`. It tests the same two fixtures T05-02 and T05-03 with three variants: baseline (no letter spacing), letterSpacing 0.3 only, and letterSpacing 0.3 paired with height 1.4. It captures live RenderParagraph selection-box line rectangles and punctuation selection boxes. Goal: check whether horizontal wrapping/box placement shifts with letterSpacing independently from height.
- First commit `3b2ca3208f754062db42b18d627603b95177b205` triggered CI #674 (`45015513096`), which failed in Analyze; Test and APK build were skipped. The diagnostic file had a syntax issue and lints. It was corrected in commit `98e8f807cbb3ca0dda0254180d941c11b891766d`.
- Latest verified CI #675 run ID `45015663377` was `in_progress`; await completion and inspect logs before extracting findings.
- No production files changed; PR #27 remains draft/open/unmerged. The existing #669 style-matrix evidence remains preliminary: letterSpacing 0.3 is a promising horizontal-wrap candidate, but causality/root cause is not confirmed. No repair/merge authorized.
- Next action: read #675 status/logs. If it passes, evaluate geometry and punctuation-box deltas for the three variants; otherwise make only a test-only correction and retry. Keep Phase 2 open.

 
## Handoff — CI #675 failed on test-only punctuation logger; CI #678 pending (2026-11-22)
- CI #675 (`45015663377`) failed at Analyze due an unterminated string in punctuation-box output; subsequent Flutter test URI/type diagnostics were cascading. Test and build steps were skipped.
- Corrected the diagnostic logger (prints selection boxes with `toString()`) in commit `617ca20cce681e720f0e1e07db9f7f288b3ae302`. No production code touched.
- CI #678 (`45015823373`) is for the corrected head and was verified in progress. Next step: inspect Analyze/Test and retrieve logs if green, then compare the three style variants on both fixtures.
- No production repair, PR merge, or Phase 2 closure. Root cause remains unconfirmed.


## New mandatory operating standard — diagnostic error prevention (2026-11-22)
The user requires that investigation itself be error-free to the greatest practical extent; we must seek causes without introducing careless diagnostic errors.
- Treat every probe/test/logger as production-quality engineering: verify APIs, syntax, types, lint and fixture assumptions before committing.
- Review full diff and scope; use local validation when available and state accurately which checks were run. CI should confirm prepared work, not uncover avoidable syntax mistakes.
- If a check fails, halt interpretation, inspect logs, fix only the diagnostic scope, review the fix, and rerun. Do not treat failed/incomplete output as evidence.
- Sanity-check outputs for complete fixture/variant coverage, correct labels, units and plausible values before analysis.
- Use controlled variable isolation plus confirmation/reversal replication before concluding causality; no diagnostic result authorizes production edits on its own.
- Aim for zero avoidable errors, but do not promise impossibility. Any detected mistake must be transparently reported, contained, corrected and documented before continuing.
- Current text-engine probe remains pending CI #678 verification. No production code edits, merge, or root-cause conclusion.


## Handoff — CI #678 failed; isolate and correct diagnostic imports before retry (2026-11-22)
- Run #678 (`45015823373`) completed failure in Analyze; Test/Build/Upload skipped. Log diagnostics on the new confirmatory probe: invalid URI `package:flutter_test/flutter.dart`, undefined `testWidgets`/`find`, and unresolved RenderParagraph type. The diagnostic test source has the typo in the Flutter test import; expected path is `package:flutter_test/flutter_test.dart`. It also needs an explicit Flutter rendering import for RenderParagraph (`package:flutter/rendering.dart`). The deprecation notice is info-level, not the failing cause.
- This CI failure is a diagnostic-test source mistake only. It is **not evidence** about wrapping, Bidi, or letterSpacing. No tests executed and no geometry output is valid from #678.
- Next: make only the import corrections after verifying against known working Flutter test imports, review the complete diff, run local checks if available before committing, then rerun CI. Do not alter production code or merge PR #27. Root cause remains unconfirmed.


## Update — CI #678 repair and confirmatory probe revalidation (2026-11-22)

- Verified CI Run #678 (45015823373) failed at flutter analyze; Test, Build APK and Upload were skipped. The log identifies a malformed Flutter test import and the missing rendering import for RenderParagraph. This is a diagnostic-source failure, not evidence about Bidi, wrapping, or letter spacing.
- The confirmatory test had been committed under the nested path phase-2/textpainter-parity-isolation/test/engine_poc/, outside Flutter's root test directory. It has been moved to test/engine_poc/letter_spacing_confirmatory_isolation_test.dart; imports now use package:flutter_test/flutter_test.dart and package:flutter/rendering.dart.
- Commit cfa5dcea6fae60d49e1af437a7a61441c0434630 was immediately superseded after read-back exposed escaped Dart interpolation in the generated source. Its run #685 was cancelled; it is not accepted as validated work. Commit 5f135cde35a9f37bd08c45670ecb09023ae5ff59 corrected the interpolation. Run #686 passed Analyze and Test, but its diagnostic baseline still needed methodological correction and its APK build was not used as final evidence.
- A final review found that the baseline's unspecified letterSpacing could inherit the Material DefaultTextStyle value (0.3), making the baseline and letter-spacing variant non-independent. The baseline now explicitly sets letterSpacing: 0.0.
- Latest diagnostic branch head: dd087cc31368571eca78ac5b5e684abffb91506b. CI Run #687 (45017393071) is pending for this exact head. Do not interpret geometry until its Analyze and Test steps pass; require Release APK build and artifact upload to pass before calling CI complete.
- PR #27 remains draft/open/unmerged. Its changed files are limited to two test files: test/engine_poc/production_bidi_wrap_reproduction_test.dart and test/engine_poc/letter_spacing_confirmatory_isolation_test.dart. No production code, template asset, or approved geometry was changed.
- No root cause is established and no production repair is authorized by these diagnostic results. No merge.
- Local Flutter/Dart executables were not available in this execution environment; the CI workflow is the executable validation path. Keep this limitation explicit.


## Live update — Run #687 completed; assertion-strengthened confirmation queued (2026-11-22)

- CI Run #687 / ID 45017393071 completed with overall conclusion SUCCESS on exact head dd087cc31368571eca78ac5b5e684abffb91506b. Analyze, Test, Release APK build and Upload APK all succeeded. Artifact professional-exam-editor-apk, ID 14752880966, size 33,640,929 bytes; uploaded ZIP SHA-256 c0da66a963118834cccb80acda160f6f569c8247291bf95930f72bed853b8725. This is a CI artifact from the diagnostic branch, not a production release or merge.
- Read the full job log and source for the confirmatory probe. The first probe was diagnostic-only (logging, without assertions on effective style or punctuation line assignment), so its green test result alone did not prove the hypothesis.
- Preliminary geometry from that log: T05-02 reports six lines in all three style variants; T05-03 reports five lines in all three. For T05-03, the selected period at offset 55 is on a different wrapped line with letterSpacing 0.3 than with explicit baseline letterSpacing 0.0; the height-only control remains on the baseline line, while the combined letterSpacing+height variant follows the letterSpacing-only line. These are observations from the measured log; do not promote them to a causal conclusion until assertion-backed CI passes.
- Strengthened the confirmatory test with checks for effective letterSpacing and height, expected fixture line counts, and the T05-03 period's line assignment. Added a distinct height=1.4 / letterSpacing=0.0 control so the vertical-height variable is isolated independently.
- Latest PR #27 head is e93cb7ddf85a0ee327861b3d99b77a7d3e7e643d. CI Run #690 / ID 45018702030 is in progress for this exact head. Run #689 for the superseded intermediate head 762eebefcfdb4505d087c26407be532b492d7eef was cancelled by the newer push; do not count it.
- PR #27 remains open, draft and unmerged. Changed files remain limited to diagnostic tests under test/engine_poc/. No production code, template, schema, or approved geometry changed. No merge or production repair authorized.
- Next gate: require Run #690 Analyze and Test success, inspect the actual assertion-backed test logs and expected comparisons, then require Release APK build and artifact upload success. If an assertion fails, halt causal interpretation and fix only the diagnostic probe.


## Handoff — CI #697 failure and mandatory document-first investigation protocol (2026-11-22)

**Verified repository:** `Xhdkxnnd/exam-editor-pro`  
**Active investigation:** PR #27, branch `phase-2/textpainter-parity-isolation`  
**Diagnostic commit checked:** `ba4658d6df62769d3a9fcf50015f075537410524`  
**CI:** [Run #697 / 45023427308](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45023427308)

### CI result and current gate
- The commit fixes the missing closing parenthesis in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`.
- Run #697 completed **FAILURE**. The `verify` job reached `Analyze`, which reported 21 info-level `prefer_interpolation_to_compose_strings` diagnostics in that diagnostic test file and exited with code 1.
- `Test`, `Build APK`, and `Upload APK` were skipped. No word/punctuation geometry output was produced by this run; it is not evidence for or against any rendering hypothesis.
- PR #27 was verified **open, draft, and unmerged**. No production code was changed by the referenced commit.
- **Investigation Stage 1 remains OPEN.** The parenthesis correction is complete, but the CI gate is not. Stages 2 and 3 have preparatory work only; their result analysis has not been completed. Fully closed investigation stages remain **0/8**.

### Mandatory document-first law
1. Before stating the current investigation stage, progress, last verified commit/run, or next action, fetch and read both `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` and `docs/project/PROJECT_AUDIT_REGISTER.md` from the relevant current branch/ref.
2. Treat these two documents as the continuity and detailed-evidence authorities. Chat memory, prior conversation summaries, and recollection are not evidence and must not be used as substitutes.
3. Cross-check their claims against the live repository, PR, commit, workflow run, and job logs whenever the claim concerns current GitHub state or CI.
4. If the documents disagree, or either is stale/inaccessible, stop and reconcile the discrepancy against primary repository evidence before proceeding. Do not silently choose one version.
5. After every material investigation action, update both documents as needed, fetch them back, and verify the recorded change. Record exact commit SHAs, run IDs, conclusions, and what did not execute.
6. Never report a test as passed unless its test step actually ran and passed; never infer geometry from a run that stopped at Analyze.

### Search-boundary rule
The eight investigation stages are the initial structured route, not a closed list of possible causes. The search is bounded by evidence and explicit test objectives, but remains open to new causal factors. Add a stage or sub-stage only when observed evidence exposes an unresolved factor outside the current coverage; define its question, controlled test, and closure criterion. Do not impose a maximum stage count, and do not close the investigation merely because the original eight stages have been traversed. Close only after the root cause is demonstrated and the repair passes the required validation.

### Next action
Correct only the 21 diagnostic-test lint findings, review the complete test-only diff, then obtain a new CI run. Keep production code untouched and PR #27 unmerged. Stage 1 closes only after Analyze and the diagnostic tests pass and the measurement capture is verified.


## Handoff — latest PR CI #698 reconfirmed the Analyze blocker (2026-11-22)

- After recording Run #697, checked the latest pull-request workflow list again. A newer run exists: [Run #698 / ID 45024282370](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45024282370).
- Run #698 is the latest PR-triggered run found for branch `phase-2/textpainter-parity-isolation`. It checked out merge commit `4af197b6f2ddc2b960f2e97e901913605dfb4f27`, merging PR head `2d87d29d72911d944a949aac1e98a85deae1aa66` into base `131ca1e80910ec78d9b758d7cfc7c0a934a0a1ef`.
- Run #698 again failed at `Analyze` with the same 21 info-level `prefer_interpolation_to_compose_strings` findings in `test/engine_poc/question_layout_word_punctuation_offset_parity_test.dart`; `flutter analyze` exited 1. Test, Build APK and Upload APK were skipped.
- Therefore Run #698 supersedes #697 as the latest PR CI checkpoint, but does not close Stage 1. No geometry output exists from either failed run.
- Keep the exact tested commit/run relationship explicit: Run #697 was associated with `ba4658d6df62769d3a9fcf50015f075537410524`; Run #698 is associated with PR head `2d87d29d72911d944a949aac1e98a85deae1aa66`. Do not conflate these SHAs.
- Stage 1 remains OPEN; fully closed stages remain 0/8. The next action is still to remove the diagnostic-file lint findings, review the test-only diff, and rerun CI.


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


## Handoff — Source-level TextPainter configuration mismatch established; continue remaining stages (2026-11-23)

**Current diagnostic reference:** PR #28, branch `diagnostic/letter-spacing-source-capture`, head `712a1d8cc81817abcfd5b5f457e49cd8ee4af680`.  
**CI:** [Run #817 / 45193839027](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45193839027).

- Analyze passed; Test passed (37 tests); APK build passed. Upload APK alone failed because the GitHub Actions artifact storage quota was exhausted. Do not describe this as a code/test/build failure.
- Logged values: DefaultTextStyle `letterSpacing=0.25`, `fontFamily=Arial`, `fontSize=14`, `height=1.43`; RenderParagraph TextSpan `letterSpacing=0.25`, `fontFamily=Arial`, `fontSize=15`, `height=1.45`; QuestionLayout TextPainter source mirror `letterSpacing=null`, `fontFamily=null`, `fontSize=15`, `height=1.45`.
- Source read-back confirms `QuestionLayout.measureHeight()` passes a TextStyle specifying fontSize, lineHeight, fontWeight and fontStyle, with no explicit letterSpacing or fontFamily. The function creates an independent TextPainter; it does not inherit DefaultTextStyle. The question's production Text widget omits those two properties and is rendered under ThemeData that declares Arial; the runtime RenderParagraph capture exposes inherited letterSpacing 0.25 and Arial.
- This proves a measurement/render style-configuration mismatch at source level. The diagnostic mirror is not a direct read of the private TextPainter instance; the constructor source is the proof of its configuration. Do not overstate it as direct runtime inspection or as proof that either property alone is the unique root cause.
- No production source or rendering behavior changed. PR #28 remains open/draft/unmerged.
- APK upload was disabled on main in commit `3a9e3c7f81c9b5bd959000db6bdf7f39c9807058` by adding `if: false` to the Upload APK step in `.github/workflows/flutter-ci.yml`. Keep it disabled until explicitly requested; Analyze, Test and Build APK remain unchanged.

### Eight-stage status
1. **Diagnostic test and CI integrity — CLOSED.** Analyze/Test passed and the intended capture was reconciled with the exact constructor source. Artifact upload failure is storage-only.
2. **Measurement/render parity analysis — IN PROGRESS.** Style mismatch established; remaining parity inputs still need review.
3. **Word-wrap and punctuation analysis — PARTIALLY ESTABLISHED.** Preserve the prior controlled letterSpacing results for their exact fixtures; do not rerun those probes. General punctuation behavior remains open.
4. **Fonts and text-style configuration — IN PROGRESS.** Arial/letterSpacing mismatch established; fontFamily's independent causal contribution is not isolated.
5. **Dimensions, available width, and constraints — OPEN.** Reconcile the previously recorded 441 measurement width against approximately 437 rendered content width.
6. **Arabic/mixed-direction behavior — OPEN.** Keep BiDi punctuation/neutral resolution separate from the measurement-style finding.
7. **Root-cause isolation and proof — OPEN.** No unique root cause has been demonstrated for all symptoms.
8. **Repair validation and regression testing — NOT STARTED.** No production repair authorized or made.

**Closed stages: 1/8.** Continue from the remaining independent inputs and width/constraint audit. Do not rerun the 37-test suite or prior letterSpacing experiments. Do not modify production code, merge PR #28, or re-enable artifact upload without an explicit need/request.


### Repository-wide branch check and next distinct input (2026-11-23)
- Enumerated all 32 repository branches and inspected the relevant `question_layout.dart` and `exam_editor_page.dart` files where present. No inspected QuestionLayout variant explicitly supplies `letterSpacing` or `fontFamily`; the active main, diagnostic and Phase-2 branches share the same current source blobs. Older variants use hard-coded RTL/right alignment; several legacy/template branches do not contain this measurement module and are not the active path.
- This is a focused cross-branch audit of the two relevant production files, not a line-by-line audit of every unrelated historical file.
- The next unresolved independent input is width: measurement receives 441 page units; rendering has 475 Positioned width less 10 units of outer Container padding and 28 units of inner question Padding, leaving 437 page units. The 4-unit difference is multiplied by the same page scale in both paths.
- Next: resolve width/constraint parity using the current layout tree and existing evidence. Do not repeat letterSpacing probes or the 37-test suite. If a new experiment is necessary, isolate width alone in a narrowly scoped diagnostic; no production behavior changes.


### Evidence qualification (2026-11-23)
The PR #28 diagnostic RenderParagraph was mounted under a production-equivalent `MaterialApp(locale: en_US, ThemeData(fontFamily: Arial)` and `Scaffold`; it did not instantiate the complete `ExamEditorPage` or read that page's actual RenderParagraph. Therefore the captured `letterSpacing=0.25` / `fontFamily=Arial` is an equivalent-context runtime sample. The exact `QuestionLayout.measureHeight()` TextStyle configuration is established by reading its constructor source and matching the source mirror; the private local TextPainter instance itself was not read at runtime. Preserve these evidence boundaries in all conclusions.


---

## Handoff — source-level parity proof and width discrepancy recorded (2026-11-23)

- The detailed audit register now records the source-level proof that `QuestionLayout.measureHeight()` constructs its `TextPainter` with a `TextStyle` that omits `letterSpacing` and `fontFamily`. The source-level mirror matches that constructor. The private local painter was not directly inspected at runtime.
- The diagnostic `RenderParagraph` value `letterSpacing=0.25` / `fontFamily=Arial` came from a production-equivalent `MaterialApp`/ `Scaffold` sample, not the full `ExamEditorPage`. Keep this qualification explicit.
- The source trace also establishes the width discrepancy: measurement receives 441 page units; the rendered Text content receives 437 page units after 5-unit outer padding on both sides and 14-unit inner padding on both sides within a 475-unit question element. This is a verified source geometry difference; its independent effect on wrapping/height is not yet demonstrated.
- Current stage disposition: **1 closed / 8**; Stage 2 in progress; Stage 3 partially established; Stage 4 in progress; Stage 5 partially established; Stage 6 open; Stage 7 open; Stage 8 not started. See Section 33 of `PROJECT_AUDIT_REGISTER.md` for the evidence and exact boundaries.
- No production code or rendering behavior changed. Do not repeat the 37-test suite or prior letterSpacing experiments. Do not merge PR #28 or make a production repair based on these findings alone.
- APK artifact upload remains disabled on `main` (commit `3a9e3c7f81c9b5bd959000db6bdf7f39c9807058`). Keep it disabled until an APK artifact is explicitly requested.
- Next: resolve the 441/437 width effect from existing source/layout evidence; only if necessary, run a width-only diagnostic in test code with every other input held constant. Continue the Arabic/mixed-direction punctuation investigation as a separate track. Root cause remains unconfirmed.


## Project plan update — License Center (2026-11-23)

The user's approved model and the planned implementation route are now recorded in ADR-001 and the Phase 2/Phase 3 architecture roadmaps on branch `phase-2-engine-map`.

### Exact phase sequence
**Phase 1 closed → Phase 2 seven engines/shared systems → Phase 2.5 scope consolidation/exit → Monetization-Ready Architecture checkpoint → Phase 3.**

The monetization checkpoint is architecture-only and is the final gate immediately before Phase 3. The License Center's actual implementation belongs to a distinct Phase 3 commercialization work package; it does not become a fourth phase and does not replace legacy parity/teacher acceptance.

### Approved model
- Trial only by administrator-issued one-time code; configurable duration; expiry enters read-only mode.
- Base purchased once, permanent and non-expiring.
- Pro optional monthly/annual; expiry returns to Base.
- Device maximum configured per license; controlled transfer.
- Direct APK; local/manual payment confirmed by administration.
- One mobile-first Arabic RTL web dashboard; no second Android admin app.
- Initial MVP estimate: 7–10 working days after prerequisites; not a guarantee.
- Zero-cost pilot target: GitHub + Cloudflare Pages + Workers + Supabase Free. No billing method or paid upgrade. Verify current free-tier limits and inactivity behavior; no permanent-free guarantee.

### Current continuation
1. Continue the active Phase 2 work and its open evidence gates; do not begin License Center implementation.
2. Close Phase 2 formally.
3. Complete Phase 2.5 scope/exit review.
4. Review and sign off ADR-001 at the mandatory pre-Phase-3 checkpoint.
5. Open Phase 3 and schedule the License Center work package alongside, but not instead of, core feature/parity acceptance.

No application code, tests, dependencies, backend, dashboard, payment integration, or hosting deployment was changed by this documentation update.


## Decision update — permanent release control and extendable free pilot (2026-11-24)

**Owner-approved decisions; this update supersedes any earlier conflicting schedule or phase-placement note in this handoff.**

1. **Permanent release invariant:** No Exam Editor Pro version may be distributed unless it contains a reliable, tested mechanism for the owner to retain remote release control and direct users to a valid update. This applies to every release, not only the first pilot.
2. **Phase 2 prerequisite:** Deliver the minimum Remote Release & Update Gate before the first public APK: stable owner-controlled HTTPS policy endpoint, remotely managed latest/minimum version, optional/mandatory policy, in-app download flow, APK digest/signature/package validation, Android installer handoff, and offline/failure recovery tests. This is not the full License Center.
3. **Free pilot:** After the release gate and applicable release acceptance pass, distribute the APK directly outside Google Play as a free pilot with full editing access and no subscription or activation-code requirement. Target approximately 30 days; the owner may extend it. There is no automatic expiry or mandatory 30-day shutdown.
4. **Dashboard timing:** The former 7–10-working-day target is withdrawn. It is not a deadline or release condition. Build the complete mobile-first Arabic RTL administration dashboard and License Center during the free pilot.
5. **Commercial activation:** Do not enable paid access until the dashboard, licensing, security, data protection, release management, legacy parity, and teacher-workflow acceptance pass a separate commercial-readiness gate and the owner authorizes activation.
6. **Control ownership:** Cloudflare/Supabase accounts, domain/control endpoint, APK hosting, Android package identity, and signing-key backup must remain under the owner's control. Temporary provider-console operation is acceptable before the dashboard exists; never embed administrative secrets in the APK.
7. **Android limitation:** In-app update means the app discovers and downloads the APK, verifies it, then invokes Android's official installer. Silent installation or bypassing Android consent is not promised. Keep package name and signing identity stable and increment versionCode.
8. **Offline limitation:** A disconnected device cannot receive a new remote command. Use the last trusted cached policy with a defined freshness/grace rule; a network failure alone must not corrupt data or arbitrarily lock the editor.
9. **Data invariant:** Release-control failure, update failure, cancellation, or license state must never delete or corrupt local exam data.

**Authoritative architecture records:**
- `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` — permanent release invariant and detailed release/update requirements.
- `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` — updated free-pilot/commercialization timing and License Center placement.

**Phase status remains unchanged:** Phase 1 CLOSED; Phase 2 OPEN / ACTIVE; Phase 2.5 remains a required scope/exit gate; Phase 3 NOT STARTED / DEFERRED. This documentation update does not claim that the release-control service, updater, dashboard, or licensing system has been implemented. No application source, tests, dependencies, deployment, billing, branch, PR, or issue was changed.


## Update — Phase 2 roadmap reviewed; Phase 2.5 and Phase 3 roadmaps separated (2026-11-24)

- The user supplied the detailed proposed Phase 2 execution map. The working chat roadmap is being revised to distinguish minimum production E1 from research/contracts/PoCs for E2–E7, while retaining shared-system, PDF/Print, WebView, Level 1, future-feature preparation, evidence, and release-gate requirements.
- Confirmed engine naming from the research map: E1 = Page & Canvas; E2 = Text; E3 = Mathematics & Matrix; E4 = Geometry; E5 = Chemistry; E6 = Assets; E7 = Exam & Question. Do not label E1 as Text.
- Created docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md on main. It defines Phase 2.5 as a post-Phase-2 consolidation/exit review and mandatory pre-Phase-3 Monetization-Ready Architecture checkpoint; it does not authorize feature implementation.
- Created docs/architecture/PHASE-3_EXECUTION_ROADMAP.md on main. It consolidates production E1–E7, shared systems, independent PDF/Print, teacher features, YouTube Source 01/02/03 implementation, Level 2 legacy parity, and the full administration dashboard/License Center during the free pilot.
- The GRADING_AND_MULTI_PAGE_TOTAL / Issue #22 package retains its previously recorded owner-notification trigger; it is not automatically scheduled by this roadmap.
- The minimum Remote Release & Update Gate remains a Phase 2 prerequisite before the first public APK under ADR-002. The free pilot remains full-access and free, approximately 30 days as a planning target and extendable by the owner; paid activation remains separately gated and requires explicit owner approval.
- These are documentation changes only. No application source, template asset, dependency, CI workflow, branch ref, PR, or issue was changed. No CI or runtime test was run.


## Owner-approved Phase 2 baseline and formal scope amendment (2026-11-24)

**Status: APPROVED — controlling project decision.** The detailed Phase 2 execution roadmap on branch `phase-2-engine-map`, `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`, is the binding reference for Phase 2 execution. The owner has explicitly directed that the project must remain on that roadmap through Phase 2 closure. No departure, reordering, scope expansion/reduction, replacement, or acceptance-criteria change is permitted without the owner's explicit prior authorization. Newly discovered developments may be recorded as proposals, but must not alter execution until approved.

### Formal Phase 2 scope amendment

- **E1 — Page & Canvas:** Phase 2 must implement, integrate, test, and accept the minimum real E1 foundation defined in the controlling roadmap. E1 is not research-only in Phase 2. This minimum is not full E1 completion.
- **E2 — Text; E3 — Mathematics & Matrix; E4 — Geometry; E5 — Chemistry; E6 — Assets; E7 — Exam & Question:** Phase 2 covers only the roadmap-defined research, architecture/contracts, bounded PoCs, test specifications and evidence. Their **full production implementations remain assigned to Phase 3**.
- **PDF & Print and shared systems:** retain their Phase 2 research, contracts, integration preparation and evidence requirements as explicitly stated in the roadmap; PDF & Print is not an eighth engine.
- **Remote Release & Update Gate:** remains a separate early Phase 2 shared-system workstream and a hard prerequisite before the first public APK. It does not replace E1 acceptance or establish public-release readiness by itself.

The detailed minimum E1 acceptance criteria, fixed work sequence, evidence requirements, change-control rule and Phase 2 closure gate are defined by the controlling roadmap. This handoff entry records the approved boundary; it does not claim that E1 implementation, tests, release infrastructure, or Phase 2 closure have occurred.

### Phase status

Phase 1 remains CLOSED. Phase 2 remains OPEN / ACTIVE and must be executed strictly against the approved roadmap. Phase 3 remains NOT STARTED; its full E1–E7 implementation roadmap must treat the accepted Phase 2 minimum E1 as a foundation, not as completed production E1. This amendment is documentation and governance only; it does not authorize code changes, CI runs, merges, releases, or feature implementation beyond the separately approved work instructions.


## Owner instruction — repository authority and Phase 2 roadmap migration (2026-11-25)

**Effective operating authority:**
- Active and sole working repository: `mmnmmn3232-stack/exam-editor-pro-build`, branch `main`.
- Reference/backup repository only: `Xhdkxnnd/exam-editor-pro`. Do not perform ongoing project work there. Consult it only when a required file, decision, or historical evidence is missing from the active repository.
- The approved Phase 2 roadmap has been copied verbatim into the active repository at `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`.
- Source: old repository, branch `phase-2-engine-map`; source blob SHA: `97bf95cf1b88a28fbef06c2214145a348a54e0e3`.
- Active copy: new repository, branch `main`; verified blob SHA: `97bf95cf1b88a28fbef06c2214145a348a54e0e3`. The source and destination contents were compared and match exactly (41,341 characters; 396 lines).
- The copied roadmap remains the binding Phase 2 execution baseline. Its content, order, scope and acceptance criteria were not changed during migration.
- This repository-authority update and roadmap copy do not authorize implementation, CI execution, merges, releases, or changes to the approved roadmap.


## Zoom — الإصلاح الأول: تمركز الورقة في العرض الافتراضي (2026-12-06)

- النطاق: تمركز الورقة أفقيًا وعموديًا داخل مساحة العرض المتاحة عند دخول وضع Zoom، قبل أي تكبير.
- التشخيص: كان عارض `InteractiveViewer` يستخدم طفلًا غير مقيّد (`constrained: false`) مع مصفوفة تحويل ابتدائية بهوية كاملة؛ قيمة `alignment: Alignment.center` وحدها لم تنقل الورقة إلى مركز مساحة العرض.
- التنفيذ: أضيفت تهيئة أولية مؤجلة لما بعد أول إطار عرض، تحسب إزاحة مركزية من قياسات `LayoutBuilder` الفعلية وأبعاد الورقة بعد معامل العرض الحالي، ثم تضبط `TransformationController` بإزاحة انتقال فقط.
- ما لم يتغير: أبعاد الورقة، معامل العرض الافتراضي، `constrained: false`، حدود الحركة، منطق السحب والتكبير، أزرار الرجوع، وإخراج PDF.
- Commit التنفيذ: `d910882a151136b4ded4088a3d6031795f8e1b21` — `Center paper in the default zoom viewport`.
- الحالة: التعديل مرفوع إلى الفرع الحالي؛ فحص GitHub Actions والاختبار على الهاتف لم يُحسما بعد. لا يُعد الإصلاح مقبولًا نهائيًا قبل التحقق البصري على الهاتف.
- فصل النطاق: هذه المعالجة تخص المشكلة الأولى فقط. لا تفتح ملف الهزة ولا تعالج قيود السحب أو الرجوع أو أشرطة النظام.


## Zoom — الإصلاح الثاني: الوصول إلى كامل الورقة بعد التكبير (2026-12-06)

- النطاق: معالجة حدود حركة الورقة داخل `InteractiveViewer` بعد التكبير، مع إبقاء السحب بإصبع واحدة مشروطًا بالتكبير كما هو.
- التشخيص من الكود: كانت `boundaryMargin` ثابتة بمقدار 120 بكسل منطقي في كل الجهات، بغض النظر عن أبعاد نافذة العرض؛ وهذا يضع حدًا ثابتًا لحركة الطفل ولا يتكيف مع مساحة العرض الفعلية.
- التنفيذ: استبدال الهامش الثابت بهامش ديناميكي يساوي أبعاد نافذة العرض أفقيًا وعموديًا، بما يوسع مجال الحركة ويسمح بإحضار الأطراف العليا والسفلى إلى مجال الرؤية بعد التكبير.
- ما لم يتغير: آلية التكبير، عتبة تفعيل السحب، مقياس العرض الافتراضي، التمركز الأولي المنفذ في الإصلاح الأول، التبويبات، زر العودة، وPDF.
- Commit التنفيذ: `1b0dbc9f06fde55cd51fbc717bf637f884cb45b6` — `Allow full paper navigation after zooming`.
- الحالة: التعديل مرفوع إلى الفرع الحالي؛ نجاح CI والاختبار على الهاتف غير مثبتين بعد. يلزم اختبار عملي للتأكد من إمكانية الوصول إلى أعلى الورقة وأسفلها والجانبين دون فقدان الورقة خارج مجال الرؤية.
- فصل النطاق: هذه المعالجة تخص المشكلة الثانية فقط؛ لا تفتح ملف الهزة ولا تعالج الرجوع أو أشرطة النظام.


## Zoom — الإصلاح الثالث: اعتراض الرجوع وإخفاء أشرطة النظام (2026-12-06)

- النطاق: أثناء وضع Zoom فقط، تعترض الصفحة ضغطة الرجوع الخاصة بنظام Android وتخرج من Zoom إلى المحرر دون مغادرة صفحة المحرر؛ خارج Zoom يبقى سلوك الرجوع الأصلي.
- التنفيذ: إحاطة صفحة المحرر بـ `PopScope` مع `canPop: !_zoomMode`. عند محاولة الرجوع التي لم ينفذها النظام بسبب وضع Zoom، يُستدعى `_exitZoomMode()`.
- أشرطة النظام: عند دخول Zoom يُفعّل `SystemUiMode.immersiveSticky` لإخفاء شريط الحالة وشريط التنقل مع السماح للنظام بإظهارهما مؤقتًا بإيماءة الحافة ثم إخفائهما تلقائيًا. عند الخروج يُعاد `SystemUiMode.edgeToEdge`.
- ما لم يتغير: تمركز الورقة، حدود الحركة، مقياس التكبير، سلوك السحب، محتوى الورقة، التبويبات، وتصدير PDF.
- Commit التنفيذ: `d8d05705bcce31dad756a9e130d676c1f2f69331` — `Handle Android back and immersive system bars in zoom mode`.
- الحالة: التعديل مرفوع على الفرع الحالي. لم يُتحقق بعد من CI أو APK أو الاختبار على الهاتف؛ ولا تُعد المشكلة مقبولة قبل اختبار الرجوع، إيماءات إظهار أشرطة النظام، والعودة إلى المحرر على الجهاز.
- ملاحظة منصة: وضع Android الغامر اللاصق يسمح للنظام بإظهار أشرطة النظام مؤقتًا عند إيماءة الحافة؛ لا يضمن منع ظهورها مطلقًا.


## Editor toolbar width correction — Zoom / Return (2026-12-06)

- Normal editor toolbar: changed the width ratio from equal thirds to 4:2:4 (question management : Zoom : paper formatting), preserving the three-button order and existing toolbar height.
- The Zoom button now occupies 20% of the available button-row width; the two Arabic action buttons each receive 40%. Button labels are constrained to one line.
- Zoom mode: the centered Return button is constrained to the same 20% width as the normal Zoom capsule instead of stretching across the screen.
- Application source commit: `cb067875fb7768a282388b73b0924dfb6a40dcb8`.
- Validation status: source update committed; CI/APK and physical-device verification are not yet confirmed. This is a layout-only change; no editor action, zoom transform, paper content, or PDF behavior was intentionally changed.


## Zoom — نتائج الاختبار الميداني وإغلاق البنود (2026-12-06)

**مغلقة بناءً على تأكيد المستخدم بعد الاختبار على الهاتف:**
- **ZOOM-01 — تمركز الورقة:** نجاح التوسيط الأفقي والعمودي عند دخول وضع Zoom؛ أُغلق.
- **ZOOM-03 — اعتراض زر الرجوع:** الرجوع أثناء Zoom يعيد المحرر إلى وضعه الطبيعي دون مغادرة صفحة المحرر؛ أُغلق.
- **ZOOM-04 — أشرطة النظام:** إخفاء شريط الحالة وشريط التنقل أثناء Zoom، مع ظهورهما المؤقت بإيماءة السحب ثم اختفائهما مجددًا؛ أُغلق.
- **TOOLBAR-LABELS — تسميات الأزرار:** بقاء «إدارة الأسئلة» و«تنسيق الورقة» في سطر واحد؛ أُغلق.

**تبقى مفتوحة ولا يجوز اعتبارها مقبولة:**
- **ZOOM-02 — التنقل داخل الورقة بعد التكبير:** الوصول إلى كامل الورقة، بما في ذلك الجزء الأعلى؛ لم يؤكد المستخدم نجاحه.
- **ZOOM-RETURN-WIDTH — عرض زر عودة:** مطابقة عرضه لكبسولة Zoom الأصلية دون تمدد؛ لم يؤكد المستخدم نجاحه.
- **TOOLBAR-WIDTH-RATIO — توزيع عرض الشريط:** تصغير كبسولة Zoom ومنح المساحة الإضافية للزرين الجانبيين؛ لم يؤكد المستخدم نجاح التوزيع البصري النهائي، رغم إغلاق شرط بقاء التسميات في سطر واحد.

هذا الإغلاق مبني على الاختبار الميداني الذي أبلغ عنه المستخدم، ولا يعني إغلاق بقية عناصر Zoom أو اعتمادها. تظل البنود المفتوحة قيد الإصلاح والتحقق على الهاتف.


## Production image-delay repair — handoff status (2026-12-14)

**ACCEPTED — production device verification passed.**

- Working repository: `mmnmmn3232-stack/exam-editor-pro-build`.
- Repair branch: `fix/static-image-delay-route-snapshotting`.
- Accepted commit: `1c2373dabeb57543b38cedb52419a39f00af8610`.
- CI: Flutter CI #1958 succeeded, including analysis, tests, release APK build, and artifact upload: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/49348162569
- APK artifact: `16789535494`; SHA-256 `4649a86e0920b733f17a52cae88c6f7aa37804101bb71cabc5e2bb72a3c38287`.
- The user confirmed that testing the production APK on the phone succeeded. The production acceptance gate is closed.
- Approved reference baseline remains Run #1928 on `feature/purple-template-programmatic`; this repair acceptance does not imply a merge or baseline replacement.

**Image decisions:** restore the two home-screen artwork images (light and dark) only after focused regression checks. Do not restore the former static editor-template image; retain the accepted programmatic template.

**Remaining follow-up:** document/enforce safe route-transition behavior for future image-bearing routes and add regression coverage so future images (including question-field images) do not reintroduce the delay. This future-proofing work remains open and must not be described as already implemented.
