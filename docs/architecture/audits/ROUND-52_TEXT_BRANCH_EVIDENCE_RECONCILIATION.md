# Round 52 — Text branch evidence and CI reconciliation

**Date:** 2026-12-03  
**Repositories:** `Xhdkxnnd/exam-editor-pro`; `mmnmmn3232-stack/exam-editor-pro-build`  
**Status:** PARTIAL AUDIT COMPLETE — text inventory remains OPEN

## 1. Scope

Continue Round 51 by reconciling the production BiDi reproduction, shared text corpus and Text Engine v1.2 branch evidence with exact PR/CI status and current inventory source pins. This is evidence reconciliation, not a renderer selection, contract approval, production repair or test execution by this audit.

## 2. Production BiDi reproduction — PR #25

- PR #25 is **OPEN / DRAFT / UNMERGED**, targeting legacy `main`.
- Exact head: `bea8f7cc15ccb48d904c3723009518712811ccc8`.
- GitHub workflow Run #583 / ID `44911292749` was fetched for that exact commit and is **completed / success**.
- The test file `test/engine_poc/production_bidi_wrap_reproduction_test.dart` has identical blob SHA `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d` in the Legacy and Build repositories.
- The test constructs a production-shaped widget fixture using a 475-unit element, 5-unit outer padding and 14-unit inner padding, then logs RenderParagraph and TextPainter geometry for T05-02/T05-03. Its assertions verify that the widget exists and has positive height; it does not assert which side punctuation must occupy, does not establish a universally correct result, and does not prove the complete production editor path.
- The test therefore validates the diagnostic harness on that exact commit, not the defect's root cause or a production fix. The PR body itself describes the fixtures as reconstructed approximations and makes no root-cause claim.
- The associated `QuestionLayout` source blob `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` is already pinned under `SRC-OLD-093`; it builds TextPainter style from font size, height, weight and italic state, and accepts a caller-supplied width/direction/alignment. The test's geometry logs must not be elevated into a claim that the production measurement and render paths are now equivalent.

## 3. Shared Text Engine corpus — PR #24 and 102-case matrix

- The shared corpus document on `phase-2/shared-text-test-corpus` is source-pinned as `SRC-OLD-071`. It defines **102 planned cases across ten suites**, labels each case initially **Not run**, and explicitly states that the corpus is test design, not a test run.
- The document's native Flutter starter section maps a 17-test subset and records **0/17 tests verified in that workflow**. That local status statement is not the status of the complete 102-case matrix.
- PR #24 is **OPEN / DRAFT / UNMERGED**. Its body describes the starter as 34 authored tests after the additional 17 cases, while the 102-case matrix remains open.
- Exact PR #24 head `e282615785abcab664a15226419d1d388d8a1a8b` has workflow Run #532 / ID `44791398754`, fetched as **completed / success**. The cumulative source register already records Analyze, Test, APK build and artifact upload success on that exact head under `SRC-OLD-044`.
- These facts are compatible when kept at their proper evidence levels: the smaller authored test suite passed on the exact PR head; the 102-case shared corpus remains unexecuted/unaccepted as a whole. The run does not prove Android physical IME/caret behavior, automatic-kashida visual quality/performance, PDF shaping/extraction, preview/PDF parity or physical print.

## 4. Text Engine v1.2 contract and technology boundary

- The contract draft on `phase-2/text-engine-v1.2` has blob SHA `8e53443d522a53e0fd32ff24afea2e9e890675a1` in both repositories. It is explicitly an **engineering proposal**, not approved for production implementation.
- Build workflow Run #5 / ID `45608019567` was verified against exact commit `81f621169e7b6fc858f3e5a499a931a4a8501230` using the `push` event: **completed / success**. The default pull-request event lookup returned no run; the push-event lookup found the recorded run. This CI result validates that branch snapshot only and does not approve the draft contract.
- The branch `pubspec.yaml` blob is identical to `main` (`7e839baf2536f905bdb1296ec49e1943a3a81ea9`); the app still pins `pdf: ^3.11.3`. The draft discusses `pdf_text_shaper` as a candidate whose documented install example requires `pdf ^3.13.0`. The draft explicitly says not to upgrade the dependency until a controlled PoC and minimum-toolchain decision justify it.
- The PDF shaping candidate and its compatibility gate are already represented by the existing research source `SRC-NEW-097`; the v1.2 contract revision is already pinned as `SRC-NEW-150`. No dependency, package or renderer selection is created by this round.

## 5. PR lineage and evidence status

- PR #23 is **CLOSED / UNMERGED / DRAFT** and its body says it was superseded by corrected PR #24 so CI could be retriggered after the lint fix.
- PR #24 remains **OPEN / DRAFT / UNMERGED**; exact-head Run #532 passed.
- PR #25 remains **OPEN / DRAFT / UNMERGED**; exact-head Run #583 passed.
- Build Text Engine v1.2 Run #5 passed on its recorded exact commit. It is not a merge or approval event.
- No source in these branches is promoted to current working-branch implementation or device/PDF/print acceptance.

## 6. Inventory reconciliation and source pins

No new feature requirement or approved architecture decision was found. Existing canonical items remain controlling: `INV-OLD-096` (Text Engine boundary), `INV-OLD-111` (fixture-scoped BiDi defect), `INV-OLD-112` (measurement/render discrepancy without proven full cause), `INV-OLD-113` (evidence-level separation), and `INV-OLD-134` (approval-status governance).

New source records:

| Source ID | Repository / ref | File / evidence | Blob / commit | Evidence status |
|---|---|---|---|---|
| SRC-OLD-102 | Legacy / phase-2/production-bidi-wrap-reproduction | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d` | Diagnostic-only fixture test; same blob in Build repository |
| SRC-OLD-103 | Legacy / phase-2/text-engine-v1.2 | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `8e53443d522a53e0fd32ff24afea2e9e890675a1` | Proposal only; same blob as Build SRC-NEW-150 |
| SRC-OLD-104 | Legacy / PR #23 | Closed draft PR; explicitly superseded by PR #24 | Head branch `phase-2/native-flutter-test-starter` | No merge; retained only for PR lineage |
| SRC-NEW-195 | Build / phase-2/production-bidi-wrap-reproduction | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d` | Diagnostic-only fixture test; same blob as Legacy SRC-OLD-102 |

Existing source records revalidated: SRC-OLD-044 (PR #24 / Run #532), SRC-OLD-045 (PR #25 / Run #583), SRC-OLD-071 (102-case corpus), SRC-OLD-072 (older contract revision), SRC-NEW-097 (PDF shaping research), SRC-NEW-150 (v1.2 contract revision), and SRC-NEW-154 (Build Run #5).

## 7. Boundaries and next action

- No application code, test, workflow, dependency, schema, API, database, asset or branch ref was changed.
- No test command or manual CI dispatch was run; only existing PR/CI records were fetched.
- No renderer, PDF shaper, dependency upgrade, contract, L1/L2/L3 allocation, merge or phase transition was approved.
- No new INV record was needed. This round adds four source records and clarifies evidence relationships among existing records.
- Next: Round 53 — continue semantic review of remaining unpinned feature-bearing branch and commit deltas, deduplicating repeated source blobs across both repositories and reconciling the remaining R0–R9 inventory workstreams.
