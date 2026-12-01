# PHASE 2 — Shared Systems Functional Audit Register

> **Document class:** Independent functional-audit and engineering-readiness register  
> **Repository:** `mmnmmn3232-stack/exam-editor-pro-build`  
> **Branch:** `phase-2-engine-map`  
> **Status:** Audit framework; system findings remain unverified until supported by evidence  
> **Created:** 2026-12-01  
> **Scope:** Command & History, Persistence, Page Flow, and PDF & Print  
> **Relationship to other records:** This document is standalone. It does not replace, embed, modify, or duplicate the comprehensive seven-engine register or the completed Document Core audit.

---

## 1. Purpose, authority, and intended outcome

This document is not merely an inventory of systems or a list of tests. It is the engineering-readiness reference for determining:

- what the project must build within each shared system;
- which component owns each responsibility and where responsibility ends;
- which data models, interfaces, events, invariants, and behavioral contracts must be honored;
- how the systems depend on and interact with one another and with the audited engines;
- which capabilities belong to each maturity level;
- what is already implemented, incomplete, absent, or still unverified;
- what evidence and acceptance criteria are sufficient to authorize the next engineering step;
- which decisions must be made by the project owner and which matters may be deferred safely.

**Target outcome:** each shared system can be converted into a precise engineering implementation plan without guessing about scope, ownership, contracts, dependencies, sequencing, parallel work, or acceptance.

A completed audit is a readiness decision. It is not a claim that the implementation is complete, tests have passed, or the product is production-approved.

## 2. Audited scope and explicit exclusions

The four systems in this register are shared systems, not additional engines.

| System ID | System | Primary audit concern |
|---|---|---|
| CS-01 | Command & History | Command semantics, state transitions, undo/redo, ordering, reversibility, and history boundaries |
| CS-02 | Persistence | Durable document state, serialization, save/load, identity, versioning, recovery, and integrity |
| CS-03 | Page Flow | Page structure and ordering, flow/layout coordination, page boundaries, overflow, and page-level invariants |
| CS-04 | PDF & Print | Output contract, document-to-output mapping, PDF generation, print handoff, fidelity, and output validation |

### 2.1 Boundary with completed audits

The project has already completed the audit of the seven engines and Document Core, with their audit findings recorded in the comprehensive register. This document must not reopen or duplicate those audits.

For each shared system:

1. Reference an existing engine or Document Core contract where a dependency exists.
2. Record only the shared system's responsibility, integration contract, and acceptance obligation.
3. If a referenced contract is missing, ambiguous, or contradictory, record a cross-reference gap and identify its owner. Do not silently redefine the completed audit's contract here.
4. If evidence reveals a material defect in a completed audit boundary, record a change request against the authoritative audit record; do not amend that boundary by implication.

### 2.2 Explicit exclusions

Unless separately approved by the project owner, this register does not authorize:

- production implementation or refactoring;
- schema-v1 changes, migrations, or persisted-data format changes;
- template or template-coordinate changes;
- changes to production application behavior;
- reopening or re-auditing the seven engines or Document Core;
- adding new engines or expanding product scope;
- treating CI success, a written test, or a source-code declaration as proof of Android, PDF, or physical-print correctness.

## 3. Audit principles and evidence discipline

### 3.1 Requirement status

Use exactly one status per requirement:

| Status | Meaning |
|---|---|
| Present | Direct evidence demonstrates that the specified contract or behavior exists within the stated scope |
| Partial | Some of the requirement is evidenced, but a defined part remains incomplete |
| Missing | Inspection establishes that the required contract or behavior is absent |
| Unverified | Evidence is insufficient to determine the actual state |
| Blocked | Verification or a decision cannot proceed because a named dependency or blocker is unresolved |
| Not applicable | Outside the system's responsibility, with a reason and boundary reference |

Do not label an item Missing merely because it has not yet been inspected. Do not label it Present because a class, file, comment, plan, or test name exists.

### 3.2 Evidence grade

- **A — Direct:** reproducible runtime observation, passing test with recorded result, authoritative contract, or source implementation directly establishing the claim.
- **B — Corroborating:** multiple consistent sources support the claim, but direct execution evidence is absent.
- **C — Indicative:** comments, names, design notes, or indirect clues.
- **None:** no usable evidence collected.

Every finding must include its exact evidence location: repository path and symbol/section, contract identifier, test identifier and result, CI run and commit, or reproducible device/PDF/print observation. Record environment and commit context whenever relevant.

### 3.3 Evidence categories must remain distinct

| Category | What it establishes | What it does not establish by itself |
|---|---|---|
| Requirement/design record | Intended scope and expected behavior | Implementation exists or works |
| Source/contract inspection | Declared ownership, interfaces, invariants, and code paths | Correct runtime behavior in all cases |
| Unit/contract test | Tested local behavior | Cross-system, device, PDF, or printer fidelity |
| Integration test | Interaction between tested components | Untested device/output configurations |
| CI result | Only the checks actually executed in that run | Physical Android, PDF inspection, or print correctness unless those exact checks ran |
| Android device observation | Behavior on the recorded device/build and tested scenario | Universal device compatibility |
| PDF inspection | Output content/layout for the recorded input and generator configuration | Physical printer output |
| Physical print validation | Output for the recorded printer, driver, settings, and paper | All printers and configurations |

## 4. Maturity model and phase boundaries

The L1/L2/L3 labels describe progressive maturity criteria. They must not be used to blur the boundary between Phase 2 readiness work and Phase 3 production execution.

### L1 — Architectural foundation

The system's engineering foundation is sufficiently defined:

- scope and non-responsibilities are explicit;
- one accountable owner is identified for each responsibility;
- authoritative data models, interfaces, events, and invariants are identified;
- state ownership and dependency direction are unambiguous;
- essential failure semantics and integrity constraints are specified;
- acceptance scenarios and expected results are defined;
- critical unknowns that could change the architecture or implementation plan are resolved or explicitly blocked.

**L1 acceptance is primarily a contract and architecture gate.** A test plan may be specified here; writing a test does not prove runtime behavior.

### L2 — Complete functional specification and feasibility

The complete supported functional behavior is specified sufficiently to plan implementation:

- all in-scope workflows and state transitions are mapped;
- cross-system contracts and integration cases are specified;
- boundary, invalid-input, recovery, and regression scenarios are defined;
- sequencing and parallelizable work are identified from an evidenced dependency graph;
- technical feasibility has appropriate evidence, prototypes, or focused experiments where a material uncertainty requires them;
- each requirement maps to an acceptance criterion and an evidence method;
- unresolved matters have explicit impact, owner, due gate, and disposition.

**L2 acceptance establishes Phase 2 engineering readiness**, not production completion. Where feasibility depends on an experiment, record its actual result and limits; do not substitute an assumption.

### L3 — Production acceptance and operational maturity

L3 describes the additional proof required when the system is implemented and prepared for production acceptance:

- implementation conforms to approved contracts;
- required automated and integration tests pass;
- real-device validation is completed where applicable;
- PDF output is inspected against defined cases;
- physical printing is validated for declared printer/configuration targets;
- performance, reliability, recovery, compatibility, and regression criteria meet approved thresholds;
- release limitations and operational behavior are documented.

L3 is a **Phase 3 implementation and verification gate**. It must not be declared complete during a Phase 2 documentation audit merely because its criteria have been written down.

### 4.1 Phase gate summary

| Gate | Required outcome | What it does not mean |
|---|---|---|
| Functional-audit closure | Scope, ownership, contracts, dependencies, gaps, acceptance criteria, and evidence plan are precise enough to plan implementation | Phase 2 requirements are all complete |
| Phase 2 requirements closure | Required specifications, cross-system contracts, feasibility assessments, and planning evidence are complete | Production implementation or output validation succeeded |
| Phase 3 production closure | Implementation, integration, Android/PDF/print validation, and approved operational criteria pass | Every untested environment is guaranteed |

## 5. Required traceability model

Every material requirement must be traceable through this chain:

**Requirement → Responsibility owner → Contract/invariant → Dependency → Acceptance scenario → Evidence method → Result/status → Closure decision.**

Use stable identifiers:

- Requirements: `CS01-L1-001`, `CS02-L2-004`, etc.
- Contracts: `CON-CS01-001`, etc.
- Invariants: `INV-CS02-001`, etc.
- Dependencies: `DEP-CS-001`, etc.
- Acceptance cases: `AT-CS01-001`, etc.
- Evidence records: `EV-CS01-001`, etc.
- Decisions: `DEC-CS-001`, etc.
- Blockers: `BLK-CS-001`, etc.

Each requirement record must contain:

| Field | Required content |
|---|---|
| ID and level | Stable identifier and L1/L2/L3 |
| Requirement | One unambiguous, testable statement |
| Scope boundary | Included behavior and relevant exclusions |
| Rationale | User, integrity, architecture, or operational reason |
| Owner | One accountable system/component owner; Unassigned only while genuinely unknown |
| Contract | Exact model/interface/event/invariant reference, or Unverified |
| Inputs/outputs | Data and state consumed and produced |
| Dependencies | Upstream/downstream IDs and direction |
| Current status | Present / Partial / Missing / Unverified / Blocked / Not applicable |
| Evidence grade and location | A/B/C/None and exact source |
| Acceptance | Test/scenario ID and explicit pass/fail condition |
| Phase | Phase 2 readiness or Phase 3 execution/verification |
| Decision/blocker | Required owner decision or named blocker |
| Priority | P0/P1/P2/P3 with impact rationale |
| Closure condition | Objective condition that permits closure |

Priority definitions:

- **P0:** credible data-loss, corruption, security, or release-critical integrity risk.
- **P1:** prevents an L1/L2 decision or blocks a critical dependent workflow.
- **P2:** required for a declared capability but does not block the essential engineering baseline.
- **P3:** optional improvement with no current acceptance-gate impact.

## 6. Shared-system audit registers

The initial requirements below are investigation prompts, not assertions that the feature exists or is missing. All statuses remain **Unverified** until evidence is recorded.

### 6.1 CS-01 — Command & History

**Responsibility to establish:** define the command boundary for document mutations and the history model that records and reverses supported mutations. Establish how commands interact with Document Core and the audited engines without taking ownership of their domain rules.

**Explicit boundary questions:** Which component is authoritative for document state? Are commands the only permitted mutation path or do controlled exceptions exist? What is a history entry? What constitutes one undoable user action? Which operations are reversible, non-reversible, grouped, or excluded?

| ID | Level | Requirement to investigate | Acceptance evidence required | Status |
|---|---|---|---|---|
| CS01-L1-001 | L1 | Define command responsibilities, non-responsibilities, and mutation ownership boundaries | Responsibility map and referenced owner contracts | Unverified |
| CS01-L1-002 | L1 | Define command input, result, error, and state-transition contracts | Versioned interface contract and deterministic examples | Unverified |
| CS01-L1-003 | L1 | Define history-entry identity, ordering, grouping, and document association | History model and invariants | Unverified |
| CS01-L1-004 | L1 | Define undo/redo semantics, including inverse/replay rules and unavailable-operation behavior | State-transition table and acceptance scenarios | Unverified |
| CS01-L1-005 | L1 | Define atomicity and failure behavior when a command partially fails | Failure contract and integrity scenarios | Unverified |
| CS01-L2-001 | L2 | Specify supported command coverage for all in-scope document mutations | Mutation-to-command coverage matrix | Unverified |
| CS01-L2-002 | L2 | Specify history behavior across compound actions, repeated actions, and action grouping | Workflow scenarios and expected history stack | Unverified |
| CS01-L2-003 | L2 | Specify interaction with persistence, page flow, and output generation | Cross-system contract and dependency cases | Unverified |
| CS01-L2-004 | L2 | Specify history limits, memory/resource policy, and behavior when limits are reached | Declared limits and boundary scenarios | Unverified |
| CS01-L2-005 | L2 | Specify behavior after save, reopen, document switch, and recovery | Explicit decision on history lifetime and round-trip scenarios | Unverified |
| CS01-L3-001 | L3 | Validate production correctness under long command sequences, failures, and resource pressure | Implementation test results and recorded performance/reliability evidence | Unverified |
| CS01-L3-002 | L3 | Validate device interaction, regression, and recovery behavior for declared targets | Recorded device/build test evidence | Unverified |

**Required contract families to resolve:** command lifecycle; mutation authority; command result/error model; history entry; undo/redo transition; grouping/atomicity; history lifetime; concurrency or stale-state policy if applicable.

**Critical acceptance questions:** Can every supported mutation be undone and redone without changing unrelated state? What happens if undo/redo fails? Does a failed command leave the document and history unchanged? What happens to history after save/reopen or switching documents? These questions must be answered from actual product scope and owner decisions, not assumed.

### 6.2 CS-02 — Persistence

**Responsibility to establish:** define durable storage and retrieval of the authoritative document state, including serialization boundaries, identity, compatibility, save/load semantics, integrity, and recovery. Do not silently assume Persistence owns domain validation or presentation layout.

| ID | Level | Requirement to investigate | Acceptance evidence required | Status |
|---|---|---|---|---|
| CS02-L1-001 | L1 | Identify authoritative persisted document model and serialization boundary | Model/schema references and ownership map | Unverified |
| CS02-L1-002 | L1 | Define document identity, storage identity, and reference integrity | Identity/reference contract and invariants | Unverified |
| CS02-L1-003 | L1 | Define save/load semantics, completion result, and error behavior | API contract and success/failure scenarios | Unverified |
| CS02-L1-004 | L1 | Define atomicity and protection against partial writes or corruption | Write-integrity contract and failure scenarios | Unverified |
| CS02-L1-005 | L1 | Identify current schema/version policy and compatibility constraints without assuming migration authority | Existing schema evidence and explicit owner decision | Unverified |
| CS02-L2-001 | L2 | Specify round-trip preservation for every supported document component and reference | Component-level round-trip matrix | Unverified |
| CS02-L2-002 | L2 | Specify recovery behavior after interruption, failed save, or invalid stored data | Recovery decision table and test cases | Unverified |
| CS02-L2-003 | L2 | Specify document lifecycle: create, save, reopen, duplicate, rename, delete, and switch where supported | Lifecycle state model and acceptance cases | Unverified |
| CS02-L2-004 | L2 | Specify interaction with command history, assets, page flow, and output snapshots | Cross-system contracts and consistency rules | Unverified |
| CS02-L2-005 | L2 | Specify compatibility behavior for existing documents and unsupported versions | Compatibility matrix and approved policy | Unverified |
| CS02-L3-001 | L3 | Validate durability, corruption resistance, recovery, and repeated round trips in implementation | Executed fault/recovery and round-trip results | Unverified |
| CS02-L3-002 | L3 | Validate performance, storage limits, and compatibility on declared Android targets | Measured device/storage evidence | Unverified |

**Required contract families to resolve:** persisted document envelope; schema/version authority; serialization/deserialization; document and asset identity; save transaction; load validation; error/recovery model; compatibility and migration policy; backup/restore if in scope.

**Hard constraint:** this audit does not authorize changing schema v1 or migrating user data. Any proposed schema change must be recorded as a decision/request with impact, compatibility analysis, and explicit project-owner approval before implementation.

**Critical acceptance questions:** Is a save atomic? Can an interrupted save corrupt the last valid document? Does save-load preserve all supported content and stable references? How are unknown or newer versions handled? What is the recovery path after malformed or incomplete data?

### 6.3 CS-03 — Page Flow

**Responsibility to establish:** define page structure, ordering, page-level state, and coordination of content flow across page boundaries. Identify the boundary between page orchestration, geometry/layout responsibilities, Document Core structure, and PDF/print pagination. Do not assume that Page Flow owns all geometry or rendering.

| ID | Level | Requirement to investigate | Acceptance evidence required | Status |
|---|---|---|---|---|
| CS03-L1-001 | L1 | Define page model, identity, ordering, and structural invariants | Page contract and invariant list | Unverified |
| CS03-L1-002 | L1 | Define ownership boundary between page flow, geometry/layout, and document structure | Responsibility and data-ownership map | Unverified |
| CS03-L1-003 | L1 | Define content-to-page association and movement/reordering semantics | Relationship contract and transition scenarios | Unverified |
| CS03-L1-004 | L1 | Define page boundary, overflow, and invalid/unsupported layout behavior | Explicit policy and boundary cases | Unverified |
| CS03-L2-001 | L2 | Specify supported page creation, deletion, duplication, reorder, and navigation workflows | Workflow/state-transition matrix | Unverified |
| CS03-L2-002 | L2 | Specify content flow, overflow, split/continuation, and page-break behavior where supported | Layout policy and representative acceptance cases | Unverified |
| CS03-L2-003 | L2 | Specify consistency between editor page state, preview, persistence, and output pagination | Cross-system consistency contract | Unverified |
| CS03-L2-004 | L2 | Specify behavior for empty pages, boundary content, large content, and page-count limits | Edge-case matrix and expected results | Unverified |
| CS03-L2-005 | L2 | Specify interaction with command history and persistence for page-level mutations | Command and round-trip integration scenarios | Unverified |
| CS03-L3-001 | L3 | Validate pagination stability, large documents, and complex content on declared targets | Executed stress/regression evidence | Unverified |
| CS03-L3-002 | L3 | Validate page fidelity across Android, PDF, and declared print configurations | Device/PDF/print comparison evidence | Unverified |

**Required contract families to resolve:** page identity and order; page dimensions and units; content association; layout/flow ownership; overflow and page-break policy; page mutation semantics; pagination determinism; page state persistence; output mapping.

**Critical acceptance questions:** Which system decides that content moves to another page? Is pagination deterministic for the same document and configuration? How are manual page breaks distinguished from automatic flow? What is preserved when pages are reordered, duplicated, or deleted? Which page rules are shared with PDF generation and which are output-specific?

### 6.4 CS-04 — PDF & Print

**Responsibility to establish:** define the output pipeline and contracts that transform the authoritative document/page state into a PDF and a physical-print handoff. Separate PDF generation correctness from physical printer behavior. Do not assume that a successful export call proves visual or print fidelity.

| ID | Level | Requirement to investigate | Acceptance evidence required | Status |
|---|---|---|---|---|
| CS04-L1-001 | L1 | Define authoritative input snapshot and output-generation boundary | Input/output contract and ownership map | Unverified |
| CS04-L1-002 | L1 | Define page-size, orientation, margins, units, scaling, and coordinate mapping contracts | Output geometry contract and invariants | Unverified |
| CS04-L1-003 | L1 | Define supported content/asset/font handling and fallback behavior | Supported-content matrix and fallback contract | Unverified |
| CS04-L1-004 | L1 | Define PDF generation result, error reporting, and resource lifecycle | Generation API and failure contract | Unverified |
| CS04-L1-005 | L1 | Define print handoff boundary and distinguish app output from OS/printer responsibilities | Print responsibility map and handoff contract | Unverified |
| CS04-L2-001 | L2 | Specify visual/content fidelity requirements from document state to PDF | Document-to-PDF acceptance matrix | Unverified |
| CS04-L2-002 | L2 | Specify pagination, clipping, overflow, scaling, and page-break behavior | Output layout policy and boundary cases | Unverified |
| CS04-L2-003 | L2 | Specify text, Arabic/RTL, mixed-direction, symbols, and font embedding/fallback behavior where supported | Typography/output contract and representative cases | Unverified |
| CS04-L2-004 | L2 | Specify image/asset embedding, resolution, transparency, and missing-resource behavior | Asset-output contract and acceptance cases | Unverified |
| CS04-L2-005 | L2 | Specify PDF metadata, file validity, page count, and deterministic output requirements where applicable | File-level acceptance specification | Unverified |
| CS04-L2-006 | L2 | Specify print settings/handoff behavior, including paper size, orientation, margins, and scaling | Print handoff scenarios and declared target configurations | Unverified |
| CS04-L3-001 | L3 | Validate generated PDFs by inspecting actual files across representative and boundary documents | PDF artifacts, inspection records, and verdicts | Unverified |
| CS04-L3-002 | L3 | Validate physical print output on explicitly declared printer/configuration targets | Printed-output observations and configuration records | Unverified |
| CS04-L3-003 | L3 | Validate output performance, large-document behavior, resource cleanup, and regression | Executed measurements and regression results | Unverified |

**Required contract families to resolve:** immutable or defined input snapshot; page/output geometry; renderer responsibility; font and asset resolution; pagination; PDF artifact/result; error/resource lifecycle; print handoff; output settings; visual comparison and acceptance tolerances.

**Critical acceptance questions:** Does PDF generation consume the same authoritative document state as preview? Can output generation mutate the source document? How are missing fonts/assets reported? What is the expected behavior for clipping and overflow? Which differences are app-controlled and which are printer/driver-controlled? What exact printer configurations are in the acceptance scope?

## 7. Cross-system responsibility and dependency map

The following are dependency hypotheses to investigate, not confirmed architecture facts. Do not turn a plausible relationship into a dependency until a contract, data flow, call path, or reproducible integration case supports it.

| Dependency ID | From | To | Question to resolve | Evidence required | Status |
|---|---|---|---|---|---|
| DEP-CS-001 | Command & History | Document Core / owning engines | Which mutations must pass through commands, and which state authority is invoked? | Mutation call paths and owner contracts | Unverified |
| DEP-CS-002 | Command & History | Persistence | Does history persist, reset, or remain session-scoped across save/reopen? | Explicit lifecycle decision and round-trip case | Unverified |
| DEP-CS-003 | Persistence | Document Core / owning engines | Which model is authoritative and who validates serialized domain data? | Schema/model ownership references | Unverified |
| DEP-CS-004 | Persistence | Assets | How are asset bytes, metadata, and references stored and restored? | Asset persistence contract and round-trip evidence | Unverified |
| DEP-CS-005 | Page Flow | Document Core / Geometry | Which system owns page structure, geometry, and content placement? | Data ownership and layout contracts | Unverified |
| DEP-CS-006 | Page Flow | Persistence | Which page state is durable and how is ordering restored? | Page model and round-trip cases | Unverified |
| DEP-CS-007 | Page Flow | PDF & Print | How does editor pagination map to output pagination? | Shared pagination contract and comparison cases | Unverified |
| DEP-CS-008 | PDF & Print | Text / Geometry / Chemistry / Assets / Exam & Question | Which engine-owned content contracts must the output pipeline consume? | Referenced approved contracts and output integration tests | Unverified |
| DEP-CS-009 | Command & History | Page Flow | How are page-level operations represented, grouped, and reversed? | Command coverage and page transition cases | Unverified |
| DEP-CS-010 | Persistence | PDF & Print | Is output generated from saved state, current in-memory state, or an explicit snapshot? | Input snapshot contract and reproducible scenario | Unverified |

For every confirmed dependency, record: direction, consumed/produced data, interface/contract ID, version constraints, failure propagation, owning parties, blocking effect, and whether the work can proceed in parallel.

### 7.1 Parallelism rules

Work may proceed in parallel only when:

- responsibility boundaries are non-overlapping;
- the required upstream contract is stable enough for the parallel task;
- the parallel task does not invent or freeze another system's contract;
- integration assumptions and temporary interfaces are recorded;
- a named owner is accountable for reconciling the integration.

A dependency is blocking when its unresolved contract could change implementation scope, state ownership, data shape, sequencing, or acceptance. Otherwise, record it as a bounded open item and continue independent work.

## 8. Required cross-system scenarios

The audit must establish whether each scenario is in scope and identify its owner, contracts, and expected result. These are scenario families, not claims that the workflows are currently implemented.

| Scenario ID | Scenario family | Systems involved | Core question |
|---|---|---|---|
| XSYS-001 | Mutate content, undo, redo, then save and reopen | Command & History, Persistence, owning engine(s) | Is the final state correct and is history lifetime explicit? |
| XSYS-002 | Create/reorder/delete pages, undo changes, save and reopen | Command & History, Page Flow, Persistence | Are page identity, order, and references preserved? |
| XSYS-003 | Place or modify an asset, save/reopen, generate PDF | Assets, Persistence, Page Flow, PDF & Print | Does the same intended asset appear without broken references? |
| XSYS-004 | Generate PDF from unsaved in-memory changes | Command & History, Persistence, Page Flow, PDF & Print | Which snapshot is authoritative and is the choice explicit? |
| XSYS-005 | Content crosses a page boundary and is exported | Page Flow, Geometry, owning content engine(s), PDF & Print | Are page-break and overflow rules consistent? |
| XSYS-006 | A save or output operation fails | Command & History, Persistence, PDF & Print | Is source state preserved and is failure reported accurately? |
| XSYS-007 | Open an older or unsupported document version | Persistence and all model owners | Is compatibility behavior defined without silent data loss? |
| XSYS-008 | Print a generated PDF | PDF & Print, Android/OS print service, printer | Which output differences are app-controlled and which are environmental? |

For each scenario, record exact preconditions, input document, actions, expected state, expected output, failure behavior, evidence method, and pass/fail rule.

## 9. Phase 2 feasibility and specification evidence

Phase 2 is not closed by writing requirements alone. For every material technical uncertainty, decide whether repository inspection is sufficient or a focused feasibility experiment is necessary.

Examples of questions that may require feasibility evidence:

- Can the current command/state architecture support the required undo/redo semantics without violating engine ownership?
- Can the existing persisted format round-trip all in-scope document and asset references without a schema change?
- Can the current page model express the required page-flow and overflow rules?
- Can the existing output pipeline preserve the required content, typography, page geometry, and asset fidelity?
- Can PDF generation operate from a well-defined snapshot without mutating live document state?

Each experiment must state: uncertainty, why it can change an engineering decision, hypothesis, bounded method, environment/commit, input, expected observation, actual result, limitations, decision informed, and owner. Do not perform production changes or migrations as part of an audit experiment.

## 10. Gaps, decisions, and blockers

### 10.1 Open-question rule

An open question requires further investigation only when its answer could change one or more of:

- implementation scope;
- maturity level;
- responsibility ownership;
- data model, interface, or invariant;
- dependency direction or sequencing;
- acceptance criteria;
- feasibility of the proposed engineering plan.

If it cannot change any of these, record it as a bounded deferred item with impact, owner, and the later gate where it belongs. Do not prolong the audit to accumulate low-impact details.

### 10.2 Decision log

| Decision ID | System | Decision/question | Options and impact | Decision owner | Status | Evidence/reference |
|---|---|---|---|---|---|---|
| DEC-CS-001 | Command & History | History lifetime and persistence policy | Session-only / persisted / other evidenced option | Project owner where product behavior is affected | Open | Not collected |
| DEC-CS-002 | Persistence | Schema-v1 compatibility and any proposed change | Preserve current schema / propose separately with impact analysis | Project owner | Open | Not collected |
| DEC-CS-003 | Page Flow | Ownership of pagination and overflow rules | Page Flow / layout owner / shared contract, to be evidenced | Project owner for unresolved product policy | Open | Not collected |
| DEC-CS-004 | PDF & Print | Authoritative source snapshot for output | Saved state / in-memory state / explicit snapshot | Project owner where behavior is a product decision | Open | Not collected |
| DEC-CS-005 | PDF & Print | Declared physical printer acceptance targets | Exact target devices/configurations | Project owner | Open | Not collected |

The decision log is an initial queue. Replace generic entries with evidence-backed decisions as investigation proceeds. Never mark a proposal Approved without the required owner approval.

### 10.3 Blocker log

| Blocker ID | Affected requirement/dependency | Specific unresolved matter | Impact | Owner | Resolution condition | Status |
|---|---|---|---|---|---|---|
| BLK-CS-001 | To be assigned after inspection | No blocker is asserted before evidence collection | Unknown | Unassigned | State exact evidence/decision needed | Open |

## 11. Conditions for closing the functional audit of a system

A system's **functional audit** may be closed only when all nine conditions are met:

1. **Functional scope:** all in-scope and out-of-scope responsibilities are explicit.
2. **Ownership:** every material function, state, and data field has one accountable owner or an explicitly approved shared-ownership contract; no unresolved duplicate ownership remains.
3. **Maturity levels:** L1, L2, and L3 requirements and completion criteria are defined, with Phase 2 and Phase 3 evidence clearly separated.
4. **Contracts and invariants:** authoritative models, interfaces, events, state transitions, error semantics, and mandatory invariants are identified and traceable.
5. **Acceptance specification:** requirements map to acceptance scenarios with exact expected results and a suitable evidence method. A written test is a specification, not a passing result.
6. **Dependencies:** upstream/downstream dependencies, direction, contract, blockers, sequencing, and legitimate parallel work are mapped.
7. **Gaps and decisions:** every issue that could change scope, ownership, contract, dependency, maturity, or acceptance is resolved or recorded as a specific blocker with impact and owner. Low-impact matters are deferred to an appropriate later gate.
8. **Evidence quality:** documented, implemented, and actually verified states are distinguished; every factual status has a traceable evidence reference or remains Unverified.
9. **Owner approval:** decisions requiring project-owner approval are explicitly presented and approved. A recommendation or assumption is not an approved decision.

**Do not close a system because its tables are filled, a large number of tests have been listed, CI is green, or the implementation appears plausible.**

A system may be functionally audit-closed while Phase 2 or Phase 3 evidence remains outstanding, provided those outstanding items do not prevent a reliable engineering plan and are explicitly assigned to the correct later gate.

## 12. Rule for stopping audit expansion

Stop expanding a system's audit when the available evidence allows the project to state precisely:

- the actual implementation scope;
- required contracts and invariants;
- responsibility and ownership boundaries;
- current implementation gaps;
- dependencies and blockers;
- what can be developed in parallel and in what order;
- implementation acceptance criteria and the evidence needed to judge them.

Continue investigation only if an unresolved question could change scope, maturity, ownership, a contract/invariant, dependency/sequencing, or acceptance.

Otherwise, record the item as deferred, with its impact, accountable owner, and the design/verification/production gate where it belongs.

This stopping rule means **sufficient audit coverage for reliable engineering planning**. It does not prove implementation completion, passing tests, successful Android behavior, PDF correctness, physical print correctness, or production approval.

## 13. Overall Phase 2 readiness decision

The four shared-system audits are not, by themselves, the whole Phase 2 closure decision. The overall Phase 2 inventory must consider:

- the completed seven-engine audit and its authoritative record;
- the completed Document Core audit and its authoritative record;
- the four shared-system audits in this document;
- cross-boundary contracts and dependencies among those domains;
- required technical feasibility assessments and evidence;
- explicit owner decisions and deferred items.

The Phase 2 inventory is ready to move toward implementation planning only when all required audit domains have reached the defined engineering-readiness threshold and no unresolved critical issue makes the plan speculative.

Do not claim Phase 2 closure solely because this document is closed. Do not claim Phase 3 success from Phase 2 readiness.

## 14. Work sequence

1. Inspect the actual repository contracts and implementation paths for Command & History, Persistence, Page Flow, and PDF & Print.
2. Establish scope and ownership for each system before filling detailed requirement statuses.
3. Identify existing contracts in the completed engine and Document Core audits by reference; do not copy or reopen their findings.
4. Build the cross-system data-flow and dependency map from evidence.
5. Resolve L1 contracts and high-impact owner decisions.
6. Specify L2 workflows, integration scenarios, acceptance criteria, and any required feasibility experiments.
7. Separate all L3 implementation/device/PDF/print validation requirements into Phase 3 gates.
8. Apply the audit stopping rule; close only when the nine closure conditions are met.
9. Record the overall Phase 2 readiness decision separately from each system's functional-audit closure.

Parallel discovery is permitted for independent systems, but cross-system design must be reconciled before declaring shared contracts stable.

## 15. Change control and audit history

Any change to a requirement, contract reference, status, dependency, or closure decision must record: date, changed ID, previous value, new value, reason, evidence/commit, and decision owner where approval is required.

| Date | Change | Evidence/commit | Resulting status |
|---|---|---|---|
| 2026-12-01 | Reframed the independent register from four presumed engines (E4–E7) to the four named shared systems; added the user's audit objectives, nine closure conditions, stopping rule, phase gates, dependency/parallelism model, and owner-approval controls | Initial creation/update commit to be recorded after GitHub operation | Framework only; all system findings remain Unverified |

---

## Current audit conclusion

This document defines the independent audit framework for **Command & History, Persistence, Page Flow, and PDF & Print**. It does not assert that any of these systems has passed L1, L2, or L3.

The seven engines and Document Core remain outside this document's audit scope because their audits are already documented in the comprehensive register. The next valid action is evidence-based inspection of the four shared systems, followed by traceable updates to their requirements, contracts, dependencies, acceptance criteria, decisions, and evidence.

**No production implementation, schema-v1 change, migration, template change, or production approval is authorized by this audit register.**
