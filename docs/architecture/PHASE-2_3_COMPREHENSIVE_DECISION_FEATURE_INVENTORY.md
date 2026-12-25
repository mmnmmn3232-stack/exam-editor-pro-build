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
| R0 | Establish repository identities, accessible branches/refs, baseline commits and source-document map | Repository/source baseline and access limitations | IN PROGRESS — 91% |
| R1 | Legacy repository documentation and requirements | Complete legacy decision/feature extraction with source traceability | IN PROGRESS — 99% |
| R2 | Legacy repository implementation, assets, tests, history and branches | Legacy capability/evidence inventory; distinguish implemented from planned | IN PROGRESS — 99% |
| R3 | New repository project roadmap, requirements and global architecture | Phase 2/3 decisions and cross-project constraints | PARTIAL — audit evidence recorded; final closure pending |
| R4 | E1–E7 engine specifications, research, decisions and PoCs | Engine-related item inventory, without L1/L2/L3 allocation | PARTIAL — audit evidence recorded; final closure pending |
| R5 | Five shared systems and cross-boundary/integration records | Shared-system and cross-boundary item inventory | PARTIAL — audit evidence recorded; final closure pending |
| R6 | Feature requests, video/reference-derived capabilities, UI/template, curriculum, PDF/print, migration and deferred packages | Product-feature and deferred-work inventory | PARTIAL — audit evidence recorded; final closure pending |
| R7 | New repository source, tests, workflows, branches, commits and implementation evidence | Evidence crosswalk; identify gaps between decisions and current source | PARTIAL — audit evidence recorded; final closure pending |
| R8 | Reconcile duplicates, superseded decisions, conflicts, omissions and phase assignments | Canonical consolidated inventory and unresolved-items register | PARTIAL — audit evidence recorded; final closure pending |
| R9 | Completeness review against both repositories and all known project decision records | Inventory completeness verdict and handoff to L1/L2/L3 allocation | PARTIAL — audit evidence recorded; final closure pending |

The round sequence is an inventory sequence, not an implementation sequence.

**Status interpretation:** R0–R9 are the original inventory workstreams in this table; they are not the same numbering as the 46 numbered audit batches recorded in §13. The numbered batches span multiple workstreams. R0 is 91% complete for source/repository reconciliation, R1 is 99%, and R2 is 99%; all remain IN PROGRESS. R3–R9 have substantive audit evidence recorded but remain PARTIAL pending their respective final reconciliation/closure checks. These percentages do not measure implementation completion.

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

Canonical items have been admitted to the consolidated register. The current register contains **322 unique INV records**: **165 INV-OLD** records (INV-OLD-001…067 and INV-OLD-070…167; INV-OLD-068/069 are intentionally unused numbering gaps, as resolved in §13.43) and **157 INV-NEW** records (INV-NEW-001…157). The source register contains **295 unique SRC identifiers**: 104 SRC-OLD and 191 SRC-NEW. Canonical rows and their provenance are distributed through the dated batches in §13.1–§13.71; legacy-to-current and reverse crosswalks are maintained in §13.28–§13.34 and §13.43. The Round 47 scan's findings remain historical; the Round 51 Build source pins are now explicitly represented in the register below. The two INV-OLD numbering gaps are explicitly documented. These counts do not imply that every item is approved, implemented, or technically accepted: each item's approval, phase, evidence and implementation status remain individually classified.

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
| R0 | 2026-12-02 | — | IN PROGRESS — 91% | 0 | Repository identities and initial source-document baseline established; full branch/tree coverage remains pending |
| R1 | 2026-12-02 | — | IN PROGRESS — 99% | — | Legacy documentation/requirements extraction and legacy-to-current provenance crosswalks are recorded through batches 1–18; final source-omission review remains open |
| R2 | 2026-12-02 | — | IN PROGRESS — 99% | — | Legacy implementation, branch, asset, test and current-source evidence has been reconciled in bounded batches; remaining branch-tree/source-pin review remains open |
| R3 | 2026-12-02 | — | PARTIAL — closure pending | — | New-repository roadmap, phase-gate and global-architecture decisions are recorded in batches 1–46; final cross-source reconciliation remains open |
| R4 | 2026-12-02 | — | PARTIAL — closure pending | — | E1–E7 specifications, research, PoCs and owner-approved baselines are inventoried; remaining evidence and branch-source checks remain open |
| R5 | 2026-12-02 | — | PARTIAL — closure pending | — | Five shared systems and cross-boundary ledgers are reviewed; Document Core/Persistence remain technically OPEN, Command & History PHASE HOLD, and G3 NOT MET |
| R6 | 2026-12-02 | — | PARTIAL — closure pending | — | Feature requests, templates, curriculum, PDF/print, migration and deferred capabilities are inventoried; final omission sweep remains open |
| R7 | 2026-12-02 | — | PARTIAL — closure pending | — | Source, code, tests, workflows, branch and exact-head CI evidence has been inspected in bounded batches; remaining branch-tree review is not complete |
| R8 | 2026-12-02 | — | PARTIAL — closure pending | — | Duplicate, supersession, conflict and provenance reconciliation is recorded across bounded clusters; final semantic/omission adjudication remains open |
| R9 | 2026-12-02 | — | PARTIAL — closure pending | — | Completeness review is underway; the inventory has 318 INV and 211 SRC identifiers, but no final completeness verdict has been issued |

**Round-log interpretation:** The R0–R9 rows track the original source/inventory workstreams. The numbered audit batches under §13 record subsequent bounded work across those streams. Blank completion dates are intentional: no workstream has been formally closed.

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


## 12. R0 — Repository identity and branch-access baseline (2026-12-02)

**R0 status: PARTIAL — repository identity and branch access verified; complete ref/commit baseline and file-tree census remain open.**

### 12.1 Repository identity and access

| Repository | Confirmed identity | Read access | Working reference |
|---|---|---|---|
| Legacy/source | `Xhdkxnnd/exam-editor-pro` | Confirmed using the linked account with access to the owner's private repository | `main` |
| New/build | `mmnmmn3232-stack/exam-editor-pro-build` | Confirmed | `phase-2-engine-map` |

The legacy repository was initially inaccessible through the new/build repository's linked GitHub account, but its files and branches were successfully fetched through the separate linked account that has access to the legacy repository. This is an access-path distinction, not evidence that the legacy repository is missing.

### 12.2 Branch census

- Legacy repository: GitHub branch search returned **35 branches**. The returned page included `main`, `phase-2-engine-map`, `feature/*`, `phase-2/*`, `experiment/*`, `fix/*`, `work/*`, `reference/*`, `rollback/*`, and other named branches. These branches are source material for subsequent feature-history and decision-history rounds; they must not all be assumed to represent current approved scope.
- New/build repository: initial branch search returned **48 branch entries**; a continuation request using the returned cursor produced no further entries. The set includes `main`, `phase-2-engine-map`, `source/main`, architecture, feature, experiment, diagnostic, fix, PoC/test-starter and work branches. The active inventory branch remains `phase-2-engine-map`.

Branch names alone do not prove that their content is current, merged, approved or unique. Later rounds must inspect branch purpose, commit history and relevant file content before extracting decisions.

### 12.3 Initial source fetch verification

The following source files were successfully fetched:

- Legacy `main:README.md` — blob SHA `3c9b64acf3e9953e4d0fa7ec5a02790e48c4e514`.
- Legacy `main:REQUIREMENTS_SPEC_v1.2.md` — blob SHA `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- New/build `phase-2-engine-map:docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` — fetched successfully; the complete source is large and requires domain-scoped extraction in R3–R5.
- New/build `phase-2-engine-map:docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` — blob SHA `72104d7db78a3a85293ac8401b9063de4c817ab8`.
- New/build `phase-2-engine-map:docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` — blob SHA `e7564922567901170b08726b17c6cd1d90164941`.
- New/build `phase-2-engine-map:docs/architecture/PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md` — fetched successfully; detailed extraction is deferred to the appropriate rounds.
- This inventory document was created and re-fetched successfully from the target branch.

### 12.4 R0 findings that must be carried into later rounds

1. The legacy README records the earlier product state, approved default exam-sheet identity/layout requirements, offline-first principles, existing multi-page and image behavior, and an initial product roadmap. Each statement must be separated into historical implementation, approved requirement and future roadmap item.
2. Legacy Requirements Specification v1.2 explicitly distinguishes APPROVED, PROPOSED, OPEN, VERIFY, IMPLEMENTED and PLANNED. Its labels must be preserved when extracting items; a proposed item must not be promoted to approved.
3. The new roadmap records Phase 2 architectural preparation for legacy features and teacher-requested features, and separately records a reference-derived eight-capability package. These packages must be extracted item by item in R3/R6, not collapsed into generic feature labels.
4. The new architecture register and integration ledger contain extensive engine/system decisions and later adjudications. They are not substitutes for the legacy requirements or branch history.
5. Branch inventories expose additional historical work areas (for example pagination, template fidelity, vector PDF, text/RTL, question formatting and legacy import). Their presence is a discovery lead only; each must be checked against source content and owner approval.

### 12.5 R0 exit gaps

- [ ] Record default branch, latest commit SHA and relevant baseline commit for each repository.
- [ ] Establish whether the new repository's `source/main` is the imported legacy history and identify its exact relationship to the legacy `main`.
- [ ] Inspect complete repository file trees and identify all documentation, requirements, feature specifications, PoCs, tests and workflow files.
- [ ] Identify branches with unique decision/feature material and branches already merged or superseded.
- [ ] Establish the issue/PR history sources available for explicit owner decisions.
- [ ] Complete the source map before declaring R0 closed.

**R0 remains PARTIAL.** No L1/L2/L3 assignment has been made.


## 13. R1 — Legacy repository documentation and requirements extraction (2026-12-02)

**R1 status: IN PROGRESS — 60% (source discovery and first-pass extraction completed; remaining legacy documents, issue/PR history and cross-version reconciliation are pending).**

### 13.1 Source set inspected in this round

| Source ID | Path / record | Ref | Result |
|---|---|---|---|
| SRC-OLD-001 | `README.md` | `main` | Full text inspected; product principles, legacy-state claims, default template identity and roadmap extracted |
| SRC-OLD-002 | `REQUIREMENTS_SPEC_v1.2.md` | `main` | Full 24,595-character document inspected; 69 REQ-* headings identified, approval tags, acceptance tests, open issues and GH-022 linkage extracted |
| SRC-OLD-003 | GitHub Issue #22 — `GRADING_AND_MULTI_PAGE_TOTAL` | Issue #22 | Full issue body inspected; package identity, multi-page total behavior, acceptance and implementation trigger recorded |
| SRC-OLD-004 | `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` | `main` | Canonical legacy Phase 3 roadmap; historical copy contains superseded Phase 2.5 and Monetization-Ready entry-gate language; see Round 35 |
| SRC-OLD-005 | `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` | `main` | Canonical legacy ADR-001; Trial/Base/Pro and License Center product direction retained, former Phase 2.5/checkpoint placement superseded; see Round 35 |
| SRC-OLD-006 | `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` | `main` | Canonical legacy ADR-002; permanent remote release-control invariant and Phase 2 pre-public-APK gate retained; its Phase 2.5/checkpoint sentence is superseded; see Round 35 |
| SRC-OLD-007 | `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md` | `main` | Early discovery pointer to the historical Phase 2.5 file; canonical exact-path/blob pointer is SRC-OLD-059. Retain as superseded historical evidence only; see Round 35 |
| SRC-OLD-008 | `docs/project/PROJECT_AUDIT_REGISTER.md` | `main` | Discovered and fetched (158,533 characters); extensive item-level evidence, branch/PR/issue history and later amendments require staged extraction |
| SRC-OLD-009 | `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` | `main` | Discovered and fetched (120,969 characters); continuity decisions, phase boundaries, video feature split, teacher requests and monetization updates require staged extraction |
| SRC-OLD-010 | `docs/legacy-app-recovery/README.md` | `main` | Recovered legacy behavior and migration directions identified |
| SRC-OLD-011 | `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` | `main` | Template measurement baseline and protected geometry references identified |
| SRC-OLD-012 | `docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md` | `main` | Side-panel rendering and geometry contract identified |
| SRC-OLD-013 | `docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md` | `main` | Programmatic template architecture and legacy-template interpretation identified |
| SRC-OLD-014 | `FONT-INVENTORY.md` | `main` | Twelve recovered font files and registration guidance identified |

The source tree contains 83 entries and was fetched without truncation. It exposes additional source, test, workflow and documentation files for R2 and continued R1 review. The above list is not the full source census.

### 13.2 Requirement register — v1.2

The following rows are first-pass canonical inventory candidates extracted from every `REQ-*` heading in the approved v1.2 specification. The source approval label is preserved. The short description is an extraction aid; the original source remains authoritative for exact wording and all subclauses.

| Inventory ID | Source requirement | Source approval label | Extracted scope (abridged) |
|---|---|---|---|
| INV-OLD-001 | REQ-UI-001: لغة الواجهة | APPROVED | [APPROVED] - اللغة الوحيدة لواجهة التطبيق هي العربية. - اتجاه الواجهة RTL إلزامي. - لا تظهر مصطلحات إنجليزية غير ضرورية في واجهة المستخدم. - يبقى دعم الإنجليزية متاحًا داخل محتوى الامتحانات. - يجب الفصل بين اتجاه الواجهة واتجاه محتوى المستند. |
| INV-OLD-002 | REQ-UI-002: سهولة التحرير | PROPOSED | [PROPOSED] يجب أن تكون عمليات تحرير الامتحان واضحة، مع فصل أدوات التعديل المتخصصة عن الكتابة العادية، ومنع التعديلات العرضية على العناصر التي انتهى المعلم من ضبطها. |
| INV-OLD-003 | REQ-UI-003: صفحة التنسيق | APPROVED – متطلب إضافي مسجل | [APPROVED – متطلب إضافي مسجل] يجب أن تتيح صفحة التنسيق ضبط البيانات والحقول المرتبطة بورقة الامتحان وفق الصلاحيات المحددة لكل عنصر. تشمل هذه الصفحة حقول درجات الأسئلة في شبكة الدرجات، وفق REQ-LAYOUT-003. لا يجوز أن تؤدي إضافة حقول الإدخال إلى تغيير هندسة شبكة الدرجات أو أبعاد خلاياها أو مواضعها. ##  |
| INV-OLD-004 | REQ-DATA-001: نموذج المستند الموحد | PROPOSED | [PROPOSED] اعتماد نموذج مستند مركزي مستقل عن محرك PDF، يمثل المصدر الأساسي لمعلومات الامتحان. |
| INV-OLD-005 | REQ-DATA-002: العلاقات بين الكيانات | PROPOSED | [PROPOSED] يجب أن يدعم النموذج الكيانات التالية: - Document: المستند. - Page: الصفحة. - Question: السؤال. - Element: عنصر داخل السؤال أو الصفحة. - Asset: الصور والخلفيات والموارد. - Style: خصائص التنسيق. - Template: القالب. - Font: معلومات الخطوط. العلاقات المبدئية: 'Document → Pages → Questions → E |
| INV-OLD-006 | REQ-DATA-003: الهوية الثابتة | PROPOSED | [PROPOSED] يجب أن يمتلك كل مستند وصفحة وسؤال وعنصر معرفًا مستقرًا. تغيير ترتيب السؤال لا يغير هويته ولا يقطع علاقته بصوره أو تنسيقاته أو محتواه. |
| INV-OLD-007 | REQ-DATA-004: حفظ التنسيقات | PROPOSED | [PROPOSED] يجب أن تكون خصائص التنسيق محفوظة ضمن نموذج البيانات، ومنها نوع الخط وحجمه واللون والمحاذاة والاتجاه والتباعد والحجم والموقع وخصائص الصور والخصائص الرياضية. |
| INV-OLD-008 | REQ-DATA-005: توافق قاعدة البيانات | APPROVED + VERIFY | [APPROVED + VERIFY] - التطبيق القديم يستخدم SQLite. - توجد بيانات الأسئلة ضمن document_json. - يجب المحافظة على إمكانية قراءة الامتحانات القديمة. - يمكن إضافة خصائص جديدة إلى بنية JSON مع المحافظة على توافق البيانات القديمة. - يجب التحقق من المخطط الفعلي قبل اعتماد آلية الترحيل. - لا يجوز افتراض ضرو |
| INV-OLD-009 | REQ-DATA-006: حفظ درجات الأسئلة | APPROVED – PLANNED | [APPROVED – PLANNED] يجب حفظ درجات الأسئلة التي يدخلها المعلم ضمن بيانات الامتحان، واستعادتها عند إعادة فتح المستند. يجب أن ترتبط كل درجة بالسؤال المقصود، وألا يؤدي تغيير ترتيب الأسئلة إلى فقدان ارتباط الدرجة بسؤالها. يجب حفظ مجموع الدرجات أو إعادة حسابه بطريقة موثوقة من القيم المحفوظة، مع منع اختلا |
| INV-OLD-010 | REQ-PAGE-001: الحجم الأصلي | APPROVED + VERIFY | [APPROVED + VERIFY] حجم الصفحة الأصلي المستمد من القالب ثابت ومستقل عن حجم Canvas أو الشاشة. القيمة المستخدمة حاليًا في نموذج الصفحة ومحرك القالب: - العرض المنطقي: 595 نقطة. - الارتفاع المنطقي: 842 نقطة. هذه القيمة تمثل نظام الإحداثيات المستخدم حاليًا في الكود، ولا تكفي وحدها لإثبات القياس الفيزيائي |
| INV-OLD-011 | REQ-PAGE-002: دعم A4 | APPROVED | [APPROVED] دعم مقاس A4 القياسي: - العرض: 210 مم. - الارتفاع: 297 مم. - الاتجاه الرأسي والأفقي. - الحفاظ على النسب والهوامش. يجب عدم تحويل المستند الأصلي تلقائيًا إلى A4 إذا كان حجمه مختلفًا. |
| INV-OLD-012 | REQ-PAGE-003: نظام الإحداثيات | APPROVED | [APPROVED] يجب اعتماد نظام إحداثيات موحد للمستند، مرتبط بالصفحة الفعلية وليس بإحداثيات الشاشة. يجب دعم التحويل بين إحداثيات الصفحة وCanvas والمعاينة والتصدير والطباعة. |
| INV-OLD-013 | REQ-PAGE-004: حماية القوالب | APPROVED | [APPROVED] - الحفاظ على الخلفيات الأصلية. - عدم تشويه الشعارات. - المحافظة على نسب الصور. - حماية مناطق الطباعة. - عدم تغيير مواضع العناصر دون قرار مقصود. - منع تمدد الخلفيات بطريقة تؤثر في تصميم القالب. |
| INV-OLD-014 | REQ-PAGE-005: القالب المعتمد | APPROVED + VERIFY | [APPROVED + VERIFY] الخلفية المستخدمة حاليًا في الكود: 'assets/images/official_exam_template_v2.png' الشعار الافتراضي المستخدم حاليًا: 'assets/images/school_logoV2.jpg' يجب المحافظة على القالب المرجعي الأخير المعتمد، وعدم استبداله أو إعادة تصميمه دون موافقة صريحة. يجب التحقق من الملف الفعلي وأبعاده  |
| INV-OLD-015 | REQ-PAGE-006: تثبيت أبعاد القالب | APPROVED | [APPROVED] يجب ألا تتغير هندسة القالب بسبب: - تغيير حجم الشاشة. - تغيير حجم نافذة التطبيق. - تغيير مستوى التكبير. - تغيير عدد الأسئلة. - إضافة حقول درجات. - إدراج صورة أو نص. - تغيير بيانات الترويسة. أي تغيير في المحتوى يجب أن يجري داخل المساحات المحددة له. ## 6. التحرير غير التدميري وPDF |
| INV-OLD-016 | REQ-PDF-001: المحافظة على الأصل | APPROVED | [APPROVED] يجب الاحتفاظ بالمحتوى الأصلي وعدم إتلافه أثناء التحرير. لا يجوز تسطيح الصفحة أو تحويل جميع محتوياتها إلى صورة باعتباره السلوك الافتراضي. |
| INV-OLD-017 | REQ-PDF-002: منظومة التحرير الهجينة | APPROVED مبدئيًا | [APPROVED مبدئيًا] تعتمد المعمارية المقترحة على: - Original + Overlay. - Selective Reconstruction. - Full Rendering. يحدد محرك التحرير الطريقة المناسبة وفق نوع المحتوى والعملية المطلوبة. |
| INV-OLD-018 | REQ-PDF-003: Unified Renderer | APPROVED | [APPROVED] يجب توحيد مرجع العرض بين المعاينة وتصدير PDF والطباعة. |
| INV-OLD-019 | REQ-PDF-004: الخطوط | APPROVED مبدئيًا + VERIFY | [APPROVED مبدئيًا + VERIFY] - توفير إدارة مركزية للخطوط. - تسجيل الخطوط الأصلية المستخدمة في التطبيق. - دعم اختيار خط لكل سؤال. - حفظ اختيار الخط ضمن بيانات السؤال. - ضمان تضمين الخطوط المطلوبة في PDF عندما تسمح تراخيصها بذلك. - اختبار ظهور الخطوط في المعاينة والتصدير والطباعة. يجب التحقق من ملفات ا |
| INV-OLD-020 | REQ-PDF-005: التراجع والإعادة | APPROVED | [APPROVED] يجب توفير Undo/Redo مركزي لعمليات التحرير، مع المحافظة على سلامة المستند وتناسق حالته. ## 7. الصور والحروف المكبرة |
| INV-OLD-021 | REQ-IMG-001: إدراج الصور | APPROVED | [APPROVED] يستطيع المعلم إدراج صورة داخل حقل السؤال. |
| INV-OLD-022 | REQ-IMG-002: التحكم بالصورة | APPROVED | [APPROVED] يجب توفير التحريك والتكبير والتصغير وتغيير الأبعاد وتحديد الموقع بدقة والتحكم في النسبة وموضع الصورة داخل السؤال. |
| INV-OLD-023 | REQ-IMG-003: تكبير الحروف المنفردة | APPROVED | [APPROVED] يجب دعم تكبير حرف واحد بصورة مستقلة عن بقية النص. |
| INV-OLD-024 | REQ-IMG-004: وضع التعديل المستقل | APPROVED | [APPROVED] توفير واجهة مخصصة لتعديل الصور والحروف، تتضمن تحديد العنصر وتكبيره وتصغيره وتحريكه وضبط موقعه وتثبيت التعديل وقفل وضع التعديل والعودة إلى الكتابة العادية. ## 8. النصوص واللغات |
| INV-OLD-025 | REQ-TEXT-001: دعم العربية | APPROVED | [APPROVED] يجب دعم النص العربي مع التشكيل والاتصال الصحيح للحروف واتجاه RTL. |
| INV-OLD-026 | REQ-TEXT-002: دعم الإنجليزية | APPROVED | [APPROVED] يجب دعم الكتابة الإنجليزية داخل المستندات مع اتجاه LTR عند الحاجة، وألا يؤدي مزج اللغتين إلى انقلاب ترتيب الكلمات أو الرموز أو علامات الترقيم. |
| INV-OLD-027 | REQ-TEXT-003: التنسيق المستقل | PROPOSED | [PROPOSED] دعم التنسيق المستقل لكل مقطع نصي. |
| INV-OLD-028 | REQ-TEXT-004: محرك النص | PROPOSED | [PROPOSED] دراسة اعتماد Unicode Bidirectional Algorithm وHarfBuzz لتوحيد تشكيل النصوص وتخطيطها. |
| INV-OLD-029 | REQ-TEXT-005: تكبير أجزاء النص | APPROVED | [APPROVED] يجب أن يستطيع المعلم تكبير جزء محدد أو حرف واحد دون التأثير على بقية النص. |
| INV-OLD-030 | REQ-TEXT-006: المد العربي | APPROVED – VERIFY | [APPROVED – VERIFY] يجب دعم تمديد الحروف العربية باستخدام الكشيدة في المواضع الصحيحة، دون تشويه شكل الحرف أو تغيير حجمه الأساسي. يجب اختبار المد في بيانات الترويسة والعناوين والحقول التي تتطلب ملاءمة النص مع العرض المتاح. لا يجوز أن يؤدي المد إلى تداخل الحروف أو إفساد اتصالها أو تجاوز حدود الحقول. # |
| INV-OLD-031 | REQ-MATH-001: العمليات الحسابية | APPROVED | [APPROVED] دعم إدراج العمليات الحسابية والرموز داخل الأسئلة. |
| INV-OLD-032 | REQ-MATH-002: المعادلات | PROPOSED | [PROPOSED] دراسة دعم الجمع والطرح والضرب والقسمة والكسور والأسس والجذور والرموز الرياضية والمعادلات والمحاذاة الرياضية والأرقام العربية واللاتينية. ويشمل نطاق المحتوى الرياضي المناهج اليمنية من الصف الأول إلى الصف التاسع الأساسي، ومن الصف الأول الثانوي إلى الصف الثالث الثانوي. |
| INV-OLD-033 | REQ-MATH-003: سلامة الطباعة | APPROVED | [APPROVED] يجب أن تظهر العمليات الرياضية بصورة صحيحة في المعاينة وPDF والطباعة. |
| INV-OLD-034 | REQ-MATH-004: المتغيرات والرموز العربية | APPROVED | [APPROVED] يجب دعم المتغيرين س وص. |
| INV-OLD-035 | REQ-MATH-005: مكتبة الرموز والبحث | APPROVED | [APPROVED] يجب توفير مكتبة للرموز والعناصر الرياضية الجاهزة، مع خاصية بحث تتيح للمعلم العثور على الرمز باسمه وإدراجه في مساحة التحرير. ## 10. إدارة الأسئلة وترتيبها |
| INV-OLD-036 | REQ-Q-001: إعادة ترتيب الأسئلة | APPROVED | [APPROVED] يستطيع المعلم تغيير ترتيب الأسئلة. |
| INV-OLD-037 | REQ-Q-002: تبديل سؤالين | APPROVED | [APPROVED] يستطيع المعلم تبديل موقع سؤالين حتى لو كانا من نوعين مختلفين دون إعادة كتابة محتواهما. |
| INV-OLD-038 | REQ-Q-003: الحفاظ على المحتوى | APPROVED | [APPROVED] عملية التبديل يجب أن تحافظ على نص السؤال والصور والتنسيقات والدرجات وخصائص السؤال والعناصر التابعة له والمعرف الثابت. |
| INV-OLD-039 | REQ-Q-004: إعادة الترقيم | APPROVED | [APPROVED] يجب إعادة حساب الترقيم وفق الترتيب الجديد دون تعديل الهوية الداخلية للسؤال. |
| INV-OLD-040 | REQ-Q-005: تعدد الصفحات | PROPOSED | [PROPOSED] دراسة دعم نقل الأسئلة بين الصفحات مع معالجة المساحة المتاحة وتوزيع المحتوى. ## 11. التوافق مع التطبيق القديم |
| INV-OLD-041 | REQ-LEGACY-001: عدم فقدان الوظائف | APPROVED | [APPROVED] يجب المحافظة على جميع الوظائف التي يقدمها التطبيق القديم. |
| INV-OLD-042 | REQ-LEGACY-002: فحص الوظائف | APPROVED | [APPROVED] يجب إنشاء مصفوفة تتبع تربط وظيفة التطبيق القديم بتنفيذها في التطبيق الجديد والملف المسؤول واختبار إثبات وجودها وحالة التوافق. |
| INV-OLD-043 | REQ-LEGACY-003: ترحيل البيانات | PROPOSED | [PROPOSED] دعم قراءة البيانات القديمة وترحيلها تدريجيًا مع المحافظة على النسخ الأصلية وسلامة البيانات. |
| INV-OLD-044 | REQ-LEGACY-004: التحقق من عدم التراجع | APPROVED | [APPROVED] أي إصدار جديد يجب ألا يسقط وظيفة موجودة سابقًا دون موافقة صريحة. ## 12. التوسع المستقبلي: Pro والنقاط والإعلانات |
| INV-OLD-045 | REQ-BIZ-001: الاستعداد لـ Pro | APPROVED من حيث الاستعداد | [APPROVED من حيث الاستعداد] يجب أن تسمح المعمارية بإضافة نظام اشتراكات Pro مستقبلًا دون إعادة تصميم نواة التحرير. |
| INV-OLD-046 | REQ-BIZ-002: النقاط | APPROVED من حيث الاستعداد | [APPROVED من حيث الاستعداد] يجب أن تسمح البنية بإضافة نظام نقاط قابل للتتبع وإدارة العمليات المتعلقة به. |
| INV-OLD-047 | REQ-BIZ-003: الإعلانات | APPROVED من حيث الاستعداد | [APPROVED من حيث الاستعداد] يجب فصل إدارة الإعلانات عن عمليات تحرير المستندات. |
| INV-OLD-048 | REQ-BIZ-004: استقلال الخدمات | PROPOSED | [PROPOSED] تعطل خدمات الاشتراكات أو النقاط أو الإعلانات لا ينبغي أن يمنع فتح المستندات أو تحريرها أو حفظها. هذه الأنظمة ليست ضمن نطاق التنفيذ الحالي. ## 13. تصميم ورقة الامتحان الرسمية [APPROVED – مرجع التصميم الأخير] |
| INV-OLD-049 | REQ-LAYOUT-001: الترويسة | Not explicitly tagged | تتكون الترويسة من ثلاثة مربعات: المربع الأيمن، ويتضمن الأسطر الرسمية التالية وفق القيم الافتراضية الحالية في نموذج البيانات: 1. الجمهورية اليمنية 2. وزارة التربية والتعليم 3. مكتب التربية والتعليم محافظة شبوة 4. إدارة التربية والتعليم مديرية الروضة 5. مدرسة الحذل للتعليم الأساسي المربع الأوسط: شعار  |
| INV-OLD-050 | REQ-LAYOUT-002: بيانات الطالب | Not explicitly tagged | - اسم الطالب باللغة العربية في الجهة اليمنى. - Student Name باللغة الإنجليزية في الجهة اليسرى. - الحقلان متوازيان ومتناسقان. - يتركان فارغين ليكتب الطالب اسمه بالقلم. - لا يُطلب إدخال اسم الطالب داخل التطبيق. |
| INV-OLD-051 | REQ-LAYOUT-003: شبكة الدرجات | APPROVED – تحديث 1.2 | [APPROVED – تحديث 1.2] تتكون شبكة الدرجات من 9 أعمدة × 3 صفوف، بإجمالي 27 مربعًا. ترتيب المربعات من اليمين إلى اليسار، صفًا بعد صف. / رقم المربع / المحتوى / السلوك / /---:/---/---/ / 1 / السؤال / عنوان ثابت / / 2 / الأول / عنوان ثابت / / 3 / الثاني / عنوان ثابت / / 4 / الثالث / عنوان ثابت / / 5 / ال |
| INV-OLD-052 | REQ-LAYOUT-004: شريط التعليمات | Not explicitly tagged | يتكون الشريط من: - مربع السؤال على اليمين. - مربع الدرجة على اليسار. - مستطيل في الوسط يتضمن العبارة الافتراضية المعتمدة حرفيًا: **«أجب مستعينًا بالله على جميع الأسئلة الآتية:»** هذه الصياغة معتمدة وفق النسخة المرجعية، ويجب عدم استبدال كلمة «على» بكلمة «عن». تبقى الخانتان الجانبيتان فارغتين للكتابة  |
| INV-OLD-053 | REQ-LAYOUT-005: مستطيلات الأسئلة | Not explicitly tagged | - مستطيلات عمودية على اليمين واليسار. - يتغير طول المستطيل حسب حجم السؤال. - الجهة اليمنى تكتب تلقائيًا رقم السؤال بصيغة: السؤال الأول، السؤال الثاني، السؤال الثالث، وهكذا. - الجهة اليسرى تبقى فارغة ليكتب المعلم الدرجة بنفسه. - يجب المحافظة على شكل المستطيلات السماوية العمودية وانحناء زواياها ومواقع |
| INV-OLD-054 | REQ-LAYOUT-006: التذييل | Not explicitly tagged | - الجهة اليمنى: «معلم المادة» افتراضيًا. - الجهة اليسرى: «مدير المدرسة محسن هيثم العمري» افتراضيًا. - وسط الصفحة الواحدة: «مع تمنياتنا لكم بالتوفيق والنجاح». - عند تعدد الصفحات، تظهر عبارة «للأسئلة بقية في الورقة التالية» في الصفحات السابقة، وتظهر عبارة التوفيق في الصفحة الأخيرة فقط. |
| INV-OLD-055 | REQ-LAYOUT-007: قابلية تعديل التصميم | Not explicitly tagged | جميع عناصر الترويسة وبيانات الطالب وشبكة الدرجات وشريط التعليمات ومستطيلات الأسئلة والتذييل قابلة للتعديل وفق طبيعة كل عنصر، دون الإخلال بالأبعاد الرسمية أو نسب القالب. |
| INV-OLD-056 | REQ-LAYOUT-008: الشعار الافتراضي واستبداله | Not explicitly tagged | استخدام شعار المدرسة الموجود في المستودع بوصفه الشعار الافتراضي. المسار الحالي: 'assets/images/school_logoV2.jpg' إتاحة اختيار شعار بديل من معرض صور الهاتف. لا يؤدي استبدال الشعار إلى تغيير موضع منطقة الشعار أو أبعادها أو تصميم القالب. يجب التحقق من ظهور الشعار البديل بعد الحفظ وإعادة فتح الامتحان. |
| INV-OLD-057 | REQ-LAYOUT-009: حقلا اسم الطالب | Not explicitly tagged | يظهر «اسم الطالب» باللغة العربية في الجهة اليمنى، وStudent Name باللغة الإنجليزية في الجهة اليسرى. يكون الحقلان متوازيين ومتناسقين في الأبعاد والمحاذاة، ويتركان فارغين ليكتب الطالب اسمه بالقلم. |
| INV-OLD-058 | REQ-LAYOUT-010: المستطيلات السماوية العمودية | Not explicitly tagged | زوايا المستطيلات السماوية العمودية مستديرة ومنحنية وليست حادة. يجب المحافظة على شكل الانحناء ونصف قطر الزوايا والمواضع والأبعاد وفق القياس الفعلي للصورة الأصلية. لا يجوز استخدام تقديرات بصرية أو إحداثيات تخمينية بدل القياس من الصورة الأصلية. |
| INV-OLD-059 | REQ-LAYOUT-011: وضوح النصوص وتطابق المخرجات | Not explicitly tagged | يجب أن تبقى النصوص العربية والإنجليزية والأرقام والرموز واضحة ومقروءة. يمنع تداخل النصوص مع الحدود أو الحقول أو الصور. يجب التحقق من تطابق المعاينة وملف PDF والطباعة بصريًا وقياسيًا. لا يكفي نجاح البناء أو اختبار الواجهة وحده لإثبات تطابق الطباعة. |
| INV-OLD-060 | REQ-LAYOUT-012: المراجع البصرية للقالب | Not explicitly tagged | تستخدم صورتان مرجعيتان متكاملتان: - صورة القالب الفارغ مرجعًا هندسيًا. - صورة الامتحان المعبأ مرجعًا تطبيقيًا. لا يستعاض عن أحد المرجعين بالآخر. تظل القياسات الدقيقة مستخرجة من ملف الصورة الأصلي داخل المستودع، لا من تقديرات بصرية أو من نسخة شاشة. |
| INV-OLD-061 | REQ-LAYOUT-013: حماية القالب المرجعي | APPROVED | [APPROVED] القالب الأخير المعتمد هو المرجع الثابت للتصميم. لا يجوز تغيير هندسة الورقة أو الترويسة أو الجداول أو الإطارات أو الخطوط أو توزيع المناطق أو أبعاد العناصر دون إذن صريح من المستخدم. التغييرات الوظيفية التي لا تغير شكل القالب يمكن تنفيذها وفق موافقة المستخدم وحدود التغيير المسموح بها. أي تعد |
| INV-OLD-062 | REQ-NFR-001: الدقة | Not explicitly tagged | الحفاظ على مواقع العناصر وأحجامها ودقة القوالب. |
| INV-OLD-063 | REQ-NFR-002: الأداء | Not explicitly tagged | يجب ألا تؤدي إضافة طبقات التحرير أو الصور إلى جعل العمليات اليومية غير عملية. |
| INV-OLD-064 | REQ-NFR-003: سلامة البيانات | Not explicitly tagged | منع فقدان الأسئلة والصور والتنسيقات ودرجات الأسئلة أثناء الحفظ أو التعديل أو التصدير. |
| INV-OLD-065 | REQ-NFR-004: الاستقرار | Not explicitly tagged | معالجة الأخطاء دون إتلاف المستند أو فقدان التعديلات السابقة. |
| INV-OLD-066 | REQ-NFR-005: قابلية التوسع | Not explicitly tagged | إمكانية إضافة أنواع جديدة من الأسئلة والعناصر والمحركات والخدمات. |
| INV-OLD-067 | REQ-NFR-006: قابلية الصيانة | PLANNED | فصل المسؤوليات ومنع تداخل محركات البيانات والعرض والتصدير والتحرير. ## 15. متطلبات الاختبار والقبول يجب ألا تعتبر أي ميزة مكتملة بمجرد وجود ملف أو دالة تحمل اسمها. يلزم إثبات كل متطلب باختبار مناسب. / المجال / اختبار القبول / /---/---/ / الورق / مطابقة الأبعاد الأصلية وA4 / / القوالب / مقارنة بصرية  |

**Phase caution:** The v1.2 document metadata calls itself a Phase 2 execution/engineering requirements specification, but it includes a mix of approved product behavior, proposed architecture, legacy parity, functional implementation and acceptance evidence. Its metadata alone does not settle the later Phase 2/Phase 3 allocation. Each item remains a candidate for reconciliation against the newer Phase 2 roadmap and Phase 3 execution roadmap. No L1/L2/L3 placement is made here.

### 13.3 README legacy-state and roadmap candidates

| Inventory ID | Capability / statement | Source status | Source |
|---|---|---|---|
| INV-OLD-070 | إنشاء مستند امتحان مستقل وحفظه محليًا في SQLite | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-071 | محرر صفحة A4 مع معاينة مباشرة واتجاه RTL | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-072 | إضافة عناصر نصية وأسئلة وتحريرها وتحديدها وتحريكها وحذفها | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-073 | إنشاء صفحات متعددة والتنقل والحذف مع إبقاء صفحة واحدة على الأقل | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-074 | إدراج الصور من المعرض ونسخها لمساحة التطبيق المحلية | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-075 | تخزين الصفحات والعناصر في JSON ذي schema version | LEGACY-PRESENT (README claim) | README.md |
| INV-OLD-076 | اختبارات تسلسل المستند متعدد الصفحات واختبار واجهة المحرر | TEST-AUTHORED claim; execution status not proven by README | README.md |

The README additionally lists the following roadmap capabilities, which must be retained as product-history candidates and checked against later approvals and the newer roadmap:
- Structured tables and formatting controls / element resizing.
- A formal A4 exam-paper template and its official header fields.
- School identity settings, reusable school templates and independent watermark controls.
- Reusable question templates: multiple choice, true/false, fill-in, explain why, define, compare, causes/results, solve problems, matching columns and open questions.
- Editable math, chemistry, matrix and geometry authoring elements.
- Header/watermark/logo asset management.
- PDF export and print fidelity using text/vector output where possible.
- Android APK build and verification.

The README explicitly states that image insertion, tables, advanced scientific tools, PDF export and printing were not yet complete at the time represented by that document. These are historical status statements, not current status assertions.

### 13.4 Issue #22 — package-level detail and reconciliation warning

Issue #22 is titled **[البناء القادم] إضافة حقول درجات الأسئلة في صفحة التنسيق** and identifies the canonical package as `GRADING_AND_MULTI_PAGE_TOTAL`. Its body explicitly couples grade inputs with the multi-page overall-total behavior and says neither may be implemented or accepted independently.

The issue specifies:
- One grade input for each actual question, not a hard-coded seven inputs per page.
- A one-page exam retains its seven question slots and existing total position.
- In multi-page exams, the final question slot on the final page is replaced by the overall exam total (Q14 in a two-page exam; Q21 in a three-page exam).
- The penultimate slot is labeled “المجموع”; the last slot displays the total across all actual questions and pages.
- Integer-only grades, Arabic singular/plural wording, persistence/reopen, and an empty handwritten “الدرجة المستحقة” row.
- No change to score-grid geometry, styling or template; no student-grade-management system.
- The final accompanying wording for the overall total is explicitly unresolved in the issue body.
- Implementation is subject to a limited functional unlock and the designated build trigger.

**Material reconciliation required:** v1.2 REQ-LAYOUT-003 and its GH-022 summary describe seven fixed question-grade inputs and an eighth total cell; Issue #22 refines this to a dynamic per-actual-question model and a multi-page final-page replacement rule. These are not safely mergeable as identical specifications. Keep both source records and treat Issue #22 as a later, more specific package definition pending confirmation against the newer roadmap and user-approved project decisions.

### 13.5 Historical phase-plan conflict

The legacy repository contains `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md`, which historically defines Phase 2.5 as a planned checkpoint between Phase 2 and Phase 3. The current project decision abolishes Phase 2.5. Therefore:
- Preserve this file as historical evidence of the former plan.
- Do not restore Phase 2.5 to the current phase structure.
- Extract any still-valid requirements from it only after checking whether they were carried into Phase 2, Phase 3 or another approved record.
- Mark superseded phase-placement text as historical/superseded, not as current project scope.

### 13.6 R1 findings and unresolved items

1. v1.2 is explicitly marked finally approved as a requirements document, but individual rows retain their own APPROVED / PROPOSED / VERIFY / PLANNED distinctions. Document-level approval does not promote every proposal to an approved requirement.
2. The requirements document records 12 open technical/product matters (OPEN-001 through OPEN-012), including physical template dimensions, coordinate transforms, PDF technology, scanned-PDF/OCR scope, advanced mathematics, cross-page question movement, SQLite migration, fonts/licensing, Pro/points/ads, Undo/Redo boundaries and supported PDF types. Each must become a separately traceable inventory item.
3. The README roadmap and v1.2 requirements overlap in areas such as school templates, math/science editors, PDF/print and question templates; they must be deduplicated only after source-level semantic comparison.
4. Issue #22 expands the grade package beyond the abbreviated GH-022 requirements summary in v1.2.
5. The Phase 2.5 file is superseded as a phase plan but may contain still-valid work packages; these require selective reconciliation.
6. ADR-001 and ADR-002 introduce commercial, licensing, security, release-control and update requirements not fully represented in v1.2. Their full content must be extracted before R1 closes.
7. The large Project Audit Register and Handoff Register contain many dated owner decisions and later corrections; their sections must be mined in chronological order to avoid using superseded snapshots.
8. The recovered legacy app notes, measurement map, programmatic template and dynamic side-panel spec add behaviors and implementation constraints beyond the top-level requirements document.

### 13.7 R1 remaining work

- [ ] Extract the complete Phase 3 execution roadmap, including all engine, shared-system, feature-package and acceptance workstreams.
- [ ] Extract ADR-001 and ADR-002 fully, including phase placement, explicit deferrals, release gates and security obligations.
- [ ] Review the Phase 2.5 document for requirements that survived its cancellation.
- [ ] Extract the relevant owner decisions chronologically from both project audit and handoff registers; identify superseded entries.
- [ ] Extract the legacy recovery, template measurement, side-panel and font requirements in full.
- [ ] Inspect relevant GitHub issues and pull requests, including Issue #3 and any records referenced by the authoritative documents.
- [ ] Reconcile all candidate duplicates and conflicts; assign final inventory IDs.
- [ ] Complete R1 source coverage and publish its final round progress line.

**R1 progress: 60% — IN PROGRESS.**  
**R0 progress: 70% — IN PROGRESS (repository identity and branch census recorded; default-branch/head/source-tree relationship and commit baseline still require verification).**

### 13.8 Progress protocol

At the end of every round, record:
- round completion percentage;
- overall inventory completion percentage;
- completed source categories;
- pending source categories and blockers;
- number of new canonical items and conflicts discovered.

Percentages measure inventory coverage, not implementation completion or project-phase completion.


---

## 13.9 R1 — Source extraction batch 2 (2026-12-02)

This batch inspected the legacy repository sources below. Source SHAs are recorded to make the extraction reproducible.

| Source | Blob SHA | Extraction result |
|---|---|---|
| `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` | `53bedbf6406302a4fa174cde322acffeb730f389` | Full Phase 3 workstream and acceptance scope reviewed |
| `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` | `4bf3cd112abe0976d59217ce185380944d2da2f3` | Full entitlement, security, dashboard, phase and deferral decisions reviewed |
| `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` | `7343cb346377b30058b7a37e5d52c7c8098efb28` | Full release invariant, minimum gate, update, signing, recovery and release gates reviewed |
| `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md` | `7145ade7cd0d7c22c4ce3590bf0f33d756f108f0` | Full historical scope reviewed; phase placement superseded |
| `docs/legacy-app-recovery/README.md` | `4b2ebff68c8448b6a36815aa740543fb9c099255` | Recovery, legacy behaviors, data hazards and migration candidates reviewed |
| `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` | `83c1de4ad9622eb5c24a9465edf118e863f3dc0f` | A4 measurements, score grid, page labels and protected template behavior reviewed |
| `docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md` | `a08453f78089f31da8a1469a8f723e1654e4dcac` | Rendering layer, sizing and calibration contracts reviewed |
| `FONT-INVENTORY.md` | `a81727fc1c0c0fbeb834708e10b6abf2986efa32` | Twelve-font inventory and unresolved redistribution licensing reviewed |
| GitHub Issue #3 | updated `2026-11-17T23:01:11Z` | Full issue body reviewed; historical defect requirements distinguished from later handset confirmation |
| GitHub Issue #22 | updated `2026-11-21T19:59:54Z` | Full canonical package body reviewed; build trigger and coupled scope confirmed |

### A. Phase 3 roadmap — candidate implementation packages

The legacy Phase 3 roadmap defines the following production implementation and acceptance packages. These are source-derived planned scope, not evidence of current implementation.

**A1–A7 — production engines**
- **E1:** production multi-page workspace; camera/zoom/pan/viewport transforms; selection, hit testing, gestures, drag/resize, snapping/alignment, layer order; protected template elements; performance; lifecycle, undo/redo, save/restore and regression.
- **E2:** paragraph/text runs; Arabic RTL, English LTR and mixed BiDi; typography and paragraph controls; cursor/selection/IME/clipboard/partial formatting; wrapping, measurement and fallback; kashida integrity; independent character/span sizing; persistence/reopen and PDF fidelity.
- **E3:** editable structured mathematical source; fractions, roots, powers, subscripts, symbols and compound expressions; matrix construction/row-column/cell editing/resizing/persistence/insertion; Flutter-owned canonical data; offline/error recovery/accessibility and PDF fidelity.
- **E4:** semantic points/lines/segments/rays/circles/arcs/polygons/triangles/angles/labels/measurements; construction/intersections/constraints/dependent points/provenance; angle direction and coordinate frames; scale-aware tolerances, degeneracy, deterministic results, hit/snap and PDF rendering.
- **E5:** formulas, subscripts, superscript charges, states, arrows, conditions and balanced equations; approved school-level organic structures where in scope; editable source/model, persistence, Flutter integration, offline/error recovery and PDF.
- **E6:** stable Asset IDs; gallery/camera/files import; interrupted-picker recovery; validation, private durable storage, metadata/checksums; original/edited assets; references/safe deletion; backup/restore/portability/missing-file/corruption recovery; question-image editing and PDF integration.
- **E7:** typed questions, subquestions, options, answer components, marks and relationships; numbering/order/grouping/page flow; move/swap preserving identity/content/format/assets/marks; editable structured tables with stable identities and RTL/PDF; question builder/types; approved multi-version exams; grades/totals only under their separate approved schedule and trigger.

**B — shared document lifecycle:** production Document Core and versioned schema adapters; stable IDs and typed validation; command-based mutation and engine boundaries; undo/redo, transaction grouping, cancellation/recovery; autosave/persistence/integrity/migration/backup/restore; offline-first and safe failure/conflict behavior; shared font/asset resolution; diagnostics; portability and lifecycle regression tests. Undocumented direct writes across engine ownership boundaries are prohibited.

**C — PDF & Print:** independent renderer (not viewport/widget/screen capture); reads canonical document data; metadata-driven page size/orientation; Arabic shaping and fonts; renders math/matrix/geometry/chemistry/images; multipage/page breaks/clipping/margins/A4; searchable/selectable text where feasible; validates page boxes/fonts/text extraction/image resolution/integrity; treats editor layout, generated PDF and physical print as distinct acceptance targets.

**D — teacher requests:** image editing inside a question with reposition/resize/confirm/return/lock; move/swap questions without loss of identity/content/format/assets/numbering/marks/totals; enlarge selected character/span preserving RTL/BiDi/wrapping/mixed content/save-reopen/PDF. Each requires handset, persistence and regression acceptance.

**E — researched source packages, conditional:** YouTube Source 01 (Question Builder, RTL Math Editor, Matrix Generator, Chemistry Editor, Geometry Canvas, Multi-Version Exams, Header & Layout, A4 PDF Export & Print); Source 02 (structured editable tables with stable table/row/column/cell IDs, commands, undo/redo, persistence, RTL, question/page integration and PDF); Source 03 (selection/edit modes, confirm/cancel/add/insert/delete/replace, text/background/border properties, dimensions/spacing/page settings/navigation/save/restore/PDF/print). The roadmap explicitly says these packages are not automatically authorized by research alone; consolidated scope and owner approval govern them.

**F — legacy parity and teacher acceptance:** Phase 2 L1 is architectural-impact review only; Phase 3 L2 covers mapping each approved legacy function to new behavior, content/layout/interaction/persistence/export/print verification, non-destructive migration, representative short/long/mixed/image/table/multipage tests, end-to-end teacher workflows, and explicit acceptance of intentional differences.

**G — administration, License Center and commercialization:** mobile-first Arabic RTL dashboard; authenticated server-side admin and RBAC; user/device/license/code/entitlement management; Trial/permanent Base/optional Pro Monthly/Annual; manual payment confirmation initially; code issuance/redemption atomicity, rate limiting, device limits/transfers, suspension/revocation/audit; reports; secret management/signing rotation/backup/recovery. Integrate release policy (latest/minimum version, mandatory/optional modes, release notes/artifact metadata) and owner recovery independent of dashboard. Public free pilot remains fully editable, no subscription/code gate, approximately 30-day planning target extendable by owner; distinct from admin-issued Trial; paid activation only after commercial readiness and explicit owner approval.

**Issue #22 separately controlled package:** the roadmap carries forward the handset-build trigger and owner notification requirement. Do not implement, schedule or include in a build before the trigger. Preserve score-grid geometry and implement integer-only values and approved multi-page behavior only after authorization.

**Phase 3 dependency sequence recorded by source:** freeze accepted Phase 2/legacy contracts; shared document/command/persistence/migration/recovery; E1 production; E2 and E6 vertical slices; E7 questions/tables; E3/E4/E5; independent PDF & Print; teacher and approved source packages; legacy parity; dashboard/License Center/release integration; full regression/performance/security/backup/restore/handset/PDF/print; commercial gate and explicit owner authorization. This is retained as a legacy-roadmap candidate sequence and must be reconciled with current Phase 2 decisions before execution.

**Phase 3 exit:** production engine scope integrated; shared lifecycle/recovery; PDF/physical print; legacy parity/teacher workflows; approved teacher/source packages completed or explicitly deferred; migration/backup/security/performance; dashboard/License Center; release management and recovery. Paid launch is an additional independent gate and is not automatic on Phase 3 completion.

### B. ADR-001 — entitlement and commercialization decisions

Source status: user-approved product decisions and architecture baseline for planning. Former pre-Phase-3 checkpoint placement is superseded; no standalone Monetization-Ready gate controls Phase 3 entry. Commercial-readiness requirements remain a separate paid-launch gate. ADR itself authorizes documentation/architecture only, not implementation.

- Trial is administrator-issued, unique and one-time; duration/device limit set at issuance; clock starts at successful redemption using server time; no automatic second trial. Expiry changes the app to read-only, while preserving open/read/export/recovery access under the data-protection policy.
- Base is a one-time payment and one-time code redemption creating a permanent, non-expiring Base license. Admin controls price, active-device limit and transfer policy. Controlled suspension/revocation for fraud/refund/abuse/explicit administrative action is possible but must be audited and must not destroy user data. Prices/terms are server-managed, not hard-coded in APK.
- Pro is optional on top of active Base, initially monthly/annual. Pro expiry removes Pro entitlements and returns to Base; it never removes permanent Base. Pro Lifetime is not in initial release scope.
- Device count is configurable per license; transfer revokes old binding and issues a fresh device-bound certificate; events are audited; IMEI/Android ID alone is insufficient device identity.
- Initial distribution is direct APK. Initial payment is local/manual with administrator confirmation; no payment processor required. Entitlement enforcement is separate from payment processing.
- Central Entitlements service is the single feature-access authority; engines/shared systems consume decisions and must not independently implement payment, redemption or subscription rules.
- Initial states: Trial Active, Trial Expired (read-only), Base Active, Pro Active, Pro Expired (Base remains), Suspended/Revoked.
- Architecture target: Cloudflare Pages Arabic RTL admin UI, Cloudflare Workers API, Supabase PostgreSQL, Supabase Auth or equivalent server-validated admin identity, Ed25519 signing, Android Keystore device key, existing Flutter client. This is a target, not provisioned infrastructure. Free-tier quotas/availability must be checked at implementation; no billing method, paid upgrade or charge without explicit approval. No separate Android admin app.
- Security: cryptographically secure activation codes with at least 128-bit entropy; store only secure hash/HMAC; rate-limit; atomic redemption; server-only Ed25519 private key and public verification key in app; key IDs for rotation; per-installation Android Keystore key; HTTPS; no service-role/signing secrets in browser/APK/repository; auditable immutable issuance/redemption/payment/device/Pro/suspension/revocation events.
- Offline: first activation/redemption requires connectivity; signed certificate verified locally after activation; 30-day offline grace is a proposed initial value, not final. Revocation cannot reach permanently offline devices instantly. License/service failure must not destroy local exam data; trial expiry is read-only; Pro expiry returns to Base; recovery/export remains available under policy.
- Dashboard minimum: issue Trial/Base codes; configure duration/devices/Base price; grant/renew/expire Pro; view devices and transfer/revoke; customer/license/redemption history; suspend/revoke/replace with reason/audit; admin roles/permissions; operational/sales summaries.
- Phase 2 must deliver minimum Remote Release & Update Gate before any public APK; full dashboard/licensing/commercial operations are Phase 3. Free pilot has no subscription/code gate and is distinct from Trial. Former 7–10-day dashboard target is withdrawn; approximately 30 days is extendable planning only. Paid activation requires commercial-readiness gate and explicit owner approval.
- Explicit deferrals: payment gateway/automatic card processing, in-app checkout, ad SDK/network (only provider-independent boundary in architecture review), separate Android admin app, Pro Lifetime, paid hosting/custom domain/paid database/automatic upgrades, school/organization billing/seats, production licensing implementation during Phase 2.

### C. ADR-002 — permanent release-control invariant

Source status: approved product/architectural principle; implementation pending Phase 2. No distributable Android release may ship without a reliable, tested owner-controlled remote release-control/update path. Full dashboard is not prerequisite for first release; minimum gate is.

- Phase 2 minimum gate before first public APK: stable owner-controlled HTTPS endpoint; policy fields for latest/minimum version, optional/mandatory mode, release notes, APK URI and expected digest; startup/resume check with bounded cache; mandatory-update blocking when unsupported; optional deferral; in-app download progress/cancel/retry and errors; SHA-256 integrity verification; Android official installer handoff (no silent install promise); post-install/relaunch version check; tests for online/offline/timeout/malformed/stale policy/download failure/digest mismatch/storage/installer cancellation/policy transitions.
- Do not claim installation until Android reports the new package version. Keep applicationId stable, signing identity continuous and signing-key recovery backed up; increment versionCode; verify package identity and signing certificate as well as digest. Never embed signing/private service secrets in APK or public repo.
- Target architecture: Cloudflare Workers policy API, Supabase PostgreSQL configuration, Cloudflare R2 or controlled GitHub Release artifacts, temporary restricted owner console/API, future integrated Arabic RTL dashboard, Flutter client. Targets require implementation-time validation; no assertion of provisioned resources.
- Offline/failure: no remote command reaches offline device immediately; use last valid cached policy with bounded freshness/grace; arbitrary network failure is not proof app is obsolete; mandatory enforcement only after validated policy; never make local exams inaccessible due to service/update failure; atomic download/verify/install; preserve old app/data if installation fails/cancels; documented owner recovery path.
- Security/operations: TLS; schema/version/URL/digest validation; signed release metadata or equivalent authenticated integrity; endpoint rate limiting/monitoring; owner MFA; secure backups of config/deployment/signing/recovery; release log; safe rollback only to known-safe version, never roll back versionCode or reuse signing identity.
- Public free-pilot gate and paid-launch gate are separate. Pilot full editing/no activation gate; paid launch waits for dashboard, Base/Pro/Trial/device/audit tests, release integration, parity/migration/recovery/privacy/security, and explicit owner authorization.
- ADR explicitly authorizes architecture/documentation only, not implementation/deployment/billing by itself. Telegram is not update channel; Google Play not required; silent APK install not promised; no fixed dashboard deadline.

### D. Former Phase 2.5 source — retained historically, phase status superseded

The source's old purpose was a post-Phase-2 consolidation/exit gate before Phase 3. Its phase position and all references to a live Phase 2.5 are **SUPERSEDED** by the current explicit project decision abolishing Phase 2.5. Do not restore the stage or its exit gate.

Potentially surviving work products are not a phase: unified feature traceability, dependency graph, legacy Level 2/teacher acceptance scope, deferred-items register, risk/technology decision reconciliation, schema/migration/backup/restore/offline/asset portability review, release/signing recovery review, monetization safeguards and commercial-readiness requirements. Redistribute technical safeguards into Phase 2 architecture/system gates and paid-launch readiness into Phase 3 commercial acceptance. No separate Monetization-Ready checkpoint is retained.

The former document's non-goals remain useful historical constraints: no production E1–E7 feature implementation in that consolidation activity; no teacher/source-package implementation merely to satisfy a checklist; no full dashboard/licensing/commercial enforcement before authorization; no protected-template changes; no false completion based on document presence. Its free-pilot distinction and extendable ~30-day planning target are corroborated by ADR-001/002.

### E. Legacy recovery and template-specific findings

**Legacy app recovery**
- Recovered APK is a decompiled reference, not clean build-ready Java; do not transplant reconstructed source blindly.
- Verified legacy responsibilities: HomeActivity exam list/create/edit/open; EnterOneActivity question editor, question text, mark/side fields, per-question style and math-symbol insertion; ExzamVActivity preview/page continuation/question management/PDF generation and sharing; DatabaseHelper SQLite dynamic tables/CRUD; editable heading form and compact editor/preview layouts.
- Recovered editor behavior: font-size spinner range 0–59; 12 bundled TTF choices; bold/italic/right-center-left alignment per question; math symbol inserts at caret; question records preserve text, two adjacent fields, font size, line-spacing/style, font asset and text direction/alignment in per-exam JSON in SharedPreferences; question lists keyed by exam ID/page; exam metadata separately in SQLite table Tuall; legacy PDF via Android PdfDocument for first and optional second page.
- Destructive migration hazard: legacy onUpgrade drops `nabeel_table`. Never reuse that upgrade logic or destructive migration. Only explicit tested import if original SQLite/SharedPreferences data is actually obtained.
- Legacy APK assets include icon/emblem variants and 12 fonts. Licensing/redistribution unverified; do not bundle fonts until cleared. Do not copy another school's identity/developer attribution from legacy header.
- A Flutter-native math-symbol picker is recorded as already ported in the legacy recovery branch; this is a source observation, not evidence of its current state in the new repository.
- Migration candidates: licensed Arabic font-selection experience; compare legacy question metadata/mark-side fields with Flutter model; selectively port non-library assets only if they improve the protected current template; import only if original user data is obtained.

**Official template measurements and protection**
- A4 logical coordinate system is 595 × 842 points. Measurement map records exact outer/inner frame, three header panels, instruction band, lower strip, question area and footer coordinates; score grid is 9 × 3 / 27 cells, RTL order.
- Page ordinal labels continue 1–7, 8–14, 15–21; fixed labels and rows are described in the measurement source. User clarified page 2/3 must not repeat page 1 ordinals.
- Protected: cyan capsule fill/outline/width/radius/side coordinates; one capsule pair per logical question; student-name field only on first page; bilingual exam language independent from app locale; header center contains logo only; no text overlaid there; official institutional lines on right; exam details on left; one student-name field under header; lower strip side cells empty and center instruction only; questions constrained before footer; existing pagination must not exceed three pages; score-grid/footer geometry unchanged.
- The map notes remaining header baseline/logo calibration and preview/PDF verification. These are historical evidence obligations, not authority to reopen template changes against the user's later practical baseline confirmation.

**Dynamic question side panels**
- Six cyan panels are painted as two independent vector capsules per logical question group by a page-level painter, below editable content and above stationery background; page layout owns question vertical position/height.
- Reference mapped from 1091×1536 image to 595×842 A4. Left/right X and widths, colors, 2.2 pt outlines and 7.1 pt painter path radius are calibrated values; raster anti-aliasing means these are approximations, not original Bézier points.
- Labels use existing sideLabelRight/sideLabelLeft; panels share vertical center and follow measured question height; panel height includes rotated label natural width plus padding; question measurement reserves that minimum; text/font/wrapping/page reflow recalculates geometry; Arabic labels rotate as complete runs, not stacked characters; imported PDF backgrounds remain separate.
- Tests are reported for short/long labels, minimum height, expansion, pair alignment, calibrated coordinates and widget label wiring. This is authored-test/source evidence only unless separate execution evidence is cited.

**Fonts**
- Twelve font files inventoried: UKIJ Diwani Tom Arabic, Arial, Mohammad Bold Art, JF Flat, Sultan variants, Mohammad Head, Andalus, Noto Kufi Arabic, Ara Alharbi Syria-Alqusair. Exact filenames and families remain in source inventory.
- Existing Flutter template requests family NotoKufiArabic and the APK contains nasa_soft160.ttf with internal family Noto Kufi Arabic; source says pubspec registers it. This is a technical mapping, not redistribution clearance.
- Licensing for every legacy font remains unverified; clearance is required before redistribution/bundling.

### F. Issue #3 and Issue #22 — current evidence distinction

**Issue #3** remains administratively open. Its body describes historical layout defects and requirements for A4 coordinate normalization, RTL/multiline measurement, header/grade alignment, consistent preview/PDF/print layout and tests across screen sizes/long Arabic questions. The issue body itself says it does not prove implementation. However, the legacy audit/handoff records later user confirmation that the installed BASELINE 01 corrected the template placement and was practically tested. Preserve both facts: issue remains open in GitHub; practical baseline defect is user-confirmed resolved. Do not reopen implementation solely because the issue is open.

**Issue #22** remains open and deferred. Its full body confirms canonical package `GRADING_AND_MULTI_PAGE_TOTAL`; grade inputs and multipage total are coupled and cannot be implemented/accepted separately. It specifies one input per actual question, one-page seven slots unchanged, multi-page final question slot replaced by total (Q14 for two pages, Q21 for three), penultimate slot labeled «المجموع», total across all pages in final slot, integer-only grades, correct Arabic singular/plural, persistence/reopen, third row blank for handwritten achieved grade, and no grid/style/template geometry changes or student-grade system. Final accompanying wording remains unresolved. It requires limited functional unlock and the designated build trigger; roadmap records first upcoming owner handset-install build plus explicit owner notification. No implementation or build inclusion before that trigger.

### G. R1 progress recalibration

This batch closes source review for the Phase 3 roadmap, both ADRs, former Phase 2.5 document, legacy recovery notes, template measurement map, side-panel specification, font inventory, and full bodies of Issues #3/#22. It does **not** close R1: the two large chronological owner-decision registers still require systematic extraction, and referenced GitHub records plus final deduplication/ID normalization remain open.

**R1 progress: 72% — IN PROGRESS.**  
`██████████████░░░░░░` 72%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 26% — IN PROGRESS.**  
`█████░░░░░░░░░░░░░░░` 26%

Progress percentages measure reviewed source coverage and reconciliation, not software implementation or phase completion. Overall progress is weighted across the ten inventory rounds; the remaining repository-wide rounds (R2–R9) are not complete.

**R1 remaining:** chronological mining of both audit registers; referenced issue/PR evidence; source coverage reconciliation; duplicate/conflict normalization; final R1 completion audit.


## 13.10 R1 — Chronological owner-register and Phase 2 architecture extraction batch 3 (2026-12-02)

**Source access correction:** the legacy repository is accessible through its separately linked GitHub account. The earlier access failure was caused by selecting the new/build account for the legacy repository; it was not a repository-availability or collaboration-permission problem.

### Source set and immutable references

| Source ID | Repository / ref | File | Blob SHA | Extraction |
|---|---|---|---|---|
| SRC-OLD-015 | Legacy / `main` | `docs/project/PROJECT_AUDIT_REGISTER.md` | `99a4e017a9b2815d9b02fb504287358cc532b834` | Full 158,533-character document fetched; chronological decisions and relevant product/phase sections mined |
| SRC-OLD-016 | Legacy / `main` | `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` | `7d8e54fddf0ba63b907ce2897ce9527a557eb6fe` | Full 120,969-character document fetched; phase boundaries, teacher requests, video-derived scope and owner amendments mined |
| SRC-OLD-017 | Legacy / `phase-2-engine-map` | `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` | `97bf95cf1b88a28fbef06c2214145a348a54e0e3` | Phase 2 scope, minimum E1, E2–E7 boundary, legacy Level 1, teacher preparation, Source 01 and WebView gate extracted |
| SRC-OLD-018 | Legacy / `phase-2-engine-map` | `docs/architecture/PHASE-2_ENGINE_MAP_RESEARCH.md` | `fb3a319732b93bed0c8ab76512c3df94273cc46a` | Engine contracts, approved Assets lifecycle, coordinate review, Source 02/03 foundations and License Center boundary extracted |

The two project registers and the Phase 2 roadmap were also fetched from their current expected refs. The Phase 2 roadmap and engine-map research are branch-specific sources; their absence from legacy `main` is not treated as evidence that they do not exist.

### Newly admitted canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-077 | Seven-engine user-visible capability map and distinct engine ownership | PLANNED / architecture boundary; P2 preparation → P3 capability delivery | E1–E7 | Audit Register §22 and engine-map §2. E1 owns page workspace/viewport/interactions; E4 owns semantic geometry; E2 text/RTL; E3 math/matrix; E5 chemistry; E6 assets; E7 exam/question semantics. These are intended outcomes, not implementation evidence. |
| INV-OLD-078 | Shared platform foundations are first-class systems, not optional glue or extra engines | APPROVED architecture direction; P2 | Document Core, Command & History, Persistence, E6, PDF & Print, Fonts, Test Infrastructure | Audit Register §23 and engine-map §§3, 41. Includes canonical document/schema and stable IDs/migrations, command/history, autosave/recovery/integrity, managed asset references, independent PDF renderer, font registry/embedding/metric consistency and test infrastructure. |
| INV-OLD-079 | Retain seven engines; do not create an eighth engine solely for capability completeness | APPROVED architecture disposition; P2 | Cross-domain | Audit Register §23. Candidate expansions such as question bank/blueprint are initially E7 or bounded shared services, not an automatic new engine. |
| INV-OLD-080 | First application update scope: stabilize baseline, validate Arabic text, strengthen E7 authoring, document-quality checks, PDF/print parity and persistence/recovery | PROPOSED; phase placement unresolved pending current roadmap reconciliation | E2, E7, PDF & Print, Persistence, cross-domain | Audit Register §24. Explicitly provisional and not implementation authorization. Its exclusions include cloud collaboration, institutional administration, analytics, automatic exam generation, schema-v1 change and template-coordinate change. |
| INV-OLD-081 | Assessment Design expansion: searchable/classifiable question bank, topic/objective tags, assessment blueprint, marks/difficulty distribution, balanced selection, multiple forms and coverage validation | PROPOSED candidate; later scoping required, not committed first-update scope | E7 / cross-domain validation | Audit Register §25. Requires stable question/document models and metadata/validation contracts. Not an eighth engine or approved implementation package. |
| INV-OLD-082 | Split legacy audit into Phase 2 Level 1 architectural-impact review and Phase 3 Level 2 feature parity/acceptance | APPROVED phase-boundary decision; P2 PREP → P3 EXEC | Cross-domain, E1–E7 and shared systems | Audit Register update 2026-11-21 and Handoff update 2026-11-21. Level 1 maps existing legacy features to contracts, data ownership, storage/assets, layout, PDF/print, validation, tests and future readiness; Level 2 performs feature-by-feature implementation/equivalence, traceability and acceptance. |
| INV-OLD-083 | Consolidated teacher-workflow acceptance set | PLANNED / approved acceptance scope; P3 | E7 and relevant engines/shared systems | Audit Register § update 2026-11-21 and Handoff Level 2 update. Includes MCQ, true/false, fill blank, essay/long and short answers, multipart questions, hierarchy/renumbering, question/subquestion marks, automatic totals and integer validation, reusable library, copy/move/reuse, completeness checks, A/B/C forms, configurable shuffling with reproducible seed/saved permutation, preserved relationships, form-specific answer keys, and cross-cutting RTL/math/chemistry/geometry/assets/page/PDF/offline/autosave/recovery/undo-redo integrity. Future school-management modules remain excluded. |
| INV-OLD-084 | Dedicated image-edit mode inside a question, with confirm/exit and accidental-movement lock | APPROVED teacher requirement; P2 PREP → P3 EXEC | E6, E1, E7 | Audit Register and Handoff teacher-interaction update 2026-11-21; Phase 2 roadmap teacher groundwork. This is an interaction-state lifecycle, not merely resize/reposition. |
| INV-OLD-085 | Move or swap complete question entities without losing identity or attached content | APPROVED teacher requirement; P2 PREP → P3 EXEC | E7, E1, E2, E3, E5, E6, Page Flow, Document Core | Preserve text, formatting, images/assets, math/matrix, child parts, options and marks; renumber from canonical order; synchronize number/mark capsules and score grid; recalculate totals; prevent orphaned references. Sources: Audit Register and Handoff teacher-interaction update 2026-11-21. |
| INV-OLD-086 | Independently enlarge a selected character or text span within a question | APPROVED teacher requirement; P2 PREP → P3 EXEC | E2, E7, Document Core, PDF & Print | Preserve RTL/BiDi, wrapping, mixed content, save/reopen and output behavior. Intended specifically for early-grade question authoring. Sources: Audit Register and Handoff teacher-interaction update 2026-11-21; Phase 2 roadmap teacher groundwork. |
| INV-OLD-087 | Multi-page whole-exam total: replace only the final question slot on the final page | APPROVED behavior; separately triggered/deferred implementation | E7, Page Flow, Document Core, PDF & Print | Audit Register approved multi-page rule 2026-11-21, Issue #22 and Phase 3 roadmap §9. One-page exams remain unchanged; page 2 final Q14 or page 3 final Q21 is replaced; penultimate slot reads «المجموع» and final slot displays the total across all pages. Keep grade-input and multi-page-total behavior coupled. The package remains blocked until the first owner-designated handset-install build and explicit owner notification; no earlier scheduling/build inclusion. |
| INV-OLD-088 | One shared editing method and edit-state lifecycle across every supported question type | APPROVED cross-question requirement; P2 PREP → P3 EXEC | E1, E2, E7, E6 and shared systems | Engine-map §48.1 and Handoff Source 02/03 updates. Common select → explicit edit → edit → confirm/cancel lifecycle; stable targeting/identity; transient selection separate from canonical content; common insertion, mutation, clipboard, style, validation, history, persistence, preview and output contracts. Specialized content tools may differ, but interaction patterns must remain consistent. |
| INV-OLD-089 | Structured editable tables with stable table/row/column/cell identity and full editing workflow | P2 architectural preparation → P3 implementation/acceptance | E7, E1, E2, Document Core, Command & History, Persistence, PDF & Print | Engine-map §48 and Phase 3 roadmap §A7/Source 02. Includes row/column structural commands, selection targeting, RTL cell content, formatting, spacing, copy/replace, persistence, undo/redo, question/page integration and independent PDF rendering. Detailed UI behaviors remain Phase 3; aggregation semantics shown in the source require confirmation before implementation. |
| INV-OLD-090 | Shared general editing interface and global page-setting semantics | P2 contracts/validation → P3 UI and acceptance | E1, E2, E7, Document Core, Page Flow | Engine-map §49 and Handoff Source 03. Includes common add-question versus add-paragraph/element semantics, relative placement, page/screen sizing and zoom, page navigation by controls/swipe, shared typography/property editing, and persistent visibility settings for header, question box, seat number, decorative frame/background and light ruling. The source requires the described settings to apply across all pages; exact setting scope must remain explicit in the model. |
| INV-OLD-091 | Phase 2 must deliver minimum real E1; full production E2–E7 remains Phase 3 | APPROVED controlling phase-scope amendment; P2 E1 minimum + P2 research/contracts for E2–E7 → P3 full production | E1–E7 | Phase 2 roadmap owner-approved baseline 2026-11-24 and Audit Register/Handoff amendment. E1 minimum includes finite page workspace, canonical page coordinates, camera/zoom/pan, page rendering/multipage presentation, selection/hit testing, gesture ownership, minimum move/resize, bounded snapping, shared-state integration, persistence/reopen and executed tests/device evidence where required. E2–E7 Phase 2 obligations are research, contracts, bounded PoCs, dependency/license/SDK review, corpora and evidence—not full production implementations. |
| INV-OLD-092 | E6 managed ID-based image lifecycle | APPROVED Phase 2 architecture decision; P2 contract/PoC/evidence, production lifecycle later | E6, Persistence, Document Core, PDF & Print | Engine-map §46. Camera/gallery intake; Android lost-picker recovery; validation; app-private durable storage; stable IDs independent of paths; metadata/checksum; document references by ID; backup/restore portability; reference-aware deletion; corruption/missing-file recovery; atomic failure handling. No dependency or production implementation was authorized by the decision itself. |
| INV-OLD-093 | E3/E5-only bounded WebView evaluation and integration gate | APPROVED architectural restriction and Phase 2 gate; P2 | E3, E5, Flutter application boundary | Phase 2 roadmap Source 01 update and engine-map §§48–49. Evaluate bounded MathLive/KaTeX and JSME/verified chemistry alternative only after E3/E5 contracts; test offline assets, structured round-trip, lifecycle, recovery, Android performance/resources and feasibility. WebView is forbidden outside E3/E5; Flutter/Dart remains the application foundation. |
| INV-OLD-094 | Draft engine input/output/ownership and mutation/export contracts | PROPOSED draft, not approved; P2 review only | E1–E7, Document Core, Command & History, PDF & Print | Engine-map §41. Proposes typed content blocks, stable IDs, page-space bounds, ephemeral viewport state, command-mediated mutations and canonical-model-based preview/export. Open questions remain; do not treat the draft as a frozen contract or approved schema. |

### Historical conflicts and supersession recorded in this batch

1. The legacy Phase 2 roadmap's earlier research sequence and its Phase 2.5 insertions are historical. The owner-approved 2026-11-24 Phase 2 baseline supersedes earlier Phase 2 scope language. Separately, the later current project decision abolishing Phase 2.5 controls the present project; retain Phase 2.5 source material only as historical work products to redistribute, never as a live stage or gate.
2. The 2026-11-21 preferred multi-page total layout was initially described as a proposal; the subsequent same-day approval section explicitly approved the final-page replacement rule. The later approval and Issue #22 package definition control. The package's implementation trigger remains independently binding.
3. The older Phase 3 roadmap dependency sequence is source-derived historical planning, not the current execution order. It must be reconciled with the current four-phase model, the current L1/L2/L3 method and the current Phase 2/3/4 boundaries before any execution planning.
4. The Assessment Design and first-application-update entries remain proposals/candidates. They must not be promoted to approved implementation scope.
5. The Source 02/03 table and universal editing requirements are architectural preparation in Phase 2 and user-facing implementation/acceptance in Phase 3; the same interaction model applies across question types, not only matching tables.
6. The old engine-map §41 is explicitly a draft contract proposal. It is not an approved schema or a replacement for the current Document Core authority and current shared-system contracts.

### R1 source coverage and progress after batch 3

- Both large legacy chronological registers have now been fetched and mined for the key dated product, teacher, phase-boundary, video-feature and commercialization decisions.
- The legacy Phase 2 roadmap and engine-map research have been fetched from the correct branch and the owner-approved scope amendment, Source 01 preparation, Source 02/03 contracts, Assets lifecycle and E3/E5 WebView gate have been extracted.
- Still open: systematic review of remaining dated register entries and referenced GitHub issue/PR evidence; comparison against the complete legacy source tree and unique branches; deduplication against the already-recorded v1.2/README/Issue #22/ADR/Phase 3 items; stable-ID and phase-status reconciliation; final R1 completeness audit.

**R1 progress: 78% — IN PROGRESS.**  
`███████████████░░░░░` 78%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 27% — IN PROGRESS.**  
`█████░░░░░░░░░░░░░░░` 27%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.


## 13.11 R1 — Engine evidence, Text Engine investigation and cross-engine contract extraction batch 4 (2026-12-02)

### Source references

This batch continues extraction from `SRC-OLD-015` (`PROJECT_AUDIT_REGISTER.md`, blob `99a4e017a9b2815d9b02fb504287358cc532b834`) and `SRC-OLD-017/018` (Phase 2 roadmap and engine-map research). It covers Audit Register §§15–21 and 26–33, including the item-level engine/system evidence ledger, P1–P8 contract disposition, Text Engine test/evidence status and the source-level bidi/measurement investigation.

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-095 | E1 product-owned finite-page workspace and viewport/interaction direction | P2 foundation; approved direction for bounded minimum E1, with full production completion in P3 | E1, Document Core | Audit Register §15.1 and Phase 2 roadmap owner-approved baseline. Native Flutter primitives/product-owned scene are the preferred direction; generic canvas/editor packages are not approved. Separate document page coordinates from ephemeral viewport/camera state. Minimum Phase 2 E1 acceptance is governed by INV-OLD-091. |
| INV-OLD-096 | E2 native Flutter text baseline; richer persisted text model and PDF shaping remain open | Research direction, not final production approval; P2 research/contracts → P3 production | E2, Document Core, PDF & Print | Audit Register §§15.1, 17–21 and 29–33. Flutter Text/TextSpan/TextPainter/EditableText are baseline; Quill is a challenger only. No text package is selected. Persisted paragraph direction/runs/font metrics, cursor/IME/device behavior, kashida policy and preview/PDF parity remain open. |
| INV-OLD-097 | E3 math renderer selection requires corpus-based comparison and source round-trip | OPEN / research only; P2 evaluation/contracts → P3 implementation | E3, PDF & Print | Audit Register §15.1 and engine-map research. `flutter_math_fork` is a baseline candidate; `val_latex` and other options require measured comparison. No renderer winner or production math model is approved. Required evidence includes fractions, matrices, nested expressions, RTL/mixed content, editable-source round-trip, Android release, PDF and licensing. |
| INV-OLD-098 | E4 geometry correctness must not be delegated to an unverified third-party authority | APPROVED exclusion/guardrail; P2 research/contracts/tests → P3 production | E4 | Audit Register §§15.1 and 15.3; engine-map geometry research. `geometry_kit` is not approved as correctness authority; Ramanujan is excluded pending verifiable provenance. Product-owned intersection/degeneracy/metamorphic matrices are specifications, not passed tests. Angle frame and precision policy remain open. |
| INV-OLD-099 | E5 chemistry renderer and notation approach remains unselected | OPEN / research only; P2 research/contracts/PoC → P3 implementation | E5, PDF & Print | Audit Register §15.1 and engine-map research. Candidate paths include existing `flutter_math_fork`, `flutter_tex`/MathJax and `val_latex`; no package is selected. Chemistry corpus, editable source preservation, offline/airplane-mode behavior, Android release, PDF/print and licensing evidence remain required. |
| INV-OLD-100 | E6 product-owned asset registry direction is not yet lifecycle acceptance | APPROVED architecture direction with incomplete proof; P2 contract/PoC → P3 full lifecycle | E6, Persistence, Document Core | Audit Register §15.1 and engine-map §§38, 40, 42, 46. Stable ID-based ownership is preferred; authored portability tests do not prove gallery/device lifecycle, backup/restore, atomicity, cross-device portability or reference cleanup. See INV-OLD-092 for the detailed approved lifecycle contract. |
| INV-OLD-101 | E7 typed question/domain model is the preferred semantic ownership direction | PLANNED architecture direction; P2 contracts/PoC → P3 production | E7, Document Core, Page Flow | Audit Register §15.1 and engine-map §§30, 32, 39, 40, 43. Requires typed question/fragment ownership, stable identity, serialization, numbering/marks/page flow, legacy fixtures and migration evidence. PoC/model tests are not production acceptance. |
| INV-OLD-102 | PDF & Print must render canonical document data independently of editor viewport/widget capture | APPROVED target; current implementation is a blocking gap | PDF & Print, Document Core, E1–E7 | Audit Register §§4, 5, 15.2, 15.4 and 22. Main-branch export was raster capture on fixed A4; final approval requires independent vector/text-capable canonical rendering, page mapping/MediaBox, fonts, text extraction, cross-engine output and physical-print evidence. |
| INV-OLD-103 | P1 — page coordinate frame: top-left origin, +X right, +Y down | DECIDED architecture contract; implementation adapters/tests remain open | Document Core, E1, E4, E2, PDF & Print | Audit Register §§3, 15.4 and Handoff §4. Independent of RTL and viewport. Shared conversions, round-trip, multi-page, hit-test and renderer acceptance remain required. |
| INV-OLD-104 | P2 — future canonical unit is PDF points; schema v1 remains frozen | DECIDED for a future explicitly versioned schema; no migration authorized by this decision | Document Core, E1, PDF & Print | Audit Register §§3 and 15.4. Preserve all legacy schema-v1 values exactly; schema-v2 serializers/adapters/migration are not implied implemented. |
| INV-OLD-105 | P3 — non-destructive legacy preservation invariant | APPROVED mandatory invariant; applies across P2 and P3 | Document Core, Persistence, E1–E7 | Audit Register §§3 and 15.4. Existing legacy content must remain readable/recoverable; no silent semantic reinterpretation or destructive migration. Must be proven by fixtures and recovery/migration tests. |
| INV-OLD-106 | P4 — mathematical angle frame and signed-angle semantics | OPEN; P2 contract decision required before dependent production geometry | E4, Document Core, E1 | Audit Register §§3 and 15.4. Define local frame, direction, reflection and angle measurement semantics; do not assume a package default. |
| INV-OLD-107 | P5 — arc serialization | DEFERRED; typed geometry schema decision required later | E4, Document Core | Audit Register §§3 and 15.4. No approved arc payload/serialization contract is established by the historical record. |
| INV-OLD-108 | P6 — numeric precision, tolerance and rounding | OPEN; P2 contract decision required | E4, Document Core, PDF & Print | Audit Register §§3 and 15.4. Define finite/range validation, calculation precision, serialization bounds, scale-aware tolerance and PDF conversion error. |
| INV-OLD-109 | P7 — persisted text direction/runs/metrics and preview/PDF parity | OPEN; P2 text contract/evidence requirement → P3 production fidelity | E2, Document Core, PDF & Print | Audit Register §§3 and 15.4. Direction, runs, font resolution/metrics and same-corpus preview/PDF parity are not proven by the legacy schema or the cited CI. |
| INV-OLD-110 | P8 — independent PDF page mapping is a final-approval blocker | BLOCKED pending canonical renderer and output evidence | PDF & Print, Document Core, E1–E7 | Audit Register §§3 and 15.4. Raster capture embedded on fixed A4 is insufficient. Require document-driven page mapping, page boxes, fonts, text extraction, vector/output checks and physical print evidence. |
| INV-OLD-111 | Mixed Arabic/Latin bidi punctuation at wrapped-line boundaries is a confirmed fixture-scoped Text Engine defect | VERIFY / defect evidence; P2 diagnosis and contract/test work, repair/acceptance later | E2, PDF & Print | Audit Register §§21, 26–29. T05-02/T05-03 screenshots show displaced sentence punctuation and decimal-version punctuation on wrapped LTR continuation lines. T05-04 is supporting mixed-script evidence, not a universal reproduction. Root cause was not confirmed; do not infer a specific framework/package fix. |
| INV-OLD-112 | Text measurement/render parity has source-verified typography and width discrepancies, not a proven complete root cause | VERIFY / source evidence; P2 investigation and test specification | E2, Page Flow, PDF & Print | Audit Register §§29, 32–33. Measurement TextPainter omits inherited Arial/letterSpacing values observed in a production-equivalent render-context sample; measured width is 441 page units versus 437 rendered content units. These discrepancies are not proven to cause the bidi punctuation defect. |
| INV-OLD-113 | Text Engine evidence must separate authored tests, exact-commit CI, handset, PDF and physical print | APPROVED evidence-control rule; P2 and P3 | E2, Test Infrastructure, PDF & Print | Audit Register §§15.6 and 20–21. The 34 authored text tests and CI success for exact PR #24 head do not establish all 102 planned corpus cases, physical Android cursor/IME/caret behavior, PDF shaping/extraction/font embedding or print acceptance. Do not generalize a green CI run beyond its exact SHA. |

### Engine and cross-contract status carried forward

- The historical evidence ledger reports all seven engine areas as OPEN at that snapshot; PoC/test sources and CI results are commit-scoped and do not mean production engines are complete.
- P1/P2/P3 are recorded as decisions/invariants; P4/P6/P7 remain open; P5 is deferred; P8 is blocked. This disposition is historical source evidence and must be reconciled against the newer build repository's current shared-system and engine audit registers before level allocation.
- The 10-step Phase 2 review ledger reports steps 1–9 complete as review activities and step 10 in progress. This is not a production implementation percentage or a Phase 2 closure decision.
- The text screenshots and CI evidence are scoped to their exact fixtures/builds. No unrecorded handset, PDF or physical-print acceptance may be inferred.

### R1 progress after batch 4

This batch adds the legacy engine-evidence ledger, shared-system evidence, P1–P8 disposition and Text Engine investigation findings. Remaining R1 work includes mining any remaining dated owner amendments, checking referenced issue/PR evidence against live records, completing the legacy tree/branch source census, and reconciling all extracted items against the current new-repository architecture before R1 closure.

**R1 progress: 83% — IN PROGRESS.**  
`█████████████████░░░` 83%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 27% — IN PROGRESS.**  
`█████░░░░░░░░░░░░░░░` 27%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.

## 13.12 R1 — Phase 3 roadmap, ADRs, Issue #22 and diagnostic investigation extraction batch 5 (2026-12-02)

### Newly verified sources
| Source ID | Source | Verified blob / reference | Coverage |
|---|---|---|---|
| SRC-OLD-019 | Legacy phase-2-engine-map: docs/architecture/PHASE-3_EXECUTION_ROADMAP.md | a39e263e9e4f3cd5bfc557c72c774690cb9f3c11 | Level 2, Source 01/02/03, teacher work packages, protected template, License Center |
| SRC-OLD-020 | Legacy phase-2-engine-map: ADR-001-LICENSE-CENTER-AND-MONETIZATION.md | 29817c84416251667c69089caaf0b9084a70500a | Entitlements, commercial model, security/data protection, architecture gate |
| SRC-OLD-021 | Legacy phase-2-engine-map: ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md | 7343cb346377b30058b7a37e5d52c7c8098efb28 | Permanent remote release/update invariant and release gates |
| SRC-OLD-022 | Legacy GitHub Issue #22: GRADING_AND_MULTI_PAGE_TOTAL | https://github.com/Xhdkxnnd/exam-editor-pro/issues/22 | Grade-entry fields, multi-page total, persistence, template and owner trigger |
| SRC-OLD-023 | Legacy main Audit Register §§32–34 | 99a4e017a9b2815d9b02fb504287358cc532b834 | Text investigation, branch cross-check, License Center planning |
| SRC-OLD-024 | Legacy main Handoff Source 02/03 and License Center updates | 7d8e54fddf0ba63b907ce2897ce9527a557eb6fe | Universal editing interaction, table/page workflows and commercialization |

### Additional canonical inventory items
| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-114 | Source 01 — eight distinct Phase 3 capability packages | APPROVED roadmap scope; P2 preparation → P3 implementation/acceptance | E7, E3, E4, E5, E1, Document Core, PDF & Print | Phase 3 roadmap §4: Question Builder; RTL Math Editor; Matrix Generator; Chemistry Editor; Geometry Canvas coordinated with E1; Multi-Version Exams preserving relationships/answer keys; Header & Layout integrated with protected template only; A4 PDF Export & Print. Each requires owner, dependencies, acceptance and evidence. |
| INV-OLD-115 | Phase 3 Level 2 legacy parity is a traceable implementation-and-acceptance workstream | APPROVED; P3 after current entry gates | E1–E7 and shared systems | Roadmap §2. Each legacy feature traces evidence → Level 1 architecture review → implementation/equivalent → acceptance. Verify save/reopen, assets, pagination, preview/PDF/print, integration and regression; UI presence alone is not parity. Do not restart Level 1 absent material new architecture findings. |
| INV-OLD-116 | Source 02 table editor requires structured table/column operations and explicit edit confirmation | APPROVED planning scope; P2 contracts → P3 implementation | E1, E2, E7, Command & History, Persistence, PDF & Print; E6 only if media cells are later approved | Roadmap §§10.1–10.6 and Handoff Source 02. Add/remove rows/columns; select stable column identity; insert before; delete; copy/replace as structured unit; cell confirm/cancel; formatting, spacing, RTL, preview/zoom, persistence/output. Numeric aggregation remains unimplemented until semantics are confirmed. |
| INV-OLD-117 | Source 03 common exam-editor controls and page workflow | APPROVED planning scope; P2 contracts → P3 implementation | E1, E2, E7, Document Core, PDF & Print, platform share/print | Roadmap §10.7. Distinguish adding an independent question from adding a paragraph/element; relative insertion; PDF page viewing/open-in-app/print/share; display scale distinct from document dimensions; editor/preview zoom; backgrounds; button/swipe navigation; global page settings; controlled header editing. Confirm exact editable header fields against reference. |
| INV-OLD-118 | License Center product and entitlement model | APPROVED product direction; P2 architecture/checkpoint only → P3 implementation | Shared Entitlements, admin web dashboard, License API/database, Flutter integration | ADR-001 and roadmap §11. Admin-issued one-time Trial with configurable duration/device cap and server-started expiry → read-only while preserving read/export/recovery; one-time paid permanent Base; optional monthly/annual Pro; Pro expiry falls back to Base; device limits and controlled transfer/revocation; manual/local payment confirmation; mobile-first Arabic RTL web dashboard, not second Android app. All engines consult one central entitlement service. |
| INV-OLD-119 | License Center security, offline and data-protection constraints | APPROVED mandatory constraints; P2 architecture review → P3 implementation evidence | Entitlements, backend, Flutter client, Persistence | ADR-001. Ed25519 signed certificates; server-held private signing key; Android Keystore device keys; atomic one-time redemption/replay protection; admin RBAC/audit; offline grace/verification; backup/restore; expiry must never delete or withhold exam data; no duplicated payment/license logic in engines. |
| INV-OLD-120 | License Center zero-cost pilot stack is a target subject to live quota/availability verification | APPROVED target, not guarantee/provisioning authorization; P3 | Cloudflare Pages/Workers, Supabase PostgreSQL/Auth, GitHub, Flutter | ADR-001 and roadmap §11.2. Target GitHub + Cloudflare Pages + Workers + Supabase Free; no billing method, paid upgrade, custom domain, automatic charge, payment gateway, ad SDK or separate Android admin app for initial MVP. Verify free-tier quotas/inactivity/availability before provisioning; zero-cost pilot is not permanent-free production. |
| INV-OLD-121 | Permanent remote release-control/update path is a release invariant | APPROVED hard requirement; minimum gate P2, prerequisite to first public APK | Shared Release/Update service, Flutter client, Android package/signing, Persistence | ADR-002 and Audit Register §20. Stable HTTPS policy endpoint; latest/minimum version; mandatory/optional update; in-app APK download; digest/package/signature validation; official Android installer handoff; offline/timeout/server-failure/cancelled-install recovery; package/signing identity continuity; preserve local exam data. No silent install or OS-consent bypass. |
| INV-OLD-122 | Free public pilot and paid launch are distinct release gates | APPROVED; free pilot after P2 release gate; paid launch after P3 commercial readiness | Release Control, License Center, admin dashboard, security/data protection | ADR-002 and Audit Register §20. First public APK free with full editing and no subscription/activation code, planned about 30 days but owner-extendable with no automatic shutdown. Build dashboard/License Center during pilot. Paid launch disabled until licensing/device/audit/security/privacy/update, legacy parity and teacher acceptance pass and owner explicitly authorizes activation. |
| INV-OLD-123 | Text measurement/render mismatch: inherited typography values absent from measurement constructor | Source-verified mismatch; causal scope not isolated; P2 diagnosis/specification | E2, Page Flow, PDF & Print | Audit Register §§32–33. QuestionLayout.measureHeight TextStyle sets fontSize/lineHeight/fontWeight/fontStyle but not fontFamily or letterSpacing and does not merge ambient DefaultTextStyle. Production-equivalent RenderParagraph sample showed Arial and letterSpacing 0.25. Private TextPainter was not directly runtime-instrumented; no unique root-cause claim; separate from BiDi punctuation. |
| INV-OLD-124 | Text measurement width constraint is 441 units versus 437 units of rendered content width | Source-verified discrepancy; isolated causal effect untested; P2 investigation | E2, E1/Page Flow, PDF & Print | Audit Register §33. _questionWidth=475; measurement uses _questionWidth - 34 = 441; render path subtracts 10 units Container padding and 28 units question padding = 437. Same scale. Four-unit discrepancy is proven from source geometry, but effect on wrapping/height is not demonstrated. |
| INV-OLD-125 | Text/BiDi diagnostic investigation must retain separate symptom tracks and exact evidence status | APPROVED evidence discipline; P2 diagnosis; no production fix implied | E2, Test Infrastructure, PDF & Print | Audit Register §§30–33. Stage 1 closed after Run #817 Analyze/Test success (37 tests); Stage 2/4 ongoing; Stage 3 partially established; Stage 5 partially established; Stage 6 BiDi open; Stage 7 root-cause proof open; Stage 8 repair/regression not started. Run #817 APK artifact upload failed due to quota; Analyze/Test/Build succeeded. Test used production-equivalent widget context, not complete ExamEditorPage. |
| INV-OLD-126 | APK CI artifact upload remains explicitly disabled pending owner request | APPROVED operational restriction in source snapshot; verify current build repo before assuming current CI behavior | CI / release engineering | Audit Register §§32.3/33.4. Upload APK step on legacy main disabled by commit 3a9e3c7f81c9b5bd959000db6bdf7f39c9807058; Analyze/Test/Build remain. Do not re-enable without explicit need/authorization. |
| INV-OLD-127 | Issue #22 grade-input and multi-page-total package is one atomic acceptance package with a separate owner trigger | APPROVED coupled behavior; implementation deferred until designated first owner-notified handset-install build | E7, Page Flow, Document Core, PDF & Print, protected template | Issue #22 exact text. One integer grade field per actual question; one-page exam retains seven fields; two-/three-page final slot Q14/Q21 replaced by overall total; no grade field for removed question; integer-only values; Arabic degree/degrees wording; total across all actual questions/pages; persist/reopen; third row “الدرجة المستحقة” stays blank for handwritten marking; penultimate final-page cell says “المجموع”; final cell shows total. Exact Arabic phrase accompanying total remains undecided. Keep both coupled; do not implement independently. |

### Reconciliation notes and source conflicts
1. **Phase 2.5 historical supersession:** legacy Phase 3 roadmap and ADR-001/ADR-002 still describe Phase 2.5 as required. The current project decision abolishing Phase 2.5 controls. Retain actual review/checkpoint requirements only after reconciliation with the current four-phase architecture; do not resurrect Phase 2.5 as a live phase/gate.
2. **License Center schedule conflict:** 2026-11-23 Audit Register contains an initial 7–10-working-day estimate; the 2026-11-24 owner decision withdraws the fixed dashboard target and makes paid launch readiness-driven. The later owner decision and updated ADR-001 timing supersede the estimate.
3. **Public pilot vs Trial:** free public pilot grants full editing without subscription/activation code; administrator-issued Trial is a distinct later license mode.
4. **Issue #22 wording:** exact Arabic phrase accompanying the total remains undecided; do not invent it.
5. **Text investigation:** measurement/render style and width mismatches do not prove BiDi punctuation root cause. Preserve separate unresolved BiDi track; no production fix authorized by diagnostic evidence alone.
6. **Roadmap opening:** legacy Phase 3 roadmap is a closed planning document requiring explicit owner opening. Current project also keeps Phase 3 unopened until current gates are satisfied.

### R1 progress after batch 5
- Retrieved the canonical Phase 3 roadmap and both commercialization/release ADRs from the legacy Phase 2 branch.
- Retrieved the full Issue #22 body from GitHub and captured its atomic package requirements and undecided Arabic wording.
- Reconciled Level 2, Source 01/02/03, License Center, remote release gate and diagnostic investigation evidence against prior inventory records.
- Remaining R1 work: complete legacy source-tree/branch census; verify referenced PR/CI evidence and outstanding issues where accessible; inspect remaining relevant legacy architecture documents; run duplicate/conflict audit against current new-repository registers; finalize provenance/completeness matrix before R1 closure.

**R1 progress: 88% — IN PROGRESS.**  
`██████████████████░░` 88%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 29% — IN PROGRESS.**  
`██████░░░░░░░░░░░░░░░` 29%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.

## 13.13 R1 — Requirements specification, protected template measurements and recovered legacy behavior batch 6 (2026-12-02)

### Verified source references

| Source ID | Repository / ref | File | Blob SHA | Source class |
|---|---|---|---|---|
| SRC-OLD-025 | Legacy / phase-2-engine-map | docs/requirements/REQUIREMENTS_SPEC.md v1.1 | 20bf11a6977187366e823523805e35c9335df4b4 | Approved requirements catalogue with mixed statuses (APPROVED/PROPOSED/VERIFY/OPEN) |
| SRC-OLD-026 | Legacy / phase-2-engine-map | docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md | bc9132ecf46e84b4d7aa4efbd0fcf32caf4a4fad | User-confirmed template behavior; implementation/measurement not established by this file |
| SRC-OLD-027 | Legacy / main | docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md | 83c1de4ad9622eb5c24a9465edf118e863f3dc0f | Measured A4 template geometry and later page-dependent behavior |
| SRC-OLD-028 | Legacy / main | docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md | a08453f78089f31da8a1469a8f723e1654e4dcac | Vector question side-panel rendering and sizing contract |
| SRC-OLD-029 | Legacy / phase-2-engine-map | docs/legacy-app-recovery/README.md | 4b2ebff68c8448b6a36815aa740543fb9c099255 | Reverse-engineered legacy behaviors and migration safety |
| SRC-OLD-030 | Legacy / phase-2-engine-map | docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md | d9db1af4a00476df1e5b22171a6c047703c5787a | Programmatic Flutter template approach and outstanding visual gates |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-128 | Dynamic per-question side panels are independent vector capsules, not part of the page background | Existing verified design/implementation behavior in legacy main; preserve/validate in parity | E1, E2, E7, PDF & Print | DYNAMIC_QUESTION_SIDE_PANELS.md. Two independent vector capsules per logical question group, painted in a separate page-level layer between editable content and stationery. Page layout owns vertical position/height. Side labels reuse sideLabelRight/sideLabelLeft; paired panels share vertical center; height follows measured question height and minimum rotated-label width. Recalculate after text/font/wrapping/page reflow; render complete Arabic runs rotated, not stacked characters; PDF backgrounds remain separate. Tests cover labels, minimum height, expansion, pair alignment and calibrated coordinates. |
| INV-OLD-129 | Official exam template has a measured 595×842 A4 coordinate map and protected page-dependent score-grid semantics | Verified measured geometry and recorded owner clarifications; preserve during parity and reconcile against current protected-template authority | E1, E7, Document Core, PDF & Print | EXAM_TEMPLATE_MEASUREMENT_MAP.md. Source asset official_exam_template_v2.png; outer frame, header panels, instruction band, lower strip, question area, footer and 9×3 score grid are measured in logical points. Seven ordinal labels continue across pages: page 1 = 1–7, page 2 = 8–14, page 3 = 15–21. Row labels remain stable; page 2/3 must not repeat page 1 ordinals. Student-name field appears only on page 1; Arabic right/English left; remains handwritten/blank. Bilingual exam-content setting is independent of app UI locale. |
| INV-OLD-130 | Template and score-grid geometry must be treated as protected measured artwork; do not redraw/reposition from estimates | APPROVED preservation constraint; current implementation must be reconciled with active template decision | E1, E7, PDF & Print | EXAM_TEMPLATE_MEASUREMENT_MAP.md and EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md. Use actual reference asset/measurements, preserve grid/capsules/footer geometry and calibrated rounded cyan panels; verify preview and exported PDF visually. Header text baselines/logo placement still require calibration; CI alone is not visual approval. |
| INV-OLD-131 | Legacy question editor behaviors to preserve include per-question font/style, cursor-based math-symbol insertion, and two adjacent side fields | VERIFIED legacy behavior; parity requirement subject to current product decisions | E2, E3, E7, E1 | Legacy recovery README. Legacy editor supports font-size selection (0–59), chooser for 12 bundled TTFs, bold/italic, right/center/left alignment per question, math-symbol insertion at current cursor, text/side fields/font size/line spacing/font asset/direction stored per question in JSON. Existing Flutter math-symbol picker was ported in the inspected branch; do not assume every legacy UI detail remains approved without current parity reconciliation. |
| INV-OLD-132 | Legacy data migration must be explicit, non-destructive and schema-aware | APPROVED safety constraint; P2 Document Core/Persistence contracts and P3 migration/parity as scheduled | Document Core, Persistence, E7, E6 | Legacy recovery README and REQUIREMENTS_SPEC REQ-DATA-005 / REQ-LEGACY-003. Legacy SQLite/SharedPreferences structures differ; old DatabaseHelper upgrade drops a table and is explicitly unsafe to transplant. Read/import only through tested migration; preserve originals; do not assume old schema or data recoverability from APK alone. |
| INV-OLD-133 | Official template requirements include replaceable logo, handwritten bilingual student-name labels, rounded cyan side panels and visual parity | APPROVED product requirements; exact implementation acceptance must use measured source geometry | E1, E7, E6, PDF & Print | EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md and Requirements Spec §§5/13. Existing logo occupies fixed area; gallery replacement must preserve area/fit; two parallel handwritten labels; cyan side panels rounded and flush; Arabic/English legibility and preview/PDF/print comparison. Some earlier detailed header/grid instructions conflict with later measured-template map; retain conflict for reconciliation rather than merging blindly. |
| INV-OLD-134 | Requirements Spec v1.1 is a mixed-status catalogue, not blanket authorization to implement every listed item | APPROVED governance rule; Phase 1 requirements baseline; classify each item by its own status and later amendments | Cross-domain | REQUIREMENTS_SPEC.md §§2, 16–20. Explicit statuses distinguish APPROVED, PROPOSED, OPEN and VERIFY. Examples: central Document model and entity schema were PROPOSED in that version; Arabic/English content, independent image manipulation, character enlargement, math symbol search and several template rules are APPROVED; advanced equation coverage, text-run formatting and some migration behaviors remain proposed/verification items. Do not treat approval of the document as approval of every proposal or as technical acceptance. |
| INV-OLD-135 | The requirements catalogue retains 12 technical open items requiring traceable verification | OPEN/VERIFY register; reconcile each with current architecture and closure evidence | Document Core, E1–E7, PDF & Print, Fonts, Persistence | REQUIREMENTS_SPEC.md §16. Includes exact template dimensions/file format, coordinate conversion, PDF engine, scanned-PDF/OCR scope, advanced equation level, question movement across pages, actual SQLite migration, font licensing/embedding, Pro/points/ads detail, Undo/Redo retention limits and supported PDF classes. Preserve unresolved items until current documents show a valid resolution and evidence. |

### Critical template/source conflict register

1. **Image background vs programmatic template:** Requirements Spec/Template Layout Requirements refer to the v2 background asset as authoritative artwork; PROGRAMMATIC_A4_TEMPLATE.md says the new app uses a programmatically drawn Flutter template and does not register a full-page background image. The later measurement map still references the v2 asset as measurement source/authority while also describing overlaid content and protected geometry. Do not assume these are identical architectures. Resolve against the current new-repository template contract and actual asset/render implementation before assigning final ownership or levels.
2. **Student-name and score-grid structure:** Requirements Spec v1.1 defines a 9×3 grid with handwritten/blank cells and two student-name labels; the later measurement map specifies one handwritten bilingual name field on page 1 only and page-dependent ordinal labels, while PROGRAMMATIC_A4_TEMPLATE.md says the reference does not contain a student-name/upper grade matrix and removes that region. These records are not mutually consistent. The measurement map is later than the original v1.1 spec, but final precedence must be confirmed from the latest owner-approved template decision and actual baseline/asset; no silent synthesis.
3. **Template identity:** Requirements Spec describes a selected v2 background and reference build 44305341359; the measurement map gives actual A4 geometry and source asset dimensions. Preserve exact source asset and baseline identity in the next reconciliation pass.
4. **Legacy fonts:** twelve legacy fonts were bundled, but redistribution/licensing is unverified. Their existence is not permission to redistribute. Font choice and embedding remain gated by licensing and measured preview/PDF parity.

### R1 progress after batch 6

- Read the full requirements catalogue and template requirements, the measured template map, the dynamic side-panel contract, and legacy recovery notes.
- Confirmed the old repository contains 35 branches and retrieved complete non-truncated trees for main (83 entries) and phase-2-engine-map (108 entries). The branch search cursor produced no additional results after the 35 returned entries; GitHub's branches API independently returned the same 35-branch collection.
- Main and Phase 2 branch document trees differ: main carries project audit/handoff and rebuild measurement notes; phase-2-engine-map carries engine research, Phase 2/3 architecture and requirements. Absence from one branch is not treated as absence from the repository.
- Remaining R1 work: inspect selected feature/legacy-parity branches and relevant source files, verify current build-repository counterparts for the template/requirements conflicts, and finish issue/PR/CI evidence and deduplication matrix.

**R1 progress: 91% — IN PROGRESS.**  
`██████████████████░░` 91%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 31% — IN PROGRESS.**  
`██████░░░░░░░░░░░░░░░` 31%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.

## 13.14 R1 — Legacy feature-parity branch and selected feature-branch census batch 7 (2026-12-02)

### Additional source references

| Source ID | Repository / ref | File / evidence | Blob or commit | Evidence boundary |
|---|---|---|---|---|
| SRC-OLD-031 | Legacy / rebuild/feature-parity-audit | docs/rebuild/FEATURE_PARITY_AUDIT.md | fedd3d2fcd75fb8d72ca5467177ef5a6576f6135 | Detailed reverse-engineered feature inventory; APK source/manifest/resource evidence; explicit untested items |
| SRC-OLD-032 | Legacy / feature/e1-minimum-core | docs/architecture/E1_MINIMUM_CORE_CONTRACT.md | 47db6d70f0b6a189b9fd30cee94b4138403ac159 | Minimum E1 boundary and acceptance gate; implementation on feature branch only |
| SRC-OLD-033 | Legacy / feature branches | branch API + recursive Git trees | 35 branches; trees verified for main (83 entries), phase-2-engine-map (108), E1 minimum (89), parity audit (51), exact template (50), legacy import (49), math picker (48), question formatting (39), side-panel preservation (68), automatic pagination (41) | Branch census and selected feature branch contents; branch existence is not merge or acceptance evidence |
| SRC-OLD-034 | Legacy / PR #24, #27, #28 | Live pull request metadata | #24, #27, #28 all OPEN / DRAFT / UNMERGED at retrieval | Exact PR state, scope and evidence qualification |
| SRC-OLD-035 | Legacy / Issue #22 | Live issue metadata/body | Issue #22 OPEN; updated 2026-11-21 | Coupled grading/multi-page-total package; owner trigger remains separate |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-136 | Legacy document library: list/grid, create, rename, open, delete-with-confirmation, search/filter and result count | VERIFIED legacy behavior; parity acceptance in P3; data contract/migration preparation earlier | E7, Document Core, Persistence | Feature Parity Audit HomeActivity. Grid/list presentation has configurable 1–4 columns; search matches three document metadata fields, not question text in the inspected path. Create/edit document metadata and delete require confirmation. Preserve CRUD/data integrity; do not reproduce old security/storage defects. |
| INV-OLD-137 | Legacy question editor: three text fields, per-question formatting, quick-insert templates and math-symbol insertion at caret | VERIFIED legacy behavior; parity acceptance in P3; E2/E3/E7 contracts prepared in P2 | E2, E3, E7, Document Core | Feature Parity Audit EnterOneActivity. Question field plus two adjacent text fields; left/center/right alignment; bold/italic; font and size selection; line/style metadata; insert snippets/symbols at current cursor/selection; save/edit round-trip. Quick snippets include Quran memorization, interpretation, tajweed and question patterns (true/false, MCQ, fill blank, define). These are text insertion templates, not answer grading. Full symbol catalogue remains incompletely extracted. |
| INV-OLD-138 | Legacy question media workflow includes multiple question images, camera/gallery intake, preview/delete, edit restoration and cancel/failure protection | Historical feature-branch evidence; P3 parity candidate subject to source/behavior revalidation | E6, E7, E1, Persistence, PDF & Print | Feature Parity Audit cites work/multi-image-questions commit bb53ca272fb51b6e469d1c66abc9f3d4df65842d and Actions #34. Report states multiple gallery images, camera capture, preview/delete, path restoration on edit, old-image protection on cancel/failure, rendering in page 1/2 and raster PDF. No physical handset or print acceptance; branch is not in the current 35-branch list, so this is retained as historical report evidence, not a currently reachable live branch. |
| INV-OLD-139 | Legacy exam metadata/header editor and PDF document workflow | VERIFIED source behavior; parity acceptance in P3 | E7, E1, E6, PDF & Print, Persistence | Feature Parity Audit TarwesahActivity/ExzamVActivity. Header contains seven primary text fields (one split into two subfields), including institutional text, grade/subject/date/time/period, exam title, instructions, question/grade captions, continuation/end message and teacher name; logo can be replaced/restored. PDF is generated for one or two data-bearing pages, then can be opened/shared as application/pdf. Modern Android storage APIs must replace the old fixed /sdcard path. |
| INV-OLD-140 | Legacy security/settings and file-management utilities require safe replacement, not literal porting | VERIFIED legacy behavior plus mandatory safety/architecture guardrail; P2 security/storage contracts, P3 parity | Persistence, platform services, E6, Document Core | Feature Parity Audit. Password screen supports setup/change and a recovery prompt, but old arithmetic/static password transformation is not an acceptable security design. Grid columns and UI color are saved preferences. FileUtil contains image decode/sample, crop/rotate/resize/skew/filter/brightness/contrast/JPEG orientation/camera-file utilities; port only workflows actually used, not every helper as a separate user feature. |
| INV-OLD-141 | Legacy page/PDF workflow proves one/two-page display, ViewPager navigation and page-specific PDF drawing, but not unlimited pagination or automatic long-question reflow | VERIFIED bounded legacy behavior; P3 parity/acceptance and architecture compatibility | E1, E7, Document Core, PDF & Print | Feature Parity Audit ExzamVActivity. First and second page use separate stored question lists/keys; ViewPager and page indicator; PDF draws first page and second only when data exists. Long-question automatic transfer, unlimited pages, cross-page question movement and print fidelity are not established by this evidence. |
| INV-OLD-142 | E1 minimum core is a finite page workspace with transform-aware interaction, but it does not own document schema, persistence, text, pagination, PDF or undo/redo | APPROVED minimum E1 contract on feature branch; P2 minimum E1 acceptance, remaining E1 maturity later | E1, Document Core, E2, E7 | E1_MINIMUM_CORE_CONTRACT.md. Page-local 595×842 units, top-left origin, +X right/+Y down; RTL never mirrors page geometry; transient viewport scale/translation; forward/inverse transforms; focal-point zoom; page-space hit testing; single selection/move/resize within bounds; minimum 24-unit element dimensions; empty-page pan and two-finger pinch; preview-only geometry and one canonical host commit on gesture end. Schema-v1 values remain unchanged. Exit requires automated coordinate/gesture tests, analyzer/build, physical Android gesture evidence, invariant that camera changes do not mutate document coordinates, and successful E2 host integration. Contract explicitly says this initial core does not close full E1. |
| INV-OLD-143 | Legacy feature-parity completion requires evidence per feature, not UI presence or APK build alone | APPROVED parity governance rule; P3 | E1–E7, shared systems, Test Infrastructure | FEATURE_PARITY_AUDIT.md. Each legacy feature must be documented with source evidence, implementation owner, acceptance test and status (not checked / found in legacy / in progress / ported-unverified / ported-tested / improved-tested / absent only after proof). APK decompilation, static tests and build success do not prove handset, recovery, PDF or physical-print behavior. |

### Selected branch census observations

- GitHub branches API returned 35 branches. A second page request returned no additional branches; GitHub REST /branches?per_page=100 independently returned the same 35 entries.
- Complete recursive tree snapshots were obtained for legacy main (83 paths) and phase-2-engine-map (108 paths); neither tree was truncated.
- Selected feature branch trees were inspected. The E1 minimum contract exists on feature/e1-minimum-core; the parity audit exists on rebuild/feature-parity-audit; template/import/math-symbol/pagination/side-panel implementations are represented on distinct feature branches. Their contents are historical/branch-local until compared with the current target branch; branch names and authored tests do not prove merged or accepted behavior.
- Live PR #24 (Text Engine corpus), #27 (RenderParagraph/TextPainter diagnostic) and #28 (inherited letterSpacing diagnostic) were all OPEN, DRAFT and UNMERGED at retrieval. Their bodies explicitly limit evidence: #24 shared 102-case corpus remains open and physical Android/PDF/print gates remain; #27/#28 are diagnostic-only and make no production fix/root-cause claim.
- Live Issue #22 remains OPEN. Its complete body is recorded under INV-OLD-127; no implementation or issue closure is inferred.

### R1 progress after batch 7

- Added the legacy parity audit and the minimum E1 contract as source-backed entries.
- Inspected all 35 returned branches and ten selected recursive trees, including branch-local docs and implementation/test paths.
- Verified live status of the three referenced diagnostic/Text PRs and Issue #22; retained exact evidence limitations and unmerged status.
- Remaining R1 work: inspect selected branch diffs/commits for unique requirements not represented in docs, reconcile legacy main vs feature branch vs phase-2-engine-map snapshots, compare all 143 inventory items with the current build repository's engine/shared-system registers, then run the final duplicate/conflict/provenance audit.

**R1 progress: 94% — IN PROGRESS.**  
`███████████████████░` 94%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 33% — IN PROGRESS.**  
`███████░░░░░░░░░░░░░░` 33%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.

## 13.15 R1 — Controlling Requirements v1.2 and Phase 2 closure-gate extraction batch 8 (2026-12-02)

### Controlling source correction

The previous batch recorded branch-local Requirements Spec v1.1 as a historical requirements source. The actual controlling requirements authority is **REQUIREMENTS_SPEC_v1.2.md on legacy main**, blob SHA `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`. Phase 2 Final Closure Review §15.5 explicitly identifies v1.2 on main as the approved current authority and labels the branch-local v1.1 copy historical. All later reconciliation must use v1.2 where it differs from v1.1.

| Source ID | Repository / ref | File | Blob SHA | Authority |
|---|---|---|---|---|
| SRC-OLD-036 | Legacy / main | REQUIREMENTS_SPEC_v1.2.md | f2111fc2f8999d3a4c9b521140ccbfb56772cc9e | APPROVED FINAL requirements authority, version 1.2 |
| SRC-OLD-037 | Legacy / phase-2-engine-map | PHASE-2_FINAL_CLOSURE_REVIEW.md | 69417b9262eb2d8339dcddd8d8c25c01f9d474a9 | Historical Phase 2 closure evidence, twelve closure gates and owner-approved scope amendment |
| SRC-OLD-038 | Legacy / phase-2-engine-map | PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md | b623e39eb7c343589c62674117f897bc72e21043 | Approved timing/scope amendments for YouTube, WebView, teacher requests, Level 1/2 and grading package |
| SRC-OLD-039 | Legacy / phase-2-engine-map | PHASE-2_ENGINE_MAP_RESEARCH.md | fb3a319732b93bed0c8ab76512c3df94273cc46a | Engine ownership, shared systems, PoC gates, draft contracts and technology evidence |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-144 | Requirements Spec v1.2 is the controlling approved requirements baseline; v1.1 is historical | APPROVED governance/source precedence | Cross-domain | Requirements v1.2 on main and Final Closure Review §15.5. Version 1.2 consolidates the latest approved template, Issue #22 and three explicit owner approvals. The phase-2-engine-map copy of v1.1 must not override it. |
| INV-OLD-145 | Arabic kashida extension for fitting text in designated fields | APPROVED + VERIFY; P2 Text Engine contract/corpus and evidence, implementation according to current roadmap | E2, Document Core, PDF & Print | REQ-TEXT-006 v1.2. Support correct Arabic elongation only at valid positions, without distorting glyphs or changing base font size; test header/title/field fit, joining, overlap and field-boundary overflow. |
| INV-OLD-146 | Grade grid is fixed 9 columns × 3 rows with stable semantic roles and geometry | APPROVED protected-template behavior; Issue #22 coupling modifies only specified semantics | E7, E1, Document Core, PDF & Print | REQ-LAYOUT-003 v1.2. Row 1 fixed labels; row 2 has «درجة السؤال», seven integer grade inputs and calculated total; row 3 has «الدرجة المستحقة» and cells 20–27 entirely blank for handwritten marking. No defaults, decimals or geometry changes. Multi-page Issue #22 rule supersedes fixed seven inputs on the final page when Q14/Q21 is replaced; see INV-OLD-127. |
| INV-OLD-147 | Three explicit v1.2 owner approvals: exact instruction phrase, school name and integer-only grades | APPROVED final product requirements | E2, E7, protected template | Requirements v1.2 §18.1. Instruction text is exactly «أجب مستعينًا بالله على جميع الأسئلة الآتية:» (must use «على», not «عن»); school name is exactly «مدرسة الحذل للتعليم الأساسي»; grade inputs accept integers only and reject decimal fractions. Preserve exact wording and school identity. |
| INV-OLD-148 | Protected template geometry must remain invariant under content, screen, zoom and grade-input changes | APPROVED; no geometry mutation without explicit limited-scope unlock | E1, E7, Document Core, PDF & Print | REQ-PAGE-006 and REQ-LAYOUT-013 v1.2. Screen/window size, zoom, question count, grade fields, images/text and header data must not change template geometry; content stays within designated regions. Any paper/header/grid/frame/font/region geometry change requires explicit owner authorization. |
| INV-OLD-149 | P1/P2 coordinate and schema compatibility: top-left page frame, PDF-point future schema, frozen v1 and no automatic migration | P1/P2 DECIDED; P3 preservation invariant; adapters/migration still require implementation and evidence | Document Core, E1, E4, PDF & Print, Persistence | Final Closure Review §§11/15. P1: top-left, +X right, +Y down; viewport/device transforms transient; RTL does not mirror page geometry; Y-up mathematical engine uses explicit reflection adapter. P2: PDF points (72 pt/in) for explicitly versioned future schema; Flutter logical rendering uses explicit 4/3 conversion before camera scale. Schema v1 values stay unchanged; no relabeling/scaling. Any future migration must be profile-aware, create a v2 copy/revision, retain original payload and refuse guessing if source physical dimensions unknown. |
| INV-OLD-150 | E7 question bank items must be reusable independently from exam-specific placement | Research direction / proposed model, not final production schema; P2 architecture consideration → P3 as scoped | E7, Document Core, Persistence | Engine-map §39. Question-bank content is reusable; placement, order and marks belong to an exam instance. Canonical exam document remains single source of truth for preview/layout/export/answer-key variants; avoid parallel copies. Keep offline-first, stable IDs, versioned schema, validation and migration. |
| INV-OLD-151 | Bounded first question-kind inventory and printable-exam scope | Candidate inventory; requires later validation and owner/product scope reconciliation | E7, E2, E3, E4, E5 | Engine-map §39. Candidate kinds: single-choice, multiple-select, true/false, fill-in, short-answer, essay/structured, matching, ordering and table-based questions. Evaluate each against paper layout and answer-key needs. Online quiz delivery, student sessions and grading analytics are outside present scope absent explicit requirements. |
| INV-OLD-152 | PDF export has two separate outputs: rasterized visual PDF plus embedded portable editable-project payload | Verified legacy/new baseline limitation; P2 PDF/Print and Persistence redesign/evidence, P3 parity | PDF & Print, Document Core, Persistence, E6 | Engine-map §34/§36. Current path captures RepaintBoundary PNG (~2480px wide) into A4 PDF, then attaches exam_editor_project.json with document and Base64 assets using Syncfusion. Visual PDF text/geometry is raster, not selectable/vector; payload is a separate recovery/import path. Need vector/text PoC, text extraction/font embedding/page boxes, large-page memory, attachment schema validation, corruption/missing-file handling and round-trip/atomic restore. |
| INV-OLD-153 | Shared PDF and storage acceptance must cover offline recovery, atomicity, backup/restore and multi-format page fidelity | APPROVED closure requirements / evidence gates | PDF & Print, Document Core, Persistence, E6, Test Infrastructure | Final Closure Review §§7/9 and Engine Map §§34/36. Separate DB version from document schema version; transactional save/import; interrupted writes; duplicate IDs; malformed JSON; missing/corrupt assets; autosave/process death; restore conflicts; size limits; atomic restore; A4/custom/imported/landscape MediaBox; selectable text/vector geometry; physical 100% print. |
| INV-OLD-154 | Twelve Phase 2 closure gates are the actual closure checklist; ten-step ledger counts review activities only | APPROVED closure governance; Phase 2 remains open until evidence/explicit safe deferral and reviewed closure decision | E1–E7, Document Core, PDF & Print, shared systems | Final Closure Review §§9/13/15. Gates cover engine/PDF ownership and mutation boundaries; P1–P8 dispositions; Document Core/schema/IDs/history/persistence/backup/recovery/migration; technology/licenses/SDK/performance; geometry numerical policy/tests; Arabic/RTL/math/chemistry corpora; independent PDF renderer and print; Assets/migration; performance/memory/APK/recovery; implementation order/dependencies/acceptance; CI release build/artifact plus install/launch smoke; and explicit Phase 2 closure decision. Steps 1–9 complete as review activities do not mean these gates passed. |
| INV-OLD-155 | E3/E5 bounded WebView proof-of-concept is a non-skippable Phase 2 exit gate | APPROVED restriction/gate; Phase 2 | E3, E5, Flutter application boundary | Phase 2 implementation schedule and Final Closure Review. After E3/E5 contracts, evaluate MathLive/KaTeX for Math and JSME or verified chemistry alternative; local/offline assets, lifecycle, structured round-trip, recovery/error handling, Android performance/resource use and feasibility. Complete and disposition before Phase 2 closes. WebView prohibited outside E3/E5; Flutter owns canonical state/data/persistence/assets/page/PDF orchestration. |
| INV-OLD-156 | Technology selection must be evidence- and license-driven; no candidate package is approved by mention alone | APPROVED decision discipline; P2 research/PoCs | E1–E7, PDF & Print, Assets | Engine-map §§4, 10, 44–45. Compare product fit, maintenance, license, offline behavior, Android compatibility, APK/bundle/memory/performance, Arabic/RTL, editable source, PDF/print fidelity, canonical schema integration, dependency risk and reversibility. Require direct docs, shared PoC results and explicit accepted/rejected alternatives; marketing claims or widget mounting alone are insufficient. |

### Reconciliation notes

1. Requirements v1.2 supersedes v1.1 for current approved requirements. The v1.1 branch copy and its earlier template descriptions remain historical evidence only where v1.2 has not superseded them.
2. The v1.2 single-page grid description and the coupled multi-page Issue #22 package must be read together: fixed geometry remains; grade input exists for each actual question; final Q14/Q21 slot is repurposed only for multi-page exams; one-page layout remains unchanged.
3. The old engine map labels itself a draft and several engine contracts/technology directions are explicitly proposals. Do not promote its proposed model/technology choices to frozen contracts unless later owner approval or current new-repository authority confirms them.
4. The historical Phase 2.5 language in the closure review/schedule is superseded by the current project decision abolishing Phase 2.5. The substantive closure checks remain only insofar as they map to the current four-phase model and do not recreate a standalone Phase 2.5 stage.
5. The 12 closure gates are a different artifact from the ten-step review ledger; never treat completion of review steps as Phase 2 closure.

### R1 progress after batch 8

- Retrieved the controlling Requirements Spec v1.2 from legacy main and confirmed its authority over the v1.1 branch copy.
- Extracted all v1.2 additions and exact owner-approved wording/grade constraints, plus P1/P2 schema preservation and the twelve Phase 2 closure gates.
- Reviewed Phase 2 implementation schedule and engine-map research for non-skippable WebView, question-bank/domain boundaries, PDF/storage limitations and technology-selection discipline.
- Remaining R1 work: compare these findings with the current new repository's seven-engine/shared-system audit registers and Phase 2 roadmap; inspect selected feature branch diffs for any unrepresented requirements; finalize source/provenance coverage and duplicate/conflict audit.

**R1 progress: 96% — IN PROGRESS.**  
`███████████████████░` 96%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 35% — IN PROGRESS.**  
`███████░░░░░░░░░░░░░` 35%

Progress measures source coverage and reconciliation only; it does not represent implementation completion or phase closure.

## 13.16 R2 — Current build-repository architecture, owner decisions and three-level audit reconciliation batch 1 (2026-12-02)

### R2 source census and controlling references

The build repository was independently inventoried at branch head phase-2-engine-map. Its recursive tree contains 153 paths, including 55 documentation paths/entries under docs; the tree is not truncated.

| Source ID | Repository / ref | File | Blob SHA | Purpose |
|---|---|---|---|---|
| SRC-NEW-002 | Build / phase-2-engine-map | PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md | fad9d8e21d58418df06087683ca045885ad5de95 | Current consolidated engine/shared-system audit, owner decisions, status and carry-forwards |
| SRC-NEW-001 | Build / phase-2-engine-map | PHASE-2_ROADMAP_PROGRESS_AUDIT.md | 72104d7db78a3a85293ac8401b9063de4c817ab8 | Phase 2 scope and phase mapping |
| SRC-NEW-004 | Build / phase-2-engine-map | PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md | b7294095242d3f1277d01819a508135091b15fd6 | R0–R7 allocation, ownership, dependency, gap, parallelization and transition audit |
| SRC-NEW-065 | Build / phase-2-engine-map | PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT.md | 9915e62478e1c4b8076146f920da4c6851e935a5 | Short Round 1 baseline record |
| SRC-NEW-005 | Build / phase-2-engine-map | PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md | f1ebf3123fb4b51d9fd27a76b2818775211bbf03 | Future Expansion Without Core Rebuild matrix |
| SRC-NEW-006 | Build / phase-2-engine-map | PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md | 0354b730e442b56075f0b21278830640ce0f3e8a | Five-system ownership and CF-01…CF-12 reconciliation |
| SRC-NEW-007 | Build / phase-2-engine-map | PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md | e7564922567901170b08726b17c6cd1d90164941 | Detailed cross-engine/system edge families |
| SRC-NEW-008 | Build / phase-2-engine-map | UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md | 3ef5f08b08daba553895f27c36a8a0a2c2318fa0 | Consolidated E1–E6 research |
| SRC-NEW-009 | Build / phase-2-engine-map | PHASE-3_EXECUTION_ROADMAP.md | 2a0729819c912e8411d0473b2c5a0de59b67e438 | Phase 3 closed planning roadmap; four-phase entry rule reconciled; Phase 2.5 abolished; no standalone Monetization-Ready Phase 3 entry gate; paid-launch readiness remains separate |
| SRC-NEW-010 | Build / phase-2-engine-map | PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md | verified; duplicate preliminary pointer — canonical source SRC-NEW-013 | Core implementation-definition and admission gates |
| SRC-NEW-011 | Build / phase-2-engine-map | PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md | verified; duplicate preliminary pointer — canonical source SRC-NEW-015 | Command & History blockers and evidence |
| SRC-NEW-012 | Build / phase-2-engine-map | PHASE-2_GEOMETRY_ENGINE_RESEARCH.md | verified; duplicate preliminary pointer — canonical source SRC-NEW-027 | E4 approved dynamic 2D scope, 3D boundary and tests |

### Additional canonical inventory items — current build repository

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-001 | Method D is accepted for all seven engines | OWNER-ACCEPTED 2026-11-29; formal cross-document consistency ratification remains a Project Owner gate | E1–E7 | Three-Level Audit Plan §§17–19. L1 Foundation & Architecture; L2 Complete Current Capabilities; L3 Engineering Maturity & Future Readiness. Acceptance included E7. Do not ask for acceptance again; do not claim final project-wide ratification is complete. |
| INV-NEW-002 | Shared systems use a distinct engineering-readiness taxonomy | APPROVED controlling distinction | Document Core, Command & History, Persistence, Page Flow, PDF & Print | Unified Register §56. L1 Architectural Foundation; L2 Complete Functional Specification & Feasibility; L3 Production Acceptance & Operational Maturity. Do not substitute engine capability definitions. |
| INV-NEW-003 | Legacy Checkpoint L1/L2 is a third, separate taxonomy | APPROVED distinction | Project-wide legacy compatibility workflow | Phase 2 schedule and Three-Level Audit Plan §16. Legacy Checkpoint L1 = Phase 2 architectural-impact review; Legacy Checkpoint L2 = Phase 3 implementation, parity and teacher acceptance. Not engine or shared-system L1/L2. |
| INV-NEW-004 | Phase mapping is independent of functional maturity level | OWNER-APPROVED Phase 2 baseline | E1–E7 and shared systems | Roadmap 2026-11-24 and Plan §16.3. E1 minimum real integrated implementation is required in Phase 2; full E1 completion is distinct. E2–E7 Phase 2 outputs are research/contracts/PoCs/technology review/evidence; full production implementation is Phase 3. |
| INV-NEW-005 | Twelve owner domains have 36 stable level-allocation records | AUDIT/PLANNING OUTPUT COMPLETE; not technical closure | E1–E7 + five shared systems | Plan §§19 and 34.1–34.3. ALLOC-E1-L1…L3 through ALLOC-E7-L1…L3, plus ALLOC-DC/CH/PER/PF/PDF-L1…L3. Two domain-qualified taxonomies; Legacy Checkpoint excluded. Method D ratification and named deferred decisions remain open. |
| INV-NEW-006 | Canonical mutation, admission, persistence, pagination and output have distinct authority owners | APPROVED architectural direction; exact interfaces/proof remain open | All engines and shared systems | Five-System Reconciliation §13; edge ledger; Plan §§24–26. Engines own semantic intent; CH coordinates; Core alone accepts/rejects; Persistence commits exact accepted candidate; Page Flow derives layout; PDF & Print composes output from matching snapshot/projections/resources. No direct engine-to-Persistence write, CH/Core bypass, automatic Page Flow canonical mutation or viewport-pixel semantic inference. |
| INV-NEW-007 | Backup/Restore is a workflow, not a sixth shared system; ownership is explicitly split | OWNER-APPROVED 2026-12-02 | Persistence, Command & History, Document Core, E6, owner engines | Plan §23/R3D and shared-system §18. Persistence owns outer technical container format/version and package assembly; CH coordinates lifecycle; Core admits/rejects reconstructed candidate; E6 owns asset-domain manifest, AssetId, metadata, bytes, integrity, references and lifecycle; engines validate semantic payloads. Technical restore sequence remains open. |
| INV-NEW-008 | Durable Request Result Delivery and History Publication are separate obligations, independent of the document Commit | OWNER-APPROVED BUNDLE B POLICY 2026-12-01; technical contract/proof remains open | Command & History, Persistence, Document Core | Owner comments on Issues #19/#20 and G3 Rounds 41/42. INV-NEW-115 is retained only as a duplicate approval/status provenance pointer to this canonical policy, not as a second policy record. Each channel has independent stable Delivery ID/state/ack/retry/recovery; retries reuse the same ID and never repeat Commit. Terminal no-save outcome uses Request Result Delivery only, with no History Publication. Receivers durably deduplicate and acknowledge only after durable acceptance/effect. History follows per-document DocumentRevision order; sender durably records ack before advancing publication cursor; gaps/conflicts block and require reconciliation. A confirmed Commit is never undone because publication is delayed/failed. Live session: reads allowed, mutations/Undo/Redo suspended while History pending. Restart: reconcile obligations, then start a new session with empty Undo/Redo; outcomes remain queryable by Operation ID. UI must distinguish saved Commit from pending delivery. Technical inbox, cursor, ack and crash/recovery proof remains open.
| INV-NEW-009 | Session Undo/Redo History is in-memory per live session; restart reconciles delivery obligations then starts a fresh empty History session | OWNER-APPROVED BUNDLE B POLICY; production behavior unverified | Command & History, Persistence | Owner comment on Issue #20 and G3 Round 42. Save does not discard current live-session History; close/restart does not restore the old in-memory Undo/Redo stack. After restart, reconcile outstanding Request Result Delivery and History Publication obligations, then initialize a new session with an empty Undo/Redo stack. Operation outcomes remain queryable by Operation ID. This is distinct from the durable delivery records, which must survive restart.
| INV-NEW-010 | Whole-document retention/purge policy remains unresolved | OPEN — Project Owner decision required | Persistence, Document Core, E6 | Shared-system §18.5/CF-10 and Plan §35.3. Do not infer a global policy from the separate 30-day Deleted-project lifecycle or asset cleanup. |
| INV-NEW-011 | Page Flow is a derived/recomputable cross-engine capability, not an eighth engine or canonical page-geometry owner | APPROVED boundary; audit closed, technical state partial/open | Page Flow, E1, E2, E7, conditional E3/E4/E5/E6 | Shared-system §18 and Plan §§24–26. E1 owns page-space geometry and accepted placement; E7 owns logical question/part identity/order/continuity; E2 owns text shaping/measurement; Page Flow owns derived assignment, fragmentation, continuation, overflow and reflow. Automatic reflow is not canonical mutation. |
| INV-NEW-012 | PDF & Print consumes one stable Core-accepted snapshot with matching layout/projections/resources; saved revision is optional for accepted unsaved output | APPROVED architecture direction; NOT READY/NOT ACCEPTED | PDF & Print, Core, Page Flow, E1–E7, E6, Persistence | Shared-system §18.3/§18.5 and Plan §24. Output success is not save success. All inputs bind to one snapshot; no semantics inferred from viewport pixels. Renderer/artifact/platform/physical-print evidence remain open. |
| INV-NEW-013 | Future Expansion Without Core Rebuild is a governing architecture standard | OWNER-APPROVED 2026-12-02; detailed matrix traceability/contracts/tests remain open | E1–E7 and shared systems | Unified Register §50 and Future Compatibility Matrix. Stable owner-issued IDs; versioned payloads/contracts; narrow extension points; ownership preservation; canonical/derived separation; deterministic non-destructive migration; offline/data continuity; bounded implementation; evidence-based extension tests. No speculative universal plugin framework. |
| INV-NEW-014 | E4 release one is a complete dynamic 2D educational geometry editor; 3D is architecture-only before launch | OWNER-APPROVED functional scope and levels; evidence remains open | E4, E1, Core, PDF & Print | Unified Register §7. Ten domains: data model, construction, constraints, measurement, transformation, rendering, interaction, 3D spatial foundation, snapping/alignment, layer/group management; plus dynamic dependency/recomputation and geometric validation. E4 owns geometric meaning; E1 owns page/canvas placement and gestures. This is the single canonical E4 Release-One scope; INV-NEW-085 is a duplicate/refinement pointer. L2 includes operational dynamic 2D. L3 hardens 2D and includes non-operational 3D representation/contracts only. Operational 3D is post-launch and separately approved; loci, theorem/proof automation, CAD and projective/non-Euclidean systems excluded from pre-launch scope. |
| INV-NEW-015 | E5 release-one redesign is C1–C4 / F1–F4, Grades 1–9, shared curriculum foundation and advisory validation | OWNER-APPROVED scope/dependencies/levels; implementation/evidence open | E5, E2, E7, Core, CH, Persistence, PDF & Print, curriculum data | Unified Register §8.0/§8.0-K. C1 authoring orchestration; C2 typed formula processing; C3 equation/reaction processing and teacher-reviewed balancing; C4 scientific validation. F1 question authoring; F2 formulas/symbols; F3 equations/reactions; F4 local curriculum-aware validation. Yemeni Grades 1–9; Aden/Sana'a are profile/track data, not engine forks. Secondary and specialized molecular structures/apparatus/advanced quantitative tools excluded from release one; ordinary text authoring remains available. F5 feedback is shared/optional. E3/E6 conditional; E2/E7/Core/CH/Persistence/PDF mandatory. WebView and chemistry libraries/renderers are not approved dependencies by this specification. |
| INV-NEW-016 | E5 validation is advisory, explainable and non-destructive; unsupported or incorrect content remains authorable | OWNER-APPROVED requirement | E5 C1/C4, E2, E7, CH, Core | E5 C1–C4 specs. Distinguish correct, needs review/uncertain, confirmed error, unsupported/ambiguous. Never silently rewrite source or block ordinary authoring. Teacher may continue, mark an error intentional, or accept a correction after preview; acceptance is an explicit reversible Core-approved change. |
| INV-NEW-017 | E5 automatic balancing is a release-one operation, distinct from balance-check; coefficients only | OWNER-APPROVED; curriculum coverage evidence-gated | E5 C3, C2, C1, E2/E7 | C3 detailed spec. Local/offline; proposed coefficient-only result shown to teacher; no formula/species/charge/source changes; teacher review required. Redox only to extent evidenced in target curriculum; unsupported equations remain editable as text. |
| INV-NEW-018 | E7 question library is open-ended/data-driven with four equally valid entry paths | OWNER-APPROVED 2026-11-30; E7 audit closed at specification level | E7 and content-block owners | Unified Register §§13/55. Ready-made searchable library; custom builder; unrestricted free writing; My Saved Questions. Starter catalog 90+ forms is illustrative, not a closed enum. Templates remain editable and are not locked to grade/subject. |
| INV-NEW-019 | E7 questions are structured aggregates with explicit parts and arbitrary ordered mixed content | OWNER-APPROVED product requirement; schema remains separate | E7, E1, E2–E6, Core, Page Flow | Unified Register §13. Stable question identity independent of visual position/number/page; nested parts; interleaved text, multiple images, tables, diagrams, math, geometry, chemistry and supported blocks. E7 owns relationships/order; rendering, placement and assets stay with their respective owners. |
| INV-NEW-020 | E7 marks are optional and integer-only at question/part/section/exam levels | OWNER-APPROVED product requirement | E7, Core, Persistence, Page Flow, PDF & Print | Unified Register §13. Main/subpart marks, integer partial marks, manual or teacher-requested automatic distribution, totals, practice/unscored exclusion, target exam total. No forced marks or decimal/fractional marks. Changing marks cannot alter identity/content/relationships. Distinct from Issue #22 fixed score-grid package. |
| INV-NEW-021 | E7 numbering is optional/configurable/presentation-only; persistent identity is separate | OWNER-APPROVED product requirement | E7, Page Flow, Core | Unified Register §13. Automatic/manual numbering; Arabic-Indic, Western, Arabic letters, Latin letters, Roman numerals; hierarchical main/subpart; continue across pages or restart at sections; separate subpart style. Moving questions preserves identity, hierarchy, marks and numbering config. Displayed numbers are not IDs. |
| INV-NEW-022 | E6 storage is hybrid: structured data private; user-managed files in Android/media; AssetId not absolute path | OWNER-CONFIRMED 2026-11-30; detailed Android storage contract open | E6, Persistence, Core, Android | Unified Register §9.11. DB/exam data private; temporary/derived files private; user-browsable images/logos/imported and exported PDFs/backups in Android/media/com.exam.editor.pro/. Proposed categories: Exams, Question_Images, Logos, Imported_PDF, Exported_PDF, Backups, Deleted. Exact nesting, permissions and scoped-storage details remain open. |
| INV-NEW-023 | Deleted editable projects are retained 30 days with restore or user-directed irreversible permanent deletion; exported PDFs remain independent | OWNER-CONFIRMED 2026-11-30; cleanup mechanics open | E7, Persistence, E6, PDF & Print | Unified Register §10.1. Deleted project enters Deleted for 30 days; can restore; expiry permanently deletes if not restored; user may delete permanently earlier after confirmation. Shared assets remain while referenced. Exported PDF survives project deletion/expiry and is deleted only by separate user action. Broader whole-document retention/purge CF-10 remains unresolved; do not conflate. |
| INV-NEW-024 | Create flow distinguishes Test from Exam and uses grade-filtered subjects and structured period metadata | OWNER-CONFIRMED 2026-11-30; UI implementation not authorized by this record | E7, Core, Persistence | Unified Register §10.1. Test = grade + grade-owned subject + month/year; Exam = grade + grade-owned subject + semester + academic year. No free-text subject or user-facing subject CRUD. Catalog spans first primary through third secondary and must extend to post-secondary later. Unique valid name required; name retained; grade/subject/period stored independently. |
| INV-NEW-025 | Editable project document and exported PDF are separate deliverables/lifecycles | OWNER-CONFIRMED 2026-11-30 | E7, Persistence, PDF & Print, E6 | Unified Register §10.1. Each Test/Exam has a reopenable editable project; PDF is a separate generated output. Saving project does not imply export; export does not replace project. Project deletion cannot cascade-delete PDF. Project serialization/extension/version policy remains open. |
| INV-NEW-026 | Modular architecture has no predetermined future engine maximum; possible AI assistant is post-Release-1 candidate only | OWNER-APPROVED principle 2026-11-30; AI specifics require separate approval | Product architecture outside E1–E7 | Unified Register §11 and Future Compatibility Matrix §6. New engine requires distinct domain charter, owner/state/contracts/dependencies/failure/compatibility/levels/tests/security/privacy/performance/storage/cost review and owner approval. Do not create generic plugin framework or microservices speculatively. Possible AI assistant is provider-independent with visible model choice, free/paid tiers and centralized quota/cost controls; no provider/model/pricing/API/spend/implementation approved. |
| INV-NEW-027 | Yemen multi-track curriculum uses one shared data/reference foundation with track/edition/year metadata, not engine forks | OWNER-APPROVED direction; governance/coverage map open | E5 curriculum data, E7 catalog, Core | Future Compatibility Matrix and E5 §8.0. Aden/Sana'a differences are profile/applicability data; excluded topics affect selectable scope but do not erase shared content. Scientific truth is independent of curriculum applicability. |
| INV-NEW-028 | Future school-platform expansion across 15 domains is an architecture constraint, not current implementation scope | OWNER-APPROVED future direction; domain map/contracts not yet consolidated | Product architecture/shared services | Future Compatibility Matrix traceability and continuity decisions. Preserve justified modular identities/catalogs/permissions/lifecycle/storage/reporting/service seams; do not implement the 15-domain platform or create speculative modules in this release. |
| INV-NEW-029 | All five shared-system bounded audits are closed, but technical states remain open/held | APPROVED audit status; no production acceptance implied | Document Core, CH, Persistence, Page Flow, PDF & Print | Unified Register §56 and Three-Level Plan. Core OPEN/L1-L2 NOT MET; CH PHASE HOLD/IG-01…08 OPEN; Persistence conformance NOT ESTABLISHED; Page Flow audit CLOSED but L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE; PDF & Print audit CLOSED but NOT READY/NOT ACCEPTED. |
| INV-NEW-030 | E1–E4 specifications READY; E5–E7 functional/specification audits CLOSED | APPROVED status reconciliation 2026-12-02 | E1–E7 | Unified Register §§54–55. READY/CLOSED means specification/audit only. Production implementation, tests, CI, Android/device, PDF/print and release acceptance remain separate. |
| INV-NEW-031 | Three-level/cross-boundary audit R0–R7 completed as documentation-only planning | AUDIT CLOSED — PASS WITH NAMED RESERVATIONS; no implementation authorization | All 12 owner domains | Plan §35 and unified register §18.9. Eight outputs assembled; 36 allocation IDs; no confirmed level misplacement, ownerless critical dependency, conceptual authority cycle or unapproved overlap. Reservations: formal Method D consistency ratification; whole-document retention/purge; Persistence/E6 manifest interface; PF-E6 route; E7 split/continuation; engine inverse/replay; all L3 proof/acceptance. |
| INV-NEW-032 | Future Compatibility Matrix authored, but traceability/contracts/tests remain open | INITIAL MATRIX AUTHORED — OWNER REVIEW / DETAIL OPEN | E1–E7 and shared systems | Matrix §§8–9 and roadmap update 2026-12-02. Translates approved standard; does not change levels, authorize implementation or close Phase 2. |

### Current-build cross-repository reconciliation and chronology

1. The consolidated engine/shared-system register §§3/54–56 controls current engine and shared-system audit status. The old standalone seven-engine register path is a pointer to the consolidated register, not the audit content.
2. The roadmap update at 15:57 UTC on 2026-12-02 records the three-level audit as newly opened after Round 1. The separate audit plan was subsequently updated through R7B at 16:42 UTC, and the consolidated register at 16:42 UTC records R0–R7 complete. The later plan/register supersede the earlier roadmap progress snapshot for this audit's current status. Preserve the earlier snapshot as historical.
3. The short three-level audit file contains the Round 1 baseline only; the full Three-Level Audit Plan is the completed R0–R7 record. Unified Register §18.9 confirms the latter as controlling.
4. Method D is accepted for all seven engines including E7; formal final cross-document consistency ratification remains a Project Owner gate. Shared systems keep their separate taxonomy.
5. Current E5 C1–C4/F1–F4 redesign supersedes historical C1–C6 scope and earlier E5 level proposals in legacy sources.
6. E7 product-requirements section's original DRAFT label is superseded by owner-declared audit closure in §55 on 2026-12-02. Product requirements remain controlling; closure does not imply implementation/acceptance.
7. Fixed 9×3 template grid and Issue #22 handset trigger remain separate from E7 general optional integer-only marks/distribution. Do not conflate or schedule the held handset package early.
8. All historical Phase 2.5 references are superseded by the current project decision abolishing Phase 2.5.

### R2 progress after batch 1

- Enumerated the build repository tree: 153 paths, no truncation.
- Read current owner decisions for E4, E5, E6, E7, Document Core/CH/Persistence/Page Flow/PDF & Print and the three-level/cross-boundary planning audit.
- Resolved the apparent three-level audit status conflict by exact GitHub commit chronology.
- Remaining R2 work: inspect specialist Core, CH, Persistence, Page Flow and PDF & Print plans; inspect engine-specific current records not fully represented in the consolidated register; verify material issue/PR/CI evidence; compare all INV-OLD items against current build authority and classify retained/superseded/changed/duplicate/missing; finalize cross-repository provenance and conflict matrix.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 32% — IN PROGRESS.**  
`██████░░░░░░░░░░░░░░` 32%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 38% — IN PROGRESS.**  
`████████░░░░░░░░░░░░` 38%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, audit closure, level completion or Phase 2 closure.

## 13.17 R2 — Shared-system specialist plans and Core/History/Persistence/Page Flow/PDF boundaries batch 2 (2026-12-02)

### Additional verified source references

| Source ID | Repository / ref | File | Blob SHA | Audit disposition |
|---|---|---|---|---|
| SRC-NEW-013 | Build / phase-2-engine-map | PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md | f0e5b129fb36b86831089dc04b04559da2219208 | Final for execution-planning handoff; Core technical status OPEN |
| SRC-NEW-014 | Build / phase-2-engine-map | PHASE-2_DOCUMENT_CORE_THREE_LEVEL_BOUNDARY_AND_CLOSURE_ADJUDICATION.md | d0a5446ace823494d59c57b4bd98e849996a6cf9 | Six-round planning deliverable complete; Core technical closure OPEN |
| SRC-NEW-015 | Build / phase-2-engine-map | PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md | db6db7f8a40399b40111ffcc25c6653da4a7215c | G6 audit closure recorded; implementation PHASE HOLD |
| SRC-NEW-016 | Build / phase-2-engine-map | PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md | 0c05bbcf59b5ef512bd2175f55d78107f4e82e90 | G6 closed for audit purposes only; production conformance NOT ESTABLISHED |
| SRC-NEW-017 | Build / phase-2-engine-map | PHASE-2_PAGE_FLOW_AUDIT_EXECUTION_PLAN.md | 3c832f5f3707aa39b8e05ce6b04d22bb56281149 | Five-round bounded audit closed; L1 partial/L2 not met/L3 not assessable |
| SRC-NEW-018 | Build / phase-2-engine-map | PHASE-2_PDF_PRINT_AUDIT_EXECUTION_PLAN.md | 4b4bf36af2ffc81630908ec7ac8f65f148195480 | Five-round bounded audit closed; NOT READY/NOT ACCEPTED |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-033 | Document Core owns one logical canonical envelope and the sole final admission decision | APPROVED architectural authority; physical schema/API not approved | Document Core, E1–E7, E6, Persistence | Core Matrix DC-PLAN-01/02. Envelope includes stable Document identity, Core-owned metadata, stable Pages/order, E7 semantic graph, owner-typed payloads, E6 AssetIds, accepted E1/Page Flow placement where persisted, schema/payload/canonicalization/validation context and Persistence revision. Core alone returns ACCEPTED/REJECTED; missing/unknown required validators or declarations fail closed as BLOCKED. BLOCKED is not commit-eligible. |
| INV-NEW-034 | Core admission receipt binds an immutable exact candidate to canonical fingerprint and expected base revision | OWNER-APPROVED design baseline; detailed API/implementation remains open | Document Core + Persistence + Command & History | Core Matrix DC-PLAN-03. Canonicalization target exam-document-c14n-v1 using RFC 8785 canonical JSON and SHA-256 over trusted canonical UTF-8 bytes; receipt binds candidate fingerprint, schema/ruleset/manifest/policy context and expected base revision. Persistence owns DocumentRevision generation/sequence, atomic expected-revision compare/write and commit reconciliation. Fingerprint and revision are distinct; changed candidate/base cannot reuse an old admission. This is a design baseline, not a frozen API or implemented code. |
| INV-NEW-035 | Identity and order ownership is split by semantic domain; page fragments and visible numbering are never identity | APPROVED design baseline; physical ID encoding/order algorithm remains open | Core, E1, E6, E7, Page Flow | Core Matrix DC-PLAN-04. Core owns Document/Page identity, Page membership/order and graph integrity; E7 owns Question/Part/child/content-block identities, hierarchy/order; E6 owns AssetIds/references; E1/Page Flow own placement/fragment identity/layout. Identity must not derive from array index, page position, coordinates, fragment index or displayed number. Core validates graph/uniqueness but does not mint/redefine external owner IDs. |
| INV-NEW-036 | Version domains remain separate and migrations are deterministic, non-destructive and owner-specific | APPROVED design direction; exact unknown-field policy and migration adapters remain open | Core, Persistence, E1–E7, E6 | Core Matrix DC-PLAN-05. SQLite DB version, document schema version, canonicalization ID, engine payload versions, validator/ruleset versions and Persistence revision are distinct. Core owns document schema/envelope interpretation; Persistence owns DB migrations/storage; each engine owns payload migrations. No blanket opaque-preservation promise: unknown/malformed/newer content follows explicit reject/preserve/quarantine policy; no silent defaults or reinterpretation. |
| INV-NEW-037 | Typed domain payloads remain owner-validated; Core validates envelope and cross-document graph only | APPROVED ownership boundary; typed schemas/validator APIs remain open | E1–E7, Core, Page Flow | Core Matrix DC-PLAN-06. Core does not implement engine semantics. E1 page geometry/interaction; E2 text/bidi/shaping; E3 math/matrix; E4 geometry; E5 chemistry/advisory scientific findings; E6 assets; E7 question/part/grade/numbering; Page Flow pagination/fragments. Each owner declares payload type/version/validator/applicability; Core checks typed envelope and graph/reference integrity. |
| INV-NEW-038 | Core lifecycle is not a transaction coordinator, asset manager, operation dispatcher or output owner | APPROVED ownership boundary; route-specific implementation evidence remains open | Core, Command & History, Persistence, E6, E7, Page Flow, PDF & Print | Core Matrix DC-PLAN-07/08. Producer builds candidate; Core admits/rejects; CH coordinates command/undo/redo; Persistence commits; E6 stages/promotes/compensates assets; E7 owns semantic copy/delete/grade behavior; Page Flow reflows; PDF & Print renders accepted state. Create/open/edit/save/page replace/project replacement/restore/import/copy/reorder/delete/export remain distinct operations with explicit provenance. |
| INV-NEW-039 | Document Core technical maturity remains L1 NOT MET, L2 NOT MET, L3 NOT ASSESSABLE; C-L2-A…E are scope boundaries only and remain open | AUDIT SUFFICIENT FOR EXECUTION PLANNING; NOT TECHNICALLY CLOSED | Document Core | Core Matrix §§3–7 and six-round adjudication. L1 requires envelope/identity/admission/serialization/receipt/accepted-state hand-off; L2 adds owner payload/validator integration, producer routes and migration; L3 proposal-only. Thirteen formal owner evidence request records OER-DC-01…13 remain PREPARED — NOT ISSUED; no response window was opened and no owner non-response is inferred. GitHub Issues #4–#16 are separate open technical evidence/routing trackers, not proof that the formal OER package was dispatched. Project Owner comments on Issues #5–#11 request inverse/replay declarations, and Issue #16 requests named accountable delegates; no named delegates or due dates are recorded. Issue creation/comments do not establish OER issuance, evidence receipt or technical acceptance. No API/schema/implementation/test/CI/device/output work is authorized by this matrix. |
| INV-NEW-040 | Command & History audit is closed for planning, but implementation remains PHASE HOLD behind Core closure and separate authorization | AUDIT CLOSED ONLY; IG-01…IG-08 OPEN | Command & History, Core, Persistence, E1–E7, E6 | CH Audit Execution Plan G6 Round 17 and Unified Register §56. CH owns operation lifecycle, session history, undo/redo, reversible command coordination and History publication; engines own semantic inverse/replay; Core owns admission; Persistence owns durable outcome. All eight implementation gates remain mandatory and open. No implementation or contract freeze follows from audit closure. |
| INV-NEW-041 | Engine inverse/replay semantics remain engine-owned; deterministic replay must reuse accepted identities and outcomes | OWNER-APPROVED design declarations; executable implementation/evidence absent | E1–E7, Command & History | CH G6 rounds 11–14 and unified register G3. Undo restores semantic state; Redo re-applies the same accepted operation, same targets/identities and accepted outcome, not a newly generated ID or recomputed semantic choice. E5 redo restores teacher-approved coefficients without rerunning balancing; E6 reuses AssetId/bytes; E7 restores Question/Part/order/marks. Derived recomputation is separate from canonical replay. No replay tests were run by the audit. |
| INV-NEW-042 | Persistence audit is closed for audit purposes only; production conformance remains NOT ESTABLISHED | G6 audit CLOSED; technical maturity/implementation not closed | Persistence, Core, CH, E6 | Persistence Audit Plan §36 and Unified Register §56. Core admission precedes exact-candidate durable commit; Persistence owns DocumentRevision/CAS/transactions/recovery and outer backup container; E6 owns asset registry/manifest/bytes/lifecycle; CH coordinates operations. Ten G2 carry-forward items have named owners/routes, but revision/CAS, atomic asset/document operations, recovery, legacy corpus and commit proof remain open. Whole-document retention/purge is undefined. |
| INV-NEW-043 | Page Flow current behavior is only specialized whole-question reflow; it is not a complete cross-engine pagination system | Bounded audit CLOSED; L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE | Page Flow, E1, E2, E7, conditional E3/E4/E5/E6 | Page Flow Audit Plan §10. Existing path moves whole questions across pages, maximum three pages, one segment per question; oversized questions are rejected. Missing general typed measurement/break protocol, fragmentation/continuation, overflow, revision-bound invalidation, reflow lifecycle, recovery and stable output mapping. REQ-Q-005 remains PROPOSED; PF-E6 direct/mediated resource route remains conditional/provisional. PF-CF-01…09 remain open. |
| INV-NEW-044 | PDF & Print current output is editor-coupled raster capture; semantic/vector output and physical print acceptance remain unproven | Bounded audit CLOSED; L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE; NOT READY/NOT ACCEPTED | PDF & Print, Core, Persistence, Page Flow, E1–E7, E6 | PDF & Print Audit Plan §12. Current visual PDF captures page widget PNGs and places them on fixed A4; embedded editable project JSON is a separate recovery payload and does not make visible PDF semantic/editable. Page-specific boxes, stable accepted snapshot, matching Page Flow/engine projections, font/asset resolution, artifact lifecycle, text extraction/vector output and physical print remain open. No output/print verification was performed. |
| INV-NEW-045 | Shared-system bounded audit closure must never be represented as technical or production closure | APPROVED evidence/status rule | All five shared systems | Unified Register §56 and specialist plans. Audit closure means the audit questions, owners and carry-forwards are dispositioned. It does not imply implementation, L1/L2/L3 pass, runtime, CI, device, PDF/print or production acceptance. |

### Current-build open carry-forwards and unresolved decisions

| Carry-forward | Owner(s) | Current disposition |
|---|---|---|
| Formal Method D cross-document consistency ratification | Project Owner | OPEN |
| Whole-document retention/purge policy | Project Owner, advised by Persistence/E6 | UNDEFINED; decide before document-level retention/purge design |
| Persistence outer container vs E6 asset-manifest technical representation | Persistence + E6 | Ownership settled; interface/schema not frozen |
| PF-E6 direct vs mediated asset-dimension/availability hand-off | E6 + Page Flow, E1/E7 as applicable | CONDITIONAL / PROVISIONAL |
| E7 question split/continuation policy (REQ-Q-005) | E7 + Page Flow | PROPOSED / OPEN |
| Engine inverse/replay declarations and CH integration | E1–E7 + Command & History | Design declarations exist; executable/production proof remains open |
| L3 production acceptance | Each engine/system owner | Requires implementation, tests, CI/device/output/recovery evidence and owner acceptance |
| Core C-L2-A…E and exact receipt/commit hand-off | Core + Persistence + producer owners | Scope boundary approved; technical proof/implementation open |
| E6 cross-store stage/promote/compensate/recovery | E6 + Persistence + Core + CH | OPEN |
| PDF & Print accepted-snapshot and semantic projection hand-off | PDF & Print + Core + Page Flow + E1–E7 + E6 | OPEN / NOT READY |

### R2 progress after batch 2

- Read the complete Core implementation-definition matrix and the bounded audit dispositions for Core, Command & History, Persistence, Page Flow and PDF & Print.
- Captured the exact Core admission/receipt/revision/identity/version boundaries and the distinction between audit closure and technical readiness.
- Reconciled the shared-system owner map with the detailed carry-forward obligations and preserved conditional/proposed items rather than upgrading them to approved features.
- Remaining R2 work: complete the detailed E5 C1–C4 and E6/E7 owner-decision extraction; inspect remaining engine-specific approved specifications and evidence registers; verify current issue/PR/CI records that materially support statuses; compare every legacy inventory item against current build authority; then run duplicate, supersession, omission and provenance audits.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 45% — IN PROGRESS.**  
`█████████░░░░░░░░░░░` 45%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 42% — IN PROGRESS.**  
`████████░░░░░░░░░░░░` 42%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2 closure.

## 13.18 R2 — E6 accepted asset contract, level approval and E7 question-domain refinements batch 3 (2026-12-02)

### Additional verified source references

| Source ID | Repository / ref | File | Blob SHA | Authority |
|---|---|---|---|---|
| SRC-NEW-019 | Build / main | PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md | 20eda9c1c6d928f11628b6cff5772b383fd17ff6 | Owner-accepted E6 asset identity/lifecycle/security/backup contract |
| SRC-NEW-020 | Build / phase-2-engine-map | PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md §§9.11.1–9.11.12 | fad9d8e21d58418df06087683ca045885ad5de95 | Owner-approved E6 maturity allocation, 39-test specification and audit closure |
| SRC-NEW-021 | Build / phase-2-engine-map | Unified Register §§10, 13, 14.1 and 15 | fad9d8e21d58418df06087683ca045885ad5de95 | E7 question/image/grade/numbering requirements, current source findings and closure |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-046 | E6 accepted asset identity is immutable AssetId; filename/path/URI/hash are never identity | OWNER-ACCEPTED architecture contract 2026-11-30 | E6, Core, Persistence, E1–E7 | E6 accepted contract §§1–3. Asset record includes AssetId, kind, MIME, original filename, size, content hash, timestamps, storage class, lifecycle state and provenance. Managed content uses relative opaque storage key; document references are explicit owner-to-asset relations. SHA-256 supports integrity/deduplication but never replaces identity; identical imports remain distinct logical assets by default. |
| INV-NEW-047 | E6 default is import-by-copy; external SAF link is optional advanced mode | OWNER-ACCEPTED | E6, Android platform, E1/E7 | E6 accepted contract §2. Gallery/Photo Picker/SAF-selected bytes are copied into E6-managed durable storage; no durable dependency on picker URI/source file. EXTERNAL_LINK only if explicitly offered; permission revocation/moved/missing provider is represented as unavailable/access-revoked with relink option, not fabricated recovery. No broad all-files access. |
| INV-NEW-048 | E6 import protocol is staged, verified and recoverable before Core admits a reference | OWNER-ACCEPTED safety contract; implementation evidence open | E6, Document Core, Persistence, CH | E6 accepted contract §5 and unified register §9.11. Stream to unique staging file; validate content/signature/size/dimensions; compute size and SHA-256; verify staged bytes; promote using atomic rename where possible or recovery journal; transactionally commit asset record/reference only after final content verified. Failure preserves existing data and safely cleans staging. AtomicFile alone does not make DB plus multi-file operations atomic. |
| INV-NEW-049 | E6 reference deletion is relationship-aware; no silent cascade or unsafe orphan cleanup | OWNER-ACCEPTED safety contract | E6, E7, Core, CH, Persistence | E6 accepted contract §§3,6,8. Remove one relation without deleting a shared asset; block logical deletion while active references remain; reference counts are derived from normalized relation rows, not sole manual counters; include in-flight operations and undo/redo restorability. Orphan files are quarantined/diagnosed, not automatically destroyed. |
| INV-NEW-050 | E6 managed asset trash uses 30 calendar days, UTC expiry and idempotent WorkManager/startup cleanup | OWNER-ACCEPTED asset lifecycle | E6, Android platform, Persistence | E6 accepted contract §6. Logical delete records deletedAt/purgeAfter; restore verifies existence/integrity; manual permanent delete requires destructive confirmation; expiry is 30 calendar days and stored as UTC instant; WorkManager timing is inexact, startup/foreground check supplements it; recheck expiry before purge; never purge referenced/in-flight/recovery-journal assets. External links and exported copies have separate lifecycles. This asset policy is distinct from the project-level 30-day deletion rule in INV-NEW-023. |
| INV-NEW-051 | E6 backup must be a consistent, versioned manifest-plus-bytes package with staged restore and rollback | OWNER-ACCEPTED contract; end-to-end proof open | E6, Persistence, Core, CH, owner engines | E6 accepted contract §7. Include required DB/document metadata/relations, managed original bytes, size/hash and versioned manifest; database-only backup is incomplete. Snapshot consistency/quiescent point; validate archive path/zip-slip, schema, IDs, files, sizes, hashes and references in staging; promote only after all mandatory checks; failed restore leaves current dataset untouched. Android Auto Backup is supplementary, not authoritative portable E6 backup. |
| INV-NEW-052 | E6 storage-layout detail has an unresolved reconciliation between accepted app-specific storage wording and owner-confirmed Android/media user-visible categories | OPEN technical/storage reconciliation; no path decision invented | E6, Persistence, Android platform | E6 accepted contract §§1/4 describes app-specific persistent managed originals and relative opaque keys; Unified Register §9.11 and Future Compatibility Matrix describe user-browsable images/logos/imported PDFs/exported PDFs/backups under Android/media, while database/working/derived data remain private. The responsibility split is owner-confirmed, but exact root, visibility, scoped-storage implementation and migration mapping remain deferred. Resolve the apparent difference before freezing the storage contract; do not silently choose one interpretation. |
| INV-NEW-053 | E6 L1/L2/L3 allocation is owner-approved; 39 unique acceptance-test specifications are mapped | OWNER-APPROVED 2026-11-30; specification audit CLOSED | E6 | Unified Register §9.11. L1 integrated safe/recoverable asset foundation (20 tests); L2 complete release-one teacher workflows (12 tests); L3 production maturity/future readiness (7 tests). Audit closure verifies specification/traceability only; none of the 39 IDs is thereby authored/executed/passed. |
| INV-NEW-054 | E6 L1 requires real managed-asset backup/restore round-trip; L2 covers every approved release-one asset category | OWNER-APPROVED binding safeguard | E6, Persistence, Core, CH, PDF & Print | Unified Register §9.11.9. L1 is not satisfied by DB-only or manifest-only backup: it must export/restore referenced managed bytes and stable IDs, verify integrity and restore to a clean destination. L2 expands to question/page images, custom branding and PDF-derived page images, with full save/reopen/move/reorder/output and portability. |
| INV-NEW-055 | E6 image editing at L2 is limited to separately approved release-one operations; original preservation is mandatory | OWNER-APPROVED scope safeguard | E6, E1, E7, CH, Core | Unified Register §9.11.9–11. E6 owns pixel-level crop/rotate/flip/resize only when individually included in approved allowlist; E1 owns page placement/transforms; E7 owns question context/content relationship. No professional editor or extra operations are implied; originals must remain recoverable or destructive policy separately approved. |
| INV-NEW-056 | E6 PDF-derived page images must avoid unnecessary duplication and retain source/derived relationship | OWNER-APPROVED safeguard; representation deferred | E6, PDF & Print, Persistence | Unified Register §9.11.9/11. PDF & Print owns parsing/extraction/rasterization; E6 owns identity/lifecycle of retained generated page-image resources. Reuse/regenerate derived data safely; do not store duplicate bytes without documented reason. |
| INV-NEW-057 | E7 image content is ordered mixed content, not a detached attachment group; question may interleave text and multiple images | OWNER-CONFIRMED 2026-11-30 | E7, E1, E6, E2 | Unified Register §§10/13/15. E7 owns question content membership/sequence; E1 owns page-space placement/drag geometry; E6 owns AssetId/bytes/lifecycle; E2 owns text. Images may be moved horizontally/vertically within the question. Resize/rotate/crop/overlap/z-order/snapping/boundary details remain open unless separately approved. |
| INV-NEW-058 | E7 mark integrity is tied to stable logical question/part identity, never visual position or page/list index | OWNER-APPROVED product/architecture requirement; technical revalidation remains open | E7, Core, CH, Persistence, Page Flow | Unified Register §14.1 and E7/Core trace. New-question creation must preserve mark fields; reorder/move must not transfer marks to another question; save/reopen preserves question-to-mark association; part/parent identity remains stable. Historical concern about sideLabelLeft/questionGrades was recorded as a risk to revalidate on current branch, not a confirmed current-head defect. |
| INV-NEW-059 | E7 grade/mark sources require one canonical owner value; totals are derived projections | OWNER-APPROVED requirement | E7, Core, Persistence, Page Flow | Unified Register §14.1. Marks belong to Question/Part, not Page or visual position. Optional integer-only marks; totals for parts/questions/sections/exam derive from accepted marks. Legacy display fields remain compatibility projections until semantics are proven; no competing source of truth. |
| INV-NEW-060 | E7 question copy/restore/reorder semantics must preserve identity, relationships, asset references and provenance under explicit policies | APPROVED architecture requirement; exact operation policies remain open | E7, E6, Core, CH, Persistence | Unified Register §§13/14.1 and Core Matrix DC-PLAN-07; E1 workspace scope/interaction sources SRC-NEW-111/112. The owner-approved E1 workspace scope clarifies that question reorder occurs in Question Management, not by dragging question containers on the workspace canvas; the complete semantic question and its content/assets/marks/relationships move together. Move/reorder preserves owner-issued identities; independent copy/duplicate creates new owner IDs and rewrites references; restore preserves IDs only under explicit same-record conflict policy; no silent merge/replacement or guessed legacy mapping. |
| INV-NEW-061 | E7 detailed audit is CLOSED at functional/specification level, while production implementation and acceptance remain open | OWNER-DECLARED 2026-12-02 | E7 | Unified Register §55. Closure supersedes earlier DRAFT/OPEN labels but does not approve a particular schema, dependency, code, tests, CI, device, PDF/print or release acceptance. |
| INV-NEW-062 | E7 question split/continuation remains unresolved; Page Flow must not assume legal split policy | OPEN / PROPOSED REQ-Q-005 | E7 + Page Flow + E2–E5 as applicable | Unified Register §18.5 and Page Flow PF-CF-04. Logical Question/Part identity and order remain E7-owned; visual fragments are Page Flow-derived. Legal split classes, minimum fragment, continuation labels and manual-break policy need separate owner decision; no silent splitting. |

### E6/E7 source reconciliation notes

1. The accepted E6 contract on build/main is the controlling asset lifecycle contract. The phase-2-engine-map E6 section is the controlling L1/L2/L3 allocation and audit-closure record. Neither authorizes production implementation or proves Android/device behavior.
2. E6 owner approval fixed 20 L1, 12 L2 and 7 L3 acceptance-test definitions. All 39 IDs are specified/unique; test authoring/execution and CI/device/backup/PDF/print evidence remain separate.
3. The E6 storage wording must be reconciled with the owner-confirmed Android/media file-category decision before a concrete root/path is frozen. The current inventory preserves both statements and the unresolved technical mapping.
4. E7 image cardinality/order is owned by E7; E6 only guarantees lifecycle/reference support for the admitted set. The owner-approved E7 requirement permits multiple interleaved images; it does not authorize arbitrary image-editor features beyond the specific approved interaction.
5. The historical grade-integrity concern about questionGrades/sideLabelLeft is not a verified defect on the current branch head. Keep it as a revalidation item; do not claim a bug or fix without current source and test evidence.
6. E7 audit closure does not close REQ-Q-005; the question split/continuation policy remains proposed/open.

### R2 progress after batch 3

- Retrieved the owner-accepted E6 architecture/lifecycle contract from build/main and reconciled it with the Phase 2 E6 level-allocation/closure record on phase-2-engine-map.
- Captured E6's accepted import-by-copy, stable AssetId, SHA-256 integrity, staged writes, reference protection, 30-day asset trash, backup/restore and 39-test specification boundaries.
- Captured E7 image-order, grade-identity and question-split boundaries while preserving unresolved decisions and the separate Issue #22 trigger.
- Remaining R2 work: inspect E1–E4 accepted specifications and E5 C1–C4 details against their latest owner decisions; compare all INV-OLD records with current build requirements; verify current PR/CI evidence where needed; finalize cross-repository duplicates, supersessions, missing items and provenance.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 55% — IN PROGRESS.**  
`███████████░░░░░░░░░` 55%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 46% — IN PROGRESS.**  
`█████████░░░░░░░░░░░` 46%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2 closure.

## 13.19 R2 — E5 C1–C4 functional redesign, curriculum scope and technology gates batch 4 (2026-12-02)

### Source references

| Source ID | Repository / ref | File | Blob SHA | Authority |
|---|---|---|---|---|
| SRC-NEW-022 | Build / phase-2-engine-map | Unified Register §8.0 and §8.0-K | fad9d8e21d58418df06087683ca045885ad5de95 | Owner-approved E5 current redesign, C1–C4/F1–F4 and replacement L1/L2/L3 |
| SRC-NEW-023 | Build / phase-2-engine-map | PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md | b6dab310ab6fd8f4f12f74ce8e219150457c0364 | Current chemistry technology candidates, corpus and bounded PoC gates |
| SRC-NEW-024 | Build / phase-2-engine-map | Unified Register §§8.0-A…K | fad9d8e21d58418df06087683ca045885ad5de95 | Detailed component and integration acceptance specifications |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-063 | DUPLICATE SCOPE POINTER — E5 product identity and Grades 1–9 scope are already defined by canonical record INV-NEW-015; retained for provenance only | DUPLICATE OF INV-NEW-015 — no independent feature or scope | E5 | Unified Register §8.0-A. Preserve this ID as historical traceability to the same owner-approved E5 product identity: chemistry authoring and scientific validation for Yemeni Grades 1–9, any in-scope question form, with ordinary text authoring available when a specialist tool is absent. INV-NEW-015 is the single canonical current scope and controls C1–C4/F1–F4, dependencies and level boundaries. |
| INV-NEW-064 | Current E5 decomposition is C1 Chemical Editor, C2 Formula Processor, C3 Equation Processor, C4 Validation Engine | OWNER-APPROVED 2026-11-29; historical C1–C6 superseded | E5 | Unified Register §8.0-F and §8.0 authority rule. C1 owns editing orchestration; C2 formula semantics; C3 equation/reaction semantics; C4 scientific validation. Historical molecular structure, diagrams/apparatus and quantitative chemistry domains are retained for traceability only and are not release-one components. |
| INV-NEW-065 | E5 release-one functional scope is F1–F4; F5 feedback/reporting belongs to shared application service | OWNER-APPROVED | E5 + shared feedback service | Unified Register §8.0-C/H. F1 write/edit chemistry questions; F2 insert/edit formulas and symbols; F3 create/edit equations; F4 scientific validation/actionable warnings. F5 is not E5-owned or a core E5 release gate; network submission is optional and may queue locally while offline. |
| INV-NEW-066 | C1 uses one primary question editor with inline typed chemical objects and an optional replaceable specialist surface | OWNER-APPROVED C1 specification | C1, E2, E7, C2/C3/C4, Core, CH | Unified Register §8.0 C1. Ordinary Arabic/Latin question text stays in one primary editor; formulas/equations are typed inline objects at the selected anchor; specialist surface is invoked only for richer supported operations and is never a second canonical editor. Unsupported content remains ordinary text. Preserve text/selection/anchor when entering/returning; preview/confirm/cancel; no editor-local persistence or canonical-state writes. |
| INV-NEW-067 | C2 formula model preserves typed structure, element/group identity, subscripts, superscripts and ionic charges | OWNER-APPROVED C2 specification; implementation and corpus evidence open | C2, E2, E3 where explicitly delegated, Core, PDF & Print | Unified Register §8.0 C2 and K.2. Support formula source and structure including element symbols, grouping/brackets, atom-count subscripts, charge superscripts, positive/negative multi-magnitude ionic charges and supported state/notation. Preserve editable typed source independent of renderer/TeX/HTML. |
| INV-NEW-068 | C3 equation/reaction processing separates parse, scientific check and balance operations | OWNER-APPROVED C3 specification | C3, C2, C4, E2, E7, CH, Core | Unified Register §8.0 C3 and K.2–K.3. Typed reactants/products, coefficients, arrows/direction and supported conditions; parse, check and balance are separate operations. Automatic balancing is a proposed result, not silent rewrite; only coefficients may change, preserving formulas/species/charge/source. Teacher accepts/rejects; redo restores accepted coefficients and does not rerun the balancer. |
| INV-NEW-069 | C4 scientific validation uses local, versioned curriculum knowledge and explainable findings | OWNER-APPROVED C4 specification; complete textbook coverage remains an L2 evidence gate | C4, E5, E2, E7, Document Core | Unified Register §8.0 C4 and K.2–K.3. Findings distinguish confirmed error, warning/needs review, unsupported and ambiguous; severity/status and rule provenance are explicit. Validation is advisory/non-destructive; no silent correction or blocking ordinary authoring. Teacher can mark intentionally incorrect content or accept a proposed correction through explicit reversible shared mutation. |
| INV-NEW-070 | E5 core authoring, supported formula/equation processing, validation, preview/save/restore and output work offline | OWNER-APPROVED release-one invariant | E5, Persistence, E6 if used, PDF & Print | Unified Register §8.0-D and K.2–K.3. Essential knowledge/reference data is local and versioned. Network is optional for feedback/update checks only; no mandatory renewal or network-dependent runtime. |
| INV-NEW-071 | E5 L1/L2/L3 boundaries are owner-approved: L1 minimum integrated foundation, L2 all F1–F4 release-one capability, L3 maturity and separate extensions | OWNER-APPROVED 2026-11-29 | E5 | Unified Register §8.0-K. L1: canonical typed source, coherent authoring, supported formulas/equations, local deterministic validation, shared mutation/save/restore/offline/output contracts. L2: every approved F1–F4 workflow across Grades 1–9 and selected track/edition/year, all mandatory integrations, curriculum coverage, CI/device/PDF/print evidence. No release-one function may be deferred to L3. L3 hardens scale/reliability/compatibility/validation/output; specialized tools remain L3-A only with separate approval. |
| INV-NEW-072 | E5 mandatory and conditional dependencies are explicitly classified | OWNER-APPROVED release-one dependency baseline | E5, E1–E7, Core, CH, Persistence, PDF & Print | Unified Register §8.0-H/K. Mandatory: C1–C4, Flutter/Dart host, E2, E7, Document Core, CH, Persistence, PDF & Print and curriculum context/local knowledge. E1 is required for final visual/layout acceptance but may proceed in parallel and is not a chemistry-semantic blocker. E3/E6 are conditional, not release-one blockers unless an approved use case needs them. Feedback/F5 is optional. WebView and chemistry packages/renderers are not approved dependencies. |
| INV-NEW-073 | E5 technology selection is a bounded evidence gate; no renderer, chemistry package or WebView is selected | APPROVED technology-selection discipline; no dependency adoption | E5, Flutter/Dart, PDF & Print | PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md. Retain flutter_math_fork as incumbent baseline; compare val_latex_flutter as pure-Dart chemistry/RTL challenger and flutter_tex Math2SVG separately. Build shared corpus, inspect license/dependency tree/SDK, offline assets, source round-trip, Android release performance/memory/APK, PDF output and recovery. If a native candidate passes, close E5 WebView evaluation as not required; if not, isolate a WebView PoC to the exact failed requirement. No adoption before measured evidence. |
| INV-NEW-074 | E5 acceptance suites are approved specifications, not test execution evidence | OWNER-APPROVED test specification | E5 | Unified Register §8.0 C1–C4 and integration. C1-T01…T15; C2-T01…T17; C3-T01…T20; C4 suite; E5-I01…I20. Performance thresholds/reference devices remain open where not baselined. No test is authored/executed/passed merely because expected outcomes are approved. |
| INV-NEW-075 | Historical E5 C1–C6, old L1/L2/L3, technology and dependency statements are explicitly superseded | OWNER-APPROVED conflict-resolution rule 2026-11-30 | E5 | Unified Register §8.0 authority rule and §8.14.9. Preserve old decisions/test IDs/evidence for provenance, visibly mark HISTORICAL—SUPERSEDED—NOT CURRENTLY APPROVED where conflicting. Retain only requirements explicitly mapped to C1–C4 and non-conflicting with current owner decisions. Do not use old material to reopen current scope. |

### E5 reconciliation notes

1. The current build repository's §8.0 is the controlling E5 authority. Legacy C1–C6 and older E5 level allocations are superseded where they conflict.
2. E5 C1–C4 and F1–F4 specifications and replacement maturity boundaries are owner-approved. Their audit closure and approved test specifications do not imply implementation, CI, Android/device, PDF or print success.
3. The current research note still contains a historical tail reference to Phase 2.5 and a monetization-ready architecture gate. Those phrases are superseded by the current project decision abolishing Phase 2.5 and by the current four-phase roadmap. Retain the underlying technology-evaluation work only at its current Phase 2 gate; do not resurrect a Phase 2.5 or monetization-ready gate.
4. The earlier WebView restriction remains: if WebView is ever required, it is confined to math/chemistry specialist editors. Current E5 technology research does not approve WebView as a dependency and requires native candidates to be evaluated first.
5. Curriculum source discovery is not the same as validated curriculum coverage. Complete F4 coverage requires named textbook editions, track/year applicability, local knowledge provenance and test evidence; unsupported content remains authorable as text.

### R2 progress after batch 4

- Extracted the owner-approved C1–C4/F1–F4 redesign, detailed component responsibilities, acceptance suite identifiers and replacement maturity boundaries.
- Confirmed E5 release-one curriculum scope (Grades 1–9), offline-first requirements, advisory validation and conditional E3/E6 dependencies.
- Reconciled the technology gate: no chemistry package, renderer or WebView dependency is selected; candidate evaluation remains bounded and evidence-driven.
- Remaining R2 work: inspect E1–E4 and E7 current owner specifications/test traceability, verify E6/CH/Persistence/Page Flow/PDF source-specific carry-forwards against their detailed registers, and perform the final cross-repository item-by-item disposition.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 64% — IN PROGRESS.**  
`█████████████░░░░░░░` 64%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 49% — IN PROGRESS.**  
`██████████░░░░░░░░░░` 49%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2 closure.

## 13.20 R2 — E1–E4 approved engine baselines and geometry acceptance specification batch 5 (2026-12-02)

### Verified source references

| Source ID | Repository / ref | File | Blob SHA | Scope |
|---|---|---|---|---|
| SRC-NEW-025 | Build / phase-2-engine-map | Unified Register §§4–7 | fad9d8e21d58418df06087683ca045885ad5de95 | Current E1–E4 functional baselines, level criteria and owner dispositions |
| SRC-NEW-026 | Build / phase-2-engine-map | UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md §§1–8 | 3ef5f08b08daba553895f27c36a8a0a2c2318fa0 | Current E1–E6 source research and cross-engine findings |
| SRC-NEW-027 | Build / phase-2-engine-map | PHASE-2_GEOMETRY_ENGINE_RESEARCH.md | bfa18454a2c335d6ff5effaffcf095076aed4ac4 | E4 owner-approved dynamic 2D scope and full L1/L2/L3 acceptance specification |
| SRC-NEW-028 | Build / phase-2-engine-map | PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md | f1ebf3123fb4b51d9fd27a76b2818775211bbf03 | Future compatibility and extension constraints for E1–E3 |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-076 | E1–E4 current three-level specification baselines are READY and must not be reopened without material contradictory evidence | OWNER-REVIEWED/APPROVED baseline; audit READY, production work/evidence separate | E1–E4 | Unified Register §§3–7. E1, E2 and E3 owner-reviewed approved baselines; E4 owner-approved three-level specification. Preserve existing specifications. READY is not production completion, test pass or device/PDF/print acceptance. |
| INV-NEW-077 | E1 owns finite page workspace, page-space coordinates, camera, hit-testing, generic selection/move/resize, gesture arbitration and scene rendering | APPROVED engine responsibility and level baseline | E1 | Unified Register §4, UPDATED research and owner-approved branch-only E1 sources SRC-NEW-111/112/116. The dedicated workspace/camera requirements refine this existing E1 responsibility; Camera/viewport state is transient and never mutates canonical page geometry. E1 hosts peer content but does not own E2–E7 semantics, Core acceptance, persistence, history or PDF. |
| INV-NEW-078 | E1 L1/L2/L3 maturity boundary | APPROVED baseline; implementation timing follows Phase 2 roadmap | E1 | Unified Register §4. L1 minimum integrated finite page/camera/coordinate/interaction/rendering/multi-page presentation; L2 multi-select/marquee/handles/alignment/snapping/guides/z-order/lock/camera bounds/culling/cache invalidation/accessibility/renderer separation; L3 lasso, rotation, advanced group transforms, spatial indexing, large-scene optimization and advanced interaction modes. L3 is Phase 3; no generic plugin framework. |
| INV-NEW-079 | E2 owns editable text source, paragraph/run direction, shaping, typography, caret/selection and text measurement; E7 owns question semantics | APPROVED boundary and current baseline | E2, E7, E1, PDF & Print | Unified Register §5 and UPDATED research. E2 is not a page/canvas owner or question/mark owner. Canonical text source and run structure are separate from renderer/layout/selection state; E1 owns placement; Page Flow consumes measurement; PDF & Print owns output. |
| INV-NEW-080 | TextBlock + TextRun is the accepted conceptual direction for rich mixed-script text; concrete versioned payload remains a contract gate | APPROVED conceptual model; implementation/schema not approved | E2, Core, E1, Page Flow, PDF & Print | Future Compatibility Matrix §3.2 and Text research. Preserve Unicode, paragraph direction and run-level style; stable run/range anchoring; separate source from shaping/measurement/selection/output. Span enlargement must survive RTL/BiDi/wrapping/save/restore/PDF and is an approved deferred requirement with early Phase 3 implementation after E1/E2/E6/E7 contracts stabilize. |
| INV-NEW-081 | E2 L3 includes advanced range formatting, rich clipboard, typography/font management and long-document mixed-script maturity | SPECIFIED maturity capability; Phase 3, not first-release automatic scope expansion | E2 | Future Compatibility Matrix §3.2 and E2 baseline. Formatting is range/run-based; rich clipboard needs source-preserving paste/sanitization/fallback; font references/fallback must be licensed and renderer-independent; long-document optimization is measured. Do not treat candidate package mentions as dependency approval. |
| INV-NEW-082 | E3 owns typed mathematical expression and matrix semantics; CAS remains replaceable and technology selection deferred | APPROVED engine boundary and baseline; CAS decision OPEN/deferred | E3, E2, E1, E7, Core, PDF & Print | Unified Register §6 and UPDATED research. E3 owns parsing/AST, symbolic operations, matrix dimensions/cells/operations, math measurement/render data; E2 owns surrounding prose; E1 placement; E7 question structure; Core admission; PDF output. Canonical math source must not be TeX/HTML/WebView markup or screenshot. |
| INV-NEW-083 | E3 current scope includes approved algebraic and matrix operations; calculus is explicitly deferred | APPROVED current-scope boundary | E3 | Unified Register §6 and Future Compatibility Matrix §3.3. CAS replacement, advanced symbolic domains, advanced algebra/matrix algorithms and large-expression/matrix performance are maturity capabilities. Differentiation, integration and related calculus are not current acceptance scope and require a separate future decision. |
| INV-NEW-084 | WebView may be used only as a bounded specialist mathematics/chemistry editor surface; Flutter/Dart retains application/document authority | APPROVED architectural restriction; no package/editor selection implied | E3, E5, Flutter/Dart | Unified Register §6.6, E5 §8.0-E and project continuity decisions. WebView cannot own global app state, canonical data, persistence, other engines, Core acceptance or final PDF. Native alternatives remain eligible; no WebView dependency is approved until bounded evidence review. |
| INV-NEW-085 | DUPLICATE/REFINEMENT POINTER — E4 dynamic 2D Release-One scope is already defined by canonical record INV-NEW-014 | DUPLICATE OF INV-NEW-014 — retain unique source traceability, no independent feature | E4 | Geometry Research owner-approved scope and Unified Register §7.1–7.2. Retain as a source pointer for the same complete dynamic 2D educational geometry scope: dependency/recomputation, construction, constraints, measurement, transformations, vector rendering, interaction, snapping/alignment, layers/groups, validation and recovery. E4 owns geometric meaning; E1 owns page/canvas placement and gestures. INV-NEW-014 is the single canonical E4 scope and also records the pre-launch 3D boundary. |
| INV-NEW-086 | E4 L1 requires 16 criteria and 15 contract tests; L2 requires 18 criteria and 24 operational tests; L3 requires 13 maturity criteria and 13 tests | OWNER-APPROVED detailed specification; all evidence states remain specified unless separately proven | E4 | Geometry Research §§3–5. L1 covers canonical model, semantic types, identity/references, provenance, constraints, dependency graph, measurement, transforms, vector rendering, interaction, snapping, validation, layers/groups, cross-engine contract, 3D boundary and versioned testability. L2 covers all approved 2D primitive/construction/constraint/dynamic recompute/measurement/transform/render/interaction/snap/validation/layers/persistence/history/question/PDF/offline/accessibility workflows. L3 covers numerical/solver/dependency/performance/rendering/migration/recovery/diagnostics/regression/print and non-operational 3D readiness. Test specifications are not passed tests. |
| INV-NEW-087 | E4 3D scope is non-operational architecture foundation only before launch | OWNER-APPROVED boundary; operational 3D is post-launch/separately approved | E4 | Geometry Research §2 and Future Compatibility Matrix §3.4. Pre-launch L3 may define versioned 3D point/vector/primitive/solid/surface/transform interfaces and contract fixtures only. No 3D UI, renderer, camera interaction, construction, measurement or editing. Loci, theorem/proof automation, CAD, projective and non-Euclidean systems are excluded from current pre-launch scope. |
| INV-NEW-088 | E4 numerical, semantic and output invariants are shared across levels | OWNER-APPROVED engineering constraints | E4, E1, Core, CH, Persistence, PDF & Print | Geometry Research §§1–6. Canonical model coordinates independent of screen pixels/zoom/density; explicit units/angles; centralized dimension-aware tolerances; stable identity/references; deterministic recomputation; failure atomicity; E4 semantic ownership; no 3D execution. Vector output remains independent of viewport/selection chrome. |

### E1–E4 reconciliation notes

1. The current consolidated register marks E1–E4 specification baselines READY. Do not re-audit or edit their approved sections merely because this inventory is being completed; reopen only for material contradictory evidence or a new owner decision.
2. E1 Phase 2 minimum implementation is governed by the current roadmap and INV-OLD-091/INV-NEW-004; the broader E1 L2/L3 capability set is not a reason to expand Phase 2 implementation scope.
3. The TextBlock + TextRun direction is accepted conceptually; exact payload/API and migration remain open. The span-enlargement feature is not to be implemented before its Phase 3 gate.
4. E3 CAS is replaceability architecture, not a selected CAS package. Calculus is excluded from current scope. The WebView restriction permits only bounded math/chemistry specialist surfaces and does not approve WebView itself.
5. E4 specification is detailed and owner-approved, but its full dynamic 2D production capability belongs to Phase 3. No numeric performance threshold is invented; it must be measured and owner-approved before release acceptance.

### R2 progress after batch 5

- Cross-checked the current E1–E4 READY baselines against the updated engine research, future-compatibility matrix and detailed E4 acceptance specification.
- Captured the exact E4 L1/L2/L3 criteria/test counts and the non-operational 3D boundary.
- Recorded E2 TextBlock/TextRun, span-enlargement timing, E3 CAS/calculus boundary and the restricted WebView rule without upgrading candidate technologies to dependencies.
- Remaining R2 work: inspect E7 detailed audit/acceptance matrix and current Phase 3 roadmap package details; inspect any E1–E4 branch-specific evidence that materially changes scope; finish shared-system and cross-repository reconciliation; perform final duplicate/supersession/missing-item audit.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 72% — IN PROGRESS.**  
`██████████████░░░░░░` 72%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 53% — IN PROGRESS.**  
`███████████░░░░░░░░░` 53%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2 closure.

## 13.21 R2 — Current Phase 3 roadmap, Source 01/02/03 and License Center reconciliation batch 6 (2026-12-02)

### Source reference

| Source ID | Repository / ref | File | Blob SHA | Scope |
|---|---|---|---|---|
| SRC-NEW-029 | Build / phase-2-engine-map | PHASE-3_EXECUTION_ROADMAP.md | 2a0729819c912e8411d0473b2c5a0de59b67e438 | Current consolidated Phase 3 work packages, legacy parity, teacher requests, YouTube Sources 01/02/03 and License Center; current phase gates reconciled in Round 45 |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-089 | Phase 3 remains a closed planning document; it is the functional implementation, legacy parity and teacher-workflow acceptance phase | APPROVED planning status; Phase 3 NOT OPENED | E1–E7, shared systems | Phase 3 roadmap §§1/9. Implementation must be incremental and dependency-driven; native Flutter work proceeds as contracts stabilize, Math/Chemistry specialist work only after E3/E5 contracts and gates. The current four-phase project model controls: Phase 2 closure precedes Phase 3; Phase 2.5 is abolished; Phase 4 remains the later integration phase. Do not obey the roadmap's stale Phase 2.5 or monetization-ready gate language. |
| INV-NEW-090 | Level 2 legacy parity is a Phase 3 workstream with feature-level traceability and evidence | APPROVED planning scope; P3 | E1–E7 and shared systems | Phase 3 roadmap §2. Each legacy feature traces evidence → Level 1 architectural review → implementation/equivalent → acceptance. Preserve behavior/data/relationships/assets; verify save/reopen, persistence, pagination, preview/PDF/print, integration/regression. UI presence alone is not parity. Do not repeat Level 1 unless new material architecture findings arise. |
| INV-NEW-091 | The three teacher-requested features are early Phase 3 work packages after E1/E2/E6/E7 contracts stabilize | APPROVED timing and scope; P2 architecture preparation → early P3 implementation | E1, E2, E6, E7, Core, CH, Persistence, Page Flow, PDF & Print | Phase 3 roadmap §3, current continuity decisions, and owner-approved branch-only E1 scope/interaction sources SRC-NEW-111/112/113; SRC-NEW-114 is a documentation-only companion. (1) Dedicated image-edit mode inside a question: resize/reposition, confirm/exit, return to text mode, lock against accidental movement; E6 pixel operations remain allowlisted. (2) Move/swap complete question entities preserving text, formatting, assets, math, chemistry, geometry, child parts, options, marks, answer keys and relationships; update canonical numbering/score references/totals. (3) Independently enlarge selected character/span while preserving RTL/BiDi, mixed content, wrapping, selection, persistence and output. All have P2 contracts and separate P3 acceptance. The Workspace entry action and fixed outer-page boundary are separately recorded in INV-NEW-153; question reorder remains in Question Management, not on the workspace canvas. |
| INV-NEW-092 | Source 01 contains eight Phase 3 implementation packages | APPROVED roadmap scope; P2 architectural preparation → P3 implementation | E7, E3, E4, E5, E1, PDF & Print | Phase 3 roadmap §4. Question Builder; RTL Math Editor; Matrix Generator; approved C1–C4/F1–F4 Chemistry Editor; Geometry Canvas coordinated with E1; Multi-Version Exams with answer-key/relationship integrity; Header & Layout integrated with protected template only; A4 PDF Export & Print. Each package needs owner, dependencies, acceptance criteria and evidence. |
| INV-NEW-093 | Source 02 table editor is a structured editable object with row/column/cell operations and rich formatting | APPROVED Phase 3 planning scope; P2 contracts → P3 implementation | E1, E2, E7, Command & History, Persistence, PDF & Print | Phase 3 roadmap §§10.1/10.5. Create row/column count; add/remove; select a specific column; insert before; delete; copy complete structured column; replace target column; explicit cell confirm/cancel; borders/color/thickness, rounded corners, background, font family/size/weight/color, alignment, spacing/padding and relative insertion. Numeric aggregation remains unapproved until exact semantics are confirmed. Preserve RTL, editability, save/reopen, pagination and output. |
| INV-NEW-094 | Shared edit-pencil confirmation is universal across every question type | APPROVED interaction requirement; early P3 after E1/E2/E7 interaction contracts | E1, E2, E7, E6 where applicable | Phase 3 roadmap §§10.2/10.6. Single tap selects only; selection reveals pencil/edit affordance; explicit press enters edit mode. Applies to text, images, tables and question objects, not only matching questions. Content-specific controls remain specialized. |
| INV-NEW-095 | Matching-question («صل») authoring workflow is a Phase 3 work package within E7/table integration | APPROVED planning scope; detailed controls validated against source and later reference | E7, E1, E2, PDF & Print | Phase 3 roadmap §10.6. Build question/header, insert two-column matching table, configure rows/columns (video example: 2 columns × 5 rows), add rows from bottom control; add/insert/delete content relative to surrounding content; preserve common edit-pencil flow, table formatting, save/reopen, RTL, preview/PDF/print. Do not infer undocumented capabilities from icons; ambiguous “صل” details remain gated on later reference. |
| INV-NEW-096 | Source 03 common editor/page controls include insertion, page navigation, display zoom, PDF/share/print and page settings | APPROVED planning scope subject to protected-template constraints and exact UI confirmation | E1, E2, E7, PDF & Print, platform adapters | Phase 3 roadmap §10.7. Distinguish new independent question from paragraph/element insertion; relative insertion; page button/swipe navigation; display scale distinct from document dimensions; editor/preview zoom; PDF page selection/open-in-app/print/share; page settings for header/question box/seat number/decorative elements/ruling. Settings in source apply to all pages. Each item needs acceptance and protected-template compatibility review. |
| INV-NEW-097 | Earlier Source 02 first-screen requirement (PDF filename only) is superseded by owner-confirmed Test/Exam creation workflow | HISTORICAL / SUPERSEDED | E7, Core, Persistence | Phase 3 roadmap §10.3 conflicts with owner-confirmed current create flow in Unified Register §10.1 (INV-NEW-024). Current controlling requirement is Test/Exam → grade → grade-filtered subject → period → unique name, with editable project and PDF as separate deliverables. Do not require only a PDF filename or omit structured metadata. |
| INV-NEW-098 | Source 03 header/background/display-setting requests do not override the protected template | APPROVED protected-template constraint; specific setting behavior needs explicit scope reconciliation | E1, E7, PDF & Print | Phase 3 roadmap §§4/6/10.7 and current Requirements v1.2/template owner decisions. Header & Layout means integration only; no geometry/font/color/typography/placement/background/score-grid changes without explicit owner authorization. Editable text fields or page-wide decorations must be reconciled against the latest protected-template specification before implementation; the source video alone is not authorization. |
| INV-NEW-099 | Issue #22 grading fields and multi-page total remain one coupled package held for the first owner-notified handset build | OWNER-APPROVED trigger; implementation explicitly deferred | E7, Page Flow, Core, Persistence, PDF & Print | Phase 3 roadmap §6 and current owner trigger. One-page exams remain unchanged; multi-page final Q14/Q21 slot becomes total; penultimate cell says «المجموع»; exact accompanying Arabic label remains undecided. Do not advance, split or include in an earlier build before explicit owner notice. |
| INV-NEW-100 | License Center is a Phase 3 commercialization work package; paid launch is readiness-driven, not a fixed-date task | APPROVED product direction; fixed 7–10-day estimate is superseded | Shared Entitlements, admin web dashboard, API/database, Flutter integration, Release Control | Phase 3 roadmap §11 and ADR-001/owner amendment. Admin-issued Trial; permanent Base; optional monthly/annual Pro; central entitlements; device caps/transfer/revocation; manual payment confirmation; Arabic RTL mobile-first web dashboard; signed certificates/Android Keystore; offline grace and data protection. Initial no-cost pilot stack is a target subject to quotas/availability. Do not use the older 7–10 working-day estimate as a commitment; paid launch requires all licensing/security/privacy/device/parity/teacher acceptance and explicit owner activation. |
| INV-NEW-101 | Phase 3 implementation is not opened by roadmap consolidation or inventory work | APPROVED phase-control rule | All work packages | Phase 3 roadmap §§1/9 and current project continuity. Roadmap can be updated as a closed planning artifact; implementation begins only when the owner explicitly opens Phase 3 and current entry gates are satisfied. No work is authorized by inventory classification. |

### Phase 3 roadmap conflict and scope reconciliation

1. The current roadmap still contains older Phase 2.5 and monetization-ready checkpoint language in §§1/6/10.4. The current project decision abolishing Phase 2.5 and the current four-phase model supersede those references. Keep substantive technical safeguards only where they map to Phase 2 or Phase 3 current gates; do not recreate Phase 2.5.
2. The old roadmap's "first screen requires only PDF filename" requirement is superseded by the owner-confirmed Test/Exam creation workflow in the current unified register.
3. The roadmap's 7–10 working-day License Center estimate is historical planning only. Later owner direction withdrew a fixed dashboard target and made paid launch readiness-driven.
4. Source 03 header/background/page-wide settings are subordinate to the protected template. Do not treat them as authority to redesign the header, grid, colors, geometry or background.
5. The three teacher-requested features and Issue #22 are distinct: the first three are early Phase 3 work after contracts stabilize; Issue #22 remains on its separate first-owner-notified handset-build trigger.
6. Phase 3's eight Source 01 packages are implementation work packages, not proof that Phase 3 is open or that every package has a frozen UI/technical design.

### R2 progress after batch 6

- Read the current consolidated Phase 3 roadmap and reconciled Source 01/02/03, teacher features, protected template, multi-page total and License Center.
- Identified and classified stale roadmap requirements: Phase 2.5/monetization-ready gate language, PDF-filename-only creation screen, fixed License Center estimate, and page/header settings that conflict with the protected template.
- Preserved the current owner-confirmed create flow, four-phase project structure, first-handset-build trigger and Phase 3 closed-planning status.
- Remaining R2 work: complete specialist system source review and current issue/PR/CI evidence check; cross-reference all INV-OLD and INV-NEW records to the 36 existing allocation records; final duplicate/supersession/omission/provenance audit; reconcile the inventory document's own progress and source-control summary.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 82% — IN PROGRESS.**  
`████████████████░░░░` 82%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 58% — IN PROGRESS.**  
`████████████░░░░░░░░` 58%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2/3 opening.

## 13.22 R2 — Current production-source evidence versus PoC and approved target requirements batch 7 (2026-12-02)

### Source reference

| Source ID | Repository / ref | File | Blob SHA | Evidence boundary |
|---|---|---|---|---|
| SRC-NEW-030 | Build / phase-2-engine-map | Unified Register §§4.8, 5.8, 6.8, 7.8, 8.8, 9.12, 13–15 | fad9d8e21d58418df06087683ca045885ad5de95 | Read-only production-source findings, PoC/test distinctions, current E7 source audit and explicit evidence limitations |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-102 | Current E1 production path has a fixed A4 Stack/Positioned scene and page tabs, not the approved generic page/canvas interaction engine | VERIFIED source gap; implementation under current Phase 2 E1 minimum and Phase 3 completion gates | E1, Core, CH, Persistence | Unified Register §4.8. Production has page-local x/y/width/height and raster capture; page count currently capped at three. No production camera pan/focal zoom, selection/hit-test, generic drag/move/resize, gesture arbitration, multi-select, snap/guides, lock/z-order, culling or accessibility path was evidenced. Standalone tools and canvas PoCs are not integrated production E1. |
| INV-NEW-103 | Current E2 production text is a single-string RTL question editor with whole-question formatting, not a persisted rich TextBlock/TextRun engine | VERIFIED source gap; Phase 2 contract/evidence and Phase 3 production integration | E2, E1, E7, Page Flow, PDF & Print | Unified Register §5.8. Plain string, hard-coded RTL, whole-question font-size/bold/italic/alignment; no persisted paragraph direction, LTR exam content, run/range styles, inline formatting or explicit font resolution. Input line-height 1.55 versus render/measurement 1.45 is a source discrepancy not yet measured as a visual defect. Long questions are not fragmented; oversized questions are rejected. PDF is raster, not semantic text. |
| INV-NEW-104 | Current E3 has a standalone TeX tool and generic renderer branch but no integrated create/open/edit workflow or typed versioned math model | VERIFIED source gap; Phase 2 technology/contracts, Phase 3 production capability | E3, E2, E1, E7, Core, PDF & Print | Unified Register §6.8. flutter_math_fork preview/renderer and TeX source can be stored in generic ExamElement, but no production navigation/result path to the standalone tool was found; no typed expression/AST/matrix schema, inline/display/direction metadata, constrained measurement, or semantic/vector PDF adapter. PoC tests are authored source only and unexecuted. |
| INV-NEW-105 | Current E4 has a standalone four-shape drawing prototype and limited generic renderer, not the dynamic semantic geometry engine | VERIFIED source gap; Phase 2 contract/PoC and Phase 3 full dynamic 2D implementation | E4, E1, Core, CH, Persistence, PDF & Print | Unified Register §7.8. Standalone line/rectangle/circle/triangle drawing/move/resize and generic JSON payload; no integrated tool route, stable point/shape IDs, construction graph, constraints, measurements/units, robust predicates/intersections, semantic hit testing, dependency recompute or vector PDF output. PoC/test matrix is not executed production evidence. |
| INV-NEW-106 | Current E5 has isolated reactant/product editor and simple formula display, not the approved C1–C4/F1–F4 chemistry engine | VERIFIED source gap; Phase 2 technology/contract gates and Phase 3 implementation | E5, E2, E7, Core, CH, Persistence, PDF & Print | Unified Register §8.8.1–8.8.4. Standalone reaction editor returns opaque JSON; formulas remain strings; subscript/superscript are preview heuristics; production renderer concatenates raw formula strings into basic LTR Text. No integrated workflow, typed formula parser, charge/state semantics, equation validation/balancing, chemistry diagnostics or semantic PDF output. |
| INV-NEW-107 | Current E6 production asset behavior remains path-based and distributed; no production AssetId registry/resolver | VERIFIED source gap against accepted E6 contract; implementation remains Phase 3 | E6, Core, Persistence, CH, E1, E7, PDF & Print | Unified Register §9.12. Logo gallery copy is partially present; generic image/PDF background elements use paths; backup embeds path-keyed Base64. No stable AssetId, metadata catalog, general question/page image picker/camera flow, variants, reference graph, safe deletion/orphan reconciliation, 30-day retention service or complete restore-integrity implementation was evidenced. E6 spec closure does not mean production lifecycle exists. |
| INV-NEW-108 | Current E7 production model remains generic ExamElement/questionGroupId; approved typed question aggregate, multi-image sequence, grading and numbering are not implemented | VERIFIED source gap; E7 audit closed at specification level only | E7, E1–E6, Core, CH, Persistence, Page Flow, PDF & Print | Unified Register §§13–15. Current fixed text templates are not the 90+ open-ended library; generic page image elements are not question-owned ordered content blocks; no multiple-image question flow, no canonical question order, no typed parent/child/part model, no optional integer marks/totals or numbering policy. Existing add/edit/delete is partial; move/reorder/copy/duplicate is absent in inspected UI. |
| INV-NEW-109 | E7 has a confirmed side-label data-loss defect in question reconstruction and new-question creation; side labels are not proven canonical marks | CONFIRMED current-source defect; revalidate/fix under separately authorized implementation and acceptance gate | E7, Core, CH, Persistence | Unified Register §15.13.1–15.13.2. _logicalQuestions() reconstruction omits sideLabelRight/sideLabelLeft; new-question creation branch also omits both. This establishes loss of side-label strings, not necessarily loss of question marks. Legacy document grade is class/grade metadata; side labels are display fields. The current production model has no canonical question/part mark owner. |
| INV-NEW-110 | Current E7 reflow generates one segment per question and rejects an oversized question; three-page cap is an implementation constraint, not approved semantic policy | VERIFIED source gap; Page Flow/E7 implementation and acceptance later | E7, E2, E1, Page Flow, Core, PDF & Print | Unified Register §15.13.1. _buildQuestionSegments() returns segmentIndex 0/segmentCount 1; an oversized question throws an instruction to shorten/reduce font. Existing page loop may move whole questions but does not fragment a single logical question. Current three-page cap is not an approved E7 domain rule. |
| INV-NEW-111 | Existing PoC and authored tests must not be counted as production integration or passing evidence | APPROVED evidence discipline | E1–E7 and shared systems | Unified Register §§4.8–9.12/15.13. E1 canvas tests are standalone prototypes; E3/E4/E5 tools are not integrated with the production editor; E6 registry PoC is in-memory; E7 model PoC uses double marks and conflicts with integer-only approval. No current test execution is claimed by these source inspections. |
| INV-NEW-112 | Current raster PDF export and embedded project JSON prove visual export/recovery only, not semantic engine output | VERIFIED source boundary; PDF & Print technical system NOT READY/NOT ACCEPTED | PDF & Print, E1–E7, Core, Page Flow, E6 | Unified Register §§8.8, 9.12, 15.13.4. RepaintBoundary captures page PNG into A4 PDF and attaches editable project JSON/Base64 assets. It does not prove selectable text, semantic question ordering/marks, typed math/geometry/chemistry, vector output, stable accepted-snapshot mapping or physical print fidelity. |
| INV-NEW-113 | Generic serializer tests can preserve fields already present while editor reconstruction still loses them before save | VERIFIED evidence distinction | E7, Persistence, Core | Unified Register §15.13.9. Model round-trip tests preserve supplied segment metadata and side-label fields; they do not exercise lossy _logicalQuestions(), _buildQuestionSegments() or _edit() reconstruction. Authored tests do not invalidate a separate source-path loss defect. |

### Production-evidence reconciliation notes

1. These entries describe the inspected current production branch and are not new feature approvals. They are gap/evidence records against the already owner-approved target requirements.
2. E1–E7 target specifications remain as approved/closed in their respective audit records; the source gaps above do not reopen the bounded audits by themselves. They become implementation and verification obligations under the approved roadmap and separate execution gates.
3. A standalone tool page, generic renderer branch, model serialization test or PoC cannot be counted as an integrated user workflow. Production integration requires the main editor route, canonical typed source, shared mutation/admission lifecycle, persistence, save/reopen, offline and output acceptance.
4. Side-label loss is confirmed, but semantics are not equivalent to the approved integer-only mark model. Do not call it a grade-loss defect until a separate canonical grade source is established; current source says document-level grade is class metadata.
5. Current Page Flow supports a narrow whole-question reflow path only. No legal question fragmentation or continuation behavior is implied by legacy segment fields or test fixtures.
6. The production-source snapshot is static evidence; no tests, CI, APK, Android device, PDF or physical print run was executed by these audit entries.

### R2 progress after batch 7

- Captured the current production implementation baseline separately from approved target requirements for E1–E7 and PDF & Print.
- Distinguished standalone tools and PoC code from integrated production workflows.
- Recorded the confirmed E7 side-label data-loss defect without misclassifying side labels as canonical marks.
- Reconciled current generic model, three-page cap, whole-question-only reflow and raster PDF output with the approved target architecture.
- Remaining R2 work: verify the current issue/PR/CI references supporting the production evidence where material; complete the detailed E7 and shared-system requirement crosswalk; compare all INV-OLD items with current owner-approved build requirements; final duplicate/supersession/omission/provenance audit.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 90% — IN PROGRESS.**  
`██████████████████░░` 90%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 62% — IN PROGRESS.**  
`████████████░░░░░░░░` 62%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion or Phase 2/3 opening.

## 13.23 R2 — Live owner-evidence issues, G3 Bundle B decisions and implementation PR/CI status batch 8 (2026-12-02)

### Live GitHub source references

| Source ID | Repository / ref | Record | Live evidence |
|---|---|---|---|
| SRC-NEW-031 | Build / GitHub Issues #4–#16 | 13 owner-evidence requests (OER-DC, E1–E7, CH, Persistence, Page Flow, PDF & Print, Project Owner) | Created 2026-11-30; all OPEN; no named assignees or due dates; comments inspected |
| SRC-NEW-032 | Build / GitHub Issues #17–#20 | G3 technical clarification and owner-policy issues | Created 2026-12-01; all remain OPEN; comments inspected |
| SRC-NEW-033 | Build / PR #1 and PR #3 | Grade-entry/multi-page total and grade capsule layout | Both merged into main 2026-11-26; CI runs #45679633373 and #45846242134 completed successfully |
| SRC-NEW-034 | Build / PR #2 | E1 grade-grid 12-requirement correction and whole-question pagination | OPEN / DRAFT; 172 commits, 20 files; base feature/e1-minimum-core; no workflow run found for current head 1b16ea901506bfaf7c35c567cef6df52904bac42 |
| SRC-NEW-035 | Build / PR #21 | Isolate root Flutter analysis from E5 PoC | OPEN / DRAFT; current head ed39dd40cca569f63c9ff960de8bff264747ef26; CI run #46708147175 passed |
| SRC-NEW-036 | Build / PR #22 | Exceptional bounded Document Core prerequisite for G3 | OPEN / DRAFT; docs-only initial scope (one file, 93 additions); no workflow run found for current head 2d8031babb045acb15ce58fdf50975f7f4a4eba8 |

### Additional canonical inventory items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-114 | The 13 owner-evidence requests OER-DC-01, OER-E1…E7, OER-CH-01, OER-PER-01, OER-PF-01, OER-PDF-01 and OER-PO-01 were actually issued as Issues #4–#16 | ISSUED 2026-11-30; OPEN/AWAITING RESPONSE; no evidence received established | Document Core, E1–E7, CH, Persistence, Page Flow, PDF & Print, Project Owner | Live issue metadata and bodies. All 13 remain open and unassigned. Issues #5–#11 have Project Owner supplemental comments requesting engine-owned inverse/replay declarations; Issue #16 asks for one accountable responding delegate per engine. No comments constitute submitted technical evidence or approval. This supersedes the stale “PREPARED — NOT ISSUED” statement in older Core planning material. |
| INV-NEW-115 | DUPLICATE APPROVAL/STATUS PROVENANCE POINTER — Bundle B policy is canonically defined in INV-NEW-008 | DUPLICATE OF INV-NEW-008 — approval evidence only; not a second policy | Command & History, Persistence, Document Core | Owner comments on Issues #19 and #20, Round 42. The Project Owner's approval of the complete Bundle B policy package and interruption matrix is provenance for INV-NEW-008. Issue #19 remains open for CH/Persistence technical evidence; Issue #20's owner-policy question is resolved but the issue remains open for technical reconciliation. Keep this ID for chronology and source traceability; do not count it as a separate policy. |
| INV-NEW-116 | Issues #19/#20 are not awaiting the owner policy decision anymore; they remain open only for technical reconciliation/evidence | OWNER POLICY RESOLVED; technical gates BLK-CH-G3-01/02 OPEN | CH, Persistence, Core | Issue #19 owner comment approves Bundle B and lists remaining CH/Persistence lifecycle, inbox dedupe, ack/cursor and revision-gap evidence. Issue #20 owner comment explicitly resolves policy, but states session-reset safety, uncommitted-work protection, durable delivery and crash recovery are not proven. Branch-only G3 sources SRC-NEW-119/120/121/122 map the editor, new-exam, backup-restore and legacy-import direct-save ingress paths (PDF import inherits editor save); BLK-CH-G3-01…05 remain OPEN. Separate branch Run #932 on commit bc913af4d227787ac91bf06e9332c1d7f7f74313 passed 89 tests and uploaded a Release APK, but does not close G3 or apply to phase-2-engine-map. Current phase-2-engine-map Run #1265 (SRC-NEW-124) fails at Analyze; tests/build were skipped. Do not create duplicate policy issues or mark G3 closed. |
| INV-NEW-117 | OER supplemental inverse/replay declarations and delegate routing are outstanding | OPEN / AWAITING ENGINE OWNER/DELEGATE RESPONSE | E1–E7, CH | Owner comments on Issues #5–#11 request operation boundaries, canonical vs transient state, exact Undo inverse, deterministic Redo replay, stable identity, recomputation, compound action and unavailable-resource behavior. Issue #16 records no CODEOWNERS/named delegates and asks the Project Owner to identify one accountable delegate per E1–E7. No response or due date is recorded; no implementation/tests authorized. |
| INV-NEW-118 | PR #1 grade-entry/multi-page-total implementation is merged and its exact CI run passed; handset-install/owner-notification trigger is not evidenced | MERGED 2026-11-26; CI PASS; handset acceptance UNKNOWN | E7, E1, Page Flow, Persistence, PDF & Print | PR #1 head/merge commit d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43. Run #45679633373 passed dependency resolution, Analyze, Test, Build APK and Upload APK. Merge is implementation evidence only; no repository evidence confirms the owner-designated handset installation or notification trigger. Preserve the current deferred-trigger rule; do not infer that the trigger fired. |
| INV-NEW-119 | PR #3 grade wording/fixed-total layout is merged and exact CI passed; its layout details require comparison with current Issue #22/v1.2 semantics | MERGED 2026-11-26; CI PASS; semantic equivalence still needs source-level reconciliation | E7, protected template, PDF & Print | PR #3 head ca6cf736925e4960113492889c98c0a2c6743a3f; merge commit a1ba40641e613c5533d28ab2fec94718613ccdf2. Run #45846242134 passed Analyze, Test, Build APK and Upload APK. PR description says final-page subtotal is in a fixed cell immediately right of overall-total cell; compare exact implementation with v1.2/Issue #22 before declaring equivalent. No handset-install evidence. |
| INV-NEW-120 | PR #2 is a draft E1/grid correction and whole-question pagination branch, not accepted implementation | OPEN / DRAFT; exact-head push Run ID #45824714280 passed dependency resolution, Analyze, 87-test suite, Android APK build and artifact upload; isolated SQLite close/reopen diagnostic also passed; PR remains unmerged and not handset-accepted (see INV-NEW-124) | E1, E7, Page Flow, Core, Persistence, PDF & Print | Head 1b16ea901506bfaf7c35c567cef6df52904bac42; base feature/e1-minimum-core at fb91be3670de059308895f881663fa6d9fd0a69e. It changes seven slots to maximum capacity, leaves unused slots blank, preserves unmatched legacy positional grades, integer-normalizes marks and moves a complete measured question to next page rather than splitting it. PR itself requires Analyze/Test/build, end-to-end page reflow/grid/save-reopen tests and Android visual verification. It remains draft/unmerged. |
| INV-NEW-121 | PR #21 current head has passing application-only analysis/tests/build, but remains draft/unmerged and does not upload APK | OPEN / DRAFT; CI PASS on current head | CI / release engineering | Head ed39dd40cca569f63c9ff960de8bff264747ef26; run #46708147175 passed dependency resolution, application-source analysis, test analysis, tests and Build APK. No Upload APK step exists in that workflow. The earlier note that the documentation follow-up had no run is superseded by this now-visible passing run. |
| INV-NEW-122 | PR #22 is an owner-authorized exceptional bounded Core/G3 unblock scope, still draft and not technically closed | OPEN / DRAFT; no CI run on PR #22 head; separate G3 branch CI is not PR-head evidence | Document Core, Persistence, CH | Head 2d8031babb045acb15ce58fdf50975f7f4a4eba8; base g3-closeout-work-2026-12-01; branch CI evidence SRC-NEW-121/122. One documentation file/93 additions in current PR; limited to minimum integrated Core admission/exact-candidate Persistence hand-off and producer-route/evidence requirements. A separate push Run #932 succeeded on g3-closeout-work-2026-12-01 commit bc913af4d227787ac91bf06e9332c1d7f7f74313 (89 tests, Release APK and artifact upload); it is not the PR #22 head and does not satisfy PR #22 CI. No main/default/protected reference changes; no CH production changes; Core and G3 remain OPEN/NOT MET until executable evidence passes. |
| INV-NEW-123 | A merged APK build is not proof that the owner-designated handset-install trigger for Issue #22 has occurred | APPROVED trigger-control invariant | E7, Release Control, project owner | PR #1/#3 CI confirms APK build and upload steps succeeded, but no owner notification, handset install record or device confirmation was found in the inspected PR/issue evidence. Keep the package deferred until the explicitly designated first owner-notified handset-install build is confirmed by the owner; do not infer confirmation from CI or merge. |

### Live issue/PR reconciliation notes

1. The 13 OER requests #4–#16 were created on 2026-11-30 and are live/open. The older Core matrix's PREPARED — NOT ISSUED status is stale and is corrected above. The requests remain unanswered; their creation and owner supplemental comments are not technical evidence.
2. Issues #17 and #18 remain open with no comments in the inspected thread; exact-candidate commit proof and Core receipt binding remain unresolved.
3. Issues #19 and #20 remain open, but the Project Owner's Round 42 Bundle B policy decision is approved in their comments. Keep them open only for technical reconciliation/evidence, not another owner policy request.
4. PR #1 and #3 are merged into main and have passing CI runs with APK build/upload. This does not prove handset installation, owner notification or acceptance of Issue #22's trigger.
5. PR #2 is a large draft branch based on feature/e1-minimum-core, not merged and has no CI run on its current head. Do not count its implementation as accepted.
6. PR #21 remains draft/unmerged, but its current head now has a passing CI run #46708147175. The workflow no longer uploads an APK.
7. PR #22 remains draft/unmerged and limited to a documented exceptional Core/G3 prerequisite. It does not authorize general Core/CH implementation or Phase 2 closure.
8. PR #3's “subtotal right of overall total” wording and PR #2's grade-grid display rules require exact comparison with current v1.2 and Issue #22; do not infer parity from titles or green CI.

### R2 progress after batch 8

- Corrected the stale OER issuance status using live GitHub issue metadata and comments.
- Verified the Project Owner's Bundle B approval in Issues #19/#20 and separated resolved policy from still-open technical blockers.
- Inspected PR #1/#2/#3/#21/#22 states, base/head refs and current-head workflow runs; distinguished merged code, draft code, CI pass and handset/output acceptance.
- Confirmed that APK build/upload success exists for PR #1/#3, but no evidence of the owner-designated handset installation/notification trigger was found.
- Remaining R2 work: reconcile the exact grade-grid diffs in PR #1/#2/#3 against v1.2/Issue #22; inspect current Core/CH/Persistence plan updates after Round 42; complete the item-by-item INV-OLD → INV-NEW disposition; final duplicate/supersession/omission/provenance audit.

**R1 progress: 96% — IN PROGRESS (legacy source extraction complete; final cross-repository reconciliation pending).**  
`███████████████████░` 96%

**R2 progress: 95% — IN PROGRESS.**  
`███████████████████░` 95%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 67% — IN PROGRESS.**  
`█████████████░░░░░░░` 67%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.



## 13.24 R1 — Live branch, feature-parity and diagnostic/E1 PR evidence refresh batch 9 (2026-12-02)

**Correction:** the inventory already contained R1 batch 5 and R2 batches 1–8 before the latest append. The duplicate batch-5 block has been replaced by this new evidence refresh. Earlier sections 13.12–13.23 remain unchanged; duplicate copies of INV-OLD-114–125 are not retained here.

### Live source and branch census

| Source ID | Repository / ref | Source | Snapshot | Evidence boundary |
|---|---|---|---|---|
| SRC-OLD-040 | Legacy / main | Recursive Git tree | Commit `c19c812240860829660ee26c32b1469bb970260c`; 62 blobs; not truncated | Main contains 10 docs, 20 lib files, 9 test files, 14 asset files and project/config files. |
| SRC-OLD-041 | Legacy / rebuild/feature-parity-audit | Recursive Git tree + parity document | Commit `7e94ede66545916d2e65cad24efe8141bec6ff1f`; 33 blobs; document SHA `fedd3d2fcd75fb8d72ca5467177ef5a6576f6135` | Reverse-engineered behavior with explicit source-versus-runtime evidence limits. |
| SRC-OLD-042 | Legacy / phase-2-engine-map | Recursive Git tree | Commit `27b93826711765e24bc46d777c784fb9f69f3b9f`; 84 blobs; not truncated | Engine research, Phase 2/3 maps, tests/fixtures and continuity sources. |
| SRC-OLD-043 | Legacy / feature/e1-minimum-core | Recursive Git tree + PR #29 | Commit `0ee86efa8e65c2b3dc03b82e57d2605eec83536f`; 67 blobs | E1 minimum implementation branch; draft/unmerged; no handset acceptance. |
| SRC-OLD-044 | Legacy / phase-2/native-flutter-test-starter-verify | PR #24 + Run #532 | Head `e282615785abcab664a15226419d1d388d8a1a8b`; Run ID `44791398754` | Exact head Analyze, Test, APK build and upload passed; PR remains draft/unmerged. |
| SRC-OLD-045 | Legacy / phase-2/production-bidi-wrap-reproduction | PR #25 + Run #583 | Head `bea8f7cc15ccb48d904c3723009518712811ccc8`; Run ID `44911292749` | Diagnostic workflow passed; fixture geometry is not handset/root-cause proof. |
| SRC-OLD-046 | Legacy / phase-2/textpainter-parity-isolation | PR #27 + Run #899 | Head `e18e3b5705ad9fb998c09bdc42d411698a00e87d`; Run ID `46249440483` | Latest head Analyze/Test/build passed; upload skipped; PR draft/unmerged. |
| SRC-OLD-047 | Legacy / diagnostic/letter-spacing-source-capture | PR #28 + Run #817 | Head `712a1d8cc81817abcfd5b5f457e49cd8ee4af680`; Run ID `45193839027` | Analyze/Test/build passed; artifact upload failed; no production source changed. |
| SRC-OLD-048 | Legacy / feature/e1-minimum-core | PR #29 + Run #881 | Head `0ee86efa8e65c2b3dc03b82e57d2605eec83536f`; Run ID `45322725304` | Analyze/Test/build passed; artifact upload failed; PR draft/unmerged. |
| SRC-OLD-049 | Legacy / main | Issue #22 | OPEN; updated 2026-11-21; no comments returned | Coupled grading/multi-page-total package and owner trigger remain unresolved; no handset installation/notification evidence. |

GitHub's live branches endpoint returned 35 branches. Recursive trees for main, Phase 2 research, feature parity and E1 minimum-core were complete and not truncated. This is not a line-by-line review of every file on every branch.

### Additional canonical evidence items

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-157 | E1 minimum-core implementation exists as a substantive draft branch, but is not an accepted or merged Phase 2 deliverable | IMPLEMENTATION EVIDENCE — DRAFT / UNMERGED; Analyze/Test/Build pass, artifact upload failure; handset acceptance absent | E1, Core, E2, Page Flow, Persistence, PDF & Print | PR #29 changes 17 files: viewport controller, page canvas, coordinate system, editor integration, document model, grade grid/template and tests. Current PR #29 head `0ee86efa8e65c2b3dc03b82e57d2605eec83536f` Run ID #45322725304 passed dependency resolution, Analyze, Test and Build APK; only Upload APK failed. PR remains draft/open/unmerged; handset acceptance absent. The PR itself lists physical Android checks and multi-selection, snapping, gesture arbitration, Undo/Redo, performance and broader device acceptance as pending. Not accepted E1 or Phase 2 closure. |
| INV-OLD-158 | TextPainter parity investigation has a later successful CI checkpoint on PR #27 current head | DIAGNOSTIC EVIDENCE — TESTS PASS; NO PRODUCTION FIX | E2, Test Infrastructure | PR #27 current head `e18e3b5705ad9fb998c09bdc42d411698a00e87d`, push Run ID #46249440483: Analyze/Test/Build pass; workflow has no artifact-upload step. PR remains draft/open/unmerged. It changes 26 files (tests, investigation docs/CSV, project registers and CI workflow); no `lib/` production source appears in its changed-file list. It is not a production repair or root-cause closure. |
| INV-OLD-159 | Native Flutter Text corpus and BiDi reproduction PRs have exact-head CI passes but incomplete acceptance | DIAGNOSTIC/POC EVIDENCE — PASSING CI, OPEN SCOPE | E2, Test Infrastructure, PDF & Print | PR #24 current head `e282615785abcab664a15226419d1d388d8a1a8b`, Run ID #44791398754 passed Analyze/Test/Build APK/Upload APK; its baseline 17 tests also passed in Run ID #44788583066, so all 34 authored tests have CI pass evidence. PR #25 current head `bea8f7cc15ccb48d904c3723009518712811ccc8`, Run ID #44911292749 passed, but its body says fixtures are reconstructed approximations and the test logs geometry rather than asserting correct punctuation placement. The 102-case matrix and physical Android IME/caret, visual BiDi, kashida, PDF shaping/extraction, preview parity and print gates remain open. Both remain draft/unmerged. |
| INV-OLD-160 | Diagnostic PR #28 current-head run has successful code validation but failed artifact upload only | DIAGNOSTIC EVIDENCE — ANALYZE/TEST/BUILD PASS; UPLOAD FAILURE | E2, Test Infrastructure | PR #28 current head `712a1d8cc81817abcfd5b5f457e49cd8ee4af680`, Run ID #45193839027: Analyze/Test/Build APK succeeded; Upload APK failed. Earlier Run #817 remains historical evidence; current head still has no artifact-upload acceptance. Overall workflow conclusion is failure, but this is not an Analyze/Test/build failure. PR #28 remains draft/unmerged and test-only. |
| INV-OLD-161 | Legacy feature-parity audit is source-based and carries explicit runtime-test limitations | APPROVED parity evidence method; P3 parity implementation/acceptance | E1–E7, shared systems, Persistence, PDF & Print | `FEATURE_PARITY_AUDIT.md` and legacy recovery README. The old app has no clean Android source project; the audit relies on APK reverse-engineering. Device behavior, image restoration, long-question overflow, full close/reopen recovery, PDF fidelity and physical print remain untested. Static decompilation/build success is not runtime acceptance. |
| INV-OLD-162 | Legacy question editor's 0–59 font spinner, twelve font assets, quick-insert templates and three text fields are concrete parity candidates, not permission to redistribute fonts or copy unsafe behavior | VERIFIED legacy UI/source behavior; P2 contracts/research, P3 parity after licensing/scope clearance | E2, E3, E7, Fonts, Persistence | Feature Parity Audit and recovery README. The spinner offers integers 0–59; question stores primary text plus two adjacent fields; toolbar includes bold/italic/alignment/font selection, math-symbol insertion at caret and quick-insert categories/templates. Twelve TTF assets exist, but licensing/redistribution is not cleared. Legacy password transformation/storage must not be copied. |
| INV-OLD-163 | Legacy document-management preferences and CRUD are distinct from exam-content semantics | VERIFIED legacy behavior; P3 parity, safe model/security replacement | E7, Core, Persistence, Application Settings | Feature Parity Audit HomeActivity. List/grid supports one-to-four columns; search across three metadata fields; create/rename/open/delete-with-confirmation and result count; UI accent color preference; password setup/change/recovery prompt. Do not convert app preferences into exam-document fields or copy weak password handling. |

### Current PR and issue status reconciliation

| Record | Live state | Exact evidence | Interpretation |
|---|---|---|---|
| PR #24 — native Text corpus | OPEN / DRAFT / UNMERGED | Run #532 passed all workflow steps on current head | Passing test starter only; 102-case matrix and device/PDF/print acceptance remain open. |
| PR #25 — BiDi reproduction | OPEN / DRAFT / UNMERGED | Run #583 passed all workflow steps on current head | Diagnostic fixture pass; not handset defect or global root-cause proof. |
| PR #27 — TextPainter parity | OPEN / DRAFT / UNMERGED | Run #899 Analyze/Test/Build pass; upload skipped | Current diagnostic suite green; no production files in changed-file list. |
| PR #28 — inherited letterSpacing | OPEN / DRAFT / UNMERGED | Run #817 Analyze/Test/Build pass; upload failed | Artifact-storage failure only; no production fix. |
| PR #29 — E1 minimum core | OPEN / DRAFT / UNMERGED | Run #881 Analyze/Test/Build pass; upload failed | Substantive implementation draft, not accepted; physical Android acceptance pending. |
| Issue #22 — grading and multi-page total | OPEN | Current issue body unchanged; no comments returned | Package and owner trigger remain deferred. CI build/upload or unrelated merge evidence does not prove the owner-designated handset install and notification trigger. |

### R1/R2 progress after batch 9

- Reconciled the legacy parity audit and recovery notes with the current feature-parity inventory, preserving source-versus-runtime evidence boundaries.
- Rechecked the 35-branch live list and complete trees for main, Phase 2 research, feature parity and E1 minimum-core.
- Rechecked exact-head CI and PR states for Text corpus, BiDi diagnostics, TextPainter diagnostics and E1 minimum-core. E1 has passing Analyze/Test/Build but failed artifact upload and remains unmerged/draft.
- Reconfirmed Issue #22 remains open and its trigger is not evidenced by issue comments or CI.
- Remaining: selected feature-branch diff review, complete INV-OLD → INV-NEW disposition against current build-repository records, and final duplicate/supersession/provenance/omission audit.

**R1 progress: 97% — IN PROGRESS (legacy sources and live evidence substantially covered; final cross-repository disposition pending).**  
`███████████████████░` 97%

**R2 progress: 95% — IN PROGRESS.**  
`███████████████████░` 95%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 68% — IN PROGRESS.**  
`██████████████░░░░░░░` 68%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.

## 13.25 R2 — Exact grade-grid PR crosswalk, source revalidation and CI/artifact correction batch 9 (2026-12-02)

### Verified source references

| Source ID | Repository / ref | File / evidence | Blob SHA / run | Scope |
|---|---|---|---|---|
| SRC-NEW-037 | Build / main | lib/widgets/exam_grade_grid.dart | 057fe8c511554326fb44ad7885405099eacad052 | Current merged grade-grid implementation |
| SRC-NEW-038 | Build / main | lib/widgets/exam_paper_template.dart | 9c011945b39ed1af07630b5381fbae467386dd35 | Current merged template, page totals, side-capsule projection and lower-strip labels |
| SRC-NEW-039 | Build / main | lib/features/editor/exam_editor_page.dart | f55f7d1c619ff615b962e69986304c176eeda1c8 | Current merged question creation/edit path and grade-field input |
| SRC-NEW-040 | Build / main | lib/features/editor/exam_management_pages.dart | fcd670e093640db457153a303d9e596bfcc621f0 | Current formatting page; no independent grade-field list; lower-strip labels editable |
| SRC-NEW-041 | Build / main | lib/features/editor/question_side_panels.dart | 4e93b0e38e7b2c4551908800b5927d9cf81ab7f7 | Current side-capsule rendering and logical-question aggregation |
| SRC-NEW-042 | Build / main | lib/models/exam_document.dart | 3f187ada91b1eeca2d02df80b0d4cf0d174358be | Current persisted model: legacy questionGrades list and string side-label fields |
| SRC-NEW-043 | Build / main | Grade-grid/side-panel/document tests | 3739628b584e5202902fece1c0984e91dd626c69; 30d64c1ee4d366acf7c7a722844b97d2e1415b1a; 6f87656449f154dee4cc7c12bb12fcad7d62a3fb | Existing unit-level evidence and coverage boundaries |
| SRC-NEW-044 | Build / PR #2 head | Grade grid, template, editor and settings source | 788081a4e07ff5342a4d3fbc4711ac89d3b4cdc8; a6a351ace3c06efcb48bc38c37b51f84809284b4; 381bf30c27bf0535865506f5610f1bb8e2c57ae9; 4240690ef63243989245678c528b486cc4e7431f | Unmerged alternative implementation, stable-ID mapping, integer filter and legacy migration |
| SRC-NEW-045 | Build / PR #2 head | docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md | 274399d4c939f25b643c259b48ad95737973e5b8 | Owner-attributed 12-item acceptance matrix and six-row physical-capacity clarification |
| SRC-NEW-046 | Build / PR #2 exact head | Push CI Run #198 / Run ID 45824714280; jobs verify and isolated-sqlite-diagnostic | Head 1b16ea901506bfaf7c35c567cef6df52904bac42 | Exact-head Analyze/Test/Release APK/Artifact and SQLite close/reopen evidence |
| SRC-OLD-050 | Legacy / main | Live Issue #22 | OPEN; updated 2026-11-21; zero comments returned | Original package body still specifies grade inputs in the formatting page, the one-page no-change rule, final-page replacement rule and deferred owner unlock/handset trigger |

### Canonical findings from the PR crosswalk

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-124 | PR #2 exact head has a successful full CI run and an uploaded Release APK Artifact | IMPLEMENTATION/CI EVIDENCE — DRAFT BRANCH; not merged or handset-accepted | E1, E7, Page Flow, Persistence, Release Control | Run #45824714280 is a push run on the exact PR #2 head 1b16ea901506bfaf7c35c567cef6df52904bac42. The verify job passed dependency resolution, Analyze, 87 tests, Release APK build and artifact upload; the isolated SQLite close/reopen diagnostic also passed. Artifact exam-editor-pro-release-apk, ID 15120846210, 33,811,461 bytes, SHA-256 7c0e43c6fff6663017dce7a8481c703107005fe1fa82f84bd138366a277e3a1e, created 2026-11-26 13:10 UTC, expires 2026-12-10. This corrects the stale no-current-head-CI statement in INV-NEW-120 and the earlier no-artifact checkpoint. It does not establish PR merge, physical handset install, owner notification or Issue #22 trigger acceptance. |
| INV-NEW-125 | Current main grade-grid indexing assumes seven questions per preceding page and cannot correctly represent variable page-flow ordinals | VERIFIED CURRENT-MAIN SOURCE MISMATCH against approved dynamic pagination requirements | E1, E7, Page Flow, PDF & Print | Main ExamGradeGridLayout.labelsForPage derives first ordinal as (pageNumber - 1) * 7 + 1; valuesForPage derives the grade offset the same way. Actual Page Flow can end a page early based on measured height, and the 12-item owner-attributed matrix explicitly requires a page ending at question five to continue with question six. With five questions on page 1, page 2's current main grid starts at ordinal eight and reads grade labels from offset seven, so questions six/seven are skipped or misaligned. Main tests cover fixed 7/13/20-style distributions but do not cover the real 5→6 grid mapping. PR #2 instead supplies actual page questionOrdinals, questionIds and allQuestionIds, avoiding fixed-page arithmetic. |
| INV-NEW-126 | Current main treats sideLabelLeft free-form display text as the grade source; it is not a typed canonical Question/Part mark | VERIFIED CURRENT-MAIN SOURCE / ACCEPTED-ARCHITECTURE MISMATCH; remediation not authorized here | E7, Document Core, Persistence, Page Flow | Main ExamPaperTemplate derives capsuleGradeLabels from logicalQuestions.sideLabelLeft and passes them as the non-null questionGradeLabels source to valuesForPage. Main QuestionEditorPage uses a plain TextField for the left-side value with no digits-only formatter; formatGradeLabel returns nonnumeric text unchanged, while total parsing only recognizes a leading integer. Therefore text/fractional strings can be saved/displayed instead of being rejected. The current Unified Register §§13/14.1 requires optional integer-only marks owned canonically by Question/Part; legacy sideLabelLeft is a compatibility/display field pending explicit mapping, not the final source of truth. PR #2 adds a digits-only formatter but still stores the value as a string in sideLabelLeft; it is an improvement, not the final typed-mark contract. |
| INV-NEW-127 | Current main loses a grade entered while creating a new question | VERIFIED CURRENT-MAIN CODE-PATH DEFECT; regression test not found in inspected main test set | E7, Document Core, Persistence | Main _add('question') creates an unpersisted placeholder and calls _edit(element). After the editor returns, the placeholder is not in _logicalQuestions(), so _edit takes its !inserted branch. That branch creates the new ExamElement without assigning sideLabelLeft from result.sideLabelLeft; the entered grade is therefore dropped on new-question creation. The existing-question edit branch does assign it. PR #2's current branch includes sideLabelLeft from result.sideLabelLeft in the new-question branch, and its integration/acceptance suite exercises question creation and mark preservation. The current main grade-grid and side-panel tests do not cover this new-question mark path. |
| INV-NEW-128 | Current main does not perform the legacy positional questionGrades → stable question-ID migration used by PR #2 | VERIFIED CURRENT-MAIN GAP against current Document Core grade-integrity requirements | E7, Document Core, Persistence | Main model still deserializes ExamSheetSettings.questionGrades, but main formatting-page save retains the existing list unchanged and main template always supplies a non-null questionGradeLabels list derived from side capsules; valuesForPage then uses that list rather than the legacy positional list. No _migrateLegacyQuestionGrades path is present in inspected current-main editor source. PR #2 contains _migrateLegacyQuestionGrades(), builds a questionGradesById map, preserves unmatched legacy entries and includes a SQLite close/reopen migration test. The PR #2 branch remains unmerged; its migration evidence does not apply to main. |
| INV-NEW-129 | Current main's final-page grid reserves six question slots unconditionally; PR #2 preserves actual questions and only places a local subtotal when a slot is available | VERIFIED IMPLEMENTATION DIVERGENCE; main behavior conflicts with no-question-displacement rule | E1, E7, Page Flow, PDF & Print | Main labelsForPage uses questionSlots = finalMultiPage ? 6 : 7, and main valuesForPage likewise processes only six final-page question grades. If seven actual questions are present on the final page, the seventh ordinal/grade is omitted from the local grid and the page subtotal excludes it, even though the whole-exam total is derived from all labels. PR #2 passes the actual question ordinal/ID lists; on the final page it inserts «المجموع» only when fewer than seven actual question IDs exist, otherwise preserves all seven questions and omits the local subtotal rather than displacing a question. This matches the 12-item matrix's no-displacement rule. The owner's 2026-11-26 six-physical-row clarification defines six as normal template capacity and a seventh as exceptional/manual; it does not authorize an aggregate label to replace a real question. |
| INV-NEW-130 | PR #2 is a materially stronger grade-grid candidate than current main for dynamic pages, stable IDs and legacy migration, but is not the canonical final architecture | DRAFT / UNMERGED implementation candidate; partial alignment with current E7/Core target | E1, E7, Document Core, Persistence, Page Flow | PR #2 supplies actual per-page ordinals/IDs; derives page and exam totals from explicit ID sets (excluding stale/deleted IDs); uses a digits-only grade input; preserves grade on new-question creation; migrates legacy questionGrades to question IDs; tests variable page flow, reorder/delete, multi-segment questions and SQLite reopen. However, its mark map is still derived from string sideLabelLeft, not a typed canonical Question/Part mark property required by current Unified Register §§13/14.1. It also moves grade entry into the question editor rather than the formatting-page field location still written in Issue #22. Treat it as a candidate branch, not an accepted implementation or frozen schema. |
| INV-NEW-131 | PR #1 → PR #3 changed the grade-entry UI and template-side behavior; current main no longer contains PR #1's formatting-page grade fields | VERIFIED MERGE-SEQUENCE CHANGE; requirements reconciliation OPEN | E7, protected template, PDF & Print | At PR #1 merge commit d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43, exam_management_pages.dart blob 15394619f219e26c59a359277d295cfe2a081f89 contains one digits-only grade field per actual question in the formatting page and persists them in questionGrades. At PR #3 head/merge commit ca6cf736925e4960113492889c98c0a2c6743a3f / a1ba40641e613c5533d28ab2fec94718613ccdf2, the same file blob fcd670e093640db457153a303d9e596bfcc621f0 no longer contains gradeFields; grade input instead resides in the question editor's left side-label field and is rendered in the side capsule. Issue #22's live body still says grade inputs are in the formatting page. The 12-item matrix later changes/clarifies acceptance but does not explicitly document this UI relocation; retain as an unresolved requirements/interface conflict. |
| INV-NEW-132 | PR #3 populates previously handwritten/blank template regions with visible side labels and grade capsules | VERIFIED CURRENT-MAIN BEHAVIOR; conflicts with legacy v1.2 template requirements unless a later explicit template amendment controls | E1, E7, protected template, PDF & Print | Current main template paints settings.lowerStripQuestionLabel and settings.lowerStripGradeLabel into the lower strip, and the formatting page exposes editable fields for them. It also paints sideLabelLeft as a visible grade capsule. Legacy controlling Requirements v1.2 REQ-LAYOUT-004 says the two instruction-strip side boxes remain blank for handwriting; REQ-LAYOUT-005 says the left question-side capsule remains blank for teacher handwriting. The later 12-item grade-grid matrix does not explicitly amend these two template rules. PR #2 template does not add the lower-strip labels, but continues to render the side-label grade capsule. Do not silently treat merged code as a formal template-spec amendment. |
| INV-NEW-133 | «الدرجة الكلية» wording is explicitly recorded in the later 2026-11-26 owner-attributed 12-item acceptance text | APPROVED wording amendment recorded in the acceptance matrix; reconcile into the controlling spec/Issue #22 before closure | E7, protected template | The PR #2 acceptance matrix's owner-approved text and clarified totals scope use «الدرجة الكلية» for the single-page total and final multi-page overall total, resolving the earlier Issue #22 sentence that left the exact phrase undecided. PR #3's label wording aligns with that later matrix. This does not by itself authorize early implementation, change Issue #22's owner trigger, or close the issue; the older v1.2 table and live Issue #22 body still contain earlier wording and need a controlled amendment record. |

### Cross-source disposition and corrections

1. **CI correction:** INV-NEW-120 and SRC-NEW-034 previously said no workflow run existed for PR #2 current head. That was based on the default pull_request event query. A separate exact-head push query finds Run #45824714280, which passed the full workflow and uploaded a Release APK Artifact. The old statement is superseded.
2. **Acceptance versus merge:** The PR #2 matrix states all 12 acceptance items are closed on its branch, using owner-provided screenshot, automated tests, SQLite reopen, viewport checks and PDF/print-submission path. PR #2 itself remains OPEN/DRAFT/UNMERGED. Its branch-level acceptance statement does not make that code the current main implementation.
3. **Trigger remains independent:** PR #1, PR #3 and PR #2 each have successful build/upload evidence, but Issue #22 remains OPEN and no owner-designated handset installation/notification evidence is present. Do not infer that the deferred trigger fired.
4. **Main versus PR #2:** Current main's fixed seven-per-page arithmetic, new-question mark omission, lack of legacy mark migration and free-form side-label input are source-verified. PR #2 addresses several of these behaviors, but remains a candidate and still lacks a typed canonical mark field.
5. **Requirements precedence:** The later 12-item matrix records a specific owner-attributed wording/total amendment. It does not automatically rewrite the live Issue #22 body or the v1.2 requirements file. Record the amendment and its provenance; do not silently overwrite the source documents.
6. **No source-code changes were made in this batch.** Only the central inventory document was updated.

### R2 progress after batch 9

- Compared the merged PR #1 and PR #3 code paths with the unmerged PR #2 branch, not merely their titles or CI badges.
- Revalidated current main grade entry, page-index calculation, final-page slot handling, new-question creation, legacy grade migration and side-panel/template rendering against the current Unified Register and legacy v1.2/Issue #22.
- Corrected PR #2 current-head CI/artifact status using the push-triggered run and exact artifact metadata.
- Remaining R2 work: inspect current E7 detailed L1/L2/L3 criteria against the actual PR #2/PR #3 feature boundaries; complete the remaining shared-system and cross-repository mappings; finalize duplicate/supersession/omission/provenance audit.

**R1 progress: 97% — IN PROGRESS.**  
███████████████████░ 97%

**R2 progress: 97% — IN PROGRESS.**  
███████████████████░ 97%

**R0 progress: 70% — IN PROGRESS.**  
██████████████░░░░░░ 70%

**Overall inventory progress: 69% — IN PROGRESS.**  
██████████████░░░░░░░ 69%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.26 R1/R2 — Issue #26 schedule-gate extraction and live issue/PR reference reconciliation batch 10 (2026-12-02)

### Newly verified source reference

| Source ID | Repository / ref | Record | Live evidence |
|---|---|---|---|
| SRC-OLD-051 | Legacy / main | GitHub Issue #26 — ROADMAP GATE | OPEN; created and last updated 2026-11-21; zero comments; complete body fetched on 2026-12-02 |
| SRC-OLD-052 | Legacy / main | GitHub Issue #3 — template/layout defect tracker | OPEN; unchanged since 2026-11-17; zero comments; full body re-fetched on 2026-12-02 |
| SRC-OLD-053 | Legacy / main | GitHub Issue #22 — GRADING_AND_MULTI_PAGE_TOTAL | OPEN; unchanged since 2026-11-21; zero comments; live status/body revalidated on 2026-12-02 |
| SRC-OLD-054 | Legacy / main | GitHub PR #30 — read-only GitHub Actions artifact inventory | CLOSED 2026-11-24; administrative/tooling-only PR, not a product capability or feature authorization |

### Additional canonical inventory item

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-164 | Issue #26 is the non-skippable cross-domain schedule and release-readiness tracker; its Gate A–D checklist and immutable-template constraint must be reconciled with the current four-phase roadmap before execution claims | APPROVED TRACKING CONTROL; OPEN / UNCHECKED IN LIVE ISSUE; historical phase mapping requires current-roadmap reconciliation | E1–E7, Document Core, Command & History, Persistence, Page Flow, PDF & Print, Release Control | Issue #26 explicitly requires Gate A completion before Phase 3; Gate A covers seven-engine specifications/integration contracts, E3/E5 structured-content contracts and isolated WebView boundaries, Flutter-owned data flow/offline/lifecycle/failure handling, PDF/print independence from WebView, and complete Phase 2 documentation review. Gate B lists Flutter-native authoring, numbering/hierarchy, marks/totals, exam versions, page composition/overflow/preview, answer spaces, geometry, assets, Arabic/BiDi text, autosave/recovery/Undo/Redo, question library and pre-export validation. Gate C confines specialist WebView evaluation/integration to E3/E5 and requires structured offline/PDF fidelity. Gate D requires an independent offline A4 PDF pipeline, specialist-output fidelity, pagination/fonts/print-preview verification and end-to-end/regression evidence. The issue also makes the approved header/grading template immutable absent explicit prior owner permission and says the tracker stays open until every checkbox has implementation/test evidence; documents, engine existence or library selection alone do not close it. This record captures the cross-domain gate/tracker semantics, not a duplicate implementation record for each listed capability: those capabilities already appear in INV-OLD-091, INV-OLD-093 and the relevant Source 01/02/03 and PDF/Print entries. Issue #26's older Phase 2/Phase 3 gate wording is not authority to restore Phase 2.5 or override the current Phase 4 integration stage. The exact current-phase mapping is deferred to the final reconciliation; do not claim Gate A closed from document existence alone. |

### Live Issue and PR crosswalk refresh

| Repository / record | Live state verified 2026-12-02 | Reconciliation disposition |
|---|---|---|
| Legacy Issue #3 | OPEN; zero comments; body unchanged since 2026-11-17 | Retain the existing distinction: administrative issue remains open, while the later owner-confirmed BASELINE 01 practical correction is separate evidence. Do not create a duplicate defect item or infer that an open issue proves the old defect persists. |
| Legacy Issue #22 | OPEN; zero comments; body unchanged since 2026-11-21 | Existing INV-OLD-127 and Issue #22 package record remain canonical. No owner comment or handset-install/notification evidence was found; the coupled grading/multi-page package and explicit build trigger remain deferred. |
| Legacy Issue #26 | OPEN; zero comments; all Gate A–D checklist items unchecked in the fetched body | New INV-OLD-164 records the gate/tracker semantics. The unchecked boxes are administrative state, not proof that no work exists elsewhere; reconcile each gate against primary code, CI, device and document evidence before closure. |
| Legacy PR #24 / #25 / #27 / #28 / #29 | All OPEN | Existing evidence records remain authoritative: #24/#25 diagnostic or corpus CI passes; #27 Run #899 Analyze/Test/Build pass with upload skipped; #28 Run #817 Analyze/Test/Build pass with upload failure; #29 E1 minimum-core remains draft/unmerged with Analyze/Test/Build pass and artifact upload failure. None is merged or handset-accepted on the basis of this status refresh. |
| Legacy PR #30 | CLOSED 2026-11-24 | Administrative read-only artifact-inventory tooling only; exclude from product feature inventory and do not interpret closure as product acceptance. |
| Build PR #1 / #3 | CLOSED | Existing exact-commit/merge evidence in INV-NEW-118/119 remains controlling; closure/merge is not Issue #22 handset-trigger evidence. |
| Build PR #2 | OPEN | Existing INV-NEW-120 and correction INV-NEW-124 remain controlling: draft branch, exact-head CI and artifact evidence are recorded, but it is unmerged and not handset-accepted. |
| Build PR #21 / #22 | Both OPEN | Existing INV-NEW-121/122 remain controlling: #21 is the CI-validated workflow correction; #22 is a bounded Core/G3 prerequisite scope, not general implementation or closure. |
| Build Issues #4–#16 | All OPEN; #5–#11 have one Project Owner supplemental inverse/replay request comment; #16 has one routing request comment | These comments are requests, not owner/engine responses. No named delegates or response due dates are recorded. |
| Build Issues #17–#18 | OPEN; zero comments | Exact-candidate commit proof and Document Core admission-receipt binding remain technically unresolved. |
| Build Issues #19–#20 | OPEN; one Project Owner Round 42 decision comment each | Owner policy is resolved and approved; retain the issues only for technical reconciliation/evidence under BLK-CH-G3-01/02. Do not reopen policy or create duplicate issues. |

### Duplicate, omission and supersession disposition

1. **New item, not duplicate:** INV-OLD-164 records Issue #26 as a cross-domain gate/closure-control source. Its component capabilities are already represented in the engine/shared-system/feature records, so they are not copied into new feature IDs.
2. **Issue #3:** no new inventory item. Existing source entry and Issue #3/Issue #22 distinction already preserve its open administrative status and the separate BASELINE 01 owner-confirmed correction.
3. **Issue #22:** no new inventory item. Its current live status matches INV-OLD-127 and the existing Issue #22 trigger-control records.
4. **Phase mapping:** Issue #26's older Gate A–D wording is retained as historical schedule evidence and must be mapped to the current Phase 2/3/4 structure. Phase 2.5 remains abolished; no old gate wording reinstates it.
5. **PR status versus acceptance:** closed PR state, successful CI, successful APK artifact upload, draft implementation and physical handset acceptance are distinct evidence classes. No status refresh upgrades a draft PR to accepted production functionality.
6. **No duplicate Round 42 decision:** Issues #19/#20 owner comments are represented canonically by INV-NEW-008, with INV-NEW-115 retained only as its approval-provenance pointer and INV-NEW-116 retaining the separate live issue-status/technical-reconciliation finding. This refresh only reconfirms their live state and comment count.

### Progress after batch 10

- Extracted and classified the previously unrepresented Issue #26 schedule-gate tracker and its immutable-template/closure controls.
- Revalidated live status and comments for legacy Issues #3/#22/#26, legacy PRs #24/#25/#27/#28/#29/#30, build PRs #1/#2/#3/#21/#22 and build Issues #4–#20.
- Confirmed that the OER inverse/replay comments are requests, not evidence responses; confirmed Round 42 owner policy approval remains distinct from open technical evidence.
- R1 remaining work: finish the complete item-by-item INV-OLD → INV-NEW disposition, selected branch-diff review, and final duplicate/supersession/provenance/omission audit.
- R2 remaining work: complete the remaining shared-system and E7/PR crosswalks, then perform the same final disposition and adversarial duplicate/omission audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.27 R2 — Issue #26 source-of-truth schedule cross-repository comparison and E5 technology-gate supersession batch 11 (2026-12-02)

### Source comparison

| Source ID | Repository / ref | File | Blob SHA | Finding |
|---|---|---|---|---|
| SRC-NEW-055 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `561d3886b851bf27df75300a8cf23fc81b6f763a` | Current build-repository copy of the schedule referenced by legacy Issue #26; includes a later E5 redesign/technology-gate addendum dated 2026-11-30 |
| SRC-OLD-055 | Legacy / phase-2-engine-map | `docs/architecture/PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md` | `b623e39eb7c343589c62674117f897bc72e21043` | Older 2026-11-21/22 schedule copy; 145 lines and lacks the 2026-11-30 E5 addendum |

The common 2026-11-21/22 schedule sections are materially aligned across the two repositories. The build-repository copy adds the E5 redesign/technology-gate section (lines 147–205); do not treat the older legacy copy linked by Issue #26 as containing that later amendment.

### Conflict resolution and duplicate disposition

1. **Issue #26 Gate C versus current E5 authority:** Issue #26's older checklist names JSME as an E5 evaluation candidate. The current build schedule's 2026-11-30 addendum, read together with Unified Register §8.0, canonical scope INV-NEW-015, current decomposition INV-NEW-064 and supersession record INV-NEW-075, explicitly excludes JSME from E5 release-one scope because molecular-structure editing is a separately governed L3-A extension. INV-NEW-063 is now only a duplicate scope/provenance pointer and is not the controlling E5 scope record. The current E5 Phase 2 gate remains mandatory, but it evaluates the approved C1–C4 formula/equation authoring scope; it does not require JSME or automatic WebView adoption.
2. **Current E5 renderer gate:** the approved evidence comparison remains `flutter_math_fork` incumbent, `val_latex_flutter` native challenger, and `flutter_tex` Math2SVG separately from its WebView path. No package or renderer is selected. WebView is a conditional fallback only for a specifically evidenced unmet requirement and remains confined to E3/E5.
3. **No new E5 feature IDs:** the addendum's current E5 scope, JSME supersession, candidate list, shared corpus and gate-disposition rule are already represented by INV-NEW-015 and INV-NEW-064…075 plus the E5 research source. INV-NEW-063 is retained as a duplicate scope/provenance pointer, not a second E5 scope. SRC-NEW-055 is added for provenance/cross-document authority; no duplicate capability or technology-decision record is created.
4. **Issue #26 remains a tracking control, not the latest technical specification:** preserve its non-skippable Gate A–D and immutable-template closure rules, but apply current Unified Register and build-branch addenda wherever its older named technology or phase wording conflicts.
5. **Phase structure:** older schedule text still mentions Phase 2.5 and the former monetization-ready checkpoint. Those references are historical/superseded under the current four-phase project structure. No schedule copy or Issue #26 checkbox wording revives Phase 2.5.

### Progress after batch 11

- Compared the exact schedule file linked as the source of truth by Issue #26 in both repositories and identified the later build-branch E5 addendum.
- Reconciled the legacy JSME checklist wording against current owner-approved E5 scope and the existing E5 inventory IDs; no duplicate feature/technology item was created.
- Confirmed that the remaining work is final source-to-inventory disposition and adversarial duplicate, supersession, omission and provenance review—not allocation to L1/L2/L3.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.28 R1/R2 — Item-by-item legacy-to-current crosswalk, records INV-OLD-001…040, batch 12 (2026-12-02)

### Crosswalk method and scope

This is the first explicit record-level disposition pass. It preserves the original legacy IDs and approval states; a semantic match does not upgrade a PROPOSED item to approved, and a newer implementation candidate does not become the canonical architecture merely because it exists in a branch. "Partial" means the current inventory captures the governing direction but does not yet prove an equivalent complete requirement, contract or accepted implementation. "Gap" means no sufficiently precise current INV-NEW equivalent was found in this pass. These are inventory-reconciliation statuses, not L1/L2/L3 allocations.

### INV-OLD-001…040 disposition

| Legacy ID | Current disposition | Current record(s) / evidence | Reconciliation result and remaining obligation |
|---|---|---|---|
| INV-OLD-001 | GAP — no direct equivalent | INV-NEW-079/080 cover document text direction and mixed-script content, not the application's global UI language | Preserve as an application-wide requirement: Arabic-only UI, RTL UI chrome, and English permitted in exam content are separate from document paragraph direction. Do not claim E2's RTL support satisfies UI localization. |
| INV-OLD-002 | PARTIAL; legacy state remains PROPOSED | INV-NEW-094; INV-NEW-077/079; INV-NEW-091 | Explicit select-then-edit-pencil interaction is captured, as are generic E1 interaction and the teacher's image/text workflows. The broader usability proposal (clear tool separation and protection from accidental edits) needs a bounded interaction checklist; its original PROPOSED state is not upgraded. |
| INV-OLD-003 | CONFLICT / PARTIAL | INV-NEW-131/126/127/130/133; Issue #22; INV-NEW-119 | Legacy requirement places grade inputs in the formatting page. PR #1 had formatting-page fields, PR #3 moved input to the question editor, and PR #2 remains an unmerged alternative. The later 12-item wording amendment does not resolve this UI-location conflict. Preserve the requirement and source history; owner-level interface reconciliation remains open. |
| INV-OLD-004 | PARTIAL; legacy state remains PROPOSED | INV-NEW-033…039 | Document Core is now the canonical envelope/admission authority, but the legacy proposal alone did not define the approved current Core API/schema. Do not use this old proposal as a second competing source of truth. |
| INV-OLD-005 | PARTIAL; legacy state remains PROPOSED | INV-NEW-033…038; INV-NEW-035/037; INV-NEW-046/057/058/060 | The proposed Document/Page/Question/Element/Asset/Style/Template/Font relationship graph is now distributed across domain-owned typed payloads, stable identities and asset references. Exact entity schema and cross-domain graph remain contract work; do not assume the old generic Element graph is the accepted model. |
| INV-OLD-006 | MATCH — governing principle refined | INV-NEW-034/035/046/058/060 | Stable identity is now semantic-domain-owned; page fragments and visible numbering are not identity. AssetId is immutable; question/part identity anchors marks and relationships. Physical ID encoding remains open. |
| INV-OLD-007 | PARTIAL — source/style persistence is decomposed | INV-NEW-036/037/079/080/082; INV-NEW-046/057 | Text runs, typed math/chemistry/geometry payloads and asset references are domain-owned and versioned. The legacy flat list of formatting attributes is not a complete current schema; exact style inheritance, font resolution and serialization remain to be reconciled by owner contracts. |
| INV-OLD-008 | PARTIAL — compatibility direction accepted, migration details open | INV-NEW-036/042/051/128 | Deterministic non-destructive migrations and staged backup/restore are accepted principles. The live PR #2 legacy questionGrades migration is a branch-specific candidate, not proof that current main or the canonical Core migration contract is complete. Preserve schema inspection and old-document read/recovery tests as obligations. |
| INV-OLD-009 | MATCH at requirement level; implementation/source conflict remains | INV-NEW-020/058/059/109/126…130 | Optional integer-only marks belong to stable logical question/part identities; totals are derived. Current main's free-form sideLabelLeft, new-question omission and legacy positional mapping gaps remain recorded. PR #2 is a candidate, not accepted canonical implementation. |
| INV-OLD-010 | PARTIAL — coordinate model aligned; physical provenance still needs proof | INV-NEW-012/077; INV-OLD-149; P1/P2 | Page-space coordinates are independent of screen/canvas. The legacy 595×842 logical value is not by itself proof of physical A4 dimensions or a universal output unit. Preserve the distinction between legacy schema v1 and future PDF-point schema. |
| INV-OLD-011 | PARTIAL — output format is present, full page contract not closed | INV-NEW-012/044/112; INV-NEW-096 | A4 PDF/print is a target output, but orientation, margins, source-page preservation and physical print fidelity require explicit acceptance. A4 export does not authorize converting every original document/page to A4. |
| INV-OLD-012 | MATCH — canonical page coordinate direction refined | INV-OLD-149; P1/P2; INV-NEW-012/077 | Top-left origin, +X right and +Y down are the current coordinate convention; future schema uses PDF points while v1 stays frozen. Screen/canvas transforms remain presentation-only. |
| INV-OLD-013 | MATCH — non-destructive template protection | INV-NEW-098/132; INV-OLD-148 | Protected-template geometry and original preservation are controlling constraints. Content, zoom, viewport, grade entry and page count must not silently mutate protected geometry. Any authorized template amendment requires explicit owner provenance. |
| INV-OLD-014 | PARTIAL — exact reference asset/version provenance still needs closure | INV-NEW-098/132; INV-OLD-148; INV-OLD-161 | The protected template is controlling, but the old path names alone do not establish that the current reference image/blob, dimensions and licensed logo are the accepted immutable artifact. Keep source-file and visual-reference verification separate from the general template invariant. |
| INV-OLD-015 | MATCH — invariant retained with a sharper protected-template boundary | INV-NEW-098; INV-OLD-148; INV-NEW-132/133 | Screen, viewport, zoom and content changes must not alter template geometry. Conflicting merged-code behavior remains a source finding, not a spec amendment. |
| INV-OLD-016 | MATCH at principle level; output implementation differs | INV-OLD-157/161; INV-NEW-036/044/112 | Original source must remain recoverable and editable; default destructive flattening is not accepted. Current raster PDF is only visual output and its embedded project payload does not establish semantic editability or preservation by itself. |
| INV-OLD-017 | HISTORICAL PROPOSAL / PARTIAL; no accepted single hybrid algorithm | INV-NEW-033/037/044/112 | Original+Overlay, Selective Reconstruction and Full Rendering remain historical strategy labels, not an approved universal editing pipeline. Current authority is typed canonical source plus independently rendered output; preserve any useful non-destructive behavior without adopting the old three-mode proposal as architecture. |
| INV-OLD-018 | PARTIAL — visual consistency retained, literal single-renderer formulation superseded | INV-NEW-012/044/112 | Preview/PDF/print must agree on one accepted snapshot, page mapping, layout/projections, fonts and resources. PDF & Print must render independently from canonical data; it must not capture editor widgets or depend on the same UI renderer. |
| INV-OLD-019 | PARTIAL — font inventory and licensing/metrics remain open | INV-OLD-162/159; INV-NEW-081/112 | Central font resolution, per-run/font references and output fidelity are required; twelve legacy TTF assets are candidates only and redistribution is not cleared. Verify font licensing, fallback, shaping and preview/PDF/print metrics before adoption. |
| INV-OLD-020 | MATCH at architecture level; production proof open | INV-NEW-008/009/040/041/045 | Command & History owns reversible operations; delivery and publication are distinct from document Commit. Engine-owned inverse/replay semantics and durable crash/restart behavior remain evidence gates. No claim of a production-wide Undo/Redo implementation is made. |
| INV-OLD-021 | MATCH — image content and asset lifecycle are represented | INV-NEW-046…057/060; INV-NEW-091 | Images are question-owned ordered content and E6 owns managed asset identity/import/lifecycle. The exact authoring picker and production insertion path remain implementation/acceptance work. |
| INV-OLD-022 | PARTIAL — image manipulation is bounded, not unrestricted | INV-NEW-055/091; INV-NEW-077; INV-NEW-046…056 | Image editing is a teacher-requested workflow and E6 operations are allowlisted with original preservation. Generic E1 transforms do not authorize E6 pixel edits or unrestricted crop/rotate/filter behavior. |
| INV-OLD-023 | MATCH / duplicate semantic source | INV-NEW-080/091 | Character/span enlargement is a single approved deferred capability with RTL/BiDi, mixed-content, wrapping, persistence and output obligations. This legacy item substantially overlaps INV-OLD-029; preserve both source IDs but link them as one canonical requirement. |
| INV-OLD-024 | MATCH — dedicated editing mode refined | INV-NEW-091/094/055 | Image-edit mode must be explicit and reversible; selection is distinct from entering edit mode, and image operations remain within E6's approved allowlist. |
| INV-OLD-025 | MATCH at document-content level; tests/coverage open | INV-NEW-079/080/159 | Arabic shaping, RTL paragraphs/runs, caret/selection and mixed-script rendering are E2-owned. This does not satisfy the separate Arabic-only global UI requirement in INV-OLD-001. |
| INV-OLD-026 | MATCH at document-content level; tests/coverage open | INV-NEW-079/080/159 | LTR English content and mixed Arabic/Latin BiDi are required; exact run direction, punctuation behavior, font fallback and PDF parity remain evidence gates. |
| INV-OLD-027 | PARTIAL; legacy state remains PROPOSED | INV-NEW-080/081 | TextBlock/TextRun is the accepted conceptual direction for independent run formatting. The exact persisted range/style payload and editor interaction are not yet a finalized schema/API. |
| INV-OLD-028 | PARTIAL; legacy state remains PROPOSED; no library choice | INV-NEW-079/080/159 | E2 is the accepted text-engine owner and native Flutter primitives are the current baseline direction. The legacy mention of Unicode Bidi Algorithm/HarfBuzz is not a dependency approval; no separate shaping library is selected by this record. |
| INV-OLD-029 | MATCH / duplicate semantic source | INV-NEW-080/091 | Same canonical character/span enlargement requirement as INV-OLD-023. Maintain both provenance links and one future acceptance trace; do not implement or count it twice. |
| INV-OLD-030 | PARTIAL — explicit typography acceptance gap | INV-NEW-081/159; INV-OLD-145/159 | Kashida remains a named legacy requirement and a test-coverage concern. Advanced typography maturity and the diagnostic corpus do not prove correct kashida insertion/measurement in every required field. Keep explicit Arabic joining, width, BiDi and PDF/print fixtures open. |
| INV-OLD-031 | PARTIAL — E3/E5 domain split required | INV-NEW-082/083/063…075 | Basic mathematical notation belongs to E3; chemical formula/reaction notation belongs to E5. The legacy broad "arithmetic operations" label must be mapped to exact supported curriculum operations rather than treated as an unlimited CAS scope. |
| INV-OLD-032 | PARTIAL — scope is separated by engine and curriculum | INV-NEW-082/083/063…075 | Mathematical equations and matrices are E3; chemical equations are E5 C2/C3. The legacy proposal spans primary and secondary grades, while E5 release one is Grades 1–9 and E3 calculus is explicitly deferred. Exact E3 curriculum coverage needs a separate source/approval reconciliation. |
| INV-OLD-033 | MATCH at output requirement level; current output is insufficient | INV-NEW-012/044/112; INV-NEW-074 | Math output must remain correct through preview, PDF and print. The current raster export does not establish semantic math output, selectable text, vector fidelity or physical print acceptance. |
| INV-OLD-034 | MATCH — Arabic math variables retained | INV-NEW-082/083 | Arabic variables س and ص are within E3's mathematical content requirements; verify parsing, shaping, direction and output with explicit fixtures. |
| INV-OLD-035 | PARTIAL — symbol library/search not separately specified | INV-NEW-082/083; INV-NEW-092 | E3 owns typed mathematical semantics and the Phase 3 RTL Math Editor package, but a curated symbol catalogue, localized search/indexing and insertion UX are not explicitly closed by the current crosswalk. Keep as a traceable functional detail pending E3 acceptance-matrix confirmation. |
| INV-OLD-036 | MATCH — reorder with identity preservation | INV-NEW-035/058/060 | Reordering changes canonical order/presentation, not stable question identity, asset relationships or marks. |
| INV-OLD-037 | MATCH — swap is a question-level operation | INV-NEW-060/091 | Swap/move operates on complete logical question entities, not fragments or visible list positions; the teacher-requested feature includes mixed question types. |
| INV-OLD-038 | MATCH — preservation invariant made explicit | INV-NEW-046/057/058/060 | Preserve text, ordered images, formatting/domain payloads, marks, child parts, options, answer keys, assets, provenance and relationships under explicit copy/move policies. |
| INV-OLD-039 | MATCH — numbering is a projection, not identity | INV-NEW-021/035/058 | Recalculate displayed numbering after reorder while preserving stable identity and all identity-based references. |
| INV-OLD-040 | PARTIAL — pagination and cross-page movement do not imply legal question splitting | INV-NEW-011/043/062/099/110 | Whole-question page movement/reflow is distinguished from page count and question fragmentation. Split/continuation policy remains unresolved; Issue #22 multi-page totals are a separate owner-triggered package and do not define general pagination semantics. |

### Batch 12 reconciliation findings

1. **No new feature IDs were created in this batch.** The existing current records are sufficient for the matched/partial items; INV-OLD-001 and INV-OLD-035 are explicit traceability gaps requiring a later source/contract pass.
2. **Duplicate legacy provenance retained:** INV-OLD-023 and INV-OLD-029 describe the same character/span-enlargement capability. They remain separate historical source records linked to one canonical requirement and one acceptance trace.
3. **Approval status preserved:** legacy PROPOSED items INV-OLD-002/004/005/006/007/027/028/032/040 are not promoted merely because later architecture has related concepts. Their current authority must come from the newer owner-approved records.
4. **Important conflicts retained, not silently resolved:** formatting-page grade entry versus later question-editor placement (INV-OLD-003); legacy hybrid rendering strategies versus current typed Core/independent PDF renderer (INV-OLD-017/018); template source artifact provenance (INV-OLD-014); and legacy broad math/curriculum wording versus current E3/E5 scope (INV-OLD-031/032).
5. **No L1/L2/L3 allocation is performed here.** This batch is only a legacy-to-current record disposition.

### Progress after batch 12

- Completed first explicit item-by-item crosswalk for INV-OLD-001…040 against the current INV-NEW register.
- Identified two precise current traceability gaps (global Arabic UI policy and searchable math-symbol catalogue) without inventing approvals.
- Preserved the formatting-page grade-entry conflict, rendering-strategy supersession and template artifact provenance as open reconciliation work.
- Linked duplicate legacy span-enlargement records without deleting either source ID.
- Remaining crosswalk: INV-OLD-041…164, followed by adversarial checks for unmapped INV-NEW items, duplicate current records, contradictory approvals, source omissions and stale evidence.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.29 R1/R2 — Item-by-item legacy-to-current crosswalk, records INV-OLD-041…076, batch 13 (2026-12-02)

### INV-OLD-041…076 disposition

| Legacy ID | Current disposition | Current record(s) / evidence | Reconciliation result and remaining obligation |
|---|---|---|---|
| INV-OLD-041 | MATCH — legacy parity obligation retained | INV-NEW-089/090/101; INV-OLD-161/162/163 | Phase 3 legacy parity remains a distinct workstream. Preserve behavior and data only after source-based review; do not treat reverse-engineered README claims or UI presence as accepted parity. |
| INV-OLD-042 | MATCH — traceability method refined | INV-NEW-090/111; INV-OLD-161 | Each legacy behavior needs source evidence, responsible owner/domain, target equivalent, test and runtime/output acceptance. The current parity audit's static-source limitations remain explicit. |
| INV-OLD-043 | PARTIAL — migration principles accepted, exact legacy adapters remain open | INV-NEW-036/042/051/060/128 | Deterministic, versioned and non-destructive migration is the current direction. PR #2 contains a branch-specific questionGrades migration candidate, not an accepted production migration for every legacy document/schema. |
| INV-OLD-044 | MATCH — no-regression rule is an evidence/acceptance obligation | INV-NEW-045/090/111; INV-OLD-161 | A release cannot silently remove legacy behavior. Each claimed equivalent requires regression and save/reopen/output evidence; source-level parity alone does not close it. |
| INV-OLD-045 | PARTIAL — Pro readiness exists as product direction, not as a finalized entitlements implementation | INV-NEW-026/028/100 | Modular future expansion and the License Center are recorded. The exact subscription/entitlement API, product policy, billing and security contracts remain separately gated; readiness does not authorize a paid launch. |
| INV-OLD-046 | GAP — no explicit current points/credits ledger requirement found | INV-NEW-026/028/100 are only adjacent future-expansion/licensing records | Do not infer a points system from Pro entitlements or future platform domains. Preserve the old approved preparedness requirement for explicit product/owner reconciliation. |
| INV-OLD-047 | GAP — no explicit current advertising subsystem requirement found | No direct INV-NEW equivalent | The legacy requirement only calls for future service separation. No advertising product, SDK, policy, data model or implementation is currently approved by this inventory. Keep it as a historical future-readiness requirement pending owner confirmation. |
| INV-OLD-048 | PARTIAL — service isolation principle is represented, detailed failure contract is not | INV-NEW-013/026/028/070; INV-NEW-100 | Future expansion and offline-first engine constraints support modularity, but there is no complete current contract proving that optional licensing/points/advertising service outages cannot block open/edit/save. Preserve this as a cross-cutting resilience requirement without authorizing those services. |
| INV-OLD-049 | PARTIAL — protected header content/geometry retained; exact mutable field policy needs current template source reconciliation | INV-OLD-146/147/148; INV-NEW-098/132 | The legacy header's exact institutional lines, logo region and middle block must be checked against the current approved template artifact and owner amendments. Do not treat historical school names/default strings as universal editable content without checking current v1.2 authority. |
| INV-OLD-050 | MATCH — blank student-name fields are protected template content | INV-OLD-147/148; INV-NEW-098 | Arabic/English labels and blank handwriting fields must preserve geometry and alignment. They are not teacher-entered exam metadata or student identity records in the application. |
| INV-OLD-051 | PARTIAL / CONFLICT — 9×3 grade grid is protected, but merged-code and branch behavior diverge | INV-OLD-146/147/148; INV-NEW-124…133; Issue #22 | The 9-column × 3-row template geometry and semantic cell roles remain controlling. PR #1/#3 changed input/rendering behavior; PR #2 proposes variable-page ordinal/ID handling but is unmerged. Visible capsules/lower-strip labels and grade source/UI location conflict with the protected blank handwriting regions. No code merge alone amends the template specification. |
| INV-OLD-052 | PARTIAL / CONFLICT — exact instruction phrase and blank side boxes remain protected | INV-OLD-147/148; INV-NEW-132/133 | Preserve the approved phrase verbatim and the blank side boxes for handwriting. PR #3/current main's visible lower-strip labels conflict with the old v1.2 requirement unless a later explicit owner amendment is found; the 12-item matrix does not itself clearly amend these boxes. |
| INV-OLD-053 | PARTIAL / CONFLICT — question-side rectangles are protected visual regions | INV-OLD-146/148; INV-NEW-132/133 | Preserve the right-side question label and left-side blank handwriting region, shape, radius and placement. Current main's visible grade capsule sourced from sideLabelLeft conflicts with the blank-left-region requirement; keep the conflict open rather than treating implementation as authorization. |
| INV-OLD-054 | PARTIAL — footer and continuation labels need a dedicated multi-page template trace | INV-OLD-147/148; INV-NEW-096/099/043 | Footer roles and the rule that continuation text appears on prior pages while success text appears on the final page are not fully captured by the grade-total package. Add exact page-by-page wording, placement and page-count acceptance when reviewing the current template/Phase 3 source package. |
| INV-OLD-055 | PARTIAL — editing is constrained by protected-template ownership | INV-NEW-098; INV-OLD-148 | Legacy "all elements editable" must be interpreted as field-level editing only where explicitly allowed. It does not authorize changing protected geometry, institutional layout, score-grid dimensions, typography or logo-region placement. Exact per-field mutability still needs a template contract. |
| INV-OLD-056 | PARTIAL — logo asset lifecycle is covered, template-specific picker/default remains unverified | INV-NEW-046…056; INV-OLD-148; INV-NEW-091 | E6 owns import-by-copy, AssetId, replacement safety, retention and restore. The exact default school-logo artifact, user picker, post-reopen display and fixed placement need a template-specific acceptance trace; generic E6 asset capability is not proof that this UI exists. |
| INV-OLD-057 | DUPLICATE SOURCE — same student-name requirement as INV-OLD-050 | INV-OLD-050; INV-OLD-147/148 | Keep both legacy source IDs for provenance, but map them to one canonical student-name field requirement and one visual acceptance set. Do not count the same field pair twice. |
| INV-OLD-058 | PARTIAL — geometry invariant is preserved, exact radius/measurement evidence remains open | INV-OLD-148; INV-NEW-098; INV-NEW-014/086/088 | E4 numerical/geometry contracts do not substitute for measurement of the protected template's actual rounded rectangles. Capture dimensions/radius from the original source artifact and verify across screen, zoom, PDF and print. |
| INV-OLD-059 | MATCH at target level; output acceptance remains open | INV-NEW-012/044/112; INV-OLD-161 | Arabic/English/numeral/symbol legibility and preview/PDF/print parity are required. Current raster PDF and static source inspection are not proof of physical output parity; use exact visual/measurement fixtures and print evidence. |
| INV-OLD-060 | PARTIAL — visual reference provenance is not yet fully reconciled | INV-OLD-148/161; INV-NEW-098/112 | Empty-template and filled-exam images are complementary references, not substitutes. Their exact repository paths, source dimensions, version and role must be verified before geometry claims; screen captures or approximate redraws are not measurement authority. |
| INV-OLD-061 | MATCH — protected reference-template invariant | INV-NEW-098; INV-OLD-148 | The last explicitly approved template remains immutable absent explicit owner permission. Functional additions must fit the permitted fields and must not silently change geometry, font, color, background, grid or layout. |
| INV-OLD-062 | PARTIAL — precision obligations are distributed, not yet one global acceptance contract | INV-OLD-149; P1/P2/P6; INV-NEW-012/086/088/112 | Coordinate conventions and E4 tolerance architecture are captured, but global page/template precision thresholds and output measurement tolerances remain open. Do not infer a numeric tolerance from logical dimensions. |
| INV-OLD-063 | PARTIAL — performance is a multi-engine maturity obligation with unbaselined thresholds | INV-NEW-078/081/086/014/015/073 | E1 scene scaling, E2 long text, E4 numerical/rendering maturity and E5 Android performance are covered by domain-specific work. No global response-time/memory/APK threshold or reference-device baseline is approved here; avoid inventing one. |
| INV-OLD-064 | MATCH — integrity is a cross-system invariant, implementation evidence remains open | INV-NEW-034/036/042/048/051/058/060; INV-NEW-045 | Stable IDs, deterministic migration, staged asset admission/restore, question relationships and durable history obligations cover the major data-integrity concerns. End-to-end crash, recovery, save/reopen and cross-domain consistency proof remains required. |
| INV-OLD-065 | PARTIAL — stability/recovery obligations are distributed across systems | INV-NEW-036/042/048/051; INV-NEW-008/009/040/045 | Failure atomicity, recovery and durable delivery/history are represented, but whole-document recovery, fault-injection, restart and long-running stability acceptance remain open. |
| INV-OLD-066 | MATCH at architecture principle level; expansion contracts remain incomplete | INV-NEW-013/026/028/032 | Future expansion without Core rebuild, modular engines and the 15-domain platform direction are recorded. They do not authorize adding engines/features now; compatibility matrix traceability and extension contract tests remain open. |
| INV-OLD-067 | PARTIAL — maintainability intent is implicit, not a measurable acceptance gate | INV-NEW-001…006/013/026/031 | Method D, ownership separation and cross-boundary architecture support maintainability, but no explicit maintainability checklist, dependency-cycle rule, module-size metric or refactoring acceptance gate was found. Keep the legacy planned status visible pending engineering-standard reconciliation. |
| INV-OLD-070 | PARTIAL — legacy README capability claim, current CRUD/create flow differs | INV-NEW-024/025/089/100; INV-OLD-163 | Local project creation/storage is part of the product, but the README claim does not prove the current structured Test/Exam create flow or full document lifecycle. Keep project metadata separate from exported PDF and distinguish editable project from export. |
| INV-OLD-071 | PARTIAL — legacy README claim; production gaps documented | INV-NEW-077/079/096/102/103/112 | A4/RTL editor and live preview are only a historical README claim. Current production evidence shows a constrained page scene, single-string RTL editor and raster output; the approved target is broader and remains unimplemented/partially evidenced. |
| INV-OLD-072 | PARTIAL — generic legacy editing claim does not establish all current engine workflows | INV-NEW-077/079/102/103/104/105/106/108/111 | Legacy text/question/element selection and movement must be mapped by type to E1–E7 owners. Current production source has standalone prototypes and generic elements, not integrated typed authoring for every domain. |
| INV-OLD-073 | PARTIAL — page CRUD claim does not establish complete page-flow acceptance | INV-NEW-011/043/077/110 | Legacy page creation/navigation/deletion is recorded as README presence only. Current page count/reflow behavior is limited; page deletion safety, minimum-page invariant, dynamic page flow, save/reopen and output mapping require direct implementation/test proof. |
| INV-OLD-074 | PARTIAL — import-by-copy direction is approved; legacy README claim is not full E6 proof | INV-NEW-046/047/048/050/051/054/056 | Gallery import copying to app-managed storage aligns with the approved default import-by-copy direction. It does not prove immutable AssetId, metadata/variant lifecycle, safe deletion, backup/restore or question-owned ordered image content. |
| INV-OLD-075 | PARTIAL — schema-version claim; actual migration/recovery contract is broader | INV-NEW-036/042/051/128 | Versioned JSON/schema direction aligns with deterministic migrations. The README does not prove compatibility for all legacy payloads, unknown fields, asset bytes, rollback or database close/reopen behavior. |
| INV-OLD-076 | TEST-AUTHORED CLAIM ONLY — execution not proven | INV-NEW-111; INV-OLD-161 | README's authored multi-page serialization/UI test claim is not a CI execution record. Preserve the exact distinction between test source, execution on a commit, device acceptance, PDF export and physical print. |

### Batch 13 reconciliation findings

1. **Missing sequence numbers:** the current legacy inventory contains no records numbered INV-OLD-068 or INV-OLD-069. This batch does not invent them; source census must verify whether the numbering gap is intentional or whether a source requirement was omitted.
2. **Duplicate legacy provenance:** INV-OLD-057 duplicates INV-OLD-050's student-name field pair. Keep both source references, one canonical requirement and one acceptance trace.
3. **Template conflicts remain open:** INV-OLD-051…053 show a material conflict between the protected v1.2 handwriting regions and later merged visible grade-capsule/lower-strip behavior. PR #2 and PR #3 are not authority to silently amend the protected template. INV-OLD-054's page-continuation footer also needs its own multi-page acceptance trace.
4. **Future business capabilities are not current implementation scope:** INV-OLD-046/047 have no current points/advertising subsystem equivalents. INV-OLD-045/048 are only partially covered by future licensing/modularity direction.
5. **README evidence is bounded:** INV-OLD-070…076 are legacy-presence/test-authored claims. They do not prove the new production implementation or executed tests.
6. **No L1/L2/L3 allocation is performed here.** This batch is only a record-level crosswalk and source-preserving reconciliation.

### Progress after batch 13

- Completed item-by-item disposition for INV-OLD-041…067 and INV-OLD-070…076.
- Preserved the missing sequence INV-OLD-068/069 as an explicit source-census check rather than fabricating records.
- Identified the protected-template versus merged-code conflicts in the instruction strip, question-side rectangles and grade grid.
- Separated the old README feature claims from current production implementation and test-execution evidence.
- Remaining crosswalk: INV-OLD-077…164, then reverse-map every INV-NEW record, reconcile duplicates/supersession, and close the source/provenance/omission audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.30 R1/R2 — Item-by-item legacy-to-current crosswalk, records INV-OLD-077…120, batch 14 (2026-12-02)

### INV-OLD-077…120 disposition

| Legacy ID | Current disposition | Current record(s) / evidence | Reconciliation result and remaining obligation |
|---|---|---|---|
| INV-OLD-077 | MATCH — seven-engine capability/ownership map retained | INV-NEW-001/005/006/014/015/018/029/076…088 | The current owner-domain map and engine responsibility boundaries refine the old visible capability map. Shared systems remain separate and do not become extra engines. Verify all user-visible capabilities against their semantic owner; do not equate engine count with the number of subsystems. |
| INV-OLD-078 | MATCH — shared systems are first-class architectural owners | INV-NEW-002/006/007/029/033…045 | Core, CH, Persistence, Page Flow, PDF & Print and other shared foundations have explicit boundaries and maturity states. Backup/Restore is a cross-system workflow, not an extra shared system. |
| INV-OLD-079 | MATCH — no eighth engine by default | INV-NEW-001/005/026/028 | The seven-engine architecture remains the approved baseline. Future domains/platform capabilities do not automatically create another engine; a future engine requires a distinct owner decision and compatibility review. |
| INV-OLD-080 | HISTORICAL PROPOSAL / NOT APPROVED AS RELEASE SCOPE | INV-NEW-089/090/101; INV-NEW-102…113 | The proposed first-update package is not a current release authorization. Its substantive quality/persistence/output concerns are already represented in approved engine/system requirements, but the exact update bundle and release sequence were never approved by this item. |
| INV-OLD-081 | HISTORICAL PROPOSAL / FUTURE SCOPE NOT COMMITTED | INV-NEW-018/027/028; INV-NEW-089/090 | Question bank and curriculum metadata are current directions, but a full assessment blueprint, automated balanced selection, multiple forms and coverage scoring are not approved as first-release features by this record. Keep as a future candidate requiring separate scope approval. |
| INV-OLD-082 | MATCH — two distinct legacy-audit tracks retained | INV-NEW-004/089/090/101 | Phase 2 architectural-impact review and Phase 3 feature parity are separate. The current four-phase structure controls; do not revive Phase 2.5 or treat a closed planning audit as implementation acceptance. |
| INV-OLD-083 | MATCH — teacher workflow acceptance set decomposed into individual work packages | INV-NEW-091/093/094/095/096 | The teacher-requested image editing, question move/swap, text-span enlargement, shared edit interaction, table and page controls are separately traceable. Do not collapse Issue #22's trigger-controlled grade package into this set. |
| INV-OLD-084 | MATCH — dedicated in-question image edit mode | INV-NEW-055/091/094 | Image selection/editing is explicit and reversible; original asset preservation and E6 allowlisted operations constrain it. The interaction requirement is not proof of production implementation. |
| INV-OLD-085 | MATCH — complete question move/swap semantics | INV-NEW-035/058/060/091 | Operate on the complete logical question, preserving stable identity, ordered mixed content, child parts, marks, answer keys, assets and references. Canonical numbering/totals are derived after order changes. |
| INV-OLD-086 | MATCH — character/span enlargement | INV-NEW-080/091 | Same canonical feature as INV-OLD-023/029. It remains deferred to early Phase 3 after the relevant contracts stabilize; no duplicate feature or premature implementation is authorized. |
| INV-OLD-087 | MATCH — separate trigger-controlled multi-page total package | INV-NEW-099/123; INV-OLD-050/053/054; INV-NEW-133 | One-page exams remain unchanged; only the designated final-page question slot is replaced by the overall total under the approved template behavior. It remains deferred until the first owner-notified handset-install build trigger; merged PR/CI alone does not activate it. |
| INV-OLD-088 | MATCH — universal edit-state interaction | INV-NEW-094; INV-NEW-077/079/018 | Selection is not edit mode; the shared pencil action enters edit mode across supported question types, while specialized content retains its own controls. Acceptance must test consistent state transitions and accidental-movement protection. |
| INV-OLD-089 | MATCH — structured editable table capability | INV-NEW-093/116; INV-NEW-094 | Table, row, column and cell identities/operations, formatting and explicit confirmation are captured. Numeric aggregation remains unapproved; preserve RTL, editability, persistence, pagination and output acceptance. |
| INV-OLD-090 | MATCH — shared editing interface and global page controls | INV-NEW-094/096/098 | Shared edit affordance and page navigation/settings are recorded, constrained by the protected template. Display zoom is distinct from document dimensions; page-wide settings do not authorize protected-template redesign. |
| INV-OLD-091 | MATCH — controlling Phase 2/Phase 3 implementation boundary | INV-NEW-004/076…101; INV-NEW-089/101 | Phase 2 includes a real bounded E1 minimum plus architecture/contracts/research for E2–E7; full production capabilities are Phase 3. The four-phase model and current roadmap supersede stale phase wording elsewhere. |
| INV-OLD-092 | MATCH — E6 AssetId registry and lifecycle direction | INV-NEW-022/046…056/057 | Stable AssetId, import-by-copy, staged verified import, relationship-aware deletion, 30-day trash and manifest-plus-bytes backup are captured. A registry PoC or spec closure is not full production lifecycle acceptance. |
| INV-OLD-093 | MATCH — WebView boundary and evidence gate | INV-NEW-073/084; INV-NEW-015 | WebView is restricted to bounded math/chemistry specialist surfaces (E3/E5) only, while Flutter/Dart retains application and canonical document authority. No WebView package or renderer is approved merely by this boundary. |
| INV-OLD-094 | PARTIAL — original draft contracts superseded by more precise current ownership contracts | INV-NEW-006/033…045/041/072/079/082/084 | The old draft input/output/ownership/mutation/export contract set is not approved as written. Current contracts split canonical admission, typed payload validation, history, persistence, page flow and output authority. Do not copy draft API assumptions or treat old contract wording as approved. |
| INV-OLD-095 | MATCH — E1 finite-page workspace and viewport baseline | INV-NEW-076/077/078/102 | Finite page scene, camera/viewport, page coordinates, hit testing and generic interaction are E1-owned. Current production-source gap remains documented in INV-NEW-102; the minimum E1 branch is not yet accepted production. |
| INV-OLD-096 | PARTIAL — native Flutter is the baseline direction, persisted rich-text contract/output parity remain open | INV-NEW-079/080/081/103/159 | Flutter-native text primitives are the current baseline, but persisted TextBlock/TextRun payload, shaping/metrics, font resolution and PDF parity remain contract/evidence work. This is not approval of Quill, HarfBuzz or another library. |
| INV-OLD-097 | PARTIAL — renderer evaluation is a bounded evidence gate, not a winner selection | INV-NEW-073/082; INV-OLD-158/159 | E3 requires corpus-based rendering/source round-trip comparison and PDF fidelity. No renderer/CAS package is selected by the legacy shortlist; compare candidates under current E3 criteria only. |
| INV-OLD-098 | MATCH — geometry correctness remains owned and independently validated | INV-NEW-014/085/086/088 | E4 owns geometric semantics and correctness; unverified third-party libraries cannot be the authority for geometry truth. Numerical tolerances and solver behavior remain explicit contract/evidence obligations. |
| INV-OLD-099 | PARTIAL — E5 current redesign supersedes the old broad renderer/notation framing | INV-NEW-015/063…075/073 | Current E5 is C1–C4/F1–F4 for Grades 1–9 with advisory validation and offline operation. Technology candidates remain unselected; historical C1–C6 and JSME requirements are superseded where they conflict. |
| INV-OLD-100 | MATCH — E6 registry direction distinguished from lifecycle proof | INV-NEW-046…056; INV-NEW-107 | AssetId registry is the accepted direction, but the current production code remains path-based/distributed and lacks the full accepted lifecycle. Keep the verified production gap and the target contract separate. |
| INV-OLD-101 | MATCH — typed question/domain model remains the semantic direction | INV-NEW-018…021/035/037/057…062/108 | E7 owns typed question aggregates, parts, ordered mixed content, marks and numbering policy. Current production generic ExamElement is not equivalent; production gap remains recorded. |
| INV-OLD-102 | MATCH — independent semantic PDF & Print renderer | INV-NEW-012/044/112 | PDF & Print consumes a stable Core-accepted snapshot and renders canonical typed content independently of editor widgets/viewport. Current raster capture is a blocking gap; physical print acceptance remains open. |
| INV-OLD-103 | MATCH — P1 coordinate frame | INV-OLD-149; INV-NEW-012/077 | Top-left origin, +X right, +Y down. This is the same P1 decision already recorded later; preserve both provenance links rather than creating a duplicate architecture decision. |
| INV-OLD-104 | MATCH — P2 future unit and frozen schema v1 | INV-OLD-149; INV-NEW-036/012 | Future explicitly versioned schema uses PDF points; legacy v1 remains frozen and no automatic migration is implied. This is the same P2 decision in INV-OLD-149. |
| INV-OLD-105 | MATCH — P3 non-destructive preservation invariant | INV-OLD-149/157/161; INV-NEW-036/045/051/112 | Legacy content must remain recoverable; migration and output must not silently flatten or destroy source. This duplicates the later P3 source record; keep provenance and one canonical invariant. |
| INV-OLD-106 | OPEN — P4 angle frame/sign convention remains unresolved | INV-NEW-014/086/088; INV-OLD-149 | E4 geometry requirements include explicit angles and numerical correctness, but the exact mathematical angle frame and signed-angle convention remain undecided. Do not infer clockwise/counterclockwise sign from screen coordinates. |
| INV-OLD-107 | DEFERRED — P5 arc serialization | INV-NEW-014/086/087; INV-OLD-149 | Arc support is a future typed geometry schema decision, not a current release-one primitive guarantee. Preserve the deferral and avoid committing to an unapproved serialization shape. |
| INV-OLD-108 | OPEN — P6 precision/tolerance/rounding | INV-NEW-014/086/088; INV-OLD-149 | E4 requires centralized dimension-aware tolerances and deterministic numerical behavior, but exact global precision/rounding thresholds remain open and must be measured/approved. |
| INV-OLD-109 | PARTIAL — P7 text persistence/metrics and output parity | INV-NEW-079/080/081/103/159; INV-OLD-149 | Persisted paragraph/run direction, metrics, font resolution and PDF parity remain explicit E2 contract/evidence obligations. This is the same P7 source later summarized in INV-OLD-149. |
| INV-OLD-110 | BLOCKED — P8 independent PDF page mapping | INV-NEW-012/044/112; INV-OLD-149 | Final output page mapping depends on canonical rendering and stable page/layout/resource correspondence. The old blocker remains valid; do not mark resolved because a raster PDF exists. |
| INV-OLD-111 | PARTIAL — confirmed fixture-scoped BiDi defect, not a global root-cause conclusion | INV-OLD-158/159; INV-NEW-103/159 | Wrapped-line Arabic/Latin punctuation issue is limited to the reproduced fixture. Keep the exact reproduction and CI/device/PDF distinctions; do not generalize the defect beyond evidence. |
| INV-OLD-112 | PARTIAL — source discrepancies recorded, root cause not proven | INV-OLD-158/159; INV-NEW-103/159 | Text measurement/render width and typography discrepancies remain diagnostic observations. The source trace and passing diagnostic suite do not prove one complete root cause or production repair. |
| INV-OLD-113 | MATCH — evidence classes remain separate | INV-NEW-111; INV-OLD-158/159/160 | Authored tests, exact-commit CI, APK artifact, physical handset, PDF and physical print are distinct evidence levels. A green workflow or uploaded artifact cannot be upgraded to handset/output acceptance. |
| INV-OLD-114 | MATCH — eight Source 01 implementation packages | INV-NEW-092 | The eight packages remain Phase 3 implementation work, not Phase 2 implementation scope or proof of Phase 3 opening. Each requires owner, dependencies, acceptance and evidence. |
| INV-OLD-115 | MATCH — Level 2 legacy parity is Phase 3 | INV-NEW-090/089/101 | Preserve the traceable evidence → implementation/equivalent → acceptance path after Phase 2 entry gates. Do not repeat Level 1 unless new architecture evidence materially changes. |
| INV-OLD-116 | MATCH — Source 02 structured table workflow | INV-NEW-093/094 | Stable table/row/column/cell operations and edit confirmation are captured; preserve the no-numeric-aggregation-without-approval constraint. |
| INV-OLD-117 | MATCH — Source 03 common editor/page workflow | INV-NEW-096/098 | Page navigation, insertion, display zoom, preview/PDF/share/print and page settings are captured subject to protected-template and platform-adapter boundaries. |
| INV-OLD-118 | MATCH — License Center product model | INV-NEW-100/026/028 | Trial/Base/Pro and entitlement direction are captured as a Phase 3 product work package; do not convert it into a fixed-date paid launch or current Phase 2 implementation. |
| INV-OLD-119 | MATCH — License Center security/offline/data-protection constraints | INV-NEW-100; INV-NEW-036/051 | Signed entitlements, offline grace, device limits, data protection and safe local behavior remain readiness constraints. Specific cryptographic/API/security acceptance and implementation proof must still be checked against the current License Center source. |
| INV-OLD-120 | PARTIAL — zero-cost pilot is a target, not a guaranteed provisioned stack | INV-NEW-100 | Provider quotas, availability, free-tier changes and operational limits must be revalidated when Phase 3 is opened. Do not promise free infrastructure or treat the historical stack as an approved current deployment. |

### Batch 14 reconciliation findings

1. **Repeated source decisions:** INV-OLD-103/104/105/109 duplicate the later P1/P2/P3/P7 consolidation in INV-OLD-149. Preserve each source location but link them to one canonical decision per topic.
2. **Teacher-requested work is not duplicate implementation:** INV-OLD-084…090 map to the approved Phase 3 packages, but their contracts belong in Phase 2 and implementation remains gated by the current roadmap.
3. **Text and geometry open points remain open:** P4/P5/P6/P7/P8 and the TextPainter observations are not closed by the current engine specifications or diagnostic CI alone.
4. **License Center readiness is not launch authorization:** product model, security constraints and zero-cost pilot target remain separate from paid-launch readiness and actual provider provisioning.
5. **No L1/L2/L3 allocation is performed here.** This batch only reconciles the original legacy inventory records against the current register.

### Progress after batch 14

- Completed item-by-item disposition for INV-OLD-077…120.
- Linked duplicate P1/P2/P3/P7 provenance to the later consolidated cross-engine decision record.
- Reconfirmed the current phase split for teacher features, Source 01/02/03 and License Center.
- Preserved the P4/P5/P6/P8 and text-parity evidence boundaries as unresolved/deferred rather than falsely closing them.
- Remaining crosswalk: INV-OLD-121…164, then reverse-map every INV-NEW record and perform the final duplicate/supersession/omission/provenance audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.31 R1/R2 — Item-by-item legacy-to-current crosswalk, records INV-OLD-121…164, batch 15 (2026-12-02)

### INV-OLD-121…164 disposition

| Legacy ID | Current disposition | Current record(s) / evidence | Reconciliation result and remaining obligation |
|---|---|---|---|
| INV-OLD-121 | GAP / LEGACY-ONLY RELEASE-CONTROL REQUIREMENT | INV-NEW-100/101/123/124 are adjacent but not equivalent | A permanent remote release-control/update path is a separate release invariant. License entitlements, build artifacts and the Issue #22 handset trigger do not establish remote update policy, signing, rollback, staged rollout or kill-switch behavior. Preserve as an explicit release-control requirement for source/owner reconciliation. |
| INV-OLD-122 | MATCH — free pilot and paid launch are distinct gates | INV-NEW-100/101 | The free pilot and paid launch remain separate readiness gates; a pilot stack target is not a paid-launch authorization. Confirm exact release sequencing and owner activation when the current Release Control source is reviewed. |
| INV-OLD-123 | PARTIAL — diagnostic symptom preserved, no causal closure | INV-OLD-158/159; INV-NEW-103/111 | Missing inherited typography values in measurement remain a source-verified discrepancy. Later diagnostic CI does not prove the cause was isolated or production behavior fixed. |
| INV-OLD-124 | PARTIAL — width discrepancy preserved as exact fixture evidence | INV-OLD-158/159; INV-NEW-103/111 | The 441-unit measurement constraint versus 437-unit rendered content width is a historical source observation. Its isolated causal effect and user-visible impact were not proven; do not turn it into a universal layout rule. |
| INV-OLD-125 | MATCH — separate diagnostic symptom tracks and evidence qualification | INV-OLD-158/159/160; INV-NEW-111 | Keep BiDi punctuation, text measurement/typography, and inherited letterSpacing as distinct diagnostic tracks. Each requires exact fixture, source trace and exact-commit test evidence; no one passing suite closes the others. |
| INV-OLD-126 | SUPERSEDED AS A CURRENT CI-STATE CLAIM; RETAIN AS HISTORICAL POLICY SNAPSHOT | INV-NEW-120/124; INV-OLD-157/160 | The old restriction that APK artifact upload is disabled is stale for the later PR #2 exact-head push run, which uploaded an artifact. It may remain historically true for the earlier CI workflow/branch snapshot, but must not be presented as the current repository-wide CI rule. Verify the live workflow before any new release claim. |
| INV-OLD-127 | MATCH — atomic Issue #22 package and separate owner trigger | INV-NEW-099/123/133; Issue #22 | Grade-entry and multi-page-total behavior remains coupled. One-page behavior is unchanged; the final-page replacement and wording are controlled by the later owner-attributed acceptance amendment. The first owner-notified handset-install trigger remains unproven; do not infer it from CI, artifact upload or merge. |
| INV-OLD-128 | PARTIAL — legacy vector side-panel behavior needs parity against protected template | INV-NEW-132; INV-OLD-146/148 | Dynamic side panels are not background pixels, but current main's visible grade capsule conflicts with the protected blank handwriting region. Preserve the vector/rendering implementation fact while keeping its product authorization unresolved. |
| INV-OLD-129 | MATCH / GEOMETRY SOURCE REFINED | INV-OLD-146/147/148/149; INV-NEW-098/132 | The measured 595×842 page coordinate map and fixed score-grid semantics are preserved as source geometry, while physical A4 proof and future PDF-point schema are distinct concerns. Revalidate measurements against the exact original template artifact; do not infer a universal physical unit from the logical map alone. |
| INV-OLD-130 | MATCH — measured artwork preservation | INV-OLD-146/148; INV-NEW-098 | Geometry must be measured from original artwork and protected from estimates/redraw/reposition. Any permitted functional change must preserve the measured template invariants. |
| INV-OLD-131 | PARTIAL — legacy editor behavior decomposed by E2/E3/E7 and template ownership | INV-OLD-162; INV-NEW-079/080/081/082/093; INV-NEW-131/132 | Per-question font/style, cursor math-symbol insertion and adjacent side fields are verified legacy behaviors. Their target equivalents are separated across text runs, math insertion and protected template fields; exact parity and licensing/field semantics remain open. |
| INV-OLD-132 | MATCH — explicit non-destructive migration | INV-NEW-036/042/051/060/128 | Versioned deterministic migration, staged restore and preservation of legacy records are current architecture constraints. No blanket migration success is inferred from PR #2's one questionGrades migration path. |
| INV-OLD-133 | PARTIAL — protected template requirements remain, exact visual acceptance not closed | INV-OLD-050/056/057/058/061/146/147/148; INV-NEW-098/132 | Replaceable logo, bilingual handwritten student-name labels and rounded cyan side panels are preserved as requirements. Their visual geometry and current main implementation conflict require exact measured-template acceptance; do not infer approval from a merged PR. |
| INV-OLD-134 | MATCH — requirements catalogue is item-status-specific, not blanket authorization | INV-OLD-144; INV-NEW-030/031/045 | The catalogue must retain each item's approval, proposal, verification and supersession state. A catalogue's presence or historical inclusion does not approve every listed feature for implementation. |
| INV-OLD-135 | PARTIAL — twelve open technical items require one-to-one current disposition | INV-OLD-144/149; INV-NEW-031/032 | The historical 12-item technical-open register must be reconciled against current architecture, P1–P8, engine contracts and closure evidence. Do not assume its count equals the current number of open risks or mark it closed from a later matrix alone. |
| INV-OLD-136 | PARTIAL — legacy document library behavior needs full parity trace | INV-OLD-163; INV-NEW-024/025/089/090/161 | List/grid, create, rename, open, delete confirmation, search/filter and result count are legacy app-management behaviors, distinct from question semantics. Current create metadata and editable-project/PDF separation cover only part of this workflow; exact CRUD/search parity and safe deletion remain to be evidenced. |
| INV-OLD-137 | PARTIAL — legacy question-editor controls are decomposed, parity not accepted | INV-OLD-162; INV-NEW-079/080/081/082/093/094 | Three text fields, per-question formatting, quick-insert templates and caret-positioned math symbols must be mapped to E2/E3/E7 ownership. Preserve behavior only where consistent with the current typed model; fonts/templates need licensing and safe-content review. |
| INV-OLD-138 | PARTIAL — media workflow is a parity candidate, not a current accepted workflow | INV-NEW-046…057/060/107; INV-OLD-161 | Multiple question images, camera/gallery intake, preview/delete, edit restoration and cancel/failure protection align with E6/E7 target capabilities. The historical feature-branch evidence must be revalidated; no complete production path is established by the current path-based asset implementation. |
| INV-OLD-139 | PARTIAL — metadata/header and PDF workflows are split across current owners | INV-NEW-024/025/096/098/112; INV-OLD-161 | Exam metadata/create flow, protected header fields and independent PDF output have separate owners and lifecycles. Legacy source presence does not prove the current create, reopen, edit, export and print acceptance sequence. |
| INV-OLD-140 | PARTIAL — security/settings/file utilities require safe redesign | INV-NEW-022/023/036/046…056/100; INV-OLD-163 | Asset storage, retention, deletion and license entitlements are covered; unsafe legacy password transformation/storage must not be ported. App preferences, account/security state and exam content remain separate domains. |
| INV-OLD-141 | PARTIAL — legacy page/PDF behavior is bounded, not unlimited pagination | INV-NEW-011/043/077/110/112; INV-OLD-161 | One/two-page display, ViewPager navigation and page-specific drawing do not prove unlimited pages, automatic long-question fragmentation or semantic PDF. Current whole-question reflow limitations and page mapping blockers remain explicit. |
| INV-OLD-142 | MATCH — E1 minimum-core ownership boundary | INV-NEW-076/077/078/102; INV-OLD-157 | E1 owns finite page workspace and transform-aware interaction, not document schema, persistence, text, Page Flow, PDF or Undo/Redo. The branch implementation is evidence only until merged and accepted on device. |
| INV-OLD-143 | MATCH — feature parity needs per-feature evidence | INV-NEW-090/111; INV-OLD-161 | UI presence, APK build or source decompilation cannot close parity. Each item needs exact source mapping, functional behavior, save/reopen, page/output and relevant device/print evidence. |
| INV-OLD-144 | MATCH — v1.2 supersedes v1.1 as requirements baseline | INV-OLD-146/147/148/149; INV-NEW-098/133 | v1.2 is the controlling legacy requirements baseline; v1.1 remains historical. Later owner-attributed amendments must be tracked as explicit controlled deltas rather than silently rewriting v1.2 or the live Issue #22 body. |
| INV-OLD-145 | PARTIAL — kashida remains an explicit E2 typography requirement | INV-OLD-030/159; INV-NEW-081/103/111 | Arabic kashida/extension must be validated in designated fields without distorting joining, width, metrics or output. Existing authored/CI diagnostic cases do not establish full field-specific acceptance; keep it as a named fixture obligation. |
| INV-OLD-146 | MATCH — fixed 9×3 grade grid and stable semantic roles | INV-OLD-051/147/148; INV-NEW-124…133 | The 27-cell geometry and roles remain protected. Dynamic page ordinals, grade source and total projection are semantic behavior layered around the immutable grid; they cannot displace a real question or silently alter the template. |
| INV-OLD-147 | MATCH — exact phrase, school-name and integer-only grade owner approvals | INV-OLD-049…053/146/148; INV-NEW-126/127/131/133 | Preserve the three explicit owner approvals and their provenance. The integer-only mark rule must be enforced through a typed canonical mark model, not inferred from free-form side-label strings. Exact phrase/school-name changes require controlled amendment. |
| INV-OLD-148 | MATCH — protected-template geometry invariant | INV-OLD-013/015/061/129/130/146; INV-NEW-098/132 | Geometry remains invariant under content, screen, zoom, grade input and page changes. Only an explicitly authorized, limited-scope unlock can amend it; merged code and UI settings are not authorization. |
| INV-OLD-149 | MATCH — consolidated P1/P2/P3 compatibility record | INV-OLD-012/103/104/105; INV-NEW-012/035/036/077 | P1 coordinate frame, P2 future PDF-point unit/frozen v1, and P3 non-destructive preservation are already captured by earlier source records. INV-OLD-149 is a consolidation/provenance record, not three additional independent features. |
| INV-OLD-150 | PARTIAL — reusable question-bank content separated from exam placement | INV-NEW-018/019/035/060/108 | E7's open-ended typed question model supports separation of reusable question content from exam-specific placement, but explicit bank-item identity, reuse/version semantics and independent lifecycle still need a detailed E7 acceptance trace. |
| INV-OLD-151 | PARTIAL — bounded question-kind inventory remains a candidate scope | INV-NEW-018/019/092/108 | The open-ended data-driven question library and Phase 3 Question Builder are current directions. Exact first-release question kinds, printable scope and coverage remain validation/owner-scope work; do not treat the historical candidate list as a final exhaustive list. |
| INV-OLD-152 | MATCH as a description of current baseline limitation, NOT the target output architecture | INV-NEW-044/112; INV-NEW-102…108 | Current production emits a raster visual PDF plus an embedded editable-project payload. This is evidence of the current implementation, not approval of raster as the final renderer. The target remains independent semantic/vector-capable PDF & Print from canonical data. |
| INV-OLD-153 | MATCH — shared PDF/storage acceptance obligations | INV-NEW-012/036/042/051/054/112 | Offline recovery, atomicity, backup/restore and multi-format/page fidelity are mandatory shared-system evidence gates. A manifest spec, SQLite test or raster export alone does not satisfy end-to-end acceptance. |
| INV-OLD-154 | PARTIAL — closure governance must be reconciled with the current phase/roadmap | INV-NEW-030/031/045; INV-OLD-091/164 | Twelve Phase 2 closure gates are distinct from a ten-step review-activity ledger. The exact current closure checklist and evidence links must be revalidated against the current roadmap and Issue #26; do not assume this count or historical checklist is unchanged without source comparison. |
| INV-OLD-155 | SUPERSEDED IN ITS UNCONDITIONAL WEBVIEW-POC FORM; bounded evaluation remains | INV-NEW-073/084/015; INV-OLD-093; SRC-NEW-055 | Current E3/E5 research requires native candidates and evidence-first comparison. A WebView PoC is conditional on a specifically evidenced unmet requirement; if native passes, the WebView evaluation can close as not required. The E3/E5 isolation restriction remains mandatory. |
| INV-OLD-156 | MATCH — evidence/license-driven technology selection | INV-NEW-073/082/084/086/099 | No package or renderer is approved by mention. Candidate evaluation requires corpus, license, offline behavior, source round-trip, Android performance and PDF/output evidence. |
| INV-OLD-157 | LEGACY-ONLY IMPLEMENTATION EVIDENCE; current cross-repo equivalent not yet established | INV-NEW-076/077/078/102; INV-OLD-142 | The E1 minimum-core branch's Analyze/Test/Build pass and artifact-upload failure are historical branch evidence, not merged/accepted implementation. Do not conflate this legacy PR/branch evidence with the separate build-repository PR #2 grade-grid branch or the later handset trigger. |
| INV-OLD-158 | LEGACY-ONLY DIAGNOSTIC CI EVIDENCE; no new capability ID | INV-OLD-111/112/123/124/125; INV-NEW-111 | PR #27 Run #899 passed Analyze/Test/Build with upload skipped. This is a diagnostic checkpoint, not a production fix or device/PDF/print acceptance. Keep the exact commit/run evidence and its scope in the diagnostic ledger. |
| INV-OLD-159 | LEGACY-ONLY POC/DIAGNOSTIC CI EVIDENCE; no new capability ID | INV-OLD-111/113/145; INV-NEW-079/080/103/111 | PR #24/25 exact-head CI passes are limited to authored corpus/fixture checks. The 102-case matrix, real Android IME/caret, visual BiDi, kashida, PDF shaping/extraction, preview parity and print gates remain open. |
| INV-OLD-160 | LEGACY-ONLY DIAGNOSTIC CI EVIDENCE; upload failure is not code-validation failure | INV-OLD-125/126; INV-NEW-111 | PR #28 Run #817 passed dependency resolution, Analyze, Test and APK Build; only artifact upload failed. It remains a draft/test-only branch and does not prove a production fix. |
| INV-OLD-161 | MATCH — source-based parity method and limitations | INV-NEW-090/111; INV-OLD-041/042/143 | APK reverse-engineering is useful for static feature inventory but does not prove runtime/device, restore, long-question overflow, PDF fidelity or physical print. Maintain the explicit evidence limitations. |
| INV-OLD-162 | PARTIAL — detailed legacy question-editor parity candidates | INV-OLD-131/137; INV-NEW-079/080/081/082/093/094 | The 0–59 font spinner, twelve TTF assets, quick-insert templates, three text fields and caret symbol insertion are verified legacy behavior. Font redistribution is not cleared; legacy password handling is prohibited; exact target behavior must be reconciled with typed E2/E3/E7 ownership. |
| INV-OLD-163 | PARTIAL — legacy document-management and preferences parity | INV-OLD-136/140; INV-NEW-024/025/089/090 | List/grid, search, create/rename/open/delete and preference/security behavior are distinct from exam semantics. Current structured create flow covers only part; safe CRUD, preference persistence and security replacement still need explicit parity acceptance. |
| INV-OLD-164 | MATCH — Issue #26 schedule/release gate tracker | INV-OLD-091/154/155; INV-NEW-004/031/073/101; SRC-OLD-051/SRC-NEW-055 | Issue #26 remains the non-skippable tracking control, but its older Gate A–D wording must be mapped to the current four phases and current E5 authority. It remains open/unchecked; the build schedule addendum supersedes its old JSME/mandatory-WebView wording. |

### Batch 15 reconciliation findings

1. **Release-control omission:** INV-OLD-121 has no direct current equivalent. License Center, entitlement policy, CI artifacts and handset triggers are not substitutes for a permanent remote release/update-control design.
2. **Evidence-only records stay evidence-only:** INV-OLD-157…160 do not create new product features. Their exact branch/CI facts must remain linked to the relevant capability and evidence gates without upgrading implementation status.
3. **Template and grade semantics remain a high-priority conflict cluster:** INV-OLD-128/129/130/133/146/147/148 and INV-NEW-124…133 must be reconciled against the actual controlling v1.2 artifact and later explicit owner amendments before any implementation or acceptance claim.
4. **Unconditional WebView PoC wording is superseded:** preserve E3/E5 isolation and bounded technology evaluation, but do not require a WebView PoC where a native candidate meets the requirement.
5. **Phase 2 closure governance is not yet fully reconciled:** INV-OLD-154 and Issue #26 must be checked against the live current closure checklist and roadmap; historical counts alone are insufficient.
6. **No L1/L2/L3 allocation is performed here.** This batch closes the first-pass old-to-new disposition for all existing INV-OLD records only; reverse mapping of all INV-NEW records and adversarial source audit remain outstanding.

### Progress after batch 15

- Completed first-pass item-by-item disposition for INV-OLD-121…164, including the late-added evidence and Issue #26 records.
- All 162 existing legacy inventory records now have an explicit first-pass disposition in batches 12–15; INV-OLD-068/069 remain a numbering/source-census question, not fabricated items.
- Identified a current cross-repository gap in permanent remote release/update control and preserved it for source/owner reconciliation.
- Preserved the template/grade-grid conflict cluster and the conditional WebView technology gate.
- Remaining work: reverse-map all 133 INV-NEW records, inspect current controlling requirements/closure source documents, verify selected branch/CI evidence where it affects disposition, then run the adversarial duplicate/supersession/omission/provenance audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.32 R1/R2 — Reverse crosswalk of current records INV-NEW-001…045 to legacy provenance, batch 16 (2026-12-02)

### Reverse crosswalk: INV-NEW-001…045

| Current ID | Legacy provenance / disposition | Reverse-match result |
|---|---|---|
| INV-NEW-001 | INV-OLD-077/079/091/094 | PARTIAL lineage: seven-engine ownership and no-eighth-engine decisions pre-existed; Method D is a newer owner-approved engineering methodology with no exact legacy equivalent. Formal cross-document ratification remains open. |
| INV-NEW-002 | INV-OLD-078 | MATCH: shared systems as first-class architectural owners refine the old platform-foundations requirement. |
| INV-NEW-003 | INV-OLD-082/115 | PARTIAL: the separation of Phase 2 architectural review and Phase 3 legacy parity is present; the explicit third taxonomy is a newer governance clarification. |
| INV-NEW-004 | INV-OLD-082/091/115 | MATCH: phase placement and maturity level are independent; current four-phase structure refines the old phase boundary. |
| INV-NEW-005 | INV-OLD-077/078/094 | NEW DETAIL: twelve owner domains and 36 stable allocation records are an audit/planning artifact, not an old product feature or technical closure. |
| INV-NEW-006 | INV-OLD-004…007/077/078/094 | PARTIAL: unified model, identity, relationships and ownership are older concerns; the explicit separation of mutation, admission, persistence, pagination and output authority is a newer architecture decision. |
| INV-NEW-007 | INV-OLD-043/051/074/075/132/153 | NEW DETAIL: the old sources mention backup/restore and migration, but do not establish Backup/Restore as a cross-system workflow with split ownership rather than a separate system. |
| INV-NEW-008 | INV-OLD-020/127 | NEW OWNER POLICY: old Undo/Redo and Issue #22 do not specify the independent durable Request Result Delivery and History Publication obligations approved in Bundle B. |
| INV-NEW-009 | INV-OLD-020 | NEW OWNER POLICY: the old central Undo/Redo requirement does not define per-live-session in-memory history or restart reconciliation/fresh-session behavior. |
| INV-NEW-010 | INV-OLD-043/064/065/132 | GAP IN LEGACY PROVENANCE: whole-document retention/purge policy is a new unresolved owner decision, not equivalent to asset trash or legacy data migration. |
| INV-NEW-011 | INV-OLD-040/073/087/102/141 | MATCH/REFINEMENT: pagination/page flow is cross-engine derived behavior, not an eighth engine or canonical page-geometry owner. |
| INV-NEW-012 | INV-OLD-016/018/033/059/102/110/112/152/153 | MATCH/REFINEMENT: output fidelity and preservation are legacy requirements; stable Core-accepted snapshot, resource/projection matching and independent output renderer are newer precise contracts. |
| INV-NEW-013 | INV-OLD-045/048/066/079 | PARTIAL: extensibility and service isolation are older directions; the explicit Future Expansion Without Core Rebuild standard is a new governing architecture constraint. |
| INV-NEW-014 | INV-OLD-098/106/107/108/151 | PARTIAL: geometry correctness and 3D/arc/tolerance open points have legacy lineage; complete dynamic 2D educational geometry and architecture-only pre-launch 3D are owner-approved scope refinements. |
| INV-NEW-015 | INV-OLD-031/032/093/099/155/156 | PARTIAL / SUPERSESSION: math/chemistry content and WebView restrictions have legacy lineage; E5 C1–C4/F1–F4, Grades 1–9 and advisory validation are a newer redesign that supersedes conflicting historical C1–C6/JSME scope. |
| INV-NEW-016 | INV-OLD-105/113/156 | NEW DETAIL: non-destructive, explainable, advisory chemistry validation is a specific owner-approved E5 behavior not explicitly present in the legacy list. |
| INV-NEW-017 | INV-OLD-032/093/099 | NEW DETAIL: automatic balancing with coefficients-only changes and separate balance-check is a specific release-one E5 operation; legacy equation support does not imply it. |
| INV-NEW-018 | INV-OLD-072/081/083/150/151 | PARTIAL: legacy question authoring/bank and Assessment Design proposal are related; four equal entry paths and an open-ended data-driven library are newer owner-approved E7 scope. |
| INV-NEW-019 | INV-OLD-005/006/038/072/085/101/108/137 | MATCH/REFINEMENT: structured question/part aggregates and ordered mixed content refine the old generic entity and preservation requirements. |
| INV-NEW-020 | INV-OLD-009/051/087/127/146/147 | MATCH/REFINEMENT: mark entry and totals are legacy requirements; optional integer-only marks at question/part/section/exam levels are a newer explicit canonical rule. |
| INV-NEW-021 | INV-OLD-006/039/085/101/146 | MATCH/REFINEMENT: numbering is a presentation projection, distinct from persistent identity. |
| INV-NEW-022 | INV-OLD-056/074/075/138/140 | PARTIAL: import-by-copy and user-managed assets have legacy lineage; the hybrid Android/media storage model and AssetId-not-path rule are newer owner-confirmed details. |
| INV-NEW-023 | INV-OLD-070/136/140/163 | NEW DETAIL: 30-day editable-project retention and restore/permanent-delete lifecycle are not established by legacy CRUD/delete-with-confirmation behavior. |
| INV-NEW-024 | INV-OLD-070/139/163 | PARTIAL: create/editable project metadata has legacy lineage; Test versus Exam, grade-filtered subjects and structured period metadata are newer owner-confirmed requirements. |
| INV-NEW-025 | INV-OLD-016/070/075/152 | MATCH/REFINEMENT: project and PDF are distinct artifacts; legacy embedded-project-in-PDF behavior is recorded as baseline evidence, not the target lifecycle. |
| INV-NEW-026 | INV-OLD-045/048/066/079 | PARTIAL: future extensibility and service separation have lineage; no fixed engine maximum and AI as post-Release-1 candidate are new owner-approved clarifications. |
| INV-NEW-027 | INV-OLD-032/081/150/151 | PARTIAL: broad Yemeni curriculum scope appears in legacy requirements; one shared multi-track data foundation with track/edition/year metadata is a newer owner-approved architecture direction. |
| INV-NEW-028 | INV-OLD-045/048/066/079/081 | NEW DETAIL: 15-domain future school-platform expansion is a forward compatibility constraint, not a legacy approved implementation scope. |
| INV-NEW-029 | INV-OLD-078/082/091/094/102/153/154 | MATCH/REFINEMENT: audit closure of five shared systems is a later planning result. It does not supersede technical readiness or implementation evidence. |
| INV-NEW-030 | INV-OLD-077/082/091/094/154/155 | NEW STATUS RECONCILIATION: current READY/CLOSED specification states are later audit results, not legacy requirements and not production acceptance. |
| INV-NEW-031 | INV-OLD-082/091/094/154 | NEW AUDIT OUTPUT: R0–R7 documentation-only cross-boundary audit completion has no direct legacy feature equivalent. |
| INV-NEW-032 | INV-OLD-066/077/079/094 | PARTIAL: future extensibility and contracts are legacy themes; the Future Compatibility Matrix is a newer planning artifact with detail still open. |
| INV-NEW-033 | INV-OLD-004/005/006/077/094 | MATCH/REFINEMENT: unified document model and stable relationships are legacy lineage; Core's sole logical canonical envelope and final admission authority are newer precise ownership decisions. |
| INV-NEW-034 | INV-OLD-004/006/008/043/094 | NEW DETAIL: immutable exact candidate, canonical fingerprint and expected base revision admission receipt are not specified by the legacy inventory. |
| INV-NEW-035 | INV-OLD-005/006/036/038/039/085/101 | MATCH/REFINEMENT: semantic identity/order ownership and the rule that fragments/visible numbering are not identity refine legacy stable IDs and reorder preservation. |
| INV-NEW-036 | INV-OLD-008/043/064/075/132/153 | MATCH/REFINEMENT: schema compatibility and non-destructive migration are legacy requirements; separated version domains and owner-specific deterministic migration are newer contracts. |
| INV-NEW-037 | INV-OLD-005/007/031/032/101/105 | PARTIAL: typed domain ownership is a newer formalization of legacy entities/styles/math and preservation. Exact schemas and validators remain open. |
| INV-NEW-038 | INV-OLD-004/005/017/018/094 | NEW DETAIL: explicit exclusions from Core lifecycle (transaction coordinator, asset manager, dispatcher, output owner) are newer boundary decisions. |
| INV-NEW-039 | INV-OLD-082/091/094/154 | NEW STATUS: Core L1/L2/L3 maturity assessment and C-L2-A…E scope boundaries are audit outcomes, not old feature requirements or technical closure. |
| INV-NEW-040 | INV-OLD-020/077/078/094/105/113 | PARTIAL: central Undo/Redo is legacy lineage; CH planning closure, Phase Hold behind Core and separate authorization are newer governance/status decisions. |
| INV-NEW-041 | INV-OLD-020/038/041/043/060 | PARTIAL: legacy Undo/Redo and preservation imply reversible operations; engine-owned exact inverse/replay semantics and stable accepted outcomes are newer contracts. |
| INV-NEW-042 | INV-OLD-008/043/064/065/075/132/153 | MATCH/REFINEMENT: data integrity/recovery and migration are legacy obligations; the explicit audit-closed but production-conformance-not-established status is new evidence qualification. |
| INV-NEW-043 | INV-OLD-040/073/087/102/110/141 | MATCH/REFINEMENT: multi-page behavior is legacy; the explicit current whole-question-only reflow limitation and partial maturity status are current production findings. |
| INV-NEW-044 | INV-OLD-016/018/033/059/102/110/112/152/153 | MATCH/REFINEMENT: PDF fidelity/preservation are legacy requirements; current raster-capture gap and not-ready status are later source-audit evidence. |
| INV-NEW-045 | INV-OLD-042/044/076/113/143/154/161 | MATCH — evidence/status discipline: legacy test/parity rules support the current prohibition on equating audit closure with production acceptance. |

### Batch 16 reconciliation findings

1. **New-only policy/architecture detail is legitimate:** Bundle B delivery/history policy, Core admission receipt, explicit Core exclusions, retention/purge unresolved state and the 12-domain/36-allocation audit output have no exact legacy feature equivalent. They must remain because they were later owner-approved or are current audit findings, not be forced into old requirement wording.
2. **Partial lineage is not duplication:** many current decisions refine older requirements (stable identity, marks, output, migration, geometry and parity). Keep one current canonical decision while preserving all older source provenance.
3. **No legacy requirement was found that authorizes the new-only technical details by itself.** Their authority is the newer owner-approved current register and source documents.
4. **No L1/L2/L3 allocation is performed here.** This is reverse provenance matching only.

### Progress after batch 16

- Completed reverse provenance matching for INV-NEW-001…045.
- Separated legacy lineage from new owner policy, audit outputs and newly formalized contracts.
- Identified the need to keep whole-document retention/purge, Bundle B, admission receipt and Core lifecycle exclusions as distinct current-only records.
- Remaining reverse crosswalk: INV-NEW-046…133, then adversarial duplicate/supersession/omission/provenance review.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.33 R1/R2 — Reverse crosswalk of current records INV-NEW-046…088 to legacy provenance, batch 17 (2026-12-02)

### Reverse crosswalk: INV-NEW-046…088

| Current ID | Legacy provenance / disposition | Reverse-match result |
|---|---|---|
| INV-NEW-046 | INV-OLD-006/021/022/056/074/075/138/140 | MATCH/REFINEMENT: image identity and preservation have legacy lineage; immutable AssetId independent of path/filename/hash is a newer precise contract. |
| INV-NEW-047 | INV-OLD-021/056/074/138 | MATCH/REFINEMENT: gallery import-by-copy aligns with legacy local-copy behavior; optional external SAF linking is a new advanced mode, not a legacy default. |
| INV-NEW-048 | INV-OLD-008/043/064/074/132/153 | PARTIAL: safe import and preservation have lineage; staged verification/recovery before Core admission is a new safety contract. |
| INV-NEW-049 | INV-OLD-021/022/038/043/056/138/140 | PARTIAL: preserving image references is legacy; relationship-aware deletion without silent cascade/orphan cleanup is a new explicit lifecycle safeguard. |
| INV-NEW-050 | INV-OLD-023/056/074/138/140 | NEW DETAIL: 30-calendar-day managed-asset trash, UTC expiry and idempotent cleanup are not specified by legacy image CRUD. |
| INV-NEW-051 | INV-OLD-008/043/075/132/153 | MATCH/REFINEMENT: backup/restore and schema compatibility are legacy obligations; versioned manifest-plus-bytes, staged restore and rollback are newer technical contracts. |
| INV-NEW-052 | INV-OLD-056/074/138/140 | NEW OPEN DECISION: the app-specific storage versus Android/media user-visible category conflict is not resolved by legacy local-copy behavior. |
| INV-NEW-053 | INV-OLD-077/091/092/094 | NEW AUDIT OUTPUT: E6 level allocation and 39 test specifications are later planning/acceptance artifacts, not legacy features or executed tests. |
| INV-NEW-054 | INV-OLD-043/074/075/132/153 | MATCH/REFINEMENT: legacy backup/restore requirement is sharpened into a mandatory real managed-asset round-trip at E6 L1. |
| INV-NEW-055 | INV-OLD-022/024/084/138 | MATCH/REFINEMENT: image editing and edit mode have legacy lineage; allowlisted release-one operations and mandatory original preservation are newer scope controls. |
| INV-NEW-056 | INV-OLD-021/074/138/152/153 | NEW DETAIL: source/derived relationship and avoidance of unnecessary PDF-page-image duplication are specific E6 representation safeguards absent from the legacy inventory. |
| INV-NEW-057 | INV-OLD-005/021/038/072/074/085/138 | MATCH/REFINEMENT: image insertion and content preservation are legacy; ordered mixed text/image blocks within a logical question are a newer E7 semantic requirement. |
| INV-NEW-058 | INV-OLD-006/009/036/038/039/051/085/087/127/146 | MATCH/REFINEMENT: identity-preserving reorder and grade associations are legacy; stable logical question/part identity independent of position/page/list index is now explicit. |
| INV-NEW-059 | INV-OLD-009/051/087/127/146/147 | MATCH/REFINEMENT: grade/total preservation is legacy; one canonical mark owner and derived totals are newer domain rules. |
| INV-NEW-060 | INV-OLD-006/008/036/037/038/041/043/085/132 | MATCH/REFINEMENT: move/copy/restore/reorder preservation has direct legacy lineage; explicit identity, relationship, asset and provenance policies are more precise current contracts. |
| INV-NEW-061 | INV-OLD-077/082/091/094/143 | NEW STATUS: E7's functional/specification audit closure is a later owner-declared audit state; it is not a legacy product capability or production acceptance. |
| INV-NEW-062 | INV-OLD-040/073/087/110/141 | MATCH/REFINEMENT: legacy multi-page requirements exist, but legal question split/continuation was never established. The current unresolved boundary prevents accidental inference from segment fields. |
| INV-NEW-063 | DUPLICATE SCOPE POINTER — E5 product identity and Grades 1–9 scope are already defined by canonical record INV-NEW-015; retained for provenance only | DUPLICATE OF INV-NEW-015 — no independent feature or scope | E5 | Unified Register §8.0-A. Preserve this ID as historical traceability to the same owner-approved E5 product identity: chemistry authoring and scientific validation for Yemeni Grades 1–9, any in-scope question form, with ordinary text authoring available when a specialist tool is absent. INV-NEW-015 is the single canonical current scope and controls C1–C4/F1–F4, dependencies and level boundaries. |
| INV-NEW-064 | INV-OLD-077/093/099/155/156 | NEW REDESIGN: the current C1–C4 decomposition supersedes the historical C1–C6 component proposal where it conflicts; preserve old IDs only as history. |
| INV-NEW-065 | INV-OLD-093/099/114 | PARTIAL: chemistry authoring/formula/equation/validation are legacy scope; the F1–F4 release-one set and shared-service F5 boundary are newer decomposition. |
| INV-NEW-066 | INV-OLD-017/021/024/027/032/035/093 | NEW DETAIL: one primary question editor with inline typed chemical objects and an optional replaceable specialist surface is a current C1 design; old hybrid editing or standalone formula UI does not define it. |
| INV-NEW-067 | INV-OLD-031/032/034/035/093 | PARTIAL: formula and symbol support is legacy; typed element/group/subscript/superscript/ionic-charge semantics and source round-trip are new C2 detail. |
| INV-NEW-068 | INV-OLD-032/093/099 | NEW DETAIL: parse, scientific check and balance are separate C3 operations; coefficients-only proposed changes and teacher acceptance are not implied by generic equation support. |
| INV-NEW-069 | INV-OLD-032/081/105/156 | NEW DETAIL: local versioned curriculum knowledge and explainable advisory findings are a specific C4 design; unsupported content remains authorable. |
| INV-NEW-070 | INV-OLD-008/043/048/064/065/075/132 | MATCH/REFINEMENT: local/offline authoring and data safety have legacy lineage; E5's explicit no-network dependency for core workflows is a newer release-one invariant. |
| INV-NEW-071 | INV-OLD-091/093/094/099/155 | NEW STATUS/BOUNDARY: E5's replacement L1/L2/L3 criteria are owner-approved and supersede older level allocations; no legacy evidence establishes implementation. |
| INV-NEW-072 | INV-OLD-077/078/093/094/102 | PARTIAL: engine and platform ownership have legacy lineage; mandatory versus conditional E5 dependencies and non-blocking E1/E3/E6 roles are newer precise dependency rules. |
| INV-NEW-073 | INV-OLD-097/099/155/156 | MATCH/REFINEMENT: legacy technology research and license-driven selection are preserved; native-first bounded comparison replaces unconditional WebView/JSME assumptions. |
| INV-NEW-074 | INV-OLD-042/044/076/113/135/143/156 | MATCH/REFINEMENT: test/acceptance discipline is legacy; C1–C4/E5 suite IDs and distinction between approved specification and executed tests are new evidence controls. |
| INV-NEW-075 | INV-OLD-093/099/155/156 | NEW SUPERSESSION CONTROL: historical E5 C1–C6, old levels and technology/dependency statements are explicitly marked superseded; this is a current authority rule rather than a new product feature. |
| INV-NEW-076 | INV-OLD-077/082/091/095…098/142 | NEW STATUS RECONCILIATION: current E1–E4 specification baselines are READY; old scope/ownership lineage exists, but READY does not imply production implementation or device/output acceptance. |
| INV-NEW-077 | INV-OLD-072/077/095/102/142 | MATCH/REFINEMENT: page workspace, coordinate transforms and generic interaction are legacy; camera, hit-testing and strict separation from content/persistence/output ownership are current E1 boundaries. |
| INV-NEW-078 | INV-OLD-077/091/095/142 | NEW MATURITY DETAIL: E1 L1/L2/L3 criteria specify minimum versus complete interaction maturity; the old minimum-core statement did not define all current acceptance detail. |
| INV-NEW-079 | INV-OLD-025/026/027/028/029/030/096/109/131/137/145/162 | MATCH/REFINEMENT: Arabic/English text and rich editing have legacy lineage; explicit E2 ownership of source, paragraph/run direction, shaping, typography, caret, selection and measurement separates it from E7 question semantics. |
| INV-NEW-080 | INV-OLD-023/025/026/027/028/029/030/096/109/145 | MATCH/REFINEMENT: independent text formatting/span enlargement and BiDi have legacy lineage; TextBlock + TextRun is the accepted conceptual model, while versioned payload and implementation remain open. |
| INV-NEW-081 | INV-OLD-019/023/027/028/029/030/131/137/145/162 | PARTIAL: advanced typography/font management and rich clipboard are later E2 L3 maturity capabilities. They do not promote every legacy font or spinner behavior to release-one scope; licensing and field-specific kashida evidence remain open. |
| INV-NEW-082 | INV-OLD-031…035/097/156 | MATCH/REFINEMENT: math symbols, equations, variables and matrices are legacy scope; typed expression/AST/matrix ownership and replaceable CAS are current E3 boundaries. |
| INV-NEW-083 | INV-OLD-032/034/035/097 | NEW SCOPE CLARIFICATION: calculus is explicitly deferred; the old broad curriculum/equation statement does not silently authorize calculus or unlimited symbolic domains. |
| INV-NEW-084 | INV-OLD-093/097/099/155/156 | MATCH/REFINEMENT: math/chemistry-only WebView isolation has legacy lineage; Flutter/Dart canonical authority and no automatic WebView dependency are now explicit. |
| INV-NEW-085 | DUPLICATE/REFINEMENT POINTER — E4 dynamic 2D Release-One scope is already defined by canonical record INV-NEW-014 | DUPLICATE OF INV-NEW-014 — retain unique source traceability, no independent feature | E4 | Geometry Research owner-approved scope and Unified Register §7.1–7.2. Retain as a source pointer for the same complete dynamic 2D educational geometry scope: dependency/recomputation, construction, constraints, measurement, transformations, vector rendering, interaction, snapping/alignment, layers/groups, validation and recovery. E4 owns geometric meaning; E1 owns page/canvas placement and gestures. INV-NEW-014 is the single canonical E4 scope and also records the pre-launch 3D boundary. |
| INV-NEW-086 | INV-OLD-062/063/098/106/107/108 | NEW ACCEPTANCE DETAIL: exact E4 L1/L2/L3 criterion and test counts are later owner-approved specifications, not executed tests or legacy requirements. |
| INV-NEW-087 | INV-OLD-098/106/107/151 | PARTIAL: legacy geometry/3D future direction exists; operational 3D is explicitly excluded before launch, with only architecture foundation permitted. |
| INV-NEW-088 | INV-OLD-062/063/064/098/106/107/108/129/130 | MATCH/REFINEMENT: accuracy/precision and geometric correctness are legacy concerns; E4 now requires centralized tolerances, semantic identity, deterministic recomputation, failure atomicity and viewport-independent vector output. |

### Batch 17 reconciliation findings

1. **E6 and E5 records largely refine legacy capabilities:** import, images, formulas and equations existed as broad requirements; the current records add stable identities, typed semantics, lifecycle safety, offline guarantees and bounded technology gates.
2. **New acceptance specifications are not legacy feature duplicates:** E6's 39-test mapping, E4 criterion/test counts, E5 suite IDs and audit-closure states are current planning/evidence artifacts and must not be treated as executed tests.
3. **Historical E5 scope is explicitly superseded where conflicting:** retain traceability to old chemistry requirements, but current C1–C4/F1–F4 and Grades 1–9 authority controls.
4. **No L1/L2/L3 allocation is performed here.** This batch is reverse provenance matching only.

### Progress after batch 17

- Completed reverse provenance matching for INV-NEW-046…088.
- Mapped current E6/E7/E5/E1–E4 decisions to their legacy origins or marked them as new owner-approved detail.
- Preserved E5 supersession, E4 acceptance-specification versus execution distinction, and E6 lifecycle/storage decisions.
- Remaining reverse crosswalk: INV-NEW-089…133, then adversarial duplicate/supersession/omission/provenance review.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.34 R1/R2 — Reverse crosswalk of current records INV-NEW-089…133 to legacy provenance, batch 18 (2026-12-02)

### Reverse crosswalk: INV-NEW-089…133

| Current ID | Legacy provenance / disposition | Reverse-match result |
|---|---|---|
| INV-NEW-089 | INV-OLD-082/083/091/114/115/154 | MATCH: Phase 3 closed-planning, implementation/parity and teacher-workflow acceptance refine the old phase and roadmap boundaries. |
| INV-NEW-090 | INV-OLD-041/042/044/082/115/143/161/163 | MATCH: Level 2 legacy parity is the detailed implementation/evidence workstream required by the old no-regression and feature-audit rules. |
| INV-NEW-091 | INV-OLD-083…087/127/138 | MATCH: the three teacher-requested features have direct legacy lineage; current timing keeps contracts in Phase 2 and implementation in early Phase 3, while Issue #22 remains separately trigger-controlled. |
| INV-NEW-092 | INV-OLD-077/083/114/115 | MATCH: the eight Source 01 packages are later decomposed Phase 3 implementation packages from the old engine/teacher scope. |
| INV-NEW-093 | INV-OLD-055/072/089/116/137 | MATCH: structured table editing refines the old table/content formatting requirements and video-derived source workflow. |
| INV-NEW-094 | INV-OLD-002/024/072/083/084/088 | MATCH/REFINEMENT: shared select-then-edit-pencil lifecycle formalizes the old clear editing-mode and accidental-movement safeguards. |
| INV-NEW-095 | INV-OLD-072/083/089/116 | NEW DETAIL: the specific matching-question («صل») authoring flow is derived from the video/source workflow; the old inventory has no equally precise matching-question acceptance record. |
| INV-NEW-096 | INV-OLD-049…060/054/055/090/117/141 | MATCH: common editor/page controls refine the old template, page and PDF workflows, subject to protected-template limits. |
| INV-NEW-097 | INV-OLD-070/139 | SUPERSESSION: the old PDF-filename-only creation-screen requirement is superseded by the owner-confirmed structured Test/Exam creation flow in INV-NEW-024. |
| INV-NEW-098 | INV-OLD-013…015/049…061/098/129/130/133/146…148 | MATCH: protected-template authority and page-setting constraints refine the extensive legacy template geometry/field requirements. |
| INV-NEW-099 | INV-OLD-003/009/051/054/087/127/146/147 | MATCH: Issue #22's grading/multi-page-total package is a coupled, separately triggered feature with explicit one-page no-change and final-page replacement semantics. |
| INV-NEW-100 | INV-OLD-045…048/121/122/140 | PARTIAL: Pro readiness and service isolation have legacy lineage; the Trial/Base/Pro License Center, entitlement/security/offline and readiness-driven paid launch model are newer product decisions. Permanent remote release-control (INV-OLD-121) is not covered by this item. |
| INV-NEW-101 | INV-OLD-082/091/115/154/164 | MATCH: Phase 3 remains closed until explicit owner opening and entry gates; roadmap/inventory work does not open implementation. |
| INV-NEW-102 | INV-OLD-072/077/095/142 | NEW PRODUCTION-SOURCE FINDING: current production E1's fixed scene/page-tab limitations were established by later source inspection, not by a legacy feature requirement. |
| INV-NEW-103 | INV-OLD-025…030/096/109/111/112/123…125/145/158/159 | NEW PRODUCTION-SOURCE FINDING: current single-string RTL text editor and absent persisted TextBlock/TextRun behavior are verified current-source gaps against old and new text requirements. |
| INV-NEW-104 | INV-OLD-031…035/097/102/156 | NEW PRODUCTION-SOURCE FINDING: standalone TeX tool and absent integrated typed math workflow are later current-source facts; the old math scope is the target lineage, not proof of production integration. |
| INV-NEW-105 | INV-OLD-098/106…108/151 | NEW PRODUCTION-SOURCE FINDING: standalone four-shape prototype is not the approved dynamic semantic geometry engine. |
| INV-NEW-106 | INV-OLD-031/032/093/099/155/156 | NEW PRODUCTION-SOURCE FINDING: isolated chemistry editor and string formula display do not satisfy the current C1–C4/F1–F4 target. |
| INV-NEW-107 | INV-OLD-021/022/056/074/075/092/100/138/140 | NEW PRODUCTION-SOURCE FINDING: current path-based/distributed assets do not implement the accepted E6 AssetId lifecycle. |
| INV-NEW-108 | INV-OLD-005/006/009/018/036…040/072/085/101/108/150/151 | NEW PRODUCTION-SOURCE FINDING: current generic ExamElement/questionGroupId model is not the approved typed E7 question aggregate and ordered mixed-content model. |
| INV-NEW-109 | INV-OLD-009/038/051/058/064/126/127/147 | NEW VERIFIED DEFECT: side-label reconstruction/new-question data loss is a current source finding. Side-label loss must not be misreported as canonical mark loss. |
| INV-NEW-110 | INV-OLD-040/073/087/110/141 | NEW PRODUCTION-SOURCE FINDING: current one-segment-per-question reflow and three-page cap are implementation limitations, not approved semantic page-flow rules. |
| INV-NEW-111 | INV-OLD-042/044/076/113/135/143/157…161 | MATCH: the old feature/test evidence rules are generalized into the current prohibition on treating PoCs, authored tests or source presence as production acceptance. |
| INV-NEW-112 | INV-OLD-016/018/033/059/102/110/112/141/152/153 | MATCH/REFINEMENT: old PDF fidelity and preservation requirements are contrasted with the current raster-plus-project-payload implementation limitation. |
| INV-NEW-113 | INV-OLD-008/009/036/038/043/064/075/109/128/132 | NEW EVIDENCE DISTINCTION: model serialization tests can pass while editor reconstruction loses fields before serialization; this specific source-path distinction is not stated in the old inventory. |
| INV-NEW-114 | No legacy product requirement equivalent; current build-repository Issues #4–#16 | NEW LIVE EVIDENCE: actual owner-evidence requests and their open/unassigned status are current governance evidence, not product capabilities. |
| INV-NEW-115 | DUPLICATE APPROVAL/STATUS PROVENANCE POINTER — Bundle B policy is canonically defined in INV-NEW-008 | DUPLICATE OF INV-NEW-008 — approval evidence only; not a second policy | Command & History, Persistence, Document Core | Owner comments on Issues #19 and #20, Round 42. The Project Owner's approval of the complete Bundle B policy package and interruption matrix is provenance for INV-NEW-008. Issue #19 remains open for CH/Persistence technical evidence; Issue #20's owner-policy question is resolved but the issue remains open for technical reconciliation. Keep this ID for chronology and source traceability; do not count it as a separate policy. |
| INV-NEW-116 | No direct legacy policy equivalent; current build Issues #19/#20 | NEW STATUS/OWNER DECISION: the owner policy decision is resolved, while technical reconciliation remains open. |
| INV-NEW-117 | INV-OLD-020/041/094/113 are only broad lineage; no exact inverse/replay declarations | NEW LIVE EVIDENCE: engine-owner inverse/replay and delegate-routing requests remain unanswered. |
| INV-NEW-118 | INV-OLD-003/009/051/087/127/146/147 | NEW IMPLEMENTATION/CI EVIDENCE: PR #1 merge and exact CI run are later implementation evidence for grade entry/total behavior; no legacy source establishes the build-repository PR or handset trigger. |
| INV-NEW-119 | INV-OLD-051…054/087/127/146/147/148 | NEW IMPLEMENTATION/CI EVIDENCE: PR #3 merged behavior and CI are later source facts; visible template changes still conflict with protected v1.2 unless a controlled owner amendment exists. |
| INV-NEW-120 | INV-OLD-095/142/157 are related only at E1/page-workspace level | SUPERSEDED STATUS CLAIM: this record's "no current-head CI run found" is corrected by INV-NEW-124, which records the exact-head push run and uploaded artifact. Keep INV-NEW-120 for PR scope/draft status, and the stale CI sentence has now been corrected in the primary row; INV-NEW-124 retains the exact-head artifact evidence. |
| INV-NEW-121 | INV-OLD-094/095/142 are only architectural lineage; build PR #21 is new evidence | NEW LIVE IMPLEMENTATION EVIDENCE: PR #21 is an open draft workflow correction with passing application-only checks; it is not a legacy feature and not production acceptance. |
| INV-NEW-122 | INV-OLD-004/094/102 are only broad Core/PDF lineage; build PR #22 is new evidence; SRC-NEW-129 | NEW LIVE IMPLEMENTATION EVIDENCE: bounded Core/G3 prerequisite scope is owner-authorized but draft/unmerged and technically open. PR #22 has no exact-head CI run; Core remains OPEN and G3 NOT MET. |
| INV-NEW-123 | INV-OLD-087/127 | MATCH: the owner-notified handset-install trigger is independent from build/merge/CI evidence; this is a sharpened release-control safeguard. |
| INV-NEW-124 | INV-OLD-095/142/157 are only broad E1 lineage; build PR #2 exact-head run is new evidence; SRC-NEW-153 | NEW CORRECTIVE CI EVIDENCE: exact PR #2 head passed Analyze/Test/Build and uploaded a Release APK Artifact in Run #198. It corrects INV-NEW-120's stale no-run/no-artifact checkpoint but does not imply merge or handset acceptance. |
| INV-NEW-125 | INV-OLD-040/073/087/109/110/141/146 | NEW VERIFIED CURRENT-MAIN DEFECT: fixed seven-per-page ordinal arithmetic conflicts with variable Page Flow ordinals and the approved no-skip question sequence. |
| INV-NEW-126 | INV-OLD-009/051/053/087/127/146/147 | NEW VERIFIED CURRENT-MAIN ARCHITECTURE MISMATCH: free-form sideLabelLeft is not a typed canonical Question/Part mark; retain the protected blank-field conflict and typed mark requirement. |
| INV-NEW-127 | INV-OLD-009/038/064/075/127/132 | NEW VERIFIED CURRENT-MAIN DEFECT: grade input can be lost on new-question creation; the older persistence requirement supplies the expected behavior, but not this code-path proof. |
| INV-NEW-128 | INV-OLD-008/009/043/075/128/132 | NEW VERIFIED CURRENT-MAIN MIGRATION GAP: positional legacy questionGrades are not migrated to stable question identity on current main; PR #2 branch evidence is not main evidence. |
| INV-NEW-129 | INV-OLD-051/054/087/127/146/147 | NEW VERIFIED CURRENT-MAIN BEHAVIOR CONFLICT: final-page fixed six-slot reservation can displace a real question; approved no-question-displacement semantics take precedence. |
| INV-NEW-130 | INV-OLD-006/009/036…040/043/051/058/087/127/132 | NEW DRAFT COMPARATIVE FINDING: PR #2 is a stronger candidate for variable page ordinals, stable IDs and migration, but remains unmerged and still lacks a typed canonical mark field. |
| INV-NEW-131 | INV-OLD-003/009/051/053/087/127/146/147 | NEW MERGE-SEQUENCE FINDING: grade input moved from formatting page in PR #1 to question editor in PR #3; the live Issue #22 and protected template conflict remains unresolved. |
| INV-NEW-132 | INV-OLD-049…061/128…133/146…148 | NEW VERIFIED CURRENT-MAIN TEMPLATE CONFLICT: visible side labels/lower-strip capsules occupy regions whose v1.2 requirements specify blank handwriting fields. |
| INV-NEW-133 | INV-OLD-051/054/087/127/146/147 | NEW OWNER-ATTRIBUTED WORDING AMENDMENT: «الدرجة الكلية» is recorded in the later 12-item matrix; it needs controlled synchronization with v1.2/Issue #22 before closure. |

### Batch 18 reconciliation findings

1. **Current-only records are not omissions:** live Issues/PRs, exact production-source gaps, current code defects, Round 42 policy and later owner amendments are new evidence or policy that did not exist in the legacy repository.
2. **One stale record requires controlled correction:** INV-NEW-120's statement that no current-head PR #2 CI run existed is superseded by INV-NEW-124. The record is retained for PR scope/draft state, but the stale CI assertion must be marked superseded or corrected without deleting provenance.
3. **Implementation evidence remains separate:** INV-NEW-118/119/121/122/124 do not create product requirements and cannot satisfy Issue #22's handset trigger or protected-template amendment process.
4. **No L1/L2/L3 allocation is performed here.** This completes reverse provenance matching for the current INV-NEW sequence; the adversarial duplicate/supersession/omission audit remains.

### Progress after batch 18

- Completed reverse provenance matching for INV-NEW-089…133.
- Every current INV-NEW record now has an explicit legacy-lineage or current-only provenance disposition across batches 16–18.
- Identified the stale PR #2 CI statement in INV-NEW-120 and its correction in INV-NEW-124.
- Distinguished new live governance evidence, owner policies, source gaps, code defects and CI records from product feature approvals.
- Remaining work: audit the complete 295-record inventory for duplicate current IDs/semantics, conflicting status/approval claims, missing source IDs, stale references and unmapped source documents; inspect the actual current requirements/closure documents and verify unresolved live evidence before closing the inventory.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.35 R0/R1/R2 — Adversarial source-authority audit: release control, License Center, and requirements v1.2 (2026-12-02)

### Newly verified primary sources

| Source ID | Repository / ref | File | Blob SHA | Authority and finding |
|---|---|---|---|---|
| SRC-OLD-056 | Legacy / main | `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` | `7343cb346377b30058b7a37e5d52c7c8098efb28` | Approved permanent release-control/update principle; minimum Remote Release & Update Gate is a Phase 2 hard prerequisite before the first public APK; implementation explicitly pending |
| SRC-NEW-056 | Build / phase-2-engine-map | Same ADR-002 path | `b8d868a56cbd2f3522d616d2153672daef4ae245` | Corrected four-phase placement; permanent remote release-control invariant and Phase 2 pre-public-APK gate retained; Phase 2.5 and standalone Monetization-Ready entry checkpoint explicitly abolished |
| SRC-OLD-057 | Legacy / main | `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` | `4bf3cd112abe0976d59217ce185380944d2da2f3` | User-approved Trial/Base/Pro and License Center product decisions; older phase placement requires reconciliation |
| SRC-NEW-057 | Build / phase-2-engine-map | Same ADR-001 path | `817ab461be92e8b482a1b6fb7a8f2949d0b42fda` | Corrected four-phase placement; Trial/Base/Pro and License Center product direction retained; Phase 3 entry separated from paid-launch readiness; no standalone Monetization-Ready entry checkpoint |
| SRC-OLD-058 | Legacy / main root | `REQUIREMENTS_SPEC_v1.2.md` | `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e` | Authoritative approved Requirements Specification v1.2; 838 lines; includes explicit approval and controlled-change rules, grade-grid semantics and GH-022 package |
| SRC-NEW-058 | Build / phase-2-engine-map | `docs/requirements/REQUIREMENTS_SPEC.md` | `20bf11a6977187366d823523805e35c9335df4b4` | Branch-local v1.1 copy; historical, not the controlling approved v1.2 baseline |
| SRC-NEW-059 | Build / phase-2-engine-map | `docs/requirements/EXAM_TEMPLATE_LAYOUT_REQUIREMENTS.md` | `bc9132ecf46e84b4d7aa4efbd0fcf32caf4a4fad` | Complementary user-confirmed template requirements; explicitly not a measured layout specification or implementation/test report |
| SRC-NEW-060 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_FINAL_CLOSURE_REVIEW.md` | `920c3f188407ae650f25d08bd9207f04c66d465f` | Historical closure snapshot; its 2026-11-19 baseline/status statements must be reconciled against later 2026-12-02 engine/shared-system registers and roadmap updates |
| SRC-NEW-061 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` | `72104d7db78a3a85293ac8401b9063de4c817ab8` | Chronological roadmap with old Phase 2.5 insertion history and later corrections; historical sections are not independently controlling over the current four-phase owner decision |
| SRC-OLD-059 | Legacy / main | `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md` | `7145ade7cd0d7c22c4ce3590bf0f33d756f108f0` | Historical Phase 2.5 scope/exit artifact; retained for provenance only after the owner abolished Phase 2.5 |

### Corrected release-control crosswalk

| Inventory ID | Corrected disposition | Controlling source and reconciliation |
|---|---|---|
| INV-OLD-121 | **MATCH — not a current-source gap** | ADR-002 in both repositories explicitly approves a permanent owner-controlled remote release/update path for every distributable Android release. Its minimum Remote Release & Update Gate is a Phase 2 hard prerequisite before the first public APK. The previous batch 15 "GAP" classification is superseded by this source discovery. |
| INV-NEW-134 | **NEW CANONICAL CURRENT RECORD — approved release invariant; implementation pending** | No version may be publicly distributed without an owner-controlled HTTPS policy endpoint, remotely managed version/minimum-version and optional/mandatory policy, safe APK download/integrity/package/signature checks, Android installer handoff, offline/failure/recovery behavior, stable package/signing continuity and release tests. The minimum gate belongs in Phase 2; the full License Center/dashboard remains Phase 3 during the free pilot; paid launch is readiness-driven and requires explicit owner authorization. This is a release-control workstream, not an eighth engine and not permission to implement/deploy/bill now. |
| INV-NEW-100 | **SOURCE ENRICHMENT — no duplicate License Center record created** | ADR-001 in both repositories supports the Trial/Base/Pro entitlement model, device policy, manual payment, dashboard, offline/data protection, security and readiness-driven paid launch. Retain INV-NEW-100 as the canonical product work package; add the ADR sources to its provenance. |
| INV-OLD-126 | **HISTORICAL CI POLICY SNAPSHOT — not the current release-control requirement** | The old "artifact upload disabled" statement concerns a specific earlier workflow state and is superseded as a current universal claim by the later exact-head PR #2 run/artifact evidence in INV-NEW-124. It does not alter the ADR-002 release gate. |

### Critical supersession and source-authority findings

1. **Phase 2.5 is abolished.** ADR-001, ADR-002, the legacy Phase 2.5 scope/exit file, and historical portions of the roadmap still mention Phase 2.5 and/or a mandatory Monetization-Ready checkpoint after Phase 2. Those phase/checkpoint references are historical and superseded by the current owner-approved four-phase structure. Do not restore Phase 2.5 or insert a separate pre-Phase-3 monetization phase. The underlying approved product decisions remain valid only where they do not conflict with the current roadmap.
2. **ADR-002's Phase 2 release gate survives the phase correction.** The minimum Remote Release & Update Gate remains a Phase 2 hard prerequisite for the first public APK. The full License Center and dashboard remain Phase 3; no paid activation is permitted before commercial readiness and explicit owner authorization.
3. **ADR-001 is not an unconditional monetization gate.** Its Trial/Base/Pro model and paid-readiness safeguards remain product direction. Its former phase 2.5 / mandatory Monetization-Ready checkpoint placement is superseded. No licensing implementation, paid hosting, billing, payment processing or dashboard deployment is authorized by the ADR alone.
4. **Requirements authority discrepancy:** the controlling approved baseline is `REQUIREMENTS_SPEC_v1.2.md` on legacy `main` (SRC-OLD-058). The build branch contains only a `docs/requirements/REQUIREMENTS_SPEC.md` v1.1 copy (SRC-NEW-058), which must not replace or silently downgrade v1.2. The v1.2 file is not present in the inspected build-branch root. Keep the v1.2 source as the authority for requirements/template decisions; a mirrored copy may be considered only through a separately controlled repository update.
5. **Template companion file is not measurement authority.** SRC-NEW-059 records user-confirmed field roles and visual constraints but explicitly requires measurements from the actual v2 image asset. Do not infer geometry from prose or approximate screenshots.
6. **Closure-document precedence:** SRC-NEW-060 is a historical closure snapshot, not the current final status authority. Use the current roadmap, current seven-engine register, current shared-system register, and 2026-12-02 three-level/cross-boundary records for present dispositions. Historical CI/branch snapshots must remain commit-scoped.
7. **No duplicate License Center record:** ADR-001 enriches INV-NEW-100; ADR-002 requires a distinct new INV-NEW-134 because the minimum Phase 2 release-control gate is a separate deliverable from the Phase 3 License Center.

### Batch 19 reconciliation findings

- Corrected the false release-control gap from batch 15 using the primary ADR-002 source present in both repositories.
- Added INV-NEW-134 for the Phase 2 minimum Remote Release & Update Gate, with explicit separation from the Phase 3 License Center.
- Added the authoritative v1.2 requirements source and documented the branch-local v1.1 copy discrepancy; no requirements file was overwritten or copied.
- Marked obsolete Phase 2.5 and mandatory Monetization-Ready checkpoint wording as historical/superseded while preserving non-conflicting product and release-control decisions.
- Identified the older final-closure review as a historical snapshot rather than the current technical-status authority.

### Progress after batch 19

- Source-authority audit has covered the primary release-control ADR, License Center ADR, controlling v1.2 requirements, branch-local v1.1 copy, template companion requirements, final closure snapshot and chronological Phase 2 roadmap.
- The previous INV-OLD-121 gap classification is explicitly superseded; its current canonical mapping is INV-NEW-134.
- Remaining adversarial audit: compare the v1.2 requirement sections against all old requirement IDs and later owner amendments; inspect the current four-phase roadmap/closure checklist and remaining specialist source documents; verify all duplicate, supersession and missing-source candidates; then update the final inventory disposition without allocating levels.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.36 R0/R1/R2 — Requirements v1.2 one-to-one audit and OPEN-001…012 traceability, batch 20 (2026-12-02)

### Requirements-version comparison

| Item | Authoritative legacy source | Build-branch copy | Audit result |
|---|---|---|---|
| Approved requirements baseline | `REQUIREMENTS_SPEC_v1.2.md`, legacy `main`, blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e` | `docs/requirements/REQUIREMENTS_SPEC.md`, build `phase-2-engine-map`, blob `20bf11a6977187366d823523805e35c9335df4b4` | v1.2 is controlling; build copy is historical v1.1 and is not an equivalent replacement |
| Number of requirement IDs | 67 unique REQ-* IDs | 62 unique REQ-* IDs | v1.1 copy omits five v1.2 requirement IDs |
| Missing from v1.1 copy | REQ-UI-003; REQ-DATA-006; REQ-PAGE-006; REQ-TEXT-006; REQ-LAYOUT-013 | Not present | All five are present in the current inventory as INV-OLD-003, 009, 015, 030 and 061 respectively |
| Inventory coverage | 67 v1.2 requirement IDs | 67 mapped legacy inventory rows INV-OLD-001…067 | One-to-one audit passed: all 67 requirement IDs occur exactly once as the primary REQ key in the inventory; no missing or multiply-mapped REQ IDs found |
| Approval authority | v1.2 explicitly marked finally approved; controlled change rules in §§17–19 | v1.1 marked approved historically but lacks the five v1.2 updates | v1.1 must not supersede or downgrade v1.2; later owner amendments require controlled provenance and do not silently rewrite v1.2 |

### One-to-one traceability of the 12 v1.2 open items

| v1.2 open item | Existing inventory mapping | Current disposition |
|---|---|---|
| OPEN-001 — actual template dimensions | INV-OLD-010/014/015/058/060/062/129/148; INV-NEW-098/112 | PARTIAL: source/coordinate measurements exist, but exact artifact verification and physical-print measurement remain open. |
| OPEN-002 — extension and final file | INV-OLD-014/016/017/018/060/152; INV-NEW-044/112 | OPEN: source PNG and current raster PDF behavior are recorded; final canonical template/import/export format policy and compatibility acceptance are not fully decided. |
| OPEN-003 — coordinate conversion | INV-OLD-012/103/104/149; INV-NEW-012/035/077 | PARTIAL: P1 axes and P2 future unit are decided; adapters, legacy v1 preservation, P4 angle frame, P6 precision and PDF page mapping still require proof. |
| OPEN-004 — suitable PDF engines | INV-OLD-018/019/033/102/110/152/153; INV-NEW-012/044/073/112 | OPEN: independent PDF & Print architecture is approved, but no final renderer/technology selection or complete fidelity proof is recorded. |
| OPEN-005 — scanned PDF handling/OCR | INV-OLD-016/017/018/102/152/153; no exact current OCR inventory item | GAP: OCR/scanned-PDF support has no current owner-approved scope, acceptance criteria or technology decision. Do not infer OCR from PDF import, text extraction or future AI/platform expansion. |
| OPEN-006 — advanced equations | INV-OLD-031/032/034/035/097; INV-NEW-082/083/063…075 | PARTIAL: current E3 algebra/matrix and E5 formula/equation scopes are separated; calculus is deferred and advanced symbolic scope remains bounded. The legacy broad phrase does not authorize unlimited equation/CAS support. |
| OPEN-007 — moving questions between pages | INV-OLD-036…040/073/085/087/110/141; INV-NEW-011/043/060/062/091/110 | PARTIAL: whole-question movement/reflow is represented; legal question split/continuation remains unresolved. Issue #22 total placement is a separate coupled trigger-controlled package. |
| OPEN-008 — SQLite migration details | INV-OLD-008/043/075/132; INV-NEW-036/042/051/128 | PARTIAL: deterministic non-destructive migration and backup contracts are approved; actual legacy schema adapters, authentic corpus coverage and end-to-end recovery proof remain open. |
| OPEN-009 — fonts and embedding licenses | INV-OLD-019/030/062/145/159/162; INV-NEW-079/081/103/112 | PARTIAL: font references, fallback and output parity are E2/PDF concerns; legacy font files are candidates only. License/redistribution review, font embedding and kashida/metrics parity remain open. |
| OPEN-010 — Pro, points and advertisements | INV-OLD-045…048; INV-NEW-100/134; SRC-OLD-057/SRC-NEW-057 | PARTIAL: Trial/Base/Pro and License Center direction are approved; ad SDK/network is explicitly deferred in ADR-001, and no current points/credits ledger or operational policy has been approved. |
| OPEN-011 — Undo/Redo scope | INV-OLD-020; INV-NEW-008/009/040/041/045/115…117 | PARTIAL: Bundle B defines delivery/history separation and session behavior; CH remains Phase Hold and engine inverse/replay plus executable proof are open. |
| OPEN-012 — supported PDF types | INV-OLD-016/017/018/033/102/110/112/152/153; INV-NEW-012/044/112 | GAP / OPEN: supported input/import/export PDF classes, scanned/vector/text handling, page boxes, encryption/password policy and failure behavior are not consolidated into a complete approved type matrix. |

### Additional requirements-v1.2 findings

1. The authoritative v1.2 file contains 67 requirement IDs, and the current inventory maps all 67 exactly once to INV-OLD-001…067. The v1.1 branch copy has only 62 and omits five approved v1.2 items; this is a repository mirror/version-control gap, not permission to use v1.1.
2. v1.2 §16 has exactly 12 OPEN items. INV-OLD-135 already records the existence of this list; this batch adds the explicit OPEN-001…012 mapping and current disposition without creating 12 duplicate product requirements.
3. v1.2 §17 requires controlled change records and prohibits changing approved requirements without explicit change approval. Later implementation behavior, including PR #3's UI relocation, is not itself a requirements amendment.
4. v1.2 §18.1 records three explicit owner approvals: the exact instruction phrase, the exact school name, and integer-only marks. These remain distinct from technical implementation evidence.
5. v1.2 §21 records GH-022 as PLANNED and locates grade fields in the formatting page. The later PR #1/PR #3 merge sequence and 12-item matrix do not by themselves eliminate the unresolved interface-location conflict; preserve it until an explicit controlled amendment is evidenced.
6. The v1.2 file identifies BASELINE 01 commit `f9262d223f78e7f15d7898201ce00cb87fce2b2b` as the preserved reference. Do not modify that baseline or infer that current main/PR branches are equivalent to it.

### Batch 20 reconciliation findings

- Verified 67/67 requirement IDs against the authoritative v1.2 file and found an exact one-to-one inventory mapping.
- Verified the five v1.2 requirements absent from the build-branch v1.1 copy.
- Added explicit traceability for all 12 v1.2 open items; two remain true current traceability gaps (scanned-PDF/OCR and supported-PDF-type matrix), while the others are partially covered with named remaining proof.
- Preserved the GH-022 formatting-page conflict and the three explicit owner approvals as controlling requirements provenance.
- No new product feature IDs were created by this batch; it adds source and open-item traceability only.

### Progress after batch 20

- Requirements-source audit: complete for v1.2 identity, requirement-ID coverage, version discrepancy, three owner approvals, GH-022 and all 12 OPEN items.
- Remaining: review current four-phase roadmap/closure authority and specialist sources; run final duplicate/current-record/source omissions checks; reconcile any final contradictions without allocating L1/L2/L3.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.37 R0/R1/R2 — Three-level/cross-boundary R0–R7 audit and five-system carry-forward traceability, batch 21 (2026-12-02)

### Newly verified specialist source references

| Source ID | Repository / ref | File | Blob SHA | Authority and evidence boundary |
|---|---|---|---|---|
| SRC-NEW-062 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md` | `b7294095242d3f1277d01819a508135091b15fd6` | Full R0–R7 audit/planning plan; final R7B disposition COMPLETE — PASS WITH NAMED RESERVATIONS; eight outputs indexed; 36 stable allocation IDs across 12 owners; no implementation authorization |
| SRC-NEW-063 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md` | `0354b730e442b56075f0b21278830640ce0f3e8a` | Three-round five-system architecture reconciliation COMPLETE 3/3; CF-01…CF-12 carry-forward; no technical closure implied |
| SRC-NEW-064 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `e7564922567901170b08726b17c6cd1d90164941` | Detailed edge families, R4A–R4C adjudication, historical-edge supersession and evidence limitations; specialist traceability source |
| SRC-NEW-065 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT.md` | `9915e62478e1c4b8076146f920da4c6851e935a5` | Working audit record contains the opening Round 1 baseline; it is not the full R0–R7 completion artifact. SRC-NEW-062 is the final plan/adjudication authority. |

### R0–R7 audit outcome and boundary

1. The full R0–R7 work is recorded in SRC-NEW-062 §§27–35, not solely in the shorter Round 1 working record SRC-NEW-065.
2. R5A records eleven named gap families: GAP-DC-01, GAP-CH-01, GAP-PER-01, GAP-PF-01, GAP-OUT-01, GAP-MD-01, GAP-E7-01, GAP-E6-MAN-01, GAP-PF-E6-01, GAP-RET-01 and GAP-L3-EVID-01. Their owners, current states and later gates are explicit; none is silently closed.
3. R5B confirms three non-equivalent taxonomies: Engine Functional Maturity — Method D; Shared-System Engineering Readiness; and Legacy Checkpoint L1/L2. No taxonomy merge or level move is authorized by the inventory crosswalk.
4. R5C preserves the evidence-state progression: specified → authored → executed → CI-verified → device/output-verified → owner-accepted. No later state may be inferred from an earlier one.
5. R5D classifies prerequisite severity and pre-implementation decisions separately from later L3 proof obligations.
6. R6A–R6C define safe owner-local parallel planning and non-parallelizable boundaries. Core admission precedes Persistence commit; CH production integration remains held behind Core closure and separate authorization; cross-store restore and snapshot-bound output retain their owner gates.
7. R7A indexes eight required audit outputs, and R7B verifies the seven success conditions. The audit/planning deliverable is COMPLETE — PASS WITH NAMED RESERVATIONS. This is not technical closure, production acceptance, implementation authorization or permission to begin the inventory's own L1/L2/L3 allocation.
8. The plan's 36 ALLOC-* records are pre-existing source outputs. They are retained as evidence and are not copied into, or reassigned to, the legacy/current inventory crosswalk at this stage.

### Five-system CF-01…CF-12 crosswalk

| Carry-forward ID | Existing inventory coverage | Remaining source/decision disposition |
|---|---|---|
| CF-01 — Core closure and candidate admission proof | INV-NEW-033…039/045/114; GAP-DC-01 | MATCH: ownership, admission baseline and open evidence gates are recorded. Core remains OPEN / NOT CLOSED. |
| CF-02 — producer-route mediation and no Persistence bypass | INV-NEW-033/037/038/040/041; GAP-CH-01 | PARTIAL: authority boundaries and CH hold are recorded; complete route/no-bypass proof remains open. |
| CF-03 — exact candidate, fingerprint, receipt, CAS/read-back/recovery | INV-NEW-034/036/042; GAP-DC-01/GAP-PER-01 | PARTIAL: approved design baseline exists; executable admission and Persistence proof remains absent. |
| CF-04 — CH lifecycle, History publication/recovery and inverse/replay | INV-NEW-008/009/040/041/115…117; GAP-CH-01 | MATCH at policy/specification level; production implementation remains PHASE HOLD and engine declarations remain outstanding. |
| CF-05 — Persistence conformance, revision/CAS, backup/restore/recovery | INV-NEW-007/036/042/048/051/054; GAP-PER-01 | PARTIAL: owner boundary and contracts recorded; production conformance NOT ESTABLISHED. |
| CF-06 — Page Flow integration, conditional inputs and acceptance | INV-NEW-011/043/062/110; GAP-PF-01/GAP-PF-E6-01 | PARTIAL: derived ownership and known limitations recorded; PF-CF-01…09 remain open and PF-E6 conditional/provisional. |
| CF-07 — PDF snapshot binding, projections, assets, renderer and print acceptance | INV-NEW-012/044/056/102…113; GAP-OUT-01 | PARTIAL: target architecture and current raster gap recorded; PDF & Print remains NOT READY / NOT ACCEPTED. |
| CF-08 — E6 cross-store lifecycle, compensation and crash recovery | INV-NEW-046…056/107; GAP-E6-MAN-01 | PARTIAL: E6 identity/import/delete/trash/backup contracts recorded; manifest/envelope interface and end-to-end cross-store recovery remain open. |
| CF-09 — import/restore/copy/remap routes and admission | INV-NEW-036/048/051/060/128; GAP-DC-01/GAP-E6-MAN-01 | PARTIAL: no-bypass/admission principle recorded; route-specific identity remap and cross-store recovery proof remain open. |
| CF-10 — whole-document retention/purge | INV-NEW-010/023; GAP-RET-01 | OPEN: Project Owner decision remains required. E6's 30-day asset trash is not a document retention policy. |
| CF-11 — output formats, quality/resource limits and acceptance baseline | INV-NEW-012/044/073/074/112; GAP-OUT-01 | PARTIAL: stable snapshot and independent output target recorded; supported-format matrix, measurable limits and physical output acceptance remain open. |
| CF-12 — convert approved architecture into future contracts/OERs/implementation sequence | INV-NEW-005/031/032/114/117; GAP-MD-01/GAP-L3-EVID-01 | MATCH as a planning obligation only; contracts/OER issuance/implementation are not authorized by the audit closure. |

### Adversarial consistency findings

1. **No new ownerless dependency:** R5A/R7B confirms named owners and gates for all listed gap families. This does not close their technical status.
2. **No extra engine/system:** the existing five shared systems and seven engines remain the architecture. Backup/Restore is a workflow with split ownership, not a sixth system.
3. **Method D is not yet fully ratified across all project documents:** it is accepted for E1–E7, but formal cross-document consistency remains a Project Owner gate. Shared-system readiness and Legacy Checkpoint L1/L2 remain separate.
4. **Whole-document retention/purge remains open:** it must not be conflated with E6's 30-day asset trash.
5. **Audit completion does not authorize execution:** R0–R7 closes the documentation-only planning audit with named reservations; it does not close any engine/shared system technically, issue OERs, freeze interfaces, or open Phase 3.
6. **No inventory-level allocation has been performed:** the existing 36 ALLOC-* records are treated as source evidence only. This workstream is still restricted to source inventory and conflict reconciliation.

### Batch 21 reconciliation findings

- Added the full R0–R7 audit plan as a controlling source and distinguished it from the shorter Round 1 working record.
- Mapped all twelve CF carry-forwards to the existing inventory without creating duplicate feature IDs.
- Linked all eleven R5A gap families to their accountable inventory/source records and preserved their open status.
- Confirmed that the current three-level audit has named reservations and is a documentation-only planning closure, not technical or production closure.
- Remaining: inspect any remaining specialist source registers and current four-phase/closure precedence; perform final ID/semantic duplicate, status, supersession and source-omission checks across all 296 inventory records.

### Progress after batch 21

- Three-level/cross-boundary audit source coverage: R0–R7 final artifact verified; eight outputs and 36 stable allocation IDs recorded as source evidence only.
- Five-system CF-01…CF-12 crosswalk: complete at inventory-traceability level; technical carry-forwards remain open as stated.
- The existing Method D and shared-system readiness allocations have not been modified or redistributed.
- Final adversarial source audit and controlled conflict/supersession register remain in progress.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.38 R0/R2 — Future Compatibility Matrix and consolidated engine-register source reconciliation, batch 22 (2026-12-02)

### Newly verified controlling source references

| Source ID | Repository / ref | File | Blob SHA | Authority and boundary |
|---|---|---|---|---|
| SRC-NEW-066 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md` | `f1ebf3123fb4b51d9fd27a76b2818775211bbf03` | Initial compatibility matrix; future capabilities, deferred work packages, shared-system dependencies, candidate boundaries and risk register. Status is INITIAL MATRIX AUTHORED — OWNER REVIEW / REQUIREMENT TRACEABILITY AND CONTRACT DETAIL REMAIN OPEN; it does not independently approve new scope or implementation. |
| SRC-NEW-067 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `fad9d8e21d58418df06087683ca045885ad5de95` | Current consolidated 10,903-line register containing the seven-engine audit in §§1–55 and the five-shared-system audit in §56; controlling owner specifications, approvals, maturity, detailed evidence and current statuses. |
| SRC-NEW-068 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` | `0d691edac9da4f7ffeaa2c4a5648328582fe5fa9` | Pointer-only file. It explicitly states that it is superseded by SRC-NEW-067 and contains no engine audit content. Do not cite it as the substantive current register. |

### Corrected register-source authority

1. The former path `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` is a short pointer/stub, not the current seven-engine register. The substantive current authority is the consolidated `PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` (SRC-NEW-067).
2. Earlier source IDs SRC-NEW-020/021/022 and other "Unified Register" references resolve to the same consolidated blob SHA `fad9d8e21d58418df06087683ca045885ad5de95`; this batch records the canonical path and avoids treating the pointer stub as a second audit.
3. The Future Compatibility Matrix (SRC-NEW-066) is a planning/traceability layer over approved engine decisions. Its "specified maturity capability", "approved deferred requirement", "approved pre-launch future-readiness requirement", "candidate", "excluded" and "post-launch" labels must remain distinct. It does not convert a candidate into a product commitment.
4. The matrix explicitly states that Phase 2.5 is cancelled. This aligns with the current four-phase owner decision and supersedes historical Phase 2.5 language in the older ADRs, schedule and roadmap snapshots.

### Future capability crosswalk — all seven engines

| Matrix owner | Capability items present in the source | Existing canonical inventory mapping | Disposition |
|---|---|---|---|
| E1 — Page & Canvas | Lasso/freeform selection; element rotation; advanced group transforms; advanced editing/interaction modes; large-scene performance/spatial indexing/cache; multi-page scene presentation | INV-NEW-076/077/078; INV-NEW-011/043/062; SRC-NEW-067 §§4.4–4.5 | MATCH. First five are specified E1 maturity capabilities for later implementation after identity/transform/hit-test/gesture contracts. Multi-page scene is an approved architectural compatibility requirement in Phase 2; production pagination follows the current roadmap and Page Flow gates. |
| E2 — Text | Independent character/span enlargement; advanced rich formatting/contextual controls; rich clipboard; advanced typography/font management; complex mixed-script editing/long-document optimization | INV-NEW-079/080/081/091/103; SRC-NEW-067 §§5.4/5.5/5.8 | MATCH. Span enlargement remains the approved deferred teacher feature with early Phase 3 timing. Other items are specified E2 maturity capabilities; typography remains license/fallback/PDF-evidence gated. |
| E3 — Mathematics & Matrix | Additional symbolic domains/advanced algebra; advanced matrix algorithms; CAS replaceability; large-expression/matrix performance and numerical robustness; advanced editor workflows/rendering | INV-NEW-073/082/083/104; SRC-NEW-067 §§6.4–6.8 | MATCH. These are E3 maturity/technology-extension requirements, not permission to select a CAS or add calculus. Calculus remains explicitly deferred; adapter/correctness/performance evidence remains open. |
| E4 — Geometry | Non-operational 3D architectural foundation; operational 3D geometry; excluded loci/theorem-proof/CAD/projective/non-Euclidean systems | INV-NEW-014/085/086/087/088/105; SRC-NEW-067 §§7.2–7.4 | MATCH. Pre-launch 3D is architecture/schema verification only, with no operational UI/renderer/construction. Operational 3D is post-launch and requires separate approval. Listed advanced domains are excluded from current pre-launch scope. |
| E5 — Chemistry | Specialized molecular-structure editors; apparatus/experiment drawing; advanced typed quantitative chemistry; secondary-stage curriculum; full chemistry bank and AI generation | INV-NEW-015/063…075/106; SRC-NEW-067 §8.0-K.4 and §8.14.7 | MATCH. These remain L3-A or outside-release-one candidates as individually classified; ordinary textual questions remain authorable. No candidate is an automatic E5 L2/L3 closure requirement or a release-one dependency. |
| E6 — Assets | Large/high-resolution media and large backups; process-death/disk-full/permission-loss/partial-write recovery; storage/catalog migration and legacy path adapters; integrity/repair/relink/lifecycle concurrency; cloud sync/remote libraries/OCR/AI image/audio-video/new media classes | INV-NEW-046…056/053/054/107/135; SRC-NEW-067 §9.11 | MATCH for specified L3 hardening and migration capabilities; candidate boundary retained separately in INV-NEW-135. Large-scale/recovery/repair work is later maturity, not proof of current production behavior. Cloud/remote/OCR/AI/media-class items are not approved. |
| E7 — Exam & Question | Additional question kinds/assessment formats; large exams/high image counts/complex mixed content/multi-page regression; cloud question bank; collaboration; analytics/adaptive assessment; AI question generation/OCR authoring; audio/video and dynamic plugin marketplace | INV-NEW-018/019/020/021/027/028/058/061/062/108/135; SRC-NEW-067 §§13–15 | MATCH for the typed extensibility seam and large-document maturity; future question kinds require separate product approval. The listed cloud/collaboration/analytics/adaptive/AI/OCR/audio-video/plugin capabilities remain candidates, not Phase 3 commitments. |

### New canonical inventory item — candidate-only future extension boundary

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-135 | Future E5/E6/E7 and AI/service extensions remain individually gated candidates; none is an automatic release-one, L2, L3-P or Phase 3 commitment | CANDIDATE / NOT APPROVED unless an explicit owner-approved source above states otherwise | E5, E6, E7, AI/service boundary, product architecture | Future Compatibility Matrix §§3.5–3.7 and §6; consolidated register §§8.0-K.4/8.14.7/9.11/15.6–15.7. E5: molecular structures, apparatus/experiment diagrams, advanced typed quantitative chemistry, secondary-stage content and full question-bank/AI generation remain separately governed/outside release one. E6: cloud sync/sharing, remote libraries, OCR/scanning, AI image processing, audio/video and new media classes are L3-A candidates only. E7: cloud question bank, collaboration, analytics/adaptive assessment, AI generation/OCR authoring, audio/video and dynamic plugin marketplace require separate approval. A possible AI assistant (sometimes called E8 in discussion) is outside E1–E7 and is not an eighth engine; provider-independent architecture may be preserved, but no provider/model, pricing, quotas, billing, AI authoring or production feature is approved. Any future candidate must pass product, ownership, privacy/security, data, offline, licensing, acceptance and explicit owner-approval gates. |

### Cross-engine and shared-system matrix crosswalk

| Future compatibility item | Existing inventory mapping | Disposition |
|---|---|---|
| Image editing inside a question | INV-NEW-055/091/094 | MATCH; Phase 2 contracts, early Phase 3 implementation after E1/E2/E6/E7 contracts stabilize. |
| Move/swap/reorder questions | INV-NEW-035/058/060/091 | MATCH; identity/content/marks/assets/order/undo/reflow contracts first, then early Phase 3 implementation. |
| Character/span enlargement | INV-NEW-080/091 | MATCH; Phase 2 TextBlock/TextRun and RTL/output contracts, early Phase 3 implementation. |
| Multi-page exams and page/question continuity | INV-NEW-011/043/062/110 | MATCH; Phase 2 compatibility architecture; production implementation at current approved roadmap gate. |
| Grading fields and multi-page total | INV-NEW-099/123/133 | MATCH; held for first upcoming handset build after explicit owner notice; no early scheduling or implementation. |
| Yemen multi-track curriculum | INV-NEW-015/027/063/069/070 | MATCH; shared content/reference foundation with track/edition/year metadata, not engine forks. |
| Future 15-domain school platform | INV-NEW-013/026/028 | MATCH; future architecture compatibility only, no current platform implementation. |
| Shared-system readiness and non-bypass | INV-NEW-002/006/007/008/009/010/011/012/029/033…045; CF-01…CF-12 | MATCH; five shared systems remain distinct, their technical states and carry-forwards remain as previously recorded. |
| AI assistant/provider-independent boundary | INV-OLD-079; INV-NEW-026/028/135 | MATCH/REFINEMENT; not an eighth engine; no provider or production capability selected. |

### Batch 22 reconciliation findings

1. Added the missing Future Compatibility Matrix source reference and the canonical consolidated engine/shared-system register path.
2. Confirmed the old standalone seven-engine register path is a pointer-only file; current engine and shared-system authority is the consolidated register blob.
3. Cross-mapped every E1–E7 future capability row and every cross-engine deferred package to existing inventory records, creating only one new candidate-boundary record (INV-NEW-135) for future E5/E6/E7/AI candidates that otherwise lacked a single explicit status record.
4. Preserved the difference between specified L3 maturity capabilities, approved deferred product requirements, non-operational 3D architecture-only scope, post-launch operational 3D, L3-A candidates and explicitly excluded domains.
5. Confirmed Phase 2.5 cancellation directly in the Future Compatibility Matrix; no old roadmap or ADR reference can reinstate it.
6. No L1/L2/L3 allocation of the inventory has been performed. Existing ALLOC-* records remain source evidence only.

### Progress after batch 22

- Future Compatibility Matrix source and all seven engine capability sections: cross-mapped.
- Consolidated engine/shared-system register path and pointer-stub status: verified.
- Candidate-only E5/E6/E7/AI extension boundary: explicitly recorded in INV-NEW-135.
- Remaining source audit: inspect the remaining specialist Core/CH/Persistence/Page Flow/PDF/Print/E6 contract and research files for source-specific decisions not already carried into the consolidated register; perform final semantic duplicate/status/supersession checks and revalidate live issue/PR evidence.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.39 R2 — Document Core owner-approved design packages, evidence-round authority and OER status correction, batch 23 (2026-12-02)

### Newly verified Core source references

| Source ID | Repository / ref | File | Blob SHA | Authority and status |
|---|---|---|---|---|
| SRC-NEW-069 | Build / phase-2-engine-map | `docs/architecture/DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` | `8962271faa5eb7332de4594c0f71b22a98dba146` | DAC-DC-001 v0.1; owner approved DAC-03…07 design policy on 2026-11-30; physical contracts, API/schema and evidence remain open |
| SRC-NEW-070 | Build / phase-2-engine-map | `docs/architecture/DOCUMENT_CORE_IMPLEMENTATION_PRECEDENCE_DECISION.md` | `e7ace803971a5e8c309592e691dd0ca148f95a09` | DC-ADM-001 approved admission-authority principle; implementation precedence document remains a proposal and explicitly does not approve execution order |
| SRC-NEW-071 | Build / phase-2-engine-map | `docs/architecture/DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md` | `127d3b605d0faeb9d73c650189ca73eb98a75fef` | DIR-DC-001 conceptual identity/relationship policy approved Round 2 on 2026-11-30; concrete encoding/schema/API/migration remain open |
| SRC-NEW-072 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` | `dc241c7732998dca1f04369a2f167cb8726c7e01` | DC-ADM-001 owner-approved sole Core admission authority; implementation and detailed contract not authorized |
| SRC-NEW-073 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` | `e309ba8ee047ae024a860b8091a7f246cd6f21b0` | 71-section working audit; final implementation-definition matrix completed; Core remains OPEN and technical status unchanged |
| SRC-NEW-074 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` | `bbca414120ef2619f4761ce73971e8df58bd231f` | C-L2-A…E, DIR/DAC/OER evidence traceability; Round 8 final; all thirteen OER records PREPARED — NOT ISSUED |
| SRC-NEW-075 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `f0e5b129fb36b86831089dc04b04559da2219208` | DC-PLAN-01…08, level criteria and owner dependencies; execution-planning definition only; no physical schema/API/implementation approved |
| SRC-NEW-076 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` | `0ae753ef5200c5c6f0109f670cfb3daaa37114e3` | Earlier functional audit and owner approvals; later DAC/DIR and Round 8 documents supersede its earlier pending/draft statuses only where explicitly stated |
| SRC-NEW-077 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` | `25bd3f91f4a08fe0f92b7268ecdd1af53adee2e1` | Eight-round owner decision and evidence package; final Core NOT CLOSED determination; no ninth round |
| SRC-NEW-078 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_3_CLOSURE_EVIDENCE_MATRIX.md` | `7e6b943775db592a9b1ba61f1599e97fa93b520f` | Round 3 evidence consolidation; no implementation or verification authorization |
| SRC-NEW-079 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_4_INDEPENDENT_EVIDENCE_REVIEW.md` | `1dc810e3869ef7e14d168769480b8bca4cb5ce8c` | Independent evidence authority/sufficiency; separates owner approval, authored tests, execution and device/output acceptance |
| SRC-NEW-080 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md` | `f223a8027209a4d60b7800c862b62a45280e1c7f` | Formal OER-DC-01…13 response envelope; requests prepared but not issued |
| SRC-NEW-081 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md` | `f43519f99eb69cbc46f1ab3bd27c420f228d664f` | Adversarial audit/freeze of the thirteen OER records; eight-round sequence boundary |
| SRC-NEW-082 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md` | `119fdf3b0dc42c0e5bdd4a5dd57bee041dc8a50c` | Round 7 bounded repository/response-channel sweep; no formal OER response or Core closure evidence |
| SRC-NEW-083 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md` | `381bb3fe0ca1580ac12b484b2a316ae7861e57d7` | Final determination: Document Core NOT CLOSED; no Round 9; no implementation/verification authorization |
| SRC-NEW-084 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_DOCUMENT_CORE_THREE_LEVEL_BOUNDARY_AND_CLOSURE_ADJUDICATION.md` | `d0a5446ace823494d59c57b4bd98e849996a6cf9` | Six-round independent level/boundary adjudication; L1 NOT MET, L2 NOT MET, L3 NOT ASSESSABLE; C-L2-A…E OPEN; no phase transition |

### New canonical Core design records

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-136 | Document Admission Contract DAC-03…DAC-07 design policy is owner-approved: versioned owner-validator applicability manifest; opaque exact-candidate single-use receipt/replay control; E6 stage/verify/promote and reference-aware compensation; versioned warning/issue policy preserving E5 advisory teacher intent; independent per-candidate batch admission with partial-success reporting and atomic single-document restore | OWNER-APPROVED DESIGN BASELINE 2026-11-30; implementation/API/schema/test evidence NOT APPROVED | Document Core, E1–E7, E6, Persistence, Command & History | SRC-NEW-069, DAC-DC-001 Round 1 owner approval. Refines INV-NEW-034/037 (manifest/receipt/owner validators), INV-NEW-016 (advisory E5 warnings), INV-NEW-048/049/051/054 (asset stage/compensation/restore) and INV-NEW-007 (split backup/restore ownership). The five design decisions are accepted only at policy level. Validator versions/contracts, API types, canonicalization implementation, E6 attestations, batch UX and executable proof remain open; no implementation is authorized. |
| INV-NEW-137 | DIR-DC-001 conceptual identity/relationship policy is owner-approved: owner-issued opaque IDs; persisted semantic order independent of page/coordinates/fragments/display numbering; typed Question/Part marks; explicit copy/import ID remapping; explicit same-ID restore conflict; accepted semantic deletion; provenance for restore/import/duplicate; legacy ambiguity preserved rather than guessed | OWNER-APPROVED DESIGN BASELINE 2026-11-30; concrete schema/API/migration/proof NOT APPROVED | Document Core, E1, E6, E7, Page Flow, Persistence, Command & History | SRC-NEW-071, Round 2 owner approval of eight recommendations and DIR-01…DIR-16 proof obligations. Refines INV-NEW-019/020/021/035/036/058/059/060. Document ID is application-wide; Page ID is Core-owned; Question/Part/Content Block IDs are document-scoped E7 identities; AssetId remains E6-owned; Fragment/Placement IDs remain E1/Page Flow-owned. The exact ID encoding, rank algorithm, physical schema, migration, UI and implementation are not approved. C-L2-B remains OPEN; all DIR proof obligations are specifications only, not executed tests. |

### Core precedence, level and evidence reconciliation

1. **DC-ADM-001:** Core alone returns the final document admission decision; producers cannot self-accept or bypass Core; Persistence commits only the exact admitted candidate under its expected revision. This principle is approved; detailed implementation remains open.
2. **Implementation precedence:** SRC-NEW-070 contains a proposed implementation-precedence sequence. Its own final section explicitly says it does not approve or amend the execution order. Do not treat its recommended ordering as an owner-approved schedule. Current approved gates are those separately recorded in the current roadmap, Core matrix and shared-system register.
3. **DAC approval boundary:** DAC-03…07 are owner-approved design policies. They do not approve validator APIs, physical receipt representation, canonical JSON/hash implementation, Persistence transaction APIs, E6 storage schemas, warning catalogue implementation, or batch-import UI.
4. **DIR approval boundary:** DIR-DC-001 freezes conceptual identity/relationship policy only. It does not choose UUID encoding, rank-key algorithm, schema, database/API, migration or manual reorder UI. DIR-01…16 remain proof obligations, not test results.
5. **Core maturity:** final six-round boundary adjudication records 14 L1 criteria NOT MET, 20 L2 criteria NOT MET, and 10 L3 proposal-only domains NOT ASSESSABLE AS APPROVED SCOPE. C-L2-A…E remain OPEN scope boundaries, not five additional levels.
6. **Working-audit stopping point:** the eight-round Core audit-definition sequence is complete for execution planning; the technical Core remains OPEN. No Round 9 is implied.
7. **Formal OER versus GitHub Issues:** OER-DC-01…13 are PREPARED — NOT ISSUED. GitHub Issues #4–#16 are separate open issue trackers for evidence/routing; owner comments on #5–#11 are supplemental requests for inverse/replay declarations and #16 requests delegates. Those comments do not mean the formal OER package was issued or that an owner response window opened.
8. **Evidence limits:** a Core decision, accepted design, audit closure, issue creation, owner comment, authored test, CI run or branch artifact does not prove production Core admission, Persistence commit/recovery, device behavior, PDF/print or phase closure.

### Correction to INV-NEW-039

The canonical INV-NEW-039 item row has been corrected in this same commit: it no longer says that the thirteen formal OER requests were issued as GitHub Issues #4–#16. It now distinguishes the PREPARED — NOT ISSUED OER-DC-01…13 package from the separate open GitHub issue trackers and accurately records that no formal response window or owner non-response is inferred. The earlier inaccurate sentence is retained here as a documented correction, not as current status.

### Batch 23 reconciliation findings

- Added the missing Core source-document paths and exact blob SHAs for all sixteen specialist Core files.
- Added two canonical design-package records for owner-approved DAC-03…07 and DIR-DC-001, without duplicating the individual feature/ownership records they refine.
- Corrected the inaccurate OER issuance claim in INV-NEW-039; formal OERs remain prepared/not issued while Issues #4–#16 remain open trackers.
- Confirmed that implementation-precedence recommendations are not an approved execution order and that Core remains OPEN / L1 NOT MET / L2 NOT MET / L3 NOT ASSESSABLE.
- Preserved all 13 OERs, 16 DIR proof obligations, five Core scope boundaries and eight-round stopping rule as separate evidence/control objects.

### Progress after batch 23

- Document Core source census: all sixteen specialist Core files reviewed for authority, final status and source-specific decisions.
- Owner-approved DAC and DIR design baselines: captured and cross-linked to existing Core/engine records.
- OER status contradiction: corrected in canonical INV-NEW-039 and documented with provenance.
- Remaining source audit: Command & History, Persistence, Page Flow, PDF & Print, coordinate/geometry/math/text/chemistry research and project handoff; then final whole-inventory duplicate/supersession/source-omission audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.40 R0/R1/R2 — Specialist system audits, technology research and owner-policy source reconciliation, batch 24 (2026-12-02)

### Newly verified specialist source references

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-085 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `db6db7f8a40399b40111ffcc25c6653da4a7215c` | CH G1–G6 execution/audit plan; G4/G5/G6 closed at audit/specification level, G6 Round 17 formal closure; IG-01…08 remain OPEN and implementation PHASE HOLD |
| SRC-NEW-086 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_COMMAND_HISTORY_G4_MUTATION_COVERAGE_MATRIX.md` | `9c3f1f7e7dc033f1f053250bb6b9e2abe21782d7` | G4 route-to-command/undo/redo coverage matrix for CH-L2-01…22; initial header is a working proposal, later G4 Round 1C in SRC-NEW-085 records Project Owner approval of CH-POL-01…12 |
| SRC-NEW-087 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_PERSISTENCE_AUDIT_EXECUTION_PLAN.md` | `0c05bbcf59b5ef512bd2175f55d78107f4e82e90` | G0–G6 Persistence audit; G6 closed for audit purposes only, production conformance NOT ESTABLISHED, executed acceptance NOT PROVIDED/NOT RUN; G2-O01…10 mapped |
| SRC-NEW-088 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_PAGE_FLOW_AUDIT_EXECUTION_PLAN.md` | `3c832f5f3707aa39b8e05ce6b04d22bb56281149` | Five-round Page Flow bounded audit; 9/9 audit conditions PASS, L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE, PF-CF-01…09 OPEN, PF-E6 CONDITIONAL/PROVISIONAL |
| SRC-NEW-089 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_PAGE_FLOW_CLOSURE_ADEQUACY_CHALLENGE.md` | `79f99319acf98e7bf72c2d53b1bb3593cfd5fcb4` | Independent closure adequacy challenge; confirmed audit closure within bounded scope and identified supplemental PDF export source/test paths omitted from the earlier inventory |
| SRC-NEW-090 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_PDF_PRINT_AUDIT_EXECUTION_PLAN.md` | `4b4bf36af2ffc81630908ec7ac8f65f148195480` | Five-round PDF & Print bounded audit; CLOSED for audit purposes only; L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE; NOT READY/NOT ACCEPTED |
| SRC-NEW-091 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_PDF_IMPORT_AND_PRINT_BOUNDARIES_RESEARCH.md` | `6b7a175acd5eb19a9d5059320db1cf4717a50f18` | 47-section draft research/proposed-decision ledger; explicitly NOT APPROVED / NOT CLOSED; no parser dependency or import contract selected |
| SRC-NEW-092 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_COORDINATE_UNIT_ANGLE_CONTRACT_REVIEW.md` | `f42454b4b9431d97575ef6213a2614759d6fec12` | Historical P1–P8 proposal/review; current P1/P2/P3 later dispositions supersede its opening status, while P4/P5/P6/P7/P8 remain open/deferred/blocked as separately recorded |
| SRC-NEW-093 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_GEOMETRY_ENGINE_RESEARCH.md` | `bfa18454a2c335d6ff5effaffcf095076aed4ac4` | Owner-approved E4 functional scope and levels appended; library evaluation remains open; no geometry package selected |
| SRC-NEW-094 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_GEOMETRY_INTERSECTION_TEST_MATRIX.md` | `07d6816aab2127c7100324988785a39d16413821` | E4 intersection/geometry test definitions; authored specification only, not execution evidence |
| SRC-NEW-095 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_MATH_ENGINE_CANDIDATE_RESEARCH.md` | `eaf85218bc98a42bdcb3f4d67f5a187e17240e77` | Candidate shortlist and test design; no math renderer/dependency approved |
| SRC-NEW-096 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_TEXT_ENGINE_RESEARCH.md` | `63607dd390bd85b2a330223032b8c9158876f3c1` | Native Flutter baseline vs Quill challenger; no editor dependency approved; v1.2 text status and PoC evidence boundaries |
| SRC-NEW-097 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_TEXT_ENGINE_RTL_PDF_SHAPING_RESEARCH.md` | `c1f388286c812bfd6a01ea4aa5c5a87fa0c657eb` | Separate PDF Arabic-shaping research; pdf_text_shaper PoC candidate, arabic_pdf_fixer unapproved wrapper; no dependency adoption |
| SRC-NEW-098 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` | `38a81019851bfa3927ccd87c59e3fa816d7e802e` | Four-system work-package definition with a 2026-12-02 synchronization addendum that incorporates current five-system bounded-audit dispositions; planning only |
| SRC-NEW-099 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_REMAINING_FOUR_SYSTEMS_INDEPENDENT_COMPREHENSIVE_DEFINITION.md` | `84c01c8bce60d3f2b6f398129f1c51488f6bd5cc` | Historical independent four-system definition and Round 25 edge-ledger pointer; retain source history, but current five-system ledger/register controls present ownership/status |
| SRC-NEW-100 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md` | `65917a8e888276ba0915380629586b1e270ae9fa` | User-approved G2 ownership/architecture audit closure 2026-12-02; does not approve APIs, implementation order, G3, or technical conformance |
| SRC-NEW-101 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` | `0d290c77d80d9ec4a3adfb3affea30597d7f4d30` | Standalone five-system functional register with §18 final authority/CF-01…12; same final integration is incorporated into consolidated register §56 |
| SRC-NEW-102 | Build / phase-2-engine-map | `docs/architecture/UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md` | `3ef5f08b08daba553895f27c36a8a0a2c2318fa0` | Five architecture-map closure questions PASS; architecture map CLOSED as baseline only; no API/schema/contract, implementation or execution order approved |
| SRC-NEW-103 | Build / phase-2-engine-map | `docs/architecture/PROJECT_HANDOFF_AND_CONTINUITY.md` | `10675d3768ad1be8ccb683a9eb4ad17f8997c9c2` | Current first-read checkpoint refreshed through Round 48; records 249 source IDs, full branch-tree census, exact-head CI failures #1278/#1279, and Round 49 next action; Phase 2.5 abolished |
| SRC-NEW-104 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md` | `4a1764f211481951f73dbaf1831a1a1ceffd8916` | G3 Round 7 inverse/replay worksheet; E1–E7 owner declarations NOT RECEIVED; audit worksheet only, not owner response, contract, implementation or test execution |
| SRC-NEW-023 | Build / phase-2-engine-map | `docs/architecture/PHASE-2_CHEMISTRY_ENGINE_RESEARCH.md` | `b6dab310ab6fd8f4f12f74ce8e219150457c0364` | E5 bounded technology/corpus gate; no renderer/package/WebView dependency selected; historical Phase 2.5 tail references are superseded |

### New canonical inventory records

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-138 | CH-POL-01…CH-POL-12 form the owner-approved common mutation/history policy baseline; CH-L2-01…22 have bounded route/command/undo/redo acceptance coverage | OWNER-APPROVED FOR PHASE 2 AUDIT/SPECIFICATION 2026-12-02; no implementation authorization | Command & History, Core, Persistence, E1–E7, E6, Page Flow, PDF & Print | SRC-NEW-085 G4 Round 1C and G6 Round 17; SRC-NEW-086. Policies cover logical command unit, compound action, coalescing, ordering, redo-branch handling, unavailable inverse, asset retention, bounded history, session-only lifecycle (DEC-CH-G2-02), cursor safety, read-only output, and restore batches. CH-POL-12 remains an open owner/Persistence decision on atomic versus explicitly reported partial restore. G4/G5/G6 audit closure is specification-only; IG-01…08 remain OPEN, E1–E7 inverse/replay declarations remain 0/7, implementation PHASE HOLD, and no test was authored or executed by these audit rounds. |
| INV-NEW-139 | E2 text technology posture: native Flutter text primitives are the baseline; Flutter Quill is an isolated challenger; PDF Arabic shaping is a separate adapter/PoC decision | APPROVED BASELINE/RESEARCH DISCIPLINE; no package or production dependency selected | E2, PDF & Print | SRC-NEW-096/097; INV-NEW-079/080/081/103/159. Native Text/TextSpan/RichText/TextPainter/EditableText provide the baseline; Quill Delta is not canonical exam schema and may only be adapter-isolated if justified. `pdf_text_shaper` is a separate PDF PoC candidate; `arabic_pdf_fixer` is an unapproved wrapper. Current v1.2 REQ-TEXT-006 kashida is approved—verify, but no implementation/test is evidenced. The RTL PoC's CI run is exact-commit evidence only, not Android IME/caret or PDF/print acceptance. |
| INV-NEW-140 | E3 math technology posture: flutter_math_fork is the existing baseline; val_latex_flutter is the principal native challenger; flutter_tex Math2SVG and WebView paths are evaluated separately | APPROVED BOUNDED RESEARCH GATE; no renderer/CAS/package selected | E3, PDF & Print | SRC-NEW-095; INV-NEW-073/082/083/104. Compare the shared school corpus, RTL, matrices, source round-trip, error recovery, width measurement, Android release, offline behavior, PDF fidelity, licenses and dependency cost. flutter_tex's Math2SVG path is distinct from its WebView TeXView path; WebView is not the default and remains confined to E3/E5 specialist surfaces. No calculus or unlimited CAS scope is authorized. |
| INV-NEW-141 | E4 technology posture: Geometry Engine remains product-owned; third-party geometry libraries are references/adapters only and none is approved as the correctness authority | APPROVED FUNCTIONAL SCOPE; CANDIDATE EVALUATION OPEN; no package selected | E4 | SRC-NEW-093/094; INV-NEW-014/085/086/087/088. `geometry_kit` is source-audited but not accepted as correctness authority; `Ramanujan` is excluded from the active shortlist pending verifiable source provenance/maintainer identity; Jet CAD is a spatial-algorithm reference only; drawing packages are feature references; Mafs is a possible graph/plot specialization; regula2 is an architectural reference only. Intersection/geometry test matrix entries are definitions, not executed tests. Product-owned semantic validation and deterministic vector output remain authoritative. |
| INV-NEW-142 | PDF Import is a distinct shared boundary from PDF & Print output; arbitrary PDF visual preservation, semantic text reconstruction and OCR are separate capabilities | RESEARCH PROPOSAL ONLY — NOT APPROVED / NOT CLOSED; no parser dependency, import schema or OCR capability selected | PDF Import, PDF & Print, E1, E2, E6, Document Core, Persistence | SRC-NEW-091/110; INV-NEW-012/044/056/112/152/153; OPEN-005/OPEN-012. Import acquisition/validation, page-tree parsing, MediaBox/CropBox/Rotate/UserUnit, coordinate transform, extraction, visual page rendering, staged assets and Core admission require explicit adapters/owners. Extracted text is not guaranteed semantic structure; preserve original source/faithful visual representation before optional editable reconstruction. OCR of scanned pages is separate and not approved. The Syncfusion 35.1.46 source audit found pass-through/unsupported filter-dispatch paths and DecodeParms limitations in the inspected Form-XObject PdfStream path, but no failing PDF/Form stream was available; no root cause or production fix is claimed. |
| INV-NEW-143 | Persistence G2-O01…G2-O10 are the ten named cross-system carry-forward obligations; audit closure resolves ownership/route characterization, not production implementation | AUDIT G6 CLOSED FOR AUDIT PURPOSES ONLY; all technical implementation/proof obligations remain OPEN or explicitly deferred | Persistence, Core, E6, CH, Page Flow | SRC-NEW-087 §§19/35/36; INV-NEW-007/034/036/042/048/051/054/060/143. O01 exact Core admission↔persisted candidate; O02 Page ID/identity migration; O03 DocumentRevision/stale/concurrent save; O04 AssetId/catalog and asset-document coordination; O05 missing/corrupt assets/reference-safe deletion; O06 schema compatibility/unsupported versions; O07 restore identity collision/silent replacement versus DIR-DC-001; O08 identity remap/shared-asset preservation on embedded restore; O09 durable outcome boundary with CH; O10 historical compatibility and operation provenance for legacy re-import. O05/O08 have architecture-level resolution only; implementation proof remains deferred. Whole-document retention/purge remains UNDEFINED and requires Project Owner decision; asset trash is not document retention. |
| INV-NEW-144 | Operation/Request ID, Candidate ID, canonical content fingerprint and DocumentRevision are four distinct identity concepts with separate owners and lifecycles | PROJECT-OWNER-APPROVED DESIGN DECISION 2026-12-01; concrete formats/algorithms/contracts NOT APPROVED | Command & History, Document Core, Persistence | SRC-NEW-103 owner decision; INV-NEW-008/009/034/036/040/041/115/116. Operation/Request ID identifies logical user operation; Candidate ID identifies immutable candidate/admission attempt; fingerprint identifies exact canonical content; DocumentRevision identifies durable persisted state and is Persistence-owned. Do not collapse them into one ID or infer formats, uniqueness algorithm, retry matrix, schema or API. |
| INV-NEW-145 | A successful durable Persistence commit remains successful if History publication fails; never roll back or re-execute the mutation; persist a pending publication obligation, retry idempotently and recover after restart | PROJECT-OWNER-APPROVED POLICY 2026-12-01; durable representation/atomicity/recovery implementation NOT APPROVED | Command & History, Persistence, Document Core | SRC-NEW-103 owner decision; INV-NEW-008/009/040/041/115/116/117. The intended durable obligation is recorded atomically with the revision; while History is pending, reads are allowed but new document mutations and Undo/Redo are suspended; the user is told the document is saved while History completion is pending. The policy resolves user-visible behavior only; outbox representation, transaction atomicity, deduplication, restart recovery, fault injection and executable acceptance remain open. |

### Persistence G2-O01…O10 and Page Flow/PDF chronology

1. **Persistence:** G2-O01…O10 are ten open technical carry-forwards. G6's nine-of-nine PASS is limited to audit criteria and source/owner/route traceability; production conformance remains NOT ESTABLISHED and executed acceptance evidence NOT PROVIDED/NOT RUN. O05 and O08 are resolved at architecture level only; all implementation proof remains deferred.
2. **Page Flow:** Round 5 closes the bounded audit with 9/9 audit criteria PASS; technical L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE; PF-CF-01…09 remain OPEN and PF-E6 CONDITIONAL/PROVISIONAL.
3. **PDF & Print chronology:** the Page Flow plan's statement that PDF & Print was "not opened" is an earlier snapshot from the Page Flow closure. The later independent PDF & Print plan completes its own five rounds and closes its bounded audit; the current five-system register §18 and consolidated register §56 govern the later 5/5 audit-planning status. PDF & Print technical status remains L1 PARTIAL/L2 NOT MET/L3 NOT ASSESSABLE and NOT READY/NOT ACCEPTED.
4. **Command & History chronology:** G4/G5/G6 in SRC-NEW-085 are CH audit gates, not the project-level G3 implementation gate. G6 Round 17 closes the CH functional audit for planning only; implementation remains PHASE HOLD and IG-01…08 remain OPEN. Earlier handoff statements that CH G4/G6 were not started are historical Dec 1 snapshots, superseded only for the later audit-planning status, not for implementation status.
5. **Four-system documents:** SRC-NEW-098's Dec 2 synchronization addendum incorporates the later five-system statuses and remains useful for detailed work-package definitions. SRC-NEW-099 is an earlier independent four-system definition/edge-history artifact; current five-system architecture and edge ledgers control present boundaries.
6. **Architecture-map/G2 closure:** SRC-NEW-100 closes G2 ownership/architecture audit only; SRC-NEW-102 closes the architecture map only. Neither approves implementation order, API/schema, or Phase 3 opening.
7. **G3 inverse/replay worksheet:** SRC-NEW-104 records E1–E7 declarations NOT RECEIVED and is not itself an owner declaration or test execution. This supports the current 0/7 declaration intake status.

### Supplemental PDF source evidence added by Page Flow challenge

The Page Flow closure challenge found that the earlier inventory omitted two source paths that support the current raster-export finding:
- `lib/data/exam_pdf_export_service.dart` — output service implementation inspected.
- `test/exam_pdf_export_integration_test.dart` — authored integration test source; no execution/pass is claimed by the challenge.

These are source-path evidence for INV-NEW-112/044 only. They do not establish semantic/vector PDF output, selectable text, independent rendering, successful test execution, or physical print acceptance.

### Batch 24 reconciliation findings

- Added all remaining specialist source paths and exact blob SHAs for CH, Persistence, Page Flow, PDF & Print, PDF Import research, coordinate review, geometry, math and text research, shared-system matrices, G2 closure, handoff and inverse/replay worksheet.
- Added explicit owner-approved CH mutation/history policy baseline and the two Dec 1 Project Owner policies for identity separation and post-commit History publication failure.
- Added the ten Persistence G2 carry-forwards as one traceable obligation set without duplicating the broader Persistence audit record.
- Preserved technology selection as research gates only: no text, math, geometry or PDF parser package was selected or installed.
- Added PDF Import's draft boundary and source-level filter-dispatch findings without promoting OCR or arbitrary-PDF semantic reconstruction to approved product scope.
- Reconciled audit chronology: CH G6, Persistence G6, Page Flow Round 5 and PDF & Print Round 5 are bounded audit closures only; their technical statuses remain open/not ready as stated.

### Progress after batch 24

- Specialist source census: 20 additional source paths reviewed and mapped; source-specific approvals, proposals, status corrections and evidence limitations recorded.
- New owner policy records: CH mutation policy baseline, four-way identity separation, and post-commit History publication failure behavior captured.
- Remaining: final whole-inventory ID/semantic duplicate and approval-status audit; check all current source paths and source references; refresh live Issues/PRs/CI references; verify no unresolved conflict or omitted feature remains before declaring the inventory complete.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.41 R0/R1/R2 — README product decisions, dependency baseline, fonts and template/logo asset provenance, batch 25 (2026-12-02)

### Newly verified root/configuration and asset source references

| Source ID | Repository / ref | File or asset | Blob SHA | Authority / finding |
|---|---|---|---|---|
| SRC-OLD-060 | Legacy / main | `pubspec.yaml` | `7e839baf2536f905bdb1296ec49e1943a3a81ea9` | Legacy dependency and asset-registration baseline |
| SRC-NEW-105 | Build / phase-2-engine-map | `pubspec.yaml` | `90cd5149b94b31d270a7475d94f574b289de20b6` | Current dependency/asset-registration baseline; package presence is not a future architecture approval |
| SRC-NEW-106 | Build / phase-2-engine-map | `FONT-INVENTORY.md` | `a81727fc1c0c0fbeb834708e10b6abf2986efa32` | Inventory of twelve legacy TTF files extracted from the decompiled APK; font source/licensing not cleared |
| SRC-OLD-061 | Legacy / main | `assets/images/official_exam_template_v2.png` | `3751010b35e52c53ff93a226e3ebecd30ebc2d34` | Template artifact used by the legacy repository |
| SRC-NEW-107 | Build / phase-2-engine-map | `assets/images/official_exam_template_v2.png` | `3751010b35e52c53ff93a226e3ebecd30ebc2d34` | Same exact template blob as legacy; no binary template change between the two inspected refs |
| SRC-OLD-062 | Legacy / main | `assets/images/school_logoV2.jpg` | `c480cfc2d7b9d0b46a774271a7b0c8701d694057` | Legacy default-logo asset; distinct path/blob |
| SRC-NEW-108 | Build / phase-2-engine-map | `assets/images/school_logo.jpg` | `522ee1df7728d2e5681bee5ed9ed2ae6e3495776` | Current default-logo asset; distinct path/blob; visual/semantic equivalence to legacy logo not established |
| SRC-OLD-063 | Legacy / main | `README.md` | `3c9b64acf3e9953e4d0fa7ec5a02790e48c4e514` | Legacy product/feature/roadmap description; proposals and statements remain subordinate to later owner decisions |
| SRC-NEW-109 | Build / phase-2-engine-map | `README.md` | `9353d1fd641955bbbd13bd4d2c1126127bdafd69` | Includes an owner-approved product-decision section dated 2026-11-30; source for question-kind catalogue, authoring model and template/branding direction |

### New canonical README/product and asset records

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-146 | The question library is open-ended and data-driven, with four equal entry paths and a broad seed catalogue of school question forms; type availability is not hard-locked to a single subject or grade | OWNER-APPROVED PRODUCT DIRECTION 2026-11-30; detailed type schema/print acceptance remain open | E7, E2/E3/E4/E5, curriculum context | SRC-NEW-109; INV-NEW-018/019/027/092. Seed forms include single/multiple choice, true/false, correct/incorrect, word/term/image selection, fill-in-the-blank, tables, sequences/steps, diagrams, matching, classification/grouping/ordering, odd-one-out, essay, language, calculation, equations/inequalities/proofs, measurement/unit conversion/formula application, graphs, image labeling, maps/timelines and historical/analytical questions. This is an extensible seed catalogue, not an exhaustive closed list or authorization for every type in every grade/subject. Every type must use the typed E7 model and applicable specialist engine only where needed; ordinary text authoring must remain possible. |
| INV-NEW-147 | School identity fields, school-template presets, top-logo replacement and watermark controls are independently configurable within the protected official template; branding changes must not alter page geometry or protected handwriting fields | OWNER-APPROVED PRODUCT DIRECTION 2026-11-30; template geometry remains protected | E1, E2, Document Core, E6, Page Flow, PDF & Print | SRC-NEW-109/059/107/108; INV-OLD-049…061/147/148; INV-NEW-096/098/132/133. School name, year/term, logo and watermark are content/configuration values, not permission to redraw/reposition the official template. The student-name area is one shared writing field with Arabic/English labels (not two separate writing boxes), first page only; score-grid labels remain Arabic even when exam content is English. The top logo and watermark are independent controls; the default school identity and asset content still require exact visual/provenance confirmation. Any saved school preset must preserve the fixed template, reserved writing areas, 9×3 grid and owner-approved text/mark rules. |
| INV-NEW-148 | The official template PNG is byte-identical across legacy and build repositories, but the default logo path/blob changed; the change is not an approved template/logo amendment until asset identity is verified | VERIFIED REPOSITORY DELTA; PRODUCT ACCEPTANCE OPEN | E6 Assets, protected template, PDF & Print | SRC-OLD-061/SRC-NEW-107 confirm identical template SHA; SRC-OLD-062/SRC-NEW-108 confirm different logo filenames and blob SHAs. The old pubspec references `school_logoV2.jpg`; the build pubspec references `school_logo.jpg`. The repository metadata proves a binary/path change, not whether the two images depict the same official emblem or whether the new default was owner-approved. Do not infer visual equivalence or silently overwrite the logo. |
| INV-NEW-149 | Existing dependency declarations are a snapshot of current implementation, not technology approval for future engine architecture | VERIFIED IMPLEMENTATION BASELINE; FUTURE ADOPTION NOT APPROVED BY PRESENCE ALONE | E2/E3/E4/E5, PDF & Print, Android host | SRC-OLD-060/SRC-NEW-105; INV-NEW-139/140/141/142. Current pubspec includes `pdf`, `pdfx`, `syncfusion_flutter_pdf`, `printing`, `flutter_math_fork`, `file_picker`, `image_picker`, `xml` and other runtime packages. Syncfusion PDF 35.1.46 and flutter_math_fork 0.7.4 are existing dependencies/incumbent baselines; their presence does not approve them as the final PDF renderer, math renderer, chemistry renderer or semantic source of truth. No WebView dependency is present in the inspected pubspec. The old/new pubspecs share the same principal runtime dependency versions; the build branch additionally declares `sqflite_common_ffi ^2.3.4+4` under dev_dependencies only, so it is a test-support dependency rather than a production runtime dependency. The material declared asset difference is the school-logo path. |
| INV-NEW-150 | Offline-first authoring and the commercial License Center are separate boundaries: core editing/save/restore must not depend on network; the free public pilot has no activation/subscription requirement; later Base is one-time/permanent and Pro is optional monthly/annual through the separate License Center | OWNER-APPROVED PRODUCT MODEL; operational entitlement/API settings and paid launch remain gated | App core, License Center, Release Control | SRC-NEW-109/057/056; INV-NEW-070/100/134. README wording "no server/no subscription" must be read as no mandatory server/subscription for core editing and the free public pilot, not as a permanent ban on the separate License Center. ADR-001 explicitly requires connectivity for initial license activation/redemption, local signed-certificate verification after activation, a proposed (not final) 30-day offline grace, permanent Base, optional monthly/annual Pro, and readiness-gated paid launch. No payment gateway, ad SDK, paid hosting, billing method or automatic upgrade is approved. |

### README and repository-delta conflict reconciliation

1. **README authority:** the 2026-11-30 owner-approved product decisions in the build README are current product direction where they do not conflict with the controlling v1.2 requirements and later owner decisions. The legacy README's unapproved roadmap/proposal text is historical.
2. **Question-kind catalogue:** the README seed list expands the open-ended Question Library; it does not replace E7's typed schema, create an exhaustive closed catalogue, or approve all question types for every curriculum track.
3. **Template personalization:** editable school metadata/logo/watermark and reusable presets are bounded by the immutable measured template. They cannot change geometry, the fixed grade grid, handwriting spaces or exact owner-approved wording without a controlled amendment.
4. **Logo provenance:** the official template image is identical in both repositories, but the logo asset is not. The content difference has not been visually established in this source audit; the filename/blob change alone is not approval to replace the default.
5. **Fonts:** all twelve legacy TTF assets are present in both repositories with matching file identities; the current pubspec registers only `nasa_soft160.ttf` under the Noto Kufi Arabic font family. The remaining font files are not automatically approved for redistribution or PDF embedding. License, source, naming and output-metric review remain open.
6. **Offline versus licensing:** the core authoring workflow remains offline-capable; the separate License Center uses server-backed activation/entitlements. The free public pilot requires no activation code/subscription; after readiness, Base is permanent and Pro optional. This resolves the ambiguous README wording without removing either approved decision.
7. **Dependency presence:** Syncfusion and flutter_math_fork are current implementation dependencies, not final architecture selections. Their use in existing code does not override the native-first/corpus-based technology gates or the independent semantic PDF target.

### Batch 25 reconciliation findings

- Added the new owner-approved README question-kind catalogue and template/branding direction as INV-NEW-146/147.
- Confirmed the official template PNG is identical across repositories, but the default-logo asset changed in path and blob; recorded this as an unresolved provenance/acceptance delta in INV-NEW-148.
- Added the current dependency/font baseline and separated installed packages from future technology approval.
- Clarified the offline-first core versus server-backed License Center and free-pilot versus later Base/Pro model in INV-NEW-150.
- Preserved the 12-font license/embedding gap and avoided copying owner personal contact details from the README into the inventory.

### Progress after batch 25

- New/legacy README, both pubspecs, font inventory, template PNG and default-logo asset provenance reviewed.
- Question-type catalogue, template personalization, dependency baseline and licensing/offline boundary cross-mapped.
- Remaining source audit: complete repository file/path census for all relevant directories and branches, inspect the final unresolved system/source artifacts, refresh live Issue/PR/CI evidence, then run final semantic duplicate/supersession/omission audit.

**R1 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R2 progress: 97% — IN PROGRESS.**  
`███████████████████░` 97%

**R0 progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░` 70%

**Overall inventory progress: 70% — IN PROGRESS.**  
`██████████████░░░░░░░` 70%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.42 R0/R1/R2 — Legacy branch-diff audit, unmerged implementation candidates and text/template scope reconciliation, batch 26 (2026-12-02)



### Old/new Phase 2 architecture-branch tree comparison

A direct tree comparison of the two `phase-2-engine-map` branches found:
- Legacy branch: **16** files under `docs/architecture/`.
- Build branch: **52** files under `docs/architecture/`.
- **15** filenames are shared; **7** shared files have changed blob content (Chemistry Research, Final Closure Review, Geometry Research, Implementation Schedule, Roadmap Progress Audit, Phase 3 Roadmap and Project Handoff/Continuity).
- The sole legacy-only architecture file is `PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md` (captured as SRC-OLD-064 and cross-mapped to current E1/coordinate records).
- The build branch adds **37** architecture files, including the expanded Document Core evidence/decision package, Command & History, Persistence, Page Flow, PDF & Print, five-system register, integration edge ledger and the comprehensive inventory itself. These are current source additions, not missing legacy features. The 7 changed shared files were read as separate source versions; the newer build-branch content controls current status where later and owner-approved.

### Legacy branch-only source references

| Source ID | Repository / branch | File | Blob SHA | Classification |
|---|---|---|---|---|
| SRC-OLD-064 | Legacy / phase-2-engine-map | `docs/architecture/PHASE-2_PAGE_CANVAS_ENGINE_RESEARCH.md` | `57f5bbfc249302a2e12171ea4c26acc7ee2dbb05` | Earlier E1 research; architectural recommendation only; coordinate P1/P2 status superseded by later cross-engine review |
| SRC-OLD-065 | Legacy / feature/e1-minimum-core | `docs/architecture/E1_MINIMUM_CORE_CONTRACT.md` | `47db6d70f0b6a189b9fd30cee94b4138403ac159` | E1 minimum-core contract; branch/PR implementation acceptance pending |
| SRC-OLD-066 | Legacy / feature/legacy-data-import | `docs/legacy-app-recovery/README.md` | `4b2ebff68c8448b6a36815aa740543fb9c099255` | Recovery preconditions; APK alone is not a recoverable data source |
| SRC-OLD-067 | Legacy / rebuild/feature-parity-audit | `docs/rebuild/FEATURE_PARITY_AUDIT.md` | `fedd3d2fcd75fb8d72ca5467177ef5a6576f6135` | APK/source-based feature parity audit; explicit runtime/device evidence limitations |
| SRC-OLD-068 | Legacy / feature/rebuild-template-text-layer-main | `docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md` | `d9db1af4a00476df1e5b22171a6c047703c5787a` | Programmatic template alternative; branch-only proposal |
| SRC-OLD-069 | Legacy / fix/dynamic-side-panels-audit | `docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md` | `595cc0d673f254c92e747fd9305eb1b145a5dce6` | Side-panel geometry/behavior audit; source for INV-OLD-128 |
| SRC-OLD-070 | Legacy / phase-2/textpainter-parity-isolation | `docs/ROOT_CAUSE_INVESTIGATION.md` | `dc0cbc968e9f157812b7ba97746f916d4fee69d6` | Historical diagnostic investigation snapshot; current main audit register and live PR head/run evidence supersede its older checkpoints |
| SRC-OLD-071 | Legacy / phase-2/shared-text-test-corpus | `docs/architecture/PHASE-2_SHARED_TEXT_TEST_CORPUS.md` | `1e89c320e80ec71cdecc0898afd3303d5dd40b5a` | 102-case corpus plan; earlier 0/17 snapshot superseded by later PR #24 exact-head CI runs |
| SRC-OLD-072 | Legacy / phase-2/shared-text-test-corpus | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `93d4788785fc99c5410c9e749ef5a1cd967e96fe` | Text contract draft; requirements classification only, not a production contract/API approval |
| SRC-OLD-073 | Legacy / experiment/english-layout-and-purple-rules | `docs/rebuild/EXAM_TEMPLATE_MEASUREMENT_MAP.md` | `83c1de4ad9622eb5c24a9465edf118e863f3dc0f` | Measured template/grade-grid/side-panel map; branch-local measurement and three-page legacy configuration |
| SRC-OLD-074 | Legacy / architecture/modular-editor-foundation | `docs/architecture/MODULAR_EDITOR_ARCHITECTURE.md` | `024d5a8e7ab9ab6956e44bee5862ec9f3bbc8b07` | Earlier modular architecture direction; current seven-engine/Core/five-system authority supersedes details that conflict |
| SRC-OLD-075 | Legacy / feature/legacy-data-import | `lib/data/legacy_import_service.dart` | `e99a98ddb667f91775c6d3eb98c508e1b2d3e0a6` | Branch-only legacy import implementation; not merged/production accepted |
| SRC-OLD-076 | Legacy / feature/legacy-math-symbol-picker | `lib/features/editor/math_symbol_picker.dart` | `8c497d6ada084b97a12c49231e0fa29396b2f8e0` | Legacy symbol-picker UI candidate; source for existing INV-OLD-131 |
| SRC-OLD-077 | Legacy / feature/legacy-math-symbol-picker | `lib/features/editor/question_template_picker.dart` | `891b4b20fbca5de8e74844335e2255e0bed7a8d2` | Legacy quick-insert/template UI candidate; source for existing INV-OLD-137 |
| SRC-OLD-078 | Legacy / feature/automatic-question-pagination | `lib/features/editor/question_layout.dart` | `7d6f41fdc2eb3576cd9f5d779e0270456dded05b` | Earlier TextPainter-based pagination prototype; not current acceptance evidence |
| SRC-OLD-079 | Legacy / feature/vector-pdf-export | `lib/services/exam_pdf_exporter.dart` | `477f365b7fcce8aa9fb13b45218fa9e5eca49ddc` | Vector PDF exporter proof-of-concept; unmerged |
| SRC-OLD-080 | Legacy / feature/vector-pdf-export | `test/exam_pdf_exporter_test.dart` | `e43171e1e45ca1b9a6e3e183cb168ec77ce97cab` | Authored exporter test source; no CI/test execution evidence found for this branch |
| SRC-OLD-081 | Legacy / feature/vector-a4-template-engine | `docs/rebuild/VECTOR_A4_TEMPLATE_ENGINE.md` | `05f196e3865ccb545ca4bfaaff7c3769ffb57e92` | Vector/programmatic A4 template proof-of-concept; no PR/merge |
| SRC-OLD-082 | Legacy / feature/e1-minimum-core | `lib/features/editor/canvas/page_canvas.dart` | `f85d840837b4ce6fc49768439be0ed8a8454932f` | E1 branch implementation source; draft/PR #29 only |
| SRC-OLD-083 | Legacy / work/header-reference-alignment | `lib/widgets/exam_paper_template.dart` | `192980c08cf8c8353566c5f01a4b2d17d78b5cb2` | Programmatic header-alignment branch source; unmerged |
| SRC-OLD-084 | Legacy / fix/xml-dependency-resolution | `lib/data/legacy_import_service.dart` | `d1f9eed90a67d7d2ba7394e17ee1c5b7ef3c30d9` | Alternate XML import branch revision; current build pubspec uses XML 7.0.1, not this historical branch state |
| SRC-OLD-085 | Legacy / feature/official-exam-template | `lib/widgets/exam_paper_template.dart` | `e18550a55209fe2dc6b347807e03251fea8ece6a` | Older image-background template implementation branch; no current PR/merge |
| SRC-OLD-086 | Legacy / feature/official-exam-template | `lib/models/exam_document.dart` | `bf00b41b49166beedc139ee1446a440c8056f635` | Earlier exam-language/document model; lineage only |
| SRC-OLD-087 | Legacy / feature/exact-official-exam-template | `lib/widgets/exam_paper_template.dart` | `1e76fc405fb583464c356b240ae2a63f0f4977fc` | Alternative vector/template implementation; unmerged |
| SRC-OLD-088 | Legacy / feat/automatic-question-numbering-and-side-dividers | `lib/features/editor/question_side_panels.dart` | `798146c2ea7dd669c7f83c6d6044afe305d30a94` | Numbering/side-panel implementation candidate; source for existing INV-OLD-128/129 |
| SRC-OLD-089 | Legacy / feat/automatic-question-numbering-and-side-dividers | `test/question_side_panels_test.dart` | `2365434b1b549cf6652320e9c6abe31735cbd51b` | Authored side-panel tests; no merge/production acceptance inferred |
| SRC-OLD-090 | Legacy / experiment/bilingual-exam-layout | `lib/models/exam_document.dart` | `d526b8eaa67b4a3eba2976b37a541a501fc4022f` | Exam language persisted independently of application locale; source for INV-OLD-129 |
| SRC-OLD-091 | Legacy / experiment/bilingual-exam-layout | `test/bilingual_exam_test.dart` | `fef234fb64dcd890e14f75e02ddf5c1880782a22` | Authored bilingual behavior tests; branch-only evidence |
| SRC-OLD-092 | Legacy / experiment/english-layout-and-purple-rules | `lib/widgets/exam_grade_grid.dart` | `7c3388e98e53736178a022bcf413477ec4cdcf9c` | English-layout grade-grid branch; purple styling is not approved |
| SRC-OLD-093 | Legacy / experiment/english-layout-and-purple-rules | `lib/features/editor/question_layout.dart` | `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` | English-layout question composition candidate; no merge |
| SRC-OLD-094 | Legacy / experiment/english-layout-and-purple-rules | `lib/features/editor/question_side_panels.dart` | `77450ea81c93444b9c84937da786915731133b29` | English-layout side-panel candidate; no merge |

### Branch comparison and pull-request disposition

A live comparison of all **34 non-main legacy branches** against legacy `main` found **30 diverged branches** and **4 behind-only branches**. The four behind-only branches are `feature/question-formatting-controls`, `fix/arabic-template-overflow`, `reference/baseline-2026-11-20` and `rollback/version-492`; they contain no unique ahead commits relative to main. The other thirty have branch-local commits and must not be treated as merged product functionality.

| Branch family | Branches and comparison to legacy main | PR / acceptance disposition |
|---|---|---|
| Architecture and E1 | `phase-2-engine-map` (224 ahead / 177 behind); `architecture/modular-editor-foundation` (1/195); `feature/e1-minimum-core` (42/5) | Only E1 has PR #29, still draft/open/unmerged; all branch code remains non-production evidence |
| Legacy import, symbols and pagination | `feature/legacy-data-import` (31/210); `feature/legacy-math-symbol-picker` (17/210); `feature/automatic-question-pagination` (16/212); `fix/core-question-pagination` (4/207); `fix/xml-dependency-resolution` (2/208) | No product PR/merge found for these branches; map their capabilities to INV-OLD-131/132/137 and current E7/Page Flow records |
| Template and language experiments | `feature/official-exam-template` (17/248); `feature/exact-official-exam-template` (12/207); `feature/rebuild-template-text-layer-main` (19/208); `feature/rebuild-template-text-layer` (6/208); `feature/v2-background-on-44305341359` (28/207); `feature/vector-a4-template-engine` (10/208); `work/header-reference-alignment` (6/201); `experiment/bilingual-exam-layout` (23/155); `experiment/english-layout-and-purple-rules` (85/155); `feat/automatic-question-numbering-and-side-dividers` (12/155); `fix/dynamic-side-panels-audit` (15/155); `fix/preserve-side-panels-per-question` (3/155) | No product PR/merge found; preserve requirements already mapped to INV-OLD-128…133; purple styling and alternate programmatic template implementations are not approved |
| PDF experiments | `feature/vector-pdf-export` (22/284) | No PR/merge found; vector exporter remains a candidate-only PoC |
| Text research/diagnostics | `phase-2/native-flutter-test-starter` (4/136); `phase-2/native-flutter-test-starter-verify` (9/136); `phase-2/production-bidi-wrap-reproduction` (9/90); `phase-2/shared-text-test-corpus` (11/140); `phase-2/text-engine-v1.2` (3/140); `phase-2/textpainter-parity-isolation` (207/90); `diagnostic/letter-spacing-source-capture` (3/31) | PR #24/#25/#27/#28 are open drafts; current exact-head CI is recorded separately below; no production fix or merge |
| Other audit branches | `rebuild/feature-parity-audit` (14/208); `maintenance/artifact-audit-2026-11-24` (2/5) | PR #30 is merged but read-only/admin-only; it is not a product feature |

### New canonical branch findings

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-OLD-165 | The legacy Android app's original exam template is a programmatic layout (including `exzam_v.xml` / `ExzamVActivity.java`), not one full-page A4 background image; the current official template PNG is a separate new-product visual reference | VERIFIED LEGACY IMPLEMENTATION FACT; parity evidence only | Template, E1, E7, PDF & Print | SRC-OLD-067/066/073 and the legacy feature-parity audit. The old app lays out header/grid/text/side panels as components. Do not claim that `official_exam_template_v2.png` was extracted as the original legacy app's full-page background. The current project may still use the owner-approved PNG as its protected reference/background; these are two different provenance statements. |
| INV-OLD-166 | The `feature/vector-pdf-export` branch contains a vector/searchable PDF exporter PoC with embedded editable-project JSON and asset references | CANDIDATE-ONLY BRANCH IMPLEMENTATION; NOT MERGED / NOT APPROVED | PDF & Print, Persistence, E6, Fonts | SRC-OLD-079/080. The PoC uses Syncfusion Flutter PDF drawing APIs, a separately embedded `ExamExportBundle` JSON payload and an Almarai font asset plus OFL license text in the branch; actual renderer use of that font is unverified; its test source checks searchable text/project payload/asset round-trip. No PR, merge or exact-head CI run was found for this branch. It does not replace the current raster export baseline or establish final PDF architecture. Compare its Syncfusion usage with INV-NEW-142's PDF filter-dispatch findings and current independent-renderer contract before any future adoption. |
| INV-OLD-167 | Programmatic/vector A4 template branches are historical alternatives, not the approved protected-template implementation | UNMERGED / NOT APPROVED; CURRENT TEMPLATE AUTHORITY PREVAILS | E1, E2, PDF & Print, protected template | SRC-OLD-068/081/083/087/092–094. Branches draw page frame/header/grid/side panels with Flutter Canvas/CustomPainter and, in some variants, capture preview through RepaintBoundary for PDF. These alternatives conflict with the current protected official-template geometry and the requirement for an independent PDF renderer; no PR/merge or owner amendment authorizes them. Purple rule colors are not approved. Preserve their measurements/ideas only where independently confirmed against the official template. |

### New canonical text-corpus and page-count records

| Inventory ID | Canonical item | Approval / phase classification | Domain candidate | Source and reconciliation |
|---|---|---|---|---|
| INV-NEW-151 | Shared Text Test Corpus has 102 planned cases; 34 tests are authored and have exact-head CI pass evidence, but the full corpus and device/output acceptance remain open | TEST SPECIFICATION OPEN; 34 AUTHORED TESTS CI-PASSED; NOT FULL ACCEPTANCE | E2, PDF & Print, Android input, Test Infrastructure | SRC-OLD-071/072/070; PR #24 current head Run ID #44791398754 and baseline Run ID #44788583066; PR #25 Run ID #44911292749. The 17 original tests passed in the baseline run; PR #24 adds 17 more (34 total) and its current head passes Analyze/Test/Build APK/Upload APK. PR #25's production-mirroring diagnostic passes CI but its reconstructed fixtures log geometry without asserting a guessed correct punctuation side. The 102-case matrix remains open. Physical Android IME/caret/selection, visual BiDi proof, automatic-kashida quality/performance, PDF shaping/extraction, preview parity and physical print remain separate gates. The earlier 0/17 status in the corpus document is a historical snapshot superseded by the later exact-head runs. |
| INV-NEW-152 | The three-page / 21-question limit in the legacy template measurement map is not yet confirmed as a global product limit for the current multi-page architecture | OPEN SCOPE CONFLICT / OWNER CONFIRMATION NOT RECORDED | E1, E7, Page Flow, protected template, PDF & Print | SRC-OLD-073; INV-OLD-129/130/133; INV-NEW-011/043/062/110. The legacy measurement map documents three pages and ordinal continuity across 1–21 questions. The owner-approved grading package explicitly covers the one-page case and two-/three-page final slots Q14/Q21; the measurement map carries ordinal continuity through pages 1–3. Neither source explicitly says that a fourth page is forbidden, while current E7/Page Flow records treat the three-page cap as an implementation constraint rather than an approved semantic rule. Treat the three-page figure as the measured legacy template configuration only; do not bake it into Document Core schema or silently cap current multi-page exams until the current product boundary is explicitly reconciled. |
| INV-NEW-153 | Dedicated E1 Workspace entry on the exam home page, preserving the fixed outer page and official paper template | OWNER-APPROVED PRODUCT REQUIREMENT 2026-11-26; implementation not started | E1, E7, E6, Document Core | SRC-NEW-111/112/113; related INV-NEW-077/060/091. Add a third equal-size Workspace action between Question Management and Paper Formatting. It opens the dedicated E1 workspace without redesigning the outer exam page or protected paper template. Workspace interaction is limited to eligible inner content; question containers/fixed regions are not freely transformable. Complete-question reorder remains in Question Management and preserves identity, marks, content and asset relationships. Full production workspace interaction remains Phase 3; this record does not expand the Phase 2 minimum E1 implementation. |

### Branch-to-inventory crosswalk and duplicate disposition

1. **E1/Page Canvas:** SRC-OLD-064/065/082 map to INV-OLD-095/142/157 and INV-NEW-076/077/078. The old research's P1/P2-open snapshot is superseded by the later coordinate review; the branch/PR remains draft and is not accepted.
2. **Legacy import and symbol tools:** SRC-OLD-066/075/084 map to INV-OLD-131/132/137 and INV-NEW-143. The legacy recovery README is explicit: the original SQLite/SharedPreferences data is required; an APK alone cannot restore user records. The XML importer and math symbol/template pickers are unmerged branch implementations, not proof of current production import or editor behavior.
3. **Side panels, numbering and bilingual exam:** SRC-OLD-069/088/089/090/091/092–094 map to INV-OLD-128/129/133 and INV-NEW-146/147. Exam language is persisted independently from application locale; numbering and side-panel tests are authored branch evidence only. Purple styling remains unapproved.
4. **Pagination:** SRC-OLD-078 maps to INV-OLD-073/087/141 and INV-NEW-011/043/062/120. The old TextPainter pagination prototype is not proof of current page-flow acceptance; whole-question movement and multi-page semantics remain governed by the current engine/Core contracts.
5. **Template source alternatives:** SRC-OLD-067/068/073/074/081/083/085–087 map to INV-OLD-129/130/133 and INV-NEW-147/148/167. Keep the distinction between legacy programmatic layout, protected official PNG reference and unapproved vector/programmatic template branches.
6. **Text diagnostic branches:** SRC-OLD-070/071/072 map to INV-OLD-158/159/160 and INV-NEW-139/151. PR #24/#25/#27/#28 are diagnostic/test branches, not production fixes; use exact-head CI evidence rather than older run snapshots.
7. **Vector PDF branch:** SRC-OLD-079/080 maps only to INV-OLD-166 and the current PDF research gate INV-NEW-142; it is not a new approved PDF decision or feature.
8. **No duplicate feature IDs:** legacy symbol picker, quick templates, side panels, bilingual language, pagination and E1 canvas remain mapped to their existing INV-OLD records; only the previously unrepresented legacy rendering distinction, vector PDF PoC, programmatic A4 alternatives, text-corpus evidence state and three-page cap ambiguity received new records.

### Progress after batch 26

- Legacy repository branch census: all 34 non-main branches compared against main; selected branch docs and code inspected for source-specific decisions.
- Unmerged POCs: vector PDF export and programmatic A4 alternatives recorded without promoting them to approved product architecture.
- Legacy template provenance: distinguished the original programmatic Android layout from the current protected official template PNG.
- Text corpus: corrected the stale 0/17 snapshot using current PR #24/#25 exact-head CI evidence; 34 tests have CI pass evidence, while the 102-case matrix and device/output gates remain open.
- Multi-page scope: the legacy three-page/21-question measurement is preserved as a source-specific configuration, not silently promoted to a global limit.
- Remaining: final source/INV ID and semantic duplicate audit, complete current PR/Issue/CI refresh, and cross-repository omission/supersession review before declaring the inventory complete.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R0 progress: 80% — IN PROGRESS.**  
`████████████████░░░░` 80%

**Overall inventory progress: 78% — IN PROGRESS.**  
`████████████████░░░░` 78%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.43 R0/R1/R2 — Reverse crosswalk of INV-NEW-134…152 and explicit disposition of INV-OLD-165…167; numbering-gap namespace correction, batch 27 (2026-12-02)

### A. Reverse crosswalk — current records INV-NEW-134…152

The following table closes the reverse-crosswalk range left after batch 24. A legacy reference is recorded as provenance/semantic lineage, not as proof that the older item had the same approval state or technical detail. "No direct legacy equivalent" is an intentional result where the current record is a later owner policy, new shared-system design, or research boundary.

| Current ID | Legacy provenance / closest INV-OLD lineage | Reverse disposition | Reconciliation and limitation |
|---|---|---|---|
| INV-NEW-134 | INV-OLD-045/048/121/122 | MATCH / REFINEMENT | The permanent remote release-control invariant and distinct free-pilot/paid-launch gates have direct lineage in ADR-002 and the legacy release-control decisions. Current owner-controlled HTTPS policy endpoint, version/minimum-version rules, APK integrity/signature/install flow and explicit Phase 2 minimum gate are more precise current requirements. The old wording does not authorize release/deployment or billing. |
| INV-NEW-135 | INV-OLD-045…048/079/081 | PARTIAL LINEAGE + NEW FUTURE-COMPATIBILITY GOVERNANCE | Old Pro/modularity, future service, and Assessment Design candidates are related, but there is no old equivalent for the full E5/E6/E7/AI extension compatibility matrix or its individual approval gates. The AI/provider-independent boundary is new architecture governance, not an approved feature or eighth engine. |
| INV-NEW-136 | INV-OLD-004…008/043/132/153 | MATCH / DESIGN REFINEMENT | Core schema/envelope, migration and preservation requirements provide the lineage. DAC-03…07 is a later owner-approved policy decomposition; exact API, schema, validator versions, receipt implementation and tests remain unapproved/open. Do not promote the earlier generic Document Core proposal into the DAC contract. |
| INV-NEW-137 | INV-OLD-006…009/036…039/043/132 | MATCH / DESIGN REFINEMENT | Stable identity, question/part marks, order independence and migration/preservation have legacy lineage. DIR-DC-001 adds explicit owner-issued identity, copy/import remapping, restore-conflict and provenance policies. Concrete schema/algorithms/proof remain open. |
| INV-NEW-138 | INV-OLD-020/043/044/153 | PARTIAL LINEAGE; NEW OWNER-APPROVED SHARED POLICY | Reversible mutation and no-regression requirements are old lineage. CH-POL-01…12 and the G4/G6 audit coverage are later owner-approved specification policy, not a legacy feature and not implementation evidence. CH-POL-12 remains open; IG-01…08 and E1–E7 inverse/replay declarations remain open. |
| INV-NEW-139 | INV-OLD-025…030/145/158…160 | PARTIAL / TECHNOLOGY AND EVIDENCE REFINEMENT | Arabic/English/BiDi, typography and kashida requirements plus diagnostic CI records are the legacy lineage. Native Flutter as baseline, Quill as isolated challenger, and separate PDF shaping adapter evaluation are current bounded research decisions; no editor or shaping package is approved for production. |
| INV-NEW-140 | INV-OLD-031…035/155/156 | PARTIAL / TECHNOLOGY GATE REFINEMENT | Mathematical notation, Arabic variables, symbol search and technology-selection discipline are the lineage. The current bounded comparison and separation of Math2SVG from WebView paths refine that scope; no renderer, CAS or package is selected, and calculus/unlimited CAS is not authorized. |
| INV-NEW-141 | INV-OLD-010/012…015/058/085…088/149 | PARTIAL / PRODUCT-OWNED CORRECTNESS REFINEMENT | Geometry and coordinate requirements are the lineage. The current owner-approved E4 scope keeps semantic correctness product-owned and third-party libraries as references/adapters; no library is accepted as correctness authority and the authored intersection matrix is not executed evidence. |
| INV-NEW-142 | INV-OLD-131/132/152/153; OPEN-005/OPEN-012 | NO DIRECT APPROVED LEGACY EQUIVALENT — NEW RESEARCH PROPOSAL | Legacy import/migration and PDF output obligations are adjacent but do not constitute an approved arbitrary-PDF import subsystem. Preserve PDF visual source, semantic reconstruction and OCR as separate capabilities. No parser, import schema or OCR scope is approved; the research remains NOT APPROVED / NOT CLOSED. |
| INV-NEW-143 | INV-OLD-008/043/075/132/153 | MATCH / PERSISTENCE CARRY-FORWARD REFINEMENT | Legacy migration, restore, asset and PDF integrity obligations are the lineage. G2-O01…O10 make cross-system routes explicit; Persistence G6 closes audit characterization only. Production conformance and executed acceptance remain unproven; whole-document retention/purge remains undefined. |
| INV-NEW-144 | INV-OLD-006/008/009/020/036/043 | PARTIAL LINEAGE + NEW OWNER-APPROVED IDENTITY SEPARATION | Stable IDs, migration, command/history and persisted document state are related legacy concerns. The four-way separation of Operation/Request ID, Candidate ID, canonical fingerprint and DocumentRevision is a new owner-approved design policy; exact formats, algorithms, APIs and retry matrix remain unapproved. |
| INV-NEW-145 | INV-OLD-020/043/044/153 | PARTIAL LINEAGE + NEW OWNER-APPROVED FAILURE POLICY | Reversible operations, durable state and recovery are the lineage. The post-commit History-publication failure policy is a later owner decision; its outbox/atomicity/deduplication/restart-recovery representation and executable acceptance remain open. |
| INV-NEW-146 | INV-OLD-041/042/081/150/151 and INV-OLD-092/093/095 | PARTIAL / OWNER-APPROVED PRODUCT DIRECTION REFINEMENT | Legacy parity, Assessment Design and reusable question-bank research provide lineage. The open-ended data-driven library and four entry paths are a newer owner-approved direction; seed catalogue is not exhaustive, and no question kind is automatically available for every subject/grade. |
| INV-NEW-147 | INV-OLD-049…061/133/147/148 | MATCH / TEMPLATE REQUIREMENT REFINEMENT | Legacy school identity, logo, student-name labels, score grid and protected-template requirements are direct lineage. Current policy separates branding controls from fixed geometry and clarifies one shared writing field with bilingual labels; exact default asset and visual acceptance remain open. |
| INV-NEW-148 | INV-OLD-014/056/060/061/133/148 | PARTIAL / REPOSITORY PROVENANCE FINDING | Legacy logo/template references and protected-template invariants are related. The byte-identical official template PNG and changed default-logo path/blob are a new repository comparison finding; binary identity does not prove emblem visual equivalence or owner approval. No silent logo replacement is permitted. |
| INV-NEW-149 | INV-OLD-016…019/028/033/073/156/166 | PARTIAL / IMPLEMENTATION SNAPSHOT, NOT TECHNOLOGY APPROVAL | Legacy output, fonts and candidate technology references are related. Current pubspec declarations establish dependency presence only; they do not select final PDF/math/chemistry renderers or approve a semantic source of truth. INV-OLD-166 remains an unmerged PoC, not production adoption evidence. |
| INV-NEW-150 | INV-OLD-045…048/121/122 | PARTIAL / OWNER-APPROVED PRODUCT MODEL REFINEMENT | Pro readiness, service separation, release-control and free-pilot decisions provide lineage. The clarified offline-first core, free pilot, permanent Base and optional Pro License Center model is a later owner-approved product policy; activation details, grace period, billing and paid launch remain gated as recorded. |
| INV-NEW-151 | INV-OLD-025…030/145/158…160 | MATCH / TEST-EVIDENCE REFINEMENT | Text, BiDi, kashida and diagnostic PR requirements provide direct lineage. The 102-case plan, 34 authored tests and exact-head CI evidence are evidence-state detail, not full corpus, handset, PDF or print acceptance. |
| INV-NEW-152 | INV-OLD-040/073/087/129/141/127 | OPEN SCOPE CONFLICT / NO OWNER RESOLUTION FOUND | Legacy page-count and template measurements show three pages/21 questions; the Issue #22 package specifies known one/two/three-page grade-grid behavior. Neither source establishes a global three-page maximum. Do not impose a three-page cap on Core or Page Flow absent explicit owner resolution. |

### B. Explicit legacy-to-current disposition — INV-OLD-165…167

| Legacy ID | Current match / related records | Disposition | Exact result |
|---|---|---|---|
| INV-OLD-165 | INV-NEW-147/148; INV-NEW-098/132; SRC-OLD-067/073 and SRC-NEW-107/108 | MATCH AS A PROVENANCE DISTINCTION; NOT A TEMPLATE-IMPLEMENTATION MATCH | The legacy app's programmatic XML/Java layout and the current protected official PNG are different artifacts and different implementation histories. Preserve the old fact for Phase 3 parity, while the current PNG remains governed by the current protected-template owner decision. Never describe the PNG as the legacy app's original full-page background. |
| INV-OLD-166 | INV-NEW-044/112/142/149; SRC-OLD-079/080 | LEGACY-ONLY POC; NO APPROVED CURRENT IMPLEMENTATION EQUIVALENT | The vector/searchable PDF exporter is a branch-only candidate with authored test source, no PR/merge and no exact-head CI acceptance. Current independent PDF & Print requirements and PDF Import research are adjacent but not equivalent. Keep the PoC as comparative evidence only; do not promote Syncfusion usage, embedded JSON or font behavior to current architecture. |
| INV-OLD-167 | INV-NEW-098/112/132/147/148; SRC-OLD-068/081/083/087/092–094 | SUPERSEDED / UNMERGED ALTERNATIVES | Programmatic/vector A4 branches do not supersede the owner-protected template and independent PDF renderer. Preserve any measured detail only after independent verification against the controlling source artwork. No branch/PR authorizes a template redesign, purple styling or RepaintBoundary PDF capture. |

### C. Inventory-number namespace correction — INV-OLD-068 / INV-OLD-069

The earlier gap scan treated the absence of `INV-OLD-068` and `INV-OLD-069` as a possible missing-record warning. Source inspection now resolves the apparent ambiguity:

- The identifiers `SRC-OLD-068` and `SRC-OLD-069` are valid **source-reference IDs**, not inventory IDs. They refer respectively to the unmerged programmatic A4 template branch document and the dynamic side-panel audit document.
- Those source references are explicitly recorded in the batch-26 source table and mapped to existing INV-OLD-128/129/133 and INV-OLD-167.
- No canonical inventory items numbered INV-OLD-068 or INV-OLD-069 are defined in the current register. This is an unused numbering gap, not evidence of an omitted decision or feature. Do not create placeholder or invented records to fill it.
- The actual legacy inventory item sequence is INV-OLD-001…067 followed by INV-OLD-070…167; all defined items in that sequence have an explicit legacy-to-current disposition in batches 12–15 and 27.

### D. Duplicate and approval-state controls

1. **No new canonical feature IDs created:** this batch adds reverse-provenance links and dispositions only. It does not duplicate current product capabilities.
2. **Current policy versus legacy lineage:** INV-NEW-136…145 include later owner-approved design/failure policies. Their older lineage does not make the detailed current policy historically approved; current owner approval dates and evidence boundaries remain controlling.
3. **Candidate/research-only records:** INV-NEW-142 and INV-OLD-166 remain proposals/PoCs, not approved capabilities or technology choices.
4. **Open scope conflict:** INV-NEW-152 remains unresolved; three-page legacy measurements do not become a product-wide cap.
5. **Provenance is not equivalence:** INV-OLD-165 and INV-OLD-167 are not the same template implementation. INV-OLD-166 is not the same thing as PDF Import.
6. **No level allocation:** this batch completes reverse-provenance for current IDs 134…152 and explicit mapping for old IDs 165…167. It does not allocate any item to L1/L2/L3.

### E. Progress after batch 27

- Legacy-to-current coverage: every defined INV-OLD item from 001…067 and 070…167 now has an explicit disposition; the unused 068/069 sequence gap is explained by the separate SRC-OLD namespace.
- Current-to-legacy coverage: INV-NEW-001…152 now has a reverse-provenance disposition, including explicit new-policy/research records with no direct legacy equivalent.
- Status distinctions preserved: full match, partial/refinement, gap/no direct equivalent, conflict/open scope, duplicate provenance, historical proposal, superseded branch alternative, and candidate-only evidence remain distinct.
- Remaining final checks: rerun a machine-assisted ID/semantic duplicate scan, verify source-reference completeness against the branch/source census, and refresh current PR/Issue/CI evidence before declaring the inventory fully reconciled.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 98% — IN PROGRESS.**  
`███████████████████░` 98%

**R0 progress: 82% — IN PROGRESS.**  
`████████████████░░░░` 82%

**Overall inventory progress: 80% — IN PROGRESS.**  
`████████████████░░░░` 80%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.44 R0/R1/R2 — Machine-assisted semantic duplicate scan, first adjudication and live PR/Issue/CI refresh; batch 28 (2026-12-02)

### A. Scan scope and method

The current canonical inventory was re-fetched from `phase-2-engine-map` and scanned independently of the reverse-provenance tables.

- Canonical current inventory IDs found: **152/152** (`INV-NEW-001…152`); no missing ID in this range.
- Candidate comparison used the canonical item title, approval/state classification, domain candidate and source/reconciliation description. A token-weighted similarity pass was used only to identify review candidates; similarity score is not a duplicate verdict.
- High-similarity candidates were then manually compared against the controlling consolidated register sections and relevant source/PR/Issue evidence.
- No canonical record was deleted or renumbered in this batch. Original IDs and provenance are preserved.

### B. Adjudicated semantic clusters

| Candidate cluster | Adjudication | Required treatment |
|---|---|---|
| INV-NEW-008 / INV-NEW-115 | **DUPLICATE POLICY RECORD — high confidence.** Both represent the same owner-approved Bundle B policy package: separate durable Request Result Delivery and History Publication, independent stable IDs/retry/recovery, revision ordering, no repeated Commit, and session behavior. INV-NEW-008 is the detailed canonical policy record; INV-NEW-115 is a later approval/status summary with the same policy substance. | Retain INV-NEW-008 as the single canonical policy record. Transfer/retain INV-NEW-115's owner-approval provenance and Round 42/Issue #19–20 references on INV-NEW-008, then mark INV-NEW-115 as a duplicate provenance pointer, not a second policy. Do not delete the ID. |
| INV-NEW-014 / INV-NEW-085 | **PARTIAL DUPLICATE / SAME E4 PRODUCT SCOPE.** Both state that Release One is a complete dynamic 2D educational geometry engine. INV-NEW-014 additionally records the 3D pre-launch boundary and the broad ten-domain scope; INV-NEW-085 adds concise E4 ownership wording and explicit E1 placement separation. The controlling register §7.1–7.2 confirms these are one E4 functional scope with adjacent ownership boundaries, not two capabilities. | Keep INV-NEW-014 canonical. Incorporate any unique E4/E1 ownership clarification from INV-NEW-085 if not already represented in the controlling row; retain INV-NEW-085 as a traceability/refinement pointer, not an independent feature. Preserve INV-NEW-087 separately because it is the specific 3D boundary. |
| INV-NEW-015 / INV-NEW-063 | **PARTIAL DUPLICATE / SAME E5 PRODUCT IDENTITY AND GRADE SCOPE.** Both define E5 as chemistry authoring and validation for Yemeni Grades 1–9, with ordinary text authoring retained. INV-NEW-015 is the controlling detailed redesign record for C1–C4/F1–F4, dependencies, shared curriculum and advisory validation; INV-NEW-063 repeats the product identity and grade boundary. The controlling register §8.0-A/C confirms one current E5 product scope. | Keep INV-NEW-015 canonical. Preserve any unique wording from INV-NEW-063 only if it adds a non-redundant constraint; otherwise classify INV-NEW-063 as a duplicate scope/provenance pointer. Do not remove the legacy E5 supersession history. |
| INV-NEW-044 / INV-NEW-112 | **RELATED, NOT DUPLICATE.** INV-NEW-044 is the bounded PDF & Print system/readiness finding, including the full missing output and physical-print gates. INV-NEW-112 is a narrower source-level statement about the current RepaintBoundary raster PDF and embedded project JSON. | Keep both. Cross-reference INV-NEW-112 as implementation evidence supporting the broader INV-NEW-044 finding; do not count it as a second PDF capability. |
| INV-NEW-120 / INV-NEW-124 | **RELATED EVIDENCE RECORDS, NOT TWO FEATURES.** Both concern PR #2. INV-NEW-120 describes the draft candidate's behavior and acceptance boundary; INV-NEW-124 records the exact-head CI run and Release APK artifact. The CI summary appears in both, but the evidence roles differ. | Keep INV-NEW-120 as the PR/candidate record and INV-NEW-124 as its exact CI/artifact evidence companion. Remove duplicated CI prose from one record during the later row-normalization pass and cross-link them. Neither record establishes merge, handset acceptance or Issue #22 trigger completion. |
| INV-NEW-022 / INV-NEW-052 | **RELATED WITH AN OPEN RECONCILIATION, NOT DUPLICATE.** INV-NEW-022 records the owner-confirmed high-level private-versus-user-visible storage split. INV-NEW-052 records the unresolved conflict between the app-specific wording in the E6 contract and the Android/media user-visible categories. | Keep both. INV-NEW-052 is an explicit open conflict/gap record and must not be merged away or used to silently revise INV-NEW-022. |
| INV-NEW-016 / INV-NEW-069 | **PARENT POLICY AND COMPONENT DETAIL, NOT DUPLICATE.** INV-NEW-016 defines the cross-cutting advisory/non-destructive validation policy; INV-NEW-069 specifies the C4 local, versioned curriculum-knowledge and explainable-finding behavior. | Keep both; identify INV-NEW-016 as the policy invariant and INV-NEW-069 as the C4 specialization. |
| INV-NEW-073 / INV-NEW-140 | **DISTINCT TECHNOLOGY GATES.** INV-NEW-073 concerns E5 chemistry technology; INV-NEW-140 concerns E3 mathematics technology. Similar candidate libraries and WebView references do not make the domains equivalent. | Keep both; preserve separate corpora, evaluation criteria and engine ownership. |
| INV-NEW-029 / INV-NEW-030 / INV-NEW-061 / INV-NEW-076 | **DISTINCT STATUS SCOPES, NOT DUPLICATE FEATURES.** INV-NEW-029 covers the five shared-system audit dispositions; INV-NEW-030 covers all seven engine status dispositions; INV-NEW-061 is E7's explicit closure record; INV-NEW-076 preserves the E1–E4 READY baseline. | Keep all, with their scope and chronology explicit. Do not collapse engine and shared-system taxonomies or treat status records as implementation features. |
| INV-NEW-118 / INV-NEW-123 | **DISTINCT IMPLEMENTATION EVIDENCE AND RELEASE TRIGGER.** INV-NEW-118 records PR #1 merged implementation/CI evidence. INV-NEW-123 records the independent owner-designated handset-install/notification trigger, which CI and merge do not satisfy. | Keep both. The trigger remains unproven until owner-confirmed evidence exists. |
| INV-NEW-125 / INV-NEW-129 | **DISTINCT SOURCE DEFECTS.** INV-NEW-125 is fixed-seven-per-page ordinal/index calculation under variable Page Flow; INV-NEW-129 is unconditional final-page six-slot reservation that can displace a seventh real question. | Keep both as separate defect and acceptance cases. |
| INV-NEW-147 / INV-NEW-148 | **DISTINCT PRODUCT POLICY AND REPOSITORY PROVENANCE.** INV-NEW-147 defines owner-approved branding controls within the protected template; INV-NEW-148 records a verified binary/path delta for the default logo with acceptance unresolved. | Keep both; repository identity is not product approval. |
| INV-NEW-008 / INV-NEW-009 / INV-NEW-145 | **RELATED, DIFFERENT POLICY SLICES.** INV-NEW-008 owns the two durable delivery obligations; INV-NEW-009 owns the in-memory live-session Undo/Redo lifecycle; INV-NEW-145 records the specific post-commit History-publication failure invariant and its still-open durable representation. | Keep all three with explicit parent/child or cross-reference links. Do not merge away the distinct session and post-commit failure obligations. |

### C. First-pass deduplication outcome

- **One high-confidence duplicate policy record:** INV-NEW-115 → INV-NEW-008.
- **Two high-confidence partial duplicate scope records:** INV-NEW-085 → INV-NEW-014; INV-NEW-063 → INV-NEW-015.
- **One evidence-overlap pair:** INV-NEW-120 / INV-NEW-124, retained as candidate versus CI/artifact evidence.
- **Remaining reviewed high-similarity pairs:** retained as distinct policy, subsystem, defect, status, conflict or evidence records for the reasons stated above.
- This is a first adjudication, not yet the final semantic closure. The row-level normalization and source-reference transfer for the three duplicate candidates must be completed and verified in a subsequent batch. No source requirement, owner decision, implementation finding or historical record is discarded.

### D. Live GitHub PR, Issue and CI refresh

The following state was checked directly against current repository metadata on 2026-12-02:

**Pull requests**
- PR #1 — merged/closed. Its merge and CI evidence remain historical implementation evidence; no handset-trigger proof is inferred.
- PR #2 — OPEN / DRAFT / UNMERGED. Exact head `1b16ea901506bfaf7c35c567cef6df52904bac42`; push workflow run `45824714280` completed SUCCESS. It remains a candidate branch, not accepted main implementation.
- PR #3 — merged/closed. Its merge and CI evidence remain separate from requirements reconciliation and handset acceptance.
- PR #21 — OPEN / DRAFT / UNMERGED. Exact head `ed39dd40cca569f63c9ff960de8bff264747ef26`; pull_request workflow run `46708147175` completed SUCCESS. The push-event query returned no run; the pull_request-event query found the exact-head successful run. No merge authorization is implied.
- PR #22 — OPEN / DRAFT / UNMERGED. Exact head `2d8031babb045acb15ce58fdf50975f7f4a4eba8`; no matching push or pull_request workflow run was returned for that head. It is the exceptional bounded Document Core/G3 prerequisite scope, not the legacy Issue #22 grade-grid package. Its own scope record explicitly keeps Core OPEN, L1/L2 NOT MET, CH PHASE HOLD and G3 NOT MET.

**Owner issues and evidence requests**
- Issue #19 remains OPEN. Its Round 42 owner comment approves Bundle B policy but leaves BLK-CH-G3-01/02 technical lifecycle, durable publication, deduplication, acknowledgement/cursor and crash/recovery evidence OPEN.
- Issue #20 remains OPEN for technical reconciliation only. Its owner-policy question is RESOLVED by the explicit APPROVED Round 42 comment; do not create another policy issue or treat the issue as an unanswered owner-policy request.
- OER Issues #4…#16 are present as OPEN issued requests. Their creation/issuance is not evidence receipt or technical acceptance. No owner evidence response was established by this refresh.
- The separate PR #22 is not the old grade-grid Issue #22 and must not be conflated with it.

**CI qualification**
- PR #2's exact-head push run is PASS.
- PR #21's exact-head pull_request run is PASS; its push-event query is empty, which is not evidence of a failed workflow.
- PR #22 has no matching run in the queried push/pull_request events.
- No CI result establishes merge, runtime/device behavior, PDF/print fidelity, owner acceptance or release-trigger completion.

### E. Remaining semantic/source audit work

1. Normalize the three duplicate candidate rows while preserving every original INV ID and source lineage.
2. Re-run the semantic scan after normalization and inspect medium-similarity pairs plus cross-table references, not only the highest-scoring candidates.
3. Verify every SRC-OLD/SRC-NEW source row against the complete repository/branch census and confirm each source has a disposition.
4. Continue the adversarial conflict/supersession review, including chronology and explicit owner approval state.
5. Complete the cross-repository Issue/PR/CI evidence refresh, including any newly updated comments, exact-head workflow runs and branch-only artifacts.
6. Do not begin L1/L2/L3 allocation until these checks and the inventory's final source/evidence closure are complete.

### F. Progress after batch 28

- Canonical current inventory scan: 152/152 IDs detected; no missing current ID in the defined range.
- Semantic candidate generation and first manual adjudication completed; three duplicate/partial-duplicate clusters identified for row normalization.
- Controlling E4/E5 scope and storage sources rechecked; distinct policy/evidence/conflict clusters preserved.
- Live PR #1/#2/#3/#21/#22, Issue #19/#20 and OER #4…#16 status refreshed; exact-head CI event type corrected for PR #21.
- Remaining: row normalization, second-pass scan, full source-reference completeness, and complete cross-repository issue/PR/CI evidence closure.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 84% — IN PROGRESS.**  
`████████████████░░░░` 84%

**Overall inventory progress: 82% — IN PROGRESS.**  
`████████████████░░░░` 82%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.45 R1/R2 — Duplicate-row normalization and provenance preservation; batch 29 (2026-12-02)

### A. Canonical-row normalization completed

The three duplicate/partial-duplicate candidates from batch 28 have now been normalized in the canonical inventory table without deleting or renumbering any record:

| Canonical record | Duplicate pointer | Applied change |
|---|---|---|
| INV-NEW-008 | INV-NEW-115 | INV-NEW-008 remains the sole Bundle B policy record. Its source cell now explicitly identifies INV-NEW-115 as a duplicate approval/status provenance pointer. INV-NEW-115 now states that it carries Round 42 approval provenance only and is not a second policy. |
| INV-NEW-014 | INV-NEW-085 | INV-NEW-014 remains the sole E4 Release-One dynamic 2D scope record and now explicitly records the E4 geometric-meaning / E1 page-canvas-placement boundary. INV-NEW-085 now remains only as a duplicate/refinement source pointer, preserving the detailed E4 source trace and the non-operational 3D boundary remains in the canonical scope. |
| INV-NEW-015 | INV-NEW-063 | INV-NEW-015 remains the sole E5 current product-scope record. INV-NEW-063 now preserves the same product identity, Grades 1–9 scope and text-authoring fallback as a duplicate scope/provenance pointer, not an independent capability. |

### B. Preservation and authority checks

- All three duplicate pointers retain their original inventory IDs and source lineage; no row was deleted.
- Bundle B approval provenance remains linked to the actual owner comments on Issues #19 and #20. Issue #19 remains technically open; Issue #20's owner-policy decision is resolved while technical reconciliation remains open.
- E4 scope remains controlled by Unified Register §7.1–7.2; the 3D pre-launch restriction remains explicit and is not weakened by the duplicate-pointer treatment.
- E5 scope remains controlled by Unified Register §8.0-A/C and the current C1–C4/F1–F4 redesign. Historical C1–C6 proposals remain superseded and are not reactivated.
- The source inventory and reverse-crosswalk tables are unchanged in identity and still preserve the prior-to-current lineage.

### C. Verification

The updated live file was fetched again from `phase-2-engine-map`. Verified:
- INV-NEW-008 identifies INV-NEW-115 as duplicate provenance only.
- INV-NEW-014 identifies INV-NEW-085 as duplicate/refinement only and records E4/E1 ownership separation.
- INV-NEW-063 explicitly points to INV-NEW-015 as duplicate scope only.
- INV-NEW-085 and INV-NEW-115 carry explicit duplicate-of dispositions.
- No source or inventory IDs were removed or renumbered.

**Batch 29 Commit:** `c6f1673ea945677ea4c2c01bea2d07d09d664400`  
**Verified inventory blob:** `481885c7cf028e678171bbd4efe09a4a35cde373`

### D. Remaining work

1. Run a second semantic scan after normalization and inspect medium-similarity candidates plus every cross-reference to INV-NEW-063/085/115.
2. Confirm no other duplicate policy or product-scope records remain hidden behind different terminology.
3. Complete source-reference census and disposition verification across both repositories and all inventoried legacy branches.
4. Complete chronology/adversarial review for conflicts, supersession and owner approval state.
5. Finish live PR/Issue/CI refresh, including exact-head runs and any new owner comments or artifacts.
6. Keep L1/L2/L3 distribution blocked until the inventory is fully reconciled.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 84% — IN PROGRESS.**  
`████████████████░░░░` 84%

**Overall inventory progress: 83% — IN PROGRESS.**  
`████████████████░░░░` 83%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.46 R1/R2 — Second semantic scan after normalization; medium-similarity adjudication; batch 30 (2026-12-02)

### A. Scan coverage and limits

The canonical inventory was fetched again from `phase-2-engine-map` after batch 29 normalization.

- Canonical current inventory rows: **152/152** (`INV-NEW-001…152`); no missing identifier.
- Rebuilt the text-similarity candidate index over the normalized current-record table. The medium-similarity band produced 767 pair candidates at the deliberately permissive screening threshold; this is a candidate pool, not 767 presumed duplicates.
- Screened the 40 highest-ranked medium-band pairs against their complete record purposes, authority status, scope, chronology and source roles. The screen is intentionally conservative: a similarity score cannot override distinct ownership, evidence type, maturity level or decision chronology.
- Rechecked every non-row cross-reference to the three normalized pointers INV-NEW-063, INV-NEW-085 and INV-NEW-115. Active current-scope prose was corrected where it still treated INV-NEW-063 as a canonical E5 scope record. Historical audit findings and earlier-round outcome tables were retained as historical records, not silently rewritten.
- No new record was created, deleted or renumbered in this pass.

### B. Medium-similarity candidate adjudication

| Candidate pair / cluster | Adjudication | Reason and disposition |
|---|---|---|
| INV-NEW-031 / INV-NEW-040; INV-NEW-029 / INV-NEW-030 / INV-NEW-076 | **DISTINCT AUDIT SCOPE AND STATUS TAXONOMIES.** | INV-NEW-031 is the cross-domain R0–R7 planning audit; INV-NEW-040 is the CH-specific audit/implementation hold; INV-NEW-029 is five shared-system status; INV-NEW-030 is seven-engine status; INV-NEW-076 preserves E1–E4 READY baseline. Keep all; do not merge status taxonomies or mistake audit closure for technical closure. |
| INV-NEW-072 / INV-NEW-149; INV-NEW-139 / INV-NEW-140 | **DISTINCT DEPENDENCY POLICY, REPOSITORY SNAPSHOT AND TECHNOLOGY GATES.** | INV-NEW-072 defines E5 mandatory/conditional dependencies; INV-NEW-149 reports what packages happen to be declared in the inspected pubspec; INV-NEW-139 and INV-NEW-140 are separate E2 and E3 technology evaluations. Keep all; dependency presence is not approval and E2/E3 technology gates cannot be collapsed. |
| INV-NEW-096 / INV-NEW-098 / INV-NEW-132 / INV-NEW-147 | **RELATED TEMPLATE/UI DOMAIN, FOUR DIFFERENT RECORD ROLES.** | INV-NEW-096 is a broad source-03 control inventory; INV-NEW-098 is the protected-template constraint; INV-NEW-132 is verified current-main lower-strip/side-capsule behavior and its conflict; INV-NEW-147 is the later owner-approved school-identity/branding configuration policy. Keep all; do not let a source-video control list or observed implementation override the protected-template authority. |
| INV-NEW-020 / INV-NEW-108 / INV-NEW-109 / INV-NEW-126 | **REQUIREMENT, MODEL GAP AND TWO DISTINCT SOURCE DEFECTS.** | INV-NEW-020 is the approved integer-only optional-mark requirement; INV-NEW-108 is the broad current E7 model gap; INV-NEW-109 is side-label reconstruction/new-question data loss; INV-NEW-126 is the free-form sideLabelLeft versus typed canonical mark mismatch. Keep all; they support different acceptance tests and must not be collapsed into one generic grading defect. |
| INV-NEW-064 / INV-NEW-075 | **CURRENT DECOMPOSITION VERSUS HISTORICAL SUPERSESSION RULE.** | INV-NEW-064 defines current C1–C4; INV-NEW-075 marks historical C1–C6/old level and dependency decisions as superseded. Keep both because one states current structure and the other protects chronology and prevents reactivation of obsolete scope. |
| INV-NEW-085 / INV-NEW-115 | **SIMILARITY FALSE POSITIVE AFTER NORMALIZATION.** | INV-NEW-085 is a duplicate/refinement pointer to E4 scope INV-NEW-014; INV-NEW-115 is a duplicate approval-provenance pointer to Bundle B policy INV-NEW-008. Their similar duplicate-status wording does not imply shared scope or source authority. Keep both pointers. |
| INV-NEW-119 / INV-NEW-121 | **DISTINCT PR EVIDENCE.** | INV-NEW-119 records merged PR #3 and its still-open semantic layout comparison; INV-NEW-121 records draft PR #21 and its exact-head CI pass without APK upload. Keep both; separate branches, commits, outcomes and acceptance gates. |
| INV-NEW-010 / INV-NEW-143 | **DISTINCT OPEN RETENTION DECISION AND PERSISTENCE CARRY-FORWARD REGISTER.** | INV-NEW-010 is the unresolved whole-document retention/purge owner decision; INV-NEW-143 is the ten-item Persistence G2 technical obligation set. G2 audit closure does not resolve the product retention policy. Keep both. |
| INV-NEW-026 / INV-NEW-028 | **DISTINCT FUTURE ARCHITECTURE DIRECTIONS.** | INV-NEW-026 governs criteria for any future engine and possible AI assistant; INV-NEW-028 records the broader 15-domain school-platform expansion constraint. Keep both; neither authorizes speculative implementation. |
| INV-NEW-041 / INV-NEW-138 | **ENGINE-OWNED INVERSE/REPLAY POLICY VERSUS CH COMMON MUTATION POLICY.** | INV-NEW-041 allocates semantic inverse/replay ownership to E1–E7; INV-NEW-138 records the CH-POL and CH-L2 audit/specification baseline, including open CH-POL-12. Keep both; the CH policy does not replace engine-specific inverse declarations. |
| INV-NEW-006 / INV-NEW-007 / INV-NEW-038 | **DISTINCT AUTHORITY MAP, BACKUP/RESTORE WORKFLOW AND CORE EXCLUSIONS.** | INV-NEW-006 allocates cross-system canonical authority; INV-NEW-007 defines backup/restore as a workflow with split owners; INV-NEW-038 defines Core lifecycle exclusions and route ownership. Keep all; no shared-system or engine boundary is duplicated. |
| INV-NEW-022 / INV-NEW-023 | **DISTINCT STORAGE PLACEMENT AND DELETED-PROJECT RETENTION.** | INV-NEW-022 defines private versus user-visible storage categories and unresolved path details; INV-NEW-023 defines the owner-confirmed 30-day Deleted-project lifecycle and independent PDF retention. The latter does not resolve INV-NEW-010 whole-document purge. Keep both. |
| INV-NEW-034 / INV-NEW-042 | **DISTINCT CORE RECEIPT CONTRACT AND PERSISTENCE AUDIT STATUS.** | INV-NEW-034 defines exact-candidate admission receipt/fingerprint/revision binding; INV-NEW-042 summarizes Persistence audit closure and open conformance obligations. Keep both; a receipt design does not establish Persistence conformance. |
| INV-NEW-051 / INV-NEW-054 / INV-NEW-136 / INV-NEW-143 | **RELATED BACKUP/RESTORE AND ADMISSION CONTRACTS, NOT DUPLICATE RECORDS.** | INV-NEW-051 is the E6 manifest-plus-bytes backup/restore contract; INV-NEW-054 is its binding L1/L2 acceptance safeguard; INV-NEW-136 is the wider owner-approved DAC-03…07 admission/asset compensation/batch policy; INV-NEW-143 is the Persistence cross-system carry-forward register. Preserve each as contract, acceptance, cross-system design and implementation-obligation layers. |
| INV-NEW-008 / INV-NEW-145 | **PARENT DURABLE DELIVERY POLICY AND SPECIFIC POST-COMMIT FAILURE INVARIANT.** | INV-NEW-008 defines separate durable Request Result Delivery and History Publication obligations; INV-NEW-145 narrows the post-commit publication-failure rule, pending obligation and no-rollback/no-reexecution behavior. Keep both; INV-NEW-145 is a policy specialization and technical proof remains open. INV-NEW-115 remains provenance-only. |
| INV-NEW-012 / INV-NEW-044 / INV-NEW-112 | **ARCHITECTURE REQUIREMENT, SYSTEM AUDIT FINDING AND IMPLEMENTATION EVIDENCE.** | INV-NEW-012 defines the accepted-snapshot contract; INV-NEW-044 records the bounded PDF & Print readiness gap; INV-NEW-112 records the present raster PDF/project-JSON source behavior. Keep all; they are three evidence layers, not three output capabilities. |
| INV-NEW-011 / INV-NEW-043 / INV-NEW-110 / INV-NEW-152 | **PAGE-FLOW OWNERSHIP, AUDIT GAP, CURRENT CODE LIMIT AND UNRESOLVED PRODUCT BOUNDARY.** | INV-NEW-011 defines Page Flow as derived cross-engine capability; INV-NEW-043 records its incomplete current implementation; INV-NEW-110 records current one-segment-per-question/three-page implementation limits; INV-NEW-152 keeps the global three-page/21-question limit explicitly unresolved. Keep all; the implementation cap must not become a product rule by inference. |
| INV-NEW-001 / INV-NEW-005 / INV-NEW-053 | **DISTINCT METHOD ACCEPTANCE, PLANNING OUTPUT AND E6 TEST-SPECIFICATION MAPPING.** | INV-NEW-001 records Method D owner acceptance for seven engines subject to cross-document ratification; INV-NEW-005 records the 36 allocation IDs across twelve domains; INV-NEW-053 records E6's 39 mapped test specifications. Keep all; they measure different deliverables. |
| INV-NEW-072 / INV-NEW-084 | **E5 DEPENDENCY CLASSIFICATION VERSUS CROSS-CUTTING WEBVIEW RESTRICTION.** | INV-NEW-072 states WebView is not an approved E5 dependency; INV-NEW-084 sets the bounded specialist-surface rule for E3/E5 while Flutter/Dart retains app/document authority. Keep both; one is E5-specific dependency status, the other is the cross-engine architecture restriction. |
| INV-NEW-015 / INV-NEW-135 | **CURRENT RELEASE-ONE SCOPE VERSUS FUTURE GATED CANDIDATES.** | INV-NEW-015 defines approved E5 C1–C4/F1–F4 scope; INV-NEW-135 lists molecular structures, secondary-stage content, AI and other future candidates as separately gated. Keep both; future compatibility does not enlarge current scope. |
| INV-NEW-059 / INV-NEW-109 / INV-NEW-126 | **CANONICAL MARK AUTHORITY VERSUS SOURCE-CODE SYMPTOMS.** | INV-NEW-059 is the approved single-source mark/derived-total requirement; INV-NEW-109 and INV-NEW-126 document separate observed code paths. Keep all for traceability and distinct regression coverage. |
| INV-NEW-079 / INV-NEW-103 | **E2 RESPONSIBILITY BASELINE VERSUS CURRENT IMPLEMENTATION GAP.** | INV-NEW-079 defines E2 text ownership and boundary; INV-NEW-103 describes current single-string RTL editor limitations. Keep both; baseline and evidence of divergence are not duplicate requirements. |
| INV-NEW-100 / INV-NEW-134 | **COMMERCIAL ENTITLEMENT MODEL VERSUS PUBLIC RELEASE UPDATE/SECURITY GATE.** | INV-NEW-100 defines the Phase 3 License Center and paid-plan model; INV-NEW-134 defines a separate minimum release-update policy endpoint/package-integrity gate for public distribution. Keep both; release security is not licensing/entitlement. |
| INV-NEW-072 / INV-NEW-149; INV-NEW-104 / INV-NEW-149 | **IMPLEMENTATION SNAPSHOT DOES NOT REPLACE ENGINE TECHNOLOGY RESEARCH.** | Existing dependencies in INV-NEW-149 and current E3 tool behavior in INV-NEW-104 are source observations; INV-NEW-072/139/140 define approval and research boundaries. Keep the records separate and preserve the no-automatic-package-approval rule. |

### C. Cross-reference cleanup after duplicate normalization

The second pass found two active prose locations that still treated INV-NEW-063 as part of the canonical E5 scope range and one older Round 42 note that still described INV-NEW-115 as a policy record. These were corrected:

- Round 42 summary now identifies INV-NEW-008 as canonical policy, INV-NEW-115 as provenance-only, and INV-NEW-116 as the separate issue-status/technical-reconciliation record.
- Issue #26 Gate C reconciliation now points to canonical E5 scope INV-NEW-015, current C1–C4 decomposition INV-NEW-064, supersession record INV-NEW-075 and the E5 research source; INV-NEW-063 is explicitly identified as duplicate/provenance-only.
- The E5 “no new feature IDs” note now cites INV-NEW-015 and INV-NEW-064…075 rather than implying INV-NEW-063 is a canonical scope record.
- Earlier batch-28 and batch-29 audit tables remain intact as historical evidence of how the duplicate candidates were found and normalized.

### D. Second-pass outcome

- No additional high-confidence duplicate policy or product-scope record was established among the 40 highest-ranked medium-similarity pairs reviewed.
- The candidate pairs above are retained as distinct records with explicit role distinctions; they are not to be merged merely because they share vocabulary or adjacent source material.
- The three duplicate dispositions from batch 29 remain valid and are not reopened.
- The remaining 727 medium-band candidates (of the 767 generated) are not represented as adjudicated by this batch. They remain for targeted review where new source evidence, shared IDs, or unresolved cross-boundary conflicts raise their priority.
- No feature/decision distribution to L1/L2/L3 is performed in this batch.

### E. Next audit actions

1. Continue the remaining medium-band candidate pool using domain and source clustering, prioritizing repeated owner-decision wording, shared source IDs, overlapping acceptance criteria and contradictory state labels.
2. Perform source-reference census against the full legacy/build repository and branch inventory, including every SRC-OLD/SRC-NEW row and every source-to-record mapping.
3. Run adversarial chronology review for owner approvals, superseded decisions, open conflicts and later implementation evidence.
4. Refresh live PR/Issue/CI and owner-comment evidence where changes are newer than the last check.
5. Keep level allocation blocked until semantic, source and chronology closure are evidenced.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 85% — IN PROGRESS.**  
`█████████████████░░░` 85%

**Overall inventory progress: 84% — IN PROGRESS.**  
`█████████████████░░░` 84%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.47 R1/R2 — E6/Core/Persistence source-and-acceptance cluster adjudication; batch 31 (2026-12-02)

### A. Scope and method

This batch targeted the cross-boundary cluster in which E6 asset identity, import, reference lifecycle, backup/restore, Document Core admission, Persistence durability and Command & History recovery share source material or acceptance dependencies. The purpose was to test for hidden duplicate requirements and authority collisions, not to re-run the full 767-pair similarity index.

- Re-fetched the canonical inventory from `phase-2-engine-map`; the current register remains **152/152** records.
- Reviewed **18 targeted pair/cluster relationships** selected by shared domain, source lineage, owner boundary or acceptance dependency. The reviewed set is listed below so the scope is auditable.
- Compared the actual obligation represented by each record: owner, lifecycle stage, authority, input/output artifact, failure semantics, approval state and verification evidence.
- This is a targeted domain/source-cluster pass. It is **not** a claim that all 727 remaining medium-band candidates have been reviewed, nor is the 727 counter reduced: the earlier similarity index did not publish a stable pair-ID export that would let this targeted sample be safely subtracted from that pool.
- No inventory IDs were created, deleted or renumbered.

### B. Targeted adjudication

| Reviewed pair / cluster | Adjudication | Rationale and disposition |
|---|---|---|
| INV-NEW-035 / INV-NEW-046 | **DISTINCT DOCUMENT-GRAPH IDENTITY AND ASSET IDENTITY.** | INV-NEW-035 allocates identity/order authority across Core, E1, E6, E7 and Page Flow; INV-NEW-046 defines E6 AssetId and the asset record. AssetId is one owner-issued identity class inside the broader document identity graph. Keep both; Core graph validation must not mint or reinterpret AssetIds. |
| INV-NEW-036 / INV-NEW-042 | **DISTINCT VERSIONING ARCHITECTURE AND PERSISTENCE CONFORMANCE STATUS.** | INV-NEW-036 separates DB, document schema, canonicalization, engine payload, validator and Persistence revision versions with owner-specific migrations. INV-NEW-042 records Persistence audit status and open proof. Keep both; an approved versioning direction does not establish migration/recovery conformance. |
| INV-NEW-037 / INV-NEW-046 | **DISTINCT TYPED PAYLOAD VALIDATION AND ASSET RECORD CONTRACT.** | INV-NEW-037 allocates typed-payload validation to domain owners and envelope/graph validation to Core. INV-NEW-046 defines the E6-owned asset identity/metadata/reference model. Keep both; Core validates graph integrity but does not become the E6 asset validator. |
| INV-NEW-038 / INV-NEW-048 | **DISTINCT OPERATION ROUTING BOUNDARY AND E6 IMPORT PROTOCOL.** | INV-NEW-038 separates producer, Core admission, CH coordination, Persistence commit and E6 staging/promotion/compensation across operation routes. INV-NEW-048 specifies the concrete safe import sequence before Core admits a reference. Keep both; the import protocol instantiates one owner workflow but does not replace the cross-operation lifecycle boundary. |
| INV-NEW-046 / INV-NEW-047 | **ASSET IDENTITY CONTRACT VERSUS IMPORT-MODE POLICY.** | INV-NEW-046 says what identifies an asset and which metadata/reference semantics apply; INV-NEW-047 chooses import-by-copy as the default and defines optional external-link behavior. Keep both; changing import mode cannot change identity semantics. |
| INV-NEW-047 / INV-NEW-048 | **IMPORT SOURCE POLICY VERSUS STAGING/VERIFICATION SAFETY CONTRACT.** | INV-NEW-047 governs durable independence from picker/provider URIs and optional EXTERNAL_LINK; INV-NEW-048 governs byte staging, signature/size checks, integrity and safe promotion. Keep both; source acquisition and managed-byte admission are separate acceptance surfaces. |
| INV-NEW-048 / INV-NEW-049 | **IMPORT ATOMICITY/RECOVERY VERSUS REFERENCE-AWARE DELETION.** | INV-NEW-048 protects new asset creation and reference admission; INV-NEW-049 protects existing shared references, in-flight operations, undo/redo and orphan quarantine during removal. Keep both; opposite lifecycle directions require different failure and regression tests. |
| INV-NEW-049 / INV-NEW-050 | **REFERENCE GRAPH SAFETY VERSUS ASSET TRASH RETENTION.** | INV-NEW-049 prevents unsafe deletion while active/in-flight/restorable references exist; INV-NEW-050 defines the 30-calendar-day UTC trash expiry and idempotent cleanup trigger. Keep both; expiry is conditional on reference and recovery safety, not an unconditional purge timer. |
| INV-NEW-050 / INV-NEW-023 | **ASSET RETENTION VERSUS DELETED-PROJECT RETENTION.** | INV-NEW-050 governs E6 managed-asset trash; INV-NEW-023 governs the owner-confirmed Deleted-project lifecycle and independent PDF retention. Keep both; similar 30-day periods do not create one shared retention policy or resolve whole-document purge. |
| INV-NEW-051 / INV-NEW-052 | **BACKUP CONTENT/RESTORE SAFETY CONTRACT VERSUS STORAGE-LOCATION RECONCILIATION.** | INV-NEW-051 requires consistent versioned manifest-plus-bytes backup and staged restore; INV-NEW-052 leaves the exact private/user-visible storage roots and scoped-storage mapping unresolved. Keep both; a complete portable package does not settle where live originals and exported copies reside. |
| INV-NEW-051 / INV-NEW-054 | **GENERAL E6 BACKUP/RESTORE CONTRACT VERSUS BINDING LEVEL ACCEPTANCE SAFEGUARD.** | INV-NEW-051 states the technical package, snapshot, validation, staging and rollback contract. INV-NEW-054 explicitly prevents L1 acceptance by DB-only/manifest-only backup and adds stable-ID/byte integrity round-trip and L2 category coverage. Keep both; INV-NEW-054 is a stricter acceptance constraint, not a second backup design. |
| INV-NEW-051 / INV-NEW-007 | **E6 ASSET-DOMAIN PACKAGE CONTRACT VERSUS CROSS-SYSTEM BACKUP/RESTORE WORKFLOW OWNERSHIP.** | INV-NEW-051 defines the E6 manifest and managed-byte requirements. INV-NEW-007 allocates the outer container/package to Persistence, lifecycle coordination to CH, candidate admission to Core, asset-domain content to E6 and semantic validation to engines. Keep both; neither alone defines the complete end-to-end restore path. |
| INV-NEW-052 / INV-NEW-022 | **E6 STORAGE ROOT/VISIBILITY RECONCILIATION VERSUS GENERAL STORAGE CLASSIFICATION.** | INV-NEW-022 classifies private and user-visible storage categories and leaves path details open; INV-NEW-052 records the E6-specific apparent wording conflict between app-specific managed originals and Android/media user-visible categories. Keep both; resolve their shared path question through a single storage decision without erasing the broader classification. |
| INV-NEW-053 / INV-NEW-054 | **E6 LEVEL-ALLOCATION AUDIT OUTPUT VERSUS A BINDING L1/L2 ACCEPTANCE RULE.** | INV-NEW-053 records the approved 39-test specification mapping and its audit status; INV-NEW-054 carries a specific non-negotiable L1 backup round-trip safeguard and L2 asset-category coverage. Keep both; mapped test counts do not prove that the tests are authored, executed or passed. |
| INV-NEW-055 / INV-NEW-057 | **PIXEL-EDITING OWNERSHIP VERSUS MIXED-CONTENT QUESTION COMPOSITION.** | INV-NEW-055 allocates permitted pixel-level crop/rotate/flip/resize to E6, placement to E1 and question relationship to E7; INV-NEW-057 defines ordered mixed text/image content and leaves additional transforms/overlap/z-order details open. Keep both; E7 content order and E6 image manipulation are separate semantics. |
| INV-NEW-056 / INV-NEW-044 | **PDF PAGE-IMAGE RESOURCE LIFECYCLE VERSUS OUTPUT-SYSTEM READINESS.** | INV-NEW-056 allocates parsing/extraction/rasterization to PDF & Print and retained generated-resource identity/lifecycle to E6; INV-NEW-044 records the broader current raster-output gap and missing semantic/vector/print acceptance. Keep both; the resource contract is one dependency, not evidence that the output system is ready. |
| INV-NEW-058 / INV-NEW-059 | **MARK-TO-IDENTITY INTEGRITY VERSUS CANONICAL MARK/TOTAL MODEL.** | INV-NEW-058 protects the association of marks with stable Question/Part identity through create/reorder/save/reopen; INV-NEW-059 defines the single canonical optional integer mark source and derived totals. Keep both; identity-preservation scenarios and value/derivation rules require distinct acceptance coverage. |
| INV-NEW-060 / INV-NEW-143 | **E6 ACCEPTED-CONTRACT FOLLOW-THROUGH VERSUS PERSISTENCE G2 CROSS-SYSTEM OBLIGATION REGISTER.** | INV-NEW-060 records E6 accepted-contract implementation carry-forwards; INV-NEW-143 groups Persistence G2-O01…O10 with named owners/routes across Core, E6, CH and Page Flow. Keep both; one is the E6 owner-specific backlog and the other is the Persistence-led cross-system reconciliation register. Cross-link shared obligations rather than duplicating their implementation ownership. |

### C. Boundary and duplicate findings

1. **No additional duplicate canonical requirement was established** in these 18 targeted relationships. Similar source language reflects lifecycle adjacency, not identical acceptance meaning.
2. The principal boundary chain remains coherent: E6 owns AssetId, managed bytes, asset metadata, asset references and asset lifecycle; Core owns final candidate admission and document-graph integrity; Persistence owns durable document state and outer backup container/package; CH coordinates operation/history lifecycle; PDF & Print owns PDF extraction/rendering; E1/E7 retain their respective placement and question-content semantics.
3. The apparent E6 storage-location inconsistency remains a genuine unresolved reconciliation (INV-NEW-052), not a duplicate and not resolved by the generic storage categories in INV-NEW-022.
4. The two 30-day rules remain independent: asset trash expiry (INV-NEW-050) and Deleted-project lifecycle (INV-NEW-023). Neither resolves whole-document retention/purge (INV-NEW-010).
5. The E6 39-test mapping (INV-NEW-053) remains a specification/traceability result only. INV-NEW-054's mandatory L1 round-trip is an acceptance safeguard, not execution evidence.
6. No L1/L2/L3 assignment or implementation authorization was made.

### D. Verification and remaining work

- The source record table was checked against the live canonical rows; the 18 adjudications above preserve distinct record identities and role boundaries.
- No canonical inventory row or source ID was changed in this batch; this is a semantic adjudication/logging update only.
- The earlier 727 medium-band candidate count remains an unadjudicated pool count for reporting purposes because this targeted sample was not matched to a stable exported pair-ID list.
- Next priority: continue domain/source clustering for E7 marks/question content and cross-system Core/CH/Persistence admission/replay; then complete the source-reference census and adversarial chronology review. Reconcile every targeted decision with source IDs and the full old/new repository branch evidence before level allocation.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 85% — IN PROGRESS.**  
`█████████████████░░░` 85%

**Overall inventory progress: 84% — IN PROGRESS (unchanged; source-reference census remains the controlling bottleneck).**  
`█████████████████░░░` 84%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, level completion, Phase 2 closure or Issue #22 handset acceptance.


## 13.48 R1/R2 — E7 question, marks, numbering and page-flow source-cluster adjudication; batch 32 (2026-12-02)

### A. Scope and method

This batch examined E7's approved product model against the current implementation findings, with special attention to the distinction between semantic question data, presentation projections, page-flow fragments and implementation evidence.

- Re-fetched the current canonical inventory from `phase-2-engine-map`; all 152 INV-NEW records remain present.
- Reviewed **18 targeted pair/cluster relationships** across E7, E1, E2–E6, Document Core, CH, Persistence, Page Flow and PDF & Print.
- Compared authority, semantic object, lifecycle, data ownership, source-code path, acceptance meaning and evidence status. Similar words such as “question”, “grade”, “order” and “page” were not treated as proof of duplication.
- This is a targeted E7 source-cluster pass, not a full re-review of the remaining 727 medium-band similarity candidates. The pool count is unchanged because no stable pair-ID export was available to subtract this sample safely.
- No inventory IDs were created, deleted or renumbered.

### B. Targeted adjudication

| Reviewed pair / cluster | Adjudication | Rationale and disposition |
|---|---|---|
| INV-NEW-018 / INV-NEW-019 | **QUESTION-LIBRARY ENTRY/CATALOGUE VERSUS QUESTION AGGREGATE MODEL.** | INV-NEW-018 defines the open-ended library and four entry paths; INV-NEW-019 defines the structured Question/Part aggregate and ordered content. A question can be authored freely or selected from a library while still conforming to the same aggregate. Keep both; library extensibility must not create a second question schema. |
| INV-NEW-019 / INV-NEW-057 | **GENERAL ORDERED MIXED-CONTENT AGGREGATE VERSUS IMAGE-SPECIFIC OWNERSHIP/PLACEMENT SPLIT.** | INV-NEW-019 permits interleaved typed blocks; INV-NEW-057 specifies image membership/order under E7, page-space placement under E1, asset identity/bytes under E6 and text under E2. Keep both; the image-specific contract refines one content-block kind without replacing the aggregate contract. |
| INV-NEW-019 / INV-NEW-060 | **QUESTION SEMANTIC AGGREGATE VERSUS COPY/MOVE/RESTORE OPERATION IDENTITY POLICY.** | INV-NEW-019 defines the logical object and its parts/content; INV-NEW-060 governs identity and provenance when that object is moved, independently copied, duplicated or restored. Keep both; object shape does not determine operation-specific identity remapping. |
| INV-NEW-020 / INV-NEW-021 | **MARK VALUE/DERIVATION SEMANTICS VERSUS PRESENTATION NUMBERING POLICY.** | INV-NEW-020 defines optional integer marks and derived totals; INV-NEW-021 defines optional displayed numbering styles and continuity/restart configuration. Both may be displayed beside a question but are independent data domains. Keep both; numbering must never become identity or mark authority. |
| INV-NEW-021 / INV-NEW-058 | **DISPLAYED NUMBERING/ORDER PRESENTATION VERSUS MARK ASSOCIATION WITH STABLE LOGICAL IDENTITY.** | INV-NEW-021 makes numbering configurable and presentation-only; INV-NEW-058 protects mark association through movement/reorder/save/reopen. Keep both; renumbering a question must not transfer or recalculate its canonical mark by visual slot. |
| INV-NEW-019 / INV-NEW-062 | **QUESTION CONTENT/PART STRUCTURE VERSUS UNRESOLVED LEGAL SPLIT/CONTINUATION POLICY.** | INV-NEW-019 establishes logical aggregate structure; INV-NEW-062 leaves the legal fragmentation of that aggregate across pages unresolved. Ordered parts do not automatically imply that a part or content block may be split. Keep both; Page Flow may derive visual fragments only under an explicit E7 split policy. |
| INV-NEW-062 / INV-NEW-110 | **UNRESOLVED PRODUCT SPLIT POLICY VERSUS VERIFIED CURRENT IMPLEMENTATION LIMITATION.** | INV-NEW-062 says no legal split classes or continuation rules have been approved; INV-NEW-110 records that current code emits one segment and rejects oversized questions. Keep both; the implementation limitation does not settle the product policy, and a future implementation must not infer permission to split from the need to remove the limitation. |
| INV-NEW-019 / INV-NEW-108 | **APPROVED TYPED QUESTION/MIXED-CONTENT TARGET VERSUS BROAD CURRENT-MODEL GAP.** | INV-NEW-019 is the owner-approved target model; INV-NEW-108 documents the current generic ExamElement/questionGroupId model and missing typed parts/content/marks/numbering. Keep both; requirement and source-gap evidence are different record classes. |
| INV-NEW-108 / INV-NEW-110 | **QUESTION-DOMAIN MODEL GAP VERSUS PAGE-FLOW SEGMENTATION GAP.** | INV-NEW-108 concerns absent typed question aggregates and ordered content; INV-NEW-110 concerns the current one-segment-per-question pagination behavior and oversized-question rejection. Keep both; a typed E7 model is necessary but not sufficient to implement Page Flow fragmentation. |
| INV-NEW-109 / INV-NEW-113 | **EDITOR RECONSTRUCTION DATA LOSS VERSUS SERIALIZER TEST COVERAGE LIMITATION.** | INV-NEW-109 identifies the lossy reconstruction/new-question source paths; INV-NEW-113 explains why serializer round-trip tests can pass when the editor drops fields before serialization. Keep both; the latter is an evidence-validity finding that explains, but does not duplicate, the source defect. |
| INV-NEW-109 / INV-NEW-127 | **SIDE-LABEL RECONSTRUCTION OMISSION VERSUS NEW-QUESTION GRADE-ENTRY LOSS.** | INV-NEW-109 records omission of both side-label fields in logical-question reconstruction and the new-question branch; INV-NEW-127 isolates the new-question creation path where the entered value is dropped. Keep both as broad field-loss finding and separately testable creation-path defect; do not mislabel either as proof of canonical mark loss. |
| INV-NEW-128 / INV-NEW-137 | **CURRENT-MAIN LEGACY GRADE MIGRATION GAP VERSUS DOCUMENT IDENTITY/RESTORE REMAPPING POLICY.** | INV-NEW-128 records absence of positional questionGrades-to-stable-question-ID migration in current main; INV-NEW-137 defines owner-issued identity, copy/import remapping and restore conflict policies. Keep both; the identity policy constrains a future migration but does not itself provide the legacy migration algorithm or evidence. |
| INV-NEW-126 / INV-NEW-130 | **CURRENT-MAIN FREE-FORM MARK-SOURCE MISMATCH VERSUS PR #2 CANDIDATE IMPROVEMENT WITH THE SAME REMAINING ARCHITECTURAL GAP.** | INV-NEW-126 establishes that main's sideLabelLeft is free-form display text, not a typed canonical mark; INV-NEW-130 says PR #2 improves input validation and identity mapping but still derives marks from string sideLabelLeft. Keep both; PR #2 is a candidate mitigation, not closure of the canonical typed-mark requirement. |
| INV-NEW-130 / INV-NEW-131 | **PR #2 TECHNICAL CANDIDATE VERSUS PR #1→PR #3 UI/MERGE-SEQUENCE REQUIREMENTS CONFLICT.** | INV-NEW-130 evaluates PR #2's dynamic grid, IDs and migration while noting its question-editor grade entry; INV-NEW-131 documents that PR #1's formatting-page fields disappeared by PR #3 while Issue #22 still describes formatting-page entry. Keep both; technical superiority of a candidate does not resolve the owner-facing input-location conflict. |
| INV-NEW-131 / INV-NEW-132 | **GRADE-ENTRY LOCATION CHANGE VERSUS PROTECTED TEMPLATE HANDWRITING-AREA CONFLICT.** | INV-NEW-131 concerns where the grade is entered and the PR merge sequence; INV-NEW-132 concerns visible lower-strip/side-capsule values occupying regions whose legacy v1.2 requirements reserve them blank for handwriting. Keep both; one is a UI/interface contract conflict and the other is a template geometry/content conflict. |
| INV-NEW-132 / INV-NEW-147 | **VERIFIED TEMPLATE-SPEC CONFLICT VERSUS OWNER-APPROVED BRANDING CONFIGURATION BOUNDARY.** | INV-NEW-132 records current rendered labels/capsules conflicting with legacy blank handwriting regions; INV-NEW-147 allows school identity, logo and watermark configuration while preserving protected geometry and handwriting fields. Keep both; branding approval cannot be used to authorize grade labels or repurpose protected writing regions. |
| INV-NEW-133 / INV-NEW-131 | **APPROVED TOTAL-LABEL WORDING AMENDMENT VERSUS UNRESOLVED GRADE-ENTRY UI LOCATION.** | INV-NEW-133 resolves the phrase «الدرجة الكلية» in the later owner-attributed matrix but requires synchronization into controlling spec/Issue #22; INV-NEW-131 records the separate input-location discrepancy. Keep both; resolving the label wording does not resolve where teachers enter marks. |
| INV-NEW-152 / INV-NEW-062 | **LEGACY MEASURED PAGE-COUNT CONFIGURATION VERSUS UNRESOLVED QUESTION FRAGMENTATION RULE.** | INV-NEW-152 prevents treating the legacy three-page/21-question measurement as a global product cap; INV-NEW-062 prevents inferring legal question splits. Keep both; page-count maximum and within-question split legality are independent product decisions and neither may be inferred from current implementation limits. |

### C. Boundary and conflict findings

1. **No additional duplicate canonical requirement was established** in these 18 relationships. The records occupy distinct layers: catalogue, semantic aggregate, field/value policy, presentation projection, operation identity, page-flow policy, source defect and acceptance evidence.
2. E7 remains the semantic owner of Question/Part identity, hierarchy, content membership/order and canonical marks. E1 owns page-space placement and visual transforms; E2–E5 own specialist content semantics where applicable; E6 owns asset identity/bytes/lifecycle; Page Flow owns derived page fragments and pagination; Core validates document envelope/graph integrity; CH coordinates reversible operations; Persistence owns durable state.
3. Displayed question numbers, page ordinals, list indices and visual positions remain projections, never persistent identities or canonical mark keys.
4. The current-main findings INV-NEW-108…113 and INV-NEW-125…129 remain source findings, not implementation authorization. PR #2 records are draft-candidate evidence and do not alter main's verified source state.
5. Issue #22's formatting-page grade-entry wording, the PR #3 editor-side grade-entry UI, and the protected-template blank handwriting rules remain separate unresolved reconciliation points. The later «الدرجة الكلية» wording does not settle those conflicts.
6. The three-page legacy measurement and the unresolved split policy do not establish a global page cap or authorize arbitrary question fragmentation.
7. No L1/L2/L3 assignment, schema freeze, code change or implementation authorization was made.

### D. Verification and remaining work

- Rechecked the current INV-NEW rows for all IDs referenced in this batch and the prior E7 pair-adjudication entries.
- Preserved existing canonical pair adjudications, including INV-NEW-020/108/109/126, INV-NEW-058/059, INV-NEW-059/109/126 and INV-NEW-125/129; this batch adds complementary comparisons rather than overwriting their prior findings.
- No canonical inventory row or source ID was changed; only this round's adjudication record is appended.
- The 727 medium-band candidate pool remains reported as an unreviewed indexed pool; this targeted set has not been subtracted without stable pair identifiers.
- Next priority: reconcile the E7/Issue #22/template chronology against exact owner-attributed source artifacts, then inspect Core↔CH↔Persistence inverse/replay and durable-commit failure clusters. Continue source-reference census and adversarial chronology before any level allocation.

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 85% — IN PROGRESS.**  
`█████████████████░░░` 85%

**Overall inventory progress: 84% — IN PROGRESS (unchanged; source-reference census and chronology reconciliation remain controlling bottlenecks).**  
`█████████████████░░░` 84%

Progress measures inventory/source reconciliation only. It does not indicate implementation completion, technical closure, L1/L2/L3 completion, Phase 2 closure, PR merge, handset acceptance or Issue #22 trigger completion.


## 13.49 R0/R1/R2 — E7 grade/template chronology reconciliation + Core/CH/Persistence commit-history cluster adjudication; batch 33 (2026-12-02)

### A. Scope, source pinning and method

This batch had two bounded workstreams:

1. Reconcile the grade-entry/template conflict against the actual legacy Issue #22, Requirements v1.2, PR #1/PR #3 code snapshots and the later PR #2 candidate/acceptance evidence.
2. Adjudicate the Core ↔ Command & History ↔ Persistence identity, commit, inverse/replay, dual-delivery and recovery relationships, with special attention to the distinction between a confirmed durable Commit and a failed/pending History Publication.

Sources re-fetched or inspected in this batch:

- Canonical inventory on `phase-2-engine-map`: 152 INV-NEW rows remain present; fetched blob SHA before this update: `1f249b8c169e6cf1393d3f725b01f24a82f887cc`.
- Legacy `REQUIREMENTS_SPEC_v1.2.md` on the build repository's `main` baseline: blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Actual legacy issue `Xhdkxnnd/exam-editor-pro#22`, title `[البناء القادم] إضافة حقول درجات الأسئلة في صفحة التنسيق`; it remains OPEN and has no comments.
- PR #1 feature commit `5339652ba17e04fcdf2d2d44a838e3a04db199e8`; `exam_management_pages.dart` blob `15394619f219e26c59a359277d295cfe2a081f89`. The later recorded PR #1 merge/head snapshot `d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43` resolves to the same file blob.
- PR #3 head `ca6cf736925e4960113492889c98c0a2c6743a3f` and merge commit `a1ba40641e613c5533d28ab2fec94718613ccdf2`; the corresponding `exam_management_pages.dart` blob is `fcd670e093640db457153a303d9e596bfcc621f0`.
- PR #2 exact draft head `1b16ea901506bfaf7c35c567cef6df52904bac42`; exact-head push workflow run `45824714280` completed successfully. PR #2 remains draft/unmerged and is not handset acceptance.
- Command & History execution plan blob `db6db7f8a40399b40111ffcc25c6653da4a7215c`; Shared Systems Functional Audit Register blob `0d290c77d80d9ec4a3adfb3affea30597d7f4d30`; Shared-System ↔ Engine Edge Ledger blob `e7564922567901170b08726b17c6cd1d90164941`.
- Live Issues #19/#20 and their Round 42 owner comments were fetched directly.

This is a targeted chronology/source-cluster review, not a claim that the full legacy/build source census or all 727 remaining medium-band similarity candidates are closed. No inventory IDs were created, deleted or renumbered.

### B. E7 grade-entry and protected-template chronology

#### B1. Correct repository identity for “Issue #22”

The grade package's legacy issue is **`https://github.com/Xhdkxnnd/exam-editor-pro/issues/22`**, canonical package ID `GRADING_AND_MULTI_PAGE_TOTAL`. It is not the current build repository's PR #22.

The current build repository's `mmnmmn3232-stack/exam-editor-pro-build/pull/22` is a different item: the exceptional bounded Document Core/G3 unblock scope, currently draft/open and explicitly not technically closed. The shared number 22 is a repository-local identifier, not evidence that the two records are the same issue or concern the same feature.

Disposition: preserve the legacy GH-022 reference for the grade package; do not cross-link it to build PR #22. Existing INV-NEW-122 remains the separate Core/G3 PR record.

#### B2. Requirement and implementation chronology

1. **Requirements v1.2 / GH-022:** GH-022 is marked `[PLANNED]` and points to the legacy repository Issue #22. It asks for one integer-only grade input per actual question in the formatting page, persisted/reloaded with the exam; the final-page reserved question slot is replaced by the overall total under the two-/three-page rules. It also keeps the third row `الدرجة المستحقة` blank for handwriting.
2. **Protected template requirements:** REQ-LAYOUT-004 says both side boxes in the instruction strip remain blank for handwriting. REQ-LAYOUT-005 says the left question-side capsule remains blank for the teacher's handwritten grade. These are explicit template rules, not merely implementation notes.
3. **PR #1 implementation snapshot:** the pinned `exam_management_pages.dart` blob `15394619f219e26c59a359277d295cfe2a081f89` contains `gradeFields`, `FilteringTextInputFormatter.digitsOnly`, dynamic field count from actual question/page counts, and persistence through `questionGrades`. This is implementation evidence for the formatting-page route, not an amendment to REQ-LAYOUT-004/005.
4. **PR #3 implementation snapshot:** the merged `a1ba406...` snapshot changes the same file to blob `fcd670e093640db457153a303d9e596bfcc621f0`; `gradeFields` and the digits-only formatting-page inputs are absent. The settings page instead exposes editable lower-strip labels, while the question side-panel painter formats the question's left side-label as a visible grade capsule. The current `main` file resolves to that same blob. This confirms a code-level UI relocation/change, not a formally recorded product-spec amendment.
5. **PR #2 candidate:** the draft branch's exact head/run confirms successful Analyze/Test/Release APK/artifact workflow evidence, but not merge, device acceptance, or owner acceptance of a changed template. The candidate does not supersede the current-main source snapshot.
6. **Later owner-attributed 12-item matrix:** existing INV-NEW-133 records the later wording clarification for `الدرجة الكلية` and the single-/multi-page total placement. The clarification is narrower than the entire template contract: it does not explicitly amend the two blank instruction-strip boxes in REQ-LAYOUT-004, the blank left question-side capsule in REQ-LAYOUT-005, or GH-022's formatting-page input location. The controlling specification and live legacy Issue #22 therefore still require a controlled reconciliation. The matrix's recorded approval is not expanded beyond the clauses it expressly changes.

#### B3. Chronology adjudication

| Evidence pair / relationship | Adjudication | Result |
|---|---|---|
| Legacy GH-022 / build PR #22 | **DIFFERENT REPOSITORY RECORDS AND DIFFERENT SUBJECTS.** | Keep separate. The former is the grade package; the latter is the exceptional Core/G3 scope. Correct any ambiguous shorthand “Issue #22” by qualifying repository and PR/Issue type. |
| REQ-LAYOUT-004 / PR #3 lower-strip labels | **APPROVED BLANK-HANDWRITING REQUIREMENT VERSUS LATER CODE POPULATION.** | Genuine unresolved spec/code conflict. Merged code is not an owner-approved amendment by itself. |
| REQ-LAYOUT-005 / PR #3 side grade capsule | **APPROVED BLANK-HANDWRITING REQUIREMENT VERSUS VISIBLE GRADE-CAPSULE IMPLEMENTATION.** | Genuine unresolved spec/code conflict. Do not treat grade-capsule rendering as template approval. |
| GH-022 formatting-page input / PR #1 settings-page gradeFields | **REQUIREMENT AND IMPLEMENTATION ALIGN AT THIS SNAPSHOT.** | The pinned PR #1 source implements the requested UI location and integer input/persistence route. This does not prove all acceptance cases or handset acceptance. |
| GH-022 formatting-page input / PR #3 current-main side-label input | **IMPLEMENTATION RELOCATION WITHOUT EXPLICIT REQUIREMENT AMENDMENT.** | Keep INV-NEW-131 open. The code change cannot silently supersede the owner-facing interface requirement. |
| PR #1 questionGrades / PR #3 sideLabelLeft capsule source | **DIFFERENT DATA PATHS/SEMANTICS; NOT EVIDENCE OF ONE CONTINUOUS CANONICAL MARK MODEL.** | PR #1 stores an ordered `questionGrades` list; PR #3 renders a legacy side-label field as a grade capsule while retaining the old list as legacy data. Neither establishes the approved typed Question/Part mark model. |
| Later 12-item matrix / REQ-LAYOUT-004/005 | **NARROW WORDING/GRID ACCEPTANCE AMENDMENT, NOT A GLOBAL TEMPLATE REPLACEMENT.** | Keep the explicit blank-writing-area requirements until a source artifact expressly amends them. |
| PR #2 passing exact-head CI / PR #2 product acceptance | **CI EVIDENCE VERSUS PRODUCT/DEVICE ACCEPTANCE.** | Run #45824714280 passed; PR remains draft/unmerged and no handset acceptance is evidenced. Do not promote its state. |

**E7/template conclusion:** INV-NEW-131, INV-NEW-132 and INV-NEW-133 remain distinct and correctly unresolved in their respective scopes. No new duplicate was found. The repository-number collision is clarified; it does not close the grade-entry or protected-template conflicts.

### C. Core / Command & History / Persistence targeted adjudication

Reviewed **18 targeted pair/cluster relationships**. These are complementary to the earlier E6 and E7 domain-cluster rounds; they do not reopen or overwrite their adjudications.

| Reviewed pair / cluster | Adjudication | Rationale and disposition |
|---|---|---|
| INV-NEW-006 / INV-NEW-038 | **CROSS-SYSTEM AUTHORITY MAP VERSUS CORE LIFECYCLE EXCLUSIONS/ROUTE RESPONSIBILITIES.** | INV-NEW-006 is the integrated authority sequence; INV-NEW-038 states Core is not dispatcher/transaction coordinator/output owner and separates producer, CH, Core, Persistence, E6, Page Flow and PDF & Print. Keep both: one is the overall boundary map, the other constrains Core's own lifecycle. |
| INV-NEW-034 / INV-NEW-144 | **CORE RECEIPT BINDING VERSUS FOUR DISTINCT IDENTITY CLASSES.** | INV-NEW-034 binds an immutable candidate fingerprint and expected base revision to Core admission; INV-NEW-144 separates Operation/Request ID, Candidate ID, fingerprint and Persistence-owned DocumentRevision. Keep both: receipt contents do not collapse these identities or authorize treating a fingerprint as a revision. |
| INV-NEW-034 / INV-NEW-136 | **RECEIPT/EXACT-CANDIDATE BASELINE VERSUS BROADER DAC-03…07 POLICY PACKAGE.** | INV-NEW-034 establishes the candidate/receipt binding principle; INV-NEW-136 adds validator applicability manifest, single-use/replay control, E6 staging/compensation, advisory warning policy and batch/restore semantics. Keep both; detailed policy refinement does not freeze the receipt API or prove implementation. |
| INV-NEW-038 / INV-NEW-040 | **CORE OWNERSHIP EXCLUSIONS VERSUS CH OPERATION/HISTORY AUTHORITY.** | INV-NEW-038 says who performs each operation stage; INV-NEW-040 identifies CH's own orchestration, reversible command, session history and publication responsibilities plus its Core/Persistence dependencies. Keep both; CH coordination does not make CH the admission or durable-commit owner. |
| INV-NEW-040 / INV-NEW-138 | **CH AUDIT/IMPLEMENTATION GATE STATUS VERSUS OWNER-APPROVED POLICY AND ACCEPTANCE-COVERAGE PACKAGE.** | INV-NEW-040 tracks IG-01…08 and the Phase HOLD; INV-NEW-138 tracks CH-POL-01…12 and CH-L2-01…22 audit/specification coverage, while explicitly retaining PHASE HOLD and 0/7 engine declarations. Keep both; a closed functional audit or approved policy baseline is not implementation authorization. |
| INV-NEW-040 / INV-NEW-143 | **CH IMPLEMENTATION HOLD VERSUS PERSISTENCE G2 CROSS-SYSTEM CARRY-FORWARDS.** | INV-NEW-040 governs CH's implementation gates; INV-NEW-143 governs Persistence's ten cross-system obligations and owners. Keep both; no system's audit closure can discharge another system's technical carry-forwards. |
| INV-NEW-041 / INV-NEW-117 | **APPROVED ENGINE SEMANTIC BASELINE VERSUS OUTSTANDING DELEGATE/ATTESTATION INTAKE.** | INV-NEW-041 defines the approved inverse/replay semantics and identity preservation; INV-NEW-117 records that engine-specific declarations/delegate responses remain outstanding. Keep both; the absence of delegate intake does not reopen the project-level semantic decision, and the policy baseline does not prove engine implementation. |
| INV-NEW-041 / INV-NEW-138 | **ENGINE INVERSE/REPLAY CONTRACT PRINCIPLE VERSUS CH-WIDE COMMAND/POLICY ACCEPTANCE MATRIX.** | INV-NEW-041 allocates semantic inverse/replay to each engine; INV-NEW-138 defines CH orchestration and acceptance coverage. Keep both; CH cannot invent engine semantics or replace engine-owned inverse/replay adapters. |
| INV-NEW-041 / INV-NEW-145 | **SEMANTIC REDO REPLAY VERSUS POST-COMMIT DELIVERY RETRY.** | INV-NEW-041 requires Redo to reapply the same accepted operation/targets/outcome without generating new identities or recomputing semantic choices. INV-NEW-145 says a History-delivery retry after Commit must not re-execute the document mutation. Keep both; Redo is a user-requested semantic operation, while delivery retry is recovery of an already committed operation. |
| INV-NEW-008 / INV-NEW-009 | **DURABLE DELIVERY OBLIGATIONS VERSUS IN-MEMORY SESSION HISTORY LIFETIME.** | INV-NEW-008 requires durable Request Result and History Publication obligations across restart; INV-NEW-009 says the Undo/Redo stack itself is session-only, preserved on save, discarded on close/restart, and reinitialized empty after durable reconciliation. Keep both; durable publication records must not be confused with restoring the old Undo/Redo stack. |
| INV-NEW-008 / INV-NEW-145 | **DUAL-DELIVERY POLICY VERSUS SPECIFIC POST-COMMIT FAILURE INVARIANT.** | INV-NEW-008 defines two independent durable channels, IDs, deduplication, acknowledgements, revision order and session/restart behavior. INV-NEW-145 isolates the core invariant that a confirmed Commit remains saved if History publication fails. Keep both as policy package and failure-specific invariant; no duplicate. |
| INV-NEW-008 / INV-NEW-144 | **DELIVERY IDENTITIES VERSUS OPERATION/CANDIDATE/FINGERPRINT/REVISION IDENTITIES.** | INV-NEW-008 defines separate stable Delivery IDs for each obligation; INV-NEW-144 prevents collapsing those with Operation ID, Candidate ID, content fingerprint or DocumentRevision. Keep both; Delivery ID is a distinct delivery-attempt identity class with retry stability. |
| INV-NEW-115 / INV-NEW-116 | **APPROVAL PROVENANCE POINTER VERSUS LIVE ISSUE-STATUS/TECHNICAL-RECONCILIATION RECORD.** | INV-NEW-115 is duplicate approval provenance only for canonical INV-NEW-008; INV-NEW-116 records that owner policy is resolved while BLK-CH-G3-01/02 remain open for technical evidence. Keep both; neither is a second Bundle B policy. |
| INV-NEW-008 / INV-NEW-115 | **CANONICAL BUNDLE B POLICY VERSUS DUPLICATE APPROVAL POINTER.** | Issue #19/#20 Round 42 comments support INV-NEW-008; INV-NEW-115 retains the approval/status trail only. Keep the canonical record and provenance pointer without counting two policies. |
| INV-NEW-136 / INV-NEW-143 | **CORE ADMISSION CONTRACT DESIGN DECISIONS VERSUS PERSISTENCE G2 OWNER/ROUTE REGISTER.** | INV-NEW-136 governs DAC-level admission/validator/asset/batch design principles; INV-NEW-143 tracks Persistence O01…O10, including exact Core admission hand-off, identity, revision, restore and durable outcome. Keep both; DAC acceptance does not close Persistence O01/O03/O07/O09 implementation proof. |
| INV-NEW-143 / INV-NEW-145 | **PERSISTENCE G2 TECHNICAL CARRY-FORWARDS VERSUS OWNER-APPROVED POST-COMMIT POLICY.** | INV-NEW-143 names the O09 durable outcome boundary and ten technical obligations; INV-NEW-145 supplies the approved user-visible/behavioral rule for confirmed Commit plus pending History. Keep both; policy resolves the expected behavior but does not discharge the durable outbox, atomicity, deduplication, recovery or fault-injection obligations. |
| INV-NEW-042 / INV-NEW-143 | **PERSISTENCE AUDIT STATUS VERSUS NAMED G2 TECHNICAL OBLIGATIONS.** | INV-NEW-042 records audit closure for planning and technical maturity not closed; INV-NEW-143 enumerates the ten cross-system carry-forwards. Keep both; the audit status is a disposition, not a substitute for the obligation register. |
| INV-NEW-138 / INV-NEW-145 | **CH AUDIT/SPECIFICATION COVERAGE VERSUS ONE APPROVED FAILURE-POLICY INVARIANT.** | INV-NEW-138 contains the broad CH policy/acceptance map; INV-NEW-145 records the specific confirmed-Commit/failed-History rule and required durable obligation. Keep both; the specific invariant remains a separate traceable acceptance target. |

### D. Source chronology and technical-state reconciliation

1. **Bundle B is owner-approved, not awaiting a second policy decision.** The live Project Owner comments on build Issues #19 and #20 (Round 42, 2026-12-01) approve the full dual-delivery interruption/recovery package. Issue #19 remains open for CH/Persistence technical evidence. Issue #20's policy question is resolved; it remains open only for technical reconciliation. This matches INV-NEW-008, INV-NEW-115 and INV-NEW-116.
2. **The approved failure sequence is unambiguous:** Core admission is not Persistence Commit; Persistence confirms the exact accepted candidate and durable revision; Request Result Delivery and History Publication are separate durable obligations; a confirmed Commit remains committed if History publication is pending/failed; delivery retry uses the same Delivery ID and never re-runs Commit.
3. **Ordering and acknowledgement are normative:** receiver acceptance/effect must be durable before acknowledgement; sender acknowledgement must be durably recorded before publication completion/cursor advancement; the per-document cursor is the highest contiguous acknowledged DocumentRevision; gaps block later revisions.
4. **Session History and durable publication are different lifecycles:** save preserves the current live-session Undo/Redo stack; close/restart discards it; after durable obligation reconciliation, a new session starts empty. Durable operation outcomes, obligations, receiver deduplication/acceptance and sender acknowledgements must survive as required for reconciliation.
5. **COMMIT_INDETERMINATE belongs to the separate commit/reconciliation boundary:** reconcile using the same Operation ID; do not blindly retry, compensate, roll back, advance the cursor or claim final success/failure while outcome is unresolved.
6. **Audit closure is not implementation closure:** CH's G6 functional audit is closed at Phase 2 audit/planning scope, but INV-NEW-040/138 retain PHASE HOLD and IG-01…IG-08. Persistence's G6 audit closure likewise does not close its ten G2 implementation/proof obligations (INV-NEW-042/143). Core technical closure remains a prerequisite.
7. **Current production source is not compliant evidence:** the bounded source audit records a basic SQLite `ConflictAlgorithm.replace` save path, no production CH/history module, no durable dual-delivery outbox/inbox, no receiver deduplication/ack store and no History cursor/reconciliation mechanism. These are static source findings, not runtime failure-injection results. The approved policy remains future implementation/acceptance work.
8. **No extra duplicate canonical requirement was established** in the 18 targeted comparisons. The earlier duplicate dispositions INV-NEW-008/115, INV-NEW-014/085 and INV-NEW-015/063 remain unchanged.

### E. Explicit unresolved items and next actions

- Grade-entry UI location remains unresolved between the legacy GH-022/v1.2 formatting-page requirement and PR #3's current-main side-label route.
- REQ-LAYOUT-004/005 protected blank handwriting regions remain unresolved against PR #3's populated lower-strip labels and side grade capsule. No explicit owner-approved amendment was found in the re-fetched primary v1.2/Issue #22 evidence.
- The later 12-item matrix's wording/grid amendments remain bounded to the clauses recorded in INV-NEW-133; do not infer broader template amendments.
- Exact technical implementation remains open for Bundle B: atomic Commit plus two obligations, durable outbox/inbox, same-ID deduplication, effect-before-ack, sender acknowledgement persistence, contiguous cursor reconstruction, revision-gap handling, restart reconciliation, live-session mutation barrier and no-recommit proof.
- Bundle A's exact Core receipt ↔ Persistence commit/CAS/read-back/COMMIT_INDETERMINATE mechanism remains open.
- E1–E7 inverse/replay delegate declarations remain outstanding (0/7 in the controlling audit record); approved semantics do not count as received implementation declarations.
- Continue the source-reference census, including all legacy source repositories/branches and every SRC-OLD/SRC-NEW mapping. Keep the remaining 727 medium-band similarity candidates unadjudicated unless a stable pair-ID export is obtained.

No L1/L2/L3 allocation, API/schema freeze, code change, test authoring/execution, CI/build/device action or implementation authorization was made in this batch.

### F. Progress after batch 33

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 86% — IN PROGRESS.**  
`█████████████████░░░` 86%

**Overall inventory progress: 84% — IN PROGRESS.**  
`█████████████████░░░` 84%

Progress measures source coverage and reconciliation only. It does not represent implementation completion, technical closure, level completion, Phase 2 closure, PR #2 merge, handset acceptance or closure of Issues #19/#20.


## 13.50 R0/R1/R2 — Primary-source census checkpoint and PR #2 owner-approved 12-item matrix adjudication; batch 34 (2026-12-02)

### A. Scope and source verification method

This batch revalidated a bounded set of primary source references rather than treating the source-ID list as proof that every referenced path still resolves.

- Re-fetched **9 primary architecture/product documents** across both repositories and compared each live blob SHA with its canonical SRC record.
- Re-fetched the PR #2 acceptance matrix and the four source files represented by SRC-NEW-044 at the exact PR #2 head; compared their live blob SHAs with the recorded values.
- Re-ran branch search for both repositories with page size 100 and followed the returned continuation cursors to exhaustion.
- Re-ran the PR #2 base/head comparison to establish the exact changed-file scope.
- Re-read the complete owner-attributed 12-item acceptance text and its later clarifications, not just the matrix heading or the first table.

### B. Exact source-reference verification

**Primary architecture/product references: 9/9 exact blob matches.**

| Source ID | Repository/ref | Verified blob SHA | Result |
|---|---|---|---|
| SRC-NEW-067 | Build / phase-2-engine-map — consolidated Engines & Shared Systems Functional Audit Register | `fad9d8e21d58418df06087683ca045885ad5de95` | MATCH |
| SRC-NEW-013 | Build / phase-2-engine-map — Document Core Final Implementation-Definition Matrix | `f0e5b129fb36b86831089dc04b04559da2219208` | MATCH |
| SRC-NEW-014 | Build / phase-2-engine-map — Document Core Three-Level Boundary & Closure Adjudication | `d0a5446ace823494d59c57b4bd98e849996a6cf9` | MATCH |
| SRC-NEW-087 | Build / phase-2-engine-map — Persistence Audit Execution Plan | `0c05bbcf59b5ef512bd2175f55d78107f4e82e90` | MATCH |
| SRC-NEW-104 | Build / phase-2-engine-map — G3 Engine Inverse/Replay Evidence Worksheet | `4a1764f211481951f73dbaf1831a1a1ceffd8916` | MATCH |
| SRC-OLD-036 | Legacy / main — Requirements Specification v1.2 | `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e` | MATCH |
| SRC-OLD-015 | Legacy / main — Project Audit Register | `99a4e017a9b2815d9b02fb504287358cc532b834` | MATCH |
| SRC-OLD-016 | Legacy / main — Project Handoff & Audit Register | `7d8e54fddf0ba63b907ce2897ce9527a557eb6fe` | MATCH |
| SRC-OLD-017 | Legacy / phase-2-engine-map — Phase 2 Roadmap Progress Audit | `97bf95cf1b88a28fbef06c2214145a348a54e0e3` | MATCH |

**PR #2 head source references: 5/5 exact blob matches.**

| Source ID / source group | Path at exact head `1b16ea901506bfaf7c35c567cef6df52904bac42` | Verified blob SHA | Result |
|---|---|---|---|
| SRC-NEW-044-A | `lib/widgets/exam_grade_grid.dart` | `788081a4e07ff5342a4d3fbc4711ac89d3b4cdc8` | MATCH |
| SRC-NEW-044-B | `lib/widgets/exam_paper_template.dart` | `a6a351ace3c06efcb48bc38c37b51f84809284b4` | MATCH |
| SRC-NEW-044-C | `lib/features/editor/exam_editor_page.dart` | `381bf30c27bf0535865506f5610f1bb8e2c57ae9` | MATCH |
| SRC-NEW-044-D | `lib/features/editor/exam_management_pages.dart` | `4240690ef63243989245678c528b486cc4e7431f` | MATCH |
| SRC-NEW-045 | `docs/qa/GRADE_GRID_12_ACCEPTANCE_MATRIX.md` | `274399d4c939f25b643c259b48ad95737973e5b8` | MATCH |

The four SRC-NEW-044 hashes are therefore correctly accounted for: the third hash belongs to `exam_editor_page.dart`, not `question_side_panels.dart`. The exact PR #2 base/head comparison confirms **172 commits ahead and 20 changed files**; `question_side_panels.dart` is not among the changed files in that comparison. The earlier apparent hash/path mismatch was a provisional path-association error and is resolved; no source-reference defect is recorded.

### C. Branch census refresh

| Repository | Branches returned | Continuation | Final disposition |
|---|---:|---|---|
| Legacy `Xhdkxnnd/exam-editor-pro` | 35 | Followed cursor `MzU`; continuation returned zero additional branches and null cursor | 35 current branch names confirmed |
| Build `mmnmmn3232-stack/exam-editor-pro-build` | 48 | Followed cursor `NDg`; continuation returned zero additional branches and null cursor | 48 current branch names confirmed |

Branch counts match the earlier R0 baseline. Branch existence remains discovery evidence only; it does not imply merge, approval, current product scope or acceptance. This batch did not recursively enumerate every branch tree or re-fetch every branch-specific source file.

### D. Full adjudication of SRC-NEW-045 — the owner-approved 12-item matrix

The exact matrix source explicitly labels its 12-item text as **“النص المرجعي الحرفي المعتمد من المستخدم — 2026-11-26”**. It is a product/acceptance authority for the grade-grid behavior within its stated scope, even though it is stored on the draft PR #2 branch. Its approval as a requirement source must be kept separate from the PR's merge/implementation state.

The complete source contains more than the wording clarification already captured in INV-NEW-133. It also contains:

1. Dynamic grade-grid slots tied to actual logical questions; no pre-created phantom question slots.
2. Blank values for ungraded questions, with null distinct from an explicitly entered zero.
3. Dynamic question numbering and continuous ordinals across pages; no fixed jump to 8 or 15 when the previous page ended earlier.
4. Grade association by stable Question ID / `questionGroupId`, not visual position or list index.
5. Grade preservation across deletion, reorder and cross-page movement; deleted-question grade keys must not pollute totals.
6. Page distribution by measured available space, with a seven-question theoretical maximum; the next complete logical question moves to the next page if it does not fit.
7. A logical multi-segment question remains one unit and must not be split between pages; all parts with the same `questionGroupId` stay together.
8. Integer-only grade values and safe migration of legacy positional `questionGrades` into stable question identities.
9. Separate local page subtotal and whole-exam total: the local subtotal counts questions beginning on the current page; the whole-exam total counts all current logical questions across pages.
10. One-page exams show `الدرجة الكلية` in the aggregate position. Multi-page first/middle pages show the local `المجموع`; the final page shows the local subtotal in the next unused question slot when one exists and the overall `الدرجة الكلية` in the aggregate cell.
11. The actual approved template writing area has **six normal physical question rows**. A seventh is not a guaranteed printable grade-grid row; if a seventh question appears exceptionally/by teacher decision, the teacher enters its grade manually in the upper writing area. Do not displace a real question to make room for an aggregate label/value.
12. Preserve the approved grid geometry, page dimensions, writing areas and reference design; no question may be hidden, removed or replaced to display a subtotal or overall total.

The matrix also records a later owner clarification that the six-row physical-capacity rule governs the actual template, while seven remains the theoretical page-flow maximum. It closes the 12 acceptance items on the investigation branch, but explicitly distinguishes that branch-level acceptance evidence from merge/publication: PR #2 remains draft/unmerged. The exact-head workflow run `45824714280` passed Analyze, Test, Release APK build and artifact upload; this is still not physical handset acceptance or permission to merge.

### E. Supersession and cross-reference corrections

1. **Legacy GH-022 final-slot replacement is superseded within this defined grade-grid scope.** The legacy Issue #22 body says Q14/Q21 is removed/replaced by the overall total. The later owner-approved matrix prohibits sacrificing an actual question, places the local subtotal only in a free next question slot when available, and places the whole-exam total in the aggregate cell. Preserve the old Issue #22 text as historical evidence, but do not treat its Q14/Q21 replacement behavior as the current controlling rule.
2. **The six-row physical-capacity clarification is controlling for the official template.** Six is the normal printable writing-row capacity; seven is only the theoretical Page Flow maximum. The seventh question is an exceptional/manual-grade case, not a requirement to invent a seventh printed grade capsule.
3. **No global three-page cap is established.** The matrix tests one-, two- and three-page cases, but does not explicitly prohibit a fourth page. INV-NEW-152 remains open; the three-page measurement remains a legacy configuration, not a Document Core/page-count schema cap.
4. **Grade-entry UI location remains unresolved.** The matrix defines what a grade field must do and how marks associate with questions, but it does not explicitly amend the legacy GH-022 requirement that the normal grade-entry fields are in the formatting page. PR #3's current-main side-label route remains a code/interface conflict, not an approved relocation.
5. **REQ-LAYOUT-004/005 remain controlling for blank handwriting regions.** The matrix's instruction to preserve approved writing areas and template geometry does not expressly authorize populating the two instruction-strip side boxes or the left question-side handwriting capsule. Do not infer a template amendment from the grade-grid matrix.
6. **No new inventory ID is required for the matrix as a separate feature.** Its 12 requirement clauses are already represented across existing records, principally INV-NEW-020/021/035/058/059/062/108/110/125/126/128/129/130/131/132/133/137/143/147/152. SRC-NEW-045 remains the primary source record. The matrix is an acceptance/authority source spanning existing items, not a thirteenth grade feature or a duplicate implementation.
7. **Correction to Round 33's wording:** the Round 33 statement that the matrix's later amendments were “bounded to the clauses recorded in INV-NEW-133” was too narrow. The correct mapping is: INV-NEW-133 captures the `الدرجة الكلية` wording clarification; INV-NEW-129 captures the six-row/no-question-displacement/final-page implementation conflict; the wider 12-item source crosswalk spans the existing E7/Page Flow/identity/persistence records listed above. This correction supplements the historical Round 33 log; it does not rewrite that round.

### F. Source-census limits and remaining work

- The inventory currently contains **195 unique SRC IDs** in its source-reference tables: 94 SRC-OLD and 101 SRC-NEW (202 table occurrences including repeated references). This is a count of source identifiers recorded in the inventory, not a claim that all 195 primary objects were re-fetched in this batch.
- This batch independently revalidated 14 exact file/blob references (9 primary architecture/product documents and 5 PR #2 sources), plus the 35/48 branch-name census and the PR #2 base/head comparison.
- Remaining: recursively verify selected branch trees/commit pins where source records depend on them; verify the remaining SRC-OLD/SRC-NEW primary paths and historical branch snapshots; refresh live PR/Issue state where the source register has stale status; complete the final omission and supersession sweep.
- The 727 medium-band semantic candidate pool remains unadjudicated as a complete set; no reduction is claimed.

No L1/L2/L3 allocation, API/schema freeze, code change, test authoring/execution, merge, APK distribution or implementation authorization was made.

### G. Progress after batch 34

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 88% — IN PROGRESS.**  
`██████████████████░░` 88%

**Overall inventory progress: 85% — IN PROGRESS.**  
`█████████████████░░░` 85%

Progress measures source coverage and reconciliation only; it does not represent implementation completion, technical closure, L1/L2/L3 completion, Phase 2 closure, PR #2 merge or handset acceptance.


## 13.51 R0/R1/R2 — Legacy phase/ADR supersession and source-path correction; batch 35 (2026-12-02)

The detailed source adjudication is maintained in the companion audit record: [ROUND-35_LEGACY_PHASE_SUPERSESSION_AND_ADR_RECONCILIATION.md](audits/ROUND-35_LEGACY_PHASE_SUPERSESSION_AND_ADR_RECONCILIATION.md).

### Findings

1. **Phase 2.5 remains abolished.** The legacy Phase 3 roadmap copies and ADR-001/ADR-002 still contain obsolete Phase 2.5 and/or standalone Monetization-Ready pre-Phase-3 gate language. Those statements are superseded by the current four-phase project model; do not restore the stage or a separate gate.
2. **ADR-001 product decisions survive, phase placement does not.** Trial/Base/Pro, central Entitlements, device controls, audit, security, offline limitations and local-data protection remain product direction. Full License Center/dashboard remains Phase 3 work; paid activation still requires explicit owner authorization. No licensing/payment/dashboard implementation is authorized by ADR-001 alone.
3. **ADR-002's release invariant survives.** The minimum owner-controlled Remote Release & Update Gate remains Phase 2 and a hard prerequisite to the first public APK. Only its sentence retaining Phase 2.5 and the separate Monetization-Ready checkpoint is superseded.
4. **Former Phase 2.5 work products are retained for later redistribution, not discarded:** feature traceability (current inventory), dependency planning, Phase 3 acceptance/evidence and legacy/teacher parity planning, deferred register, risk/technology review, schema/migration/backup/restore/offline/asset portability, release/signing recovery and monetization safeguards. No final level allocation is made here.
5. **Source path correction:** SRC-OLD-004…007 now point to their actual `docs/architecture/` paths. SRC-OLD-007 is the discovery alias for the same historical Phase 2.5 artifact canonically pinned by SRC-OLD-059. IDs remain unchanged.
6. Exact legacy/build branch and main blob snapshots are listed in the companion record. The old Phase 2.5 file is present only on legacy main; it returns 404 on the legacy feature branch and build branch. The Phase 3 roadmap and ADR copies are distinct snapshots and must not be treated as interchangeable.

No new INV/SRC IDs, L1/L2/L3 allocation, API/schema freeze, code/test work, merge, APK distribution or phase transition occurred.

### Progress after batch 35

**R1 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R2 progress: 99% — IN PROGRESS.**  
`███████████████████░` 99%

**R0 progress: 90% — IN PROGRESS.**  
`██████████████████░░` 90%

**Overall inventory progress: 85% — IN PROGRESS.**  
`█████████████████░░░` 85%


## 13.52 R0/R1/R2 — Source 02/03 feature coverage reconciliation; batch 36 (2026-12-02)

Detailed crosswalk: [ROUND-36_VIDEO_SOURCE_02_03_FEATURE_COVERAGE_RECONCILIATION.md](audits/ROUND-36_VIDEO_SOURCE_02_03_FEATURE_COVERAGE_RECONCILIATION.md).

- Reconciled legacy Handoff Source 02/03 against Phase 3 roadmap §§10.1–10.7 and INV-OLD-088/089/090/116/117 plus INV-NEW-093…098.
- Universal edit-pencil interaction, stable table/column operations, matching-question («صل») baseline, independent question-vs-element insertion, navigation, display zoom and general PDF/share/print paths are represented.
- Refine acceptance details: per-column text/numeric mode; dedicated table panel/keypad and editor affordances; first/second-page preview tabs; named external open/share examples; predefined/white backgrounds; explicit all-page settings propagation and exact header-edit boundaries.
- Numeric aggregation remains undefined/unapproved. «صل» details beyond the verified baseline remain gated on the later reference. Protected-template changes require explicit owner approval.
- No new feature ID is required; no implementation, tests, L1/L2/L3 allocation or phase transition occurred.

**R0 90% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.53 R0/R1/R2 — Source 01 package coverage and stale grade-grid roadmap clauses; batch 37 (2026-12-02)

Detailed adjudication: [ROUND-37_SOURCE01_AND_GRADE_ROADMAP_SUPERSESSION.md](audits/ROUND-37_SOURCE01_AND_GRADE_ROADMAP_SUPERSESSION.md).

- Source 01's eight packages are all represented by INV-NEW-092; retain engine-specific acceptance in the relevant engine/system records. E5's current C1–C4/F1–F4 scope supersedes the older broad “structure editing” wording.
- **New conflict recorded:** Phase 3 roadmap §6 still instructs replacing final-page Q14/Q21 and preserving seven one-page slots. The later owner-approved 12-item matrix supersedes those clauses: six normal physical rows, no displacement of a real question, local subtotal only in a free slot, and whole-exam total in the aggregate cell.
- Affected existing records: INV-NEW-129/133/152; no new feature ID. Grade-entry UI location and blank-handwriting template conflicts remain separate.
- Phase 2.5 language in roadmap §8 remains superseded per Round 35. Phase 3 stays closed.

**R0 90% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.54 R0/R1/R2 — Legacy template/recovery source-pin verification; batch 38 (2026-12-02)

Detailed record: [ROUND-38_LEGACY_TEMPLATE_AND_RECOVERY_SOURCE_PIN_AUDIT.md](audits/ROUND-38_LEGACY_TEMPLATE_AND_RECOVERY_SOURCE_PIN_AUDIT.md).

- Verified 6/6 exact blob pins: SRC-OLD-027/028/029/030/061 and SRC-NEW-106.
- Official template binary SRC-OLD-061 and SRC-NEW-107 is identical across inspected legacy/build refs; this does not prove rendered-output acceptance.
- Measurement map is legacy geometry evidence, not a global page cap; side-panel spec does not override REQ-LAYOUT-005 handwriting protection; programmatic template note is not authority to redesign the protected artwork; extracted fonts remain licensing-unverified.
- No new IDs, level allocation or implementation/test authorization.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.55 R0/R1/R2 — Legacy parity evidence, minimum E1 contract and historical phase-gate reconciliation; batch 39 (2026-12-03)

Detailed audit: [ROUND-39_LEGACY_PARITY_E1_AND_HISTORICAL_GATE_RECONCILIATION.md](audits/ROUND-39_LEGACY_PARITY_E1_AND_HISTORICAL_GATE_RECONCILIATION.md).

- Re-fetched and verified **8/8 exact legacy source pins**: SRC-OLD-015/016/025/026/031/032/037/038. All returned blob SHAs match the inventory ledger.
- Corrected a lookup alias during verification: SRC-OLD-031 exists at `rebuild/feature-parity-audit`, not the shortened `feature/parity-audit`; the exact recorded SHA matches, so no SRC record change is needed.
- SRC-OLD-031 remains reverse-engineering/parity evidence, not proof of complete old-app behavior or runtime acceptance. Image round-trip/cancel safety, long-question pagination, force-close recovery, PDF/print fidelity and dependent-file cleanup remain explicitly untested or unresolved.
- Legacy document deletion may leave dependent SharedPreferences and image/file artifacts; treat this as a migration/data-lifecycle risk, not behavior to reproduce blindly.
- SRC-OLD-032 defines minimum E1 ownership, page-local coordinate invariants, transient camera state, single-element interaction and the E2 integration exit gate. It does not establish full E1 completion; physical Android and exact CI evidence remain separate gates.
- SRC-OLD-025/026 are requirements/template evidence, not implementation or print-fidelity proof. Later approved v1.2 and owner decisions supersede only the clauses they explicitly replace.
- SRC-OLD-037/038 are historical closure/schedule sources. The old Q14/Q21 replacement and seven-row grade-grid clauses in SRC-OLD-038 remain superseded by the owner-approved 12-item matrix; do not revive them. Phase 2.5 remains abolished.
- No new INV/SRC IDs, level allocation, schema/API freeze, implementation/test execution, merge, APK distribution or phase transition.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.56 R0/R1/R2 — Document Core, Persistence and G3 inverse/replay authority reconciliation; batch 40 (2026-12-03)

Detailed audit: [ROUND-40_DOCUMENT_CORE_PERSISTENCE_G3_EVIDENCE_RECONCILIATION.md](audits/ROUND-40_DOCUMENT_CORE_PERSISTENCE_G3_EVIDENCE_RECONCILIATION.md).

- Re-fetched and verified **7/7 exact source pins**: SRC-NEW-013/014/067/087/104/106 and SRC-NEW-045 at its exact PR #2 head.
- SRC-NEW-013/014 confirm Document Core's planning handoff is complete, while Core remains OPEN, L1/L2 NOT MET, L3 NOT ASSESSABLE AS APPROVED SCOPE, C-L2-A…E OPEN, OER-DC-01…13 prepared but not issued, and Command & History on PHASE HOLD.
- SRC-NEW-087 confirms Persistence G6 is CLOSED FOR AUDIT PURPOSES ONLY (9/9 bounded audit criteria), while production conformance is NOT ESTABLISHED and executed acceptance is NOT PROVIDED/NOT RUN. Whole-document retention/purge remains an explicit Project Owner decision; E6's 30-day asset trash policy does not apply to whole documents by inference.
- SRC-NEW-104 distinguishes Project Owner approvals of E1–E7 semantic inverse/replay decisions (Rounds 28–34) and shared operation identity/reconciliation (Round 35) from the worksheet's engine-owner declaration intake, which remains 0/7. G3 remains PARTIAL / IN PROGRESS — NOT MET; BLK-CH-G3-01 and BLK-CH-G3-05 remain OPEN / CRITICAL.
- SRC-NEW-067 is the current consolidated register (seven-engine §§1–55; five-shared-system §56); SRC-NEW-068 is pointer-only. The owner-approved architecture remains seven engines plus five distinct shared systems.
- The three-level/cross-boundary audit closure in SRC-NEW-067 §18.9 is documentation/planning closure, not technical closure, interface freeze, implementation or production acceptance.
- SRC-NEW-106 inventories 12 extracted TTFs and the Noto Kufi Arabic family match; licensing/redistribution rights remain uncleared.
- SRC-NEW-045 is verified at PR #2 exact head. Its historical 87-test CI result is head/run-specific and does not establish physical printer output or current branch CI.
- No new IDs, level allocation, schema/API freeze, implementation/test execution, merge, APK distribution or phase transition.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.57 R0/R1/R2 — Shared-system source pins and handoff chronology reconciliation; batch 41 (2026-12-03)

Detailed audit: [ROUND-41_SHARED_SYSTEMS_AND_HANDOFF_CHRONOLOGY_RECONCILIATION.md](audits/ROUND-41_SHARED_SYSTEMS_AND_HANDOFF_CHRONOLOGY_RECONCILIATION.md).

- Re-fetched and verified **14/14 exact source pins**: SRC-NEW-091…103 (excluding 104–108) and SRC-NEW-109. All returned blob SHAs match the canonical source ledger.
- Found three stale statements in SRC-NEW-103 (Project Handoff): build PR #2 is described as merged although live GitHub reports OPEN / DRAFT / UNMERGED; P1–P8 are described as all open although the later coordinate decision record settles P1, P2 and P3; and Phase 2.5 is still described as a required exit gate although it has been abolished.
- Confirmed P1 = top-left/+X-right/+Y-down; P2 = PDF points for explicitly versioned new schema while v1 is frozen; P3 = mandatory non-destructive preservation/no automatic migration. P4 remains open, P5 deferred, P6/P7 open, and P8 blocked pending independent PDF renderer and print evidence.
- SRC-NEW-098 remains useful for historical four-system work-package definitions; its synchronization addendum points to the five-system crosswalk and does not rewrite historical sections. Current architecture remains seven engines plus five shared systems.
- SRC-NEW-101's early PDF & Print 3/5 and 4/5 progress snapshots are superseded by its later CS-04 Round 5 closure and final five-system reconciliation. All five bounded audits are closed for audit/planning purposes only; technical/production dispositions remain open as detailed in Round 41.
- Preserved the distinction between PDF Import research proposals, Geometry owner-approved functional scope, authored test specifications, technology candidates, G2 architecture closure and production/technical acceptance.
- No new INV/SRC IDs, level allocation, schema/API freeze, implementation/test execution, merge, APK distribution or phase transition.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.58 R0/R1/R2 — Current handoff checkpoint correction; batch 42 (2026-12-03)

Detailed record: [ROUND-42_HANDOFF_CURRENT_STATE_CORRECTION.md](audits/ROUND-42_HANDOFF_CURRENT_STATE_CORRECTION.md).

- Corrected the first-read Project Handoff after Round 41 found stale current-state statements. Updated last-modified date and added a current checkpoint covering the four-phase structure, inventory progress, branch head, PR #2 state, coordinate decisions and release-control gate.
- Explicitly marked three superseded statements: PR #2 described as merged/official-template PR (live PR is OPEN/DRAFT/UNMERGED E1 grade-grid correction); P1–P8 described as all open (P1/P2 decided, P3 preservation invariant); and Phase 2.5 described as a required gate (abolished).
- Preserved the Remote Release & Update Gate as a Phase 2 prerequisite before first public APK; it does not restore Phase 2.5 or a separate Monetization-Ready gate.
- Updated SRC-NEW-103 to point to the corrected handoff snapshot. Exact post-update blob SHA is verified in the Round 42 post-save check.
- No new INV/SRC IDs, level allocation, implementation, schema/API freeze, test execution, merge, APK distribution or phase transition.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.59 R0/R1/R2 — Legacy branch feature source-pin reconciliation; batch 43 (2026-12-03)

Detailed audit: [ROUND-43_LEGACY_BRANCH_FEATURE_SOURCE_PIN_RECONCILIATION.md](audits/ROUND-43_LEGACY_BRANCH_FEATURE_SOURCE_PIN_RECONCILIATION.md).

- Re-fetched and verified **6/6 exact legacy source pins**: SRC-OLD-089…094. All returned blob SHAs match the canonical source ledger.
- SRC-OLD-089 contains authored Arabic ordinal/continuation and divider-geometry tests; no execution or device acceptance is inferred.
- SRC-OLD-090/091 confirm branch-local exam-language persistence independent of application locale and authored English-label tests; this is not proof of current-product integration or complete English/PDF parity.
- SRC-OLD-092 contains experimental fixed-seven page-ordinal arithmetic. It remains branch-only and is superseded for official-template capacity by the owner-approved six-physical-row rule; seven remains only the theoretical Page Flow maximum.
- SRC-OLD-093/094 contain experimental side-label sizing, logical-fragment grouping and styling. They do not amend the protected official template or approve the experiment's colors.
- No new INV/SRC IDs, test execution, implementation, level allocation, merge, APK distribution or phase transition.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.60 R0/R1/R2 — Asset, font and dependency parity audit; batch 44 (2026-12-03)

Detailed audit: [ROUND-44_ASSET_FONT_AND_DEPENDENCY_PARITY_AUDIT.md](audits/ROUND-44_ASSET_FONT_AND_DEPENDENCY_PARITY_AUDIT.md).

- Re-fetched and verified **7/7 exact registered source pins**: SRC-OLD-060…062 and SRC-NEW-105…108.
- The official template PNG is byte-identical across legacy/build repositories (same Git blob SHA). This does not establish Flutter rendering, PDF parity or print acceptance.
- Compared the two default-logo images visually and by blob identity: the broad school-emblem composition is similar, but the assets differ in binary, background and framing. Official identity/default selection and owner approval remain OPEN; neither asset was overwritten.
- Compared both pubspec manifests: principal runtime dependency versions remain unchanged; build adds `sqflite_common_ffi` under dev_dependencies and changes the school-logo asset path. Presence of a package does not approve future engine/PDF technology.
- Individually compared all **12 font files** across both repositories: 12/12 blob SHAs and sizes match. The two filenames `font.ttf` and `nasa_soft44.ttf` share one binary blob in both repositories.
- Font provenance is APK extraction; license/source/redistribution/embedding/commercial rights remain NOT ESTABLISHED. Noto Kufi Arabic family-name matching does not establish license clearance.
- No new INV/SRC IDs, logo approval, license grant, dependency selection, print certification, test execution, level allocation, Phase 3 opening or implementation.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.61 R0/R1/R2 — Phase-gate and monetization ADR reconciliation; batch 45 (2026-12-03)

Detailed audit: [ROUND-45_PHASE_GATE_AND_MONETIZATION_ADR_RECONCILIATION.md](audits/ROUND-45_PHASE_GATE_AND_MONETIZATION_ADR_RECONCILIATION.md).

- Revalidated the branch checkpoint against the handoff Commit: `phase-2-engine-map` was identical to `188cb4fd34cd3eb4ca81c31c47b9bac3249e01ea` before Round 45 edits.
- Re-fetched the legacy `main` and `phase-2-engine-map` copies and the current build copies of the Phase 3 roadmap, ADR-001 and ADR-002. The legacy snapshots remain historical evidence and were not modified.
- Confirmed the current four-phase model from the Project Handoff and Phase 2 Roadmap. Phase 2.5 is abolished; Phase 3 entry requires Phase 2 closure and explicit Project Owner opening.
- Distinguished Phase 3 entry from paid activation: commercial readiness remains a separate paid-launch gate; the minimum Remote Release & Update Gate remains a Phase 2 hard prerequisite before the first public APK.
- Corrected the current build-branch Phase 3 roadmap, ADR-001 and ADR-002. Their updated source pins are recorded under SRC-NEW-009/029/056/057. Legacy source pins and historical Round 35 evidence remain unchanged.
- Preserved INV-NEW-089 and INV-NEW-100; no new inventory IDs were created. The Issue #22 handset-build owner-notification trigger remains in force.
- No Phase 3 opening, implementation, L1/L2/L3 allocation, API/schema freeze, test/CI execution, APK build or paid activation occurred.

**R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**

| SRC-NEW-110 | Build / `docs/pdf-responsibility-transfer-draft` | `docs/architecture/PDF_RESPONSIBILITY_TRANSFER_DRAFT.md` | `d90cb71ab564ef08036028bb85508c555b743cee` | Unapproved PDF responsibility research; corroborates INV-NEW-142 and the PDF-import ownership gap; does not create an eighth engine or approve implementation |
| SRC-NEW-111 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_SCOPE_AMENDMENT.md` | `f159aa22ac84b1359a9279a5dc287278f9673984` | Owner-approved E1 workspace requirements; dedicated Workspace entry point; implementation not started |
| SRC-NEW-112 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_INTERACTION_CONTRACT.md` | `c94580fb2cea62d4e0f9ef7a8b461e28f40a8d47` | Owner-approved E1 workspace interaction design; implementation not started |
| SRC-NEW-113 | Build / `feature/e1-workspace-clean` | `docs/project/E1_WORKSPACE_INTERACTION_CONTRACT_REVIEW.md` | `e017e056a2eed8b0d180ff96c070f567d8c51071` | Engineering review complete; companion internal-element contract required; Phase 2.5 clause is superseded |
| SRC-NEW-114 | Build / `feature/e1-workspace-clean` | `docs/project/E1_INTERNAL_ELEMENT_CONTRACT.md` | `234925761e05c41dc84228dac0478bc670061d1f` | Documentation-only companion design; no implementation or owner approval asserted |
| SRC-NEW-115 | Build / `feature/e1-workspace-clean` | `docs/project/E1_COORDINATE_SYSTEM_AND_CAMERA_CONTRACT.md` | `b793c71ac2721d7a6f97545dd84df00895fab1c2` | Candidate coordinate/camera proposal; C1/C2 open claims and Phase 2.5 wording are superseded by current P1/P2/four-phase decisions |
| SRC-NEW-116 | Build / `feature/e1-camera-system-acceptance` | `docs/architecture/E1_CAMERA_SYSTEM_ACCEPTANCE.md` | `4ca10a4ef4d894d4afb46446cac98a2c2b427ac3` | Owner-approved minimum E1 camera acceptance requirement; no implementation/test/device acceptance asserted |
| SRC-NEW-117 | Build / `feature/e1-workspace-clean` | `docs/project/E1_OLD_BRANCH_PORT_REVIEW.md` | `c81b4b91479fb7e418c9e8d697c7156ec778be3a` | File-by-file technical port review; rejects wholesale old E1 branch port and identifies protected template/grade/model exclusions |
| SRC-NEW-118 | Build / `docs/e1-minimum-core-review` | `docs/project/E1_MINIMUM_CORE_EXECUTION_CHECKLIST_DRAFT.md` | `6a321748e7f0ed449b7baa856ed909badb96374c` | Unapproved execution-checklist draft; contains stale Phase 2.5 gate wording and must not control current phase gates |
| SRC-NEW-119 | Build / `g3-closeout-work-2026-12-01` | `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | `4546eb182c3e1b741cf0425429b075455cb9ddfb` | Branch-specific G3 Round 56 mutation-ingress and Persistence bypass source map; G3 remains NOT MET |
| SRC-NEW-120 | Build / `g3-closeout-work-2026-12-01` | `docs/architecture/PHASE-2_SHARED_SYSTEM_ENGINE_INTEGRATION_EDGE_LEDGER.md` | `0a795cfa48e504df2a972c09c385e6ce5c2c9826` | Branch-specific G3 Rounds 55/56 CI-scope and no-bypass evidence; no technical closure |
| SRC-NEW-121 | Build / `g3-closeout-work-2026-12-01` | `.github/workflows/flutter-ci.yml` | `2fa7f0bdea0d20bf8cfa5471166d45aee6a8b797` | Branch-only push trigger and root analyzer scope adjustment to `lib test`; not applied to phase-2-engine-map |
| SRC-NEW-122 | Build / `g3-closeout-work-2026-12-01` | Flutter CI Run #932; 89 tests; Release APK and artifact upload | Commit `bc913af4d227787ac91bf06e9332c1d7f7f74313`; Run ID `46744486020`; Artifact ID `15542100284` | Exact-commit CI/build evidence for this branch only; not PR #22 or phase-2-engine-map evidence |
| SRC-NEW-123 | Build + Legacy | GitHub branch census | Build 48; Legacy 35; 14 build-only names; 1 legacy-only name | Current branch-name inventory only; branch names do not prove tree coverage, merge, approval or acceptance |
| SRC-NEW-124 | Build / `phase-2-engine-map` | Flutter CI Run #1265 | Commit `785a847ff77a047edc51d019cd7626fc8ae3daf8`; Run ID `46983892215` | Exact-current-head Analyze failure due unresolved `val_latex_flutter` imports under nested E5 PoC; tests/build skipped and no artifact produced |


## 13.62 R0/R1/R2 — Expanded build-branch census, E1/PDF/G3 source reconciliation and exact-head CI evidence; batch 46 (2026-12-03)

Detailed audit: [ROUND-46_BRANCH_SOURCE_AND_CI_EVIDENCE_RECONCILIATION.md](audits/ROUND-46_BRANCH_SOURCE_AND_CI_EVIDENCE_RECONCILIATION.md).

### Source and branch findings

- Revalidated the pre-write working branch HEAD against the Round 45 checkpoint: `785a847ff77a047edc51d019cd7626fc8ae3daf8`, IDENTICAL before Round 46 edits.
- Fresh branch census: build repository 48 branches; legacy repository 35. Fourteen branch names are build-only and one legacy-only (`rollback/version-492`). The legacy-only rollback branch is 152 commits behind legacy `main`, ahead 0, with no unique commits. Remaining build implementation/experiment branch trees still require staged review; branch census is not full tree closure.
- Added 15 source records SRC-NEW-110…124. Exact-match checks found the grade-grid matrix already equals SRC-NEW-045 and the E6 accepted contract already equals SRC-NEW-019; no duplicate source IDs were created.
- The owner-approved E1 workspace scope and interaction contract are present on feature branches, not the current working branch. They establish a dedicated Workspace entry point, preserve the fixed outer page/template, restrict interaction to eligible inner content, keep question reorder in Question Management, distinguish imageElementId from E6 AssetId, and preserve immutable question ownership. Added INV-NEW-153 for the dedicated Workspace entry point; refined INV-NEW-060/077/091.
- The E1 camera acceptance document is an owner-approved requirement only, not implementation or device acceptance. The internal-element companion remains documentation-only. The coordinate/camera proposal and E1 checklist draft contain stale Phase 2.5/open-P1/P2 statements; current P1/P2 and four-phase decisions control. No branch-only source was modified.
- The PDF responsibility-transfer document is unapproved research. It reinforces the distinction between the seven-engine map and shared PDF & Print, while identifying the still-open PDF-import responsibility gap. It does not create an eighth engine or approve a parser; linked to existing INV-NEW-142.
- G3 branch Rounds 55/56 identify the editor, new-exam, backup-restore and legacy-import direct-save ingress paths; PDF import inherits editor save. Core/Persistence remain OPEN, CH remains PHASE HOLD, and G3 remains NOT MET. These branch-only sources do not authorize producer changes.

### Exact CI evidence reconciliation

- G3 closeout branch commit `bc913af4d227787ac91bf06e9332c1d7f7f74313`, Run #932 / ID `46744486020`: SUCCESS; Analyze passed; 89 tests passed; Release APK built; artifact `professional-exam-editor-apk` uploaded (Artifact ID `15542100284`, ZIP SHA-256 `dd01321ba1749f805ff44b0b1d35e20de43b87dd88fd53c36ca3ba0a5a82e8d2`). This is branch-specific and not PR #22/current Phase 2 branch acceptance.
- Current `phase-2-engine-map` checkpoint `785a847ff77a047edc51d019cd7626fc8ae3daf8`, Run #1265 / ID `46983892215`: FAILURE at Analyze because root analysis traversed nested `poc/e5_renderer` and could not resolve `package:val_latex_flutter/val_latex_flutter.dart` in its `lib/main.dart` and `test/renderer_poc_test.dart`. Test and APK build were skipped; no artifact.
- PR #22 head `2d8031babb045acb15ce58fdf50975f7f4a4eba8` has no push or pull-request run returned for that exact head. The separate G3 branch Run #932 does not satisfy PR #22 CI. INV-NEW-122 remains OPEN/DRAFT and technically unclosed.

### Round 46 boundary

- Round 46 was documentation/source reconciliation only. No CI was dispatched, no tests were authored/executed, no APK was built, no code/schema/API was changed, and no merge or legacy-repository write occurred.
- No L1/L2/L3 allocation, Phase 3 opening, or Phase 2 closure occurred.
- Progress percentages are unchanged because no approved calculation demonstrates a new cumulative percentage: **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**


## 13.63 R0/R1/R2 — Inventory register consistency repair; batch 47 (2026-12-03)

Detailed audit: [ROUND-47_INVENTORY_DOCUMENT_CONSISTENCY_REPAIR.md](audits/ROUND-47_INVENTORY_DOCUMENT_CONSISTENCY_REPAIR.md).

### Repairs and adjudications

- Corrected the stale §7.2 statement that no canonical inventory items had been admitted. The current register contains 318 unique INV IDs: 165 INV-OLD and 153 INV-NEW.
- Corrected the invalid cross-namespace cross-reference in INV-OLD-070 to the existing legacy item INV-OLD-163. The target is supported by the defined legacy document-management/preferences record, the legacy CRUD parity record, and the existing reverse crosswalk for INV-NEW-024. No new inventory ID was created.
- Reconciled the original R0–R9 workstream status tables with the documented evidence. R0/R1/R2 remain IN PROGRESS at 91%/99%/99%; R3–R9 are PARTIAL with final closure pending. The 46 numbered audit batches are explicitly distinguished from the R0–R9 workstream labels.
- Reconciled the round log with the same status model and retained blank completion dates because no workstream has been formally closed.

### Machine-assisted identifier audit

- Canonical INV definitions: **318** (165 INV-OLD; 153 INV-NEW).
- Canonical SRC definitions after adding this audit report: **211** (94 SRC-OLD; 117 SRC-NEW).
- All SRC references resolve to defined source IDs.
- All INV references resolve after the correction, except INV-OLD-068/069, which remain intentionally undefined numbering gaps explicitly adjudicated in §13.43.
- No active canonical/crosswalk row retains the invalid current-namespace token; the pre-repair token is retained only in the Round 47 audit narrative.
- The 153 INV-NEW IDs are defined consecutively from 001 through 153. The legacy sequence is 001–067 and 070–167; the two gaps are not missing requirements.

### New source record

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-125 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-47_INVENTORY_DOCUMENT_CONSISTENCY_REPAIR.md` | `934a374566b441f69a7a5663b320f7f97bd4d1c6` | Round 47 bounded document-consistency and identifier/reference audit with post-repair verification; amended to record automatic push Run #1278 accurately; documentation evidence only |

### Round 47 boundary and progress

- Documentation-only repair. No code, workflow, API/schema, migration, test file, APK, merge, or legacy-repository change was made. No CI was manually dispatched; GitHub automatically triggered push Run #1278 on the resulting head, which failed at Analyze; Test and Build were skipped and no artifact was produced.
- No L1/L2/L3 allocation, Phase 3 opening, Phase 2 closure, or implementation authorization.
- Progress remains unchanged: **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**
- Next bounded action: Round 48 staged inspection of remaining build-repository implementation/experiment branch trees and exact source/commit pins.


## 13.64 R0/R1/R2 — Complete build-branch tree/blob census, missing source pins and automatic CI reconciliation; batch 48 (2026-12-03)

Detailed audit: [ROUND-48_BUILD_BRANCH_TREE_AND_SOURCE_PIN_AUDIT.md](audits/ROUND-48_BUILD_BRANCH_TREE_AND_SOURCE_PIN_AUDIT.md).

### Branch census and comparison

- All **48** build-repository branch refs were enumerated and their recursive trees retrieved; all responses reported `truncated=false`.
- The working branch tree at the preflight head contained **138 blob files**. All 47 other branch trees were compared against it by path and blob SHA; every non-working branch had at least one path/content delta.
- Tree comparison is complete. Semantic review of every changed source file is not complete; branch-local code and tests remain evidence, not merged behavior.
- Branch-only source gaps were filled for the architecture foundation, exceptional Core/G3 scope, E1 minimum core, Page Flow, grading/persistence diagnostics, Text Engine and branch-specific workflows.
- Existing sources were not duplicated: E1 workspace/camera sources SRC-NEW-111…118; PDF/G3 sources SRC-NEW-110 and SRC-NEW-119…124; grade-grid acceptance matrix SRC-NEW-045; E6 contract SRC-NEW-019; shared text corpus/contract SRC-OLD-071/072; root-cause report SRC-OLD-070; parity/PDF exporter/side-panel sources remain under their existing IDs.
- No new INV was created. All discovered evidence maps to existing requirement/decision clusters. INV-NEW-122 now links to SRC-NEW-129; INV-NEW-124 links to the exact PR #2 Run #198 record SRC-NEW-153.

### Exact CI and PR state

- E1 minimum-core branch Run #34 / ID 45694447757: SUCCESS on exact commit `fb91be3670de059308895f881663fa6d9fd0a69e`; Analyze, Test, Release APK build and artifact upload passed. Physical Android gesture acceptance remains outstanding.
- SQLite diagnostic branch Run #1 / ID 45775519415: SUCCESS on exact commit `e0161e4bbcd1845bdf8e456e7a573be25edb1299`; isolated SQLite close/reopen test only.
- Grade-grid PR #2 Run #198 / ID 45824714280: SUCCESS on exact PR head `1b16ea901506bfaf7c35c567cef6df52904bac42`; Analyze, complete test suite, APK build and artifact upload passed. PR #2 remains OPEN/DRAFT/UNMERGED; physical Android visual acceptance remains outstanding.
- Text Engine v1.2 Run #5 / ID 45608019567: SUCCESS on exact branch head; the contract remains a draft and is not thereby approved.
- TextPainter parity Run #6 / ID 45608027618: FAILURE at Test; Analyze passed; Build skipped; no artifact.
- Exceptional Core PR #22 remains OPEN/DRAFT/UNMERGED; no exact-head push or pull_request run was found.
- Current working branch automatic Run #1278 / ID 46994886084 failed at Analyze on `59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87`; Test/Build skipped.
- Automatic Run #1279 / ID 47030732764 failed at Analyze on report-creation commit `e698868725726a13e6a5252d4749412cf657f90b`; Test/Build skipped. Both were automatic push runs, not manually dispatched. Run-specific failure annotations were not retrieved.

### New source records

The following source records were added or refreshed in this batch:

| Source ID | Repository / ref | File or exact evidence | Blob / commit pin | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-126 | Build / architecture/modular-editor-foundation | `docs/architecture/ARCHITECTURE_PROGRESS.md` | `23cf1bbc73a940177752305dcd91f9dc2cb87cb3` | Historical 2026-11-27 architecture checkpoint; explicitly approved decisions remain distinct from proposals; reconcile against later Phase 2 decisions; supports Core ownership/snapshot records |
| SRC-NEW-127 | Build / architecture/modular-editor-foundation | `docs/architecture/DOCUMENT_CORE_CONTRACT_ROADMAP.md` | `ca220006c25de755c3c451b0fcb9700210f86b9b` | Ten-part Document Core contract design roadmap; Part 1 in progress at its checkpoint; organizational roadmap only, not additional approval or implementation authorization |
| SRC-NEW-128 | Build / architecture/modular-editor-foundation | `docs/architecture/PROJECT_HANDOFF.md` | `88a22905ef0f3bc3432f9905818379ff223de284` | Historical short handoff directing readers to ARCHITECTURE_PROGRESS and DOCUMENT_CORE_CONTRACT_ROADMAP; superseded as first-read checkpoint by current Project Handoff |
| SRC-NEW-129 | Build / exception/document-core-g3-unblock-2026-12-02 | `docs/architecture/EXCEPTIONAL_DOCUMENT_CORE_G3_UNBLOCK_SCOPE.md` | `3b562356c1da31cb92550ee96e709a4ae0a2e87a` | PR #22 bounded exceptional Core/G3 scope; OPEN/DRAFT/UNMERGED, no exact-head CI; Core OPEN and G3 NOT MET; source states owner authorization but is not technical closure |
| SRC-NEW-130 | Build / main | `docs/grades-investigation-document-core-handoff.md` | `e40a6bcd926e6199d6f25c4bfe38261bc58418c2` | Grade/sideLabelLeft investigation handoff; fallback branch omission is distinct from unproven ordinary creation-path loss; no repair authorization; relates to INV-NEW-058/109/126/128 |
| SRC-NEW-131 | Build / feature/e1-minimum-core | `docs/project/E1_MINIMUM_CORE_HANDOFF.md` | `1f195e8cee0761474b9b464de119825d08be98ef` | E1 acceptance boundary and physical-device checks; historical Run #9 pending snapshot superseded by exact-head Run #34; physical Android acceptance remains required |
| SRC-NEW-132 | Build / feature/e1-minimum-core | `lib/features/editor/canvas/canvas_viewport_controller.dart` | `a0461394c488ca604dd5cb12b3b017ccbf5afa51` | Branch-local E1 transient camera controller; not serialized into canonical ExamDocument; supports INV-OLD-142 and E1 transform boundaries |
| SRC-NEW-133 | Build / feature/e1-minimum-core | `lib/features/editor/canvas/page_coordinate_system.dart` | `6950f7d787a01876c30e377832a2d3bc9b68beaf` | Branch-local E1 page-local coordinate mapping and viewport transforms; schema-v1 values remain unchanged; supports INV-OLD-142 |
| SRC-NEW-134 | Build / feature/e1-minimum-core | `test/canvas_viewport_controller_test.dart` | `d2b4dd6fd905fb7e1480146eca2c919586d673c2` | Authored viewport focal-zoom/pan tests; exact E1 branch Run #34 succeeded; not physical-device evidence |
| SRC-NEW-135 | Build / feature/e1-minimum-core | `test/page_coordinate_system_test.dart` | `254ee8a2d61a7c18cd7c456773c5eac28ed392fb` | Authored page/viewport transform round-trip tests; exact E1 branch Run #34 succeeded; not device acceptance |
| SRC-NEW-136 | Build / feature/e1-minimum-core | `test/page_canvas_test.dart` | `eaeb1d89331d09e59cf64247d75d7d75f2604a3b` | Authored PageCanvas interaction/widget tests; exact E1 branch Run #34 succeeded; current working branch does not contain this branch implementation |
| SRC-NEW-137 | Build / diagnostic/isolate-sqlite-close-reopen; fix/e1-grade-grid-12-requirements | `lib/features/editor/question_page_flow.dart` | `9eb8de0f6950d22595c14d310745e731e2d03cd9` | Branch-local whole-question pagination planner with page/question caps; candidate evidence only, reconcile with approved Page Flow/E7 contracts before any port |
| SRC-NEW-138 | Build / diagnostic/isolate-sqlite-close-reopen; fix/e1-grade-grid-12-requirements | `test/question_page_flow_test.dart` | `2fdff1b55e9a61a6e1bad6a487271da8c8177309` | Authored Page Flow planner tests; included in PR #2 exact-head Run #198 complete test suite; branch-local, not current-branch acceptance |
| SRC-NEW-139 | Build / diagnostic/isolate-sqlite-close-reopen; fix/e1-grade-grid-12-requirements | `test/integration/exam_database_totals_integration_test.dart` | `fecd6f9cc105f8b8dd1ffda2b20abf82c5d937f8` | SQLite close/reopen totals integration test; isolated Run #1 passed and PR #2 Run #198 complete test suite passed on their exact commits |
| SRC-NEW-140 | Build / fix/e1-grade-grid-12-requirements | `test/integration/exam_editor_ui_integration_test.dart` | `6044012f0adef18c4a0d3d11aa6f61eaf235642e` | Branch-local editor UI integration test; included in exact PR #2 Run #198; no merge or handset acceptance implied |
| SRC-NEW-141 | Build / fix/e1-grade-grid-12-requirements | `test/integration/question_pagination_grade_grid_integration_test.dart` | `e17045b3419b79c92bb5bf75379c23154865b45d` | Branch-local pagination/grade-grid integration test; included in exact PR #2 Run #198; candidate acceptance evidence only |
| SRC-NEW-142 | Build / fix/e1-grade-grid-12-requirements | `test/integration/exam_editor_pending_save_close_diagnostic_test.dart` | `fb7daf72411d2cf00eea365eec72f73876bf2700` | Branch-local delayed-save/close diagnostic test; included in exact PR #2 Run #198; not evidence of current-branch behavior |
| SRC-NEW-143 | Build / fix/e1-grade-grid-12-requirements | `test/exam_grade_grid_test.dart` | `9112f5af1f7463d8627de26c08edd14fa8836f2b` | Branch-local grade-grid unit tests; included in exact PR #2 Run #198; acceptance matrix remains separately pinned as SRC-NEW-045 |
| SRC-NEW-144 | Build / fix/e1-grade-grid-12-requirements | `test/exam_paper_visual_consistency_test.dart` | `185a52121bfbfbf5cceafc1b794c546a8a757b58` | Automated viewport/zoom page-geometry consistency test; included in exact PR #2 Run #198; not physical Android visual acceptance |
| SRC-NEW-145 | Build / diagnostic/isolate-sqlite-close-reopen | `.github/workflows/diagnose-db-isolation.yml` | `c99340f49613c49ea404f81b409db22364d59e4c` | Branch-only diagnostic workflow runs the isolated SQLite close/reopen test; no general CI or product acceptance scope |
| SRC-NEW-146 | Build / diagnostic/letter-spacing-source-capture | `test/letter_spacing_source_diagnostic_test.dart` | `1a9038aeb000877d8b530f6392605f679d107bc8` | Authored source-capture diagnostic for inherited render style versus TextPainter style; no exact-head CI run found |
| SRC-NEW-147 | Build / phase-2/native-flutter-test-starter | `test/engine_poc/native_text_engine_corpus_test.dart` | `28c618084879392d865c1843272e0fe4d78a1ef1` | Authored native Flutter text corpus tests; no exact-head CI run found; does not complete the shared 102-case corpus or device/PDF/print gates |
| SRC-NEW-148 | Build / phase-2/textpainter-parity-isolation | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `4fcf989242eda4345875d6d45157de897e6a49d6` | Branch-local production-shaped BiDi wrap reproduction test; parity branch Run #6 failed at Test stage, so no passing acceptance claim |
| SRC-NEW-149 | Build / phase-2/textpainter-parity-isolation | `docs/offset_probe_deltas_run705.csv` | `06e1c2820ca067053f68a82f0d0fe760d721dd63` | Diagnostic offset-probe measurements for Run #705; data evidence, not a standalone root-cause or production-fix proof |
| SRC-NEW-150 | Build / phase-2/text-engine-v1.2 | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `8e53443d522a53e0fd32ff24afea2e9e890675a1` | Distinct v1.2 branch revision of the Text Engine contract draft; not approved. SRC-OLD-072 remains correct for the separate shared-text-test-corpus branch revision |
| SRC-NEW-151 | Build / feature/e1-minimum-core | `GitHub Actions Run #34 (ID 45694447757)` | `Commit fb91be3670de059308895f881663fa6d9fd0a69e` | SUCCESS: Analyze, Test, Release APK build and artifact upload on this branch head only; no physical Android gesture acceptance |
| SRC-NEW-152 | Build / diagnostic/isolate-sqlite-close-reopen | `GitHub Actions Run #1 (ID 45775519415)` | `Commit e0161e4bbcd1845bdf8e456e7a573be25edb1299` | SUCCESS: isolated SQLite close/reopen diagnostic only; not full Flutter CI |
| SRC-NEW-153 | Build / fix/e1-grade-grid-12-requirements | `GitHub Actions Run #198 (ID 45824714280)` | `Commit 1b16ea901506bfaf7c35c567cef6df52904bac42` | SUCCESS: Analyze, complete test suite, Release APK build and artifact upload; PR #2 remains OPEN/DRAFT/UNMERGED and Android visual acceptance remains outstanding |
| SRC-NEW-154 | Build / phase-2/text-engine-v1.2 | `GitHub Actions Run #5 (ID 45608019567)` | `Commit 81f621169e7b6fc858f3e5a499a931a4a8501230` | SUCCESS on exact branch head; CI success does not approve the Text Engine contract draft or establish device/PDF/print acceptance |
| SRC-NEW-155 | Build / phase-2/textpainter-parity-isolation | `GitHub Actions Run #6 (ID 45608027618)` | `Commit baa5d809fca8b3485f2169b48f5b641d0010853f` | FAILURE at Test stage; Analyze passed; Build skipped; no artifact; no specific individual test is identified as the sole cause |
| SRC-NEW-156 | Build / fix/ci-isolate-root-analysis-2026-12-01 | `.github/workflows/controlled-apk-artifact-cleanup.yml` | `9e4d18bde87d6fcc8ad0cb886b47e4af84bd8a18` | Branch-only manually dispatched cleanup workflow; default validate-only and explicit deletion confirmation; never run in this audit and not copied to working branch |
| SRC-NEW-157 | Build / maintenance/artifact-audit-2026-11-24 | `.github/workflows/artifact-audit.yml` | `51c81be5cf1a852eeda2995f47d00ad87ec3f023` | Branch-only read-only artifact inventory workflow; not run and not copied to working branch |
| SRC-NEW-158 | Build / phase-2-engine-map | `.github/workflows/flutter-ci.yml` | `e01a6e4d104a55bf5c8cb36830aaf1855f9abc95` | Current working-branch CI workflow; root-level flutter analyze; unchanged during Rounds 47–48 |
| SRC-NEW-159 | Build / fix/ci-isolate-root-analysis-2026-12-01 | `.github/workflows/flutter-ci.yml` | `7f5630010a7aec9bdd96f95b830962444e34e7ac` | Unverified workflow candidate splitting analysis into lib and test; push trigger is main only; no run found for branch head; not adopted |
| SRC-NEW-160 | Build / phase-2-engine-map | `GitHub Actions Run #1278 (ID 46994886084)` | `Commit 59ec1ed9e0f33d5518c9a3cc033a1f861f4e0d87` | Automatic push run after Round 47 docs; FAILURE at Analyze, Test/Build skipped, no artifact; run-specific error annotation not retrieved |
| SRC-NEW-161 | Build / work/header-reference-alignment | `.github/workflows/flutter-quality.yml` | `a7c2605c92d3ceaaad3c91956af24751623a8552` | Branch-only quality workflow for PR/main/work branch; no exact-head run found; not current working-branch workflow |
| SRC-NEW-162 | Build / phase-2-engine-map | `GitHub Actions Run #1279 (ID 47030732764)` | `Commit e698868725726a13e6a5252d4749412cf657f90b` | Automatic push run after Round 48 report creation; FAILURE at Analyze, Test/Build skipped, no artifact; latest observed CI run before final documentation reconciliation |
| SRC-NEW-163 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-48_BUILD_BRANCH_TREE_AND_SOURCE_PIN_AUDIT.md` | `f207b21c70180428da65e3c840dfaa5387898b4d` | Round 48 complete 48-branch tree census, path/blob comparison, source-pin reconciliation and exact-head CI evidence; documentation audit only |

### Register totals and progress

- INV register remains **318** unique records: 165 INV-OLD and 153 INV-NEW.
- SRC register is now **249** unique identifiers: 94 SRC-OLD and 155 SRC-NEW.
- All SRC references resolve; the only undefined INV references remain the intentionally unused INV-OLD-068/069 numbering gaps.
- Progress remains unchanged: **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS.**

### Boundary and next action

- No code, test, workflow, API/schema, database, dependency, or legacy-repository file was changed.
- No test command was executed by Round 48. No manual CI dispatch occurred; GitHub's automatic push workflows ran #1278/#1279 and failed at Analyze before Test/Build.
- The final multi-file documentation reconciliation uses `[skip ci]` to avoid a third redundant root-level analysis run on documentation-only edits. This does not change the current failed CI status or claim a passing check.
- No merge, implementation authorization, L1/L2/L3 allocation, Phase 2 closure, Phase 3 opening, or Phase 2.5 revival occurred.
- Next: Round 50 — Source of Truth → Document Core authority and data-lineage distinction. Round 49 reconciled newly pinned branch evidence across E1–E7 without changing specification status or claiming implementation/acceptance closure.


## 13.65 R0/R1/R2 — E1–E7 branch-evidence reconciliation; batch 49 (2026-12-03)

Detailed audit: [ROUND-49_ENGINE_BRANCH_EVIDENCE_RECONCILIATION.md](audits/ROUND-49_ENGINE_BRANCH_EVIDENCE_RECONCILIATION.md).

- Round 49 reconciles the branch-only evidence registered in SRC-NEW-126…163 against each engine's current audit disposition.
- No new requirement was created. No engine specification or approved level boundary was reopened.
- Current specification / functional-audit status remains E1–E4 READY and E5–E7 CLOSED, controlled by the consolidated engine register §§54–55.
- The four-axis implementation-evidence snapshots in §§19–25 remain a separate evidence track; Round 49 does not promote branch-local code, authored tests, exact-branch CI, or APK artifacts into current-branch production/device/PDF/print acceptance.
- E1 evidence: SRC-NEW-131…136 and SRC-NEW-151. E2 evidence: SRC-NEW-146…150 and SRC-NEW-154/155. E7/Page Flow/grade evidence: SRC-NEW-130 and SRC-NEW-137…144, with exact PR #2 CI in SRC-NEW-153. E3/E4/E5 received no new engine-specific source pin in the Round 48 census. E6's SQLite diagnostic sources are not treated as proof of the E6 AssetId lifecycle.
- New source record:

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-164 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-49_ENGINE_BRANCH_EVIDENCE_RECONCILIATION.md` | `47fca87c68573c8fbf9558aa5cd7046c3e9a5b33` | Per-engine reconciliation of Round 48 branch-only evidence against the current seven-engine specification and four-axis evidence records; documentation-only, no implementation or acceptance promotion |

- INV remains **318** (165 INV-OLD; 153 INV-NEW). SRC becomes **250** (94 SRC-OLD; 156 SRC-NEW). All source references must resolve after this addition.
- No code, test, workflow, schema, API, migration, database, dependency, or legacy-repository file was changed. No tests/CI/builds were run manually. No L1/L2/L3 reallocation or phase transition occurred.
- Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**.
- Next bounded action: Round 50 — Source of Truth → Document Core authority and data-lineage distinction.


## 13.66 R0/R1/R2 — application, PoC and test source-omission reconciliation; batch 50 (2026-12-03)

Detailed audit: [ROUND-50_APP_AND_POC_SOURCE_OMISSION_RECONCILIATION.md](audits/ROUND-50_APP_AND_POC_SOURCE_OMISSION_RECONCILIATION.md).

- Round 50 follows the project owner's correction that the controlling task is the inventory of features and decisions. The planned Source of Truth → Document Core investigation is not the scope of this round.
- The review pinned the build repository's phase-2 test tree, the isolated E5 renderer PoC and workflow, application locale/theme/settings, home screen, SQLite database, backup service, standalone ExamToolsPage and emblem source.
- Main and phase-2 refs differ: main ExamHomePage includes exam-content language selection; phase-2 ExamHomePage is an earlier generic flow. The SQLite main/phase-2 sources also differ by the phase-2 close helper used by the FFI test.
- AppLocale's Arabic/English UI switch and LTR/RTL switching conflict with approved REQ-UI-001 (Arabic-only UI and mandatory RTL). This is recorded as an implementation conflict, not a changed requirement. ExamLanguage remains a separate exam-content setting and is not conflated with AppLocale.
- System/Light/Dark appearance mode is present as source-observed application behavior; no owner-approved requirement was found.
- BackupService is JSON v1 with Base64 image/page-background/logo embedding, internal app paths and sequential merge/replace restore. It is not the approved future AssetId/atomic package contract and does not include the original imported PDF from the separate Originals folder.
- ExamToolsPage has Math, Chemistry, Geometry and Matrix authoring UI but is not connected to the primary ExamEditorPage flow. It is not counted as a production feature. The separate E5 val_latex_flutter PoC is a technology-evaluation candidate only.
- The 11 engine PoC tests and synthetic legacy fixtures are now pinned. Their presence does not establish production integration. The old baseline mhchem test and revised build-branch test are different; the newer build-branch version has no exact-head CI evidence.
- Exact CI reconciliation: legacy Run #843 passed Analyze/Test/Build but failed APK artifact upload; build main Run #555 passed Analyze/Test/Build; build phase-2-engine-map exact head has no run. The earlier Run #1279 failed Analyze on a prior commit, not the exact current head.
- No approved architecture decision or engine status changed. No implementation authorization was created.

### New canonical inventory records

| Inventory ID | Canonical item | Status | Domains | Evidence and disposition |
|---|---|---|---|---|
| INV-NEW-154 | The app-level Arabic/English language preference and LTR/RTL switching are present in code but conflict with the approved Arabic-only RTL application UI requirement | VERIFIED IMPLEMENTATION CONFLICT; NOT AN APPROVED REQUIREMENT | Application UI, Localization, Accessibility | SRC-NEW-173/174/176/177/168; compare INV-OLD-001. Keep app UI locale separate from the owner-approved exam-content language in INV-OLD-129. Do not silently adopt or rewrite the Arabic-only decision. |
| INV-NEW-155 | Application appearance preference supports System, Light and Dark modes and persists the selection | LEGACY-PRESENT / SOURCE-VERIFIED; NO OWNER-APPROVED REQUIREMENT FOUND | Application Settings, UI | SRC-NEW-173/175/176/177. Record as current code behavior only; do not elevate to an approved product requirement or architecture decision without owner confirmation. |
| INV-NEW-156 | Current backup implementation is JSON v1 with inline Base64 assets and sequential merge/replace restore, not the target AssetId/atomic package contract | LEGACY-PRESENT / SOURCE-VERIFIED IMPLEMENTATION; TARGET CONFORMANCE NOT ESTABLISHED | Persistence, E6, Backup/Restore | SRC-NEW-172/170/171; relates to INV-NEW-022/042 and INV-OLD-153. Preserve exact current behavior and its partial-restore/original-PDF limitations; do not adopt it as the future backup contract. |
| INV-NEW-157 | Standalone ExamToolsPage contains Math, Chemistry, Geometry and Matrix authoring UI but is not wired into the primary ExamEditorPage flow | UNWIRED CODE ARTIFACT; NOT PRODUCTION-INTEGRATED OR APPROVED | E3, E4, E5, E7 | SRC-NEW-178 and SRC-NEW-165; relates to INV-NEW-073/082/111 and INV-OLD-097/098. The render branches in ExamEditorPage do not establish a reachable authoring workflow. |

### Existing-record addenda

- INV-OLD-001: add the AppLocale/SettingsPage evidence as a current-code conflict with Arabic-only UI/RTL. Do not alter the approved requirement.
- INV-OLD-129: main ExamHomePage's exam-language choice is exam-content language and remains distinct from app UI locale.
- INV-NEW-024: main ExamHomePage still does not implement the structured Test/Exam metadata flow; the language dialog alone does not satisfy it.
- INV-OLD-136 and INV-OLD-163: the current main document list does not show the legacy search, rename or delete-confirmation workflow.
- INV-OLD-008 and INV-NEW-036: pin the SQLite database version-2 grade-column migration separately from document schema version 1; the current FFI test does not test migration.
- INV-NEW-022, INV-NEW-042 and INV-OLD-153: pin the current internal-path JSON/Base64 backup implementation as a legacy snapshot, not target storage/restore acceptance.
- INV-NEW-108 and INV-NEW-110: continuation-fragment serialization tests do not close typed E7 aggregate or actual fragmentation gaps.
- INV-NEW-111: legacy phase-2 Run #843 passed Analyze/Test/Build but failed artifact upload; build phase-2 current head has no run; main Run #555 success does not include phase-2-only PoCs or E5 renderer project.
- INV-NEW-073 and INV-OLD-097: add the isolated val_latex_flutter E5 renderer comparison and the revised mhchem baseline test as research evidence only; no renderer winner is selected.
- INV-NEW-149: keep the logo path and FFI dependency difference scoped to the exact refs; current build main has the V2 logo and no FFI dev dependency, while build phase-2 has school_logo.jpg and FFI test support.
- INV-NEW-152: the editor's three-page cap remains an implementation constraint, not an approved global product limit.

### New source records

| Source ID | Repository / ref | File or exact evidence | Blob / commit pin | Authority / evidence status |
|---|---|---|---|---|
| SRC-OLD-095 | Legacy / phase-2-engine-map | test/engine_poc/math_renderer_poc_test.dart | bbc166c66d44b5f1376141dd88dbb0d7f84a2c96 | Older baseline test variant; its mhchem corpus only tested widget mounting/no uncaught exception, not explicit parser support |
| SRC-OLD-096 | Legacy / phase-2-engine-map | GitHub Actions Run #843 (ID 45276140809) | Commit 27b93826711765e24bc46d777c784fb9f69f3b9f | Exact-head Analyze/Test/Build passed; artifact upload failed; full test command ran on this legacy branch snapshot |
| SRC-NEW-165 | Build / phase-2-engine-map | Recursive Git tree: test/ (23 blobs) | Tree SHA 10bae62c35b614c3e79e9477844200843a70ce2f | Pins the phase-2 test and fixture corpus; includes 11 engine PoC tests and legacy document fixtures; exact file-level details are listed in Round 50 report |
| SRC-NEW-166 | Build / phase-2-engine-map | Recursive Git tree: poc/e5_renderer/ (4 blobs) | Tree SHA 8ff9b3dcc24ba75b382712285440e23fcbde2764 | Isolated E5 renderer comparison project; candidate/research only |
| SRC-NEW-167 | Build / phase-2-engine-map | .github/workflows/e5-renderer-poc.yml | 8bfe87b00f3da4bd35e3bb1b4e40276da9ddc517 | Isolated PoC workflow; no exact-head run found |
| SRC-NEW-168 | Build / main | lib/features/exams/exam_home_page.dart | dd30d18e0a90a5b2e44562cde7631f0349cf51f6 | Current main home/create flow and exam-language selector; identical blob in legacy main |
| SRC-NEW-169 | Build / phase-2-engine-map | lib/features/exams/exam_home_page.dart | e175fc5f509b62f0be48d6c944d03f4b05e84544 | Earlier home flow without exam-language selector; identical blob in legacy phase-2-engine-map |
| SRC-NEW-170 | Build / main | lib/data/exam_database.dart | e9eb91619ab7817757e94d1aa5e3c9672ec3082a | Current main SQLite version-2 schema and grade migration; no close helper |
| SRC-NEW-171 | Build / phase-2-engine-map | lib/data/exam_database.dart | 5f30513263c4ba2f590436e06f084b65e43f0e5c | Phase-2 SQLite source with the same schema/migration plus close helper used by FFI tests; identical blob in legacy phase-2-engine-map |
| SRC-NEW-172 | Build / main | lib/data/backup_service.dart | 304d595c89871e8f42ba301863e8a103be9b3a55 | Current backup JSON v1 and Base64 asset implementation; identical blob across inspected legacy/build refs |
| SRC-NEW-173 | Build / main | lib/features/settings/settings_page.dart | e7b9c8ad07aca7045b009dd5b84506fa5c0da209 | Current settings UI for app language, appearance and backup; identical blob across inspected refs |
| SRC-NEW-174 | Build / main | lib/app/app_locale.dart | f2b059614708b52cf50fcf48a8f5677333b8bf68 | Arabic/English preference and persistence; identical blob across inspected refs |
| SRC-NEW-175 | Build / main | lib/app/app_theme.dart | cec19345213ff42148d4dedaee0baf657a37e263 | System/Light/Dark preference and persistence; identical blob across inspected refs |
| SRC-NEW-176 | Build / main | lib/main.dart | 48243ff4b135e60e246602047866d19de860614a | Loads locale and theme preferences before runApp |
| SRC-NEW-177 | Build / main | lib/app/exam_editor_app.dart | 2d487d83ded880e8f77ffb92d171885e5f0ad48e | Binds locale/theme to MaterialApp and root ExamHomePage; identical blob across inspected refs |
| SRC-NEW-178 | Build / main | lib/features/editor/exam_tools_page.dart | 3e56fffaa25c04dedee59df732564ee8d45ac073 | Standalone Math/Chemistry/Geometry/Matrix authoring page; not imported/called by the primary ExamEditorPage. Run #1967 version is separately pinned as SRC-NEW-200; its only file-content difference is the package import on line 5 (`material_ui` versus `flutter/material.dart`); remaining 394 lines are identical. |
| SRC-NEW-200 | Run #1967 / feature/purple-template-programmatic | lib/features/editor/exam_tools_page.dart | eafd7d5423b21a0af49c2f69a4ff4ae6290aae9c | Exact Run #1967 counterpart to SRC-NEW-178; only line 5 differs (`package:material_ui/material_ui.dart` versus Build main's `package:flutter/material.dart`); all remaining 394 lines are identical. Source-only import delta; no functional change inferred. |
| SRC-NEW-179 | Build / main | lib/features/editor/yemen_emblem.dart | 7a4919c684447c1df0b518d7d4fd98668ffa752a | Source-only emblem painter; not imported by the inspected primary editor/template path; identical blob across inspected refs |
| SRC-NEW-180 | Build / phase-2-engine-map | test/engine_poc/math_renderer_poc_test.dart | d29b8612fccc14d7c526a4fe72a3bc10aa099770 | Revised baseline test explicitly distinguishes ordinary TeX rendering from unsupported direct mhchem input; no exact-head build-repository CI run |
| SRC-NEW-181 | Build / main | GitHub Actions Run #555 (ID 46458641273) | Commit e6682a63c0315f8b7e9871314d283da3a3a10ec9 | Exact-main-head Analyze/Test/Build all SUCCESS; does not include phase-2-only engine PoCs or E5 renderer project |

### Register totals and progress

- INV register: **322** unique records (165 INV-OLD; 157 INV-NEW).
- SRC register: **269** unique identifiers (96 SRC-OLD; 173 SRC-NEW).
- All new source refs are pinned to exact refs and blob/tree/commit evidence.
- Progress remains unchanged pending recomputation across all remaining branch and commit deltas: **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**.

### Boundary and next action

- This batch changed only the cumulative inventory and added the Round 50 audit report. No application code, test, workflow, asset, dependency manifest, database, schema, API or architecture-progress file was changed.
- No architecture decision, renderer selection, backup contract, feature approval, L1/L2/L3 allocation or phase transition was created.
- The inventory remains OPEN. Round 50 closes only the application/PoC/test source-omission tranche described here.
- Next bounded action: **Round 51 — continue the feature/decision inventory by semantically reviewing remaining unpinned feature-bearing branch and commit deltas.** Do not switch back to the Source of Truth → Document Core investigation unless the project owner explicitly reopens that scope.


## 13.67 R0/R1/R2 — feature-bearing branch delta semantic review; batch 51 (2026-12-03)

Detailed audit: [ROUND-51_BRANCH_DELTA_SEMANTIC_REVIEW.md](audits/ROUND-51_BRANCH_DELTA_SEMANTIC_REVIEW.md).

- Round 51 compared six paired Phase 2 branch families in both repositories against `phase-2-engine-map`: native-flutter-test-starter, native-flutter-test-starter-verify, production-bidi-wrap-reproduction, shared-text-test-corpus, text-engine-v1.2 and textpainter-parity-isolation. All are diverged historical branches sharing merge base `584393bc48ee25e2b31fd08186d62026211382ad`; repeated branch-family changes were deduplicated rather than counted as separate features.
- Semantic review of the native-starter branch pinned the branch-only side-panel painter, grade-grid layout, editor/template integration, question-management screen and associated tests. The same source blobs were confirmed in both repositories. These sources are not present in the current build `phase-2-engine-map` working branch and are not merged acceptance.
- Side panels use existing string side-label fields and logical-question grouping. The question-management screen exposes add/edit/delete but no manual reorder action. The `_edit()` fallback `!inserted` branch omits copying `result.sideLabelLeft`; the ordinary add path is not proven to reach that fallback, so this is not promoted to a confirmed ordinary-add defect.
- The branch's score-grid class supplies fixed 9×3 cell geometry and static labels using seven-question page increments. The template paints non-empty label strings; this source path does not establish editable integer grade inputs, per-question grade binding, calculated totals, or variable page-flow mapping. Keep it separate from the approved typed grade/identity contract and the current-main mismatch in INV-NEW-126.
- The Text Engine contract remains a proposal, and the shared corpus remains test design explicitly marked not executed. The branch-local REQUIREMENTS_SPEC_v1.2 file claims final approval in its own metadata; this source claim is not a new owner approval and does not supersede the controlling requirement authority by itself.
- The TextPainter investigation retains ROOT CAUSE UNCONFIRMED. The recorded 441/437 width discrepancy and partial horizontal effect of letterSpacing do not establish a complete causal explanation. Diagnostic tests and historical CI are not handset/PDF/print acceptance.
- Existing canonical items reconciled: INV-OLD-096, INV-OLD-111…113, INV-OLD-129, INV-OLD-133, INV-OLD-134, INV-OLD-146 and INV-NEW-126. No new INV record was necessary; this round adds source evidence and qualifications to existing records.
- New Build source records: SRC-NEW-182…194. New Legacy source records: SRC-OLD-097…101. The same panel/grid blobs were already represented by SRC-OLD-094 and SRC-OLD-092 respectively.
- INV register remains **322** unique records (165 INV-OLD; 157 INV-NEW). SRC register becomes **287** unique identifiers (101 SRC-OLD; 186 SRC-NEW). Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**; percentages are not recomputed by this partial tranche.
- No code, test, workflow, API/schema, database, dependency, asset, branch merge, manual CI dispatch, L1/L2/L3 allocation or phase transition occurred.
- Next bounded action: Round 52 — deduplicate and semantically review remaining branch-specific deltas in production BiDi reproduction, shared text corpus and Text Engine v1.2 branches, including exact source/commit and CI evidence.

### Round 51 — Build repository source pins (2026-12-03)

| Source ID | Repository / ref | File | Blob SHA | Evidence status |
|---|---|---|---|---|
| SRC-NEW-182 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/question_side_panels.dart` | `77450ea81c93444b9c84937da786915731133b29` | Branch-only vector side-panel painter and logical-question grouping |
| SRC-NEW-183 | Build / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_grade_grid.dart` | `7c3388e98e53736178a022bcf413477ec4cdcf9c` | Branch-only fixed 9×3 cell geometry and static label mapping |
| SRC-NEW-184 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_editor_page.dart` | `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5` | Branch-only editor integration; source gap in fallback side-label copy |
| SRC-NEW-185 | Build / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_paper_template.dart` | `bf0263ae8fa30319a7ba853260e62b277494361a` | Branch-only template projection of static score-grid labels and page content |
| SRC-NEW-186 | Build / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_management_pages.dart` | `caf366347279c8e797b28056e986d4d0cee3db42` | Add/edit/delete question management; no manual reorder action in inspected page |
| SRC-NEW-187 | Build / phase-2/native-flutter-test-starter-verify | `test/question_side_panels_test.dart` | `73d799642a3cdfccc665b0af4fe0642fe24a9189` | Authored panel geometry/label tests; no execution claim |
| SRC-NEW-188 | Build / phase-2/native-flutter-test-starter-verify | `test/exam_grade_grid_test.dart` | `68da0983c16a84dbe6767afcf87bb26fac32653c` | Authored label/cell-geometry tests; no grade persistence or dynamic-flow acceptance |
| SRC-NEW-189 | Build / phase-2/native-flutter-test-starter-verify | `test/engine_poc/native_text_engine_corpus_test.dart` | `a1a302495087877140dc175b69895c45131e6cc0` | Authored native text corpus tests; branch-only evidence |
| SRC-NEW-190 | Build / phase-2/native-flutter-test-starter-verify | `REQUIREMENTS_SPEC_v1.2.md` | `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e` | Branch-local document claiming final 1.2 approval; not treated as a new approval in this inventory |
| SRC-NEW-191 | Build / phase-2/native-flutter-test-starter-verify | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `0ffc55262fb43fa261e05bc59bfc35ee68e5a852` | Proposal only; no production contract approval or renderer selection |
| SRC-NEW-192 | Build / phase-2/native-flutter-test-starter-verify | `docs/architecture/PHASE-2_SHARED_TEXT_TEST_CORPUS.md` | `76bdd3f0be0b151e1deb235aae28d0121afc830a` | Test design only; explicitly not executed |
| SRC-NEW-193 | Build / phase-2/textpainter-parity-isolation | `docs/ROOT_CAUSE_INVESTIGATION.md` | `dc0cbc968e9f157812b7ba97746f916d4fee69d6` | Diagnostic investigation; root cause remains unconfirmed |
| SRC-NEW-194 | Build / phase-2/textpainter-parity-isolation | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `4fcf989242eda4345875d6d45157de897e6a49d6` | Authored diagnostic fixture tests; no universal/production acceptance claim |

### Round 51 — Legacy source pins (2026-12-03)


### Legacy repository source pins — Round 51

| Source ID | Repository / ref | File | Blob SHA | Evidence status |
|---|---|---|---|---|
| SRC-OLD-097 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_editor_page.dart` | `a88a8bc4c8b53c22fdd5c90bf4592d1c5cea96c5` | Same source blob as Build branch; branch-only editor integration |
| SRC-OLD-098 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/widgets/exam_paper_template.dart` | `bf0263ae8fa30319a7ba853260e62b277494361a` | Same source blob as Build branch; branch-only template projection |
| SRC-OLD-099 | Legacy / phase-2/native-flutter-test-starter-verify | `lib/features/editor/exam_management_pages.dart` | `caf366347279c8e797b28056e986d4d0cee3db42` | Same source blob as Build branch; add/edit/delete question screen |
| SRC-OLD-100 | Legacy / phase-2/native-flutter-test-starter-verify | `test/question_side_panels_test.dart` | `73d799642a3cdfccc665b0af4fe0642fe24a9189` | Same authored test blob as Build branch; not an acceptance claim |
| SRC-OLD-101 | Legacy / phase-2/native-flutter-test-starter-verify | `test/exam_grade_grid_test.dart` | `68da0983c16a84dbe6767afcf87bb26fac32653c` | Same authored test blob as Build branch; label/cell geometry only |



 
## 13.68 R0/R1/R2 — text branch evidence and CI reconciliation; batch 52 (2026-12-03)

Detailed audit: [ROUND-52_TEXT_BRANCH_EVIDENCE_RECONCILIATION.md](audits/ROUND-52_TEXT_BRANCH_EVIDENCE_RECONCILIATION.md).

- Round 52 reconciles the production BiDi reproduction, shared text corpus and Text Engine v1.2 branch evidence with exact PR/CI state. It is not a renderer selection, contract approval, production repair or test execution.
- PR #23 is CLOSED/DRAFT/UNMERGED and explicitly superseded by PR #24. PR #24 remains OPEN/DRAFT/UNMERGED; exact head `e282615785abcab664a15226419d1d388d8a1a8b` has completed-success Run #532. PR #25 remains OPEN/DRAFT/UNMERGED; exact head `bea8f7cc15ccb48d904c3723009518712811ccc8` has completed-success Run #583.
- The shared text corpus remains **102 planned cases / 10 suites / Not run**. PR #24's smaller authored test suite passing on its exact head does not promote the full 102-case matrix or physical Android/PDF/print gates.
- The production BiDi test is a reconstructed diagnostic fixture. Its assertions check widget existence and positive height while logging geometry; it does not assert the correct punctuation side or establish root cause. Existing INV-OLD-111/112 remain unchanged: fixture-scoped defect and source-level measurement discrepancy, with complete root cause unconfirmed.
- Build Text Engine v1.2 Run #5 / ID 45608019567 was verified as completed-success on exact commit `81f621169e7b6fc858f3e5a499a931a4a8501230` under the push event. The contract remains a proposal, not an approved production contract.
- The app's `pdf: ^3.11.3` dependency remains unchanged. The `pdf_text_shaper` candidate's `pdf ^3.13.0` requirement remains a compatibility/evaluation gate already represented by SRC-NEW-097; no dependency upgrade or renderer selection is made.
- Existing records reconciled: INV-OLD-096, INV-OLD-111…113 and INV-OLD-134. Existing source records revalidated: SRC-OLD-044/045/071/072 and SRC-NEW-097/150/154.
- New source records: SRC-OLD-102…104 and SRC-NEW-195. INV register remains **322** unique records (165 INV-OLD; 157 INV-NEW). SRC register becomes **291** unique identifiers (104 SRC-OLD; 187 SRC-NEW). Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**; no percentage recalculation is claimed.
- No code, tests, workflow, dependencies, schema/API, database, asset, merge, manual CI dispatch, renderer choice, L1/L2/L3 allocation or phase transition occurred.
- Next bounded action: Round 53 — continue semantic review of remaining unpinned feature-bearing branch and commit deltas, deduplicating repeated source blobs across both repositories and reconciling the remaining R0–R9 workstreams.

### Round 52 — new source pins (2026-12-03)

| Source ID | Repository / ref | File / evidence | Blob / commit | Authority / evidence status |
|---|---|---|---|---|
| SRC-OLD-102 | Legacy / phase-2/production-bidi-wrap-reproduction | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d` | Diagnostic-only fixture test; same blob in Build repository |
| SRC-OLD-103 | Legacy / phase-2/text-engine-v1.2 | `docs/architecture/PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md` | `8e53443d522a53e0fd32ff24afea2e9e890675a1` | Proposal only; same blob as Build SRC-NEW-150 |
| SRC-OLD-104 | Legacy / PR #23 | Closed draft PR; superseded by PR #24 | Head branch `phase-2/native-flutter-test-starter` | No merge; retained for PR lineage only |
| SRC-NEW-195 | Build / phase-2/production-bidi-wrap-reproduction | `test/engine_poc/production_bidi_wrap_reproduction_test.dart` | `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d` | Diagnostic-only fixture test; same blob as Legacy SRC-OLD-102 |



## 13.69 R0–R9 — build branch delta reconciliation; batch 53 (2026-12-03)

Detailed audit: [ROUND-53_BUILD_BRANCH_DELTA_RECONCILIATION.md](audits/ROUND-53_BUILD_BRANCH_DELTA_RECONCILIATION.md).

- Round 53 compared 39 historical/build branch refs against the current `phase-2-engine-map` base: 37 refs are diverged and two (`feature/question-formatting-controls`, `fix/arabic-template-overflow`) are behind with no ahead-only delta. This is a branch-ref census and path-delta comparison, not a claim that every commit/file in every branch received full semantic review.
- The selected semantic reinspection confirms the existing legacy-import source (SRC-OLD-075) is a partial branch-only importer: one SQLite DB plus `saveX.xml`, optional `save.xml`, selected document/question fields, and explicit exclusion of legacy headers, logos, font paths, passwords and Tarwesah fields. Reconcile to INV-OLD-131/132; do not call it complete migration or production parity.
- The two already-pinned template variants SRC-OLD-087 (`feature/exact-official-exam-template`) and SRC-OLD-083 (`work/header-reference-alignment`) use materially different logo placement/size and header geometry. Both remain unmerged historical alternatives. Reconcile to INV-OLD-167 and protected-template controls INV-NEW-147/148; neither variant changes the approved template.
- PDF responsibility draft SRC-NEW-110 and vector exporter PoC SRC-OLD-079 retain the distinction between PDF import/page interpretation and shared PDF & Print output. The draft is unapproved; the exporter is candidate-only. Reconcile to INV-NEW-142 and INV-OLD-166; no eighth engine, renderer selection, import contract or production acceptance is created.
- E1 Workspace contract SRC-NEW-112 remains owner-approved design only. It separates canonical page, viewport and pointer spaces; keeps question ownership immutable; distinguishes imageElementId from E6 AssetId; and constrains image import/edit and question reorder. Reconcile to INV-NEW-060/077/153; full production workspace/image lifecycle remains in its approved later phase.
- Existing source pins were reused; no duplicate feature IDs or branch-file source records were needed. **New canonical INV records: 0. New branch source records: 0.** One new source record pins this Round 53 audit report: SRC-NEW-196.
- INV register remains **322** unique records (165 INV-OLD; 157 INV-NEW). SRC register becomes **292** unique identifiers (104 SRC-OLD; 188 SRC-NEW). Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**; this bounded tranche does not justify recomputing the overall percentages or claiming R0–R9 closure.
- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, merge or CI dispatch was changed or executed. No L1/L2/L3 allocation, phase transition, Document Core closure, Command & History unhold or G3 closure occurred.
- **Next bounded action: Round 54 — continue remaining unreviewed branch/commit semantic reconciliation and cross-repository identity checks.** Keep the scope on feature and decision inventory; do not switch to implementation, test execution, Core redesign or level allocation without explicit owner authorization.

### Round 53 — new source pin (2026-12-03)

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-196 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-53_BUILD_BRANCH_DELTA_RECONCILIATION.md` | `aaf6db4e90d4f95fcbc65a51266b72d2c0d070e6` | 39-ref build-branch delta reconciliation; semantic conclusions explicitly bounded to inspected source files and existing pinned evidence; documentation-only, no implementation/acceptance promotion |


## 13.70 R0–R9 — legacy branch and cross-repository identity reconciliation; batch 54 (2026-12-03)

Detailed audit: [ROUND-54_LEGACY_BRANCH_AND_CROSS_REPO_IDENTITY_RECONCILIATION.md](audits/ROUND-54_LEGACY_BRANCH_AND_CROSS_REPO_IDENTITY_RECONCILIATION.md).

- Round 54 enumerated 35 refs in the legacy repository and compared the 34 non-base refs against `phase-2-engine-map`: 32 are diverged and two (`feature/question-formatting-controls`, `fix/arabic-template-overflow`) are behind with no ahead-only delta.
- Five exact cross-repository blob checks succeeded: legacy importer SRC-OLD-075; vector PDF exporter SRC-OLD-079; exact-template variant SRC-OLD-087; header-alignment variant SRC-OLD-083; and legacy feature-parity audit SRC-OLD-067. Each fetched Legacy blob SHA exactly matches its existing inventory pin and the corresponding Build source inspected in Round 53.
- These matches establish source identity only. They do not establish merge, PR acceptance, passing CI, current-branch integration, device/PDF/print acceptance or owner approval.
- Existing canonical records remain controlling: INV-OLD-131/132 for partial legacy migration; INV-OLD-166 and INV-NEW-142 for vector-PDF PoC versus PDF-import/output boundaries; INV-OLD-167 and INV-NEW-147/148 for competing template variants and protected-template provenance.
- No new canonical INV item or duplicate legacy source pin was needed. One new source record pins this Round 54 report: SRC-NEW-197.
- INV register remains **322** unique records (165 INV-OLD; 157 INV-NEW). SRC register becomes **293** unique identifiers (104 SRC-OLD; 189 SRC-NEW). Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**; percentages are not recalculated and no R0–R9 closure is claimed.
- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, merge or CI dispatch was changed or executed. No L1/L2/L3 allocation, phase transition, Document Core closure, Command & History unhold or G3 closure occurred.
- **Next bounded action: Round 55 — reconcile remaining cross-repository branch-specific source deltas not covered by the existing exact pins, then refresh the R0–R9 evidence map without changing approved scope.**

### Round 54 — new source pin (2026-12-03)

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-197 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-54_LEGACY_BRANCH_AND_CROSS_REPO_IDENTITY_RECONCILIATION.md` | `71beacb5f17bb6642beb1b1ba22d8a4dd7a633bc` | Legacy branch census and five exact cross-repository blob checks; documentation-only, no implementation/acceptance promotion |


## 13.71 R0/R1/R2 — E1 branch and cross-repository evidence reconciliation; batch 55 (2026-12-03)

Detailed audit: [ROUND-55_E1_CROSS_REPOSITORY_EVIDENCE_RECONCILIATION.md](audits/ROUND-55_E1_CROSS_REPOSITORY_EVIDENCE_RECONCILIATION.md).

- Round 55 checked the E1 branch family across both repositories. The Legacy E1 branch search returns only `feature/e1-minimum-core`; the named Build branches `feature/e1-workspace-clean`, `feature/e1-camera-system-acceptance` and `feature/e1-safe-area-grades` are not present in the enumerated Legacy branch refs.
- The Legacy and Build `feature/e1-minimum-core` branches are diverged historical lines (Legacy 214 ahead/224 behind; Build 237 ahead/1285 behind relative to their respective current comparison bases). These counts are branch history, not acceptance.
- Four exact cross-repository blob identities were fetched and confirmed: E1 minimum-core contract SHA `47db6d70f0b6a189b9fd30cee94b4138403ac159`; page coordinate system `6950f7d787a01876c30e377832a2d3bc9b68beaf`; transient camera controller `a0461394c488ca604dd5cb12b3b017ccbf5afa51`; page canvas `f85d840837b4ce6fc49768439be0ed8a8454932f`. Existing source pins SRC-OLD-032/065, SRC-OLD-082 and SRC-NEW-132/133 remain sufficient; no duplicate source IDs were added.
- Semantic reconciliation retains INV-OLD-142 as the minimum E1 boundary: finite 595×842 page-local geometry, RTL-independent page axes, transient camera state, inverse-transform hit testing, bounded selection/move/resize and preview-to-single-host-commit. The minimum-core contract excludes document schema/persistence, text engine, question semantics, pagination, PDF and Undo/Redo; authored tests are not passing evidence, and Android/device plus exact-commit acceptance gates remain.
- Build-only owner-approved camera acceptance SRC-NEW-116 adds explicit zoom bounds, fit/reset commands, camera/gesture lifecycle and evidence requirements. Build-only workspace design SRC-NEW-112/113 adds immutable question ownership, separate imageElementId/assetId, fixed paper regions, question-bounded non-overlapping images, locked-by-default interaction and explicit image-edit mode; E6 retains durable asset lifecycle. These are complementary design layers, not proof of implementation or permission to expand the minimum E1 exit gate.
- **New canonical INV records: 0. New underlying feature-source pins: 0.** One new source record pins this audit report: SRC-NEW-198.
- INV register remains **322** unique records (165 INV-OLD; 157 INV-NEW). SRC register becomes **295** unique identifiers (104 SRC-OLD; 191 SRC-NEW). Progress remains **R0 91% | R1 99% | R2 99% | Overall 85% — IN PROGRESS**; no percentages are recomputed and no workstream closure is claimed.
- No application code, tests, workflows, dependencies, assets, database, schema, API, migration, merge or CI dispatch was changed or executed. No L1/L2/L3 allocation, phase transition, E1 acceptance, Document Core closure, Command & History unhold or G3 closure occurred.
- **Next bounded action: Round 56 — reconcile remaining non-E1 branch-specific deltas and source provenance against the cumulative inventory, then reassess which R0–R9 workstreams have sufficient evidence for closure.** No implementation or level allocation without explicit owner authorization.

### Round 55 — new source pin (2026-12-03)

| Source ID | Repository / ref | File | Blob SHA | Authority / evidence status |
|---|---|---|---|---|
| SRC-NEW-198 | Build / phase-2-engine-map | `docs/architecture/audits/ROUND-55_E1_CROSS_REPOSITORY_EVIDENCE_RECONCILIATION.md` | `f6a0e61730b22cc4eb416d3d6c0f3e9270cab173` | E1 branch/source identity and acceptance-boundary reconciliation; documentation-only, no implementation/acceptance promotion |


## 13.72 — Run #1967 programmatic A4 template document provenance (2026-12-26)

- The exact frozen Run #1967 source is `docs/rebuild/PROGRAMMATIC_A4_TEMPLATE.md` on `feature/purple-template-programmatic`, blob `d84984f8761b25dbd4b9025de1a0dee1436caa61` (3,740 characters). Build `main` currently carries the same path at blob `d9db1af4a00476df1e5b22171a6c047703c5787a` (1,838 characters); these are distinct document versions and must not be conflated.
- The Run #1967 version records an initial owner direction for one continuous header ornament spanning three header regions, with separators drawn above it and clipping constrained to the header boundary. It records an initial implementation in `lib/widgets/purple_exam_template_painter.dart` under commit `0660445527654c2aa8e0cf485ce2655f9b080fc1`, while explicitly leaving visual owner review, show/hide control, and PDF/print parity unverified.
- The same Run #1967 document then records the owner's rollback of that visual experiment after it failed to match the reference weave pattern, and records the painter's restoration to the Run #1928 parent state (commit `a381ce6e9dd9dd05034b1832a35d212beb7e7c24`; run `49148012641`). It explicitly retains the continuous-ornament/separator-visibility/clipping requirements for a future design and rejects the earlier diagonal dashes as an approved solution.
- **Disposition:** preserve both statements as document-recorded historical direction and rollback, not as proof that the ornament reached final visual approval or remains implemented in the frozen production baseline. Cross-reference existing `INV-OLD-167` (historical template alternatives and approval boundary) and `INV-NEW-147` (approved protected-template/school-identity direction). No new INV decision/feature record is created; this document does not amend either existing decision.
- **New source pin:** `SRC-NEW-199` records the exact Run #1967 document blob. The Build-main version remains a distinct existing source identity and is not substituted for this frozen-baseline source.
- This is documentation/source-provenance reconciliation only. No application code, test, workflow, dependency, asset, build, CI, APK, PDF, print, device, PR, merge, or branch ref was changed or executed. The frozen Run #1967 branch remains untouched.
