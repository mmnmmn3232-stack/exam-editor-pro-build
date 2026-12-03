# Build Repository Branch Delta Reconciliation — Round 53

**Date:** 2026-12-03  
**Target repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Comparison base:** `phase-2-engine-map`  
**Scope:** Feature-bearing branch/commit delta reconciliation for the comprehensive feature-and-decision inventory. This is not implementation, test execution, or architecture-level allocation.

## 1. Comparison coverage

Compared 39 historical/build branch refs against `phase-2-engine-map`.

- **37 refs are diverged** from the comparison base.
- **2 refs are behind** the comparison base and contribute no ahead-only delta: `feature/question-formatting-controls` and `fix/arabic-template-overflow`.
- The compared set was: `architecture/modular-editor-foundation`, `diagnostic/isolate-sqlite-close-reopen`, `diagnostic/letter-spacing-source-capture`, `docs/e1-minimum-core-review`, `docs/pdf-responsibility-transfer-draft`, `exception/document-core-g3-unblock-2026-12-02`, `experiment/bilingual-exam-layout`, `experiment/english-layout-and-purple-rules`, `feat/automatic-question-numbering-and-side-dividers`, `feature/automatic-question-pagination`, `feature/e1-camera-system-acceptance`, `feature/e1-minimum-core`, `feature/e1-safe-area-grades`, `feature/e1-workspace-clean`, `feature/exact-official-exam-template`, `feature/legacy-data-import`, `feature/legacy-math-symbol-picker`, `feature/official-exam-template`, `feature/question-formatting-controls`, `feature/rebuild-template-text-layer`, `feature/rebuild-template-text-layer-main`, `feature/v2-background-on-44305341359`, `feature/vector-a4-template-engine`, `feature/vector-pdf-export`, `fix/arabic-template-overflow`, `fix/ci-isolate-root-analysis-2026-12-01`, `fix/core-question-pagination`, `fix/dynamic-side-panels-audit`, `fix/e1-grade-grid-12-requirements`, `fix/grade-grid-five-cases`, `fix/grades-language-fixed-total`, `fix/preserve-side-panels-per-question`, `fix/xml-dependency-resolution`, `g3-closeout-work-2026-12-01`, `maintenance/artifact-audit-2026-11-24`, `rebuild/feature-parity-audit`, `source/main`, `work/e1-three-tracks-clean`, and `work/header-reference-alignment`.

The compare endpoint reports path-level change statistics, not a semantic patch for every commit. Therefore, the 39-ref census is complete for this batch, while semantic conclusions below are limited to the source files actually inspected and the already pinned branch evidence. Shared ancestry and repeated path changes were not counted as separate features.

## 2. Semantic findings and canonical reconciliation

### 2.1 Legacy import remains partial and non-production

Re-read `feature/legacy-data-import/lib/data/legacy_import_service.dart` (already pinned as SRC-OLD-075). The branch importer accepts one SQLite `.db` plus `saveX.xml`, with `save.xml` optional; it reads the legacy `Tuall` table and the three index fields, then maps the three question text/side-label fields and a font-size value into the new document model. The code explicitly excludes legacy headers, logos, font paths, passwords and Tarwesah fields. It is a branch-only migration candidate, not complete parity or accepted production migration.

**Reconcile:** retain INV-OLD-131 and INV-OLD-132. The source confirms the need for explicit, non-destructive, schema-aware migration and reinforces that this importer is not a complete restoration of every legacy preference/asset. No duplicate feature ID is warranted.

### 2.2 Official-template branch variants remain competing historical implementations

Re-read the already pinned source blobs:
- `feature/exact-official-exam-template/lib/widgets/exam_paper_template.dart` — SRC-OLD-087.
- `work/header-reference-alignment/lib/widgets/exam_paper_template.dart` — SRC-OLD-083.

Both construct a 595×842 logical page in code, but their logo placement/size, header slot positions, and text layout differ materially. The exact-template branch places a substantially larger logo in a different region; the header-alignment branch uses a much smaller centered logo and a different set of institutional header slots. These are distinct historical variants, not interchangeable evidence and not an approved amendment to the protected official template.

**Reconcile:** retain INV-OLD-167, INV-NEW-147 and INV-NEW-148. The current official-template geometry and provenance controls remain authoritative. No new template feature or approval is created.

### 2.3 PDF import and PDF output remain separate responsibility questions

Re-read the already pinned `docs/architecture/PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` (SRC-NEW-110) and the vector exporter PoC `feature/vector-pdf-export/lib/services/exam_pdf_exporter.dart` (SRC-OLD-079). The draft distinguishes the older broad PDF-engine proposal from the later seven-engine map, where generated output/printing is shared Export/Print infrastructure. It explicitly leaves PDF acquisition, page-tree/geometry parsing, text extraction, visual preservation and editable reconstruction as distinct import responsibilities requiring ownership decisions. The exporter is a branch-only vector-first candidate with a project JSON attachment; it does not settle the approved renderer or PDF-import contract.

**Reconcile:** retain INV-NEW-142 and INV-OLD-166. The PoC does not add an eighth engine, replace the approved PDF & Print boundary, establish import semantics, or prove production/device/print acceptance.

### 2.4 E1 Workspace contract is approved design, not implemented behavior

Re-read `feature/e1-workspace-clean/docs/project/E1_WORKSPACE_INTERACTION_CONTRACT.md` (SRC-NEW-112). It distinguishes canonical page, viewport and pointer spaces; keeps camera state transient; requires immutable question ownership; distinguishes `imageElementId` from E6 `assetId`; and constrains image import/editing, lock mode, geometry validation and question reorder. Its own phase statement assigns full production workspace interaction to Phase 3 and image lifecycle/import integration to E6 production work.

**Reconcile:** retain INV-NEW-060, INV-NEW-077 and INV-NEW-153. This source is an owner-approved design contract but not proof of implementation or permission to expand Phase 2.

## 3. Cross-branch overlap and evidence limits

- Many E1/grade-grid/side-panel branches share the same editor, template, model and test paths. Their repeated diffs are lineage/iteration evidence, not separate feature counts.
- The branch-only side-panel, grade-grid, pagination, template, legacy-import and symbol-picker work remains unmerged unless a separately verified merge record says otherwise.
- Branch compare status alone does not establish a PR state, CI result, passing tests, production integration, Android-device behavior, PDF correctness or print acceptance.
- No new owner-approved requirement, architecture decision, renderer selection, schema/API contract or technology choice was found in the inspected tranche.
- The comparison was performed against the build repository only in this batch. It does not claim a fresh 39-branch comparison of the legacy repository; legacy source evidence is reconciled through the exact already-pinned source records cited above.

## 4. Register and scope result

- **New canonical INV records:** 0. Existing records are sufficient; duplicate feature IDs would inflate the inventory.
- **New source records from prior branches:** 0. The inspected branch files were already pinned as SRC-OLD-075, SRC-OLD-079, SRC-OLD-083, SRC-OLD-087 and SRC-NEW-110/112.
- The only new source record for this batch is this Round 53 audit report.
- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, branch merge or CI dispatch was changed or executed.
- No L1/L2/L3 allocation, phase transition, Document Core closure, Command & History unhold, or G3 closure occurred.

## 5. Next bounded action

Round 54: continue the remaining branch/commit semantic reconciliation, prioritizing unreviewed branch-only deltas and cross-repository identity checks. Keep feature inventory and decision provenance as the scope. Do not switch to implementation, test execution, Source-of-Truth/Core redesign, or level allocation without explicit owner authorization.
