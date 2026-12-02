# Round 46 — Branch Source and CI Evidence Reconciliation

**Date:** 2026-12-03  
**Repository of record:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Status:** COMPLETE — bounded branch/source/CI reconciliation; overall inventory remains OPEN  
**Pre-round branch HEAD:** `785a847ff77a047edc51d019cd7626fc8ae3daf8`  
**Scope:** newly discovered branch-only E1/PDF/G3 sources, branch census delta, and exact-commit CI evidence. No implementation or phase transition.

## 1. Preflight and controlling baseline

- Re-fetched the live `phase-2-engine-map` branch and compared it with the handoff's Round 45 checkpoint `785a847ff77a047edc51d019cd7626fc8ae3daf8`.
- GitHub compare returned **IDENTICAL** before Round 46 writes (ahead 0 / behind 0).
- The controlling inventory remained open at R0 91%, R1 99%, R2 99%, overall 85%.
- No prior-round asset/font checks or Round 45 phase-gate edits were repeated.

## 2. Branch census delta

A fresh branch search returned:

| Repository | Branches |
|---|---:|
| Build repository | 48 |
| Legacy repository | 35 |

The build repository has 14 branch names not present in the legacy repository's current branch list:

1. `diagnostic/isolate-sqlite-close-reopen`
2. `docs/e1-minimum-core-review`
3. `docs/pdf-responsibility-transfer-draft`
4. `exception/document-core-g3-unblock-2026-12-02`
5. `feature/e1-camera-system-acceptance`
6. `feature/e1-safe-area-grades`
7. `feature/e1-workspace-clean`
8. `fix/ci-isolate-root-analysis-2026-12-01`
9. `fix/e1-grade-grid-12-requirements`
10. `fix/grade-grid-five-cases`
11. `fix/grades-language-fixed-total`
12. `g3-closeout-work-2026-12-01`
13. `source/main`
14. `work/e1-three-tracks-clean`

The legacy repository has one branch name not present in the build repository:

- `rollback/version-492` — comparison against legacy `main` returned **behind by 152 / ahead by 0**, with no unique commits. It contributes no branch-only content beyond history already reachable from legacy `main`.

**Interpretation:** branch-name presence is not merge, approval, implementation, or acceptance evidence. This round inspected the branch-only documents and exact CI evidence that could materially affect current inventory decisions. The remaining implementation/experiment branches still require staged tree and commit review; the branch census is not a claim that all 48 trees have been exhaustively audited.

## 3. E1 workspace and camera source reconciliation

The following sources exist on build-repository feature branches and are not part of the current `phase-2-engine-map` branch.

| Source | Branch / blob SHA | Classification and disposition |
|---|---|---|
| E1 Workspace Scope Amendment | `feature/e1-workspace-clean` / `f159aa22ac84b1359a9279a5dc287278f9673984` | Owner-approved product requirements; implementation not started |
| E1 Workspace Interaction Contract | `feature/e1-workspace-clean` / `c94580fb2cea62d4e0f9ef7a8b461e28f40a8d47` | Owner-approved design contract; implementation not started |
| E1 Workspace Interaction Contract Review | `feature/e1-workspace-clean` / `e017e056a2eed8b0d180ff96c070f567d8c51071` | Engineering review complete; no blocking contradiction; companion element contract required |
| E1 Internal Element Contract | `feature/e1-workspace-clean` / `234925761e05c41dc84228dac0478bc670061d1f` | Documentation-only design contract; owner approval and implementation are not asserted |
| E1 Coordinate System and Camera Contract | `feature/e1-workspace-clean` / `b793c71ac2721d7a6f97545dd84df00895fab1c2` | Candidate conventions only; several decisions remain open in this historical branch document |
| E1 Camera System Acceptance | `feature/e1-camera-system-acceptance` / `4ca10a4ef4d894d4afb46446cac98a2c2b427ac3` | Owner-approved minimum-E1 acceptance requirement; no implementation/test/device acceptance asserted |
| E1 Legacy Branch Port Review | `feature/e1-workspace-clean` / `c81b4b91479fb7e418c9e8d697c7156ec778be3a` | File-by-file technical port review; recommends against wholesale merge/cherry-pick of the old E1 branch |
| E1 Minimum Core Execution Checklist | `docs/e1-minimum-core-review` / `6a321748e7f0ed449b7baa856ed909badb96374c` | DRAFT — NOT APPROVED FOR EXECUTION; contains historical Phase 2.5 gate wording and older main-branch references |

### 3.1 Canonical reconciliation

- The approved workspace scope requires a dedicated **Workspace** action between Question Management and Paper Formatting, with the three actions kept equal in size and the existing outer exam page/template preserved.
- The workspace is an E1 interaction surface for eligible inner content. Question containers and fixed paper regions are not freely transformable objects.
- Question reordering remains in **Question Management**, not as a canvas drag operation. A reorder moves the complete semantic question and preserves its content, marks, relationships and asset references.
- The interaction contract distinguishes `imageElementId` (placement in a question) from E6 `assetId` (managed asset identity), and preserves immutable question ownership during E1 interaction.
- E1 owns camera/viewport and placement interaction; E6 owns acquisition, asset identity and lifecycle; E7 owns question membership/order/semantics; Document Core remains canonical admission authority.
- The camera acceptance document is an owner-approved requirement only. Its explicit evidence rules prohibit inferring acceptance from authored tests, analyzer/build success, or an APK alone.
- The internal-element contract is a documentation-only companion specification; it must not be promoted to owner-approved implementation authority without the appropriate gate.

### 3.2 Stale and superseded statements in branch-only documents

- The coordinate/camera candidate document still says C1 origin/axes and C2 canonical unit are open, and contains a Phase 2.5 reference. The current controlling Phase 2 decisions already settle P1 and P2, while Phase 2.5 is abolished. The later current-branch decisions control; do not revive the old C1/C2 opening status or Phase 2.5.
- The workspace engineering review also refers to a Phase 2.5 boundary. That clause is superseded by the current four-phase model; the substantive E1/E6/E7 ownership review remains useful.
- The E1 minimum-core checklist is explicitly unapproved and still lists a mandatory Phase 2.5 gate. It is not a controlling checklist and must not be copied into the current roadmap.
- The legacy port review explicitly rejects wholesale transplantation of the old E1 branch, including unrelated grade-grid, template, model and settings changes. Treat it as technical port evidence, not permission to merge.

**Inventory disposition:** existing E1 records are refined rather than duplicated. `INV-NEW-077`, `INV-NEW-060` and `INV-NEW-091` are linked to these sources. A distinct canonical item is added for the dedicated Workspace entry point as `INV-NEW-153`.

## 4. PDF responsibility-transfer draft

Source: `docs/architecture/PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` on `docs/pdf-responsibility-transfer-draft`, blob `d90cb71ab564ef08036028bb85508c555b743cee`.

**Status:** Draft for architectural review — not approved.

The draft confirms the taxonomy distinction:

- The older modular architecture described a standalone PDF engine plus separate Export/Print.
- The later Phase 2 map defines seven engines E1–E7 and classifies PDF output/printing as shared infrastructure; the audit heading “PDF/Export Engine” does not create an eighth engine.
- PDF output/print ownership does not automatically assign PDF file decoding, page-tree parsing, source geometry preservation, or text extraction.
- The draft identifies an unresolved PDF-import responsibility/orchestration gap and proposes further responsibility-by-responsibility review.

This is consistent with existing `INV-NEW-142`; it does not approve a new engine, parser, import schema, OCR scope, or implementation. Add it as a corroborating draft source to `INV-NEW-142`, not as a new approved feature.

## 5. Document Core / G3 branch evidence

The branch `g3-closeout-work-2026-12-01` contains later branch-specific evidence not present in the current `phase-2-engine-map` copies:

- Command & History plan blob: `4546eb182c3e1b741cf0425429b075455cb9ddfb`, including G3 Round 56.
- Shared-system integration edge ledger blob: `0a795cfa48e504df2a972c09c385e6ce5c2c9826`, including G3 Rounds 55 and 56.
- Flutter CI workflow blob: `2fa7f0bdea0d20bf8cfa5471166d45aee6a8b797`.

### 5.1 G3 Round 55 — CI baseline configuration

The branch-specific workflow:
- adds `g3-closeout-work-2026-12-01` to the push trigger;
- scopes root static analysis to `flutter analyze lib test --no-fatal-infos`, avoiding accidental traversal into the separately packaged `poc/e5_renderer`;
- does not claim G3 production implementation or blocker closure.

### 5.2 G3 Round 56 — mutation ingress and persistence bypass

The branch-bound source map identifies four direct persistence ingress paths:

1. Editor save: `ExamEditorPage._save()` → `ExamDatabase.instance.save(_document())`.
2. New exam: `ExamHomePage._create()` → direct database save before opening the editor.
3. Backup restore: asset files are restored, then `ExamDatabase.instance.save(ExamDocument.fromMap(map))` is called.
4. Legacy import: `LegacyImportService.pickAndImport()` → direct database save after conversion.

PDF import opens an unsaved document in the editor and subsequently inherits the editor's direct-save route; it is not established as a separate direct database writer.

The inspected persistence primitive uses `ConflictAlgorithm.replace`; no operation ledger, expected revision/CAS, exact-candidate receipt, or History publication boundary is present on these routes. Backup restore also spans filesystem assets and SQLite without an evidenced cross-store recovery protocol.

**Disposition remains unchanged:** BLK-CH-G3-01…05 OPEN; Document Core and Persistence OPEN; Command & History PHASE HOLD; G3 NOT MET. This is branch-bound source inspection, not runtime crash proof or authorization to modify producers.

### 5.3 Exact CI evidence on the G3 branch

- Commit: `bc913af4d227787ac91bf06e9332c1d7f7f74313`.
- Push workflow: Run #932 / ID `46744486020`.
- Result: `success`; the single `verify` job passed.
- Log confirms Analyze passed, **89 tests passed**, Release APK build passed (`app-release.apk`, reported 66.3 MB), and artifact upload passed.
- Artifact: `professional-exam-editor-apk`, ID `15542100284`, uploaded ZIP size 31,398,882 bytes, SHA-256 `dd01321ba1749f805ff44b0b1d35e20de43b87dd88fd53c36ca3ba0a5a82e8d2`.
- The run's artifact metadata binds it to branch `g3-closeout-work-2026-12-01` and the exact commit above.

This is valid CI/build evidence for that G3 branch commit only. It is not current `phase-2-engine-map` CI, not PR #22 head CI, not a merge, and not handset/PDF/physical-print acceptance.

## 6. Current working-branch CI state — exact-head correction

The current `phase-2-engine-map` checkpoint `785a847ff77a047edc51d019cd7626fc8ae3daf8` has a push Flutter CI run:

- Run #1265 / ID `46983892215`.
- Conclusion: **failure**.
- `Resolve dependencies` succeeded; `Analyze` failed.
- Root analyzer traversed the nested E5 PoC and reported unresolved imports for `package:val_latex_flutter/val_latex_flutter.dart` in:
  - `poc/e5_renderer/lib/main.dart:3:8`
  - `poc/e5_renderer/test/renderer_poc_test.dart:3:8`
- Test and APK build steps were skipped; no artifact was produced.

This identifies a repository/workflow-boundary failure on the current branch. It does not establish a defect in the production E5 engine. The G3 branch's scoped analyzer change is a candidate diagnostic/reference only; it has not been applied to `phase-2-engine-map` and must not be silently transplanted during this inventory round.

The exact PR #22 head `2d8031babb045acb15ce58fdf50975f7f4a4eba8` has no push or pull-request workflow run returned by the exact-head queries. The successful G3 branch run above is not PR #22 head CI. Preserve `INV-NEW-122` as OPEN/DRAFT and technically unclosed.

## 7. Exact-match and duplicate controls

- The grade-grid 12-item matrix on `fix/e1-grade-grid-12-requirements` has the same blob SHA as existing `SRC-NEW-045` (`274399d4c939f25b643c259b48ad95737973e5b8)); no duplicate source ID is created.
- The E6 accepted architecture contract on `fix/ci-isolate-root-analysis-2026-12-01` has the same blob SHA as existing `SRC-NEW-019` (`20eda9c1c6d928f11628b6cff5772b383fd17ff6)); no duplicate source ID is created.
- The exceptional Document Core G3 scope remains represented by `INV-NEW-122` / PR #22; the branch CI result is recorded separately and does not change the PR's status.
- Legacy `rollback/version-492` has no unique commits relative to legacy `main`; no duplicate legacy feature record is created.

## 8. New source records

| Source ID | Repository / ref | Path or evidence | Blob / run reference | Disposition |
|---|---|---|---|---|
| SRC-NEW-110 | Build / `docs/pdf-responsibility-transfer-draft` | `docs/architecture/PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` | `d90cb71ab564ef08036028bb85508c555b743cee` | Unapproved PDF responsibility research; corroborates INV-NEW-142 |
| SRC-NEW-111 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_SCOPE_AMENDMENT.md` | `f159aa22ac84b1359a9279a5dc287278f9673984` | Owner-approved E1 workspace requirements; implementation not started |
| SRC-NEW-112 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_INTERACTION_CONTRACT.md` | `c94580fb2cea62d4e0f9ef7a8b461e28f40a8d47` | Owner-approved interaction design; implementation not started |
| SRC-NEW-113 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_INTERACTION_CONTRACT_REVIEW.md` | `e017e056a2eed8b0d180ff96c070f567d8c51071` | Engineering review; companion element contract required |
| SRC-NEW-114 | Build / `feature/e1-workspace-clean` | `docs/project/E1_INTERNAL_ELEMENT_CONTRACT.md` | `234925761e05c41dc84228dac0478bc670061d1f` | Documentation-only companion design; not implementation approval |
| SRC-NEW-115 | Build / `feature/e1-workspace-clean` | `docs/project/E1_COORDINATE_SYSTEM_AND_CAMERA_CONTRACT.md` | `b793c71ac2721d7a6f97545dd84df00895fab1c2` | Candidate coordinate/camera proposal; P1/P2 and Phase 2.5 statements require current-decision reconciliation |
| SRC-NEW-116 | Build / `feature/e1-camera-system-acceptance` | `docs/architecture/E1_CAMERA_SYSTEM_ACCEPTANCE.md` | `4ca10a4ef4d894d4afb46446cac98a2c2b427ac3` | Owner-approved minimum E1 camera acceptance requirement; no implementation evidence |
| SRC-NEW-117 | Build / `feature/e1-workspace-clean` | `docs/project/E1_OLD_BRANCH_PORT_REVIEW.md` | `c81b4b91479fb7e418c9e8d697c7156ec778be3a` | File-by-file technical port review; no wholesale port |
| SRC-NEW-118 | Build / `docs/e1-minimum-core-review` | `docs/project/E1_MINIMUM_CORE_EXECUTION_CHECKLIST_DRAFT.md` | `6a321748e7f0ed449b7baa856ed909badb96374c` | Unapproved checklist draft; stale Phase 2.5 gate wording |
| SRC-NEW-119 | Build / `g3-closeout-work-2026-12-01` | `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `4546eb182c3e1b741cf0425429b075455cb9ddfb` | Branch-specific G3 Round 56 mutation-ingress source map |
| SRC-NEW-120 | Build / `g3-closeout-work-2026-12-01` | `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `0a795cfa48e504df2a972c09c385e6ce5c2c9826` | Branch-specific G3 Rounds 55/56 CI and no-bypass evidence |
| SRC-NEW-121 | Build / `g3-closeout-work-2026-12-01` | `.github/workflows/flutter-ci.yml` | `2fa7f0bdea0d20bf8cfa5471166d45aee6a8b797` | Branch-only CI trigger/analyzer-scope change |
| SRC-NEW-122 | Build / `g3-closeout-work-2026-12-01` | Flutter CI Run #932; 89 tests; Release APK and artifact upload | Commit `bc913af4d227787ac91bf06e9332c1d7f7f74313`; Run ID `46744486020`; Artifact ID `15542100284` | Exact-commit CI/build evidence for this branch only |
| SRC-NEW-123 | Build + Legacy | GitHub branch census | Build 48; Legacy 35; 14 build-only names; 1 legacy-only name | Current branch-name inventory; not tree/merge/acceptance proof |
| SRC-NEW-124 | Build / `phase-2-engine-map` | Flutter CI Run #1265 | Commit `785a847ff77a047edc51d019cd7626fc8ae3daf8`; Run ID `46983892215` | Exact-current-head Analyze failure; tests/build skipped; no artifact |

## 9. Round 46 disposition and controls

- Updated existing E1/PDF/G3 inventory items and added only `INV-NEW-153` for the owner-approved dedicated Workspace entry point.
- No duplicate feature or source IDs were created for the already-pinned grade-grid matrix, E6 contract, or PR #22 exceptional scope.
- No Phase 2.5, no eighth engine, no new PDF parser approval, and no G3 closure are introduced.
- No L1/L2/L3 allocation, Phase 3 opening, implementation, schema/API freeze, migration, test authoring/execution, CI dispatch, APK build, merge, or change to the legacy repository occurred in Round 46.
- The CI outcomes recorded here are historical GitHub evidence discovered by inspection; Round 46 itself was documentation/source reconciliation only.
- Branch-level source inspection remains incomplete for the remaining implementation/experiment branches. Do not claim the 48 build branch trees have all been exhaustively reviewed.

**Progress unchanged pending a documented calculation:** R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.

**Next focus:** continue the remaining branch/tree/source-pin and late-decision sweep, especially implementation/experiment branches whose file-level evidence is not yet reconciled. Do not begin L1/L2/L3 allocation.


## 10. Post-save continuity verification

- Refreshed `PROJECT_HANDOFF_AND_CONTINUITY.md` through Round 46, including the 153-item / 210-source count, branch census delta, exact-head CI distinction, and next permitted workstream.
- Updated `SRC-NEW-103` to the new handoff blob.

**Handoff blob SHA:** `7ac20adc78da4a7806dd93e88752135dcb477935`  
**Inventory blob SHA after the source-pin refresh:** `1573c15c4443c0ab2033288d75bff005d834bc61`  
**Inventory update commit:** `ddc798f62873cf64a58a532d4bb1d6c51124f0f5`.

The next session must re-fetch the live branch HEAD before any write; no fixed post-round commit is treated as permanent.


### Inventory cross-link completion

Added the final source cross-links from the question identity/reorder item, G3 policy/evidence item and PR #22 exceptional-scope item to the new Round 46 source records.

**Final inventory blob SHA:** `5ab01928fe0d9c543cd829d9f6136325b7d5beae`  
**Inventory update commit:** `7d309f3e84f82370414805191e9ff7a8235d1aa6`.
