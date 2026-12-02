# Document Core — Three-Level Boundary & Closure Adjudication

**Project:** Exam Editor Pro  
**Branch:** `phase-2-engine-map`  
**Status:** PLANNING ONLY — ROUND 2 OF 6 COMPLETE  
**Authority:** Project owner retains all approval authority.  
**Scope restriction:** No implementation, contracts, build, tests, evidence requests, or production changes are authorized by this plan.

## 1. Purpose

Establish auditable, non-overlapping boundaries for L1, L2, and L3; allocate every requirement and proof obligation to its proper level and owner; identify later work without performing it; and impose mandatory no-bypass gates for any separately authorized execution.

This plan distinguishes:
1. completion of audit-definition and execution-planning work;
2. adjudication of each level's audit status; and
3. actual technical closure supported by accepted evidence.

These are separate states and must never be reported as equivalent.

## 2. Six-round schedule

| Round | Stage | Required output | Status |
|---:|---|---|---|
| 1 of 6 | Establish level boundaries | L1/L2/L3 boundary baseline and exclusions | COMPLETE |
| 2 of 6 | Allocate requirements | Criterion-to-level and owner/contributor matrix | COMPLETE |
| 3 of 6 | Define closure conditions | Criterion-level acceptance and evidence matrix | NOT STARTED |
| 4 of 6 | Register gaps and deferred obligations | Gap, decision, evidence, contract-location, and execution-location registers | NOT STARTED |
| 5 of 6 | Establish no-bypass controls | Mandatory execution gates, dependencies, and stop conditions | NOT STARTED |
| 6 of 6 | Final adjudication | Independent level rulings and owner decision package | NOT STARTED |

Each round must update this same document. A round is complete only after its content is recorded and the repository update is verified. No additional discovery round is planned; a genuinely new issue must be logged as an exception, not silently expanded into the six-round scope.

## 3. Governing rules

1. Each criterion has one primary audit level. Cross-system contributors do not acquire ownership merely by contributing evidence.
2. A criterion or evidence item at one level cannot close a criterion at another level unless the controlling acceptance rule explicitly permits that use.
3. Design approval, planning completeness, authored tests, or source-code presence are not production proof.
4. Shared-system responsibilities remain with their actual owners; Core is accountable only for its own authority, envelope, document-wide invariants, and admission hand-off.
5. L3 proposal-only domains are not mandatory L1/L2 requirements and cannot be promoted without a separate explicit owner decision.
6. No implementation, contract issuance, evidence request, test execution, build, migration, or production change is authorized by this planning document.
7. A level's status is adjudicated independently. No aggregate label may conceal a failed, partial, or unassessable level.

## 4. Round 1 — Level boundary baseline

### 4.1 L1 — Minimum Integrated Foundation

**Purpose:** Establish the minimum independently meaningful Document Core foundation.

**Core-owned boundary:**
- Logical canonical Document envelope and document-version interpretation.
- Minimum stable Document and Page identity baseline within approved ownership boundaries.
- One final Core admission authority for candidate construction/load/mutation paths in the agreed L1 scope.
- Minimum document-wide invariant and reference-integrity catalogue.
- Safe typed-envelope boundary; domain semantics remain validated by their respective owners.
- Deterministic canonical serialization/fingerprint contract under the approved design baseline.
- Separation of document schema version from database version and Persistence revision.
- Minimum accepted-snapshot hand-off required for the L1 admission boundary.

**Boundary exclusions:** L1 does not absorb engine-specific semantic validation, Persistence database migration/recovery ownership, Command & History orchestration, Page Flow layout ownership, asset lifecycle ownership, or PDF/print fidelity.

**Current recorded status:** NOT MET. The existing matrix records 14 L1 criteria. The presence of approved design baselines does not satisfy the required production proof.

### 4.2 L2 — Complete Foundational Core and Cross-owner Integration

**Purpose:** Complete the foundational Core and prove its required integration with other owners.

**Core-owned contribution:**
- Complete Core Document/Page identity and graph/reference integrity.
- Owner-declared typed-payload applicability and version integration.
- Full document-level serialization and schema-evolution integration.
- Core-owned legacy-field mapping and source-preservation rules.
- Candidate validation and final-acceptance integration across applicable producer and lifecycle routes.
- Complete cross-owner hand-offs and integrated acceptance boundaries.

**External owner boundaries remain intact:**
- E1–E7 own their respective domain payloads, identifiers, validators, and semantic rules.
- E6 owns asset identity, records, bytes, and lifecycle.
- Page Flow owns pagination, reflow, and fragments.
- Command & History owns command lifecycle and undo/redo orchestration.
- Persistence owns durable commit, revision/CAS, database schema migration, transaction, and recovery.
- PDF & Print owns output, preview, rendering, export, and print fidelity.
- Producers own candidate construction and provenance for their routes.

**Boundary exclusions:** L2 does not transfer those external responsibilities to Document Core. The DC-L2 index is a cross-system traceability structure, not a declaration that all indexed work is Core-owned.

**Current recorded status:** NOT MET. The existing matrix records 20 L2 criteria and explicitly states that C-L2-A…E are scope boundaries only and remain open.

### 4.3 L3 — Production Maturity and Future Readiness

**Purpose:** Hold proposed maturity and future-readiness domains without allowing them to contaminate the approved foundational closure scope.

**Boundary:** The ten DC-L3-01…10 domains are proposal-only/conditional in the controlling matrix. No L3 work is mandatory for the current audit stop or inferred as approved release scope.

**Promotion rule:** Any L3 domain requires a separate explicit owner decision defining scope, priority, owner, acceptance conditions, and whether it becomes a release obligation.

**Current recorded status:** NOT ASSESSABLE AS APPROVED SCOPE. This is neither a pass nor a failure.

## 5. Shared boundary controls

The existing C-L2-A…E labels are cross-cutting scope boundaries, not five extra levels and not independent proof of closure:

- **C-L2-A — Canonical envelope and admission:** Core owns envelope/version interpretation and final admission; route orchestration and domain validation remain dependencies.
- **C-L2-B — Identity and relationship integrity:** Core validates Core-owned identity and graph closure; external IDs remain owner-issued.
- **C-L2-C — Serialization and schema evolution:** Core owns document schema/canonical serialization; Persistence owns database schema; domain owners own payload migrations.
- **C-L2-D — Legacy compatibility and source preservation:** Core proves its document-field mapping; Persistence, E6, and engine owners prove their respective database, asset, and payload responsibilities.
- **C-L2-E — Candidate validation and final acceptance:** Core decides candidate validity; producers, Command & History, E6, and Persistence retain their respective operation, orchestration, asset, and durable-commit responsibilities.

These boundaries must be mapped to their primary level and owners in Round 2. They must not be used to double-count a requirement or to blur L1 foundations with L2 integration.

## 6. Round 1 decisions and unresolved items

**Established for planning:**
- L1 is the minimum Core foundation, not the complete cross-system lifecycle.
- L2 is the integrated completion of that foundation, not a second copy of L1.
- L3 is conditional/proposal-only unless separately promoted by the owner.
- Cross-system evidence must remain attributable to its responsible owner.
- Audit-definition completion is distinct from level closure and technical closure.

**Deferred to later rounds:**
- Round 2: exact criterion-by-criterion allocation, including shared criteria and accountable owners.
- Round 3: acceptance rule and evidence type for every criterion.
- Round 4: all open gaps, decisions, later contracts, evidence requests, and execution work placed in explicit registers without issuing or performing them.
- Round 5: mandatory no-bypass controls and execution stop conditions.
- Round 6: independent adjudication of each level and final owner decision package.

## 7. Status ledger

| Item | Status |
|---|---|
| Audit-definition / execution-planning workstream | COMPLETE — STOP EXPANDING, per controlling matrix |
| Document Core technical closure | OPEN |
| L1 | NOT MET |
| L2 | NOT MET |
| L3 | NOT ASSESSABLE AS APPROVED SCOPE |
| C-L2-A…E | OPEN — SCOPE BOUNDARY ONLY |
| This six-round adjudication plan | ROUND 2 OF 6 — IN PROGRESS |

**No closure claim:** This document does not accept Document Core closure, does not declare any level technically closed, and does not authorize execution.

## 8. Change log

- **Round 1 of 6:** Established the separate purpose, scope, exclusions, current status, and cross-system boundary principles for L1, L2, and L3. Repository update verified on branch `phase-2-engine-map`.
- **Round 2 of 6:** Allocated all 14 L1 and 20 L2 criteria to accountable owners or explicit split ownership; recorded all 10 L3 proposals without inventing implementation owners; preserved unresolved source-authority gaps.


## 9. Round 2 — Requirement allocation and ownership matrix

**Round objective:** Assign each of the 44 registered criteria to its primary audit level and identify the accountable owner and material contributors. This is an audit-allocation record only; it does not approve new requirements, contracts, schemas, APIs, work assignments, or implementation.

**Source basis:** `PHASE-2_DOCUMENT_CORE_AUDIT_WORKING.md` §§26.2–26.4 and §37; `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §§2–3. The controlling matrix records 14 L1, 20 L2, and 10 L3 domains. The historical 38-family-to-44 mapping remains NOT ESTABLISHED and is not reconstructed here.

### 9.1 L1 — 14 minimum-foundation criteria

| Criterion | Primary accountable owner | Contributors / dependencies | Allocation boundary |
|---|---|---|---|
| DC-L1-01 Canonical root document envelope | Document Core | Persistence consumes; E1–E7, E6 and Page Flow declare owned fields | Core owns envelope and Core fields; contributors retain field semantics |
| DC-L1-02 Minimum stable identity | Document Core for Document identity; Page identity is Core target subject to E1 boundary input | E1 owns page-space context; E7 owns Question identity; E6 owns AssetId | L1 covers minimum Document/Page/visual Element identity only; full semantic graph is L2 |
| DC-L1-03 Canonical construction/deserialization boundary | Document Core | Producers/importers supply candidates; Persistence supplies loaded data | Core owns common admission boundary; producers do not self-accept |
| DC-L1-04 Sole mutation acceptance | Document Core | Command & History routes; producers construct; Persistence commits; engines validate domain payloads | Core owns final accept/reject; no transfer of routing or commit ownership |
| DC-L1-05 Minimum invariant catalogue | Document Core | E1–E7 define domain-specific validity; E6 defines asset status | Core owns document-wide invariants; domain meaning remains with owners |
| DC-L1-06 Safe typed-content admission | Document Core for envelope/discriminator gate | E1–E7 own payload type, version and semantics; E6 owns asset references | L1 is safe envelope admission, not universal domain-semantic validation |
| DC-L1-07 Coordinate compatibility baseline | E1 for coordinate-space semantics; Core for document-level preservation/admission boundary | Page Flow consumes layout; Persistence preserves stored values | Split responsibility; do not assign coordinate meaning or conversion to Core |
| DC-L1-08 Deterministic serialization | Document Core for canonical document representation | Persistence stores bytes/state; domain owners declare payload serialization/version behavior | Core owns document canonicalization; payload internals remain owner-defined |
| DC-L1-09 Version separation | Document Core for document schema version; Persistence for DB schema version | E1–E7 own payload versions | Separate version domains; no single owner may collapse them |
| DC-L1-10 Persistence hand-off | Persistence for durable commit behavior; Document Core for accepted-snapshot eligibility | Command & History coordinates operation lifecycle | Split gate: Core admits exact candidate; Persistence commits/verifies exact admitted snapshot |
| DC-L1-11 Minimum asset-reference safety | E6 for asset identity/existence/lifecycle; Core for document-level reference admission | Persistence stores references; producers supply candidates | Core does not own asset bytes, registry, or lifecycle |
| DC-L1-12 Minimum compatibility preservation | Document Core for document-field mapping and explicit input policy | Persistence for DB/backup source; E6 and engines for assets/payloads | Each owner preserves its own source domain; no guessed legacy mapping |
| DC-L1-13 Acceptance/rejection observability | Document Core | Producers and Command & History consume outcomes; Persistence consumes commit eligibility | Core owns structured admission result; caller behavior remains caller-owned |
| DC-L1-14 Minimum evidence | Each accountable owner for its own behavior; Core coordinates Core-level evidence | E1–E7, E6, Persistence and producers for their respective proof | Evidence criterion, not a new implementation owner; integrated evidence remains attributable |

### 9.2 L2 — 20 complete-foundation and integration criteria

| Criterion | Primary accountable owner | Contributors / dependencies | Allocation boundary |
|---|---|---|---|
| DC-L2-01 Complete typed domain envelopes | E1–E7 individually for payload contracts; Core for envelope admission | E6 for asset payload/reference declarations; Page Flow for placement/fragment declarations | No universal payload semantics are transferred to Core |
| DC-L2-02 Stable Page identity/order | Document Core for Page identity and logical membership/order | E1 for page-space boundary; Page Flow consumes order and placement | Core identity/order is distinct from spatial position and rendered placement |
| DC-L2-03 Stable logical Question identity | E7 | Core validates uniqueness and document-local references | Semantic identity is E7-owned, not minted by Core |
| DC-L2-04 Logical Part hierarchy | E7 | Core validates graph closure and references | Part semantics and hierarchy are E7-owned |
| DC-L2-05 Fragment ownership and continuity | Page Flow for fragments/reflow; E7 for semantic continuation/ownership | Core validates identity/reference continuity; E1 owns spatial presentation | Core is not the fragmentation or reflow engine |
| DC-L2-06 Explicit semantic ordering | E7 for Question/Part order; Core for Document/Page order | E1 z-order; Page Flow placement | Semantic order is not inferred from coordinates or display numbering |
| DC-L2-07 Cross-domain reference integrity | Document Core for document-wide graph/reference validation | E1–E7 and E6 declare and validate owner-specific references | Core checks graph integrity; owners define domain validity |
| DC-L2-08 E6 AssetId integration | E6 | Core validates document-level reference/ownership status; Persistence stores references | E6 retains AssetId registry, bytes, variants and lifecycle |
| DC-L2-09 Question/Part grade ownership | E7 | Core validates document graph references; Command & History routes structural changes; Persistence stores accepted state | Grade semantics and ownership remain E7-owned |
| DC-L2-10 Import/restore/duplicate operation contracts | Command & History for operation orchestration; each producer/importer for candidate/provenance | Core admission; Persistence commit; E6 asset effects; E7 semantic copy/delete | This is a split lifecycle obligation, not a Core-only feature |
| DC-L2-11 Reference remapping | Each importing/copying producer for mapping execution; E7/E6 for their owned IDs/references | Core validates resulting graph and uniqueness | Core does not mint external semantic IDs or perform owner-specific remapping |
| DC-L2-12 Versioned document migrations | Document Core for document-schema dispatch/adapters | Persistence for DB migration/transaction; E1–E7 for payload migrations; E6 for asset migration | Migration domains remain separate and owner-bound |
| DC-L2-13 Authentic legacy compatibility | Persistence for historical DB/backup corpus and storage restoration; each domain owner for its legacy payload | Core for document-field mapping/admission; E6 for asset references; producers/importers for source provenance | No broad compatibility claim without authentic representative source corpus |
| DC-L2-14 Snapshot isolation | Document Core for accepted candidate/snapshot immutability boundary | Persistence consumes exact snapshot; Command & History coordinates operation | Core acceptance cannot be invalidated by caller mutation after acceptance |
| DC-L2-15 Atomic mutation coordination | Command & History for logical operation orchestration | Core admission; Persistence durable commit; E6 asset stage/compensation; producers supply candidates | Cross-resource atomicity is coordinated, not owned solely by Core |
| DC-L2-16 Reflow integration | Page Flow | E1 measurements/placement; E7 semantic order/identity; Core admission | Page Flow owns reflow; Core validates submitted candidate and identity integrity |
| DC-L2-17 Restore and recovery integrity | Persistence for durable restore/recovery; E6 for asset recovery | Producer/importer provenance; Core candidate admission; Command & History operation coordination | No assumption that Core owns DB/file rollback or asset recovery |
| DC-L2-18 Delete/retention integrity | E7 for semantic deletion; E6 for asset retention; Command & History for history lifecycle | Core validates resulting graph; Persistence commits | Each owner controls its own dependent records/resources |
| DC-L2-19 PDF/output consistency | PDF & Print | Core supplies accepted canonical state; E6 resolves assets; E7 supplies semantic content/numbering; Page Flow supplies layout state | Core does not own rendering, PDF fidelity, or print acceptance |
| DC-L2-20 Full release-scope acceptance evidence | Each system/engine owner for its own evidence; integration coordinator to be explicitly designated | Core, E1–E7, E6, Persistence, Command & History, Page Flow, PDF & Print and producers | Integrated evidence must be assembled without assigning all test ownership to Core |

### 9.3 L3 — 10 conditional maturity domains

The controlling source does not approve L3 as mandatory scope and does not establish accountable owners or measurable acceptance budgets for these proposals. Accordingly, **no implementation owner is assigned in this round**. The functional owner indicated below is only a likely domain to consult if the owner later promotes the proposal; it is not an assignment or commitment.

| Criterion | Proposal domain | Likely domain to consult if separately promoted | Current allocation |
|---|---|---|---|
| DC-L3-01 Schema evolution governance | Compatibility matrix, migration diagnostics, rollout/rollback and support window | Core + Persistence + payload owners | UNASSIGNED — proposal only |
| DC-L3-02 Recovery and integrity diagnostics | Malformed documents, missing assets, broken references and interrupted-write diagnostics | Core + Persistence + E6 | UNASSIGNED — proposal only |
| DC-L3-03 Large-document performance | Representative corpus and measurable latency/memory budgets | Core + E1–E7 + Page Flow + Persistence | UNASSIGNED — proposal only |
| DC-L3-04 Incremental validation | Dependency-aware validation equivalent to full validation | Core + domain validator owners | UNASSIGNED — proposal only |
| DC-L3-05 Observability and diagnostics | Error taxonomy, correlation, migration/recovery logs and privacy-safe diagnostics | Core + Command & History + Persistence + owners | UNASSIGNED — proposal only |
| DC-L3-06 Fault-injection resilience | Crash, storage exhaustion, corrupt payload and asset-store failure testing | Persistence + E6 + Core + test owners | UNASSIGNED — proposal only |
| DC-L3-07 Safe extension seams | New payload versions/engines without bypass or compatibility break | Core + E1–E7 | UNASSIGNED — proposal only |
| DC-L3-08 Long-term integrity audit | Non-destructive scans for duplicate IDs, orphan references, unsupported versions and asset inconsistencies | Core + Persistence + E6 + domain owners | UNASSIGNED — proposal only |
| DC-L3-09 Scale and concurrency policy | Concurrent editors/external writers, only if approved | Product owner + Persistence + Command & History + Core | UNASSIGNED — conditional scope |
| DC-L3-10 Interchange/archival readiness | Versioned interchange and archival integrity manifest, only if approved | Product owner + Core + Persistence + E6 + export/import owners | UNASSIGNED — proposal only |

### 9.4 Cross-level and source-control exceptions

The following are deliberately not silently resolved by this allocation:

1. **44-criterion count versus historical 38-family list:** the 38-to-44 mapping remains NOT ESTABLISHED. This plan uses only the current 14/20/10 criterion register.
2. **Proposed requirements:** REQ-DATA-001…004 remain PROPOSED. Their traceability to L1/L2 criteria does not promote them to approved release requirements.
3. **Legacy requirement wording:** REQ-LEGACY-001/002/004 are recorded as approved, but their exact canonical wording was not available in the inspected controlling register; their precise criterion mapping remains limited and must not be guessed. REQ-LEGACY-003 remains PROPOSED.
4. **REQ-DATA-006:** recorded as APPROVED — PLANNED in the final matrix; its exact impact and criterion allocation must be carried from its controlling source rather than inferred here.
5. **Split-owned criteria:** DC-L1-07, DC-L1-10, DC-L1-11, DC-L1-14 and DC-L2-05/10/11/13/15/17/18/20 require owner-attributed contributions. A shared outcome does not erase the separate accountabilities.
6. **L3 ownership:** no owner, budget, or mandatory exit criterion is created by this table. Promotion requires a separate owner decision.

### 9.5 Round 2 outcome

**Allocation result:** All 14 L1 and 20 L2 criterion identifiers have a primary accountable owner or an explicitly split ownership statement. All 10 L3 domains are registered as conditional proposals with no execution owner assigned. The matrix deliberately preserves unresolved source wording and authority gaps rather than filling them by inference.

**Not a completion claim:** Allocation does not mean the criteria are approved, implemented, evidenced, accepted, or closed. Current technical statuses remain L1 NOT MET, L2 NOT MET, and L3 NOT ASSESSABLE AS APPROVED SCOPE.

**Round 3 input:** Use this allocation as the ownership baseline when defining criterion-specific acceptance conditions, evidence types, evidence sources, evidence producers, and acceptance authority. Any ambiguity exposed there must be recorded as unresolved; do not silently reassign ownership.

