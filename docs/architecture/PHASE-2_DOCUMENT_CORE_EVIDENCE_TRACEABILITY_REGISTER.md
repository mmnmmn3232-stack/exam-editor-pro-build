# Phase 2 — Document Core Evidence & Approval Traceability Register

**Record type:** Governance / evidence traceability  
**Date:** 2026-11-30  
**Branch:** `phase-2-engine-map`  
**Baseline HEAD before this record:** `393054fba88aac9417e6f4702dd72707cee33776`  
**Overall disposition:** Document Core **OPEN** — L1 **NOT MET** / L2 **NOT MET** / L3 **NOT ASSESSABLE AS APPROVED SCOPE**

## 1. Purpose and control rules

This register consolidates the traceability needed to review Document Core closure evidence. It identifies, for each proposed Core exit gate, (a) the accountable system owner, (b) the evidence source or evidence still required, (c) the current evidence state, (d) the authority that may accept the evidence or approve the scope, and (e) the boundary that prevents responsibility from being transferred to another owner.

This is a documentation and governance artifact only. It is **not** an implementation backlog, test plan authorization, technical contract, release commitment, or declaration of closure.

Apply these rules:

1. **Owner role is not an individual assignment.** The repository records system-level accountability but does not identify named individuals for every gate. No personal owner is inferred or invented. A named delegate is recorded only by an explicit owner decision.
2. **Evidence source is not evidence completion.** A source file, authored test, fixture, or audit statement is not a passing execution result.
3. **Evidence is revision- and scope-bound.** Any future execution record must identify the exact commit, command/workflow, completed step, result, and relevant source/test revision. Manual acceptance must identify the workflow and platform actually checked.
4. **Approval is distinct from implementation.** Project-owner approval of a roadmap gate does not prove implementation, promote a requirement, approve a detailed contract, or authorize execution.
5. **No ownership transfer.** Core validates document-level structure and references within its approved responsibility. Engine and shared-system owners retain their domain semantics, resources, orchestration, storage, layout, and output responsibilities.
6. **No silent scope expansion.** Proposed requirements remain proposed. The twenty DC-L2 criteria remain a cross-system traceability index, not twenty Core-owned deliverables.

## 2. C-L2-A…E traceability matrix

The five C-L2 gates below remain a **proposed minimum decomposition** until the project owner explicitly approves, revises, or rejects their roadmap boundary. Their inclusion here does not make them binding acceptance criteria.

| Gate / criterion | Accountable owner | Evidence sources / evidence required | Current evidence state | Evidence acceptance / scope authority | Ownership boundary and non-claim |
|---|---|---|---|---|---|
| **C-L2-A — Canonical envelope and admission** | **Document Core** for document envelope/version interpretation, document-level validation, and the Core accept/reject result. | Existing source baseline: `lib/models/exam_document.dart`, `lib/data/exam_database.dart`, and the editor/create/import/restore paths inventoried in the Functional Audit §§5.1–5.2. Required closure evidence: traced candidate path for each in-scope producer; Core-owned invariant matrix; positive/negative acceptance assertions; proof that only Core-accepted state proceeds to canonical commit. | **NOT MET / not evidenced in production.** A generic document model and direct persistence paths are present; no common Core admission boundary is evidenced. Authored model tests are not Core-admission proof and were not executed in this audit. | Project owner approves the C-L2-A scope boundary. Document Core owner supplies the Core evidence. The relevant integration owners attest their hand-offs; the project owner accepts the closure package. | E2–E7 retain typed-payload meaning and domain validation; Command & History owns command lifecycle/dispatch; Persistence owns durable commit/transactions. Core acceptance is not a database commit or cross-resource atomicity guarantee. |
| **C-L2-B — Identity and relationship integrity** | **Document Core** for document identity, approved Core-owned entity identity, document-wide uniqueness, and graph/reference integrity. **E1/E6/E7** retain their respective domain identity contracts. | Existing source: `lib/models/exam_document.dart` and the identity/lifecycle findings in Working Audit §§39–44 and Functional Audit §§5, 9–10. Required closure evidence: approved entity/identity ownership map; approved uniqueness scopes; traceable reference graph; duplicate/missing-reference/invalid-relationship rejection evidence; owner-issued external ID integration evidence. | **PARTIAL / NOT MET.** Document and element IDs exist; Page identity and first-class Question/Part/Asset identity integration are incomplete or not evidenced in the inspected production model. | Project owner approves the Core gate boundary and any Core-owned identity contract. E1, E6, and E7 owners approve/attest their own identity and reference contracts. The project owner accepts the integrated closure evidence. | E1 owns page-space/geometry semantics; E6 owns stable AssetId issuance, asset registry, bytes and lifecycle; E7 owns Question/Part/Grade identity and meaning. Core consumes opaque owner-issued references and validates document-level integrity; it does not mint or redefine external IDs. |
| **C-L2-C — Serialization and schema evolution** | **Document Core** for canonical serialization/deserialization and document-schema version interpretation. **Persistence** owns database schema, database transactions, and durable recovery. | Existing source: `lib/models/exam_document.dart`, `lib/data/exam_database.dart`; authored tests inventoried in Functional Audit §6. Required closure evidence: approved document envelope/version policy; supported-version and unknown-version behavior; non-destructive round-trip and migration evidence for Core-owned data; explicit separation of document schema from SQLite schema; exact revision-bound execution results when later authorized. | **PARTIAL / NOT MET.** A document schema marker/default of 1 and basic map round-trip tests exist. No complete document-version migration chain or unknown-field/version policy is evidenced. Test sources were not executed in this audit. | Project owner approves the roadmap gate; Core owner supplies document serialization/version evidence; Persistence owner accepts DB schema/transaction/recovery evidence within Persistence scope. | SQLite DB version 2 and its v1→v2 migration are Persistence evidence, not proof of document JSON migration. E2–E7/E6 retain typed payload/resource migration. No physical schema or migration algorithm is approved by this register. |
| **C-L2-D — Legacy compatibility and source preservation** | **Document Core** for mapping/preservation of document-owned fields and relationships. **Persistence** owns authentic DB/backup acquisition and DB migration; **E6** owns asset restoration; domain owners retain typed payload interpretation. | Existing source: `lib/data/legacy_import_service.dart`, `lib/data/backup_service.dart`, `lib/models/exam_document.dart`; synthetic fixture inventory and provenance limits in Functional Audit §6; Working Audit §§48 and 53. Required closure evidence: provenance-backed authentic historical samples; exact source release and DB/document/backup versions; read/restore and data-integrity results; source-preservation/mapping report; bounded supported-version statement and explicit unknown/malformed-version behavior. | **NOT VERIFIED.** Current source reveals DB schema v2 and one explicit DB v1→v2 edge; document schema marker/default 1; selected synthetic fixtures only. No certified historical compatibility range or authentic historical corpus is established. REQ-DATA-005 remains **APPROVED + VERIFY**. | Project owner approves any narrowed compatibility claim or separately authorizes a verification scope. Persistence, E6, and relevant domain owners attest their respective evidence. The project owner accepts any product-level compatibility statement. | Synthetic model-shaped fixtures are not authentic DB/backup evidence. Core does not claim DB migration, asset reconstruction, or whole-product legacy parity. No compatibility range may be inferred from current markers alone. |
| **C-L2-E — Candidate validation and final acceptance** | **Document Core** for final document-level accept/reject decision. Each producer/orchestrator owns candidate construction and operation semantics; each receiving system owns its hand-off. | Existing lifecycle map: Working Audit §§39–40 and 49; Functional Audit §5.2. In-scope routes inventoried include editor save, new-document creation, legacy import, backup restore, generic PDF import, and embedded editable-PDF replace-content. Required closure evidence: route-by-route source trace from producer to one Core admission point; accept/reject outcomes; proof of no bypass to canonical persistence; separately scoped integration and recovery evidence. | **NOT MET / bypasses observed.** The inspected production routes include direct persistence paths without a common Core acceptance boundary. Route mapping exists as audit evidence, not as proof of a corrected implementation. | Project owner approves the gate boundary. Core owner attests Core decisions; producer/orchestration owners attest candidate hand-offs; Persistence attests accepted-state storage; E6 attests resource staging/integrity where applicable. Project owner accepts the integrated closure package. | Command & History owns command lifecycle, undo/redo and orchestration; Persistence owns commit/recovery; E6 owns resource staging; Page Flow owns pagination/fragment mapping; E7 owns semantic question operations. Core does not absorb these responsibilities. |

## 3. Cross-owner evidence and approval register

These are dependency and evidence responsibilities, not additional Core gates or Core-owned implementation deliverables.

| Owner | Evidence or decision supplied by that owner | Current boundary / approval status | What Core may claim |
|---|---|---|---|
| **E1 — Page & Canvas** | Page-space origin, axes, units, precision, bounds, geometry and legacy interpretation contract; integration evidence where applicable. | Technical page-space contract remains a dependency. | Core owns canonical Page identity and document graph integrity only within the approved boundary; E1 owns geometry and interaction semantics. |
| **E2 — Text** | Versioned typed-text payload and owner-side validity contract; integration evidence. | Owner-side typed contract/evidence required for full typed-content admission. | Core validates the declared envelope/version and document references, not text semantics. |
| **E3 — Mathematics & Matrix** | Versioned typed math/matrix payload contract and owner-side validation evidence. | Owner-side typed contract/evidence required. | Core validates envelope/version and graph references, not mathematical meaning. |
| **E4 — Geometry** | Versioned typed geometry payload contract and owner-side validation evidence. | Owner-side typed contract/evidence required. | Core validates envelope/version and graph references, not construction semantics. |
| **E5 — Chemistry** | Approved E5 payload boundary and integration evidence. | Preserve the approved payload boundary; production integration evidence remains distinct. | Core preserves the declared typed object and validation provenance; it does not become the chemistry validator. |
| **E6 — Assets** | Production integration evidence for stable AssetId references, catalog/transaction hand-off and managed-asset lifecycle. | AssetId/reference/lifecycle principles and E6 L1/L2/L3 allocation are already owner-approved at specification level. Concrete ID generation/collision, physical catalog/schema/transaction details and production integration remain open. | Core validates document-level AssetId reference and graph integrity. E6 owns ID issuance, registry, bytes and lifecycle. Do not reopen approved E6 principles or infer implementation from specification approval. |
| **E7 — Exam & Question** | Technical Question/Part identity, typed content/sequence, fragment/continuation and grade/numbering integration evidence. | E7 product requirements are owner-approved; remaining technical realization and integration evidence are separate. | Core validates identity/reference integrity and accepted document-wide consistency; E7 owns semantic meaning and product behavior. |
| **Command & History** | Candidate mutation, commit/cancel, undo/redo and recovery hand-off evidence. | Separate shared-system audit and acceptance responsibility. | One Core acceptance authority; Command & History orchestrates and must not become a second semantic acceptance authority. |
| **Persistence** | Accepted-state input, DB/document persistence, transaction, versioning and recovery evidence. | Separate shared-system audit and acceptance responsibility. | Core decides document-level acceptance; Persistence stores accepted state and owns durable transaction/recovery behavior. |
| **Page Flow** | Measurement, pagination, fragment and continuation mapping evidence. | Separate shared-system audit and acceptance responsibility. | Core preserves document/semantic identity boundaries; Page Flow owns layout and pagination. |
| **PDF & Print** | Accepted-state input, asset resolution, output and print-fidelity acceptance evidence. | Separate shared-system audit and acceptance responsibility. | Core is canonical document authority; PDF & Print owns output rendering and print fidelity. |

The five shared systems are a separate audit track and are not additional engines. The seven engines E1–E7 remain distinct from those shared systems.

## 4. Evidence-state vocabulary

Use only the following bounded states in this register and its future updates:

- **NOT IDENTIFIED:** no relevant source or artifact was identified within the stated inspection scope.
- **SOURCE PRESENT:** relevant production source exists; behavior and acceptance are not thereby proven.
- **AUTHORED — NOT EXECUTED:** test/fixture source exists; no pass claim is permitted.
- **EXECUTED — PASS / FAIL / INCOMPLETE:** use only with an exact run, commit, command/workflow, completed step and result reference.
- **MANUAL ACCEPTANCE RECORDED:** use only with a named workflow, platform/device/output, date and reviewer/acceptance record.
- **PARTIAL:** some explicitly described evidence exists, but one or more required dimensions remain unproven.
- **NOT VERIFIED:** required evidence is absent, insufficient, synthetic where authentic evidence is required, or not revision-bound.
- **ACCEPTED BY OWNER:** use only when an explicit owner decision or acceptance record is linked.
- **WAIVED BY OWNER:** use only for an explicit, scoped waiver identifying the authority, affected criterion, rationale and consequence.

Do not collapse these states into a single green/red status. In particular, **SOURCE PRESENT**, **AUTHORED — NOT EXECUTED**, and **EXECUTED — PASS** are not interchangeable.

## 5. Requirement authority — unchanged

This register preserves the controlling v1.2 statuses exactly:

| Requirement | Status |
|---|---|
| REQ-DATA-001…004 | **PROPOSED** |
| REQ-DATA-005 | **APPROVED + VERIFY** |
| REQ-DATA-006 | **APPROVED — PLANNED** |
| REQ-LEGACY-001 / 002 / 004 | **APPROVED** |
| REQ-LEGACY-003 | **PROPOSED** |

A proposed requirement may be referenced as a conditional dependency, but it must not be presented as an approved mandatory acceptance obligation. This register does not promote, demote, reinterpret, or waive any requirement.

The twenty DC-L2 criteria remain a **cross-system traceability index**. They are not converted here into twenty Core-owned deliverables. Any future criterion-level mapping must preserve the owner allocation in the controlling Seven Engine Functional Audit Register and the five shared-system audit records.

## 6. Approval authority and closure decision record

| Decision / acceptance item | Accountable decision authority | Current state | What constitutes a valid record |
|---|---|---|---|
| C-L2-A…E roadmap boundary | Project owner | **PENDING** | Explicit approve / revise / reject decision, with any affected gate and boundary identified. |
| Core-owned evidence for each gate | Document Core owner | **OPEN / NOT MET as stated in §2** | Evidence links and bounded claims tied to exact source/test/run revisions. |
| E1–E7 domain contracts and evidence | Respective engine owner | **Owner-specific; see §3** | Explicit owner contract/acceptance record and integration evidence where applicable. |
| Five shared-system hand-offs | Respective shared-system owner | **Owner-specific; separate audit track** | Explicit interface/hand-off evidence and owner acceptance; no transfer to Core. |
| Requirement status change | Project owner through a separate requirement decision | **NO CHANGE AUTHORIZED HERE** | Explicit decision against the controlling v1.2 requirement source. |
| Historical compatibility claim | Project owner, based on Persistence/Core/E6/domain evidence as applicable | **NOT CERTIFIED** | Authentic provenance-backed evidence or an explicit narrow support statement excluding unverified history. |
| Final Document Core closure | Project owner after applicable owner evidence is accepted | **NOT APPROVED** | Explicit closure decision identifying accepted L1/L2 scope, evidence package, unresolved exclusions/waivers, and the exact baseline. |

No named individual owner is recorded by this register because the inspected controlling records do not provide a complete, reliable person-to-gate assignment. The accountable roles above are the maximum supported assignment. A person-level RACI would require an explicit owner-supplied assignment; it must not be fabricated from system names.

## 7. Closure decision rule

Document Core remains **OPEN** until all of the following are true:

1. The project owner has explicitly approved or revised the proposed C-L2-A…E boundary, and the accepted boundary is recorded.
2. Every applicable Core-owned criterion has an identified evidence source, bounded result, accountable owner role, and explicit acceptance authority.
3. Every external dependency is supported by the respective owner's evidence and acceptance, without transferring domain responsibility to Core.
4. Proposed requirements remain conditional unless separately approved; the v1.2 status matrix is unchanged unless a separate decision is recorded.
5. Authored tests, executed results, CI evidence, and manual/device/output acceptance remain separately classified and tied to the revision/workflow actually checked.
6. Any waiver is explicit, scoped, justified, and approved by the authority that owns the affected requirement or release decision.
7. The final closure decision identifies the exact reviewed baseline and does not imply that L3 is approved or assessable when its scope remains unapproved.

Even when the roadmap boundary is approved, this does not itself satisfy L1/L2 technical evidence, authorize implementation or execution, or permit transition to Command & History. That transition remains blocked until Document Core is formally closed and accepted.

## 8. Current disposition and change boundary

- **Document Core:** OPEN.
- **L1:** NOT MET.
- **L2:** NOT MET.
- **L3:** NOT ASSESSABLE AS APPROVED SCOPE.
- **C-L2-A…E owner disposition:** PENDING.
- **Requirement statuses:** unchanged as in §5.
- **DC-L2-01…20:** cross-system traceability index, not Core deliverables.
- **Command & History transition:** NOT PERMITTED before formal Core closure and owner acceptance.

This register records evidence ownership, evidence provenance expectations, and approval boundaries only. It does not create implementation tasks, technical contracts, test execution authorization, CI/build/device authorization, product-policy approval, or a release commitment.

**Change boundary:** documentation only. No application code, database schema, tests, CI, build, APK, migration, backup/restore, runtime behavior, or device state was changed or executed.

## 9. Controlling references

- `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` §§39–55, especially §§47–50 and 53–55.
- `PHASE-2_DOCUMENT_CORE_FUNCTIONAL_AUDIT.md` §§4–11 and §13.
- `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md` §§2–10.
- `PHASE-2_SEVEN_ENGINE_FUNCTIONAL_AUDIT_REGISTER.md` — controlling E1–E7 evidence and ownership records.
- Historical v1.2 requirements source: `Xhdkxnnd/exam-editor-pro`, commit `c19c812240860829660ee26c32b1469bb970260c`, file `REQUIREMENTS_SPEC_v1.2.md` (read-only external reference).

This register is a companion traceability record. It does not supersede the requirements specification, the detailed working audit, the functional audit, or the owner decision brief.


## 10. v1.2 requirement-to-gate crosswalk — status and conditionality

**Controlling source:** `Xhdkxnnd/exam-editor-pro/REQUIREMENTS_SPEC_v1.2.md`, commit `c19c812240860829660ee26c32b1469bb970260c`. The source text explicitly labels REQ-DATA-001…004 and REQ-LEGACY-003 as `PROPOSED`; REQ-DATA-005 as `APPROVED + VERIFY`; REQ-DATA-006 as `APPROVED — PLANNED`; and REQ-LEGACY-001/002/004 as `APPROVED`. This section records traceability only and does not alter those labels.

| v1.2 requirement | Exact source status | Related Core gate(s) | Permitted interpretation in this audit | Not permitted |
|---|---|---|---|---|
| **REQ-DATA-001 — Unified document model** | **PROPOSED** | C-L2-A; C-L2-C; indirectly C-L2-E | May be cited as a proposed architectural dependency explaining the candidate canonical envelope and serialization scope. | Must not be treated as an approved mandatory product requirement or used alone to make a gate binding. |
| **REQ-DATA-002 — Entity relationships** | **PROPOSED** | C-L2-B; C-L2-A; C-L2-E | May inform a provisional relationship/graph map and identify what owner decisions are missing. | Must not make the listed entity set or relationship graph an approved release obligation. |
| **REQ-DATA-003 — Stable identity** | **PROPOSED** | C-L2-B; C-L2-E | May be used to describe a proposed identity target; distinguish Core-owned identities from E1/E6/E7 owner-issued identities. | Must not assert all listed identity guarantees as approved solely by this requirement. Existing independently approved E6 principles remain approved on their own authority. |
| **REQ-DATA-004 — Formatting persistence** | **PROPOSED** | C-L2-A; C-L2-C; potentially C-L2-B for references | May be tracked as a proposed persistence/data-shape dependency. | Must not turn the enumerated formatting fields or specialized style payloads into mandatory Core acceptance scope. |
| **REQ-DATA-005 — Database compatibility** | **APPROVED + VERIFY** | C-L2-C; C-L2-D; limited C-L2-A admission of supported legacy document input | Approved requirement; verification remains open. Source explicitly requires preserving readability of old exams, checking the actual schema before migration decisions, and avoiding assumptions that every new property needs a separate table. Current evidence does not certify a historical support range. | Must not claim all historical versions/backups are supported, or treat DB migration as proof of document-schema migration. Do not invent a migration strategy. |
| **REQ-DATA-006 — Question grade persistence** | **APPROVED — PLANNED** | Dependency touchpoint for C-L2-B/C-L2-E and E7/Persistence hand-off; not a blanket Core-owned gate | Approved planned requirement: grade values persist and restore, remain associated with the intended question after reorder, and totals are reliable. Trace stable question ownership and the Core reference boundary without transferring grade semantics to Core. | Must not claim implementation is complete, infer an approved full Question model, or expand Core's ownership to grading/numbering semantics. |
| **REQ-LEGACY-001 — Preserve legacy functions** | **APPROVED** | Cross-cutting context for C-L2-D and route inventory under C-L2-E | Approved compatibility objective at product-function level. Trace each legacy function to its new owner and evidence as defined by the separate functional-compatibility matrix. | Must not treat this as proof that every function is implemented or that Core owns all legacy behavior. |
| **REQ-LEGACY-002 — Function audit matrix** | **APPROVED** | C-L2-D evidence context; cross-system audit | Approved requirement for a legacy-function traceability matrix linking old function, new implementation, responsible file and proof test/status. | Must not substitute the Core gate matrix for the full product-wide legacy-function matrix. |
| **REQ-LEGACY-003 — Legacy data migration** | **PROPOSED** | C-L2-D; potentially C-L2-C | May be recorded as a proposed migration dependency and used to explain why migration scope remains conditional. | Must not impose a mandatory migration/gradual-migration obligation or claim it has been approved. REQ-DATA-005 remains the approved compatibility requirement to verify. |
| **REQ-LEGACY-004 — No regression** | **APPROVED** | Cross-cutting context for C-L2-D/C-L2-E | Approved no-regression principle: a new release must not drop an existing function without explicit approval. | Must not be interpreted as a Core-only deliverable or proof of parity; evidence belongs to each function's owner and the project-wide acceptance process. |

### 10.1 Gate-level conditionality summary

- **C-L2-A:** its proposed canonical envelope/admission decomposition is not made mandatory by REQ-DATA-001, which remains PROPOSED. The Core admission boundary itself remains a proposed roadmap gate pending owner disposition; do not use this crosswalk to promote it.
- **C-L2-B:** broad entity-relationship and stable-identity expectations in REQ-DATA-002/003 remain proposed. Preserve separately approved E6 AssetId principles and E7 product decisions; neither makes the remaining Core/Page/Question technical contracts approved by implication.
- **C-L2-C:** REQ-DATA-005 is approved + verify for old-exam readability and schema-aware compatibility. The wider canonical serialization/entity-format scope that depends on REQ-DATA-001/002/004 remains conditional. REQ-DATA-006 is planned and does not approve a general document migration system.
- **C-L2-D:** REQ-DATA-005 is the approved compatibility anchor, but verification is incomplete. REQ-LEGACY-001/002/004 are approved product-level preservation/audit/no-regression obligations; they do not certify historical database migration. REQ-LEGACY-003 remains proposed.
- **C-L2-E:** the single Core accept/reject gate remains a proposed architectural decomposition, not a direct requirement stated in the v1.2 items above. Approved grade persistence (REQ-DATA-006) requires a reliable owner hand-off when implemented, but does not itself approve the whole Core acceptance architecture or transfer E7/Persistence responsibilities.

### 10.2 Source-level finding

The current evidence register's gate descriptions are broadly consistent with the v1.2 authority hierarchy, but before this crosswalk there was no explicit per-gate mapping showing which dependencies are proposed versus approved/planned. The crosswalk closes that traceability gap at documentation level. It does **not** identify a newly approved requirement or change any closure outcome.

**Source citation:** v1.2 requirement headings and status labels are in the controlling source at §§4 and 11 (REQ-DATA-001…006 and REQ-LEGACY-001…004), commit `c19c812240860829660ee26c32b1469bb970260c`.


## 11. Cross-system ownership reconciliation reference

The controlling seven-engine register §19 records the current cross-system ownership reconciliation against the owner-approved architectural classification (§18) and normalized conceptual entity map (§51). For C-L2 traceability, preserve these boundaries:

- Core: Document/Page identity, canonical envelope, document-wide graph/reference integrity and candidate acceptance.
- E1: page-space geometry and visual interaction; E2–E5: typed domain payload meaning/validation; E6: AssetId, normalized owner-to-asset reference records, bytes and lifecycle; E7: semantic Question/Part/content/grade ownership.
- Question media uses a layered relation: E7 owns semantic content-block membership/order and question-level intent; E6 owns the normalized asset-reference record and lifecycle; Core validates consistency.
- Command & History owns command/history lifecycle; Persistence owns durable commit/transactions/recovery; Page Flow owns pagination/fragments; PDF & Print owns output/print.

The owner-approved map in register §51 supersedes the earlier unresolved contradiction note in §50. This cross-reference does not close any shared-system audit, promote C-L2-A…E from proposed status, authorize implementation, or change Document Core's OPEN disposition. See register §19 for the full matrix and supersession analysis.


## 12. Final gate-to-owner evidence split — 2026-11-30

**Purpose:** prevent evidence that crosses system boundaries from being misread as a Core-owned implementation or acceptance deliverable. This is a clarification of the proposed gates, not a change to their pending approval status.

| Gate | Core-owned evidence | External owner evidence / integration attestation | Boundary that must not be crossed |
|---|---|---|---|
| **C-L2-A — Canonical envelope and admission** | Core envelope/version rules; Core invariant checks; deterministic Core accept/reject results; proof that candidate documents are submitted to the Core admission point. | Producers attest candidate construction/hand-off; E2–E7 attest typed payload contracts and domain validity; Command & History attests orchestration; Persistence attests that only accepted state is committed and owns transaction behavior. | Core does not own command dispatch, domain validation, durable commit or cross-resource atomicity. |
| **C-L2-B — Identity and relationship integrity** | Document and Page identity/order; Core-owned identity uniqueness where explicitly approved; document-wide graph/reference checks and rejection of unresolved/duplicate Core-owned references. | E1 attests page-space identity/geometry contract; E2–E5 attest typed-domain identity/reference contracts; E6 attests AssetId issuance, normalized asset-reference records and lifecycle; E7 attests Question/Part identity, hierarchy, semantic order and grade ownership; Page Flow attests fragment-to-semantic-owner mapping. | Core does not issue or redefine E1–E7 identities, own Question/Part/Grade semantics, maintain an asset registry, or own pagination/fragments. Concrete ID scopes remain deferred where not approved. |
| **C-L2-C — Serialization and schema evolution** | Core-owned document serialization/deserialization, document-schema version interpretation, Core-data round-trip and document-level migration/rejection behavior. | Persistence attests SQLite schema, DB migrations, transactions and recovery; E2–E5/E6/E7 attest their own payload/resource serialization and migration behavior. | A SQLite migration is not a document-schema migration. Core does not own DB schema or specialized payload/resource migrations. |
| **C-L2-D — Legacy compatibility and source preservation** | Core-side mapping/preservation of document-owned fields and relationships; validation of supported legacy document candidates; precise statement of what Core has and has not verified. | Persistence supplies provenance-backed DB/backup samples and DB read/migration/restore evidence; E6 supplies asset reconstruction/reference integrity; E2–E7 supply domain-payload interpretation/preservation evidence; project owner accepts any product-level support-range statement. | Authentic corpus acquisition, DB migration, asset restoration and whole-product legacy parity are not Core-only evidence or Core-owned implementation. REQ-DATA-005 remains APPROVED + VERIFY; no historical range is inferred. |
| **C-L2-E — Candidate validation and final acceptance** | Core accept/reject outcomes; route-level evidence that every in-scope candidate reaches the same Core decision point; evidence that rejected candidates do not become canonical document state. | Each producer attests candidate construction/operation semantics; Command & History attests command/history orchestration; Persistence attests accepted-state commit/recovery; E6 attests resource staging/integrity; Page Flow attests pagination/fragment hand-off; E7 attests semantic question operations; project owner accepts integrated closure evidence. | Core does not absorb producer behavior, undo/redo, commit/recovery, resource lifecycle, pagination or Question semantics. Integration evidence does not transfer ownership. |

### 12.1 Review result

- The Core-owned scope of all five gates is bounded to document-level structure, Core-owned Document/Page identity, document-wide reference integrity, document-schema behavior, and the final Core accept/reject decision.
- Evidence from other owners is retained as a dependency/attestation in the integrated closure package, not counted as Core implementation evidence or assigned to Core for execution.
- C-L2-A…E remain **PENDING** explicit project-owner disposition. This section does not approve the gates, change requirement statuses, authorize implementation/execution, or change Document Core's OPEN status.
- The conceptual map in seven-engine register §51 and reconciliation in §19 remain controlling. No E6/E7 approval is reopened.

**Change boundary:** documentation-only evidence ownership clarification. No application code, schema, tests, CI, build, APK, migration, backup/restore, runtime/device or output acceptance was changed or executed.


## 13. Gate closure evidence sufficiency — 2026-11-30

**Assessment rule:** a gate is closed only when its Core-owned implementation evidence, appropriately scoped external-owner attestations, and required revision-bound execution/acceptance evidence are all present. Source presence or authored tests alone cannot satisfy a gate.

| Gate | Current evidence sufficient for | Missing closure evidence | Result |
|---|---|---|---|
| **C-L2-A** | Establishing the generic envelope and documenting direct-write/bypass paths | Core validator; deterministic positive/negative accept/reject tests with execution result; route hand-off and Persistence non-commit attestation | **INSUFFICIENT — NOT MET** |
| **C-L2-B** | Establishing conceptual ownership (§51/§19) and the current model's partial identity fields | Concrete approved Core entity/uniqueness contract; production Page identity; E1/E6/E7 owner-issued identity integration; graph integrity tests and executed results; Page Flow fragment mapping attestation | **INSUFFICIENT — NOT MET** |
| **C-L2-C** | Establishing current map serialization, document marker/default 1, SQLite v2 and DB v1→v2 migration; authored basic round-trip tests | Document-schema policy/adapters; supported/unknown-version behavior; executed document migration/round-trip evidence; separately attributed DB and typed-payload migration attestations | **INSUFFICIENT — PARTIAL SOURCE/AUTHORED TESTS ONLY** |
| **C-L2-D** | Establishing importer/backup source paths and the synthetic fixture provenance limit; preserving REQ-DATA-005 as APPROVED + VERIFY | Authentic provenance-backed historical corpus; Persistence DB/backup evidence; E6 asset restoration evidence; Core mapping/preservation assertions against samples; owner-accepted bounded support statement | **INSUFFICIENT — NOT VERIFIED** |
| **C-L2-E** | Establishing the inspected producer routes and direct-persistence bypass findings | Production Core admission point; complete route-level submission and rejection proof; producer/Command & History/Persistence/E6 attestations; executed integration and applicable recovery evidence | **INSUFFICIENT — NOT MET** |

### 13.1 Evidence layer controls

- Source inspection supports bounded implementation findings, not runtime acceptance.
- Authored test files establish test intent and assertions, not execution or pass status.
- Any historical CI result must be tied to its exact commit, matching source/test revisions and completed step; it is not automatically current-head gate evidence.
- User/device/PDF/print acceptance is a separate evidence class and must name the actual workflow and platform/output.
- External-owner attestations remain attributed to their owners; they are not relabelled as Core implementation.

**Overall:** current evidence is sufficient to substantiate the five open-gate findings, but insufficient to close any C-L2 gate. C-L2-A…E remain **PENDING** explicit project-owner disposition. No requirement state or approval is changed; no execution or implementation is authorized by this assessment.

**Change boundary:** documentation-only evidence-sufficiency classification.


## 14. Project-owner scope disposition — APPROVED (2026-11-30)

**Decision authority:** Project owner, Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي).  
**Decision:** **APPROVE — scope boundary only** for C-L2-A…E, corresponding to the approval option in Owner Decision Brief §12.4(1).

The five-gate decomposition is now an approved Document Core L2 roadmap/scope boundary, subject to the ownership splits and cross-system accounting already recorded in the Owner Decision Brief §§3–4 and this register §§2–3, 11–12. The twenty DC-L2 criteria remain a cross-system traceability index, not twenty Core-owned deliverables. Existing E6/E7 approvals and responsibility boundaries are preserved. The v1.2 requirement statuses remain exactly as recorded in §5 and the Owner Decision Brief §7.

**Status correction:** C-L2-A…E are no longer PENDING owner disposition. They are **APPROVED — SCOPE BOUNDARY ONLY**. Their evidence/closure results remain unchanged: no gate is closed; each remains OPEN pending its own required evidence. Document Core remains **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**.

**No authorization is granted** for implementation, code/schema changes, tests, CI, builds, APKs, migrations, backup/restore, runtime/device or PDF/print acceptance work. No detailed technical contract is approved, no proposed requirement is promoted, and no transition to Command & History is permitted. Any implementation or verification requires separate explicit authorization.

**Change boundary:** governance/status recording of the project owner's explicit scope decision. Documentation only; no implementation or execution performed or authorized.

## 15. Document Core gate evidence fulfillment plan — 2026-11-30

**Purpose:** convert the approved C-L2-A…E scope boundary into a reviewable evidence-acquisition and acceptance plan. This is a governance and audit-planning artifact only. It identifies evidence classes, accountable system owners, source/provenance expectations, acceptance conditions and dependencies. It does not assign named individuals where no named technical owner has been established, create implementation tasks, approve technical contracts, or authorize execution.

### 15.1 Operating rules

1. **Gate closure is evidence-based, not activity-based.** A source file, authored test, planned test, screenshot, verbal assurance or unrelated CI run is not by itself closure evidence.
2. **Every submitted artifact must be revision-bound.** Record repository/branch, commit SHA, relevant source and test paths plus blob/revision identity, environment/platform where applicable, execution date, exact command/workflow and completed result. Preserve failure output and deviations; do not report a partial workflow as a pass.
3. **Keep evidence classes distinct:** approved authority/specification; production-source inspection; authored test design; executed test/CI result; owner integration attestation; user/device/platform acceptance. Never promote one class into another.
4. **Attribute each statement to its actual owner.** Core evidence proves Core behavior. External-system evidence is an attestation/dependency in the integrated package, not Core implementation evidence.
5. **Record exclusions and conditional requirements.** REQ-DATA-001…004 and REQ-LEGACY-003 remain PROPOSED; REQ-DATA-005 remains APPROVED + VERIFY; REQ-DATA-006 remains APPROVED — PLANNED; REQ-LEGACY-001/002/004 remain APPROVED. This plan does not alter those statuses or turn proposed scope into mandatory product requirements.
6. **No inferred closure.** A gate remains OPEN until its complete evidence set is reviewed and explicitly accepted by the project owner. Partial results remain partial, with unresolved conditions recorded.
7. **Authorization is separate.** Evidence planning does not authorize code/schema changes, tests, CI, builds, APKs, migrations, backup/restore, runtime/device or PDF/print acceptance.

### 15.2 Gate-by-gate evidence fulfillment matrix

| Gate | Accountable evidence owner(s) | Evidence to assemble | Existing evidence / source of record | Outstanding evidence and acceptance condition |
|---|---|---|---|---|
| **C-L2-A — Canonical envelope and admission** | **Core** for envelope/version interpretation, Core invariants and accept/reject result. Candidate producers, E2–E7, Command & History and Persistence own their respective attestations. | (A1) approved, scope-bounded Core envelope/invariant specification; (A2) production-source trace to the Core admission decision; (A3) deterministic positive and negative accept/reject test cases and revision-bound execution results; (A4) producer hand-off attestations; (A5) Persistence attestation that rejected candidates are not committed as canonical state. | Working Audit §§39–40, 60–61; Functional Audit §§13–15; Evidence Register §§12–14. Current source observations identify a generic envelope and direct-write/bypass paths, but no production Core validator or executed Core admission proof. | Missing: production admission authority; invariant set tied to approved scope; positive/negative execution evidence; complete in-scope producer hand-offs; Persistence non-commit proof. **Accept only when** the Core decision is deterministic and evidenced, all in-scope producers reach it, rejected candidates cannot become canonical, and Persistence attests its own commit boundary. |
| **C-L2-B — Identity and relationship integrity** | **Core** for Document/Page identity and document-wide graph/reference checks. **E1, E2–E5, E6, E7 and Page Flow** own their domain identity, payload, asset, semantic and fragment attestations. | (B1) bounded Core-owned identity/uniqueness contract, only for already approved scope; (B2) production Document/Page identity and ordering evidence; (B3) owner-issued identity/reference contracts from relevant engines; (B4) graph cases for duplicate Core identities, dangling/unresolved references and invalid cross-owner links; (B5) executed results; (B6) Page Flow attestation mapping fragments to semantic owners. | Owner-approved conceptual ownership map: Seven-Engine Register §§19, 51; Working Audit §§58–61; Functional Audit §§13–15; Evidence Register §§11–14. Current model inspection records partial IDs/metadata and missing production integration evidence. | Missing: concrete approved Core identity/uniqueness scope; production Page identity proof; E1/E6/E7 integration contracts and relevant E2–E5 typed-reference attestations; executed graph-integrity outcomes; Page Flow fragment mapping. **Accept only when** Core-owned identity rules are explicit and tested, owner-issued IDs remain owned by their systems, graph/reference failures are evidenced, and fragment mapping is attested by Page Flow. No Core-issued Question/Part or AssetId, and no duplicate asset registry. |
| **C-L2-C — Serialization and schema evolution** | **Core** for Core-owned document serialization, deserialization and document-schema interpretation. **Persistence** owns database schema/migrations/transactions/recovery; E2–E7/E6 own their payload/resource serialization and evolution. | (C1) document-schema version and unknown-version/unknown-field policy approved within scope; (C2) Core-owned serialization/deserialization and adapter/migration source trace; (C3) round-trip, malformed-input, unsupported-version and non-destructive migration/rejection test definitions; (C4) revision-bound execution results; (C5) separately attributed DB and typed-payload/resource evolution attestations. | Working Audit §60; Functional Audit §§13–15; Evidence Register §§5, 10, 13–14. Current evidence includes map serialization, document marker/default 1, SQLite schema v2, DB v1→v2 migration and authored basic/synthetic round-trip tests. | Missing: approved document-schema policy; actual Core document-schema adapters/migration or explicit bounded rejection behavior; executed version/round-trip evidence; Persistence and domain-owner attestations. **Accept only when** supported and unsupported document versions have explicit evidenced outcomes, Core-owned data round-trips/preserves or rejects non-destructively as specified, and DB migration is independently evidenced by Persistence. SQLite v1→v2 is not document-schema migration. |
| **C-L2-D — Legacy compatibility and source preservation** | **Persistence** for authentic DB/backup provenance and DB read/migration/restore; **E6** for asset reconstruction/reference integrity; relevant **E2–E7** for payload interpretation; **Core** for document-owned mapping/preservation and bounded compatibility statement; **project owner** for accepting any product support-range claim. | (D1) provenance manifest for each authentic historical sample (origin, app/build, DB/document/backup version and integrity); (D2) Persistence read/restore/migration evidence; (D3) E6 asset reconstruction/reference-integrity evidence; (D4) Core field/relationship mapping and preservation assertions against the samples; (D5) domain-owner attestations; (D6) explicit bounded supported-input statement and owner disposition. | Working Audit §§39–40, 60–61; Functional Audit §§13–15; Evidence Register §§5, 10, 13–14. Existing legacy fixtures are identified as synthetic/source-shaped; REQ-DATA-005 remains APPROVED + VERIFY. | Missing: authentic provenance-backed historical corpus; version-specific Persistence and E6 results; Core preservation assertions on authentic samples; domain attestations; owner-accepted support-range statement or explicit exclusion of unverified history. **Accept only when** every claimed historical input is traceable to authentic samples and passes relevant owner checks, or the owner explicitly accepts a narrower statement excluding unverified ranges. No broad historical compatibility claim by inference. |
| **C-L2-E — Candidate validation and final acceptance** | **Core** for the final document-level accept/reject decision and proof candidates reach it. Each producer owns candidate construction/operation semantics; **Command & History** owns orchestration/history; **Persistence** owns commit/recovery; **E6** owns resource staging/integrity; **Page Flow** owns pagination/fragments; **E7** owns semantic question operations. **Project owner** accepts integrated closure. | (E1) authoritative inventory of all in-scope candidate-producing routes; (E2) route-to-Core admission trace for each route; (E3) accepted and rejected candidate outcomes; (E4) proof rejected candidates do not become canonical; (E5) producer and system-owner attestations; (E6) executed route-level integration results and applicable recovery evidence; (E7) integrated closure review. | Working Audit §§39–40, 60–61; Functional Audit §§13–15; Evidence Register §§12–14. Existing route inventory covers create, edit/save, legacy import, backup restore and embedded editable-PDF replace-content, and records direct persistence bypasses. | Missing: production single admission point; complete route inventory reconciled against current source; route-level proof for every in-scope producer; accepted/rejected execution outcomes; producer/Command & History/Persistence/E6/Page Flow/E7 attestations as applicable; applicable recovery results. **Accept only when** no in-scope route bypasses Core admission, rejected candidates cannot become canonical, and every external lifecycle segment is attested by its owner. |

### 15.3 Evidence packet format and minimum metadata

Each evidence item should be recorded with the following fields; unknown values remain explicitly **NOT PROVIDED**, not guessed:

| Field | Required content |
|---|---|
| Evidence ID | Stable identifier, e.g. A-SRC-01, B-INT-02, C-EXEC-01; unique within the closure package. |
| Gate / criterion | Exact C-L2 gate and the acceptance condition it supports. |
| Evidence owner | Accountable system/role that produced or attests to the evidence. |
| Artifact / source | Exact repository path, document section, test/workflow artifact, sample identifier or attestation reference. |
| Revision / provenance | Commit SHA and relevant blob identity; for historical samples, origin and version/integrity metadata. |
| Evidence class | Authority, source, authored test, executed/CI, owner attestation, or user/platform acceptance. |
| Result | PASS, FAIL, PARTIAL, NOT RUN, NOT PROVIDED, or NOT APPLICABLE with reason. |
| Scope and limits | What the artifact proves and what it explicitly does not prove. |
| Reviewer / acceptance | Reviewer and decision authority; acceptance must not be inferred from artifact existence. |

### 15.4 Dependency order and review sequence

1. **Authority and scope check:** verify that each evidence item maps to the approved C-L2 boundary and does not rely on a proposed requirement as if approved.
2. **Owner contract availability:** obtain only applicable, separately authorized owner contracts/attestations for E1–E7 and shared systems. Preserve E6/E7 approvals; do not reopen settled product/specification decisions.
3. **Source and route inventory reconciliation:** establish the exact in-scope source revision and candidate-producing route set before interpreting later results.
4. **Evidence acquisition under separate authorization:** implementation, test execution, CI, builds, migration, restore, device or output acceptance may occur only after the project owner grants the relevant explicit authorization.
5. **Revision-bound evidence review:** match every result to the source/test revision and inspect failures, skipped steps, environment and provenance.
6. **Cross-owner reconciliation:** verify every external attestation is authored by the correct owner and that no evidence silently transfers responsibility to Core.
7. **Gate disposition proposal:** classify each criterion as MET, NOT MET, PARTIAL or NOT ASSESSABLE, with a direct evidence reference and limitation.
8. **Project-owner decision:** only the project owner may accept the closure package and authorize the resulting gate/status transition.

The gates have dependencies: C-L2-A and C-L2-E share the admission boundary; C-L2-B supplies identity/reference integrity relied upon by A/E; C-L2-C supplies serialization/version behavior used by supported candidate inputs; C-L2-D depends on C evidence plus authentic historical inputs and external-owner preservation. This ordering is a review dependency, not permission to begin implementation.

### 15.5 Current readiness and next permissible action

- **C-L2-A:** evidence gap is established; closure package not ready.
- **C-L2-B:** conceptual ownership is settled; concrete production identity/integration evidence is not ready.
- **C-L2-C:** partial source and authored-test evidence exists; document-schema policy and executed evidence are not ready.
- **C-L2-D:** authentic historical evidence is absent; no certified historical support range.
- **C-L2-E:** route/bypass findings are established; integrated single-admission lifecycle is not evidenced.

**Next permissible action:** documentation-only preparation of evidence-item identifiers and a reviewer checklist against this matrix, or a separate owner decision on which evidence-acquisition/implementation activities may be authorized. No technical work is implied by this plan.

**Controlling disposition:** C-L2-A…E are **APPROVED — SCOPE BOUNDARY ONLY**, all five remain **OPEN**; Document Core remains **OPEN** (L1 **NOT MET**, L2 **NOT MET**, L3 **NOT ASSESSABLE AS APPROVED SCOPE**). Requirement statuses remain unchanged. No transition to Command & History.

**Change boundary:** documentation-only evidence planning. No code/schema, tests, CI, build, APK, migration, backup/restore, runtime/device or PDF/print acceptance was changed or executed.

## 16. Evidence review checklist — gate closure packet control (2026-11-30)

**Use:** this checklist is completed only when an evidence artifact is actually submitted for review. Its presence in the register is not evidence that the item exists. At initial issue, every item below is **NOT PROVIDED** unless a reviewer records a source-backed result. Use one row per artifact where an item requires multiple artifacts.

### 16.1 Packet cover sheet — complete before reviewing items

| Control | Reviewer entry |
|---|---|
| Packet ID / review date | NOT PROVIDED |
| Gate(s) under review | NOT PROVIDED |
| Repository / branch | NOT PROVIDED |
| Source revision (commit SHA) | NOT PROVIDED |
| Relevant blob SHA(s) | NOT PROVIDED |
| Test/workflow revision and exact invocation | NOT PROVIDED / NOT APPLICABLE with reason |
| Environment / platform / configuration | NOT PROVIDED / NOT APPLICABLE with reason |
| Evidence submitter and owning system | NOT PROVIDED |
| Reviewer | NOT PROVIDED |
| Project-owner disposition | NOT REQUESTED |
| Scope exclusions / deviations | NOT PROVIDED |

### 16.2 Universal admissibility checklist — applies to every evidence item

| Check | Pass condition | Result |
|---|---|---|
| U-01 — Traceability | Stable evidence ID maps to one exact gate and acceptance criterion. | NOT REVIEWED |
| U-02 — Authentic source | Artifact is available at the cited repository path, source system, or provenance-backed sample location. | NOT REVIEWED |
| U-03 — Revision binding | Commit/blob, sample version, or immutable artifact identity is recorded; mutable branch name alone is insufficient. | NOT REVIEWED |
| U-04 — Correct owner | Producer/attestor is the accountable owner for the behavior claimed. | NOT REVIEWED |
| U-05 — Evidence class | Authority, source inspection, authored test, executed result, owner attestation, or platform acceptance is explicitly classified. | NOT REVIEWED |
| U-06 — Reproducibility | For executed results, exact command/workflow, environment, date, completed steps, and raw result are retained. | NOT REVIEWED |
| U-07 — Claim boundaries | Reviewer records what the artifact proves and what it does not prove. | NOT REVIEWED |
| U-08 — Failure transparency | Failures, skips, flaky outcomes, exclusions and deviations are disclosed; partial execution is not reported as PASS. | NOT REVIEWED |
| U-09 — No ownership substitution | External-system evidence is not represented as Core evidence, and Core is not assigned another system's source-of-truth responsibility. | NOT REVIEWED |
| U-10 — Scope authority | Evidence does not promote PROPOSED requirements or exceed the owner-approved C-L2 boundary. | NOT REVIEWED |
| U-11 — Independent sufficiency | The artifact directly supports the stated acceptance condition; existence or a related passing test is not enough. | NOT REVIEWED |
| U-12 — Review record | Reviewer, review date, disposition and rationale are recorded. | NOT REVIEWED |

**Universal rule:** any failed U-check blocks acceptance of that evidence item until corrected or explicitly dispositioned as a justified limitation. A NOT APPLICABLE result requires a written reason and reviewer approval.

### 16.3 Gate-specific item checklist

#### C-L2-A — Canonical envelope and admission

| ID | Reviewer check | Accountable owner | Initial status |
|---|---|---|---|
| A1 | Approved Core envelope, version interpretation and invariant specification is present and bounded to approved scope. | Core / specification authority | NOT PROVIDED |
| A2 | Production-source trace identifies the actual single Core admission decision and its callers. | Core | NOT PROVIDED |
| A3 | Positive and negative admission cases cover required invariants; executed results are tied to the reviewed revision. | Core / authorized test owner | NOT PROVIDED |
| A4 | Every in-scope producer supplies a revision-bound hand-off attestation identifying its candidate contract and route. | Each candidate producer | NOT PROVIDED |
| A5 | Persistence attests, with source and applicable executed evidence, that rejected candidates are not committed as canonical state. | Persistence | NOT PROVIDED |

**Gate decision check:** all applicable A-items are accepted; no in-scope producer bypasses the evidenced admission decision; rejection cannot become canonical; Core and Persistence boundaries remain distinct.

#### C-L2-B — Identity and relationship integrity

| ID | Reviewer check | Accountable owner | Initial status |
|---|---|---|---|
| B1 | Approved Core-owned Document/Page identity and uniqueness boundary is explicit; no unapproved identity ownership is added. | Core / specification authority | NOT PROVIDED |
| B2 | Production source demonstrates Document/Page identity, uniqueness and ordering behavior within that boundary. | Core | NOT PROVIDED |
| B3 | Relevant engine owners provide their own identity/reference contracts (E1–E7 as applicable, including E6 asset identity and E7 semantic identity). | Relevant engine owners | NOT PROVIDED |
| B4 | Duplicate Core identities, dangling/unresolved references and invalid cross-owner links have defined cases and expected outcomes. | Core with relevant domain owners | NOT PROVIDED |
| B5 | Executed graph/reference-integrity results are revision-bound and include negative outcomes. | Authorized test owner / relevant system owners | NOT PROVIDED |
| B6 | Page Flow attests how pagination fragments map back to semantic owners without claiming semantic ownership. | Page Flow | NOT PROVIDED |

**Gate decision check:** Core-owned identity and graph rules are evidenced; engine-owned identities remain with their engines; asset registry/AssetId ownership is not duplicated; fragment mapping is separately attested.

#### C-L2-C — Serialization and schema evolution

| ID | Reviewer check | Accountable owner | Initial status |
|---|---|---|---|
| C1 | Approved document-schema version, unknown-version and unknown-field behavior is explicit. | Core / specification authority | NOT PROVIDED |
| C2 | Production source traces Core-owned serialization/deserialization and any document-schema adapter or migration behavior. | Core | NOT PROVIDED |
| C3 | Round-trip, malformed input, unsupported version and non-destructive migration/rejection cases have explicit expected outcomes. | Core / authorized test owner | NOT PROVIDED |
| C4 | Executed results cover the approved cases and identify exact source/test revisions and environment. | Authorized test owner | NOT PROVIDED |
| C5 | Persistence separately attests DB schema/migration/transaction behavior; relevant engine owners attest their typed payload/resource evolution. | Persistence and relevant domain owners | NOT PROVIDED |

**Gate decision check:** document-schema behavior is demonstrated independently of database-schema migration. A SQLite migration result cannot substitute for a Core document-schema result.

#### C-L2-D — Legacy compatibility and source preservation

| ID | Reviewer check | Accountable owner | Initial status |
|---|---|---|---|
| D1 | Each claimed historical sample has authentic provenance: origin, app/build, DB/document/backup version and integrity metadata. | Sample custodian / Persistence | NOT PROVIDED |
| D2 | Persistence provides version-specific historical DB read, migration and/or restore results for the claimed input range. | Persistence | NOT PROVIDED |
| D3 | E6 provides asset reconstruction and reference-integrity evidence for those same samples. | E6 | NOT PROVIDED |
| D4 | Core provides field/relationship mapping and preservation assertions against the provenance-backed samples. | Core | NOT PROVIDED |
| D5 | Relevant domain owners attest interpretation/preservation of their payloads and references. | Relevant E1–E7 owners | NOT PROVIDED |
| D6 | A bounded historical support statement is recorded and accepted by the project owner; unverified ranges are explicitly excluded. | Project owner, based on owner evidence | NOT PROVIDED |

**Gate decision check:** every claimed historical range is supported by authentic samples and owner-specific evidence. Synthetic/source-shaped fixtures alone do not establish historical compatibility.

#### C-L2-E — Candidate validation and final acceptance

| ID | Reviewer check | Accountable owner | Initial status |
|---|---|---|---|
| E1 | Complete inventory of in-scope candidate-producing routes is reconciled against the reviewed source revision. | Core with all producers | NOT PROVIDED |
| E2 | Each route is traced to the Core admission decision; any bypass is identified and dispositioned. | Core / each producer | NOT PROVIDED |
| E3 | Accepted and rejected candidate outcomes are evidenced for every applicable route. | Core / each producer / authorized test owner | NOT PROVIDED |
| E4 | Rejected candidates are shown not to become canonical through any persistence or alternate path. | Persistence and relevant producer owners | NOT PROVIDED |
| E5 | Producer, Command & History, Persistence, E6, Page Flow and E7 provide separately attributed lifecycle attestations as applicable. | Each named system owner | NOT PROVIDED |
| E6 | Authorized route-level integration results and applicable recovery evidence are revision-bound and complete. | Authorized integration/test owners | NOT PROVIDED |
| E7 | Integrated packet is reviewed against every acceptance condition and submitted for explicit project-owner disposition. | Reviewer; project owner decides | NOT PROVIDED |

**Gate decision check:** every in-scope route is accounted for, none bypasses Core admission, rejected candidates cannot become canonical, and all external lifecycle segments have their own owner attestations.

### 16.4 Evidence-item disposition vocabulary

| Status | Meaning | May count toward closure? |
|---|---|---|
| ACCEPTED | Directly satisfies the criterion, passes all applicable universal checks, and is accepted by the reviewer. | Yes, for that item only |
| PARTIAL | Relevant but incomplete, limited, or missing a required proof element. | No |
| REJECTED | Inauthentic, untraceable, wrong-owner, contradictory, out of scope, or otherwise insufficient. | No |
| NOT PROVIDED | No artifact submitted. | No |
| NOT REVIEWED | Artifact exists but has not been assessed. | No |
| NOT APPLICABLE | Criterion is genuinely inapplicable with written rationale and reviewer approval. | Only after rationale is accepted |

A gate-level proposal is separate from item status: **MET**, **NOT MET**, **PARTIAL**, or **NOT ASSESSABLE**. MET may be proposed only when every applicable item is ACCEPTED (or has an approved NOT APPLICABLE disposition), all gate acceptance conditions are satisfied, dependencies are met, and no unresolved contradiction remains. The project owner alone decides whether to accept closure.

### 16.5 Closure authorization and status lock

- Completing this checklist does not itself close a gate.
- Reviewer acceptance of evidence items does not equal project-owner acceptance of gate closure.
- No status changes occur until the project owner explicitly accepts the gate-level closure proposal.
- No implementation, tests, CI, builds, APKs, migrations, backup/restore, runtime/device or PDF/print acceptance is authorized by this checklist.
- The C-L2-A…E scope disposition remains **APPROVED — SCOPE BOUNDARY ONLY**; all five gates remain **OPEN**.
- Document Core remains **OPEN**; L1 **NOT MET**; L2 **NOT MET**; L3 **NOT ASSESSABLE AS APPROVED SCOPE**. Requirement statuses remain unchanged; no transition to Command & History.

**Initial checklist state:** all evidence items are **NOT PROVIDED** in this checklist until individually populated from actual submitted artifacts. This is a control template, not a claim that the evidence has been collected or reviewed.

**Change boundary:** documentation-only reviewer checklist. No code/schema, tests, CI, build, APK, migration, backup/restore, runtime/device or PDF/print acceptance was changed or executed.
