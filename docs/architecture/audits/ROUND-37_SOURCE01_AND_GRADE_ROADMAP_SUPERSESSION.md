# Round 37 — Source 01 Package Coverage & Grade-Roadmap Supersession

**Date:** 2026-12-02  
**Repository/branch:** `mmnmmn3232-stack/exam-editor-pro-build` / `phase-2-engine-map`  
**Status:** Inventory audit only; no implementation or phase transition.

## 1. Primary sources

- Build Phase 3 roadmap `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md`, branch `phase-2-engine-map`, blob `f780fa2a2b4250653e2c7bfd6b74eda3b85aba62`, §§4, 5.1, 6–9.
- Build inventory before this round: `290987324d6a162338412c82b5ed30f87f25e045`.
- Owner-approved grade matrix `docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md`, PR #2 exact head `1b16ea901506bfaf7c35c567cef6df52904bac42`, blob `274399d4c939f25b643c259b48ad95737973e5b8`; its 12-item owner-attributed text and later clarifications were adjudicated in Round 34.

## 2. Source 01 — eight-package completeness check

The Phase 3 roadmap §4 contains eight distinct packages, all explicitly represented by INV-OLD-114 and the current canonical umbrella record INV-NEW-092:

1. Question Builder — E7.
2. RTL Math Editor — E3.
3. Matrix Generator — E3.
4. Chemistry Editor — E5, bounded by current owner-approved C1–C4/F1–F4; do not restore the older “structure editing” phrase as a Release-One requirement.
5. Geometry Canvas — E4 coordinated with E1; semantic geometry ownership remains E4, general canvas interaction remains E1.
6. Multi-Version Exams — E7/shared model; preserve question/part identity, answer keys and relationships.
7. Header & Layout — integration with the existing protected template only; no redesign authority.
8. A4 PDF Export & Print — PDF & Print, with independent semantic rendering and separate PDF/physical-print acceptance.

**Disposition:** all eight packages are present at the approved planning-inventory level. The umbrella record is not a substitute for engine-specific acceptance details; those remain in the E3/E4/E5/E7/PDF & Print records. No ninth Source 01 package was inferred and no new INV ID is needed.

## 3. Newly identified stale grade-grid instructions in Phase 3 roadmap §6

The current roadmap §6 still says:
- one-page exams retain all seven question slots unchanged;
- two-page exams replace Q14's final question slot with the overall-total area;
- three-page exams replace Q21's final question slot with the overall-total area;
- the penultimate cell is `المجموع` and the final cell displays the overall total.

These instructions are historical and conflict with the later owner-approved 12-item matrix:

1. The approved physical template has **six normal question rows**. Seven is a theoretical Page Flow maximum, not a guaranteed printable seventh grade row; the seventh question is exceptional/manual in the upper writing area.
2. No real question may be hidden, removed or displaced to display a subtotal or total.
3. On multi-page exams, show the local subtotal in the next unused question slot **only when such a slot exists**; show the whole-exam `الدرجة الكلية` in the aggregate cell.
4. One-page behavior uses the approved aggregate position and does not authorize inventing a seventh printed question row.
5. The matrix's later owner clarification controls the six-row physical-capacity rule; the older Q14/Q21 replacement scheme is superseded.

**Affected records:** INV-NEW-129 (current-main/PR #2 final-page grid divergence), INV-NEW-133 (approved wording), INV-NEW-152 (page-count limit remains unresolved), INV-NEW-131/132 (UI/template conflicts remain separate). This is a source-authority/roadmap reconciliation finding, not a new grade feature.

## 4. Other roadmap §5.1/§6–9 checks

- E5 §5.1 correctly points to current C1–C4/F1–F4 redesign and expressly rejects treating the old broad “structure editing” wording as Release-One scope; this aligns with the current E5 inventory.
- §6's protected-template rule remains valid, but its old Q14/Q21 behavior does not.
- §7's cross-package acceptance evidence rule remains valid: save/reopen, integrity, pagination, preview, PDF/print and handset evidence are separate acceptance targets.
- §8's Phase 2.5 phrase (“only the agreed checkpoint/gates apply”) is stale/ambiguous under the abolished Phase 2.5 and four-phase project structure; Round 35 governs this supersession.
- §9's closed planning document status remains valid. This audit does not open Phase 3.

## 5. Required disposition

- Preserve INV-NEW-092 as the Source 01 umbrella record; package-level acceptance stays in the relevant engine/system records.
- Cross-reference roadmap §6 as stale where it prescribes seven printed slots and Q14/Q21 replacement. The owner-approved matrix supersedes those clauses.
- Keep unresolved grade-entry UI location and blank-handwriting template conflicts separate; this matrix does not resolve them.
- Keep three-page/21-question global cap unresolved; test coverage of three pages is not proof that a fourth page is prohibited.
- No new feature ID, L1/L2/L3 allocation, schema/API freeze, code/test/CI/build/device work, merge, APK distribution or phase transition.

## 6. Progress after Round 37

R0 90% | R1 99% | R2 99% | Overall 85% — all **IN PROGRESS**.
