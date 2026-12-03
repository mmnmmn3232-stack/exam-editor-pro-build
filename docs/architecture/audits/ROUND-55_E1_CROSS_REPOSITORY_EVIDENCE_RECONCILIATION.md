# E1 Branch and Cross-Repository Evidence Reconciliation — Round 55

**Date:** 2026-12-03  
**Repositories:** `mmnmmn3232-stack/exam-editor-pro-build`; `Xhdkxnnd/exam-editor-pro`  
**Comparison base:** `phase-2-engine-map`  
**Scope:** E1 branch-lineage, source identity, and evidence-authority reconciliation within the comprehensive feature/decision inventory.

## 1. Branch lineage and availability

- The legacy repository's E1 branch search returns only `feature/e1-minimum-core`. The other named E1 branches used by Build evidence (`feature/e1-workspace-clean`, `feature/e1-camera-system-acceptance`, `feature/e1-safe-area-grades`) are not present in the enumerated Legacy branch refs.
- `feature/e1-minimum-core` is diverged from `phase-2-engine-map` in both repositories. Legacy comparison: 214 ahead / 224 behind. Build comparison: 237 ahead / 1285 behind (the Build working branch has a different later history). These are historical branch-lineage counts, not feature counts or acceptance.
- The Legacy and Build E1 minimum-core contract and the three principal canvas implementation files were fetched from the same named branch in each repository. The exact blob identities match as listed below.

## 2. Exact cross-repository source identities

| Source | File | Exact blob SHA | Existing inventory evidence |
|---|---|---|---|
| E1 minimum-core contract | `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md` | `47db6d70f0b6a189b9fd30cee94b4138403ac159` | SRC-OLD-032 / SRC-OLD-065 |
| Page coordinate system | `lib/features/editor/canvas/page_coordinate_system.dart` | `6950f7d787a01876c30e377832a2d3bc9b68beaf` | SRC-NEW-133 |
| Transient camera controller | `lib/features/editor/canvas/canvas_viewport_controller.dart` | `a0461394c488ca604dd5cb12b3b017ccbf5afa51` | SRC-NEW-132 |
| Page canvas interaction layer | `lib/features/editor/canvas/page_canvas.dart` | `f85d840837b4ce6fc49768439be0ed8a8454932f` | SRC-OLD-082 |

Each listed blob was fetched from both repositories at `feature/e1-minimum-core` and returned the same SHA. The Build-side source pins remain valid; the additional Legacy match is identity evidence, not a new implementation or a separate feature.

## 3. Semantic boundary confirmed by source

### 3.1 Minimum E1 core

The minimum-core contract defines a finite 595×842 page-local coordinate frame, top-left origin, positive X right and positive Y down. RTL affects text layout but does not mirror page geometry. It separates transient viewport scale/translation from persisted element coordinates, requires forward/inverse transforms and page-space hit testing, and defines single-element selection/move/resize with bounded geometry, preview-only updates and one host commit at gesture completion.

The contract explicitly excludes canonical document schema/persistence, text shaping/editing, question semantics, pagination, PDF generation and Undo/Redo. Its exit gate requires exact-commit automated coordinate/gesture evidence, analyzer/build evidence, physical Android gesture checks, proof camera changes do not mutate document geometry, and E2 host integration. The contract states that authored tests are not passing evidence and that minimum E1 does not close full E1.

### 3.2 Owner-approved camera acceptance contract

The Build-only `E1_CAMERA_SYSTEM_ACCEPTANCE.md` (already pinned as SRC-NEW-116) is a requirement/acceptance contract, not implementation evidence. It adds explicit minimum/maximum zoom, deterministic bounds, Fit to Page/Fit to Width/Reset Camera, viewport-resize behavior, pointer-count transitions, distinct pointer-up/cancel semantics, focal-point stability and an evidence bundle tied to exact source commit, tests, CI and physical Android device details.

### 3.3 Owner-approved workspace interaction contract

The Build-only `E1_WORKSPACE_INTERACTION_CONTRACT.md` (SRC-NEW-112; companion review SRC-NEW-113) is marked owner-approved design with implementation not started. It further constrains three coordinate spaces (canonical page, viewport and pointer/touch), immutable question ownership, separate `imageElementId` and E6 `assetId`, fixed header/grid/footer/template regions, question-bound image placement, non-overlap, locked-by-default image interaction and explicit image-edit mode. It delegates durable asset lifecycle, metadata, backup/restore and cleanup to E6 and explicitly excludes implementing the full E6 lifecycle as part of E1 minimum delivery.

These documents are complementary layers, not contradictory replacements: the minimum-core contract defines the bounded Phase 2 canvas primitive; camera acceptance sharpens its testable camera requirements; workspace design adds later question-owned inner-element and image-interaction constraints. Neither later contract proves implementation or silently expands the minimum-core exit gate.

## 4. Canonical inventory reconciliation

- Existing feature decision INV-OLD-142 remains the controlling minimum-E1 boundary. The four exact source identities above support it; no new INV feature is required.
- Existing source pins SRC-OLD-032/065, SRC-OLD-082 and SRC-NEW-132/133 remain sufficient. Exact cross-repository matches are recorded here without creating duplicate source IDs.
- Existing SRC-NEW-112/113 and SRC-NEW-116 remain Build-only approved design/acceptance documents. Their absence from the Legacy branch inventory is recorded as repository provenance, not as evidence that the requirements were rejected.
- No source found in this tranche promotes the E1 implementation to accepted status. Branch existence, code presence, authored tests and owner-approved design are distinct evidence levels.
- No new canonical INV records and no new underlying feature-source pins are introduced. One new source record pins this Round 55 reconciliation report.

## 5. Boundary and next action

- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, merge or CI dispatch was changed or executed.
- No L1/L2/L3 allocation, phase transition, E1 acceptance, Document Core closure, Command & History unhold or G3 closure occurred.
- **Next bounded action: Round 56 — reconcile remaining non-E1 branch-specific deltas and source provenance against the cumulative inventory, then reassess which R0–R9 workstreams have sufficient evidence for closure.** Do not begin implementation or level allocation without explicit owner authorization.
