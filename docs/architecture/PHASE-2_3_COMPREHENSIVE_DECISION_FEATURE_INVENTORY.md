# Exam Editor Pro — Phase 2 & Phase 3 Comprehensive Decision and Feature Inventory

**Document ID:** EEP-PHASE-2-3-COMPREHENSIVE-INVENTORY  
**Status:** OPEN — inventory in progress  
**Created:** 2026-12-02  
**Target repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
**Working branch:** `phase-2-engine-map`  
**Document path:** `docs/architecture/PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md`

---

## 1. Purpose

This document is the controlling, cumulative inventory of all project-owner decisions, approved requirements, planned capabilities, deferred features, architectural obligations and implementation features assigned or potentially assigned to **Phase 2** and **Phase 3**.

The inventory must inspect both repositories:

- **Legacy/source repository:** `Xhdkxnnd/exam-editor-pro`
- **New/build repository:** `mmnmmn3232-stack/exam-editor-pro-build`

The purpose of this work is to recover the complete decision and feature set before allocating each item to the correct maturity level (L1, L2 or L3) for each of the seven engines and five shared systems.

**This document is an inventory, not the level-allocation decision.** No item is assigned to L1/L2/L3 merely because a source document places it under a similarly named heading. Level allocation is a later, separately documented activity based on the item’s substance, approved Method D definitions and phase boundaries.

## 2. Governing rules

1. Inspect both repositories and preserve the repository, branch/ref, file path and exact source context for every item.
2. Do not assume the new repository contains every decision made in the old repository or in prior project discussions.
3. Do not assume every old-repository feature belongs to Phase 2 or Phase 3. Establish its status and phase assignment from evidence.
4. Distinguish explicitly between:
   - owner-approved decision;
   - approved functional requirement / feature;
   - planned or deferred capability;
   - architectural preparation obligation;
   - proposal requiring approval;
   - unresolved or conflicting item;
   - implemented legacy behavior;
   - source-code observation or test evidence.
5. An implemented feature is not automatically an approved future requirement; a planned feature is not proof of implementation.
6. Preserve historical wording and intent. Normalize labels only in a separate field; do not silently rewrite source meaning.
7. Merge duplicate references into one canonical inventory item while retaining every source reference and recording meaningful differences.
8. If sources conflict, record the conflict and both references. Do not resolve it by assumption.
9. Do not infer Phase 2/Phase 3 placement from L1/L2/L3 headings. The agreed working phase relation is Phase 2 for L1+L2 and Phase 3 for L3, while Phase 2 must prepare the architectural requirements and future-readiness constraints for L3. Any item whose source phase or level conflicts with this rule must be flagged for adjudication rather than silently moved.
10. Keep the approved four-phase project structure intact: Phase 1 closed; Phase 2 architecture/engines/shared systems and required groundwork; Phase 3 implementation of approved capabilities and L3 maturity work; Phase 4 integration and operationalization of the seven engines. Do not reintroduce Phase 2.5.
11. The seven engines are E1–E7. The five shared systems are Document Core, Command & History, Persistence, Page Flow, and PDF & Print. Shared systems are not extra engines.
12. Preserve ownership boundaries and approved decisions. In particular, Document Core remains the sole final canonical-document acceptance authority; Persistence owns durable storage and technical container/package assembly where approved, not semantic meaning; E6 owns asset identity and asset lifecycle; E7 owns exam/question semantics; Page Flow coordinates derived pagination and does not own canonical page geometry; PDF & Print owns output composition and artifact lifecycle.
13. Respect the WebView restriction: bounded to the Mathematics and Chemistry editors (E3 and E5) only. Flutter/Dart remains the application foundation.
14. This inventory does not authorize code changes, schema/API freezes, contracts, OER requests, tests, builds, migrations or production changes.
15. Update this document after every inventory round. Preserve completed round findings and maintain a dated change log.

## 3. Scope of inventory

### 3.1 Repositories and historical sources

**Legacy repository**
- `Xhdkxnnd/exam-editor-pro`
- Initial known reference: `main`
- Initial files confirmed accessible:
  - `README.md`
  - `REQUIREMENTS_SPEC_v1.2.md`
- Additional branches, tags, commits, documentation, source, tests and issues must be inventoried in later rounds.

**New/build repository**
- `mmnmmn3232-stack/exam-editor-pro-build`
- Current working branch: `phase-2-engine-map`
- Initial confirmed references:
  - `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`
  - `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`
  - `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md`
  - `docs/architecture/PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md`
- Additional architecture documents, engine research, shared-system records, feature branches, source code, PoCs, tests, commits and issues must be inventoried in later rounds.

The initial list is a starting baseline, not a complete repository inventory.

### 3.2 Functional domains

Inventory all applicable items across:
- E1 — Page & Canvas Engine
- E2 — Text Engine
- E3 — Mathematics & Matrix Engine
- E4 — Geometry Engine
- E5 — Chemistry Engine
- E6 — Assets Engine
- E7 — Exam & Question Engine
- Document Core
- Command & History
- Persistence
- Page Flow
- PDF & Print
- Cross-engine / cross-system / application-wide requirements
- Curriculum and educational content data
- UI, accessibility, localization, offline operation, security, performance, diagnostics, migration, backup and restore
- Deferred product capabilities and owner-requested features

Do not force an item into one engine during inventory if its owner is unclear or cross-cutting. Record it as cross-domain / owner-to-be-determined and resolve during the later allocation and boundary review.

## 4. Required record schema

Every canonical inventory item must have the following fields:

| Field | Required content |
|---|---|
| Inventory ID | Stable identifier, e.g. INV-0001 |
| Canonical title | Concise normalized title |
| Source wording | Faithful summary or short exact wording from the source |
| Item type | Decision, feature, requirement, architectural preparation, constraint, migration, evidence obligation, deferred capability, etc. |
| Approval status | Approved, proposed, open, verify, implemented-observation, superseded, conflicting |
| Phase evidence | Phase 2, Phase 3, both (preparation + implementation), other, unclear |
| Source repository | Legacy or new/build |
| Source ref | Branch/tag/commit where established |
| Source file / location | Exact path and section/heading/line when available |
| Additional sources | All duplicate or corroborating references |
| Domain candidate | E1–E7, one of five shared systems, cross-domain, or unresolved |
| Dependencies | Known predecessor decisions, systems or capabilities |
| Related items | Duplicate, prerequisite, conflict, decomposition or traceability links |
| Implementation status | Not assessed, legacy-present, partial, PoC-only, production-present, unknown |
| Evidence status | Documentation-only, source-inspected, test-authored, test-executed, CI/device/output evidence, not assessed |
| Notes / ambiguity | Conflict, missing proof, unclear wording, or scope limitation |
| Round added/updated | Inventory round identifier and date |

Level allocation fields (L1/L2/L3), level rationale, acceptance criteria and final execution wave are deliberately deferred to the subsequent allocation stage.

## 5. Classification vocabulary

### 5.1 Approval status
- **APPROVED** — explicit owner-approved decision or requirement.
- **PLANNED** — accepted for future work, but not yet implemented.
- **PROPOSED** — recommendation or draft that is not yet owner-approved.
- **OPEN** — unresolved decision or requirement.
- **VERIFY** — source or runtime evidence is required.
- **LEGACY-PRESENT** — observed in the old application; future preservation/adoption is not inferred.
- **PARTIAL / PoC** — partial or experimental implementation only.
- **SUPERSEDED** — replaced by a later explicit decision; historical record retained.
- **CONFLICT** — two or more sources materially disagree.
- **DEFERRED** — explicitly postponed, with trigger or later phase recorded where known.

### 5.2 Phase relation
- **P2 — architecture/foundation**: requirements, ownership, contracts to be designed, constraints, technology evaluation, data and migration preparation, and other work explicitly belonging to Phase 2.
- **P3 — implementation/maturity**: implementation of approved user-facing capabilities, L3 maturity work, technical proof and acceptance work assigned to Phase 3.
- **P2 PREP → P3 EXEC**: architecture and requirements prepared in Phase 2; actual capability implementation or maturity proof occurs in Phase 3.
- **UNRESOLVED**: source evidence does not support a reliable phase placement.
- **OUT OF SCOPE / OTHER**: not part of Phase 2 or Phase 3; retained only when needed to explain a dependency or historical decision.

These labels are inventory classifications only; they do not replace later level allocation or formal phase-gate review.

## 6. Inventory rounds

The rounds below define the audit procedure. Findings must be entered into the item register and summarized in the round log after each round. Round scope may be refined only without silently dropping any required source family.

| Round | Scope | Required output | Status |
|---|---|---|---|
| R0 | Establish repository identities, accessible branches/refs, baseline commits and source-document map | Repository/source baseline and access limitations | IN PROGRESS |
| R1 | Legacy repository documentation and requirements | Complete legacy decision/feature extraction with source traceability | NOT STARTED |
| R2 | Legacy repository implementation, assets, tests, history and branches | Legacy capability/evidence inventory; distinguish implemented from planned | NOT STARTED |
| R3 | New repository project roadmap, requirements and global architecture | Phase 2/3 decisions and cross-project constraints | NOT STARTED |
| R4 | E1–E7 engine specifications, research, decisions and PoCs | Engine-related item inventory, without L1/L2/L3 allocation | NOT STARTED |
| R5 | Five shared systems and cross-boundary/integration records | Shared-system and cross-boundary item inventory | NOT STARTED |
| R6 | Feature requests, video/reference-derived capabilities, UI/template, curriculum, PDF/print, migration and deferred packages | Product-feature and deferred-work inventory | NOT STARTED |
| R7 | New repository source, tests, workflows, branches, commits and implementation evidence | Evidence crosswalk; identify gaps between decisions and current source | NOT STARTED |
| R8 | Reconcile duplicates, superseded decisions, conflicts, omissions and phase assignments | Canonical consolidated inventory and unresolved-items register | NOT STARTED |
| R9 | Completeness review against both repositories and all known project decision records | Inventory completeness verdict and handoff to L1/L2/L3 allocation | NOT STARTED |

The round sequence is an inventory sequence, not an implementation sequence.

## 7. Canonical inventory register

No item should be treated as fully inventoried unless it has a stable Inventory ID and source traceability. Add records under this section or its appendices. For large inventories, use grouped tables by round/domain while retaining globally unique IDs.

### 7.1 Initial verified source baseline

| Source ID | Repository | Ref | File | Initial finding |
|---|---|---|---|---|
| SRC-OLD-001 | Legacy | main | `README.md` | Product overview, current-state claims, approved exam-sheet defaults, principles and original roadmap |
| SRC-OLD-002 | Legacy | main | `REQUIREMENTS_SPEC_v1.2.md` | Official requirements specification, version 1.2, with explicit approval/status vocabulary and functional/non-functional requirements |
| SRC-NEW-001 | New/build | phase-2-engine-map | `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` | Phase structure, engine/system scope, legacy audit preparation, teacher features, reference-derived feature package, WebView gate and Phase 2 closure |
| SRC-NEW-002 | New/build | phase-2-engine-map | `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | Seven-engine and five-shared-system functional specifications, decisions, level criteria, boundaries and audit dispositions |
| SRC-NEW-003 | New/build | phase-2-engine-map | `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | Cross-system/engine integration edges, ownership interpretation, dependencies and carry-forwards |
| SRC-NEW-004 | New/build | phase-2-engine-map | `docs/architecture/PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md` | Three-level separation and cross-boundary audit plan, rounds, matrices, constraints and findings |

**Baseline limitation:** This table records only files fetched and verified during initial setup. It is not a complete file tree, branch history, issue history or full decision inventory. Additional source references must be added as they are inspected.

### 7.2 Inventory items

No canonical items have yet been admitted to the consolidated register. R1 onward will add individually traceable records. Initial setup findings must not be mistaken for completed extraction.

## 8. Duplicate, conflict and supersession controls

For each repeated or changed requirement:
1. Preserve the earliest identifiable source reference.
2. Preserve later reaffirmations and refinements.
3. Determine whether the later item is a clarification, expansion, narrowing, replacement or contradiction.
4. Mark supersession only when a later explicit decision supports it.
5. Retain the historical record and link it to the controlling item.
6. Do not merge two items if their owners, phase timing, acceptance meaning or data semantics differ materially.

A conflict register must include both sides, impact, affected owner/domain, and the decision required to resolve it.

## 9. Phase 2 / Phase 3 separation safeguards

The inventory must specifically detect:
- Phase 2 architectural groundwork for features whose implementation is Phase 3.
- Phase 3 features that require data-model, identity, storage, rendering or integration provisions during Phase 2.
- Requirements incorrectly treated as implementation merely because they are documented.
- Technical maturity and production-proof obligations incorrectly claimed complete based on design text.
- Legacy features that require preservation, replacement, migration or explicit retirement decisions.
- Deferred features with a user-defined trigger that must not be scheduled prematurely.
- Work assigned to the wrong engine/system or lacking a clear owner.

The agreed working relationship is Phase 2 = L1 + L2 and Phase 3 = L3, with L3 requirements considered during Phase 2. The later allocation audit must still validate this relationship against the authoritative phase-gate documents and record any inconsistency rather than hiding it.

## 10. Round log and progress

| Round | Start date | Completion date | Status | Items added | Key findings / blockers |
|---|---|---|---|---:|---|
| R0 | 2026-12-02 | — | IN PROGRESS | 0 | Repository identities and initial source-document baseline established; full branch and tree coverage remains pending |
| R1 | — | — | NOT STARTED | — | — |
| R2 | — | — | NOT STARTED | — | — |
| R3 | — | — | NOT STARTED | — | — |
| R4 | — | — | NOT STARTED | — | — |
| R5 | — | — | NOT STARTED | — | — |
| R6 | — | — | NOT STARTED | — | — |
| R7 | — | — | NOT STARTED | — | — |
| R8 | — | — | NOT STARTED | — | — |
| R9 | — | — | NOT STARTED | — | — |

### 10.1 Change log

- **2026-12-02 — Initial creation:** established the inventory purpose, dual-repository scope, item schema, classification vocabulary, round plan and traceability rules. No L1/L2/L3 allocation was performed.

## 11. Completion criteria

The inventory is complete only when:
- Both repositories have been inspected to the agreed scope, with inaccessible branches/files explicitly listed.
- All relevant decisions and Phase 2/Phase 3 features have stable IDs and source references.
- Legacy implementation observations are separated from approved future requirements.
- Repeated items are reconciled without losing source history.
- Conflicts, superseded decisions, deferred features and unknown phase placements are explicit.
- Cross-engine and shared-system items are retained even when their owner is not yet settled.
- A traceability review demonstrates that no relevant source category was silently skipped.
- The project owner can proceed to the L1/L2/L3 allocation stage without reconstructing missing decisions from memory.

**This document must remain OPEN until the above criteria are met.**
