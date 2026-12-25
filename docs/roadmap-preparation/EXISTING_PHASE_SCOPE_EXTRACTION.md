# Existing Phase Scope Extraction

**Stage:** C — Existing Phase Scope Extraction  
**Status:** IN PROGRESS — roadmap-source extraction completed for the currently identified documents; completeness and implementation-state verification remain open.  
**Working repository/branch:** mmnmmn3232-stack/exam-editor-pro-build / docs/roadmap-preparation-package  
**Comparison baseline:** phase-2-engine-map at commit aa840c9237ff3f835b831c472c9efaf474b9590e (2026-12-23)  
**Prepared:** 2026-12-24

## 1. Purpose and authority boundary

This is the working extraction of work already assigned or recorded under Phase 2 and Phase 3. It preserves the historical scope, owner decisions, entry/exit gates, constraints, implementation-state evidence and unresolved traceability items.

It is not a new roadmap, final phase allocation, work-package decomposition, implementation order, or approval to open Phase 3. Phase 2 remains OPEN. The current Phase 3 roadmap remains a CLOSED planning document. Phase D and later preparation stages are not included.

The Project Owner's explicit direction that V5 is approved and its internal pending-approval wording is historical remains in force. This extraction does not edit V5 or any source roadmap.

## 2. Sources inspected and source freshness

| Source | Repository / ref | Blob SHA | Latest path commit inspected |
|---|---|---|---|
| PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md | Build / phase-2-engine-map | 561d3886b851bf27df75300a8cf23fc81b6f763a | 6c1a46a817c71c5e527a0c8c4be44bb16c48b277 — 2026-11-30 |
| PHASE-2_ROADMAP_PROGRESS_AUDIT.md | Build / phase-2-engine-map | 72104d7db78a3a85293ac8401b9063de4c817ab8 | df34a32cc9506148ed39237003f7a7061f9ca4b5 — 2026-12-02 |
| PHASE-3_EXECUTION_ROADMAP.md | Build / phase-2-engine-map | 2a0729819c912e8411d0473b2c5a0de59b67e438 | 588f4a9dbaf89085683628e57bc6f9e982fe73e4 — 2026-12-02 |
| PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md | Build / phase-2-engine-map | b7294095242d3f1277d01819a508135091b15fd6 | d5bdb3e52423ef83c8fd4aaa162119e93b252504 — 2026-12-02 |
| PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md | Build / phase-2-engine-map | f1ebf3123fb4b51d9fd27a76b2818775211bbf03 | 9b5b6392262fab6fbe57b66ecd0e87e4cda71ad3 — 2026-12-02 |
| PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md | Build / phase-2-engine-map | 9b03b6507059254298ce3b4666e7192ed2a541d5 | Full content was revalidated during Stage B |
| PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md | Build / phase-2-engine-map | bd77d0f13f2d37a63444d23ced0c84528b096ec6 | 600e59bcb427ff9a7b11c093e73f534a62fc41c2 — 2026-12-03 |
| PHASE-3_EXECUTION_ROADMAP.md (historical) | Legacy / main | 53bedbf6406302a4fa174cde322acffeb730f389 | Historical source; not the current Build roadmap |
| PHASE-2_5_SCOPE_AND_EXIT_GATE.md (historical) | Legacy / main | 7145ade7cd0d7c22c4ce3590bf0f33d756f108f0 | Historical source; phase superseded |
| GRADE_GRID_12_ACCEPTANCE_MATRIX.md | Build / fix/e1-grade-grid-12-requirements | 274399d4c939f25b643c259b48ad95737973e5b8 | PR #2 head 1b16ea901506bfaf7c35c567cef6df52904bac42; open/draft/unmerged |
| GitHub Issue #22 | Legacy repository / issue 22 | Live issue fetched 2026-12-24 | OPEN; body retains older Q14/Q21 wording |

The Build branch head was verified as aa840c9237ff3f835b831c472c9efaf474b9590e, dated 2026-12-23. The roadmap documents above have not been updated to that date: their latest path commits are between 2026-11-30 and 2026-12-03. The extraction therefore distinguishes the latest available document text from more recent owner instructions and later evidence.

## 3. Phase 2 — existing scope

### 3.1 Governing Phase 2 baseline

The owner-approved baseline in PHASE-2_ROADMAP_PROGRESS_AUDIT.md § owner-approved baseline (2026-11-24; lines 352–409) is controlling for Phase 2 implementation boundaries:

- E1 must deliver the minimum real, integrated, testable Page & Canvas foundation during Phase 2. This is not full E1 completion.
- E2–E7 Phase 2 deliverables are research, architecture/specification, contracts where authorized, bounded PoCs, dependency/license/SDK review and evidence. Full production implementation of E2–E7 is assigned to Phase 3.
- The five shared systems, PDF & Print and cross-cutting architecture remain Phase 2 research/specification/integration-planning responsibilities; production proof remains a separate later gate.
- Phase 2 stays OPEN until all applicable closure criteria pass with evidence and the Project Owner accepts the closure record.
- Scope, sequence, acceptance criteria, owner assignment and new workstreams cannot be changed without explicit prior owner authorization. New evidence is recorded as a change proposal until approved.

### 3.2 E1 minimum real implementation

The Phase 2 minimum E1 scope (Progress Audit § owner-approved baseline, lines 371–388) comprises:

1. Finite page workspace and approved page frame/page-space coordinate contract.
2. Stable viewport/camera zoom and pan, focal-point and bounds behavior.
3. Page rendering and minimum multi-page presentation.
4. Selection and hit testing in canonical page coordinates.
5. Pointer/gesture routing with explicit ownership and lifecycle.
6. Minimum supported element move/resize with correct screen/page transform conversion.
7. Baseline snapping/alignment only where the approved contract specifies it.
8. Integration with the shared document/state boundary, without undocumented direct mutation.
9. Persistence/reopen for the minimum supported page/canvas state.
10. Relevant executed automated regression tests and Android build/device evidence where the acceptance criterion requires physical interaction.

Acceptance requires exact commit, CI run, test names/results, device/environment and observed behavior. A research document, authored test, compile, or unexecuted PoC is insufficient. Advanced canvas/design-surface capabilities and full E1 production lifecycle remain distinct later work.

An isolated E1 minimum-core implementation candidate exists on feature/e1-minimum-core. The owner-approved E1 contract defines the minimum boundary, and the exact current branch head fb91be3670de059308895f881663fa6d9fd0a69e has a successful Flutter CI Run #34 (ID 45694447757). The branch has no PR and is not merged. The handoff requires PDF regression, physical Android interaction evidence and explicit E1→E2 interface approval; these are not established by the CI result. Therefore the implementation candidate is not an accepted Phase 2 deliverable, and E2 integration remains gated by the owner-approved handoff sequence.

### 3.3 E2–E7 Phase 2 preparation

- **E2 Text:** research and contracts for canonical text source, Arabic/English/mixed BiDi, shaping, IME, selection, run/paragraph structure, deterministic measurement, migration and PDF semantics. The approved conceptual TextBlock + TextRun direction is retained; full production implementation is Phase 3.
- **E3 Mathematics & Matrix:** typed canonical math/matrix source, parser/editor/renderer boundaries, operations, validation, offline/persistence, technology evaluation and bounded PoC. CAS selection remains deferred. Full production implementation is Phase 3.
- **E4 Geometry:** approved dynamic 2D scope, typed model, coordinates/predicates, ownership and integration contracts, test specifications and required evidence. Operational 3D is excluded from pre-launch; only a non-operational architectural foundation may be considered at the specified maturity boundary. Full production 2D implementation is Phase 3.
- **E5 Chemistry:** current owner-approved C1–C4 / F1–F4 release-one scope; typed formula/equation source, validation, curriculum evidence, renderer/technology feasibility and bounded PoC. JSME is not a release-one dependency. Full production implementation is Phase 3.
- **E6 Assets:** AssetId and stable references, managed import/storage/resolution, metadata, reference integrity, staging, deletion, backup/restore portability and lifecycle PoCs/contracts. Full production implementation is Phase 3.
- **E7 Exam & Question:** typed exam/question/part identity and relationships, semantic order, mixed-content model, marks/numbering, migration, Page Flow and shared-system boundaries. Full production implementation is Phase 3.

The approved Method D levels for E1–E7 are a functional-maturity taxonomy. They must not be treated as phase labels or as evidence that the corresponding production implementation is already complete.

### 3.4 Five shared systems and PDF & Print — Phase 2 scope

The Phase 2 preparation scope includes:
- **Document Core:** canonical document envelope/identity/graph, sole final candidate admission, typed owner validation, immutable accepted snapshots, migration and no-bypass proof design.
- **Command & History:** command/mutation lifecycle, operation identity, result/error semantics, Undo/Redo, commit/cancel, idempotency, recovery and engine-owner boundaries.
- **Persistence:** accepted-state durable commit, revision/CAS, atomicity, schema/versioning, save/load, backup/restore, offline and crash recovery.
- **Page Flow:** measurement-driven pagination, logical question/page relationships, fragmentation/continuation, overflow, reflow and derived-state rules.
- **PDF & Print:** stable source snapshot, page geometry, fonts/assets, semantic output, artifact lifecycle, print hand-off and fidelity requirements.
- Cross-cutting requirements include stable IDs, migration, offline/recovery, font/asset resolution, diagnostics, test infrastructure, performance/memory/APK risk and deterministic output.

The five systems are not additional engines. The five bounded audits and architecture reconciliation are closed as audit/planning deliverables, but their technical maturity remains distinct and open (see §6).

### 3.5 Remote Release & Update Gate

The owner-approved 2026-11-24 decision adds a minimum Remote Release & Update Gate as an early Phase 2 shared-system deliverable and a hard prerequisite to the first public APK. Its required scope is:

- Stable owner-controlled HTTPS endpoint.
- Latest/minimum supported version policy.
- Mandatory/optional update mode.
- In-app APK download.
- Digest and package/signature validation.
- Android installer hand-off.
- Offline and failure-recovery tests.

The first public distribution is a direct-APK free pilot with full editing access and no activation-code requirement. The pilot duration is approximately 30 days as a planning target, extendable by the owner; no automatic expiry is authorized. Full License Center/subscription enforcement is not Phase 2 work. The Progress Audit explicitly says this roadmap update does not claim the release-control service/updater is implemented.

### 3.6 Legacy Checkpoint Level 1

Phase 2 includes a focused Legacy Architectural Impact Review of already-known legacy requirements and workflows. It maps them to E1–E7, Document Core/schema, Persistence/E6 lifecycle, Page Flow, PDF/Print, validation, integration and tests; identifies architecture impact, gaps, risks and required accommodations; and records dispositions. It is not a fresh exhaustive legacy parity audit and does not implement legacy features.

### 3.7 Teacher-feature architecture preparation

Phase 2 prepares, but does not implement, these three features:

1. **Image editing inside a question:** explicit image-edit mode, resize/reposition, confirm/exit, return to text mode, lock against accidental touch movement.
2. **Move/swap questions:** preserve complete question entities, mixed content, assets, child parts, options, marks and answer-key links; canonical renumbering and score synchronization.
3. **Character/text-span enlargement:** independent character/run sizing with Arabic RTL/BiDi, wrapping, mixed content, save/reopen and PDF fidelity.

Their implementation is early Phase 3 after the relevant E1/E2/E6/E7 contracts stabilize.

### 3.8 YouTube Source 01 architectural preparation

Eight capabilities must receive Phase 2 architecture/feasibility, ownership, contracts, integration, persistence/restore, offline, output and acceptance preparation, without user-facing implementation in Phase 2:

1. Question Builder (E7/shared).
2. RTL Math Editor (E3).
3. Matrix Generator (E3).
4. Chemistry Editor (E5).
5. Geometry Canvas (E4 coordinated with E1).
6. Multi-Version Exams (E7/shared model).
7. Header & Layout (E1/E7; protected template).
8. A4 PDF Export & Print (shared system).

### 3.9 Mandatory E3/E5 technology gates

- E3 and E5 must each complete a bounded technology/renderer feasibility gate before Phase 2 closes.
- WebView is restricted to E3 and E5; this is a boundary, not a requirement to adopt WebView in both.
- E5 current candidates include the incumbent flutter_math_fork baseline, val_latex_flutter/val_latex and flutter_tex Math2SVG separately from its WebView TeXView path. A native candidate meeting the approved corpus can close the E5 evaluation with WebView not required.
- The 2026-11-30 E5 addendum supersedes the earlier JSME suggestion for current release one. JSME belongs only to a separately approved molecular-structure extension.
- Required evidence includes shared corpus coverage, offline operation, source round-trip, Android debug/release behavior, recovery, measurable output, PDF fidelity, dependency/license/SDK review, performance, memory and APK impact.
- No candidate is selected or adopted merely by being listed.

### 3.10 Future compatibility foundations

The 2026-12-02 Future Compatibility Matrix records Phase 2 foundations for:
- Stable owner-issued identity independent of visible order, coordinates, array index, filenames and transient UI.
- Versioned owner-specific payloads and non-destructive migration.
- Narrow extension seams, not a speculative universal plugin framework.
- Canonical authored source separated from layout, fragments, renderer output, viewport and caches.
- Ownership-preserving mutation through Core/Command & History/Persistence boundaries.
- AssetId indirection, managed asset integrity and recovery.
- Offline/user-data continuity independent of subscription/network.
- Deterministic output from stable accepted source, not editor viewport screenshots.

The matrix is an initial architecture-compatibility assessment, not production implementation, schema/API approval or a closure of any shared system.

### 3.11 Phase 2 closure gates

The Phase 2 Progress Audit §5 checklist (lines 126–140) requires closure evidence for:
- All seven engine and PDF/Print responsibility boundaries.
- Canonical document model and page-coordinate contract.
- Cross-engine dependencies and mutation/command contracts.
- Storage, backup/restore, offline recovery, migrations and stable IDs.
- Technology decisions, alternatives, SDK/version and licensing.
- Arabic RTL, text shaping, fonts, math, chemistry, geometry, assets and question composition corpora.
- PDF/Print renderer independent of editor viewport/widget capture.
- Evidence classification distinguishing authored tests, executed tests, manual/device evidence and unverified claims.
- Legacy compatibility/migration approach.
- Performance/memory/APK and failure-recovery risks.
- Final dependency/implementation order, acceptance criteria and deferred features.
- Reviewed and committed Phase 2 completion document.

The 2026-11-24 owner-approved baseline adds mandatory minimum E1 acceptance, all applicable phase exit gates and owner acceptance. Remote Release & Update Gate is separately required before public APK distribution.

## 4. Phase 3 — existing scope

### 4.1 Entry and opening rule

The current Build Phase 3 roadmap identifies itself as a single CLOSED planning document. Phase 3 may open only after Phase 2 closure and required exit gates, and after the Project Owner explicitly opens Phase 3. Phase 2.5 is abolished. There is no standalone Monetization-Ready Architecture checkpoint as a Phase 3 entry gate. The free pilot and paid-launch/commercial-readiness decisions remain separate.

### 4.2 Engine and shared-system production scope inherited from the approved Phase 2 baseline

- Complete the remaining production E1 scope beyond the accepted Phase 2 minimum.
- Complete production implementations of E2–E7; the Phase 2 owner-approved baseline explicitly assigns their full production implementation to Phase 3.
- Complete the production behavior, integration, recovery and evidence obligations for the five shared systems and PDF & Print under their approved ownership and technical gates.

**Traceability limitation:** the current Build Phase 3 roadmap (latest path commit 2026-12-02) does not enumerate these E1–E7 and five-system production responsibilities as distinct engine/system workstreams. Their scope is present in the owner-approved Phase 2 baseline, Method D allocation, functional audit register and shared-system carry-forward register. The cross-reference into explicit Phase 3 execution packages remains to be completed; omission from the Phase 3 document is not treated as an owner-approved exclusion.

### 4.3 Legacy Checkpoint Level 2 — functional parity and teacher acceptance

This is the separate legacy compatibility checkpoint, not Engine Functional L2 or Shared-System Engineering L2. Phase 3 must refresh the feature-level legacy inventory as needed, implement required behavior or approved equivalents, preserve content/formatting/relationships/assets/data, compare workflows feature-by-feature, and maintain traceability from legacy evidence through architectural review to implementation/tests/acceptance. Acceptance includes relevant save/reopen, persistence, assets, pagination, preview/PDF/print, integration, regression and handset evidence. A visible button or authored contract is not parity.

### 4.4 Three teacher-requested implementation packages

1. Image editing inside a question.
2. Move/swap complete questions while preserving content, assets, relationships, marks and numbering.
3. Independent enlargement of a character/text span while preserving RTL/BiDi, wrapping and persistence.

These are early Phase 3 packages after responsible contracts stabilize; each requires explicit acceptance evidence.

### 4.5 YouTube Source 01 — eight implementation packages

The eight Phase 3 capabilities are Question Builder, RTL Math Editor, Matrix Generator, Chemistry Editor, Geometry Canvas, Multi-Version Exams, Header & Layout, and A4 PDF Export & Print. Each needs owner, dependencies, acceptance criteria and evidence. The approved E5 C1–C4/F1–F4 redesign controls current chemistry release-one scope; molecular structures/apparatus/advanced quantitative chemistry remain separately governed candidates, not current E5 dependencies.

### 4.6 YouTube Source 02 — table and matching-question workflows

The current Build roadmap adds:
- Editable table object with row/column creation and operations, cell editing with confirm/cancel, formatting, spacing, placement, preview and RTL/save/reopen/output fidelity.
- Explicit selected-column operations: insert before, delete, copy as structured data, replace from structured clipboard, preserve row/cell alignment and validate empty/invalid clipboard behavior.
- Matching-question workflow, add-row and relative content/object placement where verified.
- Numeric aggregation only where its behavior is confirmed; ambiguous behavior remains unimplemented.
- Universal edit-entry rule: tap selects; a pencil/edit affordance is shown; pressing it explicitly enters edit mode. Apply consistently across supported question types.

### 4.6.1 Test/Exam creation workflow and project lifecycle — supersession correction

The Phase 3 roadmap §10.3 (lines 141–144) still says the first creation screen requires only a PDF filename. That is HISTORICAL / SUPERSEDED by the owner-confirmed Unified Functional Audit Register §10.1 (2026-11-30, lines 3930–3974) and inventory INV-NEW-097.

The current owner-confirmed flow is:
- Create Exam presents two document types: Test and Exam.
- Test collects grade, grade-filtered subject, month and year.
- Exam collects grade, grade-filtered subject, semester and academic year.
- A unique valid display name is required before creation; grade, subject and period are stored as independent metadata.
- Each Test/Exam has a reopenable editable project; exported PDF is a separate deliverable and must not be conflated with the project.
- Deleted-project retention and user-directed permanent deletion, plus independent retention of exported PDFs, are also recorded in Unified Register §10.1.

The current Build Issue #26 says the initial release grades are basic 1–9 only, while Unified Register §10.1.2 says the catalog spans first primary through third secondary. The frozen baseline code uses grades 1–9. No explicit approval for narrowing the owner-confirmed catalog was found in retrieved prior user context; preserve this as PENDING DECISION rather than silently superseding §10.1.

### 4.7 YouTube Source 03 — common editor controls and page workflow

The current Build roadmap includes:
- Add a new independent question versus adding an element to the current question.
- Long-press/relative insertion and explicit edit confirmation.
- PDF viewing/page selection, external open, print and system share.
- Share exam to supported targets.
- Display scale distinct from document/page dimensions; editor zoom and in-app preview.
- Predefined and blank backgrounds.
- Page navigation by controls and swipe.
- Page settings (header, question box, seat number, frame/decorations/ruling) applied across all pages.
- Header editing within the verified reference fields.
All behaviors require save/reopen, output and workflow acceptance; undocumented icons do not create requirements.

### 4.8 GRADING_AND_MULTI_PAGE_TOTAL / Issue #22 — separately controlled package

This package is explicitly held for the first upcoming handset build; the owner will notify when its timing arrives. It must not be scheduled or implemented before that trigger.

The current owner-approved 12-item matrix (2026-11-26) governs the score-grid behavior. It requires one grade input per actual logical question, stable Question ID/questionGroupId association, dynamic numbering/page distribution, whole-exam aggregation from current question IDs, persistence/migration and preservation of protected template geometry. It expressly prohibits sacrificing or replacing a real question slot for a total label.

The matrix and its evidence are on fix/e1-grade-grid-12-requirements. PR #2 is OPEN, DRAFT and UNMERGED. Runs 45810285576, 45815007921 and 45819757231 were independently verified as completed-success on their recorded exact commits; they are not represented here as runs on the current PR head unless the head SHA matches. The matrix records the 12 acceptance items closed on that branch, but that does not establish merge, current-main integration, handset acceptance or physical print acceptance. The legacy Issue #22 body and Phase 2/Phase 3 roadmap clauses still contain older Q14/Q21 replacement wording; see §5.

### 4.9 License Center and commercialization

The current Build Phase 3 roadmap places the full mobile-first Arabic RTL administration dashboard and License Center in Phase 3 during the free public pilot, alongside legacy parity and teacher acceptance. Scope includes Trial/Base/Pro entitlements, admin/user/device/code management, Flutter integration, signed certificates, device limits/transfers, security, audit, backup/recovery and operational acceptance.

The free public pilot is full-editing and requires no activation code or subscription. Paid activation remains blocked until commercial-readiness acceptance and explicit owner authorization. The older 7–10 working-day MVP estimate is withdrawn; readiness, not a fixed deadline, governs paid launch.

### 4.10 Cross-package acceptance

Each package must prove applicable ownership/dependencies, content/format/relationship/asset integrity, save/reopen, offline/recovery, pagination, preview/PDF/print fidelity, cross-engine integration, regression and handset confirmation. CI success alone is not full product acceptance.

## 5. Conflicts, supersession and source gaps

| ID | Earlier / conflicting wording | Controlling later source and disposition | Residual action |
|---|---|---|---|
| C-01 | Phase 2.5 and/or standalone Monetization-Ready checkpoint appear in older Phase 2/Phase 3 and Legacy documents. | Build Phase 3 roadmap §8; Phase 2 Progress Audit owner update 2026-11-24; inventory Round 35: Phase 2.5 abolished; no standalone checkpoint. | Keep old Legacy documents historical; do not revive the gate. |
| C-02 | Phase 3 License Center text retains a 7–10 working-day dashboard target. | Phase 2 Progress Audit owner decision 2026-11-24 withdraws the estimate; readiness governs. | Current Phase 3 text still contains the stale estimate; later document reconciliation needed, no edit made here. |
| C-03 | Phase 2 schedule and current Phase 3 §6 / Issue #22 say Q14/Q21 is replaced by total area. | Owner-approved 2026-11-26 GRADE_GRID_12_ACCEPTANCE_MATRIX says no actual question may be displaced; PR #2 branch evidence reflects the later rule. | Treat old Q14/Q21 wording as superseded for current grade-grid behavior; current roadmap/Issue #22 source text remains stale and needs later owner-directed reconciliation. |
| C-04 | Early E5 text names JSME and implies WebView candidate for release one. | 2026-11-30 E5 schedule addendum and current E5 C1–C4 scope exclude JSME from release one; WebView is optional if native renderer passes. | No package selection or WebView adoption inferred. |
| C-05 | Legacy Checkpoint Level 1/2 and engine/shared-system L1/L2/L3 use similar names. | Three-Level Audit Plan §§16–19 and §28 separate three taxonomies. | Always qualify the taxonomy; do not map legacy checkpoint Level 2 to Engine Functional L2. |
| C-06 | Comprehensive Inventory §9 says Phase 2 = L1+L2 and Phase 3 = L3. | Three-Level Audit Plan §§16.3, 18.3 and 28.3 says phase mapping is a separate axis: E1 minimum implementation in Phase 2; E2–E7 research/contracts/PoCs in Phase 2 and full production in Phase 3. | Inventory §9 wording is stale/overbroad; do not use it to move work between phases. |
| C-07 | Phase 2 Progress Audit latest note says the three-level audit was OPEN and next action was Round 2. | Three-Level Audit Plan latest update (2026-12-02 16:42) closes R7B and the audit/planning deliverable with named reservations. | Progress Audit status pointer is stale; Phase 2 itself remains OPEN. |
| C-08 | Legacy Phase 3 roadmap enumerates broad E1–E7/shared/PDF workstreams and requires Phase 2.5. | Current Build Phase 3 roadmap is the canonical planning document; its own scope description is narrower and Phase 2.5 is abolished. The owner-approved Phase 2 baseline still assigns full E2–E7 production work to Phase 3. | Explicit crosswalk of engine/system production scope into future Phase 3 work packages remains a traceability gap; old Legacy roadmap is not current authority. |
| C-09 | Phase 3 roadmap §10.3 says the first creation screen requires only a PDF filename. | Owner-confirmed Unified Functional Audit Register §10.1 (2026-11-30) specifies Test/Exam → grade → grade-filtered subject → period → unique name, with editable project and PDF as separate deliverables; inventory INV-NEW-097 marks filename-only as HISTORICAL / SUPERSEDED. | Use §10.1 as the current creation-flow requirement; Phase 3 §10.3 remains stale and needs later source reconciliation. |
| C-10 | Build Issue #26 and frozen-baseline code limit the grade catalog to basic 1–9; Unified Register §10.1.2 specifies first primary through third secondary. | Build Issue #26 is owner-authored (Xhdkxnnd), OPEN, last updated 2026-12-05, with no comments; frozen branch code uses grades 1–9. Retrieved prior user context did not locate explicit approval for narrowing §10.1. | PENDING DECISION: do not silently replace §10.1's grade catalog. Keep the discrepancy visible for owner resolution. |
| C-11 | Two repositories have an Issue #26 with different purposes: the Legacy Issue #26 is the Phase 2/3 Gate A–D tracker; Build Issue #26 is the question-editor/home-layout and Test/Exam creation task. | Both issues were fetched live on 2026-12-24; both are OPEN and have zero comments. | Keep issue identities/repositories distinct. The Legacy tracker is a historical gate checklist; the Build UI task is a supplementary current-scope candidate, not the Legacy roadmap gate. |

## 6. Evidence-based implementation status snapshot

The following statuses are based on the latest inspected documentation/source-audit evidence, not a fresh full code audit at the current branch head. The seven-engine and five-system source findings below are dated 2026-11-30 in PHASE-2_ROADMAP_PROGRESS_AUDIT.md §§4–5 and the unified audit register. They must be refreshed before any execution plan treats them as current-head facts.

| Work area | Methodology implementation state | Evidence and limitation |
|---|---|---|
| E1 Page & Canvas | Partially Implemented | The 2026-11-30 audit describes the production baseline as a basic A4 scene/page navigation. A separate feature/e1-minimum-core branch implements the bounded camera/selection/move/resize core and has exact-head Run #34 success, but remains isolated/unmerged and lacks the handoff's PDF and physical Android acceptance. Do not conflate branch implementation with production integration. |
| E2 Text | Partially Implemented | Plain-text RTL question editing and whole-question styles observed; canonical paragraphs/runs, inline formatting and semantic PDF parity absent/not established. |
| E3 Mathematics & Matrix | Partially Implemented | Standalone TeX/matrix tools and generic render branches exist; main editor authoring integration not evidenced. |
| E4 Geometry | Partially Implemented | Standalone basic-shape drawing/limited renderer exists; integrated semantic construction, measurement and constraints not evidenced. |
| E5 Chemistry | Partially Implemented | Limited standalone equation tool/basic display branch; approved integrated C1–C4 lifecycle not evidenced. Specification audit closure is not implementation closure. |
| E6 Assets | Requires Correction or Completion | Production source audit records path-based references and absence of the approved stable-ID asset lifecycle; the production migration/lifecycle remains open. |
| E7 Exam & Question | Partially Implemented | Generic elements and partial grouping exist; approved typed question/content model, image composition, marks and numbering engines not implemented in the inspected source snapshot. |
| Document Core | Requires Correction or Completion | Generic serializable model exists; sole candidate admission authority, typed invariants and no-bypass producer integration not evidenced; L1/L2 NOT MET. |
| Command & History | Not Implemented | No shared production command gateway, reversible mutation model or complete Undo/Redo lifecycle evidenced in the inspected source tree; PHASE HOLD remains. |
| Persistence | Partially Implemented | SQLite CRUD and narrow v1→v2 migration exist; accepted-state/asset atomicity, revision/CAS and recovery are not established. |
| Page Flow | Partially Implemented | Fixed question reflow exists, with one segment per question and an inspected three-page cap; approved fragmentation/continuation/reflow contracts remain open. |
| PDF & Print | Partially Implemented | Raster PDF export and print hand-off exist; canonical semantic/vector renderer, stable snapshot binding and physical print acceptance are not established. |
| E1 minimum-core implementation candidate | Implemented but Unverified (isolated branch) | Contract blob 47db6d70f0b6a189b9fd30cee94b4138403ac159; handoff blob 1f195e8cee0761474b9b464de119825d08be98ef; branch feature/e1-minimum-core head fb91be3670de059308895f881663fa6d9fd0a69e; exact-head Run #34 / 45694447757 completed SUCCESS with Analyze, Test, Build APK and Upload APK steps successful. No PR exists; no artifact was listed by the current Actions artifacts API; physical Android/PDF acceptance and owner integration approval remain open. |\n| Minimum E1 Phase 2 acceptance | Requires Correction or Completion | The source audit is insufficient to prove the required exact-commit tests and Android gesture/device acceptance. |
| Remote Release & Update Gate | Not Implemented (per Phase 2 roadmap record) | The owner decision defines the gate; the same roadmap update explicitly does not claim a release-control service/updater implemented. Source implementation was not re-inspected in this extraction. |
| E3/E5 technology PoC gates | Requires Correction or Completion | Non-skippable gates are specified; the latest E5 schedule update still identifies the bounded evaluation as the next authorized activity. No current completion evidence was found in inspected roadmap sources. |
| Three-Level/cross-boundary audit plan | Completed and Sufficiently Verified (audit scope only) | R7B reports the audit/planning deliverable complete with named owner/technical reservations; it does not close Phase 2 or any system technically. |
| Five-system architecture reconciliation | Completed and Sufficiently Verified (bounded audit scope only) | Three-round architecture reconciliation and integration into the shared-system register are recorded; all five technical dispositions remain open/partial as stated. |
| Future Compatibility Matrix | Partially Implemented | Initial consolidated matrix authored; owner review, detailed requirement traceability and contract details remain open. |
| Grade-grid 12-item package | Implemented but Unverified (branch-only) | Exact-head CI runs passed and the branch matrix records all 12 items closed; PR #2 remains open/draft/unmerged, no current-main integration or handset/physical-print acceptance. |
| Test/Exam creation flow and project lifecycle | Partially Implemented | Frozen baseline branch feature/purple-template-programmatic at 217a9cb contains Test/Exam selection, grade-filtered subject, month/semester/year and structured documentType/period metadata in exam_home_page.dart (blob 96ac3d113b2e975f2dd6fcf071e13aff91fab50d, lines 73–100 and 257–465). Exact-head Run #1967 / 49396762311 completed successfully. This does not prove the complete §10.1 lifecycle (30-day Deleted retention, permanent deletion, independent PDF retention), and the code's 1–9 grade list conflicts with §10.1's first-primary-through-third-secondary catalog. Build Issue #26 last lists phone verification as pending; no newer phone evidence is recorded in its comments. |\n| Three teacher features | Not Implemented | Phase 2 architecture preparation is assigned; Phase 3 is still closed and no production implementation evidence was found in inspected sources. |
| YouTube Source 01/02/03 packages | Not Implemented | Phase 3 planning only; no Phase 3 opening or implementation acceptance evidence. |
| License Center | Not Implemented | Assigned to Phase 3/free-pilot work; Phase 3 remains closed and no implementation evidence is claimed in the roadmap sources. |
| Legacy Level 2 parity | Not Implemented | This is Phase 3 functional implementation/acceptance; no complete parity evidence is claimed by the inspected current roadmap. |

## 7. Completeness limitations and remaining Stage C work

1. The Comprehensive Decision & Feature Inventory remains OPEN. Its latest recorded Round 55 (2026-12-03) reports 322 INV records, 294 SRC identifiers and 85% overall source/inventory progress; R0/R1/R2 remain IN PROGRESS and R3–R9 remain PARTIAL. The inventory's older §7.2 and §10 summary counts (318 INV / 249 SRC and 318 INV / 211 SRC) are stale relative to the later Round 55 totals.
2. The inventory explicitly requires both repositories, branch/tree/source evidence, issue/PR history and source-omission reconciliation. Round 55 is not a completeness verdict; Round 56 and later cross-repository/source coverage work remain outstanding.
3. The current Phase 2 and Phase 3 roadmap documents have not been updated since 2026-11-30 / 2026-12-02. They predate the user's later 2026-12-15 direction: exams have started, the target is the first real tests in semester 2 (not a preliminary-version framing), and the immediate work order is UI first, then return to the seven engines and five shared systems. This is recorded as a current owner sequencing/target constraint only; this extraction does not silently translate it into a new formal Phase 2/Phase 3 allocation or approve Phase 4.
4. The engine/shared-system implementation states are based on the 2026-11-30 source-audit snapshot, not a fresh full source audit at the 2026-12-23 branch head. A current-head evidence refresh is still required before declaring implementation status final.
5. The explicit Phase 3 work-package crosswalk for full E1–E7 and the five shared systems remains incomplete, as described in §4.2.
6. The stale grade-grid clauses in the current Build Phase 2 schedule, current Build Phase 3 roadmap and Legacy Issue #22 require later owner-directed source reconciliation; no source file was edited in this stage.
7. The Phase 2 Progress Audit's stale "three-level audit open" pointer needs a later documentation reconciliation against the completed Three-Level Audit Plan. This does not change the still-OPEN Phase 2 gate.

## 8. Current Stage C disposition

**Stage C remains IN PROGRESS.** The currently identified Build Phase 2/Phase 3 roadmap documents have been read and their major scope families, gates, owner decisions, constraints, supersessions and known implementation evidence have been extracted.

The Stage C gate is not yet met because the cumulative dual-repository inventory is still open, its final source/branch/issue/PR omission sweep is incomplete, current-head implementation evidence has not been refreshed, and the explicit engine/shared-system Phase 3 execution crosswalk remains a carry-forward.

No Stage D work has started. No roadmap was built, no final phase distribution was produced, and no code, test, CI, build, APK, device, schema, API, migration, merge or production change was performed.


## 9. Round 010 addendum — current branch census and unapproved V0.3 roadmap candidate (2026-12-24)

### 9.1 Current branch census

- Build repository branch API returned 101 branches (100 on page 1 and 1 on page 2).
- Legacy repository branch API returned 35 branches.
- The Comprehensive Inventory's latest Round 55 (2026-12-03) did not complete a new full Build branch census; it reviewed selected branch families and reports R0/R1/R2/R3–R9 still open/partial. Its earlier bounded branch census figures must not be represented as a current exhaustive census.
- This is a source-coverage gap, not evidence that every one of the 101 Build branches contains new Phase 2/3 scope. A branch-specific scope-bearing review remains necessary to identify relevant deltas and avoid counting duplicated historical branches as new requirements.

### 9.2 Additional unapproved comprehensive roadmap candidate

A separate draft exists on Build branch docs/noon-dependency-priority-matrix-v0.3:

- File: docs/architecture/NOON_PHASE_2_TO_4_COMPREHENSIVE_EXECUTION_ROADMAP.md
- Blob SHA: cfbdb81fb72c0b5fad41e24df8d9c7a1ba39edb5
- Branch head/commit: d55eb7ce03ce9c3b69510792cc3bd91ed30f81a7, dated 2026-12-24 17:34 UTC.
- Explicit header state: cumulative draft V0.3, NOT APPROVED.
- It proposes a comprehensive Phase 2–4 priority/vertical-slice roadmap and explicitly says it does not treat historical Phase 2/3 allocation as binding. It is therefore a relevant proposal to compare, not a governing roadmap or approved phase allocation.

The draft contains statements that conflict with current controlling records and must not be silently adopted:

1. Draft §6.2 says Legacy Feature Parity is cancelled, with no Level 1/Level 2 parity gates. The current Build Phase 3 roadmap on phase-2-engine-map explicitly retains Legacy Checkpoint Level 2 functional implementation/parity/teacher acceptance. No approval evidence was established in this extraction to supersede that current roadmap decision. Treat the draft statement as UNAPPROVED / CONFLICTING until the Project Owner decides.
2. Draft §1.1 pins V5 to review/restore-concurrency-policy-final-review with a different commit/blob from the user-designated V5 source already fixed in this preparation (fix/v5-master-architecture-review; blob cabce9176060b4799c65f2238844fc544d2251cb). This preparation continues to use the user-designated source. The alternate pin is not adopted or re-reviewed here.
3. Draft §9 still contains V4.9 pending-approval language despite its header/ Round 30 adopting V5 as current architecture. That internal draft inconsistency does not alter the user's explicit V5 approval or its historical-wording instruction.
4. Draft §6.2/§7 and §12 also propose removing legacy parity, assigning Phase 4 integration and limiting future source review. None of those proposals is approved by the draft's own status; Phase 4 is not authorized by this preparation.
5. Draft §12's instruction against additional repository/branch inventory is not binding on the approved A–J methodology or the current Stage C completeness requirement.

The draft's proposed vertical slices VS-01/VS-02 and its priority order remain draft material only. They are not copied into the approved Phase 2/Phase 3 scope as decisions, and no new implementation sequence is adopted.

### 9.3 Phase 3 roadmap variants found across branches

| Branch | Phase 3 roadmap blob | Observed status / distinction |
|---|---|---|
| phase-2-engine-map | 2a0729819c912e8411d0473b2c5a0de59b67e438 | Current Build roadmap; 236 lines; Phase 2.5 abolished; no standalone monetization checkpoint; consolidates Legacy Level 2, teacher features and YouTube Source 01, with Source 02/03 and License Center additions. |
| g3-closeout-work-2026-12-01; exception/document-core-g3-unblock-2026-12-02 | f780fa2a2b4250653e2c7bfd6b74eda3b85aba62 | 236-line earlier variant; still requires Phase 2.5 and a Monetization-Ready checkpoint. Historical/superseded gate text. |
| feature/purple-template-programmatic; release/initial-exam-ready-2026-12-03 | 53bedbf6406302a4fa174cde322acffeb730f389 | 283-line earlier roadmap with explicit E1–E7, shared-system and PDF/Print workstreams; also retains Phase 2.5/monetization entry gates. Historical source, not the current canonical Build roadmap. |

The older 283-line variant demonstrates that detailed E1–E7/shared-system/PDF workstreams existed in historical Phase 3 planning. The current canonical Build roadmap does not enumerate those same workstreams explicitly, while the approved Phase 2 baseline still assigns full E2–E7 production implementation to Phase 3. This strengthens the explicit execution-crosswalk gap already recorded in §4.2; it does not justify restoring the old workstream text or silently expanding the current Phase 3 document.

### 9.4 Current disposition after Round 010

- The unapproved V0.3 comprehensive roadmap is a candidate proposal only; it does not supersede the two governing references, the current Build Phase 2/Phase 3 source records, the approved methodology or the user's current instructions.
- The Legacy Feature Parity cancellation claim is an unresolved owner-level scope conflict between the unapproved draft and the current Build Phase 3 roadmap.
- The Phase 3 engine/shared-system execution crosswalk remains a traceability gap.
- Current branch census/source coverage remains incomplete. Stage C remains IN PROGRESS; no Phase D work is authorized.


## 10. Exact source-location index for extracted Phase 2/Phase 3 items

The section and line ranges below are the precise source locations used for the extraction. They are supplied so each scope family can be traced without relying on file titles alone.

| Extracted item / decision family | Exact source location |
|---|---|
| Phase 2 current schedule: YouTube preparation, E3/E5 WebView boundary, teacher features, multi-page total, Level 1/Level 2, grade-grid package | PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md §§ opening update–canonical package, lines 3–121 |
| YouTube Source 01 Phase 2 preparation and E3/E5 technology gate | PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md update 2026-11-22, lines 122–146 |
| E5 C1–C4/F1–F4 release-one scope, JSME disposition and technology-gate evidence | PHASE-2_IMPLEMENTATION_SCHEDULE_AND_GATES.md E5 redesign addendum, lines 147–205 |
| Phase 2 status, seven-engine scope, shared-system audit track and corrected working sequence | PHASE-2_ROADMAP_PROGRESS_AUDIT.md §§1–4, lines 1–77 |
| Legacy Checkpoint Level 1 and three teacher-feature architecture preparation | PHASE-2_ROADMAP_PROGRESS_AUDIT.md update 2026-11-22, lines 78–98 |
| GRADING_AND_MULTI_PAGE_TOTAL handset-build trigger | PHASE-2_ROADMAP_PROGRESS_AUDIT.md line 99 and Phase 2 schedule §§4–5, lines 30–40, 71–102 |
| Phase 2 YouTube Source 01 preparation and WebView gate | PHASE-2_ROADMAP_PROGRESS_AUDIT.md lines 104–125 |
| Phase 2 closure checklist and resume point | PHASE-2_ROADMAP_PROGRESS_AUDIT.md §§5–6, lines 126–151 |
| Owner-approved Phase 2 baseline, minimum E1, E2–E7 Phase 3 assignment, change control and closure/release separation | PHASE-2_ROADMAP_PROGRESS_AUDIT.md owner-approved baseline, lines 352–409 |
| Remote Release & Update Gate and free public pilot decision | PHASE-2_ROADMAP_PROGRESS_AUDIT.md owner decision, lines 336–351 |
| Engine and shared-system source-audit status snapshots | PHASE-2_ROADMAP_PROGRESS_AUDIT.md lines 471–585 |
| Document Core owner decision, eight-round closure result and open blockers | PHASE-2_ROADMAP_PROGRESS_AUDIT.md lines 569–685 |
| Five-system architecture reconciliation, technical dispositions and register integration | PHASE-2_ROADMAP_PROGRESS_AUDIT.md lines 686–726 |
| Future Expansion Without Core Rebuild and future-compatibility scope controls | PHASE-2_ROADMAP_PROGRESS_AUDIT.md lines 727–761; PHASE-2_FUTURE_COMPATIBILITY_MATRIX_E1-E7.md §§1–9, lines 1–419 |
| Phase 3 opening rule, Legacy Checkpoint Level 2, teacher features, Source 01, WebView/E5 scope, protected template, acceptance, deferrals | PHASE-3_EXECUTION_ROADMAP.md §§1–9, lines 1–114 |
| YouTube Source 02 table/editor, edit-pencil confirmation, matching questions and Source 03 common controls/page workflow | PHASE-3_EXECUTION_ROADMAP.md §§10.1–10.7, lines 115–196 |
| License Center, dashboard, commercialization and paid-launch acceptance | PHASE-3_EXECUTION_ROADMAP.md §11, lines 197–236 |
| Owner-confirmed Test/Exam workflow and project lifecycle, including filename-only supersession: PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md §10.1, lines 3930–3974; current code snapshot: feature/purple-template-programmatic/lib/features/exams/exam_home_page.dart lines 73–100 and 257–465; branch head 217a9cb4169d6d64522e8ecfdbcd16417408a039; Run #1967 / 49396762311. |
| Method D, three separate taxonomies, owner-approved Phase 2/Phase 3 mapping, engine/shared-system allocation and final audit/planning closure | PHASE-2_THREE_LEVEL_AND_CROSS_BOUNDARY_AUDIT_PLAN.md §§16–19 and §28, lines 425–636 and 1066–1118; final R7B, lines 1440–1519 |
| Comprehensive inventory purpose, status vocabulary, dual-repository coverage, 322 INV / 294 SRC latest totals, open R0–R9 workstreams | PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md §§1–11, lines 1–248; Round 55, lines 3993–4111 |
| 12-item owner-approved grade-grid acceptance matrix and exact CI/acceptance chronology | GRADE_GRID_12_ACCEPTANCE_MATRIX.md §§1–12, lines 1–321; PR #2 and exact run records independently checked |
| Historical Phase 3 full E1–E7/shared/PDF workstreams and old Phase 2.5 entry gates | Legacy PHASE-3_EXECUTION_ROADMAP.md, lines 1–283; Legacy PHASE-2_5_SCOPE_AND_EXIT_GATE.md, lines 1–141 |
| Unapproved V0.3 comprehensive roadmap candidate and its Legacy Feature Parity cancellation statement | NOON_PHASE_2_TO_4_COMPREHENSIVE_EXECUTION_ROADMAP.md §§1–10, lines 1–288; continuous controls/state, lines 446–475; Round 30, lines 2600–2660 |

**Location-control note:** the source ranges above identify the exact scope sections; the detailed owner/technical acceptance matrices remain in their specialist records and are not duplicated here. This index does not promote historical or unapproved documents to governing authority.


## 11. Round 012 addendum — Legacy Feature Parity approval-status check (2026-12-24)

The apparent conflict between the current Build Phase 3 roadmap (which retains Legacy Checkpoint Level 2 parity/teacher acceptance) and the unapproved V0.3 draft (which says Legacy Feature Parity is cancelled) was checked against available prior user-conversation context.

- No explicit Project Owner approval to cancel Legacy Feature Parity was found in the retrieved prior context.
- The retrieved prior context identifies the 2026-12-14 approval as a Route Snapshotting rollback/production-fix decision, not a Phase 3 or Legacy Feature Parity scope decision.
- Therefore the V0.3 cancellation statement remains unapproved and does not supersede the current Build Phase 3 roadmap. Legacy Checkpoint Level 2 remains in the extracted current Phase 3 scope unless the Project Owner explicitly changes it.
- This is a bounded retrieval result, not proof that no such decision could exist anywhere outside the retrieved context. If the Project Owner later supplies an explicit contrary decision, record its exact date and wording before changing the scope status.


## 12. Round 013 addendum — Phase 2 closure and shared-system carry-forward corroboration (2026-12-24)

Two additional current-branch supporting records were inspected to ensure the Phase 2 closure boundary was not inferred solely from the roadmap progress audit:

1. **PHASE-2_FINAL_CLOSURE_REVIEW.md** — blob SHA 920c3f188407ae650f25d08bd9207f04c66d465f; 325 lines. Its §9 (lines 154–170) lists the remaining Phase 2 closure gates; §10 (lines 171–180) states Phase 2 NOT CLOSED and Phase 3 NOT STARTED / DEFERRED. Its 2026-11-24 amendment (lines 291–325) repeats the Remote Release & Update Gate and the owner-approved Phase 2 baseline. This is a corroborating older closure review, not a replacement for the later 2026-12-02 progress-audit updates.
2. **PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md** — blob SHA 0354b730e442b56075f0b21278830640ce0f3e8a; 466 lines. Its §6 (lines 118–128) separates bounded audit closure from technical state; §13.4–13.7 (lines 404–465) records settled versus deferred decisions, CF-01…CF-12 and the explicit no-execution boundary. The five-system reconciliation is complete as a documentation-only architecture map, while the technical obligations remain open/partial.
3. **PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md** — blob SHA 65917a8e888276ba0915380629586b1e270ae9fa; 173 lines. Its §3 and §6 close G2 only for ownership/architecture review; implementation verification, Phase 2 closure and Phase 3 commencement remain excluded. This prevents G2 closure from being mistaken for full Phase 2 closure.

These records corroborate the Stage C extraction; they do not change the Phase 2/Phase 3 scope or technical status.

### 12.1 Added source locations

- Phase 2 final closure checklist and not-closed decision: PHASE-2_FINAL_CLOSURE_REVIEW.md §§9–10, lines 154–180; Remote Release & Update Gate and owner-approved Phase 2 amendment, lines 291–325.
- Five-system audit-versus-technical disposition and CF-01…CF-12: PHASE-2_FIVE_SHARED_SYSTEMS_ARCHITECTURE_RECONCILIATION.md §6, lines 118–128; §§13.4–13.7, lines 404–465.
- G2 ownership/architecture closure scope and explicit exclusions: PHASE-2_OWNERSHIP_AND_ARCHITECTURE_AUDIT_CLOSURE_RECORD.md §§3–6, lines 24–173.


## 13. Round 014 addendum — Test/Exam creation-flow supersession and Issue #26 identity (2026-12-24)

### 13.1 Supersession of the filename-only first screen

The current Phase 3 roadmap §10.3 (lines 141–144) still states that the first creation screen requires only a PDF filename. This is superseded by the owner-confirmed Unified Functional Audit Register §10.1 (2026-11-30, lines 3930–3974) and the cumulative inventory's INV-NEW-097. The current requirement is the structured Test/Exam workflow: Test = grade + grade-filtered subject + month/year; Exam = grade + grade-filtered subject + semester + academic year; a unique valid name is required before creation; editable project and PDF are separate deliverables. This is a source-document supersession, not a new scope proposal.

### 13.2 Frozen-baseline implementation evidence

- Production branch: feature/purple-template-programmatic, exact head 217a9cb4169d6d64522e8ecfdbcd16417408a039, commit date 2026-12-14 21:25:50 UTC.
- Source: lib/features/exams/exam_home_page.dart, blob SHA 96ac3d113b2e975f2dd6fcf071e13aff91fab50d.
- Relevant source locations: grade catalog lines 73–100; Test/Exam creation flow lines 257–465.
- The inspected source implements Test/Exam selection, grade/subject selection, month/semester and year, and structured documentType/testMonth/semester/academicYear fields. It generates a title and handles existing same-type/grade/subject documents through explicit rename/new/overwrite choices.
- Exact-head GitHub Actions Run #1967 (ID 49396762311) was fetched: completed, conclusion SUCCESS, head SHA exactly 217a9cb4169d6d64522e8ecfdbcd16417408a039.
- This supports **Partially Implemented**, not completed acceptance: the inspected flow does not itself establish the full §10.1 deleted-project retention/permanent-deletion/PDF-independent-retention lifecycle, and the current source's grade catalog is limited to basic grades 1–9.

### 13.3 Grade-range discrepancy remains unresolved

- Owner-confirmed Unified Register §10.1.2 says the built-in catalog covers first primary through third secondary and is extensible to post-secondary later.
- Build repository Issue #26 says the initial release includes basic grades 1–9 only. The issue is authored by Xhdkxnnd, OPEN, created 2026-12-03 and last updated 2026-12-05; it has no comments.
- The frozen baseline code's _subjectsByGrade catalog contains grades 1–9 only.
- Retrieved prior user-conversation context did not locate an explicit approval to narrow the §10.1 catalog to grades 1–9. The 2026-12-14 release-baseline instruction identified only restoration of home-page images and transfer of the current fix as the two missing items; it did not approve a grade-range change.

**Disposition:** keep the approved §10.1 grade range as the current controlling requirement and record the Build Issue #26/code scope as a pending discrepancy. Do not silently promote the issue or code behavior into a changed owner decision.

### 13.4 Two distinct Issue #26 records

- Legacy repository Xhdkxnnd/exam-editor-pro Issue #26: OPEN, last updated 2026-11-21, no comments; title “[ROADMAP GATE] Track mandatory editor features, WebView integrations, and PDF/print delivery”. It is the historical Gate A–D tracker described in INV-OLD-164. Its gate wording must be reconciled against current phase boundaries; it does not revive Phase 2.5 or override the current four-phase model.
- Build repository mmnmmn3232-stack/exam-editor-pro-build Issue #26: OPEN, last updated 2026-12-05, no comments; title “Fix question editor and home action layout”. It records UI layout and Test/Exam creation scope, and its body says CI and phone verification were pending at that update. The later exact-head Run #1967 passes CI; no phone result is recorded in the issue comments. This issue is a supplementary UI/source item, not the Legacy roadmap gate tracker.

### 13.5 Stage C effect

The old filename-only creation-screen clause is recorded as superseded; Test/Exam creation is recorded as partially implemented on the frozen baseline with exact source and CI evidence; complete lifecycle acceptance remains open. The grade-range conflict is PENDING DECISION. Both Issue #26 records remain distinct. No Stage D work has started.


## 14. Round 015 addendum — latest Phase 2/Phase 3-tagged inventory crosswalk (2026-12-24)

The current cumulative inventory was re-parsed by unique INV identifier, retaining the latest row occurrence for each identifier. It contains 322 unique INV IDs. Of those, 27 latest records explicitly retain a Phase 2/Phase 3 or P2/P3 scope reference. The table below preserves each record ID, exact latest row line and a short source excerpt. It is a traceability crosswalk, not a second source of authority; the complete record and source provenance remain in PHASE-2_3_COMPREHENSIVE_DECISION_FEATURE_INVENTORY.md (blob bd77d0f13f2d37a63444d23ced0c84528b096ec6).

| Inventory ID | Latest row line | Latest source excerpt |
|---|---:|---|
| INV-OLD-010 | 1721 | PARTIAL — coordinate model aligned; physical provenance still needs proof / INV-NEW-012/077; INV-OLD-149; P1/P2 / Page-space coordinates are independent of screen/canvas. The legacy 595×842 logical value is not by itself proof of physical A4 dimensions or a... |
| INV-OLD-012 | 1723 | MATCH — canonical page coordinate direction refined / INV-OLD-149; P1/P2; INV-NEW-012/077 / Top-left origin, +X right and +Y down are the current coordinate convention; future schema uses PDF points while v1 stays frozen. Screen/canvas transforms remain pre... |
| INV-OLD-035 | 1746 | PARTIAL — symbol library/search not separately specified / INV-NEW-082/083; INV-NEW-092 / E3 owns typed mathematical semantics and the Phase 3 RTL Math Editor package, but a curated symbol catalogue, localized search/indexing and insertion UX are not explic... |
| INV-OLD-041 | 1790 | MATCH — legacy parity obligation retained / INV-NEW-089/090/101; INV-OLD-161/162/163 / Phase 3 legacy parity remains a distinct workstream. Preserve behavior and data only after source-based review; do not treat reverse-engineered README claims or UI presen... |
| INV-OLD-054 | 1803 | PARTIAL — footer and continuation labels need a dedicated multi-page template trace / INV-OLD-147/148; INV-NEW-096/099/043 / Footer roles and the rule that continuation text appears on prior pages while success text appears on the final page are not fully c... |
| INV-OLD-062 | 1811 | PARTIAL — precision obligations are distributed, not yet one global acceptance contract / INV-OLD-149; P1/P2/P6; INV-NEW-012/086/088/112 / Coordinate conventions and E4 tolerance architecture are captured, but global page/template precision thresholds and o... |
| INV-OLD-082 | 1868 | MATCH — two distinct legacy-audit tracks retained / INV-NEW-004/089/090/101 / Phase 2 architectural-impact review and Phase 3 feature parity are separate. The current four-phase structure controls; do not revive Phase 2.5 or treat a closed planning audit as... |
| INV-OLD-086 | 1872 | MATCH — character/span enlargement / INV-NEW-080/091 / Same canonical feature as INV-OLD-023/029. It remains deferred to early Phase 3 after the relevant contracts stabilize; no duplicate feature or premature implementation is authorized. / |
| INV-OLD-091 | 1877 | MATCH — controlling Phase 2/Phase 3 implementation boundary / INV-NEW-004/076…101; INV-NEW-089/101 / Phase 2 includes a real bounded E1 minimum plus architecture/contracts/research for E2–E7; full production capabilities are Phase 3. The four-phase model an... |
| INV-OLD-104 | 1890 | MATCH — P2 future unit and frozen schema v1 / INV-OLD-149; INV-NEW-036/012 / Future explicitly versioned schema uses PDF points; legacy v1 remains frozen and no automatic migration is implied. This is the same P2 decision in INV-OLD-149. / |
| INV-OLD-105 | 1891 | MATCH — P3 non-destructive preservation invariant / INV-OLD-149/157/161; INV-NEW-036/045/051/112 / Legacy content must remain recoverable; migration and output must not silently flatten or destroy source. This duplicates the later P3 source record; keep pro... |
| INV-OLD-114 | 1900 | MATCH — eight Source 01 implementation packages / INV-NEW-092 / The eight packages remain Phase 3 implementation work, not Phase 2 implementation scope or proof of Phase 3 opening. Each requires owner, dependencies, acceptance and evidence. / |
| INV-OLD-115 | 1901 | MATCH — Level 2 legacy parity is Phase 3 / INV-NEW-090/089/101 / Preserve the traceable evidence → implementation/equivalent → acceptance path after Phase 2 entry gates. Do not repeat Level 1 unless new architecture evidence materially changes. / |
| INV-OLD-118 | 1904 | MATCH — License Center product model / INV-NEW-100/026/028 / Trial/Base/Pro and entitlement direction are captured as a Phase 3 product work package; do not convert it into a fixed-date paid launch or current Phase 2 implementation. / |
| INV-OLD-120 | 1906 | PARTIAL — zero-cost pilot is a target, not a guaranteed provisioned stack / INV-NEW-100 / Provider quotas, availability, free-tier changes and operational limits must be revalidated when Phase 3 is opened. Do not promise free infrastructure or treat the his... |
| INV-OLD-121 | 2285 | **MATCH — not a current-source gap** / ADR-002 in both repositories explicitly approves a permanent owner-controlled remote release/update path for every distributable Android release. Its minimum Remote Release & Update Gate is a Phase 2 hard prerequisite ... |
| INV-OLD-149 | 1973 | MATCH — consolidated P1/P2/P3 compatibility record / INV-OLD-012/103/104/105; INV-NEW-012/035/036/077 / P1 coordinate frame, P2 future PDF-point unit/frozen v1, and P3 non-destructive preservation are already captured by earlier source records. INV-OLD-149 ... |
| INV-OLD-151 | 1975 | PARTIAL — bounded question-kind inventory remains a candidate scope / INV-NEW-018/019/092/108 / The open-ended data-driven question library and Phase 3 Question Builder are current directions. Exact first-release question kinds, printable scope and coverage... |
| INV-OLD-154 | 1978 | PARTIAL — closure governance must be reconciled with the current phase/roadmap / INV-NEW-030/031/045; INV-OLD-091/164 / Twelve Phase 2 closure gates are distinct from a ten-step review-activity ledger. The exact current closure checklist and evidence links ... |
| INV-NEW-003 | 2030 | INV-OLD-082/115 / PARTIAL: the separation of Phase 2 architectural review and Phase 3 legacy parity is present; the explicit third taxonomy is a newer governance clarification. / |
| INV-NEW-089 | 2188 | INV-OLD-082/083/091/114/115/154 / MATCH: Phase 3 closed-planning, implementation/parity and teacher-workflow acceptance refine the old phase and roadmap boundaries. / |
| INV-NEW-091 | 2190 | INV-OLD-083…087/127/138 / MATCH: the three teacher-requested features have direct legacy lineage; current timing keeps contracts in Phase 2 and implementation in early Phase 3, while Issue #22 remains separately trigger-controlled. / |
| INV-NEW-092 | 2191 | INV-OLD-077/083/114/115 / MATCH: the eight Source 01 packages are later decomposed Phase 3 implementation packages from the old engine/teacher scope. / |
| INV-NEW-101 | 2200 | INV-OLD-082/091/115/154/164 / MATCH: Phase 3 remains closed until explicit owner opening and entry gates; roadmap/inventory work does not open implementation. / |
| INV-NEW-134 | 2903 | INV-OLD-045/048/121/122 / MATCH / REFINEMENT / The permanent remote release-control invariant and distinct free-pilot/paid-launch gates have direct lineage in ADR-002 and the legacy release-control decisions. Current owner-controlled HTTPS policy endpoint, ... |
| INV-OLD-165 | 2927 | INV-NEW-147/148; INV-NEW-098/132; SRC-OLD-067/073 and SRC-NEW-107/108 / MATCH AS A PROVENANCE DISTINCTION; NOT A TEMPLATE-IMPLEMENTATION MATCH / The legacy app's programmatic XML/Java layout and the current protected official PNG are different artifacts and... |
| INV-NEW-153 | 2858 | Dedicated E1 Workspace entry on the exam home page, preserving the fixed outer page and official paper template / OWNER-APPROVED PRODUCT REQUIREMENT 2026-11-26; implementation not started / E1, E7, E6, Document Core / SRC-NEW-111/112/113; related INV-NEW-07... |

### 14.1 Additional scope details carried forward from the latest records

The latest phase-tagged records expose several detailed requirements that must remain visible in later package mapping and must not be lost inside broad engine labels:

- **E1 coordinate/output contract:** page-space coordinates are independent of screen/canvas transforms; the legacy 595×842 logical value does not prove physical A4 dimensions; future explicitly versioned schema uses PDF points while legacy schema v1 remains frozen and no automatic migration is implied (INV-OLD-010/012/104/149).
- **E3 math authoring:** a curated symbol catalogue, localized search/indexing and insertion UX remain a traceable functional detail pending E3 acceptance-matrix confirmation (INV-OLD-035).
- **Multi-page template acceptance:** footer roles, page-specific continuation/success labels and exact placement/page-count acceptance need a dedicated template trace; global page/template precision thresholds and output measurement tolerances remain open (INV-OLD-054/062).
- **Question-kind coverage:** the data-driven question library and Phase 3 Question Builder remain current directions, but exact first-release question kinds, printable scope and coverage are not a final exhaustive list (INV-OLD-151).
- **Legacy parity evidence:** the historical multi-image question workflow from branch work/multi-image-questions is only a parity candidate; the branch is no longer in the current Legacy branch list and no physical handset/print acceptance is established (INV-OLD-138). Preserve the source-based parity method and non-destructive legacy-content invariant (INV-OLD-041/105/115/165).
- **Template provenance:** legacy programmatic XML/Java layout and the current protected official PNG are distinct artifacts and histories. Do not describe the current PNG as the legacy app's original full-page background (INV-OLD-165).
- **E1 product entry:** a dedicated E1 Workspace entry on the exam home page, preserving the fixed outer page and official paper template, is an owner-approved product requirement dated 2026-11-26; the inventory marks implementation not started (INV-NEW-153).
- **Release control:** ADR-002 establishes a permanent owner-controlled remote release/update path as a Phase 2 hard prerequisite before the first public APK; the refined current endpoint/version/integrity/install requirements are in INV-NEW-134 (INV-OLD-121/NEW-134).
- **Closure governance:** the twelve Phase 2 closure gates are distinct from a ten-step review-activity ledger; exact current evidence links must be reconciled against the current roadmap and the legacy Gate A–D tracker (INV-OLD-154/164).

The inventory's Phase 2/Phase 3 crosswalk therefore includes more than the top-level feature lists. These details remain carry-forwards for later package mapping and acceptance design; they do not authorize new implementation or phase redistribution.


## 15. Round 016 addendum — full Phase 2/Phase 3 inventory lineage crosswalk (2026-12-24)

A broader lineage pass was run across the full 322-record cumulative inventory. Unlike §14, which lists only latest rows that still explicitly contain Phase 2/Phase 3 wording, this appendix includes every unique INV ID whose history contains an explicit Phase 2/Phase 3 or P2/P3 reference. The latest row occurrence is retained to show its current reconciliation/disposition. This captures 101 inventory records; it does not mean all 101 remain independent work packages. Records marked MATCH, consolidated, superseded, candidate or historical are lineage/provenance entries and must not be double-counted.

| Inventory ID | First phase-tagged row | Latest row | Latest disposition excerpt |
|---|---:|---:|---|
| INV-OLD-010 | 1721 | 1721 | PARTIAL — coordinate model aligned; physical provenance still needs proof / INV-NEW-012/077; INV-OLD-149; P1/P2 / Page-space coordinates are independent of screen/canvas. The legacy 595×8... |
| INV-OLD-012 | 1723 | 1723 | MATCH — canonical page coordinate direction refined / INV-OLD-149; P1/P2; INV-NEW-012/077 / Top-left origin, +X right and +Y down are the current coordinate convention; future schema uses... |
| INV-OLD-035 | 1746 | 1746 | PARTIAL — symbol library/search not separately specified / INV-NEW-082/083; INV-NEW-092 / E3 owns typed mathematical semantics and the Phase 3 RTL Math Editor package, but a curated symbo... |
| INV-OLD-041 | 1790 | 1790 | MATCH — legacy parity obligation retained / INV-NEW-089/090/101; INV-OLD-161/162/163 / Phase 3 legacy parity remains a distinct workstream. Preserve behavior and data only after source-ba... |
| INV-OLD-054 | 1803 | 1803 | PARTIAL — footer and continuation labels need a dedicated multi-page template trace / INV-OLD-147/148; INV-NEW-096/099/043 / Footer roles and the rule that continuation text appears on pr... |
| INV-OLD-062 | 1811 | 1811 | PARTIAL — precision obligations are distributed, not yet one global acceptance contract / INV-OLD-149; P1/P2/P6; INV-NEW-012/086/088/112 / Coordinate conventions and E4 tolerance architec... |
| INV-OLD-077 | 646 | 1863 | MATCH — seven-engine capability/ownership map retained / INV-NEW-001/005/006/014/015/018/029/076…088 / The current owner-domain map and engine responsibility boundaries refine the old vis... |
| INV-OLD-078 | 647 | 1864 | MATCH — shared systems are first-class architectural owners / INV-NEW-002/006/007/029/033…045 / Core, CH, Persistence, Page Flow, PDF & Print and other shared foundations have explicit bo... |
| INV-OLD-079 | 648 | 1865 | MATCH — no eighth engine by default / INV-NEW-001/005/026/028 / The seven-engine architecture remains the approved baseline. Future domains/platform capabilities do not automatically crea... |
| INV-OLD-082 | 651 | 1868 | MATCH — two distinct legacy-audit tracks retained / INV-NEW-004/089/090/101 / Phase 2 architectural-impact review and Phase 3 feature parity are separate. The current four-phase structure... |
| INV-OLD-083 | 652 | 1869 | MATCH — teacher workflow acceptance set decomposed into individual work packages / INV-NEW-091/093/094/095/096 / The teacher-requested image editing, question move/swap, text-span enlarge... |
| INV-OLD-084 | 653 | 1870 | MATCH — dedicated in-question image edit mode / INV-NEW-055/091/094 / Image selection/editing is explicit and reversible; original asset preservation and E6 allowlisted operations constra... |
| INV-OLD-085 | 654 | 1871 | MATCH — complete question move/swap semantics / INV-NEW-035/058/060/091 / Operate on the complete logical question, preserving stable identity, ordered mixed content, child parts, marks, ... |
| INV-OLD-086 | 655 | 1872 | MATCH — character/span enlargement / INV-NEW-080/091 / Same canonical feature as INV-OLD-023/029. It remains deferred to early Phase 3 after the relevant contracts stabilize; no duplicate... |
| INV-OLD-087 | 656 | 1873 | MATCH — separate trigger-controlled multi-page total package / INV-NEW-099/123; INV-OLD-050/053/054; INV-NEW-133 / One-page exams remain unchanged; only the designated final-page question... |
| INV-OLD-088 | 657 | 1874 | MATCH — universal edit-state interaction / INV-NEW-094; INV-NEW-077/079/018 / Selection is not edit mode; the shared pencil action enters edit mode across supported question types, while ... |
| INV-OLD-089 | 658 | 1875 | MATCH — structured editable table capability / INV-NEW-093/116; INV-NEW-094 / Table, row, column and cell identities/operations, formatting and explicit confirmation are captured. Numeric... |
| INV-OLD-090 | 659 | 1876 | MATCH — shared editing interface and global page controls / INV-NEW-094/096/098 / Shared edit affordance and page navigation/settings are recorded, constrained by the protected template. ... |
| INV-OLD-091 | 660 | 1877 | MATCH — controlling Phase 2/Phase 3 implementation boundary / INV-NEW-004/076…101; INV-NEW-089/101 / Phase 2 includes a real bounded E1 minimum plus architecture/contracts/research for E2... |
| INV-OLD-092 | 661 | 1878 | MATCH — E6 AssetId registry and lifecycle direction / INV-NEW-022/046…056/057 / Stable AssetId, import-by-copy, staged verified import, relationship-aware deletion, 30-day trash and manif... |
| INV-OLD-093 | 662 | 1879 | MATCH — WebView boundary and evidence gate / INV-NEW-073/084; INV-NEW-015 / WebView is restricted to bounded math/chemistry specialist surfaces (E3/E5) only, while Flutter/Dart retains ap... |
| INV-OLD-094 | 663 | 1880 | PARTIAL — original draft contracts superseded by more precise current ownership contracts / INV-NEW-006/033…045/041/072/079/082/084 / The old draft input/output/ownership/mutation/export ... |
| INV-OLD-095 | 702 | 1881 | MATCH — E1 finite-page workspace and viewport baseline / INV-NEW-076/077/078/102 / Finite page scene, camera/viewport, page coordinates, hit testing and generic interaction are E1-owned. ... |
| INV-OLD-096 | 703 | 1882 | PARTIAL — native Flutter is the baseline direction, persisted rich-text contract/output parity remain open / INV-NEW-079/080/081/103/159 / Flutter-native text primitives are the current b... |
| INV-OLD-097 | 704 | 1883 | PARTIAL — renderer evaluation is a bounded evidence gate, not a winner selection / INV-NEW-073/082; INV-OLD-158/159 / E3 requires corpus-based rendering/source round-trip comparison and P... |
| INV-OLD-098 | 705 | 1884 | MATCH — geometry correctness remains owned and independently validated / INV-NEW-014/085/086/088 / E4 owns geometric semantics and correctness; unverified third-party libraries cannot be ... |
| INV-OLD-099 | 706 | 1885 | PARTIAL — E5 current redesign supersedes the old broad renderer/notation framing / INV-NEW-015/063…075/073 / Current E5 is C1–C4/F1–F4 for Grades 1–9 with advisory validation and offline ... |
| INV-OLD-100 | 707 | 1886 | MATCH — E6 registry direction distinguished from lifecycle proof / INV-NEW-046…056; INV-NEW-107 / AssetId registry is the accepted direction, but the current production code remains path-... |
| INV-OLD-101 | 708 | 1887 | MATCH — typed question/domain model remains the semantic direction / INV-NEW-018…021/035/037/057…062/108 / E7 owns typed question aggregates, parts, ordered mixed content, marks and numbe... |
| INV-OLD-104 | 711 | 1890 | MATCH — P2 future unit and frozen schema v1 / INV-OLD-149; INV-NEW-036/012 / Future explicitly versioned schema uses PDF points; legacy v1 remains frozen and no automatic migration is imp... |
| INV-OLD-105 | 712 | 1891 | MATCH — P3 non-destructive preservation invariant / INV-OLD-149/157/161; INV-NEW-036/045/051/112 / Legacy content must remain recoverable; migration and output must not silently flatten o... |
| INV-OLD-106 | 713 | 1892 | OPEN — P4 angle frame/sign convention remains unresolved / INV-NEW-014/086/088; INV-OLD-149 / E4 geometry requirements include explicit angles and numerical correctness, but the exact mat... |
| INV-OLD-108 | 715 | 1894 | OPEN — P6 precision/tolerance/rounding / INV-NEW-014/086/088; INV-OLD-149 / E4 requires centralized dimension-aware tolerances and deterministic numerical behavior, but exact global preci... |
| INV-OLD-109 | 716 | 1895 | PARTIAL — P7 text persistence/metrics and output parity / INV-NEW-079/080/081/103/159; INV-OLD-149 / Persisted paragraph/run direction, metrics, font resolution and PDF parity remain expl... |
| INV-OLD-111 | 718 | 1897 | PARTIAL — confirmed fixture-scoped BiDi defect, not a global root-cause conclusion / INV-OLD-158/159; INV-NEW-103/159 / Wrapped-line Arabic/Latin punctuation issue is limited to the repro... |
| INV-OLD-112 | 719 | 1898 | PARTIAL — source discrepancies recorded, root cause not proven / INV-OLD-158/159; INV-NEW-103/159 / Text measurement/render width and typography discrepancies remain diagnostic observatio... |
| INV-OLD-113 | 720 | 1899 | MATCH — evidence classes remain separate / INV-NEW-111; INV-OLD-158/159/160 / Authored tests, exact-commit CI, APK artifact, physical handset, PDF and physical print are distinct evidence... |
| INV-OLD-114 | 759 | 1900 | MATCH — eight Source 01 implementation packages / INV-NEW-092 / The eight packages remain Phase 3 implementation work, not Phase 2 implementation scope or proof of Phase 3 opening. Each r... |
| INV-OLD-115 | 760 | 1901 | MATCH — Level 2 legacy parity is Phase 3 / INV-NEW-090/089/101 / Preserve the traceable evidence → implementation/equivalent → acceptance path after Phase 2 entry gates. Do not repeat Lev... |
| INV-OLD-116 | 761 | 1902 | MATCH — Source 02 structured table workflow / INV-NEW-093/094 / Stable table/row/column/cell operations and edit confirmation are captured; preserve the no-numeric-aggregation-without-app... |
| INV-OLD-117 | 762 | 1903 | MATCH — Source 03 common editor/page workflow / INV-NEW-096/098 / Page navigation, insertion, display zoom, preview/PDF/share/print and page settings are captured subject to protected-tem... |
| INV-OLD-118 | 763 | 1904 | MATCH — License Center product model / INV-NEW-100/026/028 / Trial/Base/Pro and entitlement direction are captured as a Phase 3 product work package; do not convert it into a fixed-date p... |
| INV-OLD-119 | 764 | 1905 | MATCH — License Center security/offline/data-protection constraints / INV-NEW-100; INV-NEW-036/051 / Signed entitlements, offline grace, device limits, data protection and safe local beha... |
| INV-OLD-120 | 765 | 1906 | PARTIAL — zero-cost pilot is a target, not a guaranteed provisioned stack / INV-NEW-100 / Provider quotas, availability, free-tier changes and operational limits must be revalidated when ... |
| INV-OLD-121 | 766 | 2285 | **MATCH — not a current-source gap** / ADR-002 in both repositories explicitly approves a permanent owner-controlled remote release/update path for every distributable Android release. It... |
| INV-OLD-122 | 767 | 1946 | MATCH — free pilot and paid launch are distinct gates / INV-NEW-100/101 / The free pilot and paid launch remain separate readiness gates; a pilot stack target is not a paid-launch authori... |
| INV-OLD-123 | 768 | 1947 | PARTIAL — diagnostic symptom preserved, no causal closure / INV-OLD-158/159; INV-NEW-103/111 / Missing inherited typography values in measurement remain a source-verified discrepancy. Lat... |
| INV-OLD-124 | 769 | 1948 | PARTIAL — width discrepancy preserved as exact fixture evidence / INV-OLD-158/159; INV-NEW-103/111 / The 441-unit measurement constraint versus 437-unit rendered content width is a histor... |
| INV-OLD-125 | 770 | 1949 | MATCH — separate diagnostic symptom tracks and evidence qualification / INV-OLD-158/159/160; INV-NEW-111 / Keep BiDi punctuation, text measurement/typography, and inherited letterSpacing ... |
| INV-OLD-132 | 820 | 1956 | MATCH — explicit non-destructive migration / INV-NEW-036/042/051/060/128 / Versioned deterministic migration, staged restore and preservation of legacy records are current architecture co... |
| INV-OLD-136 | 866 | 1960 | PARTIAL — legacy document library behavior needs full parity trace / INV-OLD-163; INV-NEW-024/025/089/090/161 / List/grid, create, rename, open, delete confirmation, search/filter and res... |
| INV-OLD-137 | 867 | 1961 | PARTIAL — legacy question-editor controls are decomposed, parity not accepted / INV-OLD-162; INV-NEW-079/080/081/082/093/094 / Three text fields, per-question formatting, quick-insert tem... |
| INV-OLD-138 | 868 | 1962 | PARTIAL — media workflow is a parity candidate, not a current accepted workflow / INV-NEW-046…057/060/107; INV-OLD-161 / Multiple question images, camera/gallery intake, preview/delete, e... |
| INV-OLD-139 | 869 | 1963 | PARTIAL — metadata/header and PDF workflows are split across current owners / INV-NEW-024/025/096/098/112; INV-OLD-161 / Exam metadata/create flow, protected header fields and independent... |
| INV-OLD-140 | 870 | 1964 | PARTIAL — security/settings/file utilities require safe redesign / INV-NEW-022/023/036/046…056/100; INV-OLD-163 / Asset storage, retention, deletion and license entitlements are covered; ... |
| INV-OLD-141 | 871 | 1965 | PARTIAL — legacy page/PDF behavior is bounded, not unlimited pagination / INV-NEW-011/043/077/110/112; INV-OLD-161 / One/two-page display, ViewPager navigation and page-specific drawing d... |
| INV-OLD-142 | 872 | 1966 | MATCH — E1 minimum-core ownership boundary / INV-NEW-076/077/078/102; INV-OLD-157 / E1 owns finite page workspace and transform-aware interaction, not document schema, persistence, text, ... |
| INV-OLD-143 | 873 | 1967 | MATCH — feature parity needs per-feature evidence / INV-NEW-090/111; INV-OLD-161 / UI presence, APK build or source decompilation cannot close parity. Each item needs exact source mapping... |
| INV-OLD-145 | 919 | 1969 | PARTIAL — kashida remains an explicit E2 typography requirement / INV-OLD-030/159; INV-NEW-081/103/111 / Arabic kashida/extension must be validated in designated fields without distorting... |
| INV-OLD-149 | 923 | 1973 | MATCH — consolidated P1/P2/P3 compatibility record / INV-OLD-012/103/104/105; INV-NEW-012/035/036/077 / P1 coordinate frame, P2 future PDF-point unit/frozen v1, and P3 non-destructive pre... |
| INV-OLD-150 | 924 | 1974 | PARTIAL — reusable question-bank content separated from exam placement / INV-NEW-018/019/035/060/108 / E7's open-ended typed question model supports separation of reusable question conten... |
| INV-OLD-151 | 1975 | 1975 | PARTIAL — bounded question-kind inventory remains a candidate scope / INV-NEW-018/019/092/108 / The open-ended data-driven question library and Phase 3 Question Builder are current direct... |
| INV-OLD-152 | 926 | 1976 | MATCH as a description of current baseline limitation, NOT the target output architecture / INV-NEW-044/112; INV-NEW-102…108 / Current production emits a raster visual PDF plus an embedde... |
| INV-OLD-154 | 928 | 1978 | PARTIAL — closure governance must be reconciled with the current phase/roadmap / INV-NEW-030/031/045; INV-OLD-091/164 / Twelve Phase 2 closure gates are distinct from a ten-step review-ac... |
| INV-OLD-155 | 929 | 1979 | SUPERSEDED IN ITS UNCONDITIONAL WEBVIEW-POC FORM; bounded evaluation remains / INV-NEW-073/084/015; INV-OLD-093; SRC-NEW-055 / Current E3/E5 research requires native candidates and eviden... |
| INV-OLD-156 | 930 | 1980 | MATCH — evidence/license-driven technology selection / INV-NEW-073/082/084/086/099 / No package or renderer is approved by mention. Candidate evaluation requires corpus, license, offline ... |
| INV-NEW-003 | 985 | 2030 | INV-OLD-082/115 / PARTIAL: the separation of Phase 2 architectural review and Phase 3 legacy parity is present; the explicit third taxonomy is a newer governance clarification. / |
| INV-NEW-004 | 986 | 2031 | INV-OLD-082/091/115 / MATCH: phase placement and maturity level are independent; current four-phase structure refines the old phase boundary. / |
| INV-NEW-032 | 1014 | 2059 | INV-OLD-066/077/079/094 / PARTIAL: future extensibility and contracts are legacy themes; the Future Compatibility Matrix is a newer planning artifact with detail still open. / |
| INV-NEW-078 | 1251 | 2141 | INV-OLD-077/091/095/142 / NEW MATURITY DETAIL: E1 L1/L2/L3 criteria specify minimum versus complete interaction maturity; the old minimum-core statement did not define all current accepta... |
| INV-NEW-080 | 1253 | 2143 | INV-OLD-023/025/026/027/028/029/030/096/109/145 / MATCH/REFINEMENT: independent text formatting/span enlargement and BiDi have legacy lineage; TextBlock + TextRun is the accepted conceptu... |
| INV-NEW-081 | 1254 | 2144 | INV-OLD-019/023/027/028/029/030/131/137/145/162 / PARTIAL: advanced typography/font management and rich clipboard are later E2 L3 maturity capabilities. They do not promote every legacy f... |
| INV-NEW-089 | 1304 | 2188 | INV-OLD-082/083/091/114/115/154 / MATCH: Phase 3 closed-planning, implementation/parity and teacher-workflow acceptance refine the old phase and roadmap boundaries. / |
| INV-NEW-090 | 1305 | 2189 | INV-OLD-041/042/044/082/115/143/161/163 / MATCH: Level 2 legacy parity is the detailed implementation/evidence workstream required by the old no-regression and feature-audit rules. / |
| INV-NEW-091 | 1306 | 2190 | INV-OLD-083…087/127/138 / MATCH: the three teacher-requested features have direct legacy lineage; current timing keeps contracts in Phase 2 and implementation in early Phase 3, while Issu... |
| INV-NEW-092 | 1307 | 2191 | INV-OLD-077/083/114/115 / MATCH: the eight Source 01 packages are later decomposed Phase 3 implementation packages from the old engine/teacher scope. / |
| INV-NEW-093 | 1308 | 2192 | INV-OLD-055/072/089/116/137 / MATCH: structured table editing refines the old table/content formatting requirements and video-derived source workflow. / |
| INV-NEW-094 | 1309 | 2193 | INV-OLD-002/024/072/083/084/088 / MATCH/REFINEMENT: shared select-then-edit-pencil lifecycle formalizes the old clear editing-mode and accidental-movement safeguards. / |
| INV-NEW-095 | 1310 | 2194 | INV-OLD-072/083/089/116 / NEW DETAIL: the specific matching-question («صل») authoring flow is derived from the video/source workflow; the old inventory has no equally precise matching-que... |
| INV-NEW-096 | 1311 | 2195 | INV-OLD-049…060/054/055/090/117/141 / MATCH: common editor/page controls refine the old template, page and PDF workflows, subject to protected-template limits. / |
| INV-NEW-097 | 1312 | 2196 | INV-OLD-070/139 / SUPERSESSION: the old PDF-filename-only creation-screen requirement is superseded by the owner-confirmed structured Test/Exam creation flow in INV-NEW-024. / |
| INV-NEW-098 | 1313 | 2197 | INV-OLD-013…015/049…061/098/129/130/133/146…148 / MATCH: protected-template authority and page-setting constraints refine the extensive legacy template geometry/field requirements. / |
| INV-NEW-099 | 1314 | 2198 | INV-OLD-003/009/051/054/087/127/146/147 / MATCH: Issue #22's grading/multi-page-total package is a coupled, separately triggered feature with explicit one-page no-change and final-page re... |
| INV-NEW-100 | 1315 | 2287 | **SOURCE ENRICHMENT — no duplicate License Center record created** / ADR-001 in both repositories supports the Trial/Base/Pro entitlement model, device policy, manual payment, dashboard, ... |
| INV-NEW-101 | 1316 | 2200 | INV-OLD-082/091/115/154/164 / MATCH: Phase 3 remains closed until explicit owner opening and entry gates; roadmap/inventory work does not open implementation. / |
| INV-NEW-102 | 1360 | 2201 | INV-OLD-072/077/095/142 / NEW PRODUCTION-SOURCE FINDING: current production E1's fixed scene/page-tab limitations were established by later source inspection, not by a legacy feature requ... |
| INV-NEW-103 | 1361 | 2202 | INV-OLD-025…030/096/109/111/112/123…125/145/158/159 / NEW PRODUCTION-SOURCE FINDING: current single-string RTL text editor and absent persisted TextBlock/TextRun behavior are verified cur... |
| INV-NEW-104 | 1362 | 2203 | INV-OLD-031…035/097/102/156 / NEW PRODUCTION-SOURCE FINDING: standalone TeX tool and absent integrated typed math workflow are later current-source facts; the old math scope is the target... |
| INV-NEW-105 | 1363 | 2204 | INV-OLD-098/106…108/151 / NEW PRODUCTION-SOURCE FINDING: standalone four-shape prototype is not the approved dynamic semantic geometry engine. / |
| INV-NEW-106 | 1364 | 2205 | INV-OLD-031/032/093/099/155/156 / NEW PRODUCTION-SOURCE FINDING: isolated chemistry editor and string formula display do not satisfy the current C1–C4/F1–F4 target. / |
| INV-NEW-107 | 1365 | 2206 | INV-OLD-021/022/056/074/075/092/100/138/140 / NEW PRODUCTION-SOURCE FINDING: current path-based/distributed assets do not implement the accepted E6 AssetId lifecycle. / |
| INV-OLD-157 | 1492 | 1981 | LEGACY-ONLY IMPLEMENTATION EVIDENCE; current cross-repo equivalent not yet established / INV-NEW-076/077/078/102; INV-OLD-142 / The E1 minimum-core branch's Analyze/Test/Build pass and ar... |
| INV-OLD-161 | 1496 | 1985 | MATCH — source-based parity method and limitations / INV-NEW-090/111; INV-OLD-041/042/143 / APK reverse-engineering is useful for static feature inventory but does not prove runtime/devic... |
| INV-OLD-162 | 1497 | 1986 | PARTIAL — detailed legacy question-editor parity candidates / INV-OLD-131/137; INV-NEW-079/080/081/082/093/094 / The 0–59 font spinner, twelve TTF assets, quick-insert templates, three te... |
| INV-OLD-163 | 1498 | 1987 | PARTIAL — legacy document-management and preferences parity / INV-OLD-136/140; INV-NEW-024/025/089/090 / List/grid, search, create/rename/open/delete and preference/security behavior are ... |
| INV-OLD-164 | 1612 | 1988 | MATCH — Issue #26 schedule/release gate tracker / INV-OLD-091/154/155; INV-NEW-004/031/073/101; SRC-OLD-051/SRC-NEW-055 / Issue #26 remains the non-skippable tracking control, but its old... |
| INV-NEW-134 | 2286 | 2903 | INV-OLD-045/048/121/122 / MATCH / REFINEMENT / The permanent remote release-control invariant and distinct free-pilot/paid-launch gates have direct lineage in ADR-002 and the legacy relea... |
| INV-NEW-135 | 2506 | 2904 | INV-OLD-045…048/079/081 / PARTIAL LINEAGE + NEW FUTURE-COMPATIBILITY GOVERNANCE / Old Pro/modularity, future service, and Assessment Design candidates are related, but there is no old equ... |
| INV-NEW-138 | 2660 | 2907 | INV-OLD-020/043/044/153 / PARTIAL LINEAGE; NEW OWNER-APPROVED SHARED POLICY / Reversible mutation and no-regression requirements are old lineage. CH-POL-01…12 and the G4/G6 audit coverage... |
| INV-OLD-165 | 2927 | 2927 | INV-NEW-147/148; INV-NEW-098/132; SRC-OLD-067/073 and SRC-NEW-107/108 / MATCH AS A PROVENANCE DISTINCTION; NOT A TEMPLATE-IMPLEMENTATION MATCH / The legacy app's programmatic XML/Java lay... |
| INV-NEW-153 | 2858 | 2858 | Dedicated E1 Workspace entry on the exam home page, preserving the fixed outer page and official paper template / OWNER-APPROVED PRODUCT REQUIREMENT 2026-11-26; implementation not started... |

### 15.1 Reading rules

- The first phase-tagged row proves why the record entered the Phase 2/Phase 3 scope lineage.
- The latest row is the current inventory disposition and may consolidate, refine, supersede or reclassify the earlier statement.
- A MATCH or provenance record is not a second implementation task. A PARTIAL/OPEN record remains a carry-forward. A HISTORICAL/SUPERSEDED record must not be revived as current scope.
- The complete requirements and evidence remain in the source inventory; this crosswalk preserves IDs and line provenance so later package mapping can trace every known phase-tagged lineage record.
- The inventory is still OPEN at 85% overall source/inventory progress as of Round 55 (2026-12-03). This 101-record lineage pass does not close the remaining source/branch/issue/PR omission sweep and cannot establish that no later scope-bearing record exists.


## 16. Round 017 addendum — E1 minimum-core branch and acceptance evidence (2026-12-24)

### 16.1 Controlling E1 scope documents

- E1 minimum contract: docs/architecture/E1_MINIMUM_CORE_CONTRACT.md on feature/e1-minimum-core; blob SHA 47db6d70f0b6a189b9fd30cee94b4138403ac159. It defines the minimum E1 boundary: page-local coordinates, page/viewport transforms, transient camera, hit testing, single-element selection/move/resize and a stable host adapter. Schema v1 and legacy coordinates remain unchanged. It explicitly excludes document schema/persistence, text semantics, pagination, PDF generation and Undo/Redo ownership from E1.
- E1 handoff: docs/project/E1_MINIMUM_CORE_HANDOFF.md on feature/e1-minimum-core; blob SHA 1f195e8cee0761474b9b464de119825d08be98ef. It states E1 minimum acceptance is NOT YET VERIFIED and requires automated evidence, PDF regression, physical Android interaction and explicit host/document adapter approval before E2 integration.
- E1 execution checklist draft: docs/project/E1_MINIMUM_CORE_EXECUTION_CHECKLIST_DRAFT.md on docs/e1-minimum-core-review; blob SHA 6a321748e7f0ed449b7baa856ed909badb96374c. Its header says DRAFT — NOT APPROVED FOR EXECUTION. It is not an execution authorization and contains stale Phase 2.5/Monetization-Ready entry wording superseded by the current Build Phase 3 roadmap.

### 16.2 Exact implementation and CI evidence

- Branch feature/e1-minimum-core current head: fb91be3670de059308895f881663fa6d9fd0a69e, commit date 2026-11-25 20:23:08 UTC.
- Exact-head Actions Run #34: ID 45694447757, created 2026-11-25 20:23:10 UTC, head SHA exactly fb91be3670de059308895f881663fa6d9fd0a69e, conclusion SUCCESS.
- The exact run's verify job shows successful dependency resolution, Analyze, Test, Build APK and Upload APK steps.
- No Pull Request was returned for feature/e1-minimum-core. The current Actions artifacts API returned no artifact for Run #34. No physical Android or PDF/print acceptance was found in the inspected E1 contract/handoff.

### 16.3 Status reconciliation

- The E1 minimum implementation exists on an isolated branch and has successful exact-head automated CI: **Implemented but Unverified**.
- It is not merged and is not the current production baseline. The current production baseline feature/purple-template-programmatic is a separate branch.
- The E1 handoff's E2 transition remains gated by PDF regression, physical Android interaction evidence and explicit interface approval. Run #34 does not satisfy those gates.
- The E1 contract's acceptance-pending-CI wording and handoff's reference to Run #9 are stale relative to exact-head Run #34. They have not been edited.
- The E1 execution checklist draft's old Phase 2.5 and Monetization-Ready Phase 3 entry conditions are historical/superseded; do not use them to reopen Phase 2.5.

**Disposition:** minimum E1 implementation is present but not accepted as the Phase 2 deliverable. Phase 2 remains OPEN, and E2 integration must not be inferred from CI success alone. No branch merge, new CI run, build, APK, device test or source modification was performed in this stage.


### 16.4 Current diff/scope-contamination verification

A live compare was performed read-only between current Build main and feature/e1-minimum-core:

- Base main HEAD: 87141e2c6b0577862641814f5d233117b529d7ed.
- E1 branch HEAD: fb91be3670de059308895f881663fa6d9fd0a69e.
- Compare status: DIVERGED; 65 commits ahead / 79 behind; 65 commits in the branch-only history.
- The exact changed-file list includes the E1 canvas implementation/contract/tests, but also changes to .github/workflows/flutter-ci.yml, PHASE-3_EXECUTION_ROADMAP.md, PROJECT_HANDOFF_AND_AUDIT_REGISTER.md, lib/features/editor/exam_editor_page.dart, lib/features/editor/exam_management_pages.dart, lib/models/exam_document.dart, lib/widgets/exam_grade_grid.dart, lib/widgets/exam_paper_template.dart and exam-grade-grid/document tests.
- The grade-grid, document-model and paper-template changes are not automatically E1 scope. They require separate ownership/trigger review; do not carry them into an E1-only integration by inference.
- The E1 execution checklist's older 46-ahead/9-behind figure is stale relative to this live compare. The current 65/79 comparison above controls this snapshot.
- No PR exists for feature/e1-minimum-core. No merge, cherry-pick or branch mutation was performed.

This verifies scope contamination at file level, not the correctness of every changed hunk. A hunk-by-hunk review is a separate, owner-approved task and is not performed by this Phase C extraction.


## 17. Round 019 addendum — Issue/PR gate and work-item crosswalk (2026-12-24)

Three issue records with overlapping numbers were inspected and kept distinct.

### 17.1 Legacy repository Issue #26 — cross-domain Gate A–D tracker

- Repository: Xhdkxnnd/exam-editor-pro.
- Title: [ROADMAP GATE] Track mandatory editor features, WebView integrations, and PDF/print delivery.
- State: OPEN; last updated 2026-11-21; authored by Xhdkxnnd; zero comments.
- Gate A: seven-engine specifications/contracts, E3/E5 specialist boundaries, data flow/offline/lifecycle/failure handling, PDF/Print independence and Phase 2 documentation/architecture readiness.
- Gate B: native Flutter implementation and parity for question types, numbering, marks, versions, page composition, answer areas, geometry, assets, Arabic RTL, autosave/recovery, Undo/Redo, question library and pre-export validation.
- Gate C: specialist E3/E5 editors. Its JSME/chemistry-structure wording is historical for current E5 release one; current C1–C4/F1–F4 and the 2026-11-30 E5 addendum govern. WebView remains an allowed boundary, not a mandatory adoption.
- Gate D: offline A4 PDF, Arabic/BiDi, math/matrices/chemistry/geometry/SVG/images, pagination, answer areas, fonts, print preview, end-to-end and release verification.
- Current reconciliation: retain the useful functional checklist as historical cross-domain scope evidence, but do not revive its Phase 2.5/Monetization-Ready entry gates. Current Phase 2 closure and current Phase 3 opening rules govern. Issue remains open; no gate completion is inferred.

### 17.2 Legacy repository Issue #22 — grade-grid work item

- Repository: Xhdkxnnd/exam-editor-pro.
- Title: [البناء القادم] إضافة حقول درجات الأسئلة في صفحة التنسيق.
- State: OPEN; last updated 2026-11-21; authored by Xhdkxnnd; zero comments.
- Its older Q14/Q21 replacement behavior is superseded by the owner-approved 2026-11-26 12-item acceptance matrix on fix/e1-grade-grid-12-requirements. The matrix preserves every actual question slot and requires a separate total/aggregation treatment.
- PR #2 is OPEN / DRAFT / UNMERGED. Three recorded exact-commit CI runs were independently fetched and confirmed success; no current-main integration, merge, handset acceptance or physical print acceptance is established.
- The implementation package is held for the first upcoming handset build and explicit owner notice; do not schedule it early.

### 17.3 Build repository Issue #26 — UI layout and Test/Exam creation

- Repository: mmnmmn3232-stack/exam-editor-pro-build.
- Title: Fix question editor and home action layout.
- State: OPEN; last updated 2026-12-05; authored by Xhdkxnnd; zero comments.
- It records approved layout details and Test/Exam creation behavior, including initial grades 1–9, subject filtering and explicit handling of existing same-type/grade/subject documents.
- The frozen baseline feature/purple-template-programmatic contains the creation flow and Run #1967 succeeds on the exact branch head; issue text still records phone verification as pending at its last update. No newer phone result is recorded in its comments.
- Its grade 1–9 statement conflicts with the owner-confirmed Unified Register §10.1.2 catalog through third secondary. Keep the narrower range as an unresolved scope discrepancy; the issue's existence and current code do not alone prove approval to change §10.1.
- This issue is a current UI/source candidate and is not the Legacy Gate A–D tracker.

### 17.4 Cross-reference and current gates

- Legacy Issue #26 Gate A is not itself Phase 2 closure; the current Phase 2 Progress Audit and Final Closure Review remain controlling.
- Legacy Issue #26 Gate B and Gate C map to the approved engine/shared-system and E3/E5 work packages, with superseded E5/JSME details excluded from current release-one scope.
- Legacy Issue #26 Gate D maps to PDF & Print plus Remote Release & Update Gate; the release-control service/updater is not claimed implemented in the Phase 2 roadmap.
- Legacy Issue #22 and Build Issue #26 are different issues in different repositories and must not be merged by numeric identifier.


## 18. Round 021 addendum — bounded non-E1 branch-delta evidence (2026-12-24)

A bounded sample of non-E1 Phase 2/Phase 3 branch families was compared read-only against current Build main and checked for PR/CI evidence. These are isolated branch snapshots, not current integrated production state.

| Branch / work area | Current branch head | Main comparison | PR state | Latest observed CI evidence | Scope/status interpretation |
|---|---|---|---|---|---|
| phase-2/text-engine-v1.2 — E2 contract | 81f621169e7b6fc858f3e5a499a931a4a8501230 | 3 ahead / 214 behind; diverged | No PR | Run #5 / 45608019567 SUCCESS on exact head; Analyze, Test, Build APK and Upload APK succeeded | Draft contract/documentation evidence only; not production E2 implementation or owner API freeze. |
| phase-2/shared-text-test-corpus — E2 corpus | dd5aeea7f1a57a8d3aea743135ff267071c3454b | 11 ahead / 214 behind; diverged | No PR | Run #4 / 45608012592 FAILURE on exact head; Analyze failed before Test | Test-corpus/specification candidate; not accepted CI evidence. |
| feature/legacy-math-symbol-picker — E3 | ed99f6c96a3a1d46eff22ee25dc1f40072a1e1ab | 17 ahead / 284 behind; diverged | No PR | No Actions run found for branch | Source and tests exist on isolated branch; implementation unverified and not integrated. |
| feature/automatic-question-pagination — Page Flow | 8a50efda6e4e71a52f0b81adca6710de35c10756 | 16 ahead / 286 behind; diverged | No PR | No Actions run found for branch | Pagination/layout code and tests exist on isolated branch; no CI/acceptance evidence. |
| feature/vector-pdf-export — PDF & Print | 01fd5215a888fef56b6efc2a66475f04a97d3f13 | 22 ahead / 358 behind; diverged | No PR | No Actions run found for branch | Vector exporter, fonts and tests exist on isolated branch; no CI/print acceptance evidence. |
| feature/legacy-data-import — E6/Persistence | a1d7677345a32cc3aba38f6004995c68a2740d40 | 31 ahead / 284 behind; diverged | No PR | No Actions run found for branch | Legacy import service and related model/database changes exist on isolated branch; no CI/restore acceptance evidence. |
| fix/storage-separation-initial-release — Persistence/release control | e2f4c77fdc20e9d11c04d2295556e1aa822e2b38 | 1,642 ahead / 251 behind; diverged | PR #31 OPEN / DRAFT / UNMERGED; base is fix/question-reflow-grade-grid-drag-drop, not main | Latest Run #1537 / 47666841235 FAILURE on exact head; Analyze passed, Test failed. Earlier Run #1534 passed on a different commit. | Storage/release-control code and docs are not accepted or integrated; current head fails tests and branch is highly divergent. |
| rebuild/feature-parity-audit — legacy parity | 7e94ede66545916d2e65cad24efe8141bec6ff1f | 14 ahead / 282 behind; diverged | No PR | No Actions run found for branch | Parity audit and import/template code exist on isolated branch; not current parity acceptance. |

### 18.1 Non-E1 branch-delta conclusion

- The branches show additional work candidates for E2 text contracts/corpus, E3 symbol selection, Page Flow pagination, PDF vector output, E6 legacy import, Persistence/storage separation and legacy parity.
- None of the sampled branches is integrated into current main; most have no PR and no CI run. The two E2 branches have one successful and one failed exact-head CI result respectively. The storage-separation PR is draft/unmerged and its current head fails tests.
- A branch's source presence, test files, draft contract or successful CI does not establish production acceptance. A failed Analyze/Test run must not be described as verified.
- The branch sample is bounded, not the full Round 56 non-E1 inventory sweep. Remaining feature branches (question formatting/numbering, geometry/template, grade-grid, backup/restore, and UI foundations) still require classification against the 101-branch census and the cumulative inventory before the no-omission gate can pass.


## 19. Round 022 addendum — grade, numbering and template branch/PR status (2026-12-24)

### 19.1 Grade-related changes and their separate acceptance states

| Branch / PR | Current disposition | Evidence |
|---|---|---|
| fix/grades-language-fixed-total / PR #3 | MERGED into main 2026-11-26 | PR #3 scope is limited to Arabic/English grade-capsule wording, Arabic grid headings/ordinals and fixed final-page total-cell placement. Exact Run #216 / 45846242134 succeeded on the branch head. This is a completed sub-feature, not the later 12-item grade-grid matrix. |
| fix/arabic-grade-total-words / PR #24 | OPEN, non-draft, UNMERGED; base is release/initial-exam-ready-2026-12-03, not main | 1,341 ahead / 251 behind main. Exact Run #1306 / 47209540860 succeeded on its head; Run #1307 / 47225474494 was cancelled. PR body still says CI/APK pending and explicitly says no merge authorized; the successful run updates the CI fact only. |
| fix/question-grade-persistence-from-216 / PR #23 | OPEN / DRAFT / UNMERGED; base main | One branch-only commit, 1 ahead / 34 behind. Exact Run #1296 / 47175763879 succeeded (Analyze, Test and Build APK). PR body still says CI pending; that statement is stale for the recorded run. No merge or device acceptance is established. |
| fix/e1-grade-grid-12-requirements / PR #2 | OPEN / DRAFT / UNMERGED | Owner-approved 12-item matrix; recorded exact-commit CI runs succeed, but do not establish current-main integration or handset/print acceptance. Package remains held for the first upcoming handset build and owner notice. |
| fix/grade-grid-five-cases | No unique diff against current main; 0 ahead / 61 behind; no PR or CI | Historical branch state; do not treat as a current independent package. |

These are separate layers of work: already-merged wording/layout behavior, later isolated Arabic-total changes, new-question grade persistence, and the owner-approved 12-item matrix. Their results must not be combined into one “grade grid complete” claim.

### 19.2 Numbering and side-panel branch

- Branch feat/automatic-question-numbering-and-side-dividers, head 5f7aeb9d3b14e57f467b3567dcc1191b9d400019, is 12 ahead / 229 behind current main and diverged.
- It changes exam_editor_page.dart and question_side_panels.dart and adds test/question_side_panels_test.dart.
- No PR and no Actions run were found. It remains an isolated, unverified candidate; no current integration or acceptance is established.

### 19.3 Template branch variants

- feature/vector-a4-template-engine: 10 ahead / 282 behind; changes VECTOR_A4_TEMPLATE_ENGINE.md, legacy_import_service.dart, exam_paper_template.dart, pubspec.yaml and widget tests; no PR/CI.
- feature/exact-official-exam-template: 12 ahead / 281 behind; changes editor, Yemen emblem and paper template; no PR/CI.
- feature/official-exam-template: 17 ahead / 322 behind; changes README, editor, exam model, paper template and tests; no PR/CI.
- feature/question-formatting-controls: 0 ahead / 286 behind, no diff against current main, no PR/CI.

These branch variants are evidence of historical implementation attempts, not accepted current template/PDF scope. Their exact source and visual/physical output acceptance remain unverified. Do not merge or promote them without a separate scope and ownership review.


## 20. Round 023 addendum — approved UI-first workstream and project-phase boundary (2026-12-24)

The later user direction to prioritize UI first is supported by a separate, user-approved Central Theme System workstream. This workstream is current project sequencing context; it is not a reallocation of the historical Phase 2/Phase 3 engine roadmap.

### 20.1 Approved Central Theme System plan

- Plan: docs/architecture/CENTRAL_THEME_SYSTEM_EXECUTION_PLAN.md on feature/central-theme-system; blob SHA f22d36f8fa55da938ebc12154ae558eb11572916.
- Approval/update date: 2026-12-19; plan status says APPROVED FINAL.
- Reference baseline: commit 217a9cb4169d6d64522e8ecfdbcd16417408a039 / Run #1967.
- Progress register: docs/architecture/CENTRAL_THEME_SYSTEM_PROGRESS.md; blob SHA 3d67d767c7770b143c6508b751f493a5a3b607a7; 1,073 lines; last updated 2026-12-19.
- Current status in that register: Central Theme Phase 1 technical audit formally CLOSED on 2026-12-19; Central Theme Phase 2 UX/accessibility audit is IN PROGRESS. Phase 2 includes screen/layout, Arabic/RTL/English, text scaling, SafeArea/insets, system bars/gestures, touch targets, loading/error/focus states, contrast/accessibility and responsive/adaptive behavior.
- The approved plan's internal Phases 0–8 belong only to the Central Theme workstream. They are not Project Phase 2/Phase 3 labels and must not be conflated with the seven-engine/five-system roadmap.
- The plan explicitly freezes the seven engines and five shared systems during this work, protects the original bottom navigation, exam template/document layout, printing/PDF, logo/watermark, storage/database and document contracts, and preserves the six allowSnapshotting:false safeguards. It requires explicit user approval before any source-code implementation and before each phase/batch transition.
- The progress register records 30/30 pages across four supplied PDFs (A-Light, A-Dark, B-Font, C-Display). B-Font has two confirmed P1 UI locations: home hero/card text collision/truncation and cancel-confirmation dialog action-row overflow. Other contrast, reachability, TalkBack/Semantics, hit-target and interactive checks remain open. User-reported device evidence is distinguished from independent measurements.

### 20.2 Current branch and verification evidence

- Work branch: feature/central-theme-system, head 30eea9982a026980f4d8dc1d2cd5e16caf60fe23 (2026-12-19 14:47:27 UTC); no PR found.
- Its latest commit changed only docs/architecture/CENTRAL_THEME_SYSTEM_PROGRESS.md (Round 024 visual-audit evidence). It did not modify application source.
- Exact-head Run #2176 / ID 50500855867 completed SUCCESS; Analyze, Test, Build APK and Upload release APK succeeded. Because the head commit is documentation-only, this run is baseline branch CI evidence, not proof that the Central Theme Phase 2 audit findings have been fixed or that a new UI implementation was accepted.
- The relevant baseline comparison is against the plan's frozen reference branch, not current main: feature/central-theme-system is 91 commits ahead / 0 behind feature/purple-template-programmatic at exact baseline 217a9cb4169d6d64522e8ecfdbcd16417408a039. That compare shows only documentation additions plus a .github/workflows/flutter-ci.yml change (2 additions / 2 deletions), with no application source files changed. A raw comparison to current main is misleading because the histories diverge; it is not used to assess this workstream's readiness. No merge or integration is authorized by the approved plan.

### 20.3 Previous Material UI / One UI 8 preparation

- MATERIAL_UI_TARGET_ARCHITECTURE.md on feature/settings-oneui8-batch-2; blob SHA 66623a57d7fe894cda515193c80f2ed41fe7f7ff; user-approved 2026-12-09. It centralizes AppTheme/ExamEditorApp/MaterialApp ownership, theme mode, localization and UI/PDF separation, but explicitly says approval of the design does not itself authorize code changes.
- MATERIAL_UI_UNIFICATION_TRACKER.md; blob SHA 5a23f83ec280338da4651263d613e10eeae65394; records batches 1–5 closed by user approval on 2026-12-12, successful Run #1884 and user-reported 37/37 phone checklist. The delayed home-image/template appearance remained a separate deferred issue and was not declared fixed by Batch 5.
- feature/settings-oneui8-batch-2 head d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f has exact-head Run #1951 / ID 49227768136 SUCCESS; no PR found. This is a separate branch-level verification record, not a merge into current main.

### 20.4 Visual-design boundary to preserve

The user's One UI 8 design-inspiration direction and the approved Central Theme plan must be applied together without silently overriding either:
- One UI 8 is the stated design inspiration for application UI/settings patterns.
- The approved Central Theme plan identifies the existing Home screen as the visual reference for extracting NOON's current identity, while the central theme remains the sole technical source of truth. It does not authorize redesigning Home or changing protected exam-document/A4/PDF/print surfaces.
- The practical reconciliation is not to assume that One UI 8 inspiration authorizes replacing the existing NOON visual identity. The exact settings/navigation changes and their fit within the approved protected boundaries remain to be cross-referenced in later preparation stages.

**Disposition:** the current execution priority is UI/central-theme work first; the seven engines and five shared systems remain paused until the approved UI work reaches its required gate. This does not change their formal Phase 2/Phase 3 assignment, does not open Project Phase 3, and does not authorize Phase 4.


### 20.5 Baseline-comparison correction

The earlier raw comparison of feature/central-theme-system against current main (2,125 ahead / 251 behind) is not the correct readiness baseline and must not be used as an integration judgment. The approved plan explicitly pins feature/purple-template-programmatic at 217a9cb4169d6d64522e8ecfdbcd16417408a039. A live compare against that exact branch returns 91 ahead / 0 behind. The file list relative to that baseline is limited to Central Theme documentation and a small Flutter CI workflow change; no app source files changed. This is the controlling comparison for this workstream.

The two branches diverge from common ancestor a989416598cef430f9240ae85f850f6f87bb2e42, but the live comparison feature/purple-template-programmatic...feature/settings-oneui8-batch-2 shows the settings branch is only 8 commits ahead / 68 behind the frozen baseline; its eight branch-only commits change only TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md. The Central Theme branch descends from the frozen baseline. Therefore, the settings branch's application-source state is already in the common ancestor/frozen baseline; the demonstrated difference is its branch-only investigation document, not a missing application-code integration. The settings branch's Run #1951 remains historical branch CI, not proof of the frozen baseline's current device acceptance.


### 20.6 Material UI / settings branch lineage — integration gap

The previous Material UI/settings implementation is on separate branches and is not the parent of the current Central Theme audit branch:

- feature/settings-structure-batch-1: head 0d4d2d7c2b0b3b6c25c5d80bb7edb55d35bce8ef; exact-head Run #1661 / ID 48790450722 SUCCESS; no PR found.
- feature/settings-oneui8-batch-2: head d98f8fc9d8e41d1e9e8654ecf70ef4cb1586aa9f; exact-head Run #1951 / ID 49227768136 SUCCESS; no PR found. It is 218 commits ahead / 0 behind settings-structure-batch-1. Its compare with frozen production branch feature/purple-template-programmatic is DIVERGED, 8 ahead / 68 behind, merge base a989416598cef430f9240ae85f850f6f87bb2e42; the only branch-specific file in those eight commits is TEMP_PURPLE_TEMPLATE_FRAME_DELAY_INVESTIGATION.md.
- feature/central-theme-system is 91 commits ahead / 0 behind the frozen production baseline 217a9cb. Compared with settings-oneui8-batch-2 it is 159 ahead / 8 behind from the same common ancestor; those 159 commits include the 68 commits already on the frozen production baseline plus the 91 Central Theme commits. The settings branch's eight unique commits are documentation-only.

The Material UI tracker records batches 1–5 as user-approved/closed and a user-reported 37/37 phone checklist. The branch comparison shows the application-source state from the settings branch is already present in the common ancestor and therefore in the frozen baseline/Central Theme branch; the separately recorded settings branch CI remains historical and does not replace current-baseline verification. The approved Central Theme plan remains based on 217a9cb and its current Phase 2 is an audit-only workstream. No merge or cherry-pick is authorized or required by this branch relationship.


## 21. Round 027 addendum — storage isolation and backup-control branch states (2026-12-24)

| Branch / PR | Current state | Evidence | Interpretation |
|---|---|---|---|
| fix/storage-isolation-layout | Isolated branch; no PR; no merge | 1,641 ahead / 251 behind current main; Run #1529 / 47593476111 FAILURE on branch head. Changed exam_database.dart, exam_management_pages.dart and related tests. | Storage-isolation implementation candidate; current CI failure means not verified/accepted. |
| merge/freeze-backup-controls-initial-release / PR #30 | PR CLOSED / MERGED into feature branch fix/question-reflow-grade-grid-drag-drop on 2026-12-06; not merged to main | Branch 1,627 ahead / 251 behind main; exact Run #1531 / 47608513379 SUCCESS. Changes settings, management pages, exam database and tests. | Successful feature-branch integration only; does not establish production/main acceptance. |
| fix/disable-backup-in-initial-release / PR #29 | PR CLOSED, NOT MERGED; base fix/zoom-fit-bounds-centering | Branch 1,637 ahead / 251 behind main; no Actions run found. | Historical unverified backup-control candidate; not accepted. |
| fix/storage-separation-initial-release / PR #31 | OPEN / DRAFT / UNMERGED; base feature branch, not main | 1,642 ahead / 251 behind main; exact-head Run #1537 failed Test; earlier Run #1534 passed on a different commit. | Not accepted; current head is test-failing and highly divergent. |

These branch records do not supersede the current Persistence/backup contracts or the user's storage target (database under Android/data; media/backups under Android/media). They are evidence candidates only. Do not treat a PR merged into another feature branch as production integration, and do not reopen or merge any of these branches without explicit approval.


## 22. Round 028 addendum — E2 test-corpus branches and test-infrastructure boundary (2026-12-24)

- Branch phase-2/native-flutter-test-starter: head a099abbc64e9f02f8d4ed98f7f9fef8f48936c13; 4 ahead / 210 behind main; no PR and no Actions run. Changed files: PHASE-2_SHARED_TEXT_TEST_CORPUS.md, PHASE-2_TEXT_ENGINE_CONTRACT_DRAFT.md and test/engine_poc/native_text_engine_corpus_test.dart.
- Branch phase-2/native-flutter-test-starter-verify: head e282615785abcab664a15226419d1d388d8a1a8b; 9 ahead / 210 behind main; no PR and no Actions run. It changes the same three files.
- Branch phase-2/shared-text-test-corpus (recorded in §18) has the same E2 corpus/contract direction but its exact-head Run #4 fails at Analyze. These branches are overlapping E2 text-corpus candidates, not three separate work packages.
- The inspected files establish a shared text corpus and a draft text-engine contract; they do not establish a completed generic Flutter test-infrastructure system. Test Infrastructure is not a sixth shared system in the current owner-approved classification. The five shared systems remain Document Core, Command & History, Persistence, Page Flow, and PDF & Print.
- **Disposition:** E2 text test-corpus and contract work remain partially prepared and unintegrated; no CI/PR evidence on the two native-starter branches, and a failed Analyze run on the shared-corpus branch. Do not claim test infrastructure or E2 acceptance complete.


## 23. Round 029 addendum — bilingual layout, side panels and alternate editor branches (2026-12-24)

| Branch | Main comparison | PR / CI | Scope interpretation |
|---|---|---|---|
| experiment/bilingual-exam-layout | 23 ahead / 229 behind; diverged | No PR/CI | Changes editor, side panels, home, document model and bilingual/side-panel tests; isolated candidate, unverified. |
| fix/dynamic-side-panels-audit | 15 ahead / 229 behind; diverged | No PR/CI | Adds DYNAMIC_QUESTION_SIDE_PANELS.md and editor/layout/side-panel code/tests; candidate design/implementation, unverified. |
| fix/preserve-side-panels-per-question | 3 ahead / 229 behind; diverged | No PR/CI | Editor and side-panel changes/tests; isolated, unverified. |
| fix/arabic-template-overflow | 0 ahead / 289 behind; no diff | No PR/CI | Stale branch with no unique current-main change. |
| work/header-reference-alignment | 6 ahead / 275 behind; diverged | No PR; exact-head Run #1 / 45608053610 FAILURE | Header-reference alignment changes to editor/template and widget test; unverified and failed CI. |
| fix/question-reflow-grade-grid-drag-drop | 1,652 ahead / 251 behind main; no PR; exact Run #1622 / 47834341109 SUCCESS | Compared with frozen baseline 217a9cb: diverged, 25 ahead / 407 behind, merge base 8bf79cd6d68bdeb0e13dd5cb8338b93ce7c01cd2 | Historical alternate editor/reflow branch, not the current production baseline. It is the base of PR #30/#31 and must not be treated as current integration. |
| fix/zoom-fit-bounds-centering / PR #28 | PR CLOSED / MERGED into fix/question-reflow-grade-grid-drag-drop on 2026-12-06, not main | Exact-head Runs #1527/#1528 SUCCESS; branch is 1,636 ahead / 251 behind main | Feature-branch-only merge; no current-main integration. |

These branch snapshots add no accepted current-main capability. They remain historical or isolated evidence for bilingual layout, side-panel persistence, header alignment, reflow and zoom-fit. Their source/test presence and any feature-branch CI result must not be promoted to current production acceptance.


## 24. Round 030 addendum — PDF import ownership resolved by current functional register (2026-12-24)

### 24.1 Older proposal/source variants

- `architecture/modular-editor-foundation` contains the older MODULAR_EDITOR_ARCHITECTURE.md (blob 024d5a8e7ab9ab6956e44bee5862ec9f3bbc8b07), which listed a standalone PDF module and a separate Export/Print module. It is historical relative to user-approved V5 and the current seven-engine/five-system classification.
- `docs/pdf-responsibility-transfer-draft` contains PDF_RESPONSIBILITY_TRANSFER_DRAFT.md (blob d90cb71ab564ef08036028bb85508c555b743cee, 345 lines, prepared 2026-11-28). Its own header says “Draft for architectural review — not approved”; it says the PDF-import adapter/capability is unassigned and awaits architectural review. No PR exists for either branch.
- The draft also relies on PHASE-2_ENGINE_MAP_RESEARCH.md, which identifies itself as a draft research baseline. Neither draft changes the approved V5 taxonomy or the current functional audit register.

### 24.2 Current controlling ownership evidence

The later Unified Functional Audit Register explicitly resolves the import/output boundary:

- §9.2.3, lines 2940–2943: the implemented imported-PDF path copies the source PDF, rasterizes pages to PNG and stores page-image paths in pdf_background elements; PDF selection, parsing, page extraction and rasterization remain PDF & Print responsibilities; the resulting page-image resources are E6-managed; the legacy three-page limit is not an E6 limit.
- §9.3.1 and §9.3.4, lines 2991–3049: E6 owns stable asset identity/lifecycle and supplies resolved resources; PDF & Print owns PDF import/parsing/rasterization, composition, page geometry, output and printing.
- §9.11.6 and later PDF & Print reconciliation (including §18.1): technical interface, source-PDF/derived-image relationship, snapshot/revision, resource integrity, renderer and output acceptance remain open where explicitly listed, but the top-level ownership boundary is assigned.

**Current disposition:** PDF import, parsing, page extraction and rasterization are owned by the shared PDF & Print system; E6 owns the lifecycle of generated page-image assets. PDF output/print is also PDF & Print. This does not add an eighth engine and does not leave the top-level import owner unassigned. The unresolved items are detailed contracts, asset provenance/identity, lifecycle, renderer and acceptance evidence—not the top-level owner.

### 24.3 Status and evidence boundary

The functional register's source audit describes the current production import path as source-PDF copy + PNG page rasterization + path-based pdf_background elements. It also records the current export path as raster page captures on fixed A4 with an embedded editable-project attachment; semantic/vector text output, source-page box preservation and physical print fidelity remain unimplemented or unverified. The separate vector-export branch has no PR/CI and is not accepted. The PDF responsibility-transfer draft is not an active authority or a reason to reopen the owner allocation.


## 25. Round 031 addendum — standalone audit-register supersession (2026-12-24)

- The former standalone seven-engine register at `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` (blob 0d691edac9da4f7ffeaa2c4a5648328582fe5fa9; 12 lines) is only a pointer to the consolidated `PHASE-2_ENGINES_AND_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md`. It does not define a separate audit or extra scope.
- The standalone shared-system source copy `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` (blob 0d290c77d80d9ec4a3adfb3affea30597d7f4d30; 3,274 lines) preserves historical audit material. Its header and §2 say all five bounded audits are closed, but its early §6.4 table still contains the earlier snapshot “PDF & Print — NOT OPENED.” This is an internal historical snapshot inconsistency, not the current status.
- The later consolidated register, user-approved for current preparation, controls: §18.1 records all five bounded audits closed; PDF & Print's technical status remains L1 PARTIAL / L2 NOT MET / NOT READY / NOT ACCEPTED. The older §6.4 “NOT OPENED” wording must not be used to reopen the audit or to erase its later closure record.

**Disposition:** use the consolidated register as the current functional authority; preserve the standalone files as history/pointers only. No new engine/system or additional Phase 2/Phase 3 work package is created by these duplicate register files.


## 26. Round 032 addendum — Restore Concurrency Axis 3 review artifact is not an approved scope authority (2026-12-24)

- Branch: `review/restore-concurrency-policy-final-review`; current branch is 4 commits ahead / 229 behind main, no PR and no Actions run. The compare shows the only branch-specific change is the review tracker; no application code changed.
- Tracker: `PHASE-2_RESTORE_CONCURRENCY_POLICY_REVIEW_TRACKER.md`, blob SHA `faa4582bb4947c59e5b2d76139036d0767ed6458`, 657 lines, last updated 2026-12-23. It reports technical review G9 complete with explicit open items, but states that owner adoption, architecture-version issuance and implementation are separate decisions. It does not approve Phase 3 or implementation.
- Axis 3 source: `PHASE-2_RESTORE_CONCURRENCY_POLICY_AXIS_3_SOURCE.md`, blob SHA `3649a408d08462f3b5a47855c6936b1238cdd172`, 1,848 lines. Its header says the policy is technology-neutral and must not be read as approving mechanisms or resolving open decisions.
- **Source-integrity mismatch:** the tracker claims its corrected Axis 3 source was re-fetched at blob SHA `0183287d7e713b0ce91d1e8b5a666a7bf12e1357` (1,583 lines), but the actual file at the same path/ref on this branch is blob `3649a408d08462f3b5a47855c6936b1238cdd172` (1,848 lines). The review tracker therefore does not identify the current branch file version it claims to control. This is a provenance mismatch, not proof that the Axis 3 policy itself is wrong.
- **Architecture-version mismatch:** the tracker makes V4.9.2 the mandatory architecture authority in every review round. The current project preparation uses the user-approved V5 source; the user explicitly directed that V5 is approved and must not be comprehensively re-reviewed or edited. Therefore this tracker cannot replace V5 as the current architecture authority for this preparation.
- **Current functional boundary:** the consolidated seven-engine/five-system register continues to record Document Core OPEN, Command & History PHASE HOLD, Persistence conformance not established, and related technical obligations open. The Axis 3 draft does not close those gates.

**Disposition:** classify Axis 3 as a technically reviewed but not owner-adopted policy draft, with a source-blob mismatch in its review tracker. Do not promote its normative statements into current roadmap scope or treat its G9 technical review as Phase 2 closure. If later required, reconcile the exact Axis 3 source blob against the tracker and the approved V5/current functional register before any owner adoption or implementation decision. No V5 re-review, V5 edit, policy adoption or implementation was performed here.


## 27. Round 033 addendum — Document Core G3 exceptional-scope work remains unimplemented (2026-12-24)

- The owner-authorized limited exception is recorded in `EXCEPTIONAL_DOCUMENT_CORE_G3_UNBLOCK_SCOPE.md` on `exception/document-core-g3-unblock-2026-12-02`, blob SHA `3b562356c1da31cb92550ee96e709a4ae0a2e87a`, 94 lines. It is limited to reconciling the approved Core admission boundary, identifying the smallest exact-candidate admission/receipt/Persistence implementation slice, covering all known producer ingress routes, and defining executable positive/negative tests. It explicitly excludes Core bypass, CH production implementation, new API/schema/migration assumptions, broad L3/device/PDF work and any claim of closure without exact evidence.
- The exception document itself records that contract reconciliation is complete but technical execution is not proven; Document Core remains OPEN, L1/L2 NOT MET, Command & History PHASE HOLD and G3 NOT MET. It is a limited owner-authorized work scope, not an approval to close the gate or begin Project Phase 3.
- Branch `g3-closeout-work-2026-12-01`: head `36471f6a8fdd8cca6a8673e2e4c761a9016f1cdd`, 916 ahead / 251 behind main, no PR; exact Run #934 / 46749009481 SUCCESS. The branch contains extensive Core/audit documents and changes to database, PDF export and editor code, but remains isolated. Its green CI does not prove Core L1/L2 closure or production acceptance.
- Branch `exception/document-core-g3-unblock-2026-12-02`: head `2d8031babb045acb15ce58fdf50975f7f4a4eba8`, 918 ahead / 251 behind main; PR #22 OPEN / DRAFT / UNMERGED with base `g3-closeout-work-2026-12-01`; no Actions run found. It contains the exceptional scope document and related Core evidence material, but no accepted implementation/closure evidence.

**Disposition:** keep the exceptional G3 work as an explicitly bounded, owner-authorized Phase 2 blocker-resolution track. The successful Run #934 and open draft PR #22 do not close Core or G3. Do not treat a PR merged into another feature branch as current-main integration; do not start CH implementation or Phase 3 from these artifacts without the required Core closure evidence and separate authorization.


## 28. Round 034 addendum — owner-approved E1 Workspace production scope and phase boundary (2026-12-24)

### 28.1 Owner-approved scope documents

- `E1_WORKSPACE_SCOPE_AMENDMENT.md` on `feature/e1-workspace-clean`, blob SHA `f159aa22ac84b1359a9279a5dc287278f9673984`, 207 lines; header status: OWNER-APPROVED REQUIREMENTS; IMPLEMENTATION NOT STARTED.
- `E1_WORKSPACE_INTERACTION_CONTRACT.md` on the same branch, blob SHA `c94580fb2cea62d4e0e9f7a8b461e28f40a8d47`, 214 lines; header status: OWNER-APPROVED DESIGN CONTRACT; IMPLEMENTATION NOT STARTED. It explicitly supplements the scope amendment and does not supersede the Phase 2 minimum-E1 boundary or the approved Phase 2/Phase 3 roadmaps.
- The scope amendment is a product/interaction requirement, not evidence of implementation or acceptance.

### 28.2 Required production E1 Workspace scope

- Add a third action on the exam home page between Question Management and Paper Formatting: Workspace. Preserve the existing outer/home page layout and visual identity; do not alter the official exam-paper template.
- Workspace camera: zoom/pan, Fit to Page, Fit to Width, Reset, stable focal zoom, finite page bounds, explicit zoom limits and pan clamping. Camera state is transient and must not mutate canonical document geometry.
- Question container is layout-managed and not manually draggable/resizable. Only eligible inner content elements may be moved/resized; each has immutable owning-question identity and must stay within the questions-region and owning-question boundaries with deterministic collision/non-overlap behavior.
- Question reordering is a separate Question Management operation. A question moves atomically with text, attachments/images, matrices/tables, marks and metadata; numbering and totals are derived and must survive save/close/reopen.
- Header, grade grid and footer are fixed, non-selectable regions. Inner content is restricted to the questions region and its owning question; preview and final commit both validate boundaries.
- Gallery import uses Android Photo Picker with multi-select and no broad storage permission solely for import; camera capture is a separate flow. Each image is an independent question-owned image element referencing an E6-managed asset, initially locked, with explicit edit mode and confirm/cancel/re-lock behavior. No destructive editing of source bytes, crop/filter/annotation or composite grouping is authorized.
- E1 owns workspace camera/presentation, element selection/hit-testing/gesture routing and validated placement/move/resize. E6 owns image acquisition adapters, asset IDs, validation, durable storage, metadata, references, backup/restore and cleanup. E7/question identity owns stable target-question and atomic question-reorder semantics. PDF & Print consumes managed asset references.

### 28.3 Phase boundary

The owner-approved scope amendment and interaction contract explicitly state that these are full production E1/E6 requirements. They do **not** expand the Phase 2 minimum-E1 implementation or move E6 production asset lifecycle into Phase 2. Phase 2 remains bounded by the minimum-E1 contract and E6 research/contracts/PoCs. Full workspace production interaction and gallery/camera asset lifecycle remain Phase 3 work after the approved prerequisites and phase gate.

### 28.4 Branch and evidence state

- Branch `feature/e1-workspace-clean`: head `1bd7f06536edd456a2bfc0148328fd9c1c8859bb`; no PR and no Actions run. It is 230 ahead / 2,034 behind the frozen production baseline 217a9cb. The branch contains the scope/interaction/coordinate/internal-element contracts and editor/home/template code changes, but the approved documents themselves say implementation is not started; no feature acceptance may be inferred.
- Branch `work/e1-three-tracks-clean`: head `d6f0f6ce79f9c86ece6f0fc44f19d8103a290c43`; PR #1 is closed/merged into main (2026-11-26), exact Run #15 / 45679633373 SUCCESS. Relative to the frozen production baseline it is 186 ahead / 2,034 behind; this is an old branch/PR history, not evidence that the owner-approved full Workspace contract is implemented and accepted on the frozen baseline.
- Branches `feature/e1-camera-system-acceptance` and `feature/e1-safe-area-grades` are separate old variants, with no PR/CI found. Their source changes do not override the later owner-approved scope amendment or minimum-E1 boundary.

**Disposition:** include the E1 Workspace as an owner-approved full-production E1 work package with explicit E1/E6/E7/PDF&Print boundaries. Keep it outside Phase 2 minimum delivery and paused under the current UI-first sequencing until the Central Theme work reaches its required gate. The approved requirement does not authorize implementation or merge now.


### 20.7 User-directed Settings and bottom-navigation requirements

The current UI-first workstream also carries the following user-directed Settings requirements; they are product/UI constraints, not new engine/system ownership or phase allocations:

- Settings is a primary bottom-navigation destination, and the bottom navigation remains visible while Settings is open.
- Complaints/feedback remains a bottom-navigation item between Home and Settings.
- Do not duplicate controls in Settings when the authoritative control belongs to Paper Formatting, Question Management or the Editor; Settings should expose only settings-owned preferences and navigation to the owning feature where appropriate.
- Future engine/shared-system settings may appear as clearly non-operative placeholders until their owner contracts and implementations are ready; a placeholder must not imply that the underlying capability is implemented.
- One UI 8 is the stated design inspiration for application UI and Settings patterns. The existing Home screen remains the current NOON visual-identity reference under the approved Central Theme plan; the design should reconcile these constraints rather than replacing NOON's identity or redesigning protected exam-document/PDF/print surfaces.

These requirements should be carried into the Central Theme UX/accessibility review and later UI package mapping. They do not authorize implementation before the approved Central Theme phase gate and explicit batch approval.


## 29. Round 036 addendum — remaining non-E1 branch candidates: BiDi/TextPainter and PDF import navigation (2026-12-25)

### 29.1 E2 / BiDi reproduction branch

- Branch: `phase-2/production-bidi-wrap-reproduction`; current head `bea8f7cc15ccb48d904c3723009518712811ccc8`.
- Branch comparison against Build `main`: 9 ahead / 164 behind; the only branch-specific file in the comparison is the added `test/engine_poc/production_bidi_wrap_reproduction_test.dart` (188 lines).
- The fetched test blob is `b2abcd0dbf6f7412619b00ceb7b7ee6e7e09ee6d`. It constructs RTL mixed Arabic/English text fixtures and records RenderParagraph/TextPainter geometry and punctuation boxes. It is diagnostic test material, not a production Text Engine implementation.
- No Build-repository PR was found for this branch, and no push-triggered Actions run was returned for its exact head. Therefore test execution/CI acceptance is **not established**.

### 29.2 E2 / TextPainter parity investigation branch

- Branch: `phase-2/textpainter-parity-isolation`; current head `baa5d809fca8b3485f2169b48f5b641d0010853f`.
- Branch comparison against Build `main`: 199 ahead / 164 behind. The reported branch-specific files are investigation/project documentation, diagnostic tests and a workflow adjustment; no production application source file appears in the comparison.
- The investigation document `docs/ROOT_CAUSE_INVESTIGATION.md` has blob `dc0cbc968e9f157812b7ba97746f916d4fee69d6`; the inspected production-mirror test has blob `4fcf989242eda4345875d6d45157de897e6a49d6`.
- The investigation record explicitly keeps the root cause **UNCONFIRMED** and lists unresolved vertical geometry/BiDi issues. The exact-head Build push run #6 (ID `45608027618`) completed with conclusion **FAILURE**. No Build-repository PR was found.
- Disposition: preserve this as historical diagnostic evidence and an incomplete E2 investigation candidate. It does not establish E2 implementation, parity, acceptance or a completed generic Test Infrastructure system.

### 29.3 PDF import navigation branch

- Branch: `fix/1596-pdf-import-navigation`; current head `96bf8ba6c5b2acaefe4dd1e9b2db25b57ea4396e`.
- Compared against the frozen production baseline `feature/purple-template-programmatic` at `217a9cb4169d6d64522e8ecfdbcd16417408a039`: 12 ahead / 407 behind, diverged. The comparison lists eight changed paths across workflow, app routing, editor/home/settings, package configuration and an icon asset; it is therefore not a PDF-import-only delta.
- The exact-head commit message is “Clarify the PDF import loading state”; its diff changes only the initial PDF-import loading presentation in `lib/features/editor/exam_editor_page.dart` by adding an Arabic progress label beneath the spinner. This is a UI loading-state adjustment, not evidence of PDF parser/rasterizer, asset-provenance, persistence or print-fidelity completion.
- Exact-head push Run #1627 (ID `47850030039`) completed with conclusion **FAILURE**. No Build-repository PR was found.
- Disposition: retain as an isolated historical candidate; do not infer PDF & Print acceptance or promote it to the frozen production baseline.

### 29.4 Round 036 conclusion and boundary

- These three branches add no accepted current-production capability. The BiDi branch contains an unexecuted diagnostic test; the TextPainter branch contains diagnostic/documentation work with a failed exact-head CI run and an explicitly unconfirmed root cause; the PDF-import branch is divergent and its exact-head CI run failed.
- The two E2 branches concern overlapping text-layout/BiDi diagnostic territory; they must not be counted as two completed engine work packages or as proof of Text Engine production readiness.
- The PDF-import branch does not alter the current ownership boundary: PDF selection/parsing/page extraction/rasterization remain PDF & Print responsibilities, while generated page-image lifecycle remains E6.
- Stage C remains **IN PROGRESS**. This round does not satisfy the no-omission gate; the comprehensive inventory source review remains recorded at 85%, and other source/branch lineage still requires classification.
- No code, tests, CI, build, APK, device, V5, source roadmap, base branch, merge, PR or production changes were made. Only this extraction document and the progress log are updated on `docs/roadmap-preparation-package`.


## 30. Round 037 addendum — template, pagination, legacy-import and layout branch variants (2026-12-25)

### 30.1 Template rendering variants

- `feature/rebuild-template-text-layer`, head `044da47398b6f123cd5ca4604c619584af0aa043`, is 6 ahead / 2,065 behind the frozen production baseline and diverged. Its diff changes `legacy_import_service.dart`, `exam_paper_template.dart` and `pubspec.yaml`. The fetched template blob `35cc5b7781766b120d93acf15cf0685675bd94bd` uses the official exam artwork as a background with a coordinate-driven editable text layer.
- `feature/rebuild-template-text-layer-main`, head `248efa390a4cd5896d546529cebcd041082edf74`, is 19 ahead / 2,065 behind the frozen baseline and diverged. Its diff adds a programmatic A4 template document and changes legacy import, editor, document model, template, package configuration and widget tests. The document blob `d9db1af4a00476df1e5b22171a6c047703c5787a` explicitly describes a fully programmatic page rather than a full-page background image, and states that physical PDF/print comparison and several fidelity items remain incomplete.
- Neither branch has a Build-repository PR or push-triggered Actions run. These are historical, isolated template strategies; neither supersedes the frozen baseline's protected official template or establishes PDF/Print acceptance.

### 30.2 Alternate background/template branch

- `feature/v2-background-on-44305341359`, head `9b1b11dceb4bfc8635010bc27bd0bbc314d80061`, is 28 ahead / 2,064 behind the frozen baseline and diverged. It adds `official_exam_template_v2.png`, changes editor/template code and removes the separate Yemen-emblem widget file.
- Its exact-head Run #2 (ID `45607904681`) completed SUCCESS, but no Build PR exists and the branch remains highly divergent. The source uses the V2 artwork behind editable layers and a different logo/emblem placement.
- **Disposition:** a successful isolated CI run proves only that this branch's recorded CI completed; it does not approve replacing the protected production template or establish physical PDF/print fidelity. Keep this as an unaccepted historical visual/template candidate.

### 30.3 Page Flow / long-question pagination candidate

- `fix/core-question-pagination`, head `d7515b4bfffd7d5d9c2c4464a8055a7bf83f3222`, is 4 ahead / 2,064 behind the frozen baseline and diverged. It changes `question_layout.dart`, `exam_editor_page.dart` and `question_layout_test.dart`.
- Source blob `d8e3e38d0cb595f240f7221e6d22683ba5cea986` adds `QuestionLayout.splitToFit`, preserving whitespace across fragments; the editor calls it when building question segments and assigns a shared question-group ID plus segment indices/count.
- Test blob `fdd6a8489b80c6468435924d03c031da38e778d3` includes a long Arabic-question case asserting multiple fragments, lossless concatenation and per-fragment height bounds.
- No Build PR or exact-head push run was found. This is an isolated Page Flow implementation candidate, not accepted pagination behavior. It overlaps the separately recorded `feature/automatic-question-pagination` branch family and must not be counted as a second accepted capability.

### 30.4 E6 / legacy XML import dependency candidate

- `fix/xml-dependency-resolution`, head `03f26582dcef8da3479080d2320f1f63b90a3e44`, is 2 ahead / 2,065 behind the frozen baseline and diverged; its branch delta is limited to `legacy_import_service.dart` and `pubspec.yaml`.
- The inspected importer blob `d1f9eed90a67d7d2ba7394e17ee1c5b7ef3c30d9` reads selected DB/XML files and parses legacy preference XML. This is an isolated legacy-import/dependency candidate; it does not establish E6's full managed asset lifecycle, data migration acceptance or Persistence conformance.
- No Build PR or exact-head push run was found.

### 30.5 Bilingual layout, side panels and measurement-map variant

- `experiment/english-layout-and-purple-rules`, head `a165b0d6cd770ba29f3580477af1a9a0db004008`, is 107 ahead / 2,034 behind the frozen baseline and diverged. Its branch delta includes editor/management/home/model/template changes, grade-grid and side-panel widgets, tests, and two rebuild reference documents.
- `DYNAMIC_QUESTION_SIDE_PANELS.md` blob `a08453f78089f31da8a1469a8f723e1654e4dcac` describes separately painted question side capsules and their geometry. `EXAM_TEMPLATE_MEASUREMENT_MAP.md` blob `83c1de4ad9622eb5c24a9465edf118e863f3dc0f` records raster-derived A4 measurements, grade-grid labels across pages and template-region constraints. The document's own baseline is an older original-repository APK and its measurements are historical reference evidence, not current production acceptance.
- The side-panel test blob `73d799642a3cdfccc665b0af4fe0642fe24a9189` exercises numbering, cross-page continuation labels, dividers and capsule sizing. No Build PR or exact-head push run was found.
- **Disposition:** retain as a historical bilingual/template/side-panel candidate overlapping the already recorded bilingual and side-panel branch families. Its measurement notes may support later traceability, but do not independently supersede the current consolidated functional register, the owner-approved grade-grid matrix or the frozen production template.

### 30.6 Stale branches with no unique delta against the frozen baseline

- `feature/noon-phosphor-icons`: 0 ahead / 322 behind; no changed files.
- `fix/original-bottom-nav-settings-stage-2`: 0 ahead / 285 behind; no changed files.
- `fix/question-editor-layout-and-home-actions`: 0 ahead / 474 behind; no changed files.
- These refs contain no branch-specific delta relative to the frozen baseline and do not create additional implementation candidates or evidence of a missing production change.

### 30.7 Round 037 conclusion and boundary

- The branch census still totals 101 refs. This round classifies the remaining relevant template, Page Flow, E6-import and bilingual/side-panel candidates identified by the source-name cross-check.
- No candidate in this round establishes accepted current production behavior. The only successful exact-head CI result is the isolated V2-background branch; its divergence and lack of PR/device/physical-output acceptance prevent promotion.
- The current owner boundaries remain unchanged: E1 owns page/canvas behavior; Page Flow remains a shared-system responsibility; E6 owns managed asset lifecycle; PDF & Print owns PDF import/parsing/rasterization/output/print. No eighth engine or sixth shared system is created.
- Stage C remains **IN PROGRESS**. The 85% comprehensive-inventory source-review status and remaining branch/source lineage prevent a no-omission declaration.
- No code, tests, CI, build, APK, device, V5, source roadmap, base branch, PR, merge or production changes were made. Only this extraction document and the progress log are updated on `docs/roadmap-preparation-package`.


## 31. Round 038 addendum — E6 accepted contract authority and SQLite diagnostic branch (2026-12-25)

### 31.1 Controlling E6 architecture/lifecycle contract

- The accepted source is `docs/architecture/PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on Build repository `main`, blob SHA `20eda9c1c6d928f11628b6cff5772b383fd17ff6` (14,024 characters). The same blob is present on `fix/ci-isolate-root-analysis-2026-12-01`; the current consolidated functional register explicitly identifies the `main` copy as the controlling E6 architecture source.
- The consolidated functional register on `phase-2-engine-map`, blob `9b03b6507059254298ce3b4666e7192ed2a541d5`, §9.11.9 (beginning at line 3338) records the owner's explicit 2026-11-30 approval of the E6 L1/L2/L3 allocation and its three binding safeguards. This is the approval evidence; the contract header alone is not used as proof of owner approval.
- **Approved L1:** integrated asset foundation — immutable AssetId and metadata; import-by-copy from supported gallery/camera/file sources; validation and staged verified writes; durable app-managed storage; stable references; missing/corrupt resolution; safe mutation/lifecycle; trash/restore/manual permanent delete and 30-day retention; minimum real backup/restore round-trip for the supported document baseline; offline resolution.
- **Approved L2:** complete release-one asset capability — all approved asset categories (question/page images, custom branding and PDF-derived page images); E7-governed multi-asset question references; approved-scope replacement/edit workflow while preserving originals; shared-reference and undo/redo safety; complete release-category portability; preview/PDF/print fidelity integration; offline lifecycle and separate CI/Android/backup/PDF/print evidence.
- **Approved L3:** production maturity — scale/performance, fault recovery, compatibility, migration, integrity/repair, lifecycle concurrency, output maturity and supportability.
- **Not approved:** L3-A optional candidates such as cloud sync/sharing, remote libraries, OCR, scanning/perspective correction, AI image processing and new media classes. Their listing is not a delivery commitment.
- **Three binding safeguards:** (1) L1 backup/restore must round-trip managed bytes and stable IDs into a clean destination and verify integrity; database-only or manifest-only export is insufficient. (2) L2 image editing is limited to explicitly approved product scope; no professional editor or unapproved pixel operation is implied, and original-byte preservation remains binding. (3) PDF-derived page-image storage must define source-PDF/derived-resource relationship and avoid unjustified duplication; PDF & Print owns extraction/composition while E6 owns managed asset identity/lifecycle.
- **Approval boundary:** this closes E6 architecture/specification decisions and the L1/L2/L3 allocation only. It does not approve schema/API/dependency details or production implementation, and does not close CI execution, Android/device, backup/restore, PDF/print or release acceptance. The accepted contract explicitly leaves detailed decisions open (including concrete ID/schema strategy, exact storage root, file limits/allowlist, EXIF/color policy, destructive edit rules, repair UX, branding-sharing semantics and source-PDF/derived-image identity). E7 owns question image cardinality/order.
- **Phase interpretation:** E6 architecture/contract and its maturity allocation are approved specification-level work. L1/L2 production acceptance and the applicable engine gate remain subject to their required implementation and evidence; this does not open Phase 3 or authorize production changes.

### 31.2 SQLite close/reopen diagnostic branch

- Branch: `diagnostic/isolate-sqlite-close-reopen`, head `e0161e4bbcd1845bdf8e456e7a573be25edb1299`. It is 97 commits ahead of `feature/e1-minimum-core` at `fb91be3670de059308895f881663fa6d9fd0a69e`.
- Its delta from the E1 minimum-core branch includes database changes, editor/management changes, a new `question_page_flow.dart`, grade-grid changes and integration tests. It is a broad diagnostic descendant, not an isolated one-file SQLite patch.
- Its dedicated workflow `.github/workflows/diagnose-db-isolation.yml` (blob `c99340f49613c49ea404f81b409db22364d59e4c`) runs only `test/integration/exam_database_totals_integration_test.dart`. Exact-head Run #1 (ID `45775519415`) succeeded. This is evidence for that isolated SQLite close/reopen diagnostic only; it is not a full Flutter CI run or acceptance of the branch's other changes.
- No Build-repository PR was found. Disposition: retain as an unmerged E1/Persistence/Page Flow candidate with narrow diagnostic evidence; do not infer Persistence conformance, Page Flow acceptance or current production integration.

### 31.3 Remaining diagnostic/reference branches — scope exclusion

- `diagnostic/letter-spacing-source-capture` adds a focused TextStyle/RenderParagraph diagnostic test but has no exact-head push run. It overlaps the already recorded E2 TextPainter/BiDi diagnostic family and does not add production Text Engine capability.
- `investigation/image-lifecycle-circle-1-from-1965`, `investigation/image-stream-lifecycle-predictive-back`, `diagnostic/image-lifecycle-trace`, `diagnostic/image-stream-resume-trace` and `diagnostic/purple-template-lifecycle-trace` are image-cache/route-return diagnostic workstreams. Their scope is transient rendering/navigation behavior, not a new E6 managed-asset lifecycle contract or Phase 2/3 engine work package. Their diagnostic CI results, where present, are not production acceptance.
- `fix/ci-isolate-root-analysis-2026-12-01` and PR #21 are a CI analysis-scope correction; PR #21 is OPEN/DRAFT/UNMERGED. The accepted E6 contract is independently present on `main` and explicitly referenced by the current functional register; PR #21 is not treated as its approval or adoption mechanism.
- `fix/ci-trigger-release-prs` changes workflow trigger configuration only. `maintenance/artifact-audit-2026-11-24` is an artifact/CI audit branch, not a new engine/system capability.
- Backup/reference/source-mirror refs are repository checkpoints, not independent work packages. UI-only design/material-UI branches remain within the separately approved Central Theme/UI-first stream and do not reassign the seven-engine/five-system scope.

### 31.4 Round 038 conclusion

- The E6 accepted contract and explicit owner-approved maturity allocation are now linked into the extraction with the correct source branch, blob and approval boundary. This corrects an omission in the earlier extraction record; it does not change the approved E6 scope.
- The SQLite diagnostic branch adds a narrow successful test result but no accepted implementation evidence for its broader database/Page Flow changes.
- Stage C remains **IN PROGRESS**. The 85% inventory-source review and remaining source-lineage reconciliation still prevent the no-omission gate.
- No code, tests, CI, build, APK, device, V5, source roadmap, base branch, PR, merge or production changes were made. Only this extraction document and the progress log are updated on `docs/roadmap-preparation-package`.


## 32. Round 039 addendum — historical UI/theme branches and current sequencing boundary (2026-12-25)

### 32.1 UI/theme branch candidates

- `experiment/replay-batch-1`, head `ffbe328ea75ae6e694e98bc85ce86e1821e69bab`, is 2 ahead / 193 behind the frozen production baseline. Its delta changes AppTheme, app root, Home, Settings, main and a Settings navigation test. No Build PR or exact-head push run was found. It is a historical UI/theme replay candidate, not current Central Theme acceptance.
- `work/material-ui-batch-3`, head `ebf948e8103313d4dcf7b5708cf6e41557e94a53`, is 10 ahead / 151 behind the frozen baseline. Its delta is limited to small editor/tool/widget import or UI adjustments plus tests. No Build PR or exact-head push run was found. The approved Material UI batches 1–5 status remains governed by the separate user-approved Material UI tracker and Central Theme records; this old branch is not evidence of current-baseline acceptance and does not reopen the completed migration batches.
- `prototype/initial-version-ui-fixes`, head `abda79c8818434d7e3f5a721c9c276866ea627a0`, is 243 ahead / 2,034 behind the frozen baseline and diverged, with broad historical app/UI, template, grade-grid, documentation and workflow changes. Its exact-head Run #1389 (ID `47386600088`) was CANCELLED; no PR was found. It is an old prototype snapshot, not current implementation or acceptance evidence.
- `restore/exam-language-dialog-from-run-1306`, head `27f1f1d7ce37c3df0514c2401111b75723a67ed4`, changes only `exam_home_page.dart` relative to the frozen baseline. PR #27 was CLOSED with `merged_at: null` (unmerged); no exact-head Actions run was found. The restored language-selection dialog is therefore not accepted current-baseline behavior by virtue of that PR.
- `design/noon-home-screen` is 0 ahead / 348 behind the frozen baseline with no changed files; it contributes no unique current delta.

### 32.2 Sequencing disposition

- These refs are UI/theme/navigation work, not additional engine or shared-system work packages. They remain within the separately approved UI-first/Central Theme stream and its explicit UX/accessibility gate and batch approvals.
- Do not cherry-pick, merge or reintroduce old UI variants from these refs as part of Stage C. The user-approved Central Theme plan and frozen production baseline remain the governing references; the seven engines and five shared systems remain paused under the current sequencing direction.
- No change is made to the Settings requirements already captured in §20.7 or to the One UI 8 inspiration / NOON identity boundary.

### 32.3 Round 039 conclusion

- The five UI/theme refs above are classified without changing formal Phase 2/Phase 3 allocations. Only the old prototype's cancelled run and the closed-unmerged status of PR #27 are CI/PR evidence; neither supports current acceptance.
- Stage C remains **IN PROGRESS** because the no-omission gate depends on the full source inventory and remaining lineage reconciliation, not merely branch classification.
- No code, tests, CI, build, APK, device, V5, source roadmap, base branch, PR action, merge or production changes were made. Only this extraction document and the progress log are updated on `docs/roadmap-preparation-package`.


## 33. Round 040 addendum — classification of remaining snapshot, UI-diagnostic and route-return refs (2026-12-25)

### 33.1 Historical snapshots and source/reference refs

- `backup/last-known-good-run-216-2026-11-26`: 217 ahead / 2,034 behind frozen baseline; contains an older broad source/document snapshot.
- `backup/main-before-grade-fix-2026-12-03`: 241 ahead / 2,034 behind; contains an older broad source/document snapshot, including historical grade-grid and E6 contract copies.
- `reference/baseline-2026-11-20`: 25 ahead / 2,034 behind; historical template/editor/grade-grid reference snapshot.
- `source/main`: 177 ahead / 2,034 behind; source mirror with older roadmap, project and application snapshots.
- `recovery/base-1594-selective-1622-fixes`: 3 ahead / 292 behind; changes app root, Home, Settings and related UI tests. It is a historical UI recovery branch, not a current engine/system package or current-baseline integration.
- These refs preserve historical state and provenance. Their divergence and file presence do not supersede the current approved roadmaps, current functional register or frozen production baseline.

### 33.2 Material UI and root-isolation diagnostics

The following refs are diagnostic experiments rather than product/engine work packages:

| Branch | Main comparison | Changed area |
|---|---:|---|
| `diagnostic/ab-flutter-material` | 14 ahead / 68 behind | Flutter Material A/B workflow/docs, AppTheme, app root and Home |
| `diagnostic/ab-material-ui` | 2 ahead / 68 behind | A/B diagnostic workflow and notes only |
| `diagnostic/c-material-ui-gapless-artwork` | 5 ahead / 68 behind | C/gapless artwork workflow/docs and Home |
| `diagnostic/isolate-material-app-root` | 2 ahead / 191 behind | workflow and app-root isolation |
| `diagnostic/isolate-material-ui-bridge` | 3 ahead / 191 behind | workflow, app-root bridge and Settings navigation test |
| `diagnostic/runtime-isolation-panel` | 21 ahead / 68 behind | diagnostics page, app root, Home/Settings and diagnostic notes |

Their scope concerns framework/theme/root isolation and visual diagnostics. They do not define or complete E1–E7 or the five shared systems. They remain subordinate to the approved Central Theme/UI-first workstream and are not implementation authorization.

### 33.3 Route-return and static-image diagnostics

The following branch comparisons show route/image lifecycle probes, route configuration, or investigation documents—not a new managed-asset lifecycle contract:

| Branch | Main comparison | Changed area |
|---|---:|---|
| `diagnostic/disable-route-snapshotting-test` | 65 ahead / 68 behind | route/image diagnostic workflows, probe, route/editor/Home/template source |
| `diagnostic/home-artwork-ab` | 16 ahead / 68 behind | Home artwork diagnostic workflow, notes and Home |
| `diagnostic/three-images-removed` | 0 ahead / 55 behind | no unique diff |
| `fix/image-route-snapshotting-current` | 27 ahead / 68 behind | image lifecycle probe, route config, Home/template and investigation notes |
| `fix/image-route-snapshotting-from-1965` | 3 ahead / 2 behind | route config, app root and exams route |
| `fix/static-image-delay-route-snapshotting` | 7 ahead / 6 behind | route configuration, editor/exams routes, workflow and investigation/project records |
| `investigation/noon-background-return-scope-correction` | 89 ahead / 0 behind | route-return evidence, diagnostics and app/editor/Home/template source |
| `investigation/route-snapshotting-flutter-3.50.3` | 79 ahead / 0 behind | route-return investigation, diagnostics and app/editor/Home/template source |
| `investigation/static-image-delay-root-cause` | 11 ahead / 108 behind | investigation documentation only |
| `work/android-route-snapshotting-fix` | 79 ahead / 0 behind | route-return investigation, diagnostics and app/editor/Home/template source |
| `work/android-route-snapshotting-release` | 2 ahead / 0 behind | workflow and AppTheme |
| `work/snapshot-root-cause-1965-clean` | 1 ahead / 2 behind | workflow and AppTheme |

These branches concern image rendering/navigation and route snapshotting, not E6 asset identity, managed storage, references, backup/restore or the approved E6 L1/L2/L3 contract. Their code/diagnostic evidence is not re-opened or re-tested in Stage C. The already-recorded user-approved UI sequencing and frozen baseline remain controlling; this section does not reopen the completed route investigation or authorize route changes.

### 33.4 CI and artifact-maintenance refs

- `fix/ci-trigger-release-prs` changes the Flutter CI workflow trigger configuration only (1 ahead / 721 behind frozen baseline).
- `maintenance/artifact-audit-2026-11-24` is an artifact/CI audit branch with older copied project and application state; it is not a new engine/system capability.
- The CI-isolation branch and its PR #21 are separately recorded in §31.3. The E6 contract authority remains the identical `main` blob cited by the consolidated functional register.

### 33.5 Round 040 conclusion

- The remaining 23 refs are now categorized as historical snapshots/source mirrors, UI/material diagnostics, route-return/image diagnostics, or CI/artifact maintenance. No new Phase 2/Phase 3 engine or shared-system work package was found in this remainder.
- This is a branch-name and branch-delta classification, not a claim that every historical diagnostic experiment was re-run or fully re-reviewed. No diagnostic tests were repeated.
- Stage C remains **IN PROGRESS**. The full branch census is now cross-referenced by name, but the comprehensive inventory source review remains 85%; this is insufficient to pass the no-omission gate.
- No code, tests, CI, build, APK, device, V5, source roadmap, base branch, PR action, merge or production changes were made. Only this extraction document and the progress log are updated on `docs/roadmap-preparation-package`.


## 34. Owner decision — first-release long-question pagination (2026-12-25)

The user's explicit first-release requirement governs this pagination behavior:

1. If the complete question does not fit in the remaining printable area at the bottom of the current page, move the **whole question** to the next page. Do not split it merely to fill the remaining area.
2. Split the question only if its total height exceeds the complete printable area of one page.
3. When splitting is necessary, prefer a clean split at paragraph boundaries. If one paragraph itself exceeds a page's printable area, it may be split at a suitable line boundary.
4. Preserve the original question identity and number, content order, and all content; no loss or duplication.

**First-release scope:** This is a practical release requirement, not a demand for perfect pagination. Advanced typographic optimization and rare complex-element edge cases are not first-release prerequisites; post-release support reports may drive later improvements.

**Candidate/implementation boundary:** The isolated `fix/core-question-pagination` branch recorded in §30.3 is an unaccepted implementation candidate. Its `splitToFit` behavior and lossless-fragment test do not establish owner acceptance, current production behavior, or conformance to this newly clarified rule. The rule also supersedes the exploratory suggestion to split a question whenever it fails to fit in the remaining area of the current page.

**Authority and evidence:** This is an owner requirement explicitly stated by the user on 2026-12-25. It is not evidence that any implementation currently satisfies it. No source code, test, functional contract, V5, source roadmap, production branch or build was changed or authorized by this decision.



## 35. Non-E1 branch delta and cross-repository source identity tranche — Round 042 (2026-12-25)

Eight non-E1 branch families were compared against `phase-2-engine-map` in both repositories: `feature/automatic-question-pagination`, `feature/legacy-math-symbol-picker`, `feat/automatic-question-numbering-and-side-dividers`, `fix/dynamic-side-panels-audit`, `fix/preserve-side-panels-per-question`, `fix/xml-dependency-resolution`, `feature/rebuild-template-text-layer`, and `feature/vector-a4-template-engine`. For each branch name, the Build and Legacy compare results returned the same path-level changed-file set and the same ahead/behind counts relative to their respective comparison bases. This establishes branch-lineage/path similarity only.

### 35.1 Exact cross-repository source identities

| Branch / file | Exact blob SHA | Existing pin / disposition |
|---|---|---|
| `feature/automatic-question-pagination/lib/features/editor/question_layout.dart` | `7d6f41fdc2eb3576cd9f5d779e0270456dded05b` | SRC-OLD-078 |
| `feature/legacy-math-symbol-picker/lib/features/editor/math_symbol_picker.dart` | `8c497d6ada084b97a12c49231e0fa29396b2f8e0` | SRC-OLD-076 |
| `feature/legacy-math-symbol-picker/lib/features/editor/question_template_picker.dart` | `891b4b20fbca5de8e74844335e2255e0bed7a8d2` | SRC-OLD-077 |
| `feat/automatic-question-numbering-and-side-dividers/lib/features/editor/question_side_panels.dart` | `798146c2ea7dd669c7f83c6d6044afe305d30a94` | SRC-OLD-088 |
| `fix/dynamic-side-panels-audit/lib/features/editor/question_side_panels.dart` | `8330681ac8ccb951434d9dd87c9b72fb401d353f` | Branch-specific painter variant; not a new feature requirement |
| `fix/dynamic-side-panels-audit/docs/rebuild/DYNAMIC_QUESTION_SIDE_PANELS.md` | `595cc0d673f254c92e747fd9305eb1b145a5dce6` | SRC-OLD-069 |
| `fix/preserve-side-panels-per-question/lib/features/editor/question_side_panels.dart` | `f71e5f46da51e585d6515c2670a31dfd925fd55a` | Branch-specific fragment-aware painter variant |
| `fix/preserve-side-panels-per-question/test/question_side_panels_test.dart` | `366bd46574b5f195f52247e1788eb55ef4c8d32e` | Authored tests; no test execution/acceptance inferred |
| `fix/xml-dependency-resolution/lib/data/legacy_import_service.dart` | `d1f9eed90a67d7d2ba7394e17ee1c5b7ef3c30d9` | SRC-OLD-084 |
| `feature/rebuild-template-text-layer/lib/widgets/exam_paper_template.dart` | `35cc5b7781766b120d93acf15cf0685675bd94bd` | Historical template text-layer variant |
| `feature/vector-a4-template-engine/docs/rebuild/VECTOR_A4_TEMPLATE_ENGINE.md` | `05f196e3865ccb545ca4bfaaff7c3769ffb57e92` | SRC-OLD-081 |

### 35.2 Semantic findings and bounded disposition

- The branch named `feature/automatic-question-pagination` contains a `TextPainter` helper that measures question height using RTL text direction, width and basic typography. Its inspected source and tests cover measurement only; they do not implement page assignment, splitting or a complete pagination algorithm. The branch name must not be treated as evidence that pagination is implemented.
- The `fix/preserve-side-panels-per-question` implementation groups already-existing fragments by `questionGroupId` and `segmentIndex` for visual side-panel rendering. Its tests cover display of fragment groups across pages. This is a presentation helper, not proof of a pagination producer or approval to split questions when they merely fail to fit the remaining area of a page. The controlling first-release behavior remains the owner decision recorded in §34.
- The three side-panel painter revisions are distinct alternatives with different inputs/calibration/fragment grouping. They remain branch-only candidates; none is promoted to production acceptance.
- The legacy math symbol and question-template pickers are UI insertion candidates. Their source presence does not establish integration into the current primary editor workflow or completion of E3.
- The vector A4 template and editable text-layer branch are historical template/rendering alternatives. They do not replace the protected template, establish a new template authority, or prove PDF/print acceptance.
- The XML dependency/import branch is a historical alternate importer revision; it does not change the already-recorded partial legacy-import scope or establish accepted migration behavior.

No new canonical feature/decision item was justified. Existing source pins were reused where present; additional exact blob hashes above are retained as provenance observations in this preparation extraction only. No PR/merge, CI/test run, implementation, device/PDF/print acceptance, architecture-level allocation or phase transition is inferred.

This is a bounded eight-family tranche, not a declaration that all remaining non-E1 branch/commit deltas have been semantically exhausted. Stage C remains **IN PROGRESS** and the no-omission gate remains open.


## 36. Round 149 — final Phase 2/Phase 3 no-omission crosswalk and Stage C closure submission (2026-12-26)

**Status:** Prepared for Project Owner review. Stage C is **ready for closure-gate review**, not approved/closed. Stage D remains blocked.

**Authority and method:** This appendix applies the approved V5 reference, the current Functional Audit Register, this extraction's existing Phase 2/Phase 3 scope sections, the approved five-state implementation taxonomy in the immutable methodology §C (lines 209–224), and only evidence already recorded in the progress log, cumulative inventory, Run #34, and frozen Run #1967. It does not perform a fresh source-code audit, re-run CI, or treat an isolated branch as production integration.

**Classification correction:** The fourth implementation state is exactly `Completed and Sufficiently Verified`. No alternative wording is used. The phrase “the five shared systems (including PDF & Print)” denotes the five systems: Document Core, Command & History, Persistence, Page Flow, and PDF & Print.

### 36.1 Phase 3 inherited engine and shared-system traceability

The 12 identifiers below are tracking identifiers for this crosswalk only; they are not INV identifiers or Work Packages. The “old” state is the 2026-11-30 snapshot retained in the earlier extraction/Step 1 review. The current state reflects Step 2 and the corrections approved by the Project Owner.

| ID | Existing item | Owner | Source / exact location | Scope state, constraint or decision | Execution state (2026-12-26) | Recorded evidence and evidence limit |
|---|---|---|---|---|---|---|
| P3-E1 | Page & Canvas | E1 | V5 §4.1; this extraction §§3.2, 4.2; Progress Round 017 and Round 034 | Phase 3 production completion beyond the Phase 2 minimum. Page-space/coordinate contract, Document Core, Page Flow and PDF integration remain dependencies. | **Partially Implemented** (unchanged from 2026-11-30) | Round 017 records isolated E1 minimum-core CI success; Round 034 records the approved Workspace scope and its production boundary. Neither proves full E1 production completion or Run #1967 integration of the candidate. |
| P3-E2 | Text | E2 | V5 §4.2; this extraction §§3.3, 4.2; Progress Rounds 036, 129–130 | Full Phase 3 text engine. Canonical TextBlock/TextRun, deterministic measurement, shaping/BiDi, persistence and semantic output remain required; no Flutter types in the canonical text model. | **Partially Implemented** (unchanged) | Rounds 036 and 129–130 classify TextPainter/BiDi work as diagnostic/branch evidence, not accepted production implementation. No fresh test/device/PDF proof is claimed. |
| P3-E3 | Mathematics & Matrix | E3 | V5 §4.3; this extraction §§3.3, 4.2; inventory E3 technology-gate records | Full Phase 3 engine; typed math/matrix source, validation, Core, Command & History, Persistence and offline behavior. CAS remains deferred; WebView is not mandatory. | **Partially Implemented** (unchanged) | Recorded standalone tools/PoCs do not establish integration into the primary editor or closure of the mandatory E3 technology/renderer gate. |
| P3-E4 | Geometry | E4 | V5 §4.4; this extraction §§3.3, 4.2 | Full Phase 3 dynamic 2D engine; typed geometry, constraints/predicates, validation and E1 coordinate integration. Operational 3D remains outside the current release scope. | **Partially Implemented** (unchanged) | Existing evidence supports limited basic-shape drawing only. It does not establish semantic construction, measurements, constraints or production integration. |
| P3-E5 | Chemistry | E5 | V5 §4.5; this extraction §§3.3, 4.2, 3.9; Progress Rounds 060, 082, 090 | Approved release-one scope is C1–C4 and F1–F4. Scientific validation, renderer feasibility, Core/Persistence and PDF integration remain dependencies. JSME is not an initial-release requirement. | **Partially Implemented** (unchanged) | Rounds 060/082/090 establish scope decisions, not implementation. Round 090 records the curriculum-evidence gate as still open; no accepted renderer/technology-gate result is recorded. |
| P3-E6 | Assets | E6 | V5 §4.6; this extraction §§3.3, 4.2, 31.1; Progress Round 034 | Full Phase 3 managed asset lifecycle: stable AssetId, metadata, import/validation, integrity, reference lifecycle, delete/restore, backup/restore and PDF-derived resources. E6 owns asset semantics; Persistence owns storage mechanisms. | **Requires Correction or Completion** (unchanged) | Round 034 and the accepted E6 contract establish scope and boundaries, while explicitly leaving production implementation, concrete schema/API, device, backup/restore and PDF/print acceptance open. |
| P3-E7 | Exam & Question | E7 | V5 §4.7; this extraction §§3.3, 4.2, 4.6.1, 4.8; Progress Rounds 112–116, 129 | Full Phase 3 typed exam/question/part identity, relationship, ordering, marks, numbering, mixed content and Page Flow integration. E7 does not own text shaping, storage mechanisms or pagination implementation. | **Partially Implemented** (unchanged) | Rounds 112–116 and 129 record production/branch evidence for selected grade/question behaviors and source distinctions. They do not prove the complete approved typed model, migrations or all E7 acceptance criteria. |
| P3-S1 | Document Core | Shared system 1 | V5 §5.1; this extraction §§3.4, 4.2; functional register CF-01 | Sole authority for candidate admission/acceptance and immutable document snapshots. Depends on engine validation, Command & History and Persistence; does not implement engine rules or own storage. | **Requires Correction or Completion** (unchanged) | Functional register CF-01 records Core OPEN / NOT CLOSED; Round 044 records the ownership boundary. The generic serializable model does not prove sole admission authority or no-bypass integration. |
| P3-S2 | Command & History | Shared system 2 | V5 §5.2; this extraction §§3.4, 4.2; functional register CF-04 and related command/history sections | Command lifecycle, operation identity, reversible mutations, Undo/Redo, commit/cancel, replay/recovery; depends on Core and Persistence. | **Not Implemented** (unchanged) | Functional register CF-04 and its linked technical findings keep the production command gateway/reversible lifecycle on hold. Round 040 is not evidence for this classification; it concerns diagnostic/snapshot branch classification only. |
| P3-S3 | Persistence | Shared system 3 | V5 §5.3; this extraction §§3.4, 4.2, 31.2; functional register G6 | Durable accepted-state commit, revision/CAS, atomicity, versioning, save/load, backup/restore, offline and crash recovery. Depends on Core, Command & History and E6. | **Partially Implemented** (unchanged) | Functional register G6 records the limited audit disposition; Round 038 records a narrow SQLite close/reopen diagnostic run. Neither proves production CAS, atomicity, asset consistency or full recovery. Round 040 is not the basis for this status. |
| P3-S4 | Page Flow | Shared system 4 | V5 §5.4; this extraction §§3.4, 4.2, 34; functional register CF-06 and Page Flow L1/L2 findings | Measurement-driven pagination, fragmentation/continuation, overflow and reflow. Depends primarily on E7/E2/E1 and other engine projections as required. | **Partially Implemented** (unchanged) | Functional register CF-06 and L1/L2 evidence retain partial/not-met findings. Round 041 is the controlling owner requirement for long questions, but explicitly does not verify implementation. Round 040 is not the basis for this status. |
| P3-S5 | PDF & Print | Shared system 5 (including PDF & Print) | V5 §5.5; this extraction §§3.4, 4.2, 24; functional register PDF & Print findings; Progress Round 030 | PDF selection, parsing, page extraction/rasterization, output and print lifecycle. E6 owns lifecycle of generated page-image assets. No eighth engine or sixth shared system. | **Partially Implemented** (unchanged) | Round 030 confirms ownership in the current functional register §§9.2.3 and 9.3.1/9.3.4; raster export/print hand-off are recorded, but semantic renderer, snapshot binding, resource integrity and physical print acceptance remain unproven. |

### 36.2 Phase 2 baseline, gates and other primary scope crosswalk

This table preserves the distinction between Phase 2 preparation/minimum deliverables and Phase 3 production completion. A specification, audit or isolated branch is not promoted into a production implementation claim.

| ID / work item | Source / location | Phase 2 scope state, gate or decision | Execution state (2026-12-26) | Recorded evidence and limit |
|---|---|---|---|---|
| E1 minimum real Page & Canvas | §3.2; Progress Rounds 017, 034 | Mandatory Phase 2 minimum: finite page workspace, page-space coordinates, viewport/camera, rendering, selection/hit-test, pointer routing, move/resize, snapping where specified, Core boundary and persistence/reopen. | **Requires Correction or Completion** | Round 017 Run #34 proves the isolated branch CI pipeline passed; required PDF regression, physical Android interaction and E1→E2 approval remain outstanding. |
| E1 minimum-core candidate | §3.2; Progress Round 017; Run #34 | Isolated implementation candidate on `feature/e1-minimum-core`, exact head `fb91be3670de059308895f881663fa6d9fd0a69e`. | **Implemented but Unverified** | Run #34 / ID `45694447757` passed Analyze, Test, Build APK and Upload APK for that exact branch head. No PR/merge or current-production integration, PDF/device acceptance is established. |
| E2 Phase 2 preparation | §3.3; V5 §4.2 | Research/contracts for canonical text, BiDi, shaping, IME, selection, runs/paragraphs, deterministic measurement, migration and PDF semantics. Full production engine remains Phase 3. | **Partially Implemented** | Recorded contracts and diagnostic branches exist; diagnostic tests are not proof of executed production behavior or semantic PDF parity. |
| E3 Phase 2 preparation and technology gate | §§3.3, 3.9; V5 §4.3; inventory E3 gate | Typed source/parser/renderer boundary, operations, validation, offline/persistence, bounded PoC and mandatory feasibility gate before Phase 2 closure. | **Requires Correction or Completion** | No recorded gate closure with corpus, offline, round-trip, Android, PDF, performance and licensing evidence. Standalone tools do not close it. |
| E4 Phase 2 preparation | §3.3; V5 §4.4 | Dynamic 2D model, coordinates/predicates, ownership/integration contracts and test specifications; production 2D engine remains Phase 3. | **Partially Implemented** | Basic shape tools are recorded; typed dynamic model and approved integration/acceptance are not established. |
| E5 Phase 2 preparation and technology gate | §§3.3, 3.9; V5 §4.5; Progress Rounds 060, 082, 090 | C1–C4/F1–F4 release-one scope, typed formula/equation source, scientific/curriculum evidence, renderer feasibility and bounded PoC. JSME is deferred; WebView optional. | **Requires Correction or Completion** | Scope is owner-decided, but Round 090 leaves curriculum evidence open and no technology/renderer gate closure is recorded. |
| E6 Phase 2 preparation | §§3.3, 31.1; V5 §4.6; Progress Round 034 | AssetId/reference contract, managed import/storage/resolution, metadata, reference integrity, staging, deletion, backup/restore and lifecycle PoCs/contracts. | **Requires Correction or Completion** | Accepted architecture/L1-L2-L3 allocation exists; production lifecycle, concrete schema/API and required Android/backup/PDF evidence remain open. |
| E7 Phase 2 preparation | §3.3; V5 §4.7; Progress Rounds 112–116 | Typed identity/relationships, semantic order, mixed-content model, marks/numbering, migration and system boundaries. | **Partially Implemented** | Existing question/group/grade behaviors cover parts only; complete approved model and migration acceptance are not established. |
| Five shared-system architecture/audit deliverable | §3.4; V5 §5.1–§5.5; functional register | Bounded architecture ownership and integration audits for Document Core, Command & History, Persistence, Page Flow and PDF & Print. | **Completed and Sufficiently Verified** (audit deliverable only) | The bounded audit/reconciliation is recorded as complete. This state applies only to the audit deliverable, not to technical implementation of any of the five shared systems. |
| Remote Release & Update Gate | §3.5; inventory INV-NEW-134 / SRC-NEW-056 | Mandatory early Phase 2 release-control gate before first public APK: endpoint, version policy, update mode, APK download, digest/signature validation, installer hand-off and recovery. | **Not Implemented** | The recorded owner decision and roadmap explicitly state that the updater/service is not claimed as implemented. No endpoint or end-to-end release evidence is recorded. |
| Legacy Checkpoint Level 1 | §3.6; Legacy impact review sources | Phase 2 bounded architectural impact review of known legacy workflows; not exhaustive parity and not feature implementation. | **Partially Implemented** | The recorded review/mapping exists, but it does not establish implementation of all required accommodations or legacy behavior. |
| Three teacher-feature architecture preparations | §§3.7, 4.4; inventory INV-NEW-091 | Phase 2 preparation for in-question image editing, complete-question move/swap and text-span enlargement; implementation belongs to Phase 3 after contracts stabilize. | **Partially Implemented** (preparation only) | The three feature scopes and ownership/dependencies are recorded. No accepted user-facing implementation is evidenced. |
| YouTube Source 01 architecture preparation | §§3.8, 4.5; inventory INV-NEW-092 | Eight Phase 2 architecture/feasibility packages; implementation belongs to Phase 3. | **Partially Implemented** (preparation only) | Eight capability areas are identified and mapped; no accepted implementation of the packages is evidenced. |
| Future Compatibility foundations | §3.10; Future Compatibility Matrix | Stable IDs, versioned payloads, non-destructive migration, canonical source/layout separation, narrow extension seams, managed assets and deterministic output. | **Partially Implemented** | An initial matrix exists; detailed traceability, owner review and technical contracts remain open. |
| Phase 2 exit gates | §3.11; Progress Audit §5 | All applicable engine/system boundaries, contracts, recovery, technology, corpora, renderer, legacy, performance and owner acceptance must be evidenced. | **Requires Correction or Completion** | Phase 2 remains OPEN; the E1 minimum acceptance, E3/E5 gates and other technical proof obligations are not all met. |

### 36.3 Additional Phase 3 packages and current execution states

| ID / work item | Source / location | Scope state or controlling decision | Execution state (2026-12-26) | Recorded evidence and limit |
|---|---|---|---|---|
| Test/Exam creation and project lifecycle | §§4.6.1, 5 C-09/C-10; inventory INV-NEW-097; Progress Round 014 and Run #1967 | Current flow supersedes filename-only first screen: Test/Exam, grade, filtered subject, period, unique name, editable project separate from PDF. Grade catalog discrepancy remains pending decision. | **Partially Implemented** | Run #1967 / ID `49396762311` succeeded and its recorded baseline includes Test/Exam metadata flow. Does not prove 30-day deleted-project retention, permanent deletion or independent PDF retention; grade range 1–9 conflicts with the wider catalog requirement. |
| Grade Grid 12-item package | §§4.8, 5 C-03; inventory grade-grid records; Progress Rounds 112–116; Run #1967 | Owner-approved 12-item behavior: per-logical-question marks, stable identity, dynamic numbering/page distribution, aggregation, persistence/migration and protected template geometry. No real question slot may be displaced by a total label. | **Partially Implemented** | Run #1967 evidence records six actual slots, question-ID-linked grade behavior and selected compatibility handling. PR #2 remains OPEN/DRAFT/UNMERGED; branch matrix closure and CI are not proof of complete integration or handset/physical-print acceptance. |
| First-release long-question pagination | §34; Progress Round 041; functional register CF-06 | Entire question moves to next page if it does not fit remaining area; split only if taller than a full printable page; split at paragraph/line boundaries while preserving identity/order/content. | **Requires Correction or Completion** | Round 041 is an explicit owner requirement and says implementation was not verified. It is not evidence of implementation. |
| Teacher implementation packages | §4.4; inventory INV-NEW-091 | Three packages: image editing in question, move/swap full question entities, text-span enlargement; dependent on E1/E2/E6/E7. | **Not Implemented** | Scope is recorded as Phase 3 work; no accepted production implementation evidence. |
| YouTube Source 01 | §4.5; inventory INV-NEW-092 | Eight packages: Question Builder, RTL Math, Matrix, Chemistry, Geometry, Multi-Version Exams, Header & Layout, A4 PDF Export & Print. | **Not Implemented** | Architecture/planning references do not establish user-facing implementation. |
| YouTube Source 02 | §4.6; inventory INV-NEW-093–095 | Editable table and matching-question workflows, structured column operations, explicit edit-entry behavior and verified aggregation only. | **Not Implemented** | No accepted complete table/matching workflow implementation is recorded. |
| YouTube Source 03 | §4.7; inventory INV-NEW-096 | Common editor controls, question/element insertion, PDF/page operations, share/zoom/background/page settings/header workflows. | **Not Implemented** | Existing individual controls do not prove the complete source-derived workflow package. |
| GRADING_AND_MULTI_PAGE_TOTAL / Issue #22 | §4.8; Progress Rounds 112–116 | Separately controlled 12-item package; held until the owner's handset-build trigger. Legacy Q14/Q21 replacement wording is superseded. | **Partially Implemented** | Production Run #1967 shows selected grade-grid behavior; the full 12-item acceptance set, PR #2 integration and physical print acceptance are not established. |
| License Center | §4.9; inventory INV-NEW-100 | Phase 3 Arabic RTL administration dashboard and license lifecycle, Trial/Base/Pro entitlements, users/devices/codes, signed certificates, security, audit and recovery. | **Not Implemented** | Roadmap and inventory define scope only; no dashboard/API/certificate/entitlement implementation is evidenced. |
| Legacy Checkpoint Level 2 | §4.3; inventory INV-NEW-090 | Phase 3 feature-level parity and teacher acceptance across workflows, persistence, assets, pagination, PDF/print and handset evidence. Distinct from engine/system L2. | **Not Implemented** | No complete parity matrix and owner acceptance evidence are recorded. |
| Phase 3 entry and opening | §4.1; approved Phase 2 baseline | Phase 3 remains CLOSED until Phase 2 closure and explicit owner opening. | **Not Implemented** (not opened) | No authorization to open Phase 3 exists. This is a gate state, not a claim that an approved production task was attempted. |

### 36.4 Explicit evidence boundaries and decisions retained

1. **Round 030 — PDF import:** the controlling assignment is PDF & Print for PDF selection, parsing, page extraction and rasterization; E6 owns the lifecycle of the resulting page-image assets. This is an ownership decision, not proof of parser, asset lifecycle, renderer or print completion.
2. **Round 041 — long question:** the entire question moves when it does not fit the remaining page area; splitting is permitted only when it exceeds a full printable page, with paragraph/line-boundary splitting and identity/order/content preservation. The requirement is accepted; implementation remains unverified.
3. **Run #34:** exact-head CI success on the isolated E1 minimum-core branch only. It does not prove merge, production integration, PDF regression, Android-device behavior or E1→E2 owner acceptance.
4. **Run #1967:** frozen production reference at commit `217a9cb4169d6d64522e8ecfdbcd16417408a039`, with the recorded successful run ID `49396762311`. It supports only the specific production behavior and evidence already recorded against it; it does not establish untested device/PDF/print behavior or full Phase 3 completion.
5. **Classification correction:** the fourth state is `Completed and Sufficiently Verified`. The bounded three-level/cross-boundary audit and five shared-system architecture audit may use that state for their audit outputs only. The 12 inherited Phase 3 engine/system technical items contain **zero** items with sufficient implementation verification; all 12 remain technically incomplete.
6. **Round 040 attribution correction:** Round 040 is only a diagnostic/snapshot/historical-ref classification round. The status basis for Command & History is functional register CF-04; Persistence uses G6 and its technical findings; Page Flow uses CF-06 and its L1/L2 findings. No implementation status in this appendix is attributed to Round 040.
7. The test/exam grade-catalog conflict remains pending decision; the stale filename-only creation-screen wording remains superseded by the current owner-confirmed flow. The grade-grid Q14/Q21 replacement wording remains superseded by the owner-approved no-question-slot-displacement rule.
8. The E5 C1–C4/F1–F4 scope is retained. Curriculum and technology/renderer proof gates remain open; JSME is not reinstated as a release-one dependency.
9. The current source evidence is not a fresh full code audit. Statuses that depend on device, PDF, print, recovery, production integration or physical acceptance remain at the conservative state shown above.

### 36.5 Final no-omission reconciliation and handoff boundaries

**Reconciled Phase 2 scope families:** E1 minimum implementation; E2–E7 research/specification/contracts/PoCs; the five shared systems (including PDF & Print); Remote Release & Update Gate; Legacy Checkpoint Level 1; three teacher-feature architecture preparations; YouTube Source 01 architecture preparation; mandatory E3/E5 technology gates; future-compatibility foundations; and the Phase 2 exit/owner-acceptance gates.

**Reconciled Phase 3 scope families:** remaining E1 production scope; full E2–E7 production scope; production completion of the five shared systems (including PDF & Print); Legacy Checkpoint Level 2; three teacher implementation packages; YouTube Sources 01, 02 and 03; Test/Exam creation and project lifecycle; Grade Grid / multi-page total package; License Center/commercialization; long-question pagination; and cross-package acceptance/Phase 3 opening gates.

**No-omission outcome for the extracted Phase 2/Phase 3 scope:** Every identified primary work family above has a source/location, scope or decision state, five-state execution classification, and evidence boundary in §§36.1–36.3. The 12 inherited Phase 3 engine/system rows are individually traceable. No item is silently dropped because its implementation is partial, held, superseded, pending a decision or gated. Historical and conflicting statements remain visible in §5 and the relevant addenda.

**Items handed to Stage D (without changing their Phase 2/Phase 3 ownership):**
- Supplementary teacher requests, external YouTube/reference-derived feature details, scattered functional requirements, design/research proposals, evidence/experiments and other appendices not yet fully source-classified.
- Any newly discovered supplementary item must be classified by source authority and status; Stage D must not silently convert a proposal or reference into a binding requirement or duplicate a scope item already crosswalked here.
- Stage D is an additional-source inventory, not permission to re-open settled implementation investigations or to reassign the core Phase 2/Phase 3 scope.

**Outside the remaining Stage C work boundary / closed as work queues:**
- The Round 058 Build-main/Legacy-main path-difference work queue is closed under the user's direction. Its completed 13+7 bounded path reconciliation remains historical evidence; no more path-by-path continuation is authorized merely to exhaust unrelated historical deltas.
- The Round 144 Build-main/frozen-Run-1967 difference queue is stopped/closed as a workstream under the user's direction. Historical source differences are carried only when a recorded item materially changes Phase 2/Phase 3 scope, an owner decision, a required gate or an implementation-state classification.
- Other historical code/branch differences that do not change the extracted Phase 2/Phase 3 scope, decision, gate or evidence classification are provenance only and are not new Stage C work items.
- No code-level re-audit, test/CI rerun, device/PDF/print operation, merge, implementation, Phase 3 opening, roadmap construction, Work Package decomposition or Phase 4 approval is included.

**Documented consistency notes (history preserved; no historical entries renumbered or deleted):**
1. The progress log contains duplicate appearances of Round 080, Round 083 and Round 084. These are overlapping/duplicate log entries, not additional unique rounds or evidence units. Preserve both appearances and do not count them twice.
2. The old top summary says 294 SRC; Round 148 and the latest cumulative inventory snapshot establish 295 unique SRC identifiers (104 SRC-OLD + 191 SRC-NEW). The current reference count is therefore corrected to **295 SRC**. No inventory record was changed in this closure step.
3. This extraction document's prior appended source/branch evidence ended at Round 042. The progress log continued through Round 148. This appendix consolidates the subsequent approved decisions and evidence crosswalks for closure; it does not rewrite or delete the historical stopping point at Round 042.
4. Preparation documents are intentionally distributed across refs: this extraction and progress log are on `docs/roadmap-preparation-package`; the cumulative inventory and Functional Audit Register remain on `phase-2-engine-map`. This is a documented branch-layout fact, not a missing-file or authority defect. No files on `phase-2-engine-map` are changed here.
5. The historical R0=91%, R1=99%, R2=99%, R3–R9=PARTIAL and overall 85% figures remain a prior snapshot, not a current recalculated measure. No new percentage or denominator is inferred.

**Stage C gate submission — Pass with documented exceptions, pending owner decision:** For the identified controlling Phase 2/Phase 3 scope sources and recorded inventory items, the crosswalk supplies source/location, scope/decision status and an evidence-bounded five-state execution classification, and records the known conflicts, supersessions and carry-forwards. This meets the traceability form of methodology §C/line 224 for that identified scope. **Documented exception:** the cumulative dual-repository source inventory remains historically recorded at 85% (R0–R9 statuses as previously reported), and this closure round does not claim a fresh exhaustive semantic census of every historical branch/ref, PR/issue attachment or repository artifact. Such unrelated historical deltas are excluded only where they do not change a Phase 2/Phase 3 requirement, decision, gate or execution classification; any newly identified scope-changing evidence must be routed back for correction. The current-head code/device/PDF/print acceptance gaps are explicitly classified rather than inferred. This is a **request for Project Owner review and decision on the documented exception**, not a declaration that Stage C is approved/closed. Stage D remains blocked until the user explicitly approves this gate.
