# Document Core — Three-Level Boundary & Closure Adjudication

**Project:** Exam Editor Pro  
**Branch:** `phase-2-engine-map`  
**Status:** PLANNING ONLY — SIX-ROUND ADJUDICATION COMPLETE; TECHNICAL CLOSURE OPEN  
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
| 4 of 6 | Register gaps and deferred obligations | Gap, decision, evidence, contract-location, and execution-location registers | COMPLETE |
| 5 of 6 | Establish no-bypass controls | Mandatory execution gates, dependencies, and stop conditions | COMPLETE |
| 6 of 6 | Final adjudication | Independent level rulings and owner decision package | COMPLETE |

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
| This six-round adjudication plan | COMPLETE — 6 OF 6 ROUNDS |

**No closure claim:** This document does not accept Document Core closure, does not declare any level technically closed, and does not authorize execution.

## 8. Change log

- **Round 1 of 6:** Established the separate purpose, scope, exclusions, current status, and cross-system boundary principles for L1, L2, and L3. Repository update verified on branch `phase-2-engine-map`.
- **Round 2 of 6:** Allocated all 14 L1 and 20 L2 criteria to accountable owners or explicit split ownership; recorded all 10 L3 proposals without inventing implementation owners; preserved unresolved source-authority gaps.
- **Round 3 of 6:** Defined criterion-level acceptance conditions, evidence classes, evidence producers and technical evidence-acceptance boundaries for all 14 L1 and 20 L2 criteria; documented conditional evidence only for the 10 unapproved L3 proposals.
- **Round 4 of 6:** Registered the known criterion-level gaps, unresolved owner decisions, all 13 prepared-but-unissued OERs, verified governance-document locations, unestablished physical-contract locations, deferred evidence/execution artifact locations, dependencies and stop conditions.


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



## 11. Round 4 — Gap, decision, contract, evidence and deferred-execution registers

**Round objective:** Turn the Round 3 acceptance matrix and the controlling audit records into a traceable register of known gaps and deferred obligations. This section identifies where future work would be governed and recorded; it does not create, issue, approve or execute any of that work.

### 11.1 Controlling disposition and evidence-intake baseline

| Item | Current recorded state | Treatment in this register |
|---|---|---|
| Document Core | OPEN — NOT CLOSED | No status change |
| L1 / L2 | NOT MET / NOT MET | Required proof remains outstanding |
| L3 | NOT ASSESSABLE AS APPROVED SCOPE | Proposal only; no mandatory obligation |
| C-L2-A…E | APPROVED — SCOPE BOUNDARY ONLY; all OPEN | Evidence gates, not new owners or implementation packages |
| DIR-01…DIR-16 | OPEN proof obligations | Preserve their existing source and authority; do not imply implementation |
| OPEN-DAC-03…07 | OPEN | Design/decision gaps remain open; physical schema/API/implementation is not approved by this register |
| E6 | Specification-level audit CLOSED only | Production asset lifecycle evidence remains open; OPEN-DAC-05 remains open |
| E7 | Audit OPEN | Semantic identity/grade evidence remains outstanding |
| Command & History | PHASE HOLD | No transition or workstream start |
| OER requests | 13 PREPARED — NOT ISSUED | No response window, deadline, non-response or owner failure is inferred |

**Evidence intake rule:** The Round 7 intake record is the latest recorded evidence sweep. It found no formal owner response packages. E1 minimum-core CI and the draft/unmerged grade-grid PR are bounded supporting artifacts only; they do not satisfy the full E1 request, Core admission integration, Persistence receipt gating or PDF/Print acceptance. All other owner packages were not submitted. This is a record of the reviewed intake, not a claim that no artifact could ever exist outside the inspected sources.

### 11.2 Known gap register — criterion and gate traceability

Statuses below describe the current audit record, not a new live code inspection. **NOT EVIDENCED** means the required proof is absent from the reviewed closure package; it does not assert that no implementation exists anywhere. **NOT MET** is used only where the audit records a directly observed missing or bypassed capability.

| Criteria | Known gap / outstanding obligation | Primary gate(s) | Current evidence disposition |
|---|---|---|---|
| DC-L1-01 | Generic document representation exists, but no integrated Core-owned canonical envelope/admission proof and approved invariant-to-envelope trace | C-L2-A, C-L2-C | PARTIAL SOURCE CONTEXT; NOT EVIDENCED for closure |
| DC-L1-02 | Production stable Page identity is not established; E7 Question/Part identity graph is not evidenced | C-L2-B | NOT MET / NOT EVIDENCED by domain |
| DC-L1-03 | Complete new/open/import/restore/deserialization convergence on a Core admission boundary is not demonstrated | C-L2-A, C-L2-E | NOT MET — route bypass findings recorded |
| DC-L1-04 | Direct Persistence save/bypass paths were observed in the inspected route inventory; no complete no-bypass proof | C-L2-A, C-L2-E | NOT MET |
| DC-L1-05 | Complete Core invariant catalogue tied to production validation and executed negative cases is absent | C-L2-A, C-L2-B | NOT EVIDENCED |
| DC-L1-06 | Owner-typed payload/version coverage and deterministic unknown-type behavior are not fully integrated/evidenced | C-L2-A, C-L2-C | NOT EVIDENCED |
| DC-L1-07 | E1 coordinate semantics and preservation need owner-bound, candidate-integrated proof; existing bounded E1 artifacts do not establish the full criterion | C-L2-B, C-L2-C | PARTIAL SUPPORT ONLY; NOT ACCEPTED |
| DC-L1-08 | Serialization exists and synthetic/basic authored round-trip material is recorded, but deterministic Core serialization and executed exact-revision proof are not established | C-L2-C | PARTIAL SOURCE/AUTHORED MATERIAL; NOT EVIDENCED as executed closure proof |
| DC-L1-09 | SQLite schema v2, DB v1→v2 edge and document marker/default 1 are observed; separate approved document-version policy and complete dispatch/migration proof remain absent | C-L2-C | PARTIAL SOURCE CONTEXT; NOT EVIDENCED for full criterion |
| DC-L1-10 | No Core-issued candidate-bound admission receipt consumed by Persistence at an atomic commit boundary is evidenced | C-L2-A, C-L2-E | NOT MET |
| DC-L1-11 | E6 specification-level ownership is established, but production asset lifecycle, integrity and Core-linked reference proof remain outstanding | C-L2-B, C-L2-E | NOT EVIDENCED; E6 specification closure is not production proof |
| DC-L1-12 | Synthetic/source-shaped legacy fixtures do not establish authentic historical compatibility or non-destructive preservation across supported corpus | C-L2-C, C-L2-D | NOT EVIDENCED; authentic corpus absent |
| DC-L1-13 | Structured deterministic Core accept/reject result and prior-state preservation are not established by production/executed evidence | C-L2-A | NOT EVIDENCED |
| DC-L1-14 | No complete executed L1 suite tied to an exact integrated Core build/commit and all applicable routes is recorded | C-L2-A…E | NOT EVIDENCED |
| DC-L2-01 | Complete E1–E7 typed/versioned payload contracts and Core envelope integration attestations are missing | C-L2-A, C-L2-C | NOT EVIDENCED |
| DC-L2-02 | Stable Page identity and explicit Core-owned page order are not established in production | C-L2-B | NOT MET / NOT EVIDENCED |
| DC-L2-03 | Stable semantic Question identity independent of fragments/index/order is not established; current optional grouping metadata is not a complete identity proof | C-L2-B | NOT MET / NOT EVIDENCED |
| DC-L2-04 | Production Part hierarchy/identity and independent semantic order are not evidenced | C-L2-B | NOT EVIDENCED |
| DC-L2-05 | Page Flow fragment-to-semantic-owner mapping and continuity evidence are incomplete | C-L2-B, C-L2-E | NOT EVIDENCED |
| DC-L2-06 | Independent authoritative order across Document/Page, Question/Part and visual z-order is not fully evidenced | C-L2-B | NOT EVIDENCED |
| DC-L2-07 | Integrated typed graph/reference validation and executed orphan/wrong-type/duplicate cases are absent | C-L2-B | NOT EVIDENCED |
| DC-L2-08 | Production E6 AssetId lifecycle and Core reference-integrity evidence are absent | C-L2-B, C-L2-E | NOT EVIDENCED |
| DC-L2-09 | Stable grade-to-Question/Part ownership and production persistence/reorder proof are absent; the draft grade-grid PR is bounded support only | C-L2-B, C-L2-E | PARTIAL SUPPORT ONLY; NOT ACCEPTED |
| DC-L2-10 | Complete route-by-route operation semantics and integrated import/restore/replace/append/duplicate failure outcomes are not evidenced | C-L2-A, C-L2-E | NOT EVIDENCED |
| DC-L2-11 | Complete old-to-new identity mapping and reference rewrite across all owner namespaces are not evidenced | C-L2-B, C-L2-D, C-L2-E | NOT EVIDENCED |
| DC-L2-12 | Complete document-schema and owner-payload migration chain/support matrix/idempotence proof is absent; DB v1→v2 alone does not satisfy it | C-L2-C | PARTIAL SOURCE CONTEXT; NOT EVIDENCED |
| DC-L2-13 | Authentic provenance-backed historical DB/document/backup corpus and end-to-end owner preservation reports are absent | C-L2-D | NOT PROVIDED in reviewed package |
| DC-L2-14 | Deep snapshot immutability and aliasing-isolation execution evidence is absent | C-L2-A, C-L2-E | NOT EVIDENCED |
| DC-L2-15 | Cross-system atomic mutation coordination, receipt-gated commit and staged E6 compensation/recovery evidence are absent | C-L2-A, C-L2-E | NOT MET / NOT EVIDENCED |
| DC-L2-16 | Page Flow reflow/fragment regeneration with semantic identity preservation and Core admission is not evidenced end-to-end | C-L2-B, C-L2-E | NOT EVIDENCED |
| DC-L2-17 | Restore crash/failure recovery with document+asset graph integrity and durable before/after evidence is absent | C-L2-D, C-L2-E | NOT EVIDENCED |
| DC-L2-18 | Cross-owner deletion/retention behavior for semantic entities, assets and history is not fully evidenced; owner policy boundaries must remain distinct | C-L2-B, C-L2-E | NOT EVIDENCED |
| DC-L2-19 | PDF/Print consumption of accepted canonical state and final output fidelity/physical print acceptance are not established | C-L2-E | PARTIAL SUPPORT ONLY; NOT ACCEPTED |
| DC-L2-20 | Full integrated release-scope suite, exact revision, complete owner attestations and failure/recovery results are absent | C-L2-A…E | NOT PROVIDED / NOT EVIDENCED |
| DC-L3-01…10 | No approved L3 scope, budget, owners or mandatory acceptance thresholds | Not applicable until promoted | NOT ASSESSABLE AS APPROVED SCOPE |

**Cross-gate concentration:** C-L2-A is blocked by the absent integrated Core admission/receipt boundary; C-L2-B by production identity graph and owner reference evidence; C-L2-C by document/payload evolution and exact-revision execution proof; C-L2-D by authentic historical corpus and source-preservation proof; C-L2-E by complete producer-route/no-bypass and integrated lifecycle evidence. No single gate can be closed by substituting evidence from another gate.

### 11.3 Unresolved decision register — project-owner decisions versus technical-owner decisions

| Decision ID | Decision / unresolved matter | Decision authority | Dependency / boundary | Current disposition |
|---|---|---|---|---|
| DEC-01 | Whether to authorize a future evidence-fulfillment phase and which specific evidence/implementation/test activities may be performed | Project owner | Separate scope and authorization required; no implied permission from this plan | DEFERRED — NOT REQUESTED IN THIS ROUND |
| DEC-02 | REQ-DATA-005 historical compatibility path: authorize provenance-backed authentic sample verification, or approve a narrowly bounded compatibility statement excluding unverified history | Project owner | Must precede any broad historical support claim; Persistence supplies DB/backup provenance, Core/domain owners supply mapping | OPEN — no choice inferred |
| DEC-03 | Whether to promote any DC-L3-01…10 proposal into approved scope, with owner, budget and thresholds | Project owner | Separate explicit scope decision; must not block L1/L2 while unpromoted | NOT PROMOTED |
| DEC-04 | Any waiver/deviation from an approved L1/L2 criterion | Project owner | Exact criterion, scope, rationale, residual risk, compensating control, accountable owner and revisit/expiry condition required | NONE RECORDED HERE |
| DEC-05 | OPEN-DAC-03…07 decisions and any physical schema/API implications | Project owner, informed by the accountable technical owners | Existing design-only proposals do not authorize physical schema/API or implementation | OPEN; preserve source register |
| DEC-06 | Concrete document schema/version/unknown-field policy within approved envelope scope | Core proposes; project owner approves boundary; Persistence separately owns DB schema | Do not conflate document schema, SQLite schema, engine payload versions, validator/ruleset versions or Persistence revision | OPEN / NOT FINALIZED |
| DEC-07 | E1–E7 payload/validator contract versions and applicability declarations | Each respective domain owner; Core owns orchestration/applicability policy within approved baseline | No engine may self-declare away required validation; preserve owner semantics | OWNER EVIDENCE NOT RECEIVED |
| DEC-08 | Persistence receipt verification, revision-CAS, transaction/read-back/recovery behavior | Persistence technical owner; project owner approves cross-system scope | Core owns admission; Persistence owns durable commit and recovery | NOT EVIDENCED |
| DEC-09 | E6 asset restore/stage/promote/compensation behavior, including OPEN-DAC-05 | E6 technical owner; project owner approves any scope/waiver | E6 retains asset lifecycle authority; Core validates document references | OPEN / NOT EVIDENCED |
| DEC-10 | Complete in-scope producer-route inventory and route ownership attestations | Each producer/system owner; Core coordinates the integrated inventory | Command & History remains on phase hold; no downstream transition | NOT COMPLETE |
| DEC-11 | Integrated test coordinator designation for DC-L2-20 | Project owner | No named coordinator is invented; each owner remains responsible for own evidence | UNASSIGNED |
| DEC-12 | Exact approved wording and criterion mapping for REQ-LEGACY-001/002/004 | Project owner/source authority via controlling requirements register | Existing records mark them APPROVED but the inspected source did not expose exact canonical wording; no mapping inferred | SOURCE TEXT / MAPPING NOT ESTABLISHED |
| DEC-13 | Whether to promote REQ-DATA-001…004 or REQ-LEGACY-003 | Project owner | They remain PROPOSED; traceability does not promote them | NOT PROMOTED |
| DEC-14 | How to treat approved planned REQ-DATA-006 in implementation sequencing | Project owner with E7/Persistence input | Status remains APPROVED — PLANNED; no execution implied | APPROVED — PLANNED; sequencing not authorized |

### 11.4 Prepared owner-evidence request register — exact locations and issue status

The authoritative prepared request instrument is:
`docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md`

Its Round 6 adversarial review is:
`docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md`

The Round 7 intake and adjudication is:
`docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md`

The final prior assessment is:
`docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md`

| Prepared request | Accountable role | Primary concern / gate coverage | Current state |
|---|---|---|---|
| OER-DC-01 | Document Core | Canonical envelope, invariants, candidate binding, sole admission, route convergence; C-L2-A and Core portions of B/C/E | PREPARED — NOT ISSUED |
| OER-E1 | Page & Canvas | Page-space/coordinate semantics, Page ID consumption, placement and interaction; applicable B/E | PREPARED — NOT ISSUED; bounded existing artifacts are insufficient |
| OER-E2 | Text | Typed text payload, TextBlock/TextRun and semantic references; applicable A/B/C/E | PREPARED — NOT ISSUED |
| OER-E3 | Mathematics & Matrix | Math/matrix AST, semantic validation and payload evolution; applicable A/B/C | PREPARED — NOT ISSUED |
| OER-E4 | Geometry | Typed geometry and domain validation; applicable A/B/C | PREPARED — NOT ISSUED |
| OER-E5 | Chemistry | Approved C1–C4/F1–F4 domain scope and validator evidence; applicable A/B/C | PREPARED — NOT ISSUED |
| OER-E6 | Assets | Asset identity, bytes, lifecycle, restore and integrity; applicable B/D/E | PREPARED — NOT ISSUED; specification closure does not close production evidence |
| OER-E7 | Question & Content | Question/Part/Content Block identity/order, grades and mixed content; applicable B/C/E | PREPARED — NOT ISSUED |
| OER-PER-01 | Persistence | Receipt-gated commit, revision CAS, transactions, read-back, recovery and historical DB evidence; A/C/D/E | PREPARED — NOT ISSUED |
| OER-PF-01 | Page Flow | Fragment identity, reflow and semantic continuity; B/E | PREPARED — NOT ISSUED |
| OER-CH-01 | Command & History | Operation orchestration/history lifecycle; E; explicitly phase-held | PREPARED — NOT ISSUED; PHASE HOLD |
| OER-PDF-01 | PDF & Print | Accepted-state consumption and final PDF/print fidelity; E | PREPARED — NOT ISSUED |
| OER-PO-01 | Project Owner | Scope/waiver decisions and final closure authority | PREPARED — NOT ISSUED |

**Request boundary:** These are references to already prepared requests, not newly issued requests. Do not dispatch messages, create issues, set deadlines, infer named recipients, open response windows or interpret silence as non-compliance. Any future issuance requires a separate explicit project-owner decision.

### 11.5 Contract and decision-document location register

| Contract / record category | Current controlling location or status | What it governs | Boundary / unresolved point |
|---|---|---|---|
| Three-level criteria, ownership and acceptance matrix | This document §§4, 9–10 | L1/L2/L3 scope, criterion owners, acceptance/evidence rules | Planning/adjudication only; not an implementation contract |
| Cross-gate evidence plan | `docs/architecture/PHASE-2_DOCUMENT_CORE_EVIDENCE_TRACEABILITY_REGISTER.md` §15 | C-L2-A…E evidence ownership, dependencies, provenance and acceptance | Existing evidence plan; no execution authorization |
| Prepared owner requests | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_5_OWNER_EVIDENCE_REQUEST_REGISTER.md` | Owner-specific evidence scope and response content | PREPARED — NOT ISSUED |
| Request adversarial audit | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_6_ADVERSARIAL_REQUEST_REGISTER_AUDIT.md` | Ownership correctness and request boundaries | Audit record; does not issue requests |
| Evidence intake record | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_7_EVIDENCE_INTAKE_AND_ADJUDICATION.md` | Actual repository intake and bounded artifact adjudication | No formal owner packages; no inferred non-response |
| Final prior closure assessment | `docs/architecture/PHASE-2_DOCUMENT_CORE_ROUND_8_FINAL_CLOSURE_ASSESSMENT.md` | Final prior sequence determination | NOT CLOSED; no Round 9 in that prior sequence |
| Approved design baselines | Existing owner-approved DAC/DIR records referenced by the controlling audit and decision brief | Design decisions only within their approved boundaries | Exact standalone file path not verified in this round; do not invent a path or imply physical schema/API approval |
| Physical Core schema/API/adapter contracts | No approved implementation-level contract location established by inspected records | Would define later implementation details if separately authorized | NOT CREATED / NOT APPROVED; no path assigned |
| E1–E7 owner payload/validator contracts | Owner-specific authoritative locations are not fully identified in the inspected record | Typed payload/version and domain validator semantics | Request/attestation needed under separate authorization; no substitute contract invented |
| Persistence technical contract | No approved physical receipt/transaction/CAS API contract location established here | Durable commit, revision, read-back and recovery | OPEN; design baseline does not authorize API/schema implementation |
| E6 production lifecycle contract | Specification audit exists; OPEN-DAC-05 remains open | Asset stage/restore/promote/compensation | Specification-level closure only; production contract/evidence not closed |
| L3 contracts | None | Conditional maturity proposals | NOT IN SCOPE unless promoted by project owner |

### 11.6 Deferred execution and evidence-location register

This table identifies where future proof would be produced or reviewed. It does not authorize creating these artifacts.

| Deferred work package | Expected future artifact location/type | Accountable producer(s) | Precondition / current state |
|---|---|---|---|
| Core envelope/admission implementation and route convergence | Core production source paths; exact paths to be identified from the authorized source revision | Document Core and candidate-producing route owners | DEC-01 authorization; relevant approved contract; C-L2-A/E |
| Core admission positive/negative and bypass tests | Core test suite and revision-bound CI/test artifacts | Core test owner plus route owners | Approved test scope and explicit test-execution authorization |
| Identity graph and reference validation | Core/E1–E7/E6 production source and owner contract locations | Core and each ID/semantic owner | Ownership rules and owner evidence; C-L2-B |
| Serialization/version dispatch and migration | Core document adapters/tests; Persistence DB migration artifacts; domain payload adapters | Core, Persistence, E1–E7, E6 | DEC-02/06/07 as applicable; approved version policy; C-L2-C |
| Authentic legacy corpus and preservation comparison | Controlled corpus manifest, anonymized source samples, provenance and comparison reports | Persistence; Core; E6 and relevant payload owners | Explicit authorized acquisition/handling; owner-accepted compatibility range; C-L2-D |
| Receipt-gated commit and recovery | Persistence source/tests, transaction/read-back logs, fault/recovery reports | Persistence; Core for admission receipt; E6 for asset side effects | Approved cross-system contract and explicit execution authorization; C-L2-A/E |
| Import/copy/restore/duplicate and ID remapping | Producer/importer source/tests, mapping reports, graph-diff artifacts | Each producer/importer, E7/E6, Core | Approved operation semantics and explicit implementation/test authorization |
| Page Flow fragment/reflow continuity | Page Flow source/tests and before/after semantic identity reports | Page Flow, E1, E7, Core | Owner contracts and explicit test authorization; C-L2-B/E |
| Delete/retention/history | Owner-specific lifecycle policies, source/tests and recovery/retention reports | E7, E6, Command & History, Persistence, Core | Preserve approved project deletion and independent PDF retention boundaries; separate authorization |
| PDF/Print parity and physical output | PDF renderer tests, generated artifact comparisons, device/printer evidence | PDF & Print with Core/E6/E7/Page Flow input attestations | Accepted-state contract and separate output/device acceptance authorization |
| Full integrated release suite | Integrated test matrix, executed CI/report bundle, owner sign-offs and defect disposition | Each system owner; coordinator unassigned pending DEC-11 | All relevant dependencies and explicit integrated-test authorization |
| L3 maturity evidence | No artifact location reserved | No owner assigned | Only after explicit L3 promotion and resourcing |

### 11.7 Dependencies, blockers and stop conditions

1. Do not start technical contract finalization until the relevant approved scope and technical owner are known; do not infer physical API/schema details from design baselines.
2. Do not request or acquire authentic legacy data until provenance, handling and the DEC-02 compatibility path are explicitly authorized.
3. Do not claim L1 admission closure before Core's sole decision boundary and every in-scope producer route are evidenced.
4. Do not claim L2 commit closure before Persistence proves exact-candidate receipt verification, revision handling, transaction/read-back and recovery.
5. Do not claim identity closure using visual fragment IDs, array positions, display numbers or optional grouping metadata as substitutes for stable semantic IDs.
6. Do not claim asset closure from E6 specification approval; production asset lifecycle and recovery remain separate proof.
7. Do not claim PDF/Print closure from renderer source or an E1 grade-grid handoff; accepted-state consumption and final output acceptance belong to PDF & Print.
8. Do not use synthetic fixtures to claim authentic historical compatibility.
9. Do not close a criterion with evidence owned by another system unless the correct owner has explicitly attested to its own contribution.
10. Do not issue any OER, create a GitHub issue, assign a deadline, start Command & History, or execute implementation/tests/builds/CI/device/restore/PDF/print work under this planning authorization.
11. Any criterion without exact evidence linkage, source revision or owner attribution remains NOT EVIDENCED / NOT PROVIDED, not PASS.
12. L3 remains excluded from mandatory closure until a separate owner promotion decision.

### 11.8 Round 4 disposition

The known obligations are now organized into: (a) a criterion-linked gap register for all 14 L1 and 20 L2 criteria; (b) a separate conditional L3 disposition; (c) project and technical decision registers; (d) the 13 already-prepared but unissued owner requests; (e) verified locations for existing evidence-governance records and explicit NOT ESTABLISHED locations for physical contracts; and (f) deferred evidence/implementation/test artifact locations with dependencies and stop conditions.

This register does not change the prior final technical determination: Document Core remains OPEN / NOT CLOSED; L1 NOT MET; L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE; C-L2-A…E OPEN; Command & History remains on PHASE HOLD. The earlier eight-round closure sequence remains final and has no Round 9. The present six-round boundary/adjudication plan is a separate documentation-only planning exercise; it does not reopen that old sequence or authorize evidence acquisition/execution.

**Round 5 input:** Define explicit no-bypass controls and dependency/stop gates for any later authorized activity, without issuing requests or starting execution.



## 12. Round 5 — Mandatory no-bypass controls, dependency gates and stop conditions

**Purpose:** Define the controls that must govern any later, separately authorized work so that no producer, engine, shared system, evidence owner or project phase can bypass Document Core admission, substitute another owner's authority, or advance on incomplete proof. These are architectural/governance controls, not implementation instructions or authorization.

### 12.1 Non-negotiable authority invariants

| Control ID | Invariant | Accountable boundary | Required proof before any future closure claim |
|---|---|---|---|
| NB-01 — Single final admission authority | Document Core alone issues the final document-candidate admission outcome ACCEPTED or REJECTED. | Document Core | Production source trace and deterministic executed positive/negative evidence |
| NB-02 — BLOCKED is not acceptance | BLOCKED means evaluation cannot be completed because required validation/context is unavailable, incomplete or errored. It issues no admission receipt and cannot be persisted as accepted. | Document Core; Persistence enforces commit boundary | Missing/error/stale validator cases; proof no receipt and no canonical commit |
| NB-03 — Domain ownership is retained | E1–E7 validate their own domain semantics and attest only to their own payloads/identities. Core coordinates applicability and final document-level admission; it does not impersonate domain validators. | E1–E7 and Core | Versioned owner contracts/results and candidate-bound reports |
| NB-04 — Commit authority is distinct | Core admission is not a database commit. Persistence alone owns durable storage, transactions, revision/concurrency control, read-back and recovery; it may commit only the exact candidate covered by a valid Core receipt. | Core + Persistence | Exact-candidate receipt-consumption, revision/CAS, atomicity, read-back and recovery evidence |
| NB-05 — Candidate identity is immutable across decision and commit | Any mutation, replacement, stale revision, fingerprint mismatch, policy/version mismatch or replay invalidates the prior admission for commit purposes; re-evaluation is required under the approved design boundary. | Core issues/binds; Persistence verifies/consumes | Mutation-after-admission, stale/replay/mismatch and concurrent-write test results |
| NB-06 — Every producer route is accountable | Every in-scope route that can create or alter canonical document state must be inventoried and traced producer → Core → Persistence, with owner attestations for intervening systems. | Each producer; Core coordinates; Persistence attests commit | Complete source inventory reconciled to exact revision and route-level proof; no untraced write route |
| NB-07 — External side effects retain their owners | Asset staging/promotion/compensation belongs to E6; pagination/fragments to Page Flow; operation/history orchestration to Command & History; final PDF/print acceptance to PDF & Print; semantic question structures to E7. | Respective system owners | Owner-specific contracts/attestations and integrated recovery/output evidence |
| NB-08 — Evidence cannot cross-claim | Source presence, authored tests, executed tests, CI, device acceptance, historical provenance and owner attestation are distinct evidence classes. One class cannot silently substitute for another. | Evidence producer and reviewer; project owner adjudicates closure | Revision-bound evidence packet with scope, provenance, result, limitations and correct owner |
| NB-09 — No implicit scope promotion | Proposed requirements and L3 maturity proposals remain non-mandatory until explicit project-owner approval. | Project owner | Explicit recorded scope decision and updated criterion mapping |
| NB-10 — No phase transition by technical convenience | Command & History remains on PHASE HOLD until Document Core is formally closed and the project owner explicitly authorizes transition. | Project owner | Accepted integrated closure package and separate transition decision |

### 12.2 Route-level no-bypass control matrix

The route list below is the audit-established minimum inventory, not a claim that it is necessarily exhaustive for a future source revision. The inventory must be reconciled against the exact authorized revision before any route-coverage claim.

| Route / producer class | Required control path | Prohibited bypass / false equivalence | Required owner proof |
|---|---|---|---|
| New-document creation | Producer constructs isolated candidate → Core admission → Persistence exact-receipt commit | Direct database insert/save treated as accepted document | Create-path source trace; ACCEPTED/REJECTED/BLOCKED results; Persistence receipt check |
| Editor mutation / save | Editor mutation produces candidate/revision → Core admission → Persistence commit | Widget/editor state or direct save treated as canonical acceptance | Save-path trace; immutable candidate binding; stale/mutation and revision-conflict outcomes |
| Generic PDF import | Importer parses/builds candidate → relevant domain validation → Core admission → Persistence commit | Import parser success or PDF readability treated as document admission | Import route trace; malformed/partial/unsupported input outcomes; no-commit proof for rejected/BLOCKED |
| Embedded editable-project PDF replace-content | Replace-content operation creates a new candidate with explicit source/target identity mapping → Core admission → Persistence commit | In-place content replacement or direct write bypassing Core | Exact route trace; identity/reference remapping; failure atomicity and prior-state preservation |
| Legacy import | Legacy source is provenance/version checked → owner payload interpretation → Core admission → Persistence commit | Positional/index inference or synthetic fixtures treated as authentic compatibility proof | Authentic sample provenance; owner mapping/preservation; bounded compatibility disposition |
| Backup restore | Persistence coordinates durable restore input; E6 validates/restores assets; relevant owners interpret payloads → Core admission of restored document candidate → coordinated durable completion under approved recovery design | Database restore success alone treated as valid document/asset graph; partial restore exposed as accepted | DB/backup provenance; E6 integrity; Core graph/admission; crash/failure compensation and read-back |
| Copy / duplicate / append / reorder / delete and other mutating operations | Operation owner defines semantics; affected owner IDs/references are reconciled; resulting candidate passes Core admission before canonical commit | Reusing identifiers, silently remapping semantic identity, direct mutation or assuming command success equals admission | Complete operation inventory; owner identity rules; collision/remap/rollback and admission evidence |
| Page Flow reflow / fragment regeneration | Page Flow computes presentation fragments while preserving semantic owner identity; resulting canonical changes, if any, follow the approved Core route | Fragment IDs, visual positions or pagination order used as semantic Question/Part identity | Page Flow fragment-to-owner mapping and before/after semantic continuity evidence |
| PDF export / print | PDF & Print consumes a Core-admitted canonical snapshot and applies its own output acceptance | Exporting an arbitrary in-memory or unadmitted candidate; renderer success equated with final print acceptance | Accepted-snapshot binding; PDF artifact inspection; output/device/printer evidence where required |

**Mandatory route rule:** No route is considered covered merely because it appears in a document, shares a service name, or passes through Persistence. Coverage requires a source-revision-bound trace of the actual candidate and the final admission/commit boundary. If a route cannot be traced, classify it as UNMAPPED / BLOCKED FOR CLOSURE; do not assume it is safe or out of scope.

### 12.3 Required sequencing gates

The following order is a dependency and review sequence. It is not a command to begin work. A later phase may proceed only when its prerequisites are evidenced and separately authorized.

| Sequence gate | Entry condition | Required output / exit evidence | Stop condition |
|---|---|---|---|
| SG-0 — Scope and authorization | Project owner defines exact criteria, systems, source revision, permitted activities and exclusions | Recorded authorization and bounded work package | No explicit authorization, ambiguous scope or proposed requirement treated as approved → STOP |
| SG-1 — Owner/contract readiness | Correct technical owners and applicable approved authority/contract versions are identified | Owner-to-contract/version map; unresolved decisions explicitly listed | Missing owner, conflicting authority, or unapproved physical schema/API assumptions → STOP |
| SG-2 — Source and route baseline | Exact branch/commit and complete candidate-producing/write-path inventory are established | Revision-bound route register and producer-to-commit traces | Unknown write path, stale source baseline or direct bypass → STOP |
| SG-3 — Domain validator readiness | Applicable E1–E7 validators, versions and owner responsibilities are known | Candidate-bound owner reports with explicit APPLICABLE / NOT APPLICABLE / UNAVAILABLE / ERROR semantics | Required validator missing, unavailable, stale, mismatched or ownerless → BLOCKED; no acceptance receipt |
| SG-4 — Core admission readiness | Core invariants, canonical candidate/fingerprint, policy/version context and final outcomes are specified and implemented under authorization | Deterministic ACCEPTED/REJECTED; BLOCKED remains operational only; receipt bound to exact candidate | Invariant ambiguity, mutable candidate, incomplete required validation or no single decision point → STOP |
| SG-5 — Persistence commit readiness | Persistence can verify the exact Core receipt and candidate revision under its own approved commit contract | Atomic commit, revision/CAS, read-back, consistency and recovery proof | Missing/invalid/replayed receipt, revision conflict, transaction uncertainty or failed read-back → no accepted commit; recovery/hold |
| SG-6 — Cross-system side-effect readiness | Applicable E6 asset and other owner side effects have staging, integrity and compensation/recovery semantics | Owner-attested completion or safe rollback/reconciliation evidence | Partial asset/resource operation or unknown compensation state → STOP; do not report accepted completion |
| SG-7 — Route and operation coverage | All in-scope routes and mutation classes have passed the same admission/commit controls | Route-by-route executed evidence, negative/bypass tests and prior-state preservation | Any untested, unmapped or bypassing route → C-L2-E remains OPEN |
| SG-8 — Historical/version acceptance | Authentic corpus and supported-version boundaries are authorized and traceable | Provenance-backed owner comparison, preservation and bounded support statement | Synthetic-only corpus, unknown provenance or unapproved compatibility claim → C-L2-D remains OPEN |
| SG-9 — Output acceptance | PDF & Print receives accepted canonical state and completes its own output criteria | Revision-bound PDF/print and required device/printer evidence | Renderer-only/CI-only evidence where physical output is required → output gate remains OPEN |
| SG-10 — Integrated adjudication | All relevant gate evidence is complete, revision-bound and accepted by its technical owner | Criterion-by-criterion evidence matrix and residual-risk/exception record | Missing owner evidence, unaccepted exception or unresolved dependency → recommend NOT CLOSED |
| SG-11 — Project-owner closure and phase transition | Integrated package is presented without overstated claims | Explicit project-owner decision on L1/L2/Document Core; separate decision for next phase | No owner decision or any mandatory criterion not MET → Document Core remains OPEN; Command & History remains on PHASE HOLD |

### 12.4 Deterministic stop / fail-closed conditions

Any one of the following conditions blocks the affected candidate, route or closure criterion. It must not be converted into a warning-only pass.

1. **Missing required validator:** outcome is BLOCKED; no Core admission receipt.
2. **Validator unavailable, errored or version-mismatched:** outcome is BLOCKED unless the approved applicability policy explicitly and validly classifies that validator as not applicable.
3. **Candidate changed after validation:** prior result/receipt is unusable for the changed candidate; re-evaluation is required.
4. **Candidate fingerprint, schema, policy, revision or owner-report binding mismatch:** reject the evidence for that candidate; no commit on the mismatched receipt.
5. **Stale or replayed receipt:** Persistence must not treat it as authorization for a different candidate or revision.
6. **Persistence revision/CAS conflict:** do not overwrite the newer canonical revision; surface conflict and require the approved reconciliation path.
7. **Transaction outcome uncertain, read-back mismatch or partial commit:** do not claim success; enter the approved recovery/reconciliation path and preserve diagnostic evidence.
8. **E6 staging/promotion or asset-integrity failure:** do not expose a document as fully accepted when its required resource graph is incomplete; use the approved compensation/recovery process.
9. **Unmapped producer or direct-write route:** classify route coverage as incomplete; C-L2-E remains OPEN.
10. **Identity collision, dangling/wrong-type reference or unapproved positional remapping:** block the affected candidate/operation; do not repair silently by guessing.
11. **Unsupported document/payload version or unknown required field:** follow the approved explicit reject/preserve policy; never silently drop or reinterpret required data.
12. **Unproven historical origin:** exclude the sample from claims of authentic compatibility; do not broaden the support range.
13. **Owner evidence missing or outside owner authority:** mark NOT PROVIDED / NOT EVIDENCED; do not substitute Core's or another owner's assertion.
14. **Test authored but not executed, CI partially skipped, or result on another revision:** do not claim execution pass or transfer the result to the target revision.
15. **PDF/print output not inspected at the required level:** keep the relevant output criterion OPEN; source or automated renderer success is not physical-output acceptance.
16. **L3 proposal not explicitly promoted:** keep it outside mandatory L1/L2 closure and do not use it to block approved scope.
17. **Command & History work proposed before formal Core closure:** phase hold remains; no implementation, contract, test or transition begins.
18. **Any scope, authority or authorization ambiguity:** stop the affected work and seek a project-owner decision; do not infer permission.

### 12.5 Evidence and status transition controls

- A criterion may move to **MET** only when its complete acceptance condition is supported by admissible evidence tied to the exact relevant source revision and accepted by the correct technical owner; the project owner retains final level/closure authority.
- **PARTIAL** means some bounded evidence exists but at least one required condition remains unproven. It is not a pass.
- **NOT EVIDENCED / NOT PROVIDED** describes the closure package, not necessarily the existence or absence of code outside the inspected scope.
- **BLOCKED** describes inability to complete an evaluation/operation; it is not a final Core admission outcome and never authorizes persistence.
- **OUT OF SCOPE** requires a traceable approved scope boundary; it cannot be assigned merely because evidence is inconvenient or missing.
- A successful CI run proves only the workflow steps and tests that actually ran on its exact commit. Skipped, cancelled or unexecuted steps remain unproven.
- A technical owner's acceptance is limited to that owner's domain. It does not close cross-owner gates or the project.
- Only the project owner may accept a waiver or residual-risk exception, with exact criterion, bounded scope, rationale, residual risk, compensating control, accountable owner and revisit/expiry condition.
- No evidence, gate, level or phase status changes automatically when a task is started, a contract is drafted, a request is issued or code is merged.

### 12.6 Level-specific no-bypass implications

| Level | Mandatory control | What cannot be used as a substitute | Current ruling remains |
|---|---|---|---|
| L1 | One deterministic Core admission authority; required domain validation; exact-candidate receipt/commit boundary; complete basic route convergence and criterion-level evidence | Generic model presence, direct save, authored-but-unexecuted tests, partial CI, visual/UI success or another owner's attestation | NOT MET |
| L2 | Cross-owner identity/reference graph; versioned serialization/evolution; authentic legacy provenance; coordinated Persistence/E6/Page Flow/producer recovery; complete route/operation/output integration | L1-only evidence, synthetic history, database migration alone, E6 specification approval alone, renderer-only evidence | NOT MET |
| L3 | Explicit promotion into approved scope with owner, resources, criteria and acceptance method | Aspirational maturity statements or treating proposed requirements as mandatory | NOT ASSESSABLE AS APPROVED SCOPE |

### 12.7 Round 5 disposition

Round 5 establishes the no-bypass invariants, minimum route controls, ordered dependency gates, deterministic stop conditions, evidence/status transition rules and level-specific implications. It does not assert that any control is implemented or verified in production. The prior source audit continues to record direct Persistence paths and the absence of a production single-admission integration; therefore C-L2-A and C-L2-E remain OPEN and NOT MET.

No contract was created or approved; no OER was issued; no issue, task, deadline or owner assignment was created; no code, schema, tests, CI, build, APK, migration, database operation, backup/restore, runtime/device, PDF or print work was performed or authorized. Command & History remains on PHASE HOLD.

**Round 6 input:** Final independent adjudication of L1/L2/L3, unresolved exceptions and the exact project-owner decision package, preserving all OPEN/NOT MET outcomes unless admissible evidence changes them.



## 13. Round 6 — Independent level adjudication and project-owner decision package

**Adjudication date:** 2026-12-02  
**Adjudication basis:** This six-round plan on `phase-2-engine-map`, the Document Core Working Audit, and the Final Implementation-Definition & Dependency Matrix. This is a documentary adjudication of the evidence/status already recorded in those controlling artifacts; it is not a fresh production verification, evidence campaign, or substitute for owner approval.

### 13.1 Independent rulings

| Level | Scope under adjudication | Ruling | Basis and limitation |
|---|---|---|---|
| **L1 — Minimum Integrated Foundation** | 14 criteria | **NOT MET** | The controlling audit records production gaps in the canonical envelope, stable identity baseline, common admission boundary, deterministic serialization, version separation, and exact accepted-snapshot hand-off. The implementation-definition matrix records direct persistence paths and no evidenced production single-admission integration. No accepted, executed, revision-bound evidence package is recorded that satisfies all 14 criteria. |
| **L2 — Complete Foundation and Cross-owner Integration** | 20 criteria | **NOT MET** | L2 depends on complete Core identity/graph integrity and owner-bound integration across E1–E7, E6, Persistence, Command & History, Page Flow, producers and PDF & Print. The controlling matrix records material production gaps and unresolved owner/contract dependencies. C-L2-A…E remain OPEN — SCOPE BOUNDARY ONLY; none is promoted to MET by this planning exercise. |
| **L3 — Production Maturity and Future Readiness** | 10 proposal-only domains | **NOT ASSESSABLE AS APPROVED SCOPE** | The controlling matrix classifies these domains as conditional/proposal-only. No explicit owner promotion into mandatory scope is recorded. This is neither a pass nor a failure and must not be used to block L1/L2 closure. |

**Aggregate disposition:** Document Core remains **OPEN — NOT CLOSED**. L1 and L2 are NOT MET. L3 is NOT ASSESSABLE AS APPROVED SCOPE. There is no defensible basis in the inspected records to declare ALL LEVELS CLOSED.

### 13.2 Cross-boundary adjudication

| Boundary | Independent disposition | Reason |
|---|---|---|
| C-L2-A — Canonical envelope and admission | OPEN | Core's final admission authority is approved as a design principle, but production route convergence and admission evidence are not established. |
| C-L2-B — Identity and relationship integrity | OPEN | Core and external-owner identity/reference responsibilities are allocated, but complete production graph and lifecycle proof is not recorded. |
| C-L2-C — Serialization and schema evolution | OPEN | Canonical document representation and version boundaries are defined at planning level; production implementation and owner payload/database migration evidence are not established. |
| C-L2-D — Legacy compatibility and source preservation | OPEN | Authentic historical-source provenance and complete owner-bound preservation/migration proof are not established. The historical 38-family to 44-criterion mapping remains NOT ESTABLISHED. |
| C-L2-E — Candidate validation and final acceptance | OPEN | Producer-to-Core-to-Persistence convergence, exact-candidate receipt consumption and complete route-level evidence are not established. |

C-L2-A…E remain scope boundaries and traceability controls, not five additional levels, five new Core-owned implementation packages, or proof of closure.

### 13.3 Consolidated exceptions and unresolved matters

| Exception | Current classification | Consequence for this adjudication | Permitted disposition |
|---|---|---|---|
| EX-01 — L1 production proof | NOT EVIDENCED / NOT MET | L1 cannot be closed | Retain NOT MET; evidence belongs to a separately authorized implementation/verification gate |
| EX-02 — L2 cross-owner and lifecycle proof | NOT EVIDENCED / NOT MET | L2 cannot be closed | Retain NOT MET; preserve owner boundaries and dependencies |
| EX-03 — L3 scope authority | NOT PROMOTED | L3 cannot be treated as mandatory or passed | Keep proposal-only; promotion requires a separate explicit owner decision |
| EX-04 — Historical 38-family / 44-criterion crosswalk | NOT ESTABLISHED | Historical traceability limitation remains | Record as bounded exception; do not infer missing requirements or create extra work packages |
| EX-05 — OER-DC-01…13 | PREPARED — NOT ISSUED | No owner evidence responses are available through these requests | Keep unissued; this round does not authorize issuance |
| EX-06 — Physical contract/API/schema locations and details | NOT ESTABLISHED / DEFERRED | No physical contract is established or approved by the planning records | Keep in the appropriate later contract-design location; do not create contracts here |
| EX-07 — Field-level and cross-owner design decisions | OPEN / DEFERRED TO CONTRACT DESIGN | Implementation detail cannot be treated as settled beyond approved logical boundaries | Preserve the existing owner-decision and dependency records; no new decisions inferred |
| EX-08 — Executed test, CI, device, restore, PDF and print evidence | NOT PERFORMED / NOT EVIDENCED IN THIS AUDIT | No production acceptance can be claimed | Keep as later acceptance obligations where applicable; do not run them in this round |

These exceptions do not justify another Document Core audit round. They are either already bounded planning/contract dependencies or technical proof obligations that belong to separately authorized implementation and acceptance work.

### 13.4 Project-owner decision package

The following is the decision package for the project owner. It separates decisions that can be made now from work that is not authorized by this adjudication.

**Recommended owner determinations:**

1. **Acknowledge completion of the six-round boundary/adjudication plan** as a documentation and planning deliverable only. This does not close Document Core technically.
2. **Retain the independent level rulings:** L1 = NOT MET; L2 = NOT MET; L3 = NOT ASSESSABLE AS APPROVED SCOPE.
3. **Retain Document Core = OPEN — NOT CLOSED** and C-L2-A…E = OPEN.
4. **Retain OER-DC-01…13 = PREPARED — NOT ISSUED.** No request is issued by this plan.
5. **Do not infer approval** of any proposed requirement, L3 domain, physical schema, API, contract, migration or implementation detail from planning completeness.
6. **Preserve the phase hold:** Command & History remains on PHASE HOLD; this document does not authorize a phase transition.
7. **Treat the implementation-definition matrix as the planning hand-off baseline** and stop expanding the Document Core audit absent a material owner decision that changes scope, ownership, dependencies, contracts or acceptance.

**Not requested from the owner in this round:** approval to implement, create contracts, issue OERs, execute tests/builds, inspect runtime/device behavior, migrate data, perform restore, or validate PDF/print output. Those activities remain outside this authorization.

### 13.5 Final six-round disposition

- Round 1 — Level boundaries: COMPLETE.
- Round 2 — Requirement and owner allocation: COMPLETE.
- Round 3 — Acceptance and evidence definitions: COMPLETE.
- Round 4 — Gaps, decisions and deferred-work registers: COMPLETE.
- Round 5 — No-bypass controls and stop conditions: COMPLETE.
- Round 6 — Independent adjudication and owner decision package: COMPLETE.

**Planning deliverable:** COMPLETE — 6/6 rounds.  
**Document Core technical closure:** OPEN — NOT CLOSED.  
**L1:** NOT MET. **L2:** NOT MET. **L3:** NOT ASSESSABLE AS APPROVED SCOPE.  
**Execution authorization:** NONE. **OER issuance:** NONE. **Phase transition:** NOT AUTHORIZED.

No contracts, evidence requests, code, tests, builds, migrations, runtime/device checks, backup/restore operations, PDF/print checks, or production changes were created, issued, executed, or authorized in Round 6.
