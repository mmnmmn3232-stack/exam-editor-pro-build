# Document Core — Three-Level Boundary & Closure Adjudication

**Project:** Exam Editor Pro  
**Branch:** `phase-2-engine-map`  
**Status:** PLANNING ONLY — ROUND 3 OF 6 COMPLETE  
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
| 3 of 6 | Define closure conditions | Criterion-level acceptance and evidence matrix | COMPLETE |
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
| This six-round adjudication plan | ROUND 3 OF 6 — IN PROGRESS |

**No closure claim:** This document does not accept Document Core closure, does not declare any level technically closed, and does not authorize execution.

## 8. Change log

- **Round 1 of 6:** Established the separate purpose, scope, exclusions, current status, and cross-system boundary principles for L1, L2, and L3. Repository update verified on branch `phase-2-engine-map`.
- **Round 2 of 6:** Allocated all 14 L1 and 20 L2 criteria to accountable owners or explicit split ownership; recorded all 10 L3 proposals without inventing implementation owners; preserved unresolved source-authority gaps.
- **Round 3 of 6:** Defined criterion-level acceptance conditions, evidence classes, evidence producers and technical evidence-acceptance boundaries for all 14 L1 and 20 L2 criteria; documented conditional evidence only for the 10 unapproved L3 proposals.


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



## 10. Round 3 — Criterion-level closure conditions and evidence rules

**Round objective:** Define, for every registered criterion, the observable acceptance condition, the evidence that could prove it, the evidence-producing owner, and the authority that accepts the evidence for adjudication. This is a planning specification only. No evidence is requested or generated in this round; no test is authored or executed; no contract, implementation, or production change is authorized.

### 10.1 Evidence and adjudication rules applying to all levels

**Evidence classes**
- **A — Normative/contract evidence:** approved, versioned contract or decision defining required behavior and ownership. Necessary where behavior or policy must be unambiguous; never proves production operation by itself.
- **B — Source/architecture evidence:** traceable implementation and route inventory showing where behavior is enforced. Source presence alone does not prove runtime behavior.
- **C — Executed verification evidence:** reproducible positive/negative tests with exact build/commit, environment, inputs, expected and actual results, and retained logs/artifacts.
- **D — Production/operational evidence:** runtime traces, persisted records, transaction/recovery outcomes, or representative real data proving the deployed path behaves as required.
- **E — Historical/corpus evidence:** authentic, appropriately anonymized legacy records/backups/exports with provenance, coverage description, and repeatable expected mappings.
- **F — Owner attestation:** signed, bounded statement from the accountable owner identifying what was examined, the exact version/scope, exceptions, and evidence references. Attestation supplements artifacts; it does not replace executable proof where behavior must be tested.

**Minimum evidence quality:** Every evidence item must identify criterion ID, owner, exact artifact/version/commit or environment, date, scope and exclusions, method, observed result, exceptions, and an immutable or retrievable reference. Screenshots or narrative claims without traceable underlying artifacts are corroborative only. Synthetic fixtures cannot establish authentic legacy compatibility. Authored-but-unexecuted tests are specifications, not execution evidence. Passing a component test does not establish cross-system integration.

**Acceptance authority — two distinct meanings:**
1. The **technical evidence owner** confirms that the evidence faithfully represents the behavior or data in that owner's domain. Shared criteria require each named owner to attest only to its own contribution.
2. The **project owner** makes the final project-level adjudication and decides whether a level or Document Core closure is accepted. Document Core's runtime authority to admit/reject a document candidate is not the same thing as authority to approve its own audit evidence.

No evidence can be self-accepted by the producing implementation team as final project closure. No silence or missing response is deemed approval or owner failure.

**Criterion disposition vocabulary:** MET (all applicable conditions and evidence accepted); PARTIAL (some conditions evidenced, at least one remains open); NOT MET (required behavior absent or contradicted); NOT EVIDENCED (implementation/behavior may exist but proof is missing); BLOCKED (cannot be assessed until a named dependency/decision is resolved); NOT ASSESSABLE (scope or acceptance budget is not approved); OUT OF SCOPE (explicitly excluded). These states must not be collapsed into a binary green status.

### 10.2 L1 — Minimum foundation: acceptance and evidence matrix

| ID | Acceptance condition — what must be true | Required proof class / evidence | Evidence producer(s) | Technical evidence acceptance |
|---|---|---|---|---|
| DC-L1-01 | One canonical root envelope represents document identity, metadata, schema version, ordered pages and document-scoped settings without competing representations | A+B+C: approved envelope definition; source/route trace; round-trip and malformed-envelope results | Document Core; producers identify submitted shapes | Document Core owner for Core envelope; project owner for final adjudication |
| DC-L1-02 | Document, Page and visual Element identities have explicit types, uniqueness scope, requiredness and reference rules; Page identity is not its array index | A+B+C: identity policy; model/schema and creation/import traces; duplicate/missing-ID positive-negative results | Core for Document/Page; relevant producer/engine owners for their created IDs | Each identity owner for its own IDs; Core for graph rules; project owner for final |
| DC-L1-03 | New, opened and deserialized candidates enter the same Core admission path before becoming active canonical state | A+B+C+D: complete constructor/open/deserialize route inventory; source trace; route tests; runtime traces on supported entry points | Document Core and all candidate-producing/opening routes | Core accepts admission evidence; each producer confirms route coverage; project owner adjudicates |
| DC-L1-04 | Every production mutation route submits the candidate to one Core accept/reject authority; no editor/import/restore route commits around it | A+B+C+D: exhaustive mutation-route inventory; bypass analysis; negative bypass tests; production traces or enforceable route controls | Core; Command & History; editor/import/restore producers; Persistence | Each route owner attests coverage; Core confirms gate; project owner adjudicates |
| DC-L1-05 | Required fields, identity uniqueness, valid page membership, finite geometry, positive dimensions, supported discriminators and basic references have deterministic rules | A+B+C: invariant catalogue mapped to implementation; positive/negative test results with prior-state preservation | Core; E1 and relevant domain owners for semantic input constraints | Core for document-wide invariants; domain owners for their own constraints |
| DC-L1-06 | Unsupported content is rejected or preserved under an explicit safe opaque rule; it is never silently reinterpreted as another type | A+B+C: discriminator/payload-version policy; unknown-type tests; retained payload comparison | Core for envelope behavior; E1–E7 for payload/version semantics | Core and relevant domain owners within their boundaries |
| DC-L1-07 | Coordinate unit, origin, axes, precision, bounds and legacy defaults are explicit; existing dimensions are not silently reinterpreted | A+B+C+E: approved coordinate policy; conversion/source traces; fractional/custom/legacy fixtures and exact round-trip results | E1 for coordinate semantics; Core for document preservation; Persistence for stored source | E1 accepts coordinate meaning; Core/Persistence accept their respective preservation behavior |
| DC-L1-08 | Supported canonical document state serializes/deserializes deterministically; malformed or unsupported input has defined reject/preserve behavior | A+B+C: canonical serialization rules; deterministic repeated round trips; malformed/unknown payload outcomes | Core; payload owners for payload serialization declarations | Core for document canonicalization; each payload owner for its payload |
| DC-L1-09 | Document schema, payload versions and database schema have separate definitions and explicit compatibility/upgrade responsibilities | A: version ownership and compatibility policy; B+C: dispatch/migration traces and cross-version selection tests | Core for document schema; Persistence for DB schema; E1–E7 for payload versions | Each owner accepts its own version domain; project owner adjudicates cross-domain consistency |
| DC-L1-10 | Persistence commits only the exact Core-accepted snapshot; commit failure cannot expose partially accepted canonical state | A+B+C+D: admission receipt/snapshot binding definition; source trace; mismatch/replay/failure tests; transaction and runtime records | Core for admission result; Persistence for durable commit; Command & History for operation coordination | Core accepts admission proof; Persistence accepts transaction proof; project owner adjudicates hand-off |
| DC-L1-11 | A candidate cannot be accepted with a malformed or unresolved asset reference except under an explicit approved missing-asset state | A+B+C+D: asset-reference contract; AssetId/ownership lookup trace; missing/invalid asset tests and runtime evidence | E6 for asset registry/status/lifecycle; Core for admission check; Persistence for stored references | E6 accepts asset truth; Core accepts document gate; project owner adjudicates |
| DC-L1-12 | Legacy fields are preserved or explicitly rejected; no silent deletion, coercion, or coordinate reinterpretation occurs | A+B+E+C: field mapping and unknown-field policy; authentic corpus/provenance; before/after structural comparisons and migration results | Core for document fields; Persistence for DB/backup source; E6 and engines for owned payloads/assets | Each source-domain owner accepts its mapping; project owner adjudicates overall compatibility |
| DC-L1-13 | Core returns structured, deterministic acceptance/rejection information and rejected candidates leave prior accepted state unchanged | A+B+C: result/error taxonomy; caller/source trace; invalid-candidate and prior-state-preservation tests | Document Core; producers and Command & History as consumers | Core accepts result contract/behavior; callers confirm handling of their side |
| DC-L1-14 | The complete L1 minimum suite is authored and executed against actual Core boundary, including positive, negative, serialization, save/reopen and bypass cases | A+C+D: approved test-to-criterion mapping; executed test report tied to exact build/commit; route coverage and retained artifacts | Core test owner plus each route/owner for its integration cases | Each technical owner validates its evidence; project owner accepts L1 exit adjudication |

**L1 exit rule:** L1 can be MET only when every in-scope L1 criterion is MET, all applicable routes are inventoried, the common admission boundary is demonstrated, and required negative/integration evidence is executed and accepted. A paper contract or source-code inspection alone cannot close L1.

### 10.3 L2 — Complete foundation and cross-owner integration: acceptance and evidence matrix

| ID | Acceptance condition — what must be true | Required proof class / evidence | Evidence producer(s) | Technical evidence acceptance |
|---|---|---|---|---|
| DC-L2-01 | All in-scope E1–E7 payloads have approved typed/versioned envelopes; Core validates envelope integrity while domain semantics remain owner-controlled | A+B+C: owner-approved payload contracts; Core envelope traces; valid/invalid version tests per engine | E1–E7 individually; Core for envelope integration | Each engine accepts its payload semantics; Core accepts envelope behavior |
| DC-L2-02 | Every Page has stable identity and explicit logical order independent of index and render position | A+B+C: page identity/order policy; persisted model traces; reorder/move/reopen tests | Core; Page Flow and E1 as consumers/dependencies | Core for identity/order; Page Flow/E1 for their use of it |
| DC-L2-03 | Each logical Question has stable identity independent of fragments, page, coordinates, list index and display number | A+B+C: E7 Question identity contract; creation/move/reflow/save-reopen tests | E7; Core validates uniqueness/references | E7 accepts semantic identity; Core accepts graph integrity |
| DC-L2-04 | Semantic Parts have stable IDs, explicit parent/owner links and independent order; visual fragments are not misclassified as Parts | A+B+C: E7 Part model and hierarchy rules; create/reorder/delete/fragment distinction tests | E7; Core validates document graph | E7 for Part semantics; Core for graph closure |
| DC-L2-05 | Each visual fragment maps to exactly one semantic owner/page; reflow/regeneration does not change logical identity or grade ownership | A+B+C: Page Flow fragment contract; E7 owner continuity rules; multi-page reflow/regeneration tests | Page Flow and E7; E1 for spatial behavior; Core for candidate integrity | Page Flow/E7/E1 accept their own behavior; Core accepts graph integrity |
| DC-L2-06 | Page, Question and Part order are authoritative and independent; coordinates and display numbers are projections, not semantic order | A+B+C: order ownership policy; reorder/move/renumber tests across save/reopen/reflow | Core for document/page order; E7 for Question/Part; E1/Page Flow for presentation | Each order owner accepts its semantics; Core accepts document-level structure |
| DC-L2-07 | All document-local cross-domain references are closed and typed; Core validates graph integrity while owners validate domain-specific meaning | A+B+C: reference catalogue; graph validator trace; orphan/duplicate/wrong-type negative tests | Core plus E1–E7/E6 for reference declarations | Core for graph integrity; each owner for domain validity |
| DC-L2-08 | Canonical content uses stable E6 AssetIds; Core checks reference validity while E6 owns bytes, variants, metadata and lifecycle | A+B+C+D: AssetId contract; document reference trace; missing/duplicate/unauthorized asset tests; runtime registry evidence | E6; Core; Persistence for stored reference | E6 accepts asset identity/lifecycle; Core accepts document linkage |
| DC-L2-09 | Marks bind to stable Question/Part owners with one source of truth and approved derived-total behavior through structural changes | A+B+C: E7 grade ownership/mode rules; reorder/move/delete/round-trip and total consistency tests | E7; Core validates references; Persistence stores accepted state | E7 accepts grading semantics; Core/Persistence accept their own boundaries |
| DC-L2-10 | Import, restore, restore-as-copy, replace, append/insert and duplicate have explicit identity, remapping, grade and asset semantics | A+B+C: operation contracts; route inventory; per-operation success/conflict/failure tests | Command & History and each producer/importer; E7/E6 for semantic/asset policies | Each operation owner and affected domain owner accepts its contribution; project owner adjudicates integrated result |
| DC-L2-11 | Copy/import produces complete old-to-new mappings for all relevant owned IDs and rewrites every internal reference before acceptance; no source aliasing/collision remains | A+B+C: mapping algorithm/ownership rules; graph-diff reports; collision, alias and dangling-reference tests | Importing producer; E7/E6 and other ID owners for their namespaces; Core validates result | ID owner accepts mapping of its IDs; Core accepts resulting graph |
| DC-L2-12 | Supported document versions have explicit migration chain, support matrix, future-version policy, non-destructive adapters and idempotence | A+B+C+E: migration policy; dispatcher/source trace; authentic versioned corpus; repeat-migration and unknown-version results | Core for document schema; Persistence for DB; E1–E7 for payload migrations; E6 for asset migration | Each migration owner accepts its domain; project owner adjudicates overall support claim |
| DC-L2-13 | Authentic anonymized historical DB/backup/export corpus covers declared supported legacy shapes and semantic cases | E+C: corpus inventory/provenance/coverage; representative source records; expected-vs-actual migration and preservation reports | Persistence for DB/backup corpus; Core and domain owners for mapping; E6 for assets | Each source owner attests corpus and mapping coverage; project owner accepts compatibility claim |
| DC-L2-14 | Accepted snapshots cannot be changed through caller-owned references, including nested collections/payloads | A+B+C: immutability/isolation contract; aliasing and post-acceptance mutation tests | Core; consumers that retain or transform snapshots | Core accepts snapshot isolation; project owner adjudicates |
| DC-L2-15 | One logical mutation has coordinated semantics: Command & History orchestrates; Core accepts/rejects; Persistence commits; E6 side effects have recoverable failure outcomes | A+B+C+D: operation lifecycle/transaction boundary; injected failure tests at each stage; durable records and recovery traces | Command & History, Core, Persistence, E6 | Each owner accepts its stage; project owner accepts end-to-end atomicity claim |
| DC-L2-16 | Page Flow consumes domain measurements and semantic order, generates fragments/page assignments, and submits a candidate without changing semantic identity | A+B+C: Page Flow integration contract; identity snapshots before/after; reflow and failure tests | Page Flow; E1 and E7; Core | Page Flow/E1/E7 accept layout and semantic behavior; Core accepts candidate integrity |
| DC-L2-17 | Restore/import validates document+asset graph and recovers from partial failure without accepted partial document or dangling asset state | A+B+C+D: restore/recovery policy; crash/failure injection at stages; database and asset-store before/after evidence | Persistence, E6, importer/producer, Core, Command & History | Each owner accepts its recovery domain; project owner adjudicates integrated recovery |
| DC-L2-18 | Delete/retention handles semantic owners, Parts, fragments, grades, assets and history under explicit owner policies without orphaning or silent reassignment | A+B+C: deletion/retention policies; dependency graph; delete/undo/retention and orphan-scan results | E7, E6, Page Flow, Command & History, Persistence; Core validates remaining graph | Each domain owner accepts its retention semantics; Core accepts graph integrity |
| DC-L2-19 | PDF/Print output reflects accepted canonical content, hierarchy, numbering, marks and resolved assets consistently | A+B+C+D: renderer input contract; canonical-vs-output comparison corpus; export/preview/print verification artifacts | PDF & Print; Core supplies accepted state; E7/E6/Page Flow supply owned data | PDF & Print accepts output fidelity; source owners attest semantic inputs; project owner adjudicates release claim |
| DC-L2-20 | Full release-scope acceptance covers create/edit/reorder/move/reflow/delete/import/restore/duplicate/migration/save-reopen and failure recovery across owners | A+C+D: approved integrated test matrix; executed end-to-end reports; exact build/commit/environment; owner sign-offs and defect disposition | Each participating owner for own routes; integrated test coordinator must be explicitly designated before execution | Each owner validates own evidence; project owner makes final L2 adjudication |

**L2 exit rule:** L2 can be MET only when all applicable L1 prerequisites and all in-scope L2 criteria are MET, every cross-owner contribution is evidenced by its owner, authentic legacy coverage is accepted, and end-to-end failure/recovery and output evidence are accepted. A collection of individually passing engine tests is not sufficient without integrated route and lifecycle proof.

### 10.4 L3 — Proposed maturity domains: evidence is conditional, not a closure obligation

L3 has no approved acceptance budget, mandatory release scope, or assigned accountable owners. The following rows are only a planning placeholder for what evidence would be considered **if** the project owner separately promotes a domain. No L3 pass/fail judgement is made now.

| ID | Proposed acceptance condition if promoted | Potential evidence if promoted | Owner status / acceptance |
|---|---|---|---|
| DC-L3-01 | Approved compatibility matrix, diagnostics, rollout/rollback and support window | A+B+C: governance policy, migration telemetry, staged rollout and rollback reports | No owner assigned; owner decision required |
| DC-L3-02 | Detect and report malformed documents, missing assets, broken references and interrupted writes without silent destructive repair | B+C+D: diagnostic scan, recovery reports, non-destructive repair tests | No owner assigned; owner decision required |
| DC-L3-03 | Agreed representative corpus meets explicit latency and memory budgets | Corpus definition, benchmark harness, reproducible benchmark results | No owner/budget assigned; owner decision required |
| DC-L3-04 | Incremental validation produces outcomes equivalent to full validation | Equivalence specification, differential test corpus and executed results | No owner assigned; owner decision required |
| DC-L3-05 | Structured error taxonomy, operation correlation and privacy-safe diagnostics support reproducible failure analysis | Logging/diagnostic policy, sample traces, privacy review and reproduction evidence | No owner assigned; owner decision required |
| DC-L3-06 | Fault injection across crash, storage exhaustion, corrupt payload and asset-store failure yields deterministic safe recovery | Fault matrix, injected-failure logs, before/after durable-state evidence | No owner assigned; owner decision required |
| DC-L3-07 | New payload/engine extensions cannot bypass Core or break supported prior documents | Extension policy, route inventory, compatibility and bypass tests | No owner assigned; owner decision required |
| DC-L3-08 | Integrity scans report duplicate IDs, orphan references, unsupported versions and asset inconsistencies non-destructively | Scan specification, corpus reports, false-positive review and repeatability evidence | No owner assigned; owner decision required |
| DC-L3-09 | If concurrent editing is approved, revision conflicts are explicit and do not silently overwrite semantic changes | Approved concurrency scope, conflict policy, concurrent-write tests and traces | Conditional; product owner must first approve scope |
| DC-L3-10 | If archival/interchange is approved, export/import manifests verify identity and references without data loss | Approved interchange contract, integrity manifests, independent round-trip verification | Conditional; product owner must first approve scope |

**L3 disposition:** NOT ASSESSABLE AS APPROVED SCOPE. These candidate conditions must not be used to block L1/L2 closure, and their absence must not be described as a failure.

### 10.5 Evidence register and acceptance record required later

Round 4 will place each missing evidence item in a deferred register with, at minimum:
- criterion ID and level;
- precise evidence artifact or result required;
- accountable evidence producer and any contributing owners;
- technical evidence acceptance owner;
- project-level adjudication authority;
- dependency/decision that must precede evidence production;
- whether a contract, owner request, implementation, test execution, or production observation would later be needed;
- explicit status: NOT REQUESTED, NOT PROVIDED, PROVIDED—PENDING REVIEW, ACCEPTED, REJECTED, or NOT APPLICABLE with rationale.

No request, contract, test, or implementation is issued by creating that register.

### 10.6 Round 3 disposition

The 14 L1 and 20 L2 criteria now have criterion-specific acceptance conditions, evidence classes, evidence producers, and technical evidence-acceptance boundaries. The 10 L3 domains have conditional evidence descriptions only; they remain unapproved and unassessable. Where responsibility is split, acceptance is split by contribution and final adjudication remains with the project owner.

**Important limitation:** This is an evidence plan, not evidence. It does not change the existing technical dispositions: L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE. It does not accept Document Core closure.

**Round 4 input:** Register every currently known gap and each later decision, contract location, evidence request location, and implementation/test location against the exact criterion and owner. Keep all such work deferred and unissued.

