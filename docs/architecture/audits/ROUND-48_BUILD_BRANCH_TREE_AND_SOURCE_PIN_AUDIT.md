# Round 48 — Build Branch Tree and Source-Pin Audit

**Date:** 2026-12-03  
**Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Preflight HEAD:** `59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87`  
**Preflight inventory blob:** `992274dcff74e98e21b0f51692ee521eb9f75616`  
**Scope:** Complete recursive tree census of all 48 build-repository branches; compare path and blob identities against the working branch; inspect branch-only architectural, implementation, test and workflow evidence; reconcile exact-commit CI status and missing source pins.

## 1. Executive result

- Enumerated **48 branches** in the build repository, including the working branch.
- Retrieved all 48 recursive Git trees. Every response reported `truncated=false`.
- Compared all **47 non-working branch trees** against the working branch tree by both path presence and blob SHA. Every non-working branch had path and/or content-blob differences; a matching path name was not treated as proof of identical content.
- The working branch tree contains **138 blob files** at the preflight HEAD.
- Identified previously unregistered, material branch sources in the architecture foundation, exceptional Core scope, E1 minimum core, pagination, grading/persistence diagnostics and Text Engine investigation.
- Reconciled five exact-commit CI runs and the current working-branch automatic push run.
- Added source pins for the newly discovered evidence. No new INV requirement was created: the inspected material maps to existing inventory decisions and implementation/evidence records.
- This was a documentation and repository-evidence audit. No product code, test code, workflow, dependency, API/schema, database, or legacy-repository file was modified.

## 2. Branch census and comparison method

The 48 branch refs and their inspected HEAD commits are listed below. Tree completeness is confirmed for every branch. The working branch tree at the preflight HEAD contained 138 blobs. The comparison used the complete recursive tree's `path` and `sha` values:

- A path present in a branch but absent from the working tree is a branch-only path.
- A path present in both with different blob SHAs is a content divergence, even if the filenames match.
- Neither branch existence nor a successful branch CI run means that branch is merged, owner-approved, or accepted on the working branch.

| # | Branch | Inspected HEAD |
|---:|---|---|
| 1 | `architecture/modular-editor-foundation` | `64be4f0da2696321793c0a9a4949aaa716594cfc` |
| 2 | `diagnostic/isolate-sqlite-close-reopen` | `e0161e4bbcd1845bdf8e456e7a573be25edb1299` |
| 3 | `diagnostic/letter-spacing-source-capture` | `712a1d8cc81817abcfd5b5f457e49cd8ee4af680` |
| 4 | `docs/e1-minimum-core-review` | `2aaac711296ac28c44630bfe15e77ddf287b3a94` |
| 5 | `docs/pdf-responsibility-transfer-draft` | `da316c262cf9388dc77f17f1cd3756274f6a6578` |
| 6 | `exception/document-core-g3-unblock-2026-12-02` | `2d8031babb045acb15ce58fdf50975f7f4a4eba8` |
| 7 | `experiment/bilingual-exam-layout` | `e67af99f04da9bd25c12f686885675cfcb92d6a8` |
| 8 | `experiment/english-layout-and-purple-rules` | `a165b0d6cd770ba29f3580477af1a9a0db004008` |
| 9 | `feat/automatic-question-numbering-and-side-dividers` | `5f7aeb9d3b14e57f467b3567dcc1191b9d400019` |
| 10 | `feature/automatic-question-pagination` | `8a50efda6e4e71a52f0b81adca6710de35c10756` |
| 11 | `feature/e1-camera-system-acceptance` | `253764297dbae80c3912340936d4ef38b95858cd` |
| 12 | `feature/e1-minimum-core` | `fb91be3670de059308895f881663fa6d9fd0a69e` |
| 13 | `feature/e1-safe-area-grades` | `0c4e6245d9d62dbd67ff8187a1a80a15ca5b9cf1` |
| 14 | `feature/e1-workspace-clean` | `1bd7f06536edd456a2bfc0148328fd9c1c8859bb` |
| 15 | `feature/exact-official-exam-template` | `e8049c85c39795a7dfa1d69310fc47931dc30b48` |
| 16 | `feature/legacy-data-import` | `a1d7677345a32cc3aba38f6004995c68a2740d40` |
| 17 | `feature/legacy-math-symbol-picker` | `ed99f6c96a3a1d46eff22ee25dc1f40072a1e1ab` |
| 18 | `feature/official-exam-template` | `ffdeb02fc5861d8d73c3cc2011d25ed7016667f8` |
| 19 | `feature/question-formatting-controls` | `7851f0c38344e70644458a9a35e0ed7b9b21445d` |
| 20 | `feature/rebuild-template-text-layer` | `044da47398b6f123cd5ca4604c619584af0aa043` |
| 21 | `feature/rebuild-template-text-layer-main` | `248efa390a4cd5896d546529cebcd041082edf74` |
| 22 | `feature/v2-background-on-44305341359` | `9b1b11dceb4bfc8635010bc27bd0bbc314d80061` |
| 23 | `feature/vector-a4-template-engine` | `fd3049382377df8cdd400a8c24c086f201d44786` |
| 24 | `feature/vector-pdf-export` | `01fd5215a888fef56b6efc2a66475f04a97d3f13` |
| 25 | `fix/arabic-template-overflow` | `ad8aba617870680f45758d9f5b230a6d919b2856` |
| 26 | `fix/ci-isolate-root-analysis-2026-12-01` | `ed39dd40cca569f63c9ff960de8bff264747ef26` |
| 27 | `fix/core-question-pagination` | `d7515b4bfffd7d5d9c2c4464a8055a7bf83f3222` |
| 28 | `fix/dynamic-side-panels-audit` | `f2d70b156da2fa59e422e3a62959decc401a5c1c` |
| 29 | `fix/e1-grade-grid-12-requirements` | `1b16ea901506bfaf7c35c567cef6df52904bac42` |
| 30 | `fix/grade-grid-five-cases` | `24717d556d653c9f791f0e8a1427163b105a7666` |
| 31 | `fix/grades-language-fixed-total` | `ca6cf736925e4960113492889c98c0a2c6743a3f` |
| 32 | `fix/preserve-side-panels-per-question` | `6ded7e13177124a7f0767de701be8a8f14e063be` |
| 33 | `fix/xml-dependency-resolution` | `03f26582dcef8da3479080d2320f1f63b90a3e44` |
| 34 | `g3-closeout-work-2026-12-01` | `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd` |
| 35 | `main` | `e6682a63c0315f8b7e9871314d283da3a3a10ec9` |
| 36 | `maintenance/artifact-audit-2026-11-24` | `53e0d61e20762ef8ff075c618cdfad5dcbc74453` |
| 37 | `phase-2-engine-map` | `59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87` |
| 38 | `phase-2/native-flutter-test-starter` | `a099abbc64e9f02f8d4ed98f7f9fef8f48936c13` |
| 39 | `phase-2/native-flutter-test-starter-verify` | `e282615785abcab664a15226419d1d388d8a1a8b` |
| 40 | `phase-2/production-bidi-wrap-reproduction` | `bea8f7cc15ccb48d904c3723009518712811ccc8` |
| 41 | `phase-2/shared-text-test-corpus` | `dd5aeea7f1a57a8d3aea743135ff267071c3454b` |
| 42 | `phase-2/text-engine-v1.2` | `81f621169e7b6fc858f3e5a499a931a4a8501230` |
| 43 | `phase-2/textpainter-parity-isolation` | `baa5d809fca8b3485f2169b48f5b641d0010853f` |
| 44 | `rebuild/feature-parity-audit` | `7e94ede66545916d2e65cad24efe8141bec6ff1f` |
| 45 | `reference/baseline-2026-11-20` | `f9262d223f78e7f15d7898201ce00cb87fce2b2b` |
| 46 | `source/main` | `c19c812240860829660ee26c32b1469bb970260c` |
| 47 | `work/e1-three-tracks-clean` | `d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43` |
| 48 | `work/header-reference-alignment` | `ddf09553b284678d4ed1ea9925dfc83998392fae` |

## 3. Material findings and disposition

### 3.1 Architecture foundation — previously unregistered

Branch `architecture/modular-editor-foundation` contains:
- `docs/architecture/ARCHITECTURE_PROGRESS.md` — owner-approved decisions are explicitly distinguished from proposals; Document Core is described as owner of committed document state and the source of truth for the document. The file is a 2026-11-27 historical architecture checkpoint and is not an execution authorization.
- `docs/architecture/DOCUMENT_CORE_CONTRACT_ROADMAP.md` — ten-part Core contract design roadmap; Part 1 was still in progress at that checkpoint. It is an organizational roadmap, not an additional approval.
- `docs/architecture/PROJECT_HANDOFF.md` — directs future work to the two preceding documents and states the owner approval boundary. It is superseded as the first-read handoff by the current `PROJECT_HANDOFF_AND_CONTINUITY.md`.

These sources were absent from the consolidated SRC register. They are now registered as SRC-NEW-126…128. The older decisions must be reconciled with later Phase 2 records; do not silently promote historical wording over later approved decisions.

### 3.2 Exceptional Document Core scope — PR #22

Branch `exception/document-core-g3-unblock-2026-12-02` contains the previously unregistered `EXCEPTIONAL_DOCUMENT_CORE_G3_UNBLOCK_SCOPE.md` (SRC-NEW-129).

Live PR metadata confirms:
- PR #22 is OPEN, DRAFT and UNMERGED.
- Head: `2d8031babb045acb15ce58fdf50975f7f4a4eba8`.
- Base: `g3-closeout-work-2026-12-01`, commit `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`.
- No push or pull_request workflow run was returned for that exact head.

The scope document and PR body state that this is a time-boxed exceptional prerequisite scope. They explicitly retain Core OPEN and G3 NOT MET until executable evidence and owner acceptance. The source is linked to existing INV-NEW-122; no duplicate requirement was created.

### 3.3 E1 minimum core — source and test pins

The E1 contract and camera/workspace documents were already represented in earlier source records (including SRC-NEW-111…118 and the E1 contract sources). Round 48 found additional unpinned code/test evidence on `feature/e1-minimum-core` and the later grade-grid branch:

- `canvas_viewport_controller.dart` — transient camera scale/translation controller.
- `page_coordinate_system.dart` — page-local logical coordinate system and page/viewport transforms.
- `canvas_viewport_controller_test.dart`, `page_coordinate_system_test.dart`, and `page_canvas_test.dart`.

These are registered as SRC-NEW-132…136. The existing PageCanvas implementation source pin is retained; no duplicate source ID was created.

The E1 branch's Run #34 succeeded on exact commit `fb91be3670de059308895f881663fa6d9fd0a69e` (Analyze, Test, Release APK build and artifact upload). This does not supply physical Android gesture acceptance. The E1 handoff's older Run #9 pending snapshot is superseded by this later CI run, but its physical-device acceptance requirements remain applicable.

### 3.4 Page Flow and grade-grid candidate implementation

The diagnostic and grade-grid branches contain:
- `lib/features/editor/question_page_flow.dart` and `test/question_page_flow_test.dart`;
- SQLite totals close/reopen integration test;
- editor UI integration test;
- question-pagination/grade-grid integration test;
- pending-save/close diagnostic test;
- grade-grid test and page-visual-consistency test.

These sources are registered as SRC-NEW-137…144. They are branch-local implementation/test evidence, not proof that the current working branch has these changes. The planner implements whole-question placement with a maximum page count and question capacity; it must be checked against the approved Page Flow and E7 semantics before any port or acceptance claim.

The diagnostic SQLite workflow and test are separately pinned. Run #1 succeeded on exact diagnostic branch commit `e0161e4bbcd1845bdf8e456e7a573be25edb1299`, but its workflow ran only the isolated SQLite close/reopen test.

The later `fix/e1-grade-grid-12-requirements` branch is PR #2, OPEN/DRAFT/UNMERGED. Run #198 succeeded on its exact head `1b16ea901506bfaf7c35c567cef6df52904bac42` (Analyze, complete test suite, APK build and artifact upload). The PR body still requires Android visual verification and explicitly prohibits merge until acceptance. A green branch CI run is not merge or device acceptance.

The grade-grid acceptance matrix itself was already pinned as SRC-NEW-045; it was deliberately not duplicated.

### 3.5 Text Engine and rendering diagnostics

The following branch-only or newly versioned evidence is registered:
- `test/letter_spacing_source_diagnostic_test.dart` (SRC-NEW-146) — authored source-capture diagnostic; no CI run found for its branch head.
- `test/engine_poc/native_text_engine_corpus_test.dart` (SRC-NEW-147) — authored native Flutter corpus test; no exact-head run found.
- `test/engine_poc/production_bidi_wrap_reproduction_test.dart` from the TextPainter parity branch (SRC-NEW-148) — test source, not a passing acceptance result.
- `docs/offset_probe_deltas_run705.csv` (SRC-NEW-149) — diagnostic measurements.
- A distinct `PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` revision on `phase-2/text-engine-v1.2` (SRC-NEW-150, blob `8e53443...`). The existing SRC-OLD-072 pin is correct for the separate `phase-2/shared-text-test-corpus` branch (blob `93d4788785fc99c5410c9e749ef5a1cd967e96fe`); the two branch revisions must not be conflated.

The Text Engine v1.2 branch Run #5 succeeded on exact commit `81f621169e7b6fc858f3e5a499a931a4a8501230`. The TextPainter parity branch Run #6 failed at the Test stage on exact commit `baa5d809fca8b3485f2169b48f5b641d0010853f`; Analyze passed and Build was skipped. This does not prove a universal root cause or a production fix. The complete branch includes a larger set of isolation/confirmation tests; their paths and blob identities were tree-inspected, while the already registered root-cause report remains the controlling narrative source.

### 3.6 CI workflow and artifact-control branch differences

- Current `phase-2-engine-map` workflow blob: `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95`. It runs root-level `flutter analyze --no-fatal-infos`.
- `fix/ci-isolate-root-analysis-2026-12-01` workflow blob: `7f5630010a7aec9bdd96f95b830962444e34e7ac`. It splits analysis into `flutter analyze lib` and `flutter analyze test`, but its push trigger is only `main`; no run was found for that branch head. It is an unverified candidate, not an adopted fix.
- `work/header-reference-alignment` contains a separate `flutter-quality.yml` workflow; no run was found for its head.
- `diagnostic/isolate-sqlite-close-reopen` contains a manual diagnostic workflow whose scope is the isolated SQLite test.
- The maintenance branch contains a read-only artifact-audit workflow. The CI-fix branch contains a manually dispatched APK cleanup workflow with a default validate-only mode and explicit deletion confirmation. Neither workflow was run, and neither was copied to the working branch.

These workflows are registered as branch evidence only. No workflow file was modified.

### 3.7 Correction to Round 47 CI record — automatic Run #1278

After Round 47's final documentation commit, GitHub automatically triggered the existing push workflow on the resulting `phase-2-engine-map` head:

- Run #1278, ID `46994886084`.
- Exact head: `59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87`.
- Event: `push`.
- Conclusion: FAILURE at Analyze.
- Test and Build steps were skipped; no artifact was produced.
- The workflow blob remained `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95`.

Round 47 did not manually dispatch CI, but its documentation pushes did cause this automatic run. Therefore the Round 47 statement that no CI was performed requires qualification. The failure annotation for Run #1278 was not independently retrieved; do not claim it has the identical diagnostic as the earlier Run #1265 without the run-specific log. The current branch CI state is **FAILED**, not green.

Run #1278 is registered as SRC-NEW-160. Run #1279 / ID `47030732764` was automatically triggered by the Round 48 report-creation commit `e698868725726a13e6a5252d4749412cf657f90b`; it also failed at Analyze, with Test/Build skipped and no artifact. Its exact-head record is SRC-NEW-162. The current workflow and unverified candidate workflow are registered as SRC-NEW-158/159.

### 3.8 Final documentation reconciliation boundary

The final multi-file audit reconciliation is documentation-only. Its commit message uses GitHub's `[skip ci]` convention to avoid a third redundant root-level analysis run on documentation-only edits. This does not repair the workflow or change the failed status of the latest automatic run (#1279); no tests/build are claimed.

## 4. Existing sources deliberately not duplicated

The tree comparison confirmed that several previously discovered branch sources are already registered:
- E1 workspace/camera/coordinate and checklist documents: SRC-NEW-111…118.
- PDF responsibility-transfer draft and existing E1 research: SRC-NEW-110 and the earlier E1 research source.
- G3 closeout plans/edge ledgers/workflow and Run #932: SRC-NEW-119…124.
- Grade-grid acceptance matrix: SRC-NEW-045.
- E6 accepted contract: SRC-NEW-019.
- Text shared corpus and its original contract revision: SRC-OLD-071/072.
- Text root-cause report: SRC-OLD-070.
- Feature parity, PDF exporter, dynamic side panels, and legacy project registers: their existing SRC-OLD pins.

The stale Phase 2.5 scope file found in older branch trees remains superseded. It does not restore Phase 2.5 or override current phase decisions.

## 5. New source-register additions

SRC-NEW-126…162 register the branch-only documents, code/test files, workflows and exact CI evidence described above. SRC-NEW-163 is this Round 48 report. The total register becomes **249 unique SRC IDs**: 94 SRC-OLD and 155 SRC-NEW. The INV register remains **318 unique IDs**: 165 INV-OLD and 153 INV-NEW.

No new INV was justified by this branch census. Newly discovered code and tests are evidence for existing requirement clusters; they are not automatically new requirements or approved implementation.

## 6. Progress and closure boundary

Progress percentages remain unchanged; no approved cumulative calculation supports a new value:

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**

Round 48 completes the 48-branch recursive tree census and path/blob comparison. It does not close semantic review of every changed source file, E1–E7 functional audits, shared-system audits, Core/G3, or Phase 2.

## 7. Explicit non-actions

- No product source code or test file was modified.
- No test command was executed by this audit.
- No CI workflow was manually dispatched. Automatic push Run #1278 on the Round 47 final head and Run #1279 on the Round 48 report-creation head both failed at Analyze; Test and Build were skipped and no artifact was produced.
- No workflow fix was applied.
- No APK was built or downloaded by this audit.
- No branch was merged or deleted.
- No changes were made to the legacy repository.
- No L1/L2/L3 allocation, API/schema freeze, implementation authorization, Phase 2 closure, Phase 3 opening, or Phase 2.5 revival occurred.

## 8. Next bounded action — Round 49

Proceed to the E1–E7 functional audit closure pass:
1. Reconcile the newly pinned branch evidence against each engine's existing functional audit register.
2. Separate approved contracts from branch-local code candidates, authored tests, exact-head CI and physical acceptance.
3. Resolve source conflicts and stale branch proposals without porting code.
4. Record each engine's remaining owner decisions, cross-system dependencies, acceptance tests and evidence gaps.
5. Keep the shared-system audit and Source of Truth/Document Core precedence investigation separate; do not begin L1/L2/L3 allocation.

Round 49 must not use branch CI success as a substitute for current-branch acceptance or physical-device evidence.
