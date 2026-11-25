# Project Handoff & Audit Register — Exam Editor Pro

**Snapshot date:** 2026-11-20  
**Repository:** `Xhdkxnnd/exam-editor-pro`  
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

### Phase 2 — Seven engines and ten review steps
This is the current project phase. The authoritative research and review materials were found on branch `phase-2-engine-map`, not on `main`.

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

### Phase 3 — Legacy feature parity
Not started. Branch `rebuild/feature-parity-audit` relates to this later phase. Do not repeat the legacy feature inventory or implement Phase 3 work while closing Phase 2.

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


## Mandatory checkpoint scheduled: Monetization-Ready Architecture
- **When:** After Phase 2 closure, immediately before Phase 3 begins.
- **Blocker:** Phase 3 cannot begin until this checkpoint is completed, documented, and incorporated into the roadmap.
- **Purpose:** Prepare the architecture for future subscriptions, digital licenses/one-time activation codes, device-bound validity, expiry/revocation/replacement, rewarded ads, centralized entitlements, and payment/admin integration without implementing monetization now.
- **Must protect:** free/base editing and user data remain intact after Pro/license expiry; editing and saving must not depend on ads; offline behavior, backups, storage, migration, and the seven engines are reviewed for compatibility.
- **Checkpoint deliverables:** architecture decision record + updated roadmap + defined interfaces/data boundaries/security and offline policy + explicit deferred implementation list.
- **Not in this checkpoint:** ad SDK, payment provider, subscription UI, backend, license issuance/admin dashboard, or monetized feature implementation.
- **Status:** SCHEDULED / MANDATORY GATE. Phase 2 continues as planned; do not start Phase 3 before this checkpoint is closed.


---

## 17. Current root-cause investigation checkpoint — 2026-11-22

This checkpoint supersedes earlier pending-status notes about the TextPainter/RenderParagraph width and font experiments. It records evidence only; it does not authorize production changes or a merge.

### Scope and protected working state

- Repository: `Xhdkxnnd/exam-editor-pro`.
- Investigation PR: #27, open/unmerged.
- Investigation branch: `phase-2/textpainter-parity-isolation`.
- Current tested head: `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`.
- All diagnostic work and this documentation update remain on the investigation branch.
- **No production source change; no merge to `main`.** Keep both restrictions in force.

### Verified evidence

1. Run #716 — [CI 45046029139](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45046029139): CI passed for the diagnostic factorial comparison. Arial versus omitted font family did not show a clear independent effect in the tested matrix. Width 437 improved parity compared with 441, but the earlier test still showed residual differences; neither factor was accepted as root cause.
2. Run #719 — [CI 45048548573](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45048548573): Analyze, Test, APK build and artifact upload passed; 71 tests passed. The width-only isolation test reported zero horizontal, vertical and shape differences (and zero maxDx/maxDy) at width 437 for T05-02 and T05-03 at font sizes 15 and 18. Wider candidates retained differences. This result is scoped to that isolation test and does not replace the production-provenance reproduction.
3. Production source inspection of `lib/features/editor/exam_editor_page.dart` established the width arithmetic:
   - Question element width = 475.
   - Measurement path subtracts 34, producing width 441 for `QuestionLayout.measureHeight()`.
   - Render path subtracts outer horizontal padding 5 + 5 and inner question padding 14 + 14, producing actual `RenderParagraph` width 437.
   - The source-level measurement/render discrepancy is therefore 4 logical units.
   - This is a confirmed width-provenance mismatch, **not yet a confirmed complete root cause** for all word, punctuation, or vertical differences.
4. Diagnostic test `test/engine_poc/question_layout_width_provenance_test.dart` was added in commit `405367116efec7b9fd335e6d122ba33fd096c5ad`, with width arithmetic corrected in `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`. It reconstructs the production-like widget padding chain, reads the actual RenderParagraph maxWidth, checks measurement 441 versus render 437, and compares candidates 441 and 437 against a RenderParagraph-derived positive control. It is test-only; no production file is modified.

### Latest CI execution — pending

- Run #720: [45050333340](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45050333340).
- Branch: `phase-2/textpainter-parity-isolation`.
- Head SHA: `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`.
- Event: `workflow_dispatch`.
- Last observed status: `in_progress`; Flutter setup was still running. Analyze, Test and APK build had not started at the last check.
- Do not record the provenance test as passed or failed until the run completes and its logs are inspected.

### Eight-stage investigation status

| Stage | Status |
|---|---|
| 1. Diagnostic tooling and test integrity | Closed on previously recorded CI evidence |
| 2. Measurement/render parity | In progress; 441-versus-437 mismatch established, provenance CI pending |
| 3. Word wrapping and punctuation analysis | In progress; width-only test matched at 437 in named fixtures, full provenance result and residual-difference analysis pending |
| 4. Fonts and text configuration | Not started as a separate isolation stage; no font root cause established |
| 5. Dimensions, padding and constraints | Source-level 4-unit discrepancy verified; provenance test pending |
| 6. Arabic/mixed-direction behavior | Not started |
| 7. Root-cause isolation and proof | Not started; no accepted root cause |
| 8. Final verification and regression | Not started |

Only Stage 1 is fully closed. Do not count an authored test, a source-level arithmetic finding, or a partial parity result as closure of another stage.

### Next action

After Run #720 completes, inspect Analyze and Test results and extract every `production-width-candidate` result for T05-02/T05-03 at font sizes 15/18. Verify actual render constraint 437, measurement argument 441, positive-control parity, repeatability, and all line/height/probe/box deltas for candidate widths 441 and 437. If 437 removes the differences in this production-mirroring test, repeat the width factor alone before assigning causality. If differences remain, continue isolating other factors. No production patch or merge is permitted during this investigation.


## 18. Run #720 result and revised investigation direction — 2026-11-22

- [Run #720](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45050333340) completed successfully on the investigation branch at `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`. Analyze, Test, Build APK and Upload APK passed; 75 tests passed.
- The provenance test confirmed render width 437, measurement argument 441 and a 4-unit gap in all four cases. Its positive control and repeatability checks passed.
- Comparing candidate width 441 to 437 reduced horizontal differences only partially; vertical differences persisted in every case. Exact metrics:

| Fixture / font | Horizontal diffs 441 → 437 | Vertical diffs (both) | maxDx 441 → 437 | maxDy (both) |
|---|---:|---:|---:|---:|
| T05-02 / 15 | 29 → 14 | 29 | 10.250 → 6.250 | 1.688 |
| T05-02 / 18 | 29 → 13 | 29 | 9.500 → 5.500 | 2.025 |
| T05-03 / 15 | 36 → 32 | 36 | 416.250 → 420.250 | 20.313 |
| T05-03 / 18 | 37 → 32 | 37 | 7.000 → 3.000 | 2.025 |

Line counts and height deltas did not change; shapeDiffs was zero. The very large T05-03/font-15 maxDx occurs in a mixed-direction/reflow probe and is not a simple 4-unit displacement.

**Disposition:** width mismatch is verified, and changing width alone improves some horizontal measures, but does not establish parity and is not sufficient to explain the remaining vertical and horizontal differences. The effective RenderParagraph style includes inherited properties (including Arial and letterSpacing 0.3) that the standalone production-like TextPainter style does not explicitly mirror. This is the next isolation lead only; it is not a causal finding. Earlier Arial-only comparison did not establish Arial as the cause.

**Next:** hold width at 437; obtain the effective RenderParagraph style and isolate inherited text-style fields one at a time (start with letterSpacing and other fields confirmed by logs). Keep a positive control, repeat each candidate, and do not change production code. Root cause remains UNCONFIRMED.

The eight-stage statuses are unchanged except that the provenance CI evidence for Stages 2/3/5 is now complete: those stages remain open because parity was not achieved. Stages 4 (text style) is now the next active isolation target. No production source change and no merge to `main`.


## 19. Fixed-width inherited TextStyle isolation — handoff update (2026-11-22)

The next diagnostic is prepared on `phase-2/textpainter-parity-isolation`:

- Test: `test/engine_poc/question_layout_inherited_style_isolation_test.dart`.
- Current test head before this documentation update: `a90101c52a38dbce5f29a1ead0919e4115737043`.
- Width is held constant at **437** across every candidate.
- Test matrix: T05-02 and T05-03 × font sizes 15 and 18.
- Candidate variables are changed one at a time: fontFamily, letterSpacing, textBaseline, and leadingDistribution, against the unaugmented production-like TextStyle baseline.
- A RenderParagraph-derived exact-config positive control is checked for every word/punctuation probe. Each candidate is executed twice and its box geometry is compared for repeatability. Logs report probe, horizontal, vertical, shape, line-count, and height deltas.
- Prior factorial evidence showed that adding Arial alone did not change the candidate geometry at widths 441 or 437. The new fixed-width test rechecks fontFamily as a control while giving first-class isolation to letterSpacing and the other effective style fields.

**CI status: pending.** Run #720 (75 tests passed) is on older commit `032cdc5bf33ec43e722494bdd68a955d7ff9f4ee`; it does not include or validate this newly added test. No workflow run for head `a90101c52a38dbce5f29a1ead0919e4115737043` is present yet. Dispatch Flutter CI for the current PR head, then inspect Analyze/Test and the `style-isolation-result` records before any interpretation.

Eight-stage status: Stage 4 (text-style isolation) is the active investigation target. Stages 2 and 3 remain open; width 437 did not achieve parity in the production-mirroring test. Stage 7 remains open and root cause is **UNCONFIRMED**.

No production source changes. No merge to `main`. PR #27 remains open and unmerged.


## 20. Run #721 failure and harness correction — 2026-11-22

- [Run #721](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45052277021) checked out `71db853d1fc4977023c6ae982b1962612b062868` on the investigation branch.
- Flutter setup, project scaffold generation, Android API 36 configuration and dependency resolution succeeded. **Analyze failed** with two related argument errors at line 256 in `question_layout_inherited_style_isolation_test.dart`: the second painter invocation retained an obsolete extra `fontSize` argument.
- Test, Build APK and Upload APK were skipped. No style candidate was run and no layout evidence was produced.
- Corrected the duplicate invocation in commit `17bce727473815dfbf71cc7bb7899e8bf79e6c24`; both repeated painters now receive the same candidate style and signature. Awaiting a new CI run to validate the correction and execute the diagnostics.
- This is a test-harness compile/analyzer issue, not a production defect and not a root-cause finding. Root cause remains **UNCONFIRMED**. No production source changes; no merge to `main`; PR #27 remains open and unmerged.


## Run #722 — inherited TextStyle isolation executed (2026-11-22)

- [Run #722](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45053564261) completed successfully on `phase-2/textpainter-parity-isolation`, head `7c494ead3f4066f020658b2876029588774acc2a`.
- Analyze, Test, APK build and artifact upload passed; **79 tests passed**.
- The corrected `question_layout_inherited_style_isolation_test.dart` ran all four cases (T05-02/T05-03 × font 15/18). The exact RenderParagraph positive control passed for every word/punctuation probe. Two independently created painters per candidate passed repeatability checks at 0.001 tolerance.
- Logged effective RenderParagraph style: Arial, `letterSpacing=0.25`, alphabetic text baseline, `leadingDistribution=even`, `height=1.45`; width fixed at 437.
- **Results:**
  - Baseline and `fontFamily_only` and `textBaseline_only` were identical in all four cases.
  - `letterSpacing_only` removed all horizontal differences (0 horizontal diffs, maxDx 0.000) in all four cases, but retained vertical differences: 29, 29, 36 and 37 respectively. Probe differences remained 28/28 or 29/29.
  - `leadingDistribution_only` removed vertical differences for both font-18 cases (0 vertical diffs, maxDy 0.000). At T05-02/font-15 it retained 29 vertical differences; at T05-03/font-15 it retained 7 and maxDy was 22.000. It did not remove horizontal differences.
  - No candidate achieved full parity. Line counts and height deltas remained unchanged; shapeDiffs was 0.
- **Interpretation:** effective letter spacing is a strong candidate for the horizontal component only; leading distribution may affect vertical geometry in a font-size/fixture-dependent way. Neither is established as the complete production root cause. Arial and alphabetic baseline showed no independent effect in this test.
- This supersedes the Run #721 pending-CI note: Run #721's analyzer failure was fixed, and Run #722 successfully validated and executed the diagnostic test. Run #721 itself remains a harness failure, not layout evidence.
- Eight-stage status: Stage 1 closed; Stage 4 active but open; Stages 2 and 3 open; Stage 7 open with root cause **UNCONFIRMED**; Stage 8 not started. Other stage states remain as recorded in the investigation plan.
- Next: run a separate confirmatory test of `letterSpacing=0.25` alone in the production-mirroring path at width 437; inspect residual vertical differences and the extreme T05-03/font-15 probe independently. Do not combine factors until each is tested alone.
- **No production source changes. No merge to `main`. PR #27 remains open and unmerged.**


## 21. Production-mirroring letterSpacing confirmation — test prepared (2026-11-22)

- New test: `test/engine_poc/question_layout_letter_spacing_confirmation_test.dart`.
- Creation commit `a69f40e3ef0e3d9e1ad796da3be02dfeb2f60bc7`; package import correction commit `5f2d958944e75c5cf74aee635743542121c08602`.
- Fixed actual RenderParagraph width at **437** by reconstructing the production width chain: 475 - 10 outer padding - 28 inner question padding.
- The baseline reconstructs the TextPainter configuration used by `QuestionLayout.measureHeight`; the only candidate change is the effective inherited `letterSpacing=0.25`. T05-02/T05-03 are tested at font sizes 15 and 18.
- The test checks RenderParagraph positive-control parity, validates the reconstructed baseline height against the production helper, and repeats both baseline and candidate box geometry. It logs horizontal and vertical differences separately, plus probe/shape counts, max deltas, line counts and height delta.
- The vertical investigation is deliberately not mixed into this run: vertical metrics are observed as residuals, but no leadingDistribution/textBaseline/height setting is changed.
- **CI validation pending** for the corrected head. Do not interpret results until Analyze and Test pass and all four baseline/candidate log pairs are reviewed.
- No production file changed. No merge to `main`. PR #27 remains open and unmerged. Root cause remains **UNCONFIRMED**.


## 22. Input-provenance diagnostic prepared — 2026-11-22

- Added `test/engine_poc/question_layout_input_provenance_test.dart` on `phase-2/textpainter-parity-isolation`; initial commit `e780627f87d0f001a04240878457b600c2d69bc9`; width-provenance correction `9ed685166b4f62533cbb1f472a86aa1da545fe5f`.
- This test precedes and blocks the separate letterSpacing confirmation experiment.
- Four cases: T05-02/T05-03 at font sizes 15/18. Distinct production widths are retained: the helper receives `_questionWidth - 34` = 441, while the RenderParagraph receives 475 - 10 outer padding - 28 question padding = 437.
- Captures source text vs RenderParagraph text equality and Unicode code points; compares the TextStyle created by the current QuestionLayout measurement path with the effective RenderParagraph root style; records layout configuration and width constraints.
- Compares the current production measurement painter against the live RenderParagraph, while a second TextPainter rebuilt from RenderParagraph inputs acts as a positive control. It records line counts, heights, horizontal/vertical box deltas, probe/shape differences and max deltas.
- No letterSpacing or other style candidate is applied. Any detected input mismatch is evidence to investigate, not by itself proof of root cause.
- **CI pending:** no workflow run has yet validated the corrected input-provenance test head. The diagnostic is authored but not yet executed.
- Decision rule: input mismatch → isolate the differing input first; matching observable inputs with a passing positive control → investigate layout-path behavior; failed positive control → reject the harness as inconclusive.
- The letterSpacing confirmation test is on hold until this experiment is validated and reviewed.

No production source changes. No merge to `main`. PR #27 remains open and unmerged. Root cause remains **UNCONFIRMED**.


## 23. Run #723 analyzer failure — diagnostic harness correction (2026-11-22)

- [Run #723](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45055309831) used the earlier branch head `7c51a24c7eaa456c6b41b1edcb69ba6f28d0bede`, before the new input-provenance test. It did not validate that test.
- Analyze failed on info-level `prefer_interpolation_to_compose_strings` lints in the existing letterSpacing confirmation test. Test/build/upload were skipped; no layout result was generated.
- Added a file-level ignore for this lint to the diagnostic-only letterSpacing test and the input-provenance test. No production source was changed.
- Corrected input-provenance test head after the lint-only correction: `4fe848b09bca08611fdb425298bb93276f486bd4`. CI is still pending for this head.
- The next CI run must validate the input-provenance test first. Measurement input width is 441; actual render width is 437. The letterSpacing confirmation remains deferred until provenance results are reviewed.

No production source changes. No merge to `main`. PR #27 remains open and unmerged. Root cause remains **UNCONFIRMED**.


## تحديث تسليم التحقيق — CI Run #724 (2026-11-22)

Run #724: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45056275413
- فرع التحقيق: `phase-2/textpainter-parity-isolation`
- head tested: `e57fb006a4fdf649bb99b8ad28b3c1d8ba48d1f0`
- Analyze / Test / Build APK / Upload APK: success؛ 87 tests passed.
- اختبار input provenance اجتاز الحالات الأربع T05-02/T05-03 عند font 15/18.
- Positive control صالح: TextPainter المعاد بناؤه من مدخلات RenderParagraph طابق ارتفاعه وصناديق الكلمات/الترقيم ضمن tolerance 0.02؛ النص مطابق حرفياً.
- اختلافات المدخلات المؤكدة: measurement width=441 مقابل render width=437؛ TextStyle مختلف (نمط القياس يرث، بينما RenderParagraph يحسم Arial وletterSpacing=0.3 وbaseline alphabetic وleadingDistribution even وغيرها)؛ locale القياس null مقابل RenderParagraph en_US.
- النتائج: probe diffs 28/28، 28/28، 29/29، 29/29. فروق صناديق أفقية/رأسية على الترتيب 29/29، 29/29، 36/36، 37/37؛ shapeDiffs=0. helper أعلى من production TextPainter بـ12px في الحالات الأربع، مع تساوي line counts.
- الاستنتاج: اختلاف المدخلات مثبت، لكن لم يُثبت بعد أي عامل منها سببياً. Root cause UNCONFIRMED.
- الخطوة التالية: عزل العرض، TextStyle، وlocale كل على حدة في اختبارات تشخيصية، مع عدم تغيير كود الإنتاج. تجربة letterSpacing التأكيدية مؤجلة.
- قيود ثابتة: لا تعديل إنتاجي، لا دمج إلى main، ولا إعلان عن الجاني قبل اختبار سببي قابل للتكرار.

راجع قسم "نتائج Input Provenance — CI Run #724" في `docs/ROOT_CAUSE_INVESTIGATION.md` لجدول النتائج والتفسير الكامل.


### توضيح إضافي لنتيجة Run #724 — عزل العرض وحده

في اختبار `width-only` ضمن السجلات نفسها، ومع تثبيت بقية المدخلات على إعدادات RenderParagraph، أدى تغيير maxWidth وحده إلى مطابقة كاملة عند 437px في الحالات الأربع (0 horizontal/vertical/shape diffs وmaxDx/maxDy=0). عند 441px بقيت فروق أفقية. هذا يثبت أثر فرق العرض في ذلك السياق المضبوط، لكنه لا يحسم أنه العامل الوحيد في الإنتاج؛ إذ بقي اختلاف TextStyle وlocale مثبتاً في اختبار provenance. يلزم عزل هذين العاملين قبل إعلان السبب الجذري.


## تحضير التجربة التالية — عزل TextStyle وLocale (2026-11-22)

- الاختبار الجديد: `test/engine_poc/question_layout_style_locale_isolation_test.dart`.
- Commits: إنشاء `ce6132a7699323505ab8fc50d61006c7f67eee85`، وتصحيح Regex `62eb74984942289354442f7e65e0b498d549732e`.
- العرض ثابت 437px في كل الحالات الأربع (T05-02/T05-03 × font 15/18).
- A: TextStyle وحده مع تثبيت Locale على قيمة RenderParagraph.
- B: Locale وحده مع تثبيت TextStyle على نمط القياس.
- C: مصفوفة تفاعل 2×2 بعد تسجيل A وB منفصلتين.
- positive control يعاد بناؤه من RenderParagraph inputs ويجب أن يطابق الهندسة ضمن 0.02؛ كل candidate مكرر للتحقق من الثبات ضمن 0.001.
- السجلات المطلوبة: probe/horizontal/vertical/shape diffs، maxDx/maxDy، line count، height delta.
- لا تغيير في كود الإنتاج ولا دمج إلى main. تجربة letterSpacing التأكيدية ما زالت مؤجلة. CI لم يُشغّل بعد على هذا head؛ لا توجد نتائج بعد، والسبب الجذري UNCONFIRMED.

الخطوة المطلوبة: تشغيل Flutter CI يدوياً على أحدث head من `phase-2/textpainter-parity-isolation`، ثم مراجعة Analyze وTest والسجلات الثلاثة قبل أي استنتاج.


تدقيق إضافي: في commit `f9bc5c4ff50ac89ce6443ddcef88a297a3dab5dc` أصبح positive control يستخدم `render.text` مباشرةً مع إعدادات RenderParagraph، لا TextSpan معاد إنشاؤه. هذا هو آخر head الحالي؛ CI لم يُشغّل بعد.


آخر تحديث للاختبار: commit `0ba5f4e3c235e140d3b4ae4fc4ec30dc60749da0` (استيراد `Locale` صراحةً من `dart:ui`). هذا هو head المطلوب اختباره في CI؛ لا توجد نتائج CI لهذا الـhead حتى الآن.


## Run #729 — factorial TextStyle interaction results (2026-11-22)

- [Run #729](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45060919920) completed successfully on `phase-2/textpainter-parity-isolation`, head `990194d7ee04933e4571b8f3b411b669a94d68ba`.
- Analyze, Test, APK build, and artifact upload passed.
- The diagnostic factorial test covered 16 masks × 4 fixture/font combinations = 64 candidate combinations at fixed width 437. It varied fontFamily, letterSpacing, textBaseline, and leadingDistribution.
- Positive-control assertions and the per-candidate repeatability checks (two independent painters, 0.001 geometry tolerance) passed as part of CI Test.
- **Mask 10 (letterSpacing + leadingDistribution) achieved complete parity in all four cases:** zero probe/horizontal/vertical/shape differences, zero maxDx/maxDy, and zero height delta. Line counts matched the RenderParagraph reference.
- letterSpacing alone removed horizontal differences but retained vertical differences in all four cases. leadingDistribution alone removed vertical differences completely in three cases and partially in one, but retained horizontal differences in all four.
- fontFamily alone and textBaseline alone did not alter baseline metrics. fontFamily + letterSpacing (mask 3) achieved full parity in three cases but failed to do so for T05-03/font 18. Masks 11, 14, and 15 also matched fully, but each includes the already-sufficient mask-10 pair; adding fontFamily/textBaseline provided no further improvement.
- Thus, among the 16 tested combinations, letterSpacing + leadingDistribution is the smallest combination that achieved repeatable full parity across all four cases. This is diagnostic evidence, not yet a complete production-root-cause declaration.
- Stage 4 (TextStyle isolation) remains active/open; Stage 7 remains open and root cause **UNCONFIRMED** until the pair is confirmed in a production-mirroring path and remaining inputs are assessed.
- No production source changes. No merge to main. PR #27 remains open and unmerged.

**Next:** build a controlled production-mirroring confirmation of the minimal pair, without changing production code.

## Run #737 — Production Mirror completed (2026-11-22)

- [GitHub Actions Run #737](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45066025695), tested commit `92649d5a28832f1a514f91e5bd3b085dfc73382c`.
- Analyze, Test, Build APK and Upload APK all passed; **99 tests passed**. Release APK: 69.1 MB; artifact uploaded successfully.
- The production-mirroring test now mounts the actual `ExamEditorPage` and captures its live `RenderParagraph`. The earlier MaterialLocalizations and constrained-height harness assumptions were corrected without touching production code.
- Across T05-02/T05-03 × font 15/18, the actual render width was 437px and the measurement helper width was 441px. Effective RenderParagraph style was Arial, letterSpacing 0.3, alphabetic baseline, leadingDistribution even, height 1.4, locale en_US. The production measurement TextPainter does not explicitly carry those effective fields and uses null locale; its style uses `QuestionLayout.lineHeight=1.45`.
- Measurement-vs-render box differences: 25/25, 25/25, 18/18, 18/18 word ranges. Exact TextPainter rebuilt from RenderParagraph inputs: **0 differences in all four cases**. Line counts and reported paragraph heights matched in these fixtures despite all measured word-range boxes differing.
- This verifies the input mismatch in the actual widget path, not the causal contribution of each input. The test logs `measurementDiffs` but does not assert it is nonzero; interpret these as observed diagnostics, with exact-mirror assertions providing the harness validity check.
- **Next action:** isolate actual production-path width, TextStyle, and locale independently with the exact RenderParagraph positive control; then re-run the minimal `letterSpacing + leadingDistribution` pair in the production-mirroring test. No production patch yet.
- Root cause remains **UNCONFIRMED**. No production source changes; no merge to `main`; PR #27 remains open and unmerged.


## تحديث تسليم — Production Mirror TextStyle property isolation (2026-11-22)

- أضيف `test/engine_poc/question_layout_textstyle_property_isolation_test.dart` على `phase-2/textpainter-parity-isolation`.
- Commits: `f65901d0a8338497bf0264d3b1e96675944b5974` ثم `c890333ccd60c0d522e8ae3bb3ef3a1e2048f4a2`.
- جميع الحالات تستخدم عرض 437px وLocale الفعلي من RenderParagraph؛ الإعدادات الأخرى ثابتة.
- الاختبارات المنفردة: fontFamily وletterSpacing وtextBaseline وleadingDistribution وheight وfontWeight وfontStyle.
- تُقاس الفروق عن baseline وعن exact positive control. لا تُختبر تفاعلات إلا للخصائص التي تُظهر أثراً منفرداً في الحالة نفسها؛ ثم تُختبر الأزواج بينها.
- أربع حالات T05-02/T05-03 × font 15/18، مع repeatability checks وpositive-control tolerance 0.02.
- Run #744: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45071153969 — CI بدأ على head `c890333ccd60c0d522e8ae3bb3ef3a1e2048f4a2`، وكان قيد التنفيذ عند آخر تحقق. لا توجد نتائج تشخيصية معتمدة بعد.
- الخطوة التالية: مراجعة Analyze/Test ثم سجلات كل خاصية منفردة؛ مراجعة تفاعلات الأزواج فقط بعد إثبات الأثر المنفرد. لا استنتاج من نجاح CI العام وحده.
- لا تعديل إنتاجي، لا دمج إلى main، PR #27 مفتوح وغير مدموج، والسبب الجذري UNCONFIRMED.

## Run #747 — Production Mirror TextStyle property isolation (2026-11-22)

- [GitHub Actions Run #747](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45071654352)، commit `8fb06e81cd4ceca27e78a2516f6c0d3bce3d7070`: Analyze/Test/Build APK/Upload APK كلها **success**.
- إصلاح Analyze السابق كان إضافة تعريف `_measurementWidth=441.0` مع الإبقاء على RenderParagraph width عند 437px؛ لا تغيير في الإنتاج.
- الأربع حالات (T05-02/T05-03 × font 15/18) ثبتت عند width 437px وLocale الفعلي en_US.
- `letterSpacing=0.3` هو الحقل الوحيد الذي أحدث فرقاً عن baseline في الحالات الأربع. أزال horizontal diffs بالكامل، لكنه أبقى vertical diffs (29 في T05-02؛ 36 أو 37 في T05-03). لم يصل أي candidate منفرد إلى exact mirror.
- `fontFamily`, `textBaseline`, `leadingDistribution`, `height`, `fontWeight`, `fontStyle` لم تُحدث تغييراً هندسياً منفرداً. لذلك لم تتوفر أزواج مؤثرة لإجراء pairwise في هذه الجولة. ملاحظة مهمة: أثر `leadingDistribution` الذي ظهر في factorial harness السابق لم يتكرر كأثر منفرد هنا؛ لا نعمم بين harnessين مختلفين.
- التفسير: letterSpacing يفسر المكوّن الأفقي فقط؛ الاختلاف الرأسي ما زال غير مفسر. لا إعلان سبب جذري.
- التالي: تدقيق مصدر الفرق الرأسي داخل مسار القياس مقابل exact RenderParagraph، مع مراجعة baseline/الخصائص الموروثة وسلامة قياس الصناديق؛ لا نغيّر الإنتاج. Stage 4 وStage 7 مفتوحان، root cause **UNCONFIRMED**؛ لا دمج إلى main وPR #27 غير مدموج.


## Production-input pair confirmation — test prepared (2026-11-23)

- Diagnostic test: `test/engine_poc/question_layout_production_pair_confirmation_test.dart`.
- Commits: initial test `6462b6cc78c1ec191264fe50fa928919f05cecd9`; probe-tokenization correction `171aab680bffde89836a76aaa4887bfced2a2331`.
- Uses the actual `ExamEditorPage` and captures its live `RenderParagraph`; the production helper is called with its original inputs (width 441, RTL/right, normal weight/style, `height=1.45`). The reconstructed baseline height is asserted against `QuestionLayout.measureHeight()+12` within 0.02.
- Four fixtures remain unchanged: T05-02/T05-03 × font sizes 15/18.
- At width 441, candidates are compared with the live RenderParagraph configuration reflowed to 441 (an exact-input mirror, not the live 437px paragraph). At width 437, the same candidates are compared with the exact live-width mirror, whose word/punctuation boxes are asserted against `RenderParagraph.getBoxesForSelection`.
- At each width the test logs baseline, `letterSpacing` alone, `leadingDistribution.even` alone, and the combined pair. It records line count, baseline/ascent/descent/height, left/line width, word and punctuation box deltas, box-count differences, maxDx/maxDy, and paragraph-height delta.
- The two widths are evaluated separately; no candidate is asserted to achieve parity, so the diagnostic will not hide partial results or encode an unproven root-cause assumption.
- **CI validation and diagnostic output pending.** The commit was pushed to `phase-2/textpainter-parity-isolation`; workflow file has a push trigger for this branch. No result is claimed until Analyze and Test pass and all eight fixture/width combinations are reviewed.
- No production source changes. No merge to `main`. PR #27 remains open/unmerged. Root cause remains **UNCONFIRMED**.


## Run #45118461257 — production pair confirmation results and harness correction (2026-11-23)

- Run: https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45118461257
- Analyze passed. Test step failed; Build APK and Upload APK were skipped. The test process reported 111 passed and 4 failed. All four diagnostic test cases reached their measurements and then failed on a harness cleanup assertion: `base441` was disposed once through the width=441 `baseline` alias and a second time after the width loop. This is a test-only double-dispose defect, not a production failure.
- Corrected by removing the redundant second `base441.dispose()`; commit: `8abfc2efeaf40a8739d192098d246b63618eeee7`. CI rerun/result for this correction is pending.
- Positive control: the width=437 exact-input mirror passed direct word/punctuation box comparisons against the live `RenderParagraph` in all four fixture/font combinations; no positive-control assertion failure appears in the logs.
- Key result: at width 441, the `letterSpacing + leadingDistribution.even` candidate achieved zero reported line/box deltas for T05-02/font18 and T05-03/fonts15/18. It did **not** eliminate the vertical delta for T05-02/font15 (max baseline/ascent/descent delta 1.6875px; word-box vertical differences remained). Therefore the pair is not yet a universal explanation and cannot be declared the root cause.
- At width 437, the same pair achieved zero reported line/box deltas for T05-02/font18 and T05-03/fonts15/18, but retained the 1.6875px vertical delta for T05-02/font15. For T05-03/font15, baseline-only maxDx reached 420.25px, indicating a substantial word-box/line-placement discrepancy; the combined pair removed it.
- `leadingDistribution.even` alone did not remove the vertical delta in any logged case. `letterSpacing` alone removed horizontal/shape deltas but left vertical deltas (1.6875px at 15px; 2.025px at 18px).
- The test read `render.style.letterSpacing` as **0.25**; the debug string rounds/displays it as 0.3. Candidate construction used the actual property value 0.25, not the rounded debug text. Future reports must use the typed property value.
- Height deltas were 0.0000 in all reported comparisons, despite baseline/ascent/descent and word-box vertical differences. This distinction must be retained in interpretation.
- Next: await CI on cleanup-only commit; if the four diagnostic cases complete, analyze the remaining T05-02/font15 vertical delta separately, preserving locale and other live RenderParagraph inputs as controlled variables. Do not modify production. Root cause remains **UNCONFIRMED**; no merge to `main`.


## T05-02/15px — locale and fontFamily isolation prepared (2026-11-23)

- Diagnostic-only test: `test/engine_poc/question_layout_locale_fontfamily_isolation_test.dart`; commit `eae520d39a61003311c7e424208607a1cfadfaa8`.
- Isolates the remaining Production Pair exception (T05-02, 15px) at widths 441 and 437. The `letterSpacing=0.25 + leadingDistribution.even` pair is held fixed; candidates vary only `locale` (`null` vs live RenderParagraph locale), `fontFamily` (`null` vs live effective family), then both together.
- The width=437 exact RenderParagraph mirror remains a positive control. No production source changed; no main merge.
- CI is configured for push to `phase-2/textpainter-parity-isolation`; the GitHub connector did not expose a run ID for this push at the time of this note. Results remain pending; do not infer a locale/fontFamily effect until the diagnostic logs are reviewed.
- Root cause remains **UNCONFIRMED**.


## CI run 45122700913 — analyzer blocker and test-only correction (2026-11-23)

- Run `45122700913` failed in `Analyze` because Flutter 3.50.1 reports the diagnostic test's `package:flutter/material.dart` import as `deprecated_member_use`. Test/build steps were skipped; no isolation results exist yet.
- Corrected only the diagnostic test in commit `e022681367bce318df269c0a26af73d7c36f30ee` using a documented file-scoped deprecation suppression for its MaterialApp/ThemeData harness. No production edits and no merge to `main`.
- Next: inspect the new CI run; only then evaluate locale/fontFamily isolation. Root cause remains **UNCONFIRMED**.


## CI #669 — TextPainter style screening findings (2026-11-23)

- CI run 45013735020 (#669), commit 7883f274d21c0ab10cf00c4d19098ddaf66dddcb, job 137181458381 is verified green through Analyze, Test, APK build, and upload. The corrected diagnostics now execute.
- T05-02: matched widths 390 / 381.25 / 320.25 / 407.75 / 345 / 345 (6 lines). Manual baseline: 390 / 375 / 315 / 405 / 345 / 345. letterSpacing 0.3 brings lines 2–4 close to the matched widths, but baseline vertical offsets remain.
- T05-03: matched widths 392.75 / 348.5 / 406 / 345.75 / 166 (5 lines); manual baseline wraps incorrectly (435 / 405 / 345 / 405 / 60). With letterSpacing 0.3, screening widths become 393.3 / 349.2 / 406.2 / 345.9 / 166.2 and punctuation indices 55/56 shift from baseline's second line to the live third line. This strongly indicates letterSpacing is a geometry-sensitive variable, but screening alone is not causal proof.
- Flattened TextSpan carrying the RenderParagraph effective style matches live/matched line and selection geometry for both fixtures. Effective style dump: Arial 15, letterSpacing 0.3, height 1.4, leadingDistribution even; the hand-built baseline omitted letterSpacing and used height 1.45. Height-only screening adjusts vertical metrics but leaves the T05-03 wrapping mismatch.
- Next controlled test-only experiment: A-B-A letterSpacing OFF/ON/OFF with fixed height 1.4 and leadingDistribution even; also compare the actual paragraph span tree to flattened effective-style text and a parent-style/child-text inheritance probe. No production code changed; PR #27 remains draft/open/unmerged; root cause not yet confirmed.


## Verification checkpoint — CI #666/#669 and later confirmatory runs (2026-11-23)

- Rechecked: #666 (45013397099) failed Analyze; #669 (45013735020, job 137181458381) is green and its style-matrix results are already captured above.
- #729 (45060919920, job 137326442359): 95 tests passed; factorial mask 10 (letterSpacing + leadingDistribution.even) achieved full geometry parity in all four T05 fixture/font combinations.
- #747 (45071654352, job 137359720727): 107 tests passed; inherited-style and letterSpacing confirmation tests ran. letterSpacing alone removes horizontal diffs but leaves vertical differences.
- Exact A-B-A and original TextSpan/flattened/inheritance probes now exist at branch head 3c5b922c6624ec5413cafdfe05a4558a07e9b147 but were not included in the #747 tested commit (8fb06e81cd4ceca27e78a2516f6c0d3bce3d7070). Current-head run is not exposed by the available connector; keep this probe pending and root cause unconfirmed.
- Scope unchanged: test/docs only; no production edits, no merge of PR #27.


## تحديث تسليم — مقارنة الهاتف وتشغيل CI رقم 45158549016 (2026-11-23)

- أُعيد اختبار نص عربي جديد مخصص للملاحظة البصرية لقياس النص، في محرر السؤال ومعاينة الورقة.
- أكد المستخدم صراحةً أن حجم الخط المحدد **18 في المحرر والورقة معاً**. يظهر النص أصغر قليلاً بصرياً في المحرر، لكن هذا لا يثبت اختلاف حجم الخط أو اختلاف المقاييس؛ لم تُقَس scale أو الأبعاد أو TextMetrics بعد.
- في اللقطتين لا يظهر قص أو تداخل واضح. يختلف التفاف الأسطر وتوزيعها بين الواجهتين؛ ولا تكفي الصور لتحديد ما إذا كان ذلك ناتجاً عن اختلاف مساحة العرض أم اختلاف حقيقي بين TextPainter وRenderParagraph.
- لم تُعِد هذه الجولة إنتاج عطل بصري واضح. ولا تنفي نتائج القياس العددية السابقة، ولا تغلق التحقيق.
- تشغيل [CI 45158549016](https://github.com/Xhdkxnnd/exam-editor-pro/actions/runs/45158549016) نجح على الفرع `phase-2/textpainter-parity-isolation` والالتزام `cd95f185fd65f1694c179c2fdb9e20e5d8e41e44`: Analyze وTest وBuild APK = success؛ Upload APK = skipped، وليس failure.
- تفسير النتيجة: نجاح بوابات التحليل والاختبار والبناء لهذا الالتزام فقط؛ ليس إثباتاً للسبب الجذري ولا قبولاً بصرياً على الهاتف.
- القرار: يبقى تحقيق اختلاف القياس بين `QuestionLayout.measureHeight`/TextPainter وRenderParagraph مفتوحاً، والسبب الجذري **UNCONFIRMED**. لا تعديل في الإنتاج.
- الخطوة التالية: مواصلة المقارنة العددية داخل الاختبار التشخيصي القائم، مع تثبيت حجم الخط 18 في الواجهتين، وقياس TextStyle الفعلي والعرض ومقاييس الأسطر وصناديق الكلمات. لا نستنتج سبباً من الانطباع البصري وحده.
- تُسجّل ملاحظات BiDi واختفاء `A+B=C` عند 18 و21 كظواهر جهاز منفصلة قيد إعادة الإنتاج؛ لا تُدمج في استنتاج السبب الجذري الأصلي دون دليل.



## تسليم إضافي — تثبيت مساري BiDi واختفاء المعادلة (2026-11-23)

يجب الاحتفاظ بالظاهرتين التاليتين كمسارين منفصلين عن التحقيق الأصلي ذي المراحل الثماني، وعدم افتراض أنهما ناتجتان عن اختلاف قياس النص:

### 1. اضطراب BiDi
- ظهور النقطة بصرياً قبل الكلمات/العناوين الإنجليزية والفرنسية في مواضع غير متوقعة.
- اضطراب الترتيب المرئي للأقواس وعلامات الترقيم وعلامات الاقتباس في النص المختلط RTL/LTR.
- هذا وصف للخلل المرصود، وليس تحديداً لسببه الجذري.

### 2. اختفاء المعادلة
- المعادلة لاتينية بالكامل: `A+B=C`.
- وفق نتائج الاختبار التي أبلغ عنها المستخدم، تختفي عند حجمي الخط **18 و21**.
- تعود للظهور عند أحجام أصغر وأكبر من هذين الحجمين ضمن النطاقات التي جرى اختبارها.
- يلزم تكرار مضبوط لتأكيد السلوك قبل استنتاج الآلية أو السبب.

### أولوية العمل والفصل بين المسارات
- نواصل التحقيق الأول ذي المراحل الثماني من آخر نقطة موثقة: مقارنة القياس العددي بين TextPainter وRenderParagraph، بما يشمل TextStyle الفعلي، والعرض، ومقاييس الأسطر، وإحداثيات صناديق الكلمات.
- نحتفظ بنتيجة الهاتف الأخيرة: حجم الخط 18 مؤكد في المحرر والورقة؛ يبدو النص أصغر قليلاً في المحرر؛ ولا يظهر قص أو تداخل واضح في اللقطات. هذه ملاحظة بصرية لا تحسم القياس.
- يبقى اضطراب BiDi واختفاء `A+B=C` مسارين مستقلين لإعادة الإنتاج والتحقيق.
- لا دمج بين هذه الأعراض ولا إعلان عن سبب جذري مشترك دون دليل تجريبي.
- لا تعديل على كود الإنتاج بناءً على هذه الملاحظات وحدها.


## Handoff checkpoint — CI #666 matrix resolved; A-B-A verification pending (2026-11-24)

- #666 (`45013397099`, commit `aa6dc39d5ca076f4198bf9b7d36550f5555f6)) failed only at Analyze due to test-log syntax. Test-only fix `7883f274d21c0ab10cf00c4d19098ddaf66dddcb`; #669 (`45013735020`, job `137181458381`) passed Analyze, 42 tests, APK build, and upload.
- #669 matrix (T05-02/T05-03, width 437): manual baseline uses line baselines 16.56 + 22/line (h=22); height 1.4 changes this to 15.75 + 21/line (h=21) but does not fix widths. LetterSpacing 0.3 fixes the horizontal line widths, especially T05-03, but keeps baseline 16.56 + 22/line. Combining letterSpacing + height fixes widths but leaves a vertical offset. Applying the paragraph's effective style to a plain span exactly matches live/matched RenderParagraph.
- Key punctuation: T05-02 comma @68 is live `(345.50,47.63-360.75,62.63)`; manual `(347,49.31-362,64.31)`; letterSpacing-only `(345.20,49.31-360.50,64.31)`; height-only `(347,46.50-362,61.50)`; combined `(345.20,46.50-360.50,61.50)`. T05-03 period @55 and quote @56 move from manual line 2 at y=27.31 to the live line 3 at y=47.63 with letterSpacing; letterSpacing-only remains 1.68 px lower than live, while combined height moves them to y=46.50 (1.13 px above live).
- #747 (`45071654352`, job `137359720727`) passed 107 tests. The 2^4 factorial screen found `letterSpacing + leadingDistribution.even` with zero measured diffs for T05-02/T05-03 at font sizes 15 and 18. LetterSpacing alone removed horizontal diffs but not vertical diffs. This is screening evidence, not final causal proof.
- #747 logged the original paragraph span as a single TextSpan with no children and effective style Arial 15 / letterSpacing 0.3 / alphabetic baseline / height 1.4 / even leading. Its test printed the span tree, but did not execute the later A-B-A/flattened/inherited assertions.
- Test-only commit `8ef414bb84c77da199b0cc534a0d219db56577c0` strengthens the A-B-A probe: OFF-A/ON/OFF-B, fixed height and leading, copies metric-affecting style properties, asserts ON equals the original paragraph signature and OFF differs, then checks flattened and inherited-span signatures against the original. No CI run/status was visible at the last check. Verify this commit's CI and inspect its confirmatory logs before closing the investigation.
- PR #27 remains open/draft/unmerged. No production code changes. Root cause remains **UNCONFIRMED**.


### A-B-A confirmation CI repair checkpoint (2026-11-25)

- The first CI for strengthened A-B-A/span-inheritance probe, run `45368443099` on test-only commit `8ef414bb84c77da199b0cc534a0d219db56577c0`, failed at Analyze before tests: `TextStyle.package` is not a supported getter in this Flutter SDK. No production code was touched; Test and Build were skipped.
- Diagnostic-only correction: removed the unsupported `effective.package` copy from `test/engine_poc/production_bidi_wrap_reproduction_test.dart`; commit `6ad4407a717d1767dbd4d4d149eac8f213102516`. The commit diff confirms one deletion in that test file only.
- Follow-up CI run `45586838220`, job `139110480985`, is **in progress** on the corrected commit. A-B-A and original/flattened/inherited span assertions remain unverified until that job completes.
- CI #666 remains resolved (failure was diagnostic syntax only; #669 passed 42 tests and APK build). Screening and #747 evidence remain non-causal; root cause stays **UNCONFIRMED**. No production edits; PR #27 remains open/draft/unmerged.
- Next: inspect run `45586838220` logs. If Analyze fails, fix test-only diagnostics and rerun; if green, verify OFF-A/ON/OFF-B repeatability and span-tree/inheritance signatures for both fixtures, then record measured results.
