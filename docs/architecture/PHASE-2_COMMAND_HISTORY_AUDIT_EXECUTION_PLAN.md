# PHASE 2 — Command & History Audit Execution Plan

> **Document class:** Bounded execution plan for the Command & History functional audit  
> **Repository:** mmnmmn3232-stack/exam-editor-pro-build  
> **Branch:** phase-2-engine-map  
> **System ID:** CS-01  
> **Controlling register:** docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md  
> **Plan status:** READY FOR CONTROLLED AUDIT DISCOVERY — NOT AN IMPLEMENTATION AUTHORIZATION  
> **Created:** 2026-12-01

---

## 1. Purpose and governing outcome

This plan controls the order, scope, evidence, decisions, and stopping point for the Command & History audit. It exists to prevent unbounded repository exploration, premature contract decisions, duplicate ownership, and confusion between documented intent, existing implementation, and verified behavior.

The audit is successful only when Command & History can be described precisely enough to produce a reliable engineering implementation plan:

1. What operations and state transitions belong to Command & History.
2. Which component owns each piece of state and each domain rule.
3. How a command is constructed, admitted, executed, committed, recorded, reversed, replayed, and rejected.
4. What happens on failure, stale state, partial work, document switching, save/reopen, and resource limits.
5. Which contracts are consumed from Document Core, engines, Persistence, and Page Flow.
6. What remains absent, partial, unverified, blocked, or explicitly deferred.
7. Which acceptance cases prove the specification later, and which evidence is reserved for Phase 3.

**Target disposition:** AUDIT SUFFICIENT FOR EXECUTION PLANNING — STOP EXPANDING COMMAND & HISTORY AUDIT.

This is a functional-audit closure target only. It is not technical implementation closure, passing-test status, or production approval.

## 2. Authority and non-negotiable constraints

The controlling source is §6.1 and §§7–12 of the Shared Systems Functional Audit Register. If this plan conflicts with that register, the register controls and this plan must be corrected.

### 2.1 Document Core boundary

Document Core is the authority for the canonical document envelope, Core-owned identity and graph integrity, document-wide invariants, candidate admission, canonical serialization/version interpretation, and accepted-state hand-off.

Command & History owns operation orchestration, reversible command semantics, undo/redo, and mutation history. It must not absorb:
- engine-owned domain payload semantics or validation (E1–E7);
- asset bytes, registry, staging, resolution, or lifecycle (E6);
- question/part/content/grade semantics and semantic ordering (E7);
- Core candidate admission or Core-owned document invariants;
- durable commit, database revision/CAS, migration, or recovery (Persistence);
- pagination, fragmentation, overflow, or page-flow policy (Page Flow);
- preview/render/export/print fidelity (PDF & Print).

The target authority direction is:

operation intent / engine or import producer → Command & History coordination → Document Core admission → Persistence commit of the exact accepted candidate

This is an architectural target, not proof that the current code follows it.

### 2.2 Mandatory hold

The controlling register §16.1 records Command & History implementation as **PHASE HOLD pending separate formal Document Core technical closure and owner acceptance**.

Therefore:
- this plan authorizes bounded audit planning and evidence discovery only;
- it does not authorize Command & History production implementation, refactoring, schema changes, or API freezing;
- Core-dependent integration contracts may be mapped and recorded as provisional/blocked, but must not be finalized by assumption;
- if a discovery task requires implementing or changing Core, Persistence, engine, or application behavior, stop and raise a blocker/decision instead.

The audit must not represent the Document Core planning baseline as technical closure. Its technical status remains OPEN; L1/L2 NOT MET; L3 NOT ASSESSABLE AS APPROVED SCOPE.

### 2.3 Other hard constraints

- No schema-v1 change, migration, persisted-data format change, or template change.
- No production application behavior change.
- No treating a class, method, comment, test name, or green CI run as proof of runtime behavior.
- No marking an item Missing before inspection; use Unverified.
- No turning a plausible dependency into a confirmed dependency without a contract, data flow, call path, or reproducible integration case.
- No broadening scope to low-impact details that cannot change planning.
- No closing the audit merely because all tables are populated.

## 3. Scope of this audit

### In scope

- command lifecycle and mutation authority;
- command input, output/result, error, and state-transition semantics;
- history-entry identity, ordering, document association, and lifecycle;
- undo and redo semantics, inverse/replay rules, and unavailable-operation behavior;
- grouping and compound actions;
- atomicity and failure handling;
- stale-state/concurrency behavior, if the inspected architecture makes it applicable;
- supported mutation coverage and command routing;
- interaction contracts with Document Core, owning engines, Persistence, and Page Flow;
- history limits/resource policy;
- save/reopen, document switch, and recovery lifetime policy;
- acceptance scenarios and evidence requirements.

### Out of scope

- implementing or refactoring commands/history;
- redefining Document Core admission or document invariants;
- defining engine-specific content semantics;
- owning durable storage or database transactions;
- owning pagination or rendering;
- PDF/print correctness except the Command & History snapshot/consistency hand-off;
- product features not established by approved requirements or owner decisions.

## 4. Control model: one step, one output, one gate

The audit is divided into seven gates. Each gate has a defined output and exit condition. Work does not advance by intuition.

| Gate | Name | Required output | Exit condition |
|---|---|---|---|
| G0 | Baseline and audit control | Scope baseline, source inventory, evidence ledger, decision/blocker board | Every source is revision-bound; unknowns are explicitly Unverified |
| G1 | Runtime and mutation-route discovery | Current-state component map and mutation-route inventory | Each observed route has source location, caller, mutation target, and known hand-offs |
| G2 | L1 ownership and architecture | Responsibility map, state authority map, command lifecycle, history model | All five L1 requirements have traceable definitions or explicit blockers |
| G3 | L1 contract and failure semantics | Command/result/error contracts, transition model, atomicity/failure rules | No unresolved ambiguity changes ownership, state integrity, or the implementation plan |
| G4 | L2 command and history coverage | Mutation-to-command matrix, grouping/replay/lifetime/resource specification | Every in-scope mutation and history workflow is covered or explicitly excluded with approval |
| G5 | Cross-system integration and feasibility | Confirmed dependency graph, integration scenarios, feasibility findings | Every critical dependency has owner, contract, impact, and resolution gate |
| G6 | Closure review | Nine-condition closure checklist, deferred register, owner decisions, final disposition | All nine audit-closure conditions in the controlling register are met |

A gate may be marked BLOCKED or PARTIAL. It must never be silently skipped. A later gate may have preparatory work performed only if that work does not assume the blocked contract.

## 5. Detailed gate procedure

### G0 — Baseline and audit control

**Objective:** establish exactly what is being audited and which revision is being inspected.

Actions:
1. Read the current Command & History section and the controlling audit rules.
2. Record branch, commit SHA, and date for every repository inspection.
3. Inventory only directly relevant source, tests, architecture notes, and call sites. Do not perform a repository-wide exploratory sweep without a concrete question.
4. Create the evidence ledger, decision log, blocker log, and audit status board.
5. Carry forward the Core boundary and implementation hold verbatim.

Deliverables:
- source inventory with path/symbol and relevance;
- audit baseline commit;
- initial evidence ledger;
- open decision and blocker list.

**Exit:** no claim about behavior has been made without evidence; all unknowns start as Unverified.

### G1 — Runtime and mutation-route discovery

**Objective:** reconstruct what the current repository actually does before proposing what it should do.

For each discovered mutation route, record:
- route ID and user/system intent;
- entry point and caller;
- command object/type, if present;
- mutation target and state owner;
- validation/admission hand-off, if evidenced;
- persistence call, if any;
- history record creation, if any;
- undo/redo implementation, if any;
- error/rollback behavior;
- exact file path, symbol, and inspected commit.

Search systematically across likely mutation sources: editor actions, page operations, engine integrations, import/restore routes, document lifecycle actions, and direct model/database writes. These are search categories, not assertions that all are supported.

Classify each route:
- COMMAND_PATH_EVIDENCED
- DIRECT_MUTATION_PATH_EVIDENCED
- MIXED_OR_AMBIGUOUS
- NOT_FOUND_IN_INSPECTED_SCOPE
- NOT_YET_INSPECTED

Do not conclude that commands are the exclusive mutation path until all in-scope routes have been inventoried and the owner decision is explicit.

Deliverables:
- current-state component/sequence map;
- mutation-route inventory;
- direct-write/bypass findings;
- route coverage gaps.

**Exit:** all material route families are accounted for, or remaining route families are named blockers with a defined search boundary.

### G2 — L1 ownership and architecture

**Objective:** establish the system boundary before specifying detailed behavior.

Resolve and document:
1. Command & History responsibilities and non-responsibilities.
2. Authoritative owner of document state.
3. Mutation authority: command-only, command-preferred with approved exceptions, or another evidenced policy.
4. Command lifecycle and the boundary between command coordination and Core admission.
5. History-entry identity, document association, ordering, and ownership.
6. Undo/redo responsibility and interaction with command execution.
7. Ownership of operation-specific domain validation and page/asset semantics.

Required diagrams/tables:
- responsibility/owner map (one accountable owner per material responsibility);
- state ownership table;
- command lifecycle sequence;
- history state model;
- boundary map to Core, E1–E7, Persistence, and Page Flow.

**Exit:** no duplicate or ownerless responsibility remains. Any unresolved product policy is entered in the decision log; any architecture-blocking issue is a blocker.

### G3 — L1 contracts and failure semantics

**Objective:** define the minimum deterministic contracts needed to prevent ambiguous state changes.

Specify, without prematurely choosing implementation technology:
- command identity/type and required context;
- input and precondition model;
- execution result and resulting-state reference;
- accepted/rejected/failed/blocked distinctions where needed;
- error categories and propagation;
- command lifecycle states and legal transitions;
- history entry fields and invariants;
- undo/redo availability and transition semantics;
- atomicity boundary and failure behavior;
- stale-state/concurrency policy only if supported by evidence or required by the architecture.

Failure cases to resolve:
- command rejected before mutation;
- command fails during execution;
- Core admission rejects the candidate;
- Persistence commit fails after admission;
- undo fails;
- redo fails;
- history entry cannot be recorded;
- source state changes before undo/redo;
- compound command fails part-way through.

For every case, specify expected document state, history state, user-visible result, retry/recovery rule, and responsible owner. Do not claim atomicity across Core and Persistence unless their owners provide the required contract.

**Exit:** a failed or rejected operation cannot leave the expected document/history outcome ambiguous.

### G4 — L2 command coverage and history workflows

**Objective:** show that all in-scope operations have explicit command/history treatment.

Build a mutation-to-command matrix with columns:
- mutation/operation ID;
- owning feature/engine;
- producer/entry point;
- command type or required command contract;
- affected state;
- Core admission requirement;
- persistence hand-off;
- undo policy (reversible, non-reversible, compensated, excluded, undecided);
- redo policy;
- grouping/compound-action rule;
- failure semantics;
- acceptance case;
- evidence status.

Then specify:
- compound actions and grouping boundaries;
- repeated actions and coalescing, if applicable;
- command ordering;
- history branch behavior after undo followed by a new command;
- history lifetime per document;
- save/reopen and document-switch behavior;
- maximum history depth/resource policy and limit behavior;
- handling of non-reversible operations;
- undo/redo when referenced assets or domain objects are unavailable.

Do not invent undo support for every mutation. Every exclusion or non-reversible operation requires a rationale and, where it affects product behavior, owner approval.

**Exit:** every supported mutation is mapped; all uncovered or excluded operations have explicit disposition and owner.

### G5 — Cross-system integration and feasibility

**Objective:** prove the integration plan is internally consistent without taking ownership from other systems.

Resolve these dependencies from evidence:

| Dependency | Question | Required evidence |
|---|---|---|
| Command & History → Document Core | Which candidate mutations pass through Core admission, and how is the accepted candidate returned? | Call paths plus Core admission contract; otherwise Blocked |
| Command & History → Persistence | What is the commit boundary and how is history affected by save/reopen? | Persistence contract and explicit history-lifetime decision |
| Command & History → Page Flow | How are page-level operations grouped and reversed without owning pagination? | Page operation contract and representative transition cases |
| Command & History → E1–E7 | How are engine-owned mutations represented without moving domain validation into commands? | Owner mutation contracts and command coverage map |
| Command & History → PDF & Print | Which state/snapshot is used for output after unsaved edits? | Explicit snapshot contract owned jointly with output/Persistence parties |

Run the eight cross-system scenario families from the controlling register where applicable. For Command & History, prioritize:
- mutate → undo → redo → save → reopen;
- create/reorder/delete page → undo → save/reopen;
- export after unsaved in-memory changes;
- save or output failure while preserving source state;
- long sequences and stale-state behavior as later Phase 3 acceptance where runtime evidence is required.

For each scenario, record exact preconditions, source document/fixture, actions, expected document state, expected history stack, expected persistence/output behavior, failure result, and evidence method.

Feasibility experiments are required only when a material uncertainty cannot be resolved by contract/source inspection and could change scope, ownership, sequencing, or acceptance. An experiment requires a written question, hypothesis, bounded setup, success/failure criterion, result, and limitation. Do not build a prototype merely to accumulate activity.

**Exit:** critical dependencies are confirmed or recorded as blockers with accountable owners and resolution gates. Independent work is identified without freezing another system's contract.

### G6 — Closure review

**Objective:** apply the nine formal closure conditions in §11 of the controlling register.

Review the evidence and status of every CS01 requirement:
- L1: CS01-L1-001 through CS01-L1-005
- L2: CS01-L2-001 through CS01-L2-005
- L3: CS01-L3-001 and CS01-L3-002

L3 remains a Phase 3 definition/acceptance track. Its criteria and evidence method must be defined, but production/device execution is not required to close a Phase 2 functional audit if the Phase 3 work is explicitly assigned and does not prevent reliable planning.

The closure review must reject any claim based only on:
- populated tables;
- authored but unexecuted tests;
- a green CI run that did not execute the exact acceptance;
- source declarations without behavior evidence;
- unapproved recommendations;
- unresolved Core/Persistence/engine contracts presented as settled.

**Exit:** all nine closure conditions are evidenced; unresolved low-impact items are deferred with owner and later gate; critical items are resolved or remain explicit blockers, in which case the audit stays open.

## 6. Requirement-to-gate control matrix

| Requirement | Minimum required result | Planned gate | Closure evidence |
|---|---|---|---|
| CS01-L1-001 | Responsibility and mutation ownership boundaries | G1–G2 | Owner map and route inventory |
| CS01-L1-002 | Command input/result/error/state-transition contract | G2–G3 | Versioned contract and deterministic examples |
| CS01-L1-003 | History identity/order/grouping/document association | G2–G3 | History model and invariants |
| CS01-L1-004 | Undo/redo and unavailable-operation semantics | G3–G4 | Transition table and acceptance scenarios |
| CS01-L1-005 | Atomicity and partial-failure behavior | G3 | Failure matrix with state/history outcomes |
| CS01-L2-001 | Complete supported mutation coverage | G1–G4 | Mutation-to-command matrix |
| CS01-L2-002 | Compound/repeated/grouped action behavior | G4 | Workflow cases and expected history stacks |
| CS01-L2-003 | Persistence/Page Flow/output interaction | G5 | Cross-system contracts and dependency cases |
| CS01-L2-004 | History limits and resource policy | G4 | Declared limits and boundary cases |
| CS01-L2-005 | Save/reopen/document-switch/recovery lifetime | G4–G5 | Owner decision and round-trip scenarios |
| CS01-L3-001 | Long-sequence/failure/resource-pressure correctness | G6 planning; Phase 3 execution | Defined suite now; executed implementation results later |
| CS01-L3-002 | Device interaction/regression/recovery | G6 planning; Phase 3 execution | Declared device/build matrix and recorded results later |

No requirement status is upgraded by this plan. Initial status remains Unverified until evidence is collected.

## 7. Decision register to resolve — no assumptions

| Decision ID | Decision required | Candidate choices to investigate (not pre-approved) | Owner |
|---|---|---|---|
| DEC-CS-001 | History lifetime | Session-only / persisted / other evidenced model | Project owner |
| DEC-CS-CH-002 | Mutation authority | Command-only / command-preferred with approved exceptions / other evidenced model | Project owner with architecture owners |
| DEC-CS-CH-003 | Undo policy for non-reversible operations | Exclude / compensate / explicit barrier / other defined behavior | Project owner |
| DEC-CS-CH-004 | Compound command failure | Atomic group / partial outcomes / compensating behavior, subject to owner contracts | Project owner and affected system owners |
| DEC-CS-CH-005 | New command after undo | Discard redo branch / retain branch / other explicit behavior | Project owner |
| DEC-CS-CH-006 | History resource limit | Bounded depth / memory budget / adaptive policy | Project owner after feasibility evidence |
| DEC-CS-CH-007 | History after save/reopen or document switch | Preserve / reset / restore per-document / other explicit policy | Project owner |
| DEC-CS-CH-008 | Stale-state/concurrency | Reject / rebase / serialize / other evidenced policy, if applicable | Command & History + Core/Persistence owners |

Options are investigation prompts only. Record selected option, rationale, evidence, approval, and effective scope before calling it Approved.

## 8. Evidence and status discipline

Every finding receives a stable evidence ID EV-CS01-NNN and records:
- claim supported;
- exact repository path and symbol/line range or contract ID;
- branch and commit SHA;
- evidence type and grade (A/B/C/None);
- inspection or execution method;
- limitation and what it does not prove;
- linked requirement, dependency, decision, or blocker.

Use only the controlling status vocabulary: Present, Partial, Missing, Unverified, Blocked, Not applicable. Do not confuse requirement status with audit-gate status.

Keep four evidence classes separate:
1. intended requirement/design;
2. source and contract inspection;
3. authored acceptance specification;
4. actually executed automated/integration/device/output evidence.

Phase 2 may define acceptance cases. It must not report them as passed unless they were executed on the exact recorded revision and environment.

## 9. Session control board — mandatory update after each audit round

At the end of every work session, update this board in the plan document and the controlling audit register where requirement status, decision, blocker, or closure state changed.

| Field | Required entry |
|---|---|
| Current gate | G0–G6 |
| Current question | One precise question being answered |
| Scope inspected | Exact files/symbols/contracts and commit |
| Evidence added | Evidence IDs and what each proves |
| Requirements affected | CS01 IDs and status changes, if any |
| Decisions | Approved / Open / Deferred with owner |
| Blockers | ID, impact, owner, resolution condition |
| What is not yet known | Explicit Unverified items |
| Next action | One bounded action only |
| Exit condition | Exact condition required before moving to next gate |

**Session rule:** one round should answer one bounded question or one tightly related group. Do not start a new topic until the current round's findings and next action are recorded. No silent carry-over of assumptions between sessions.

## 10. Stop, defer, and escalation rules

### Continue investigation only if

The answer could change scope, maturity, ownership, a contract/invariant, dependency direction/sequencing, feasibility, or acceptance.

### Defer when

The matter is low-impact, does not change the implementation plan, and can be assigned to a named owner and later design/verification/production gate.

### Stop and raise a blocker when

- Core technical closure/owner acceptance is required for a decision that would otherwise freeze a Core-dependent integration contract;
- a required upstream contract is missing or contradictory;
- source routes cannot be reconciled without inspecting a separate system beyond the bounded scope;
- a product behavior decision is required but not approved;
- evidence is unavailable and the claim cannot responsibly be made;
- progress would require implementation, schema changes, migration, or production behavior changes.

Never resolve a blocker by guessing or by silently changing another system's ownership.

## 11. Formal audit closure checklist

The final review must mark each item Pass / Fail / Blocked and cite evidence:

1. Scope and exclusions explicit.
2. One accountable owner for each material function/state/data responsibility.
3. L1/L2/L3 criteria defined and Phase 2/Phase 3 separated.
4. Contracts, invariants, state transitions, and error semantics traceable.
5. Every requirement mapped to exact acceptance scenarios and evidence methods.
6. Dependencies, direction, blockers, sequencing, and parallel work mapped.
7. Material gaps/decisions resolved or specifically blocked; low-impact matters deferred with owner/gate.
8. Documented, implemented, and verified states distinguished with traceable evidence.
9. Required project-owner decisions explicitly approved.

**Audit closure rule:** all nine conditions must pass. If any critical condition is Blocked or Fail, Command & History remains open. A complete plan is not itself audit closure.

## 12. Current status and authorized next action

At creation:
- Audit gate: G0 — NOT STARTED
- All CS01-L1/L2/L3 requirement statuses: Unverified (as stated in the controlling register)
- Document Core technical status: OPEN
- Command & History implementation: PHASE HOLD
- Production implementation/refactoring: NOT AUTHORIZED
- Schema-v1 changes/migrations: NOT AUTHORIZED

**Next action:** begin G0 only: record the inspected branch/commit, inventory the directly relevant Command & History source/contracts/tests, and establish the evidence ledger. Do not start implementation or freeze interfaces.

---

## Change history

| Date | Change | Evidence/commit | Result |
|---|---|---|---|
| 2026-12-01 | Created bounded G0–G6 execution plan mapped to CS01-L1-001…L3-002, the nine closure conditions, dependency rules, Core boundary, and implementation hold | Initial plan commit | Ready for controlled audit discovery; no requirement status or technical gate changed |


---

## G0 — Round 1 discovery record (2026-12-01)

**Gate status: PARTIAL — baseline pinned; bounded repository inventory recorded; source-level route inspection remains for G1.**

### Audit baseline

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Branch: `phase-2-engine-map`
- Evidence baseline commit: `d5ab8162ef198aef7f638f9f06cdf251bfbd39ae`
- Commit title: `Clarify per-round Command & History audit plan`
- Baseline rule: all findings in this discovery round refer to this exact commit unless a later record explicitly names another revision.
- Commit URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/d5ab8162ef198aef7f638f9f06cdf251bfbd39ae

### Repository inventory boundary

The recursive Git tree at the baseline commit was complete (`truncated=false`) and contained 110 entries. The following are the directly relevant initial sources identified by path/name and preliminary symbol search. This is a discovery inventory, not a conclusion that these are the only mutation routes.

| Evidence ID | Path | Preliminary relevance | G0 classification |
|---|---|---|---|
| CH-G0-S01 | `lib/features/editor/exam_editor_page.dart` | Editor lifecycle, save orchestration, page operations, import/restore paths, element insertion/deletion call sites | In scope; inspect in G1 |
| CH-G0-S02 | `lib/features/editor/exam_management_pages.dart` | Sheet-setting save callback and question deletion callback surface | In scope; inspect in G1 |
| CH-G0-S03 | `lib/features/editor/exam_tools_page.dart` | Tool-level insertion, part deletion, geometry update paths | In scope; inspect in G1 |
| CH-G0-S04 | `lib/models/exam_document.dart` | Document and nested model serialization/deserialization; possible state representation boundary | In scope as consumed model; ownership Unverified |
| CH-G0-S05 | `lib/data/exam_database.dart` | SQLite save/delete operations; persistence boundary and direct-write candidate | Cross-system boundary; inspect in G1 |
| CH-G0-S06 | `lib/data/backup_service.dart` | Backup restore writes restored documents through database save | Cross-system producer; inspect in G1 |
| CH-G0-S07 | `lib/data/legacy_import_service.dart` | Legacy import constructs and saves documents | Cross-system producer; inspect in G1 |
| CH-G0-T01 | `test/exam_document_test.dart` | Document map round-trip and embedded-project restoration assertions | Relevant adjacent tests; no command/history proof established |
| CH-G0-T02 | `test/models/exam_document_test.dart` | Model serialization, legacy defaults, schema-version assertions | Relevant adjacent tests; no command/history proof established |
| CH-G0-T03 | `test/exam_database_test.dart` | SQLite create/save/reopen/update/delete test | Persistence test; no undo/redo proof established |
| CH-G0-T04 | `test/legacy_document_fixtures_test.dart` | Legacy fixture conversion/compatibility test family | Import boundary; command/history coverage Unverified |
| CH-G0-T05 | `test/widget_test.dart` | Application/widget-level test entry | Potential route coverage; assertions require inspection |
| CH-G0-D01 | `docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` §6.1 | Controlling CS-01 scope, requirements, contract families and acceptance questions | Controlling audit authority |
| CH-G0-D02 | `docs/architecture/PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` | G0–G6 procedure, scope, boundaries, gates and closure rules | Live execution record |
| CH-G0-D03 | `docs/requirements/REQUIREMENTS_SPEC.md` | Product requirement authority candidate; specific Command & History requirement mapping not yet established | Inspect only where needed; mapping Unverified |

### Initial discovery observations (not behavior conclusions)

1. The inspected tree contains no path explicitly named for a Command, CommandHistory, Undo, or Redo implementation, and no test filename explicitly dedicated to command/history behavior. This is a filename/tree observation only; it does **not** prove that such behavior is absent.
2. Preliminary symbol search found direct save calls in the editor and database save/delete entry points. Their complete callers, state transitions, admission hand-offs, and history effects have not yet been reconstructed.
3. Backup restore and legacy import appear as additional document-producing routes because their source files call database save. Their relationship to command orchestration is Unverified.
4. No separate versioned Command & History API/behavior contract was identified in the initial architecture-directory inventory beyond this execution plan and §6.1 of the controlling register. Whether contracts are embedded in requirements, code, or other design records remains Unverified.
5. No command/undo/redo-specific automated acceptance suite has yet been established. Existing document/model/database/import tests are adjacent evidence only and must not be counted as command/history acceptance.

### Initial evidence ledger

| Evidence ID | Evidence | Revision binding | What it supports | Limitation |
|---|---|---|---|---|
| CH-G0-E01 | Complete recursive repository tree (110 entries) | `d5ab8162ef198aef7f638f9f06cdf251bfbd39ae` | Bounded path inventory; no command/history-named path in this tree | Names alone do not prove runtime behavior or absence |
| CH-G0-E02 | Preliminary symbol scan of S01–S07 | Same commit; source blob SHAs recorded below | Candidate save/mutation/import/restore entry points | Not a complete call graph; G1 inspection required |
| CH-G0-E03 | Test path inventory and preliminary assertion scan | Same commit; test blob SHAs recorded below | Adjacent document/model/database test families exist | Not executed in this audit; no command/history acceptance established |
| CH-G0-E04 | Shared Systems Register §6.1 | Same commit; blob SHA `1698ab984f48944a42fdeaa94681bbd09a1a590c` | CS-01 requirements, scope and acceptance questions | Requirements remain Unverified |
| CH-G0-E05 | Command & History execution plan | Same commit before this round's update; blob SHA `cc3c86fd0f898d283074aa819daabc6ce2f6cd07` | Governing audit method and mandatory implementation hold | Plan is not evidence of implemented behavior |

### Inspected source blob identifiers

- `exam_editor_page.dart`: `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`
- `exam_management_pages.dart`: `095fdc0d866dede7a8504f99395851847ead6b85`
- `exam_tools_page.dart`: `3e56fffaa25c04dedee59df732564ee8d45ac073`
- `exam_document.dart`: `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`
- `exam_database.dart`: `5f30513263c4ba2f590436e06f084b65e43f0e5c`
- `backup_service.dart`: `304d595c89871e8f42ba301863e8a103be9b3a55`
- `legacy_import_service.dart`: `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`
- `exam_document_test.dart`: `6f87656449f154dee4cc7c12bb12fcad7d62a3fb`
- `models/exam_document_test.dart`: `21f4de3a05789a43b02aee0a233905d7a97c42fe`
- `exam_database_test.dart`: `ba6d2cb891d960a97018935f355ebd8c39875ae8`
- `widget_test.dart`: `f05f4889ed93616e78e6cf58ad611518b1d9a6e1`

### G0 decision/blocker board

- **DEC-G0-01 — Evidence baseline:** fixed to `d5ab8162ef198aef7f638f9f06cdf251bfbd39ae` for this audit discovery round. Any later branch movement requires an explicit baseline change record; do not silently mix revisions.
- **BLK-G0-01 — Command/history implementation location:** no dedicated command/history path identified by the complete tree. Whether implementation is embedded in editor/state callbacks or absent remains **Unverified** pending G1 source inspection.
- **BLK-G0-02 — Command/history tests:** no dedicated test path identified by filename. Whether existing widget or adjacent tests exercise undo/redo or mutation history remains **Unverified** pending assertion-level inspection.
- **BLK-G0-03 — Contract source:** no separate Command & History contract identified in the initial architecture inventory. Exact approved requirement authority and any embedded contracts remain **Unverified**.
- **Hold carried forward:** PHASE HOLD. No production code, schema, migration, template, or behavior changes authorized. Document Core technical closure and owner acceptance remain prerequisites to implementation.

### G0 exit assessment and next action

G0 baseline pinning and initial bounded inventory are recorded. G0 remains **PARTIAL**, not closed, until the inventory is reconciled against the exact CS-01 requirement sources and the evidence ledger/decision/blocker records are confirmed complete. The next authorized action is to finish only that G0 reconciliation, then hand off to G1 mutation-route discovery; do not begin G1 behavior conclusions in this record prematurely.

**Exact G0 exit condition:** every relevant source, contract, and test discovered within the bounded scope is tied to the baseline revision; source/test gaps and unknowns are explicitly classified Unverified; the evidence ledger and decision/blocker board are complete; no implementation behavior is claimed without evidence.


---

## G0 — Authoritative baseline correction (2026-12-01)

**Decision DEC-G0-02 — Adopt the owner-identified last successful, phone-tested build as the Command & History audit code baseline.**

The project owner explicitly identified GitHub Actions run [45846242134](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45846242134) as the latest successful build and the version tested on their Android phone. The run metadata was independently checked in GitHub.

- Repository: `mmnmmn3232-stack/exam-editor-pro-build`
- Audit branch for this record: `phase-2-engine-map`
- **Authoritative code baseline:** `ca6cf736925e4960113492889c98c0a2c6743a3f`
- Commit title: `Fix grade capsule wording and fixed totals layout` (workflow display title)
- Actual head commit message: `fix: expose editable lower-strip labels in template semantics`
- Source branch on the workflow run: `fix/grades-language-fixed-total`
- Workflow: `Flutter CI`, run number `216`, run ID `45846242134`
- Workflow conclusion: **SUCCESS**
- Run date: 2026-11-26
- Commit URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/commit/ca6cf736925e4960113492889c98c0a2c6743a3f
- Workflow URL: https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/45846242134
- Device-test status: **owner-confirmed tested on the Android phone**; this confirmation is recorded as owner-provided evidence, not independently reproduced by this audit.

### Supersession and evidence integrity

1. This baseline **supersedes** `d5ab8162ef198aef7f638f9f06cdf251bfbd39ae` as the authoritative code revision for subsequent Command & History audit evidence.
2. The earlier `d5ab816...` G0 inventory remains a historical discovery record only. Its source-tree observations, file inventory, blob identifiers, and preliminary symbol scan must not be silently attributed to `ca6cf736...`.
3. Before G0 can close, re-run/reconcile the bounded source, contract, and test inventory against `ca6cf736...`; record revision-bound evidence and update any changed paths/blob IDs.
4. The successful CI result and the owner's phone-test confirmation are separate evidence classes. CI success does not itself prove physical-device behavior; no PDF/print acceptance is inferred.
5. The current audit branch HEAD is a documentation revision and is not a substitute for the pinned code baseline.

**G0 remains PARTIAL.** No requirement status is upgraded, no behavior is inferred from the workflow result, and PHASE HOLD remains in force. Next authorized action: reconcile G0 inventory against the newly adopted baseline only; do not begin G1 until G0 exit criteria are met.
