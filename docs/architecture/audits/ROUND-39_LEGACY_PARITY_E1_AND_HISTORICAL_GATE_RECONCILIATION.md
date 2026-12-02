# ROUND-39 — Legacy parity evidence, E1 minimum contract, and historical phase-gate reconciliation

**Project:** Exam Editor Pro  
**Target inventory:** Phase 2–3 Comprehensive Decision & Feature Inventory  
**Round:** 39  
**Date:** 2026-12-03  
**Status:** Completed bounded source-pin and authority-boundary audit; inventory remains open  
**Repositories:** `Xhdkxnnd/exam-editor-pro` (legacy) and `mmnmmn3232-stack/exam-editor-pro-build` (build)

## 1. Scope and method

This round re-fetched eight legacy primary-source files at their recorded paths and refs, compared the returned blob SHA values with the inventory's SRC ledger, and read the material needed to distinguish requirements, implementation evidence, historical closure claims, and current owner-approved phase scope.

The bounded source set was:
- SRC-OLD-015 and SRC-OLD-016 — the two canonical project registers on legacy `main`.
- SRC-OLD-025 and SRC-OLD-026 — requirements v1.1 and the template-layout requirements on `phase-2-engine-map`.
- SRC-OLD-031 — the detailed feature-parity audit on `rebuild/feature-parity-audit`.
- SRC-OLD-032 — the minimum E1 contract on `feature/e1-minimum-core`.
- SRC-OLD-037 and SRC-OLD-038 — historical Phase 2 closure review and implementation schedule/gates on `phase-2-engine-map`.

This is a targeted source-pin audit, not a recursive verification of all legacy branch trees, all 195 source IDs, or the 727 medium-band semantic candidate pairs.

## 2. Exact source-pin results

**8/8 fetched files matched the canonical SHA recorded in the inventory.**

| Source ID | Exact repository/ref | Exact path | Returned blob SHA | Result |
|---|---|---|---|---|
| SRC-OLD-015 | Legacy / `main` | `docs/project/PROJECT_AUDIT_REGISTER.md` | `99a4e017a9b2815d9b02fb504287358cc532b834` | MATCH |
| SRC-OLD-016 | Legacy / `main` | `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` | `7d8e54fddf0ba63b907ce2897ce9527a557eb6fe` | MATCH |
| SRC-OLD-025 | Legacy / `phase-2-engine-map` | `docs/requirements/REQUIREMENTS_SPEC.md` | `20bf11a6977187366e823523805e35c9335df4b4` | MATCH |
| SRC-OLD-026 | Legacy / `phase-2-engine-map` | `docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md` | `bc9132ecf46e84b4d7aa4efbd0fcf32caf4a4fad` | MATCH |
| SRC-OLD-031 | Legacy / `rebuild/feature-parity-audit` | `docs/rebuild/FEATURE_PARITY_AUDIT.md` | `fedd3d2fcd75fb8d72ca5467177ef5a6576f6135` | MATCH |
| SRC-OLD-032 | Legacy / `feature/e1-minimum-core` | `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md` | `47db6d70f0b6a189b9fd30cee94b4138403ac159` | MATCH |
| SRC-OLD-037 | Legacy / `phase-2-engine-map` | `docs/architecture/PHASE-2_FINAL_CLOSURE_REVIEW.md` | `69417b9262eb2d8339dcddd8d8c25c01f9d474a9` | MATCH |
| SRC-OLD-038 | Legacy / `phase-2-engine-map` | `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `b623e39eb7c343589c62674117f897bc72e21043` | MATCH |

The initial lookup attempt using the shortened ref `feature/parity-audit` returned 404. Branch search identified the actual branch as `rebuild/feature-parity-audit`; fetching that exact ref succeeded and matched the recorded SHA. This was a ref-resolution correction only, not a source-ledger defect.

## 3. SRC-OLD-031 — parity audit: what it proves and what it does not

The parity audit's governing rule is stronger than button-presence parity: every old-app function proven by inspection/testing must be documented and independently accepted in the new app; a button alone is not evidence of equivalent behavior.

The source provides detailed reverse-engineering evidence for:
- Question editor fields, per-question formatting metadata, alignment, bold/italic, font selection, font-size selection, math-symbol insertion and stored question JSON.
- Separate header/image editing, including seven header fields and the observed single-image result despite a multi-select picker intent.
- Page viewing/navigation and a PDF path that draws page layouts to PDF canvas; the legacy output path is not itself a modern Android storage contract.
- Document-library CRUD/search/count and grid-column preferences; delete confirmation is evidenced, while related preference/image cleanup is not.
- Font and size inventories, with 60 observed size values and 12 font resources; this is source-reading evidence, not device acceptance or proof of font licensing.
- The old paper is layout-based rather than a single full-page background image; the page tree includes the grade grid, header/footer and question list.

**Critical evidence limits retained:**
1. The parity source explicitly states that the reverse-engineering inventory is not proof of every UI workflow and that runtime tests were not performed for image round-trip, cancellation safety, long-question pagination, force-close recovery, actual PDF inspection/printing, or dependent-data cleanup.
2. The successful decompile/build workflow is not a substitute for Android runtime or print acceptance.
3. The legacy deletion path may leave SharedPreferences and image/file artifacts orphaned. This is a migration/data-lifecycle risk to design safely, not behavior to copy blindly.
4. The multi-image question feature is separately evidenced by a work branch; the header editor's observed behavior must not be conflated with it.
5. The legacy layout-based page construction is evidence for reconstructing measured geometry and rendering behavior; it does not authorize replacing the current approved template or treating an old bitmap as the official full-page artwork.

These distinctions reinforce existing legacy parity and data-integrity records. No new feature ID is required.

## 4. SRC-OLD-032 — minimum E1 contract: precise boundary and gate

The minimum E1 contract is a bounded prerequisite for E2 integration, not a declaration that E1 is complete.

### E1 owns
- Page-local coordinate interpretation and page/viewport transforms.
- Transient viewport camera state (zoom/pan), page-space hit testing and single-element select/move/resize.
- Geometry preview/commit adapter for other engines.

### E1 does not own
- Canonical document schema or persistence.
- Text shaping/content/cursor/IME/paragraph direction/measurement.
- Question semantics, pagination, PDF generation, Undo/Redo policy or geometry mathematical semantics.

### Binding coordinate constraints
- Existing logical A4 coordinate space remains 595 × 842 units, top-left origin, +X right, +Y down.
- RTL affects text layout only; it does not mirror page coordinates.
- Persisted geometry remains page-local. Screen pixels, DPR, viewport offsets, zoom and gesture deltas must never be persisted.
- Camera changes must not mutate canonical page/element geometry; inverse transforms are mandatory for hit-testing and editing.

### Minimum interaction and exit evidence
- Single-element selection, movement, bottom-right resize, page-bound constraints, empty-page pan and two-finger pinch/focal pan.
- Transient preview followed by one host-owned canonical commit; E1 does not write storage.
- E2 integration requires passing coordinate/controller/widget tests, analyzer/build, physical Android gesture checks, camera/document immutability checks and a successful text-element integration through the host/document adapter.
- Multi-selection, marquee, rotate, snapping/alignment, broader gesture arbitration, Undo/Redo, performance and wider accessibility remain later E1 work.

**Disposition:** SRC-OLD-032 is a minimum-E1 contract and exit gate, not full E1 L1/L2/L3 closure. Its own status says acceptance is pending CI and Android device verification. It must be read together with the current approved roadmap and current implementation evidence; authored tests alone are not passing evidence.

## 5. Requirements and template documents: authority boundaries

- SRC-OLD-025 (requirements v1.1) is a historical approved requirements catalogue containing mixed statuses and explicit technical OPEN items. Its open points cannot be silently treated as solved merely because the document is approved. Where a later approved v1.2 source or a later owner decision supersedes wording, preserve v1.1 as provenance and use the later authority for the affected clause.
- SRC-OLD-026 records user-confirmed template behavior, but it does not prove implementation, measured geometry, rendering fidelity or printer output. Those require their own source/evidence records.
- Existing template protection rules remain in force. Neither requirements wording nor legacy layout reconstruction authorizes modifying protected artwork or handwriting regions without explicit owner approval.

No source is promoted from requirements to implementation evidence by this round.

## 6. Historical Phase 2 closure review and schedule: supersession

SRC-OLD-037 is a historical closure review with a 12-gate closure framework, authored-versus-executed test distinctions, engine/system dispositions and explicit blockers. It records that Phase 2 was not closed at that historical checkpoint. Its CI success snapshot is tied to its exact historical branch head and must not be presented as current CI evidence.

SRC-OLD-038 preserves timing and sequencing decisions for:
- Phase 2 architectural preparation versus Phase 3 implementation of teacher-requested capabilities.
- E3/E5-only WebView evaluation and gate.
- The combined grading/multi-page-total work package as it was defined at that time.
- Level 1 legacy architectural impact review and Level 2 implementation/parity acceptance.

**Supersession control:** the old Q14/Q21 replacement and seven-row grade-grid language in SRC-OLD-038 is superseded by the later owner-approved 12-item matrix recorded in Round 34 and reconciled in Rounds 37–38. The current rule is six normal physical template rows, seven only as a theoretical page-flow maximum, no displacement of a real question, local subtotal only in a free slot, and whole-exam total in the aggregate cell. Preserve SRC-OLD-038 as historical timing/provenance; do not revive its superseded grade-grid behavior.

The old Phase 2 closure review and schedule also contain phase placement statements that must be interpreted under the current four-phase structure. Phase 2.5 remains abolished; no independent Phase 2.5 or monetization-ready gate is restored.

## 7. Reconciliation and inventory impact

- 8/8 source pins verified; no SHA mismatch.
- The shortened parity branch ref was corrected to the exact extant branch name; no SRC ID change.
- The parity audit's untested runtime scenarios and orphan-data risk remain acceptance/design evidence, not completed tests.
- The minimum E1 contract reinforces the distinction between minimum Phase 2 E1 delivery and full E1 completion.
- Requirements v1.1 and the older template requirements remain provenance; later v1.2/owner-approved clauses control where explicitly superseding them.
- Historical grade-grid clauses in SRC-OLD-038 remain superseded by the owner-approved 12-item matrix.
- No new INV/SRC IDs, level allocation, schema/API freeze, implementation, test execution, merge, APK distribution or phase transition is authorized by this audit.

## 8. Remaining work

1. Continue targeted source-pin checks for the remaining SRC-OLD and SRC-NEW records, including branch-specific snapshots and PR/Issue state where relied upon.
2. Complete the final omission/supersession sweep across the current four-phase baseline.
3. Keep legacy runtime scenarios that cannot be executed on the old app as explicit acceptance obligations for the new app, with their provenance and non-equivalence to old-app test results stated.
4. Continue the bounded semantic-candidate review; 727 medium-band pairs remain unadjudicated as a complete set.
5. Do not begin L1/L2/L3 allocation until the inventory reconciliation and omission sweep are complete.

## 9. Progress

This round improves evidence verification and authority-boundary precision but does not close any major census stream.

- **R0:** 91% — IN PROGRESS (unchanged)
- **R1:** 99% — IN PROGRESS (unchanged)
- **R2:** 99% — IN PROGRESS (unchanged)
- **Overall inventory:** 85% — IN PROGRESS (unchanged)

Progress measures source coverage and reconciliation only. It does not represent engine implementation, test completion, level completion, Phase 2 closure, merge approval or handset acceptance.
