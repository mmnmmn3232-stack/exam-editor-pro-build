# Legacy Repository Branch and Cross-Repository Identity Reconciliation — Round 54

**Date:** 2026-12-03  
**Target repository:** `Xhdkxnnd/exam-editor-pro`  
**Comparison base:** `phase-2-engine-map`  
**Scope:** Cross-repository branch-lineage and exact-source identity checks supporting the comprehensive feature-and-decision inventory.

## 1. Legacy branch coverage

The legacy repository returned 35 branch refs, including the comparison base `phase-2-engine-map`. Compared the other **34 refs** against that base.

- **32 refs are diverged**.
- **2 refs are behind** with no ahead-only delta: `feature/question-formatting-controls` and `fix/arabic-template-overflow`.
- The compared refs cover the architecture, diagnostic, bilingual/template, question-side-panel, pagination, E1 minimum-core, legacy-import, math-symbol, vector-PDF, parity-audit, text-engine/corpus/BiDi/TextPainter, maintenance, rollback and header-alignment families.
- The branch refs are historical alternatives/iterations. A diverged branch is not a merge, PR acceptance, passing CI, production integration or owner approval.

The compare endpoint supplied path-level change statistics. Semantic claims are therefore restricted to the already pinned source files whose exact blobs were fetched and verified below.

## 2. Exact cross-repository source identity checks

Fetched the following files from the corresponding legacy refs. Their blob SHAs exactly match the existing inventory pins:

| Source | Legacy ref | File | Exact blob SHA | Existing inventory pin |
|---|---|---|---|---|
| Legacy importer | `feature/legacy-data-import` | `lib/data/legacy_import_service.dart` | `e99a98ddb667f91775c6d3eb98c508e1b2d3e0a6` | SRC-OLD-075 |
| Vector PDF exporter | `feature/vector-pdf-export` | `lib/services/exam_pdf_exporter.dart` | `477f365b7fcce8aa9fb13b45218fa9e5eca49ddc` | SRC-OLD-079 |
| Exact-template variant | `feature/exact-official-exam-template` | `lib/widgets/exam_paper_template.dart` | `1e76fc405fb583464c356b240ae2a63f0f4977fc` | SRC-OLD-087 |
| Header-alignment variant | `work/header-reference-alignment` | `lib/widgets/exam_paper_template.dart` | `192980c08cf8c8353566c5f01a4b2d17d78b5cb2` | SRC-OLD-083 |
| Legacy feature parity audit | `rebuild/feature-parity-audit` | `docs/rebuild/FEATURE_PARITY_AUDIT.md` | `fedd3d2fcd75fb8d72ca5467177ef5a6576f6135` | SRC-OLD-067 |

The exact matches establish that the corresponding inspected Build-repository files are byte-identical to these Legacy-repository source pins. They do not establish that the branch is merged or that its behavior is accepted in the current working branch.

## 3. Inventory implications

- The legacy importer remains the same partial branch-only implementation already reconciled to INV-OLD-131/132. No new migration capability is counted.
- The vector PDF exporter remains the same unmerged PoC already reconciled to INV-OLD-166 and PDF research INV-NEW-142. No renderer or PDF responsibility decision is added.
- The two template source files remain two distinct, byte-stable branch variants. Their exact cross-repository identity does not make either variant the approved official template; retain INV-OLD-167 and INV-NEW-147/148.
- The parity audit is the same reverse-engineered evidence record already pinned as SRC-OLD-067. It remains subject to its documented source-versus-runtime limitations.
- No new canonical INV item is required, and no duplicate source record is required for the five exact matches.

## 4. Register and boundary

- **New canonical INV records:** 0.
- **New legacy feature source records:** 0; all five exact blobs were already pinned.
- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, merge or CI dispatch was changed or executed.
- No L1/L2/L3 allocation, phase transition, Document Core closure, Command & History unhold or G3 closure occurred.
- This batch completes the listed branch-ref comparison and five targeted identity checks only. It does not close the remaining R0–R9 inventory workstreams or claim a full semantic review of every commit in all 34 refs.

## 5. Next bounded action

Round 55: reconcile the remaining cross-repository branch-specific source deltas that are not covered by the existing exact pins, then refresh the R0–R9 evidence map without changing owner-approved scope or entering implementation.
