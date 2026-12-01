# Phase 2 — Document Core Final Implementation-Definition & Dependency Matrix

**Date:** 2026-12-01  
**Branch:** `phase-2-engine-map`  
**Status:** FINAL FOR EXECUTION-PLANNING HANDOFF — DOCUMENTATION ONLY  
**Purpose:** Consolidate the approved authority map, 44-criterion crosswalk, C-L2-A…E boundaries, DAC/DIR decisions, Package 1/2 work breakdown, lifecycle routes and failure/recovery map into one implementation-definition artifact.  
**Authority:** The official v1.2 requirement source and explicit owner decisions control. This matrix is a planning crosswalk, not a new product approval, physical schema, API specification, implementation authorization or production-acceptance declaration.

---

## 1. Controlling rules and interpretation

1. The stopping objective is **AUDIT SUFFICIENT FOR EXECUTION PLANNING**, as approved in Working Audit §1.1 and §67. This is not technical closure of Document Core.
2. The 44 criteria are 14 L1 + 20 L2 + 10 L3 proposal-only domains. The historical 38-family list was not located in the inspected controlling records; 38-to-44 mapping remains NOT ESTABLISHED. It creates no inferred work packages.
3. The v1.2 requirement states remain unchanged:
   - REQ-DATA-001…004: **PROPOSED**.
   - REQ-DATA-005: **APPROVED + VERIFY**.
   - REQ-DATA-006: **APPROVED — PLANNED**.
   - REQ-LEGACY-001/002/004: **APPROVED**.
   - REQ-LEGACY-003: **PROPOSED**.
4. Owner-approved design baselines remain within their exact boundaries: DC-ADM-001; DAC-01/02; DAC-03…07 policy decisions; DIR-DC-001 identity/relationship policies. Approval of a design baseline is not proof of implementation, and does not approve a physical schema/API.
5. C-L2-A…E are **APPROVED — SCOPE BOUNDARY ONLY; OPEN**. DC-L2-01…20 remain a cross-system traceability index, not twenty Core-owned deliverables.
6. “Production gap” below means a gap evidenced by the inspected source inventory; it is not a claim about uninspected code. Authored tests are not passing tests. No tests were executed for this matrix.
7. Each package has one accountable lead. External owner inputs remain explicit dependencies; they are not silently transferred to Core.
8. No code, schema v1, templates, API, migration, tests, CI, build, APK, database, backup/restore, runtime, device, PDF or print work is authorized by this matrix.

## 2. Implementation-definition matrix

### DC-PLAN-01 — Canonical document envelope and field ownership

- **Authority / level:** DAC-01 owner decision; DIR-DC-001 approved design baseline; DC-L1-01, DC-L1-02 and DC-L1-08; C-L2-A and C-L2-C boundaries. REQ-DATA-001…004 remain PROPOSED; REQ-DATA-005 remains APPROVED + VERIFY. L1 foundation; L2 extends typed and complete owner integration.
- **Required behavior / contract:** Define one self-describing logical document envelope containing a stable Core-issued Document identity, Core-owned metadata, stable Pages and explicit Page order, E7 semantic graph references, owner-typed payloads, E6 AssetId references, and persisted E1/Page Flow placement state where it is part of the saved candidate. The logical envelope must distinguish document format identity, document schema version, canonicalization identifier, owner payload versions, validation context and Persistence revision. This is a logical contract only; no JSON key layout, class, database column or API is selected here.
- **Accountable owner / consumers:** Document Core is accountable for the envelope and Core-owned field classification. E1–E7, E6 and Page Flow provide owner declarations for their fields; Persistence consumes the accepted representation.
- **Current production gap:** The inspected ExamDocument model stores metadata in row columns and pages/settings in nested document JSON; it has no complete self-describing canonical envelope. ExamPage has no stable Page ID. ExamElement combines content/type, questionGroupId, coordinates, style and fragment fields. The canonical field map in Package 2 Round 5 is a draft, not approved.
- **Prerequisites / sequencing:** Use approved DIR ownership first; obtain owner field/payload declarations; reconcile the canonical field inventory before freezing any implementation schema. Logical envelope work can proceed in parallel with owner payload declaration, but field freeze depends on the owner inputs.
- **Implementation boundary / later acceptance:** Core defines envelope interpretation and Core-owned metadata/identity. Domain semantics remain with E1–E7. Acceptance later requires exact field ownership, stable identity/order, round-trip of all declared persisted fields, and proof that content-affecting persisted state is represented in the canonical candidate. No schema v1 mutation is implied.
- **Unresolved decision / disposition:** Exact ownership and semantics of legacy `subject`, `grade`, `examTitle`, `semester`, `academicYear`, `examTime`, `managerName`, `teacherName`, labels and template/presentation settings remain field-level owner decisions. Preserve source values. **Deferred to contract design before schema/API freeze; not a reason for another audit round.**

### DC-PLAN-02 — Sole admission authority, validator applicability and decision result

- **Authority / level:** DC-ADM-001 owner-approved architectural principle; DAC-03 and DAC-06 owner-approved policy baselines; DAC-A/B/C; DC-L1-03, DC-L1-04, DC-L1-05, DC-L1-13; C-L2-A and C-L2-E. L1 minimum admission authority; L2 broadens owner-validator coverage.
- **Required behavior / contract:** Every document candidate must pass one Core-controlled final ACCEPTED/REJECTED decision before it can become canonical state. Core derives a versioned applicability manifest; producers cannot self-declare validators N/A. E1–E7 supply their own payload types, supported versions, validator identity/version, rules, issue codes and applicability declarations. Missing/unknown required declarations fail closed as BLOCKED. Results carry structured reason/issue identity and policy context. BLOCKED is not an admission decision and carries no commit-eligible receipt. E5 scientific warnings remain advisory under the approved policy; structural validity is separate.
- **Accountable owner / consumers:** Document Core owns the final decision, manifest coordination and document-wide invariant evaluation. E1–E7 own domain validation and issue meaning. Producers consume the result; Persistence verifies the exact admitted candidate at commit.
- **Current production gap:** The inspected create, editor-save, legacy-import and backup-restore paths include direct persistence behavior; no shared Core admission boundary or complete no-bypass proof was evidenced. The current generic model does not establish production validator declarations or versioned owner attestations.
- **Prerequisites / sequencing:** Candidate envelope and immutable snapshot (DC-PLAN-01); E1–E7 validator declarations; DAC applicability, warning and result policies; Persistence commit-verification interface. Core can specify its logical result/manifest while engine owners prepare declarations.
- **Implementation boundary / later acceptance:** Core coordinates and returns the only final document admission decision; it does not implement E1–E7 semantics or own operation dispatch. Later evidence must cover positive, negative and blocked candidates; missing/unknown validator declarations; policy-version handling; deterministic diagnostics; and every in-scope producer route reaching Core before canonical persistence.
- **Unresolved decision / disposition:** Exact validator API/types, manifest serialization, issue catalogues and policy-version integration remain owner contract work. Approved policy defaults are not to be reopened absent a material contradiction. **Deferred to detailed contract design and later implementation/verification.**

### DC-PLAN-03 — Candidate receipt, canonical fingerprint and Persistence commit handshake

- **Authority / level:** DAC-01 and DAC-02 owner-approved design decisions; DAC-04 owner-approved receipt policy; DC-ADM-001; DC-L1-08, DC-L1-09, DC-L1-10; C-L2-A/C/E. L1.
- **Required behavior / contract:** The admitted immutable candidate is represented by a trusted canonical form `exam-document-c14n-v1`, RFC 8785 canonical JSON rules and SHA-256 over the exact trusted canonical UTF-8 bytes. The Core receipt/capability binds the exact candidate fingerprint, schema/ruleset/manifest/policy context and expected base revision. Persistence owns `DocumentRevision = (generationId, sequence)`, assigns the committed revision and performs atomic expected-revision comparison/write. Fingerprint and revision are distinct. Receipt consumption is single-successful-commit with same-operation reconciliation; stale or changed candidates cannot reuse prior admission.
- **Accountable owner / consumers:** Core owns candidate admission and receipt issuance; Persistence owns revision assignment, durable transaction, receipt verification/consumption and commit reconciliation. Command & History coordinates the operation lifecycle.
- **Current production gap:** The inspected model uses ordinary toMap()/jsonEncode() serialization; no approved canonical-byte/fingerprint implementation or independent hash verification was evidenced. ExamDatabase.save accepts a raw ExamDocument and uses replacement semantics; no expected-revision comparison or admitted-snapshot boundary was evidenced.
- **Prerequisites / sequencing:** DC-PLAN-01 and DC-PLAN-02 logical contracts; Persistence revision/CAS and transaction contract. Core receipt claims and Persistence commit verifier must be jointly reconciled before implementation planning is frozen.
- **Implementation boundary / later acceptance:** Core does not assign durable revisions or own transactions. Persistence does not make semantic admission decisions. Later acceptance includes deterministic canonical bytes/hash, independent recomputation, mutation-invalidates-receipt, exact-candidate binding, one-use/replay tests, stale revision/concurrency tests, and indeterminate-commit reconciliation.
- **Unresolved decision / disposition:** Concrete receipt/API representation, fingerprint field placement, transaction verifier and exact idempotency/reconciliation mechanics remain implementation-design choices. DAC-01/02 policy choices are not open. **Deferred to joint Core–Persistence contract and verification.**

### DC-PLAN-04 — Core identity, semantic graph integrity and explicit order

- **Authority / level:** DIR-DC-001 §§1–14 owner-approved design baseline; DC-L1-02; DC-L2-02…07; C-L2-B. L1 includes minimum Document/Page identity baseline; L2 includes complete cross-owner graph integration.
- **Required behavior / contract:** Core owns stable Document identity, Page identity, Page membership/order and document-wide graph integrity. E7 owns document-scoped Question/Part/child-Question/Content Block identities, hierarchy, membership and semantic order. E6 owns AssetIds and normalized owner-to-asset reference records. E1/Page Flow own placement/fragment identities and layout. Semantic IDs/order must remain independent of page position, coordinates, fragment index, array position and displayed numbering. Core validates uniqueness, ownership, reference closure and graph consistency without minting or redefining external IDs.
- **Accountable owner / consumers:** Document Core is accountable for the Core-owned Document/Page graph and cross-reference validation. E7, E6, E1 and Page Flow are accountable for their own identifiers and semantic/layout declarations.
- **Current production gap:** The inspected model has Document and Element IDs but no first-class stable Page ID or full E7 Question/Part/Content Block graph. questionGroupId is not proof of canonical Question identity. Page/question order is currently inferred in places from array traversal and visual position. Production uniqueness and graph-closure proof is absent.
- **Prerequisites / sequencing:** Approved DIR ownership; Core/E7/E6/E1/Page Flow ID and reference declarations; semantic ordering contract; placement/fragment mapping. Core Page identity can be designed alongside E7 semantic identity; cross-owner graph validation depends on the declarations.
- **Implementation boundary / later acceptance:** Core checks its Document/Page identities and whole-document graph closure. E7 owns semantic Question/Part rules and grade meaning; E6 owns asset registry/reference records; E1/Page Flow own placements/fragments. Later acceptance includes uniqueness/collision checks, stable identity through reflow, explicit semantic order, valid references, dangling-reference rejection and owner-specific evidence.
- **Unresolved decision / disposition:** Concrete ID encoding/library and physical rank-key/order algorithm are not selected. Legacy Element ID, questionGroupId and segment fields are ambiguous and must not be promoted to semantic IDs without a versioned mapping. **Deferred to owner contract/implementation design; ownership itself is settled.**

### DC-PLAN-05 — Document schema versioning, deterministic serialization and input policy

- **Authority / level:** DAC-01; REQ-DATA-005 APPROVED + VERIFY; DC-L1-08/09/12; DC-L2-12/13; C-L2-C/D. L1 minimum version separation and deterministic representation; L2 supported-version matrix and migration integration.
- **Required behavior / contract:** Keep SQLite DB version, document schema version, canonicalization identifier, E1–E7 payload versions, validator/ruleset versions and Persistence revision as separate domains. Define a deterministic document-schema dispatch and explicit malformed/unknown-version/unknown-field/unknown-payload policy. Document adapters must be ordered, deterministic, idempotent, source/target-version aware and non-destructive. Do not confuse document migration with SQLite migration or domain-payload migration.
- **Accountable owner / consumers:** Document Core owns document-envelope version interpretation, canonical document serialization and document-level adapters. Persistence owns SQLite schema migration and durable storage. E1–E7 own their payload-version migrations/interpretation.
- **Current production gap:** ExamDocument.schemaVersion defaults to 1 while SQLite DB version is 2; the schema version is stored in the row map, not a self-describing canonical envelope. The inspected model uses toMap()/jsonEncode() and fromMap() rather than the approved canonical byte pipeline. No explicit document migration dispatch/adapter chain or approved unknown-input policy was evidenced. Deserialization applies permissive defaults and legacy rewrites.
- **Prerequisites / sequencing:** DC-PLAN-01 field inventory; DC-PLAN-03 canonicalization/receipt contract; owner payload-version declarations; supported legacy version inventory. Authentic corpus is required before claiming broad historical support, not before drafting the adapter contract.
- **Implementation boundary / later acceptance:** Core handles document schema and Core-owned fields; Persistence handles DB migrations; each engine handles its payload migrations. Later acceptance includes deterministic serialization, independent hash verification, unsupported-version behavior, unknown-field/payload policy, idempotent migration, non-destructive preservation and save/reopen checks against supported-version fixtures.
- **Unresolved decision / disposition:** Exact unknown-field behavior (preserve opaque only where owner contract proves safety, otherwise reject/quarantine), legacy timestamp handling, default substitution, and migration adapters remain to be specified. **Deferred to contract design; no physical schema or migration is approved.**

### DC-PLAN-06 — Typed domain payload and layout integration

- **Authority / level:** DC-L1-06; DC-L2-01, 05, 08, 09, 16; owner-approved E1–E7 and E6/E7 architecture decisions; C-L2-A/B/C. L1 minimum safe typed-envelope boundary; L2 full domain integration.
- **Required behavior / contract:** Every typed payload declares its owner, type discriminator, payload version and owner-side validity. Core validates envelope/discriminator presence and graph/reference relationships; it does not validate domain semantics. E1 owns page-space geometry and interaction; E2 text direction, shaping, typography, editing and text-payload validity; E3 math/matrix semantics; E4 geometry semantics; E5 chemistry semantics and advisory scientific warnings; E6 AssetIds, asset records/bytes and lifecycle; E7 Question/Part/content/grade/numbering semantics. Page Flow owns pagination/reflow and fragments. Placements/fragments refer to semantic owners and never replace their identities.
- **Accountable owner / consumers:** Each E1–E7 owner is accountable for its payload contract and validator declaration. Document Core is accountable only for typed-envelope admission and cross-document integrity. Page Flow is accountable for layout/fragment contracts.
- **Current production gap:** The inspected ExamElement remains generic and combines semantic-looking and visual fields; the source does not establish a complete production typed-payload/validator interface for E1–E7. E6 production references remain path-based; E7 semantic entities are not first-class in the inspected model; E1 coordinate contract and Page Flow integration remain dependencies.
- **Prerequisites / sequencing:** Owner-specific payload/type/version declarations; E1 coordinate frame/units/precision; E2 typed text payload; E3–E5 typed payloads; E6 AssetId/reference registry; E7 semantic graph; Page Flow fragment contract. Owner contracts may proceed in parallel; Core's complete manifest and graph checks depend on their declarations.
- **Implementation boundary / later acceptance:** No Core-owned domain validator. Later acceptance is owner-specific typed round-trip/validation plus integrated Core envelope/reference checks; E1 geometry and legacy coordinate checks; E2 text payload integrity; E3/E4/E5 semantic tests; E6 asset resolution/integrity; E7 hierarchy/order/grade tests; and Page Flow reflow/fragment continuity tests.
- **Unresolved decision / disposition:** Exact typed payload shapes, versioning and owner validator APIs remain open with their respective owners. **Deferred to engine contract work; not a reason to reopen Core ownership.**

### DC-PLAN-07 — Lifecycle operations, identity mapping, provenance and batch outcomes

- **Authority / level:** DAC-07 and DIR-DC-001 owner-approved policy baselines; REQ-LEGACY-001/002/004 APPROVED; REQ-LEGACY-003 PROPOSED; DC-L2-10/11/18; C-L2-D/E; lifecycle route map §§39–40 and FR-01…FR-23. L2; only the minimum create/load/save candidate path is needed for L1.
- **Required behavior / contract:** Preserve distinct operation semantics: create, open/load, edit/save, page replace, embedded-project replace-content, backup restore, legacy import, independent copy/duplicate, reorder, delete and export. Producers construct candidates; Core admits/rejects; Command & History coordinates commands/undo/redo; Persistence commits accepted state; E6 stages/promotes/compensates assets; E7 defines semantic copy/delete/grade behavior; Page Flow owns reflow. Copy creates new owner-issued IDs and rewrites references; restore preserves identity only under explicit same-record conflict policy. Ambiguous legacy data is preserved for review or rejected/quarantined, never guessed. Batch default is per-candidate partial success with explicit reconciled outcomes; one-document restore remains atomic at its acceptance boundary.
- **Accountable owner / consumers:** Command & History is accountable for cross-operation orchestration and history semantics. Each producer/importer is accountable for candidate construction and provenance capture. Core is accountable for admission of each candidate. Persistence, E6 and E7 own their respective commit/resource/semantic operations.
- **Current production gap:** The route map identifies direct save paths for editor, Legacy Import and Backup Restore and creation paths; no common Core admission hand-off is evidenced. Existing backup/restore asset and document writes do not prove an encompassing transaction/compensation protocol. Manual semantic reorder and complete copy/remap policies are not evidenced. Existing tests are authored source, not executed proof.
- **Prerequisites / sequencing:** DC-PLAN-01…06 logical contracts; producer route inventory; Command & History candidate/command contract; Persistence commit/revision contract; E6 asset stage protocol; E7 semantic copy/delete rules. Operation semantics and owner inputs can be designed in parallel; integrated lifecycle acceptance depends on the agreed hand-offs.
- **Implementation boundary / later acceptance:** Core is not an operation dispatcher, transaction coordinator, asset manager or history owner. Later evidence must trace each in-scope route from producer through Core admission to Persistence commit and relevant external effects; test identity preservation/remapping, provenance, duplicate/collision handling, delete/reference integrity, partial-success accounting, retry/recovery and undo/redo at the respective owner boundary.
- **Unresolved decision / disposition:** Detailed same-ID restore conflict, append/insert availability, asset sharing/copy behavior, ambiguous legacy mapping and operation-specific provenance placement remain owner/operation contracts. Product/UI availability of append/insert or duplicate/import-as-new is not authorized by this matrix. **Deferred to operation and owner contract design.**

### DC-PLAN-08 — Cross-system acceptance hand-offs and output state

- **Authority / level:** DC-L1-10/14; DC-L2-14…20; C-L2-A…E boundary review; shared-system ownership map. L1 accepted-snapshot hand-off; L2 complete end-to-end lifecycle dependencies.
- **Required behavior / contract:** Define the boundary at which Core returns an admitted immutable candidate and Persistence stores that exact candidate; Command & History owns operation orchestration and undo/redo; Page Flow owns pagination and fragment continuity; PDF & Print consumes a known accepted document state/version and owns preview/render/export/print fidelity. Cross-resource transaction, DB/file rollback, asset retention, grading calculation, pagination and PDF fidelity remain outside Core.
- **Accountable owner / consumers:** Each shared system is accountable for its own contract: Persistence for durable commit/revision/migration/recovery; Command & History for command lifecycle; Page Flow for layout; PDF & Print for output. Core is accountable only for its admission result and document-level consistency at the hand-off.
- **Current production gap:** ExamDatabase.save accepts a raw ExamDocument; no admitted-snapshot commit boundary or integrated revision proof is evidenced. Existing PDF/export tests or neighboring subsystem evidence do not prove Core admission or physical print acceptance. Shared-system implementation evidence is not transferred to Core.
- **Prerequisites / sequencing:** DC-PLAN-02/03 admission and commit handshake; owner contracts from Command & History, Persistence, Page Flow and PDF & Print; E6 asset resolution where output requires assets.
- **Implementation boundary / later acceptance:** Core supplies accepted-state identity/version and graph integrity. Persistence proves durable exact-candidate commit/reopen/recovery; Command & History proves operation/replay/undo; Page Flow proves pagination/fragment continuity; PDF & Print proves preview/export/print output from accepted state. Each acceptance record identifies exact source revision, test/run, platform and output.
- **Unresolved decision / disposition:** Concrete cross-system APIs and integrated evidence are not yet present. **Deferred to the separate shared-system design/implementation/verification gates.**

---

## 3. Level allocation and Core exit-gate interpretation

### L1 — Minimum Integrated Foundation

Core-owned minimum:
- Logical canonical Document envelope and document-version interpretation.
- Minimum stable Document/Page identity baseline within approved ownership boundaries.
- One final Core admission authority for candidate construction/load/mutation paths in the agreed L1 scope.
- Minimum document-wide invariant and reference-integrity catalogue.
- Safe typed-envelope boundary; domain semantics remain owner-validated.
- Deterministic canonical serialization/fingerprint contract under approved DAC-01.
- Separation of document schema version from DB version and Persistence revision.
- Accepted immutable candidate hand-off to Persistence.
- Minimum asset-reference integrity and approved compatibility preservation constraints.
- Deterministic ACCEPTED/REJECTED/BLOCKED outcomes and diagnostics.
- Later Core-owned positive/negative and save/reopen acceptance evidence.

**L1 status: NOT MET.** The criteria include proposed requirements and approved compatibility obligations; this list does not promote REQ-DATA-001…004.

### L2 — Complete Foundational Core and cross-owner integration

Core-owned contribution:
- Complete Core Document/Page identity and graph/reference integrity.
- Owner-declared typed payload applicability and version integration.
- Full document schema dispatch, deterministic adapters and non-destructive Core-side legacy mapping.
- Core admission integration across all in-scope producer routes.
- Candidate/revision/receipt hand-off and stale-candidate protection with Persistence.
- Explicit operation mapping/provenance and lifecycle validation at Core boundary.
- Integrated proof of Core-owned graph integrity and exact accepted-state semantics.

External contributions remain separately owned:
- E1 page-space/placement; E2–E5 typed payloads/semantics; E6 AssetId, asset registry/bytes/lifecycle; E7 Question/Part/content/grade/semantic order; Page Flow pagination/fragments; Command & History orchestration/undo-redo; Persistence durable commit/CAS/DB migration/recovery; PDF & Print output acceptance.

**C-L2-A…E interpretation:**
- **A — Canonical envelope and admission:** Core owns envelope/version interpretation and final admission; route orchestration and domain validation are dependencies.
- **B — Identity and relationship integrity:** Core validates its own identities and graph closure; external IDs are owner-issued. Page identity is a Core-owned target, but its exact implementation contract remains to be specified with E1 boundary input.
- **C — Serialization and schema evolution:** Core owns document schema/canonical serialization; Persistence owns DB schema; domain owners own payload migrations.
- **D — Legacy compatibility and source preservation:** Core proves its own document-field mapping; Persistence/E6/engines own DB/assets/payload migration. Authentic corpus is an external evidence dependency.
- **E — Candidate validation and final acceptance:** Core decides candidate validity; producer, Command & History, E6 and Persistence own operation, orchestration, assets and durable commit respectively.

**L2 status: NOT MET.** The twenty DC-L2 criteria remain a cross-system index, not twenty Core-owned gates.

### L3 — Production maturity and future readiness

The ten DC-L3-01…10 domains remain proposal-only/conditional. No L3 work is mandatory for this audit stop or inferred as approved release scope. Any promotion requires a separate explicit owner decision.

**L3 status: NOT ASSESSABLE AS APPROVED SCOPE.**

---

## 4. Evidence and acceptance ledger — required later, not claimed now

The later evidence package must keep the following classes separate:

| Evidence class | Required proof when authorized | Current status |
|---|---|---|
| Requirement authority | Exact v1.2 requirement/owner decision and status | Crosswalk established; proposed requirements remain proposed |
| Production source | Revision-bound route and implementation inspection | Static source inventory exists; common Core admission not evidenced |
| Authored tests | Assertions and scope mapped to criteria | Existing model/database/fixture tests are limited; acceptance specifications are not passing evidence |
| Executed automated tests | Exact revision, command/workflow, completed step and result | Not executed by this audit |
| CI/build/APK | Exact commit and completed workflow stages | Not generated or claimed by this matrix |
| Device/manual acceptance | Exact workflow and platform tested | Not performed by this audit |
| PDF/print acceptance | Accepted input revision, export/print workflow and output inspection | Not performed by this audit |
| Legacy compatibility | Provenance-backed authentic samples and supported-version statement | Current fixtures are synthetic; broad historical support is not certified |
| Owner attestations | Versioned owner declarations and exact candidate binding | Thirteen OER requests remain PREPARED — NOT ISSUED |

Minimum later Core acceptance suite, once separately authorized:
1. Valid candidate accepted; malformed/unsupported/invalid candidate rejected or blocked with deterministic reasons.
2. Required owner validator missing, unknown or inapplicable without owner declaration fails closed.
3. Mutation after admission invalidates the receipt; exact candidate fingerprint/context is bound to the decision.
4. Single-use receipt, replay, stale revision and concurrent commit behavior are proven at the Persistence boundary.
5. All in-scope producer routes converge on Core before persistence; direct raw-save bypass is prevented.
6. Document/Page identity uniqueness, explicit order, graph closure and dangling-reference rejection.
7. Canonical byte/hash determinism, exact string/list preservation, non-finite-number handling and independent hash recomputation.
8. Document schema version is interpreted independently of DB version, owner payload versions, canonicalization ID and Persistence revision.
9. Unknown fields, unknown payload versions and legacy defaults follow explicit owner-approved reject/preserve/quarantine rules.
10. Supported document adapters are deterministic, idempotent and non-destructive against the explicitly supported corpus.
11. E6 asset restore failure/collision/compensation is proven by E6; E7 semantic identity/grade/order by E7; E1/Page Flow placement/reflow by their owners.
12. Persistence save/reopen/revision/recovery, Command & History undo/redo, and PDF/Print output acceptance are proven by their respective owners.

No item above is marked passed.

---

## 5. Materiality and deferral register

| Open item | Accountable owner | Could change planning scope? | Required resolution gate | Disposition now |
|---|---|---:|---|---|
| Proposed REQ-DATA-001…004 and REQ-LEGACY-003 | Project owner | Yes, if promoted/rejected | Explicit product-requirement approval before binding implementation scope | Preserve PROPOSED; do not infer approval |
| Exact legacy academic/template field ownership | Core with E7/E2 and relevant presentation owner | Could alter field mapping, not package ownership | Field-contract review before schema/API freeze | Preserve raw values; defer |
| Validator contracts and issue catalogues | E1–E7 | Could alter validator applicability details, not Core authority | Owner contract/attestation gate | Defer; OER not issued |
| Receipt/API and Persistence commit verifier | Core + Persistence | Could alter interface and sequencing details | Joint contract gate before implementation | Defer |
| Exact ID encoding and rank-key algorithm | Core/E7/E6/E1/Page Flow by namespace | No change to approved ownership; affects physical representation | Owner implementation design | Defer |
| E1 coordinate units/frame/precision | E1 | Could affect geometry field normalization | E1 contract before canonical field freeze | Defer; no Core geometry semantics |
| E2–E7 typed payload/version contracts | Respective engine owners | Could affect payload integration details | Engine contract gate | Defer |
| E6 asset registry/staging/recovery protocol | E6 | Could affect restore sequencing details | E6 contract/attestation gate | Defer |
| Unknown-field and document migration policy | Core with payload owners | Could affect supported-version and rejection behavior | Document schema/adapter contract gate | Defer; no blanket opaque-preservation promise |
| Authentic legacy corpus / supported-version claim | Project owner + Persistence + Core + domain owners | Could narrow compatibility claim | Compatibility evidence gate | Defer; no broad legacy claim |
| Command & History / Page Flow / PDF & Print APIs | Respective shared-system owners | Could affect integration sequence | Their own bounded audits/contracts | Defer to shared-system track |
| Production no-bypass, tests, CI, device, PDF/print | Core and each relevant owner | Does not block planning definition by itself | Separately authorized implementation/verification/acceptance | Defer; not performed |

**Materiality conclusion:** No unresolved item above requires another broad Document Core audit round to identify the implementation packages, owner boundaries, dependency order or later acceptance method. Items that can change a specific field/API/support claim are assigned to their accountable design or verification gate and must be resolved before that gate is frozen.

---

## 6. Parallelization and dependency order

**Can proceed in parallel at design level:**
- Core logical envelope and minimum invariants.
- E1–E7 payload/version/validator declarations.
- Persistence revision/CAS and commit-verifier design.
- E6 stage/verify/promote/compensation protocol.
- E7 semantic identity/order/grade contract.
- E1 page-space/coordinate contract and Page Flow fragment mapping.

**Prerequisite order for an integrated implementation plan:**
1. Preserve approved owner boundaries and requirement authority.
2. Reconcile the Core field/identity register with E1–E7/E6 owner declarations.
3. Freeze the logical envelope, canonical field inventory and supported document-version policy (not a physical schema until separately approved).
4. Reconcile Core admission/receipt with Persistence revision/commit verification.
5. Reconcile producer route contracts with Command & History, Legacy Import and Backup Restore.
6. Reconcile E6 asset staging and E7 semantic identity/copy/delete contracts.
7. Implement and verify only after separate explicit authorization; then execute the owner-specific and integrated acceptance suites.

This is a dependency order, not authorization to start implementation.

---

## 7. Final audit disposition

**AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING DOCUMENT CORE AUDIT.**

The seven required planning fields are recorded for each material package: authority/level, required behavior/contract, accountable owner/consumers, source-supported production gap, prerequisites/parallelization, implementation boundary/later acceptance, and unresolved decision with impact and resolution gate. The existing crosswalks and route/failure maps are carried forward without reopening their bounded investigations.

**Technical status is unchanged:**
- Document Core: **OPEN**
- L1: **NOT MET**
- L2: **NOT MET**
- L3: **NOT ASSESSABLE AS APPROVED SCOPE**
- C-L2-A…E: **OPEN — SCOPE BOUNDARY ONLY**
- Command & History: **PHASE HOLD** until separate formal Core technical closure and owner acceptance.

**No claim:** no contract beyond the recorded design baselines is newly approved; no production implementation, schema, migration, test, CI, build, APK, runtime, device, PDF, print or legacy compatibility proof is claimed.

**Transition:** Document Core's audit-definition track is complete for execution planning. The next audit work may move to the next shared system under the same bounded method; Document Core technical implementation and verification obligations remain open and must be revisited only at their separately authorized gates.
