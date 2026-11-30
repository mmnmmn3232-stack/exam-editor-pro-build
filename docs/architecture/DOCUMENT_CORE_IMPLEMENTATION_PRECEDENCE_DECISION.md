# Document Core — Implementation Precedence Decision

**Date:** 2026-11-29  
**Branch:** `phase-2-engine-map`  
**Status:** Architectural decision analysis — proposed precedence, pending project-owner approval  
**Scope:** Determine the prerequisites and concurrency boundaries for beginning Document Core. This document does not approve implementation commencement, APIs, schemas, or a Phase 3 schedule.

---

## 1. Decision question

Should Document Core:

1. begin before the other engines;
2. wait until a specific foundation is resolved; or
3. begin in parallel with selected foundational work?

The decision must distinguish between:
- establishing Core's authority and general document invariants;
- finalizing contracts that Core depends on;
- integrating the engines and shared systems into a complete accepted-document lifecycle.

These are separate milestones. Treating them as one milestone would either delay Core unnecessarily or force unresolved engine assumptions into its foundational contract.

## 2. Proposed decision

**Recommended precedence: begin Document Core foundation in parallel with a bounded set of prerequisite-contract activities, rather than starting it in isolation or waiting for those engines to be fully implemented.**

The parallel prerequisite set is:

- **E1 — Page & Canvas:** settle the minimum canonical page-space and coordinate contract needed by persisted document content.
- **E6 — Assets:** settle stable asset identity, reference semantics, and ownership of the asset lifecycle.
- **E7 — Exam & Question:** settle minimum logical question identity and the relationships between a logical question and its visual/page fragments.
- **Command & History:** define its responsibility boundary and the hand-off between a proposed change, Core's acceptance decision, and history recording.

Core may establish its general document authority, document identity/revision concepts, validation boundary, and accepted-state model while these bounded contracts are being resolved. Core must not freeze the affected spatial, asset-reference, or question-structure details before the corresponding minimum contracts are agreed.

**Persistence is a parallel engineering concern, not a prerequisite to starting Core.** Its final integration must persist the state accepted by Core. It must not independently validate or accept document mutations.

**E2, E3, E4, and E5 are not prerequisites to establishing the general Core foundation.** They own specialized content semantics and must integrate their validation and typed content with Core when their content is admitted into a document. E2 has an additional relationship to text measurement and page flow; that relationship matters to complete multi-page composition, but does not make completion of the Text Engine a prerequisite for beginning Core.

This is a proposed precedence decision for review. It is not authorization to begin implementation.

## 3. Evidence basis and confidence

The assessment below separates source-observed facts from architectural conclusions. Source inspection does not prove runtime behavior, and authored PoCs are not treated as executed or production-ready.

### 3.1 E1 — Page & Canvas

**Observed evidence**

- The current `ExamPage` model stores page width and height as doubles, with defaults of 595 × 842; see `lib/models/exam_document.dart`, lines 170–188.
- `ExamElement` stores x, y, width, and height as doubles; see the same file, lines 191–238.
- The E1 research explicitly requires the Core contract to define page origin, axis direction, units, precision, and conversion rules. It also distinguishes canonical document coordinates from transient viewport/camera state; see `docs/architecture/UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md`, sections 3–4.
- The research treats the A4 dimensions as a PDF mapping reference and says the final coordinate contract must be defined before implementation. The existing rounded dimensions do not, by themselves, settle the complete contract.

**Implication for Core**

Core needs a stable page-space representation to validate page-bound content and preserve deterministic document meaning. It cannot finalize all spatial invariants while origin, axis direction, unit/precision policy, and conversion rules remain unresolved.

**Precedence conclusion**

Resolve the minimum canonical page-space contract before freezing Core's spatial validation rules. This work can proceed concurrently with Core's general foundation. E1's complete camera, gesture, selection, rendering, and performance implementation is not a prerequisite.

### 3.2 E6 — Assets

**Observed evidence**

- Production `ExamElement` currently stores a generic `content` string; the model does not expose a separate production asset identifier/reference field. See `lib/models/exam_document.dart`, lines 191–222.
- The backup service identifies image and PDF-background assets through paths stored in element content, reads the files, and replaces the path with an embedded backup representation; see `lib/data/backup_service.dart`, lines 16–48.
- During restore, the service writes restored files and rewrites content paths before saving the reconstructed document; see lines 64–107.
- `test/engine_poc/assets_registry_poc_test.dart` defines a research-only in-memory registry with IDs, duplicate-ID rejection, and missing-reference behavior. Its comments explicitly identify it as a portable PoC record, not the production asset schema.

**Implication for Core**

Core must be able to validate references to assets without taking ownership of physical file storage or lifecycle. A path is not a durable asset identity: restored files may have different paths while representing the same logical asset.

**Precedence conclusion**

E6 must settle the minimum stable identity and reference contract before Core's final asset-reference validation is frozen. The production registry and complete lifecycle can be developed in parallel with Core. Core owns document-level reference consistency; E6 owns asset identity, resolution, storage lifecycle, and asset-specific integrity.

### 3.3 E7 — Exam & Question

**Observed evidence**

- The production document model stores pages and elements. Elements have an `id` and `type`, and also optional `questionGroupId`, `segmentIndex`, and `segmentCount`; see `lib/models/exam_document.dart`, lines 170–238.
- Those segment fields can associate visual fragments, but the current model does not by itself demonstrate a complete typed logical-question entity with all required semantic relationships.
- The Phase 2 audit lists typed domain-model research and a PoC, while contracts and legacy migration tests remain pending; see `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md`, lines 33–46.
- The audit's closure checklist still calls for the canonical document model, cross-engine mutation contracts, stable IDs, and migration strategy; see lines 114–127.

**Implication for Core**

Core can establish general document identity, revision, and acceptance authority without waiting for every question type or numbering rule. However, a document-level validator cannot claim complete exam/question integrity until the minimum logical-question identity and fragment relationship are defined.

**Precedence conclusion**

Resolve the minimum question identity and relationship contract alongside Core foundation. Do not wait for the full E7 engine implementation. Full exam semantics, numbering, marks, page-flow policy, and specialized question types integrate progressively through E7's ownership.

### 3.4 Command & History

**Observed evidence**

- The E1 research says interaction previews are transient and accepted mutations should cross a shared command boundary; it assigns Undo/Redo and coalescing to shared Command/History rather than the canvas; see `docs/architecture/UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md`, section 4.
- The research also states that Canvas must not become the canonical document model or write SQLite; its command bridge emits typed intents to the shared Core/command-history boundary; see sections 1 and 10.
- In the inspected production paths, editor changes, legacy import, and backup restore reach persistence through separate flows. For example, legacy import calls `ExamDatabase.instance.save(document)` directly; see `lib/data/legacy_import_service.dart`, around the document-save operation. Backup restore also calls the database save directly; see `lib/data/backup_service.dart`, lines 98–107.
- The inspected database save operation is a direct replace-style write; see `lib/data/exam_database.dart`, lines 47–50. These inspected paths do not demonstrate a single shared command/acceptance boundary.

**Implication for Core**

Core must be the authority that decides whether a proposed document state is acceptable. Command & History coordinates mutation intent, command execution, ordering, undo/redo, and history. It must not silently become a second document validator or acceptance authority.

The exact command lifecycle, transaction boundary, failure recovery, and history persistence strategy remain design work. The current source inspection is not evidence that these mechanisms already exist in production.

**Precedence conclusion**

Define the responsibility boundary and acceptance hand-off before integrating mutation paths. This boundary work must proceed in parallel with Core foundation. A complete Undo/Redo implementation is not a prerequisite to starting Core, but Core must not be designed as though commands and history can be attached later without affecting its mutation lifecycle.

### 3.5 Persistence

**Observed evidence**

- `ExamDatabase.save` serializes the supplied `ExamDocument` and writes it using `ConflictAlgorithm.replace`; see `lib/data/exam_database.dart`, lines 47–50.
- The inspected method does not itself show document-semantic validation, command/history coordination, or asset transaction coordination.
- Backup restore reconstructs files and then saves documents through the database; see `lib/data/backup_service.dart`, lines 64–107.
- Legacy import likewise creates a document and saves it directly; see `lib/data/legacy_import_service.dart`, at the final document-save operation.

**Implication for Core**

Persistence stores and retrieves document state. It must not decide whether a mutation is valid or accepted. The authoritative save input should be a Core-accepted state, with the required consistency guarantees for related assets and metadata.

**Precedence conclusion**

Persistence does not block Core foundation. Persistence design and implementation can proceed in parallel once the accepted-state boundary and data ownership are sufficiently clear. Final integration and recovery guarantees follow the definition of the common mutation/acceptance path.

### 3.6 E2–E5 — Specialized content engines

**Observed relationship**

E2 owns text shaping, rich-text semantics, caret/selection, and measurement. E3 owns mathematics and matrices; E4 owns geometric semantics; E5 owns chemistry notation and structures. Their specialized content must remain owned and validated by the respective engines rather than being reimplemented inside Core.

E2 also contributes text measurement to page composition and therefore participates in complete Page Flow. That does not make a finished Text Engine a prerequisite for Core's general document authority.

**Precedence conclusion**

E2–E5 are not gates for beginning Core's general foundation. Their typed-content and validation adapters must be integrated before Core can claim complete acceptance coverage for documents containing their respective content. Their production implementation remains governed by the approved Phase 2/Phase 3 boundary.

---

## 4. Dependency and authority model

The arrows below represent responsibility and information flow, not approved APIs or a finalized call graph.

```text
E1 / E2 / E3 / E4 / E5 / E6 / E7
        |  domain-specific intents and validation results
        v
Command & History
        |  coordinates the proposed mutation / command lifecycle
        v
Document Core
        |  validates document-wide invariants and accepts/rejects state
        v
Persistence
        |  stores and retrieves accepted document state

E6 Assets <----> Document Core
  E6 owns asset identity, resolution and lifecycle.
  Core owns consistency of asset references within the document.

PDF & Print reads an accepted/canonical document representation
and produces output; it is not a document-acceptance authority.
```

### Authority rules

| Concern | Owner | Boundary |
|---|---|---|
| Page-space and viewport interaction | E1 | E1 defines spatial/interaction behavior; transient camera state is not canonical document state. |
| Specialized content meaning | E2–E5 | Each engine validates its own content semantics. |
| Asset identity and lifecycle | E6 | Core checks document references; E6 resolves and manages the assets. |
| Logical question and exam semantics | E7 | Core checks document-wide consistency; E7 owns exam/question rules. |
| Mutation orchestration and history | Command & History | Coordinates commands and history; does not own final document acceptance. |
| Document-wide invariants and acceptance | Document Core | Sole final authority for accepting a new canonical document state. |
| Durable storage and retrieval | Persistence | Stores accepted state; does not independently accept mutations. |
| Rendered/exported output | PDF & Print | Consumes canonical document state; does not redefine it. |

**Important distinction:** Command & History may coordinate the route by which a change is proposed and applied, but Core decides whether the resulting document state is accepted. Persistence records that accepted state. These responsibilities must not be collapsed into one component.

## 5. Precedence matrix

| Party | Must be resolved before the affected Core contract is frozen | Can proceed in parallel with Core foundation | Required at later integration |
|---|---|---|---|
| E1 | Minimum page-space contract: origin, axes, units, precision, page bounds and conversion policy | Camera, gestures, selection, rendering, performance work | Apply spatial invariants to accepted mutations; verify coordinate round trips and export independence |
| E6 | Stable asset identity and reference semantics; ownership boundary | Registry implementation, file lifecycle, import, deduplication and recovery research | Validate document references and coordinate asset/document consistency during save, backup and restore |
| E7 | Minimum logical-question identity and fragment/relationship semantics | Typed question model, question types and detailed exam rules | Validate complete exam/question structures, numbering, marks and page-flow relationships |
| Command & History | Responsibility boundary and explicit acceptance hand-off to Core | Command model, history model, coalescing and Undo/Redo design | Route all mutation sources through the agreed lifecycle; test ordering, undo/redo and failure behavior |
| Persistence | Separation of storage from validation/acceptance; accepted-state input boundary | Database evolution, serialization, migrations and recovery design | Persist accepted revisions and provide consistency/recovery guarantees |
| E2 | No prerequisite for general Core foundation; text identity/measurement interface must be defined before text-dependent acceptance is finalized | Text model, shaping, RTL and measurement research | Integrate text validation and text-driven page-flow behavior |
| E3 | No prerequisite for general Core foundation | Math/Matrix model and specialized validation research | Integrate math/matrix typed content and validation |
| E4 | No prerequisite for general Core foundation | Geometry model and construction research | Integrate geometry-specific typed content and validation |
| E5 | No prerequisite for general Core foundation | Chemistry model, notation and structure research | Integrate chemistry typed content and validation |
| PDF & Print | No prerequisite for Core authority; canonical document/output boundary must be respected | Renderer and print-fidelity research | Consume accepted canonical state and verify deterministic output |

## 6. Recommended staged sequence

This is a dependency sequence for review, not a global ordering of the seven engines.

### Stage A — Parallel foundation decisions

Resolve the minimum prerequisites in parallel:

1. E1 page-space contract.
2. E6 stable asset identity and reference contract.
3. E7 logical-question identity and fragment relationship contract.
4. Command & History responsibility boundary and Core acceptance hand-off.

In parallel, Persistence may define its storage boundary and migration/recovery constraints, provided it does not invent a competing acceptance authority.

### Stage B — Establish Document Core foundation

Once the affected minimum contracts are available (or explicitly marked as provisional with bounded extension points), establish Core's general responsibilities:

- canonical document identity and accepted-state ownership;
- document-wide invariants and validation boundary;
- revision/change semantics needed by the mutation lifecycle;
- explicit acceptance/rejection boundary;
- separation of canonical document state from transient editor state;
- integration points for engine-owned typed content and managed asset references.

Do not freeze unresolved E1/E6/E7 details by guessing. A provisional extension point is acceptable only if its limits and closure condition are recorded.

### Stage C — Integrate the common mutation lifecycle

Connect engine intents and Command & History to Core's acceptance decision. Ensure editor interaction, import, restore, and other mutation sources cannot bypass the agreed acceptance boundary.

Define the transaction and failure semantics across document data and related assets. The architecture must specify what happens if a multi-part operation partially succeeds; the current source does not establish this guarantee.

### Stage D — Integrate Persistence and asset consistency

Persist only accepted canonical states. Integrate document serialization, schema migration, asset resolution, backup/restore, and recovery with explicit consistency rules.

### Stage E — Validate complete-document acceptance

Verify the common lifecycle against representative cases:

- ordinary edits and rejected invalid mutations;
- multi-page documents and page-space boundaries;
- logical questions spanning visual fragments;
- managed assets, missing references, and asset replacement;
- import and backup/restore;
- history/undo/redo and interrupted or failed operations;
- PDF/Print output derived independently from transient viewport state.

E2–E5 specialized validation is included as each typed-content contract becomes available. Passing general Core tests alone must not be described as full exam-content acceptance coverage.

## 7. Open gaps and gates

The following gaps prevent the proposed sequence from becoming a fully specified implementation plan:

| Gap | Why it matters | Closure evidence required |
|---|---|---|
| E1 coordinate contract is not fully settled | Core cannot safely freeze spatial validation or persisted geometry assumptions | Explicit approved page origin, axes, units, precision, bounds, and conversion contract; transform and round-trip evidence |
| E6 production asset identity is not established | File paths are not stable logical identities; document references cannot yet be validated robustly | Production registry/reference model, lifecycle ownership, missing/duplicate behavior, backup/restore and failure-consistency evidence |
| E7 typed logical-question model is incomplete | Element/segment IDs alone do not establish full question semantics | Approved question identity, fragment ownership/order, relationship and migration rules |
| Command & History lifecycle is not fully specified | Mutation routing, acceptance hand-off, history and failure behavior could diverge across entry points | Explicit responsibility contract, command lifecycle, history semantics, and failure/rollback/recovery policy |
| Persistence consistency strategy is incomplete | A database write does not prove atomic consistency across document and asset operations | Accepted-state persistence contract, migration/recovery behavior, and defined partial-failure handling |
| Specialized engine adapters remain open | Core cannot claim complete validation for content it does not understand | Typed-content integration and engine-owned validation contracts for E2–E5 |
| Runtime and device evidence remains pending | Source inspection and authored PoCs do not establish runtime correctness | Executed test results, relevant Android/device evidence, and recorded acceptance outcomes |

### Gate interpretation

- **Gate to begin Core foundation:** the four parallel activities in Stage A must have owners and explicit bounded deliverables. The general Core skeleton may begin while those deliverables are being resolved, but affected contracts must remain unfrozen.
- **Gate to freeze Core's spatial, asset, and question validation contracts:** the corresponding E1, E6, and E7 minimum contracts must be approved.
- **Gate to integrate all mutation sources:** the Command & History acceptance hand-off and failure semantics must be explicit.
- **Gate to claim durable accepted-document lifecycle:** Persistence, asset consistency, migration, backup/restore, and recovery must have defined and tested behavior.
- **Gate to claim complete exam-document acceptance:** all relevant specialized content contracts and validators must be integrated.

## 8. What this decision does not authorize

This document does not:

- authorize starting Phase 3 or production implementation;
- close Phase 2 or any of the seven engines;
- approve final APIs, classes, schemas, serialization formats, or database migrations;
- approve a dependency or technology selection;
- authorize changing the approved Phase 2 scope or its implementation boundary;
- reorder all seven engines into a general implementation sequence;
- treat written PoCs as executed tests;
- change the approved exam header/template or grading behavior.

The existing Phase 2 roadmap and engine research remain authoritative for their respective scope and status.

## 9. Final recommendation for project-owner review

The evidence does not support either extreme:

- **Not Core-first in isolation:** that would risk freezing page geometry, asset references, and question relationships before their owners settle the minimum contracts.
- **Not wait-for-all-engines:** that would delay the general document authority until unrelated specialized engines are fully implemented.
- **Recommended: bounded parallel foundation:** begin Core's general foundation alongside the minimum E1/E6/E7 and Command & History decisions; integrate Persistence and the complete mutation/asset lifecycle after the acceptance boundary is clear.

**Proposed decision statement**

> Document Core should be established in parallel with the resolution of the minimum foundational contracts owned by E1, E6, and E7, and with the definition of the Command & History hand-off to Core's acceptance authority. Completion of those engines is not a prerequisite to beginning Core. Persistence may be developed in parallel but must ultimately store Core-accepted state. E2–E5 integrate their specialized content validation without blocking the general Core foundation. The final implementation order remains subject to explicit project-owner approval.

---

## 10. Evidence references

All repository references below target `phase-2-engine-map` in `mmnmmn3232-stack/exam-editor-pro-build`.

1. [Updated Phase 2 Engine Map Research](UPDATED_PHASE_2_ENGINE_MAP_RESEARCH.md) — E1 ownership, coordinate contract, transient interaction state, command boundary, and cross-engine architecture.
2. [Phase 2 Roadmap Progress Audit](PHASE-2_ROADMAP_PROGRESS_AUDIT.md) — seven-engine scope, research status, phase boundaries, closure checklist, and authored-vs-executed evidence distinction.
3. [Exam document model](../../lib/models/exam_document.dart) — `ExamDocument`, `ExamPage`, `ExamElement`, spatial fields, and question fragment fields.
4. [Exam database](../../lib/data/exam_database.dart) — current save semantics.
5. [Backup service](../../lib/data/backup_service.dart) — asset path handling and restore/save sequence.
6. [Legacy import service](../../lib/data/legacy_import_service.dart) — direct document persistence from import.
7. [Assets registry PoC](../../test/engine_poc/assets_registry_poc_test.dart) — research-only stable-ID registry behavior; not production implementation.
8. [Question layout](../../lib/features/editor/question_layout.dart) — current text measurement helper; not a complete E2/Page Flow contract.
9. [PDF export service](../../lib/data/exam_pdf_export_service.dart) — current PDF capture and embedded project payload path; not proof of a finalized canonical renderer contract.

**Evidence limitation:** conclusions about current implementation are bounded to the cited files and inspected paths. Absence of a mechanism in those inspected paths is not a claim that no related code exists anywhere else in the repository. Runtime behavior is not asserted unless separately evidenced by executed tests.


## 11. Owner-approved admission authority principle — 2026-11-30

The project owner approved **DC-ADM-001**, recorded in [PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md](PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md): Document Core coordinates and issues the sole final admission decision; E1–E7 retain their own domain validation rules; Persistence stores only the exact candidate/version covered by a valid Core decision and remains responsible for durable transaction and storage integrity.

The accepted snapshot must be immutable or safely isolated. Candidate mutation invalidates admission. The detailed contract must address decision-to-candidate identity/revision/fingerprint binding and concurrency-safe commit-time verification to prevent stale-decision/TOCTOU defects. This principle does not select the concrete fingerprint, API, token, transaction or concurrency implementation.

This owner-approved principle refines the earlier proposed sequencing/hand-off model; it does not approve the detailed technical contract or implementation order, and it does not change any existing phase gate or authorize implementation/verification.

**Change boundary:** documentation-only decision synchronization. No code, schema, tests, CI, build or migration changed or executed.

 
## 12. Document Admission Contract proposal — sequencing effect (2026-11-30)

The detailed design companion [DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md](DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md), DAC-DC-001 v0.1, now describes the proposed candidate/validator/receipt/Persistence contracts and evidence obligations. It records the current inspected direct-save paths and the unresolved E6 restore asset-staging coordination.

This proposal refines the technical design needed after DC-ADM-001; it does **not** amend or approve the previously recorded implementation-precedence decision, authorize a new execution order, or permit implementation. The full producer/write graph and owner-validator contracts remain to be reconciled with the approved Phase 2 scope.

No implementation, tests, CI, build, migration, or runtime verification was performed or authorized. Document Core remains OPEN.
