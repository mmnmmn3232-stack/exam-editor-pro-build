# PHASE 2 — Remaining Four Engines Functional Audit Register

> **Document class:** Independent Phase-2 audit register  
> **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
> **Branch:** `phase-2-engine-map`  
> **Status:** Initial audit framework — evidence collection not yet completed  
> **Created:** 2026-12-01  
> **Relationship to other documents:** This file is a standalone register for E4–E7. It does not replace, extend, embed, or modify the seven-engine comprehensive register or the Document Core audit.

---

## 1. Purpose and authority

This register governs the functional audit of the four remaining Phase-2 engines:

| Engine | Name | Audit scope |
|---|---|---|
| E4 | Geometry | Geometry-specific responsibilities, contracts, ownership, dependencies, and validation |
| E5 | Chemistry | Chemistry-specific responsibilities, contracts, ownership, dependencies, and validation |
| E6 | Assets | Asset lifecycle, identity, references, storage, rendering, and validation |
| E7 | Exam & Question | Exam/question domain responsibilities, composition, integrity, and validation |

The names above identify the audit domains. They do **not** assert that an implementation, complete contract, or production-ready engine already exists.

### 1.1 Separation rules

1. This register is independently maintained.
2. The comprehensive seven-engine register remains untouched by work performed under this document.
3. Document Core findings remain authoritative in their own audit record; they are not copied here as if re-audited.
4. Cross-engine dependencies may be referenced, but ownership and acceptance decisions remain with the owning engine.
5. No implementation, schema migration, template change, or production behavior change is authorized merely by recording an audit finding.
6. A claim is not considered verified without a traceable source, test result, or reproducible observation.

## 2. Audit objectives

For each engine, establish:

- its precise responsibility and explicit non-responsibilities;
- required user-visible and internal behavior at L1, L2, and L3;
- authoritative data model, contracts, interfaces, events, and invariants;
- ownership of each behavior and data field;
- upstream and downstream dependencies, including dependency direction;
- current implementation state and evidence quality;
- acceptance tests, failure cases, and regression boundaries;
- unresolved decisions, risks, and the accountable decision owner;
- a justified priority and readiness gate for the next implementation wave.

The audit must answer **what must be built, where it belongs, what it depends on, how it will be proven correct, and what blocks progression**.

## 3. Evidence and status policy

### 3.1 Permitted implementation statuses

| Status | Meaning |
|---|---|
| Present | Direct evidence demonstrates the behavior or contract exists and works within the stated scope |
| Partial | Some required behavior exists, but a defined gap remains |
| Missing | Inspection establishes that the required behavior or contract is absent |
| Unverified | Available evidence is insufficient to make a reliable determination |
| Blocked | Verification or implementation cannot proceed because a named dependency or decision is unresolved |
| Not applicable | Explicitly justified as outside the engine's responsibility |

Do not convert **Unverified** into **Missing** merely because evidence has not yet been collected. Do not mark **Present** based only on a file name, comment, planned design, or successful build.

### 3.2 Evidence grades

- **A — Direct:** reproducible test, runtime observation, source implementation, or authoritative contract directly demonstrates the claim.
- **B — Corroborating:** multiple consistent references support the claim, but direct runtime proof is absent.
- **C — Indicative:** naming, comments, design notes, or indirect clues only.
- **None:** no usable evidence collected.

Every finding must identify its evidence location (repository path and relevant symbol/section, test identifier, build/run identifier, or device/PDF observation). Record commit or branch context when available.

## 4. Delivery levels and audit waves

The levels are progressive acceptance layers, not estimates of implementation effort.

### L1 — Essential correctness and safe baseline

- Minimum coherent responsibility and ownership.
- Explicit data and interface contracts.
- Core invariants and validation rules.
- Required failure handling and preservation of existing data.
- Deterministic acceptance tests for the engine's essential behavior.
- No unresolved critical dependency or integrity defect.

### L2 — Complete operational behavior

- Full supported workflows and cross-engine integration.
- Boundary, invalid-input, recovery, and regression coverage.
- Stable references and lifecycle behavior across relevant operations.
- Consistent behavior across applicable editor, preview, export, PDF, and print paths.
- Observable diagnostics for material failures.

### L3 — Advanced robustness and extensibility

- Complex and high-volume cases within declared product limits.
- Resilience, performance, maintainability, and extension contracts.
- Compatibility and migration strategy where applicable.
- Strong regression evidence and documented operational constraints.
- Explicitly justified advanced behavior; no speculative feature expansion.

### 4.1 Wave planning

| Wave | Entry condition | Work | Exit condition |
|---|---|---|---|
| L1 | Audit scope and ownership are sufficiently clear | Close essential contracts, invariants, and baseline tests | Every L1 requirement has an owner, evidence-backed status, and passing acceptance evidence or an explicit blocker |
| L2 | L1 gate passed for the relevant dependency chain | Complete workflows and integration coverage | Cross-engine contracts and operational tests pass |
| L3 | L2 gate passed and advanced need is justified | Robustness, scale, extensibility, and compatibility | Advanced acceptance criteria pass without weakening L1/L2 guarantees |

Parallel work is permitted only where ownership is distinct and dependencies are understood. A downstream task must not be treated as unblocked while its required upstream contract remains unresolved.

## 5. Required audit record for every requirement

Each requirement must have a stable identifier and the following fields:

| Field | Required content |
|---|---|
| ID | Stable identifier, e.g. `E4-L1-001` |
| Level | L1, L2, or L3 |
| Requirement | One testable statement of expected behavior |
| Rationale | User, data-integrity, architectural, or operational reason |
| Owner | One accountable engine or component owner; use Unassigned until proven |
| Contract/interface | Authoritative schema, API, event, or interface reference; otherwise Unverified |
| Dependencies | Explicit upstream/downstream IDs and direction; otherwise Unknown |
| Implementation status | Present / Partial / Missing / Unverified / Blocked / Not applicable |
| Evidence grade | A / B / C / None |
| Evidence | Exact path, symbol, test, run, or reproducible observation |
| Acceptance test | Test ID and pass/fail condition |
| Decision | Required owner decision, or None |
| Priority | P0 / P1 / P2 / P3 with rationale |
| Gate | What must be true before the requirement can be considered closed |

### Priority definitions

- **P0:** data loss, corruption, security, or release-blocking correctness risk.
- **P1:** blocks L1/L2 completion or a critical dependent workflow.
- **P2:** required for a declared L2/L3 capability but does not block the essential baseline.
- **P3:** optional improvement with no current acceptance-gate impact.

## 6. Engine audit registers

The tables below are initialized deliberately as **Unverified**. They are audit work queues, not claims about current repository implementation.

### 6.1 E4 — Geometry

**Audit boundary to establish:** identify which geometry behaviors are owned by E4, which are supplied by other engines, and how geometry is represented, transformed, constrained, and validated. Do not assume a particular geometry model before locating its authoritative contract.

| ID | Level | Requirement to verify | Owner | Dependencies | Status | Evidence | Acceptance gate |
|---|---|---|---|---|---|---|---|
| E4-L1-001 | L1 | Establish the authoritative geometry model, units, coordinate spaces, and invariants | Unassigned | Unknown | Unverified | Not collected | Contract and invariants are explicit and traceable |
| E4-L1-002 | L1 | Establish ownership boundaries and all geometry input/output interfaces | Unassigned | Unknown | Unverified | Not collected | No ambiguous or duplicate ownership |
| E4-L1-003 | L1 | Define validation and rejection behavior for invalid or out-of-range geometry data | Unassigned | Unknown | Unverified | Not collected | Boundary and invalid-input tests pass |
| E4-L2-001 | L2 | Verify geometry behavior through all applicable editing, layout, preview, and output paths | Unassigned | E4-L1; dependent engines TBD | Unverified | Not collected | Cross-path results satisfy the same declared invariants |
| E4-L2-002 | L2 | Verify transformations, resizing, positioning, and interaction boundaries that are actually in scope | Unassigned | E4-L1; dependent engines TBD | Unverified | Not collected | Deterministic tests cover supported operations |
| E4-L3-001 | L3 | Establish justified robustness, precision, scale, and extensibility limits | Unassigned | E4-L2 | Unverified | Not collected | Limits and stress/regression evidence are documented |

**E4-specific open questions:** authoritative geometry representation; coordinate origin and units; rounding/precision policy; ownership of layout versus geometric data; persistence and export fidelity; applicable device/PDF/print verification.

### 6.2 E5 — Chemistry

**Audit boundary to establish:** identify the chemistry domain behavior actually required by the product and distinguish domain semantics from generic text, assets, and question composition. Do not infer chemical editor capabilities from the engine name alone.

| ID | Level | Requirement to verify | Owner | Dependencies | Status | Evidence | Acceptance gate |
|---|---|---|---|---|---|---|---|
| E5-L1-001 | L1 | Establish the chemistry domain scope and explicit non-responsibilities | Unassigned | Unknown | Unverified | Not collected | Scope is approved and testable |
| E5-L1-002 | L1 | Identify authoritative representations and contracts for every supported chemistry content type | Unassigned | E5; related engines TBD | Unverified | Not collected | Each supported type has a defined representation and owner |
| E5-L1-003 | L1 | Define validation, normalization, and invalid-content behavior | Unassigned | E5-L1-002 | Unverified | Not collected | Valid and invalid cases have acceptance tests |
| E5-L2-001 | L2 | Verify editing, persistence, preview, and output consistency for supported chemistry content | Unassigned | E5-L1; Assets/output dependencies TBD | Unverified | Not collected | Round-trip and cross-output tests pass |
| E5-L2-002 | L2 | Verify mixed chemistry content and interaction with ordinary text and question content | Unassigned | E5-L1; E7 dependencies TBD | Unverified | Not collected | Integration cases pass without content loss |
| E5-L3-001 | L3 | Establish justified advanced-content, compatibility, and extensibility requirements | Unassigned | E5-L2 | Unverified | Not collected | Declared advanced cases and regression evidence pass |

**E5-specific open questions:** exact supported chemistry constructs; semantic versus visual representation; text and symbol interoperability; accessibility and fallback behavior; font/rendering dependencies; PDF/print fidelity; whether specialized assets are required.

### 6.3 E6 — Assets

**Audit boundary to establish:** trace asset identity, ingestion, validation, storage, references, lifecycle, rendering, and cleanup. Confirm which operations are owned by E6 and which belong to persistence or output engines.

| ID | Level | Requirement to verify | Owner | Dependencies | Status | Evidence | Acceptance gate |
|---|---|---|---|---|---|---|---|
| E6-L1-001 | L1 | Establish asset types, identity model, metadata, and authoritative ownership | Unassigned | Unknown | Unverified | Not collected | Asset contract and ownership are explicit |
| E6-L1-002 | L1 | Define ingestion validation, supported formats, limits, and failure behavior | Unassigned | E6; persistence dependencies TBD | Unverified | Not collected | Valid/invalid and limit tests pass |
| E6-L1-003 | L1 | Define reference integrity and behavior for missing, replaced, or deleted assets | Unassigned | E6; persistence dependencies TBD | Unverified | Not collected | No silent broken references or unintended data loss |
| E6-L2-001 | L2 | Verify asset lifecycle across save, reopen, duplicate, edit, and delete workflows | Unassigned | E6-L1; Persistence dependency TBD | Unverified | Not collected | Lifecycle and recovery tests pass |
| E6-L2-002 | L2 | Verify rendering and output behavior for every supported asset type | Unassigned | E6-L1; output dependencies TBD | Unverified | Not collected | Preview/export/PDF/print tests pass where applicable |
| E6-L2-003 | L2 | Verify resource cleanup, deduplication, and reference updates where supported | Unassigned | E6-L1; Persistence dependency TBD | Unverified | Not collected | Integrity and cleanup tests pass |
| E6-L3-001 | L3 | Establish justified storage, performance, compatibility, and scale limits | Unassigned | E6-L2 | Unverified | Not collected | Stress and compatibility evidence meets declared limits |

**E6-specific open questions:** embedded versus external storage; stable IDs; metadata ownership; format and size limits; replacement semantics; orphan cleanup; cache behavior; security validation; offline behavior; PDF/print embedding.

### 6.4 E7 — Exam & Question

**Audit boundary to establish:** identify the authoritative exam and question domain models, their composition rules, validation, identity, ordering, marks/metadata where applicable, and integration boundaries. Do not assume an unapproved assessment-design expansion is part of the current Phase-2 scope.

| ID | Level | Requirement to verify | Owner | Dependencies | Status | Evidence | Acceptance gate |
|---|---|---|---|---|---|---|---|
| E7-L1-001 | L1 | Establish authoritative exam and question models, identity, and ownership | Unassigned | Unknown | Unverified | Not collected | Models and owners are explicit |
| E7-L1-002 | L1 | Define composition, ordering, containment, and reference invariants | Unassigned | E7; Document Core contract reference | Unverified | Not collected | Invariants are explicit and tested |
| E7-L1-003 | L1 | Define validation and failure behavior for incomplete or inconsistent exam/question data | Unassigned | E7-L1-001/002 | Unverified | Not collected | Invalid-state tests pass |
| E7-L2-001 | L2 | Verify create/edit/reorder/duplicate/remove and save/reopen workflows in actual supported scope | Unassigned | E7-L1; Persistence dependency TBD | Unverified | Not collected | Workflow and round-trip tests pass |
| E7-L2-002 | L2 | Verify question content integration with text, geometry, chemistry, and assets as applicable | Unassigned | E4/E5/E6; text/document contracts | Unverified | Not collected | Integration matrix passes for supported combinations |
| E7-L2-003 | L2 | Verify exam-level consistency and output handoff without loss or unintended mutation | Unassigned | E7-L1; output dependencies TBD | Unverified | Not collected | End-to-end acceptance evidence passes |
| E7-L3-001 | L3 | Assess advanced exam/question capabilities only against approved scope and documented need | Unassigned | E7-L2 | Unverified | Not collected | Explicit approval, owner, contract, and tests exist |

**E7-specific open questions:** exam/question identity and nesting; ordering semantics; marks and metadata ownership; reusable versus embedded questions; duplication semantics; supported question types; boundary with Document Core; whether any assessment blueprint or question-bank capability is approved or remains a future proposal.

## 7. Cross-engine dependency register

No dependency is considered confirmed until supported by a contract, import/call path, data reference, or reproducible integration test.

| Dependency ID | From | To | Dependency type | Evidence | Status | Blocking effect |
|---|---|---|---|---|---|---|
| DEP-001 | E4 Geometry | E7 Exam & Question | To be determined | Not collected | Unverified | Do not schedule dependent integration until direction and contract are known |
| DEP-002 | E5 Chemistry | E7 Exam & Question | To be determined | Not collected | Unverified | Same |
| DEP-003 | E6 Assets | E5 Chemistry | To be determined | Not collected | Unverified | Same |
| DEP-004 | E6 Assets | E7 Exam & Question | To be determined | Not collected | Unverified | Same |
| DEP-005 | E4/E5/E6/E7 | Persistence | To be determined | Not collected | Unverified | Lifecycle acceptance remains blocked pending ownership/contract |
| DEP-006 | E4/E5/E6/E7 | PDF & Print | To be determined | Not collected | Unverified | Output acceptance remains blocked pending output contract |

Add rows only for evidenced dependencies. Record direction, contract, version/compatibility constraints, and the owning party.

## 8. Test and evidence plan

Each accepted requirement must map to one or more test cases. Use stable IDs:

- Unit/contract: `E4-UT-###`, `E5-CT-###`, `E6-UT-###`, `E7-CT-###`.
- Integration: `E4-INT-###` through `E7-INT-###`.
- Persistence/round-trip: `E*-RT-###`.
- Device/UI observation: `E*-DEVICE-###`.
- PDF/print: `E*-PDF-###` and `E*-PRINT-###`.

For every test, record: preconditions, exact input, expected result, actual result, environment/build/commit, evidence link or artifact, and verdict. A CI pass proves only the checks executed by that CI run; it does not substitute for device, persistence, PDF, or print validation.

### Minimum evidence matrix

| Evidence class | What it can establish | What it cannot establish alone |
|---|---|---|
| Source/contract inspection | Declared ownership, interfaces, invariants, implementation paths | Correct runtime behavior |
| Unit/contract tests | Local deterministic behavior | Cross-engine or device fidelity |
| Integration tests | Inter-engine contract behavior | Physical device or print output |
| Persistence round-trip | Save/reopen and reference integrity | Visual fidelity in every output |
| Android device test | Actual device interaction/rendering for tested cases | General correctness for untested cases |
| PDF inspection | Generated PDF content/layout for tested cases | Physical printer behavior |
| Print validation | Physical output for tested printer/configuration | All printers and environments |

## 9. Decision and blocker log

| Decision ID | Engine | Question/decision | Decision owner | Options considered | Decision/evidence | Status |
|---|---|---|---|---|---|---|
| DEC-001 | E4 | Geometry model and coordinate authority | Unassigned | Pending evidence | Not decided | Open |
| DEC-002 | E5 | Supported chemistry content scope | Unassigned | Pending evidence | Not decided | Open |
| DEC-003 | E6 | Asset identity/storage/reference authority | Unassigned | Pending evidence | Not decided | Open |
| DEC-004 | E7 | Exam/question domain boundary and approved scope | Unassigned | Pending evidence | Not decided | Open |

| Blocker ID | Affected requirement(s) | Missing dependency/evidence | Owner | Resolution condition | Status |
|---|---|---|---|---|---|
| BLK-001 | TBD | No blocker is confirmed until evidence is collected | Unassigned | Record specific evidence and closure test | Open |

## 10. Engine-level closure gates

An engine may be marked **L1 closed** only when all of the following are true:

1. Scope and non-responsibilities are explicit.
2. Every L1 requirement has a stable ID, owner, contract reference, and evidence-backed status.
3. Required invariants and failure semantics are documented.
4. Dependencies are mapped and no critical dependency remains unknown.
5. Acceptance tests exist and pass, or a formally recorded blocker prevents closure.
6. No P0 issue remains open.
7. The accountable owner has recorded the acceptance decision.

L2 and L3 require the corresponding level's complete requirement and evidence set, plus all lower-level gates. An engine is not closed merely because its table is populated or CI is green.

## 11. Work sequencing and parallelism

1. Begin with evidence discovery for E4–E7; do not implement from assumptions.
2. Resolve scope, ownership, and L1 contracts before assigning dependent implementation work.
3. Run independent contract discovery in parallel only where it does not create conflicting ownership.
4. Sequence integration according to the verified dependency graph, not the engine numbering.
5. Keep Document Core's audit findings separate; reference its approved contracts where E7 or another engine depends on them.
6. Keep PDF/print and device evidence distinct from CI evidence.
7. Do not expand into unapproved future capabilities during Phase-2 closure.

## 12. Audit change log

| Date | Change | Evidence/commit | Authoritative status |
|---|---|---|---|
| 2026-12-01 | Created independent E4–E7 audit register and initialized requirement, dependency, evidence, decision, and closure structures | Creation commit to be recorded after GitHub operation | Framework created; engine findings remain Unverified |

---

**Current conclusion:** This document establishes the audit structure and the four engine work queues. It does not claim that any of E4–E7 has passed L1, L2, or L3. The next valid action is evidence-based inventory of each engine's actual contracts and implementation, followed by requirement status updates and test mapping.
