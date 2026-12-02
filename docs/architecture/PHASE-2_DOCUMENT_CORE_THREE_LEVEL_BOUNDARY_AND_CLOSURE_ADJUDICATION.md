# Document Core — Three-Level Boundary & Closure Adjudication

**Project:** Exam Editor Pro  
**Branch:** `phase-2-engine-map`  
**Status:** PLANNING ONLY — ROUND 1 OF 6 COMPLETE  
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
| 2 of 6 | Allocate requirements | Criterion-to-level and owner/contributor matrix | NOT STARTED |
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
| This six-round adjudication plan | ROUND 1 OF 6 — IN PROGRESS |

**No closure claim:** This document does not accept Document Core closure, does not declare any level technically closed, and does not authorize execution.

## 8. Change log

- **Round 1 of 6:** Established the separate purpose, scope, exclusions, current status, and cross-system boundary principles for L1, L2, and L3. Repository update verified on branch `phase-2-engine-map`.
