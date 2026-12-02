# PHASE 2 — Command & History Audit Execution Plan

> **Document class:** Bounded execution plan for the Command & History functional audit  
> **Repository:** mmnmmn3232-stack/exam-editor-pro-build  
> **Branch:** phase-2-engine-map  
> **System ID:** CS-01  
> **Controlling register:** docs/architecture/PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md  
> **Plan status:** CLOSED — PHASE 2 FUNCTIONAL AUDIT (G6 Round 17, 2026-12-02); retained as the detailed audit evidence/history record. Implementation remains PHASE HOLD and is not authorized.  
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


---

## G0 — Round 2 baseline reconciliation (2026-12-01)

**Gate status: PARTIAL — baseline-bound tree, requirement authority, contract-family inventory, candidate source inventory, and test inventory reconciled. G0 is not closed.**

### 1. Reconciled baseline and repository boundary

- Authoritative code revision: `ca6cf736925e4960113492889c98c0a2c6743a3f`.
- Audit documentation branch: `phase-2-engine-map`.
- Recursive Git tree endpoint: `/git/trees/ca6cf736925e4960113492889c98c0a2c6743a3f?recursive=1`.
- Tree result: **84 entries, 63 blobs, `truncated=false`**.
- The tree contains 20 Dart files under `lib/` and 9 Dart test files under `test/`.
- The old `d5ab816...` inventory is historical only. No old blob SHA or path claim is reused as evidence for this baseline.

### 2. Requirement-source reconciliation

The earlier G0 row naming `docs/requirements/REQUIREMENTS_SPEC.md` was an incorrect path for this baseline and is superseded by this correction.

- Actual authoritative requirement file present at the baseline: `REQUIREMENTS_SPEC_v1.2.md`.
- Blob SHA: `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`.
- Direct Command & History requirement: **REQ-PDF-005 — Undo/Redo**, marked `[APPROVED]`; it requires centralized Undo/Redo for editing operations while preserving document integrity and consistency (file line 264).
- The requirements acceptance table also lists Undo/Redo restoration accuracy (line 706); this is an acceptance expectation, not proof of a passing test.
- The open-issues table retains OPEN-011 for Undo/Redo history and retention limits (line 733). This is an explicit unresolved design/technical question, not an approved policy.
- No separate `docs/requirements/` tree or `REQUIREMENTS_SPEC.md` file exists in the complete baseline tree.

**Interpretation:** REQ-PDF-005 establishes the approved product-level need for centralized Undo/Redo. It does not define command API, history-entry identity, grouping, atomicity, error semantics, lifetime, limits, or mutation authority. Those remain governed by CS-01 audit work and owner decisions.

### 3. Architecture/contract-source reconciliation

The complete `docs/architecture/` inventory at this baseline contains:
- `ADR-001-LICENSE-CENTER-AND-MONETIZATION.md`
- `ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md`
- `PHASE-2_5_SCOPE_AND_EXIT_GATE.md`
- `PHASE-2_ROADMAP_PROGRESS_AUDIT.md`
- `PHASE-3_EXECUTION_ROADMAP.md`

The CS-01 controlling contract-family inventory remains the eight families listed in register §6.1:
1. command lifecycle;
2. mutation authority;
3. command result/error model;
4. history entry;
5. undo/redo transition;
6. grouping/atomicity;
7. history lifetime;
8. concurrency/stale-state policy, if applicable.

The only dedicated Command & History audit artifacts found in the complete baseline tree are the controlling Shared Systems register and this execution plan. No separate versioned Command & History API/behavior contract file is present by path in this tree. Whether any of the eight families are partially embedded in implementation code or other system documents remains **Unverified**; no contract is marked Missing solely from this path inventory.

### 4. Baseline-bound candidate source inventory

The following files are retained as G0 candidate sources. This is a relevance inventory only; it does not reconstruct call graphs or establish runtime behavior.

| Evidence ID | Baseline path | Blob SHA | G0 relevance / disposition |
|---|---|---|---|
| CH-G0-S01 | `lib/features/editor/exam_editor_page.dart` | `f55f7d1c619ff615b962e69986304c176eeda1c8` | Editor document state, editing UI, save and import-related candidate; route analysis reserved for G1 |
| CH-G0-S02 | `lib/features/editor/exam_management_pages.dart` | `fcd670e093640db457153a303d9e596bfcc621f0` | Page/question management callback surface |
| CH-G0-S03 | `lib/features/editor/exam_tools_page.dart` | `3e56fffaa25c04dedee59df732564ee8d45ac073` | Tool-local part/shape editing surface; document-level ownership remains Unverified |
| CH-G0-S04 | `lib/models/exam_document.dart` | `3f187ada91b1eeca2d02df80b0d4cf0d174358be` | Document/page/element data representation and serialization |
| CH-G0-S05 | `lib/data/exam_database.dart` | `e9eb91619ab7817757e94d1aa5e3c9672ec3082a` | Persistence boundary candidate; ownership belongs to Persistence audit |
| CH-G0-S06 | `lib/data/backup_service.dart` | `304d595c89871e8f42ba301863e8a103be9b3a55` | Backup/restore producer boundary |
| CH-G0-S07 | `lib/data/legacy_import_service.dart` | `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Legacy import producer boundary |
| CH-G0-S08 | `lib/features/exams/exam_home_page.dart` | `dd30d18e0a90a5b2e44562cde7631f0349cf51f6` | Document list/create/open and database interaction candidate |
| CH-G0-S09 | `lib/features/settings/settings_page.dart` | `e7b9c8ad07aca7045b009dd5b84506fa5c0da209` | Backup import/export entry surface |

The remaining 11 Dart files under `lib/` were screened at symbol level. They are application bootstrap, locale/theme, picker/layout/presentation, side-panel painting, grade-grid, or template-rendering files; no separate Command/History implementation or contract artifact was identified in them. This screening is not a proof that no behavior is embedded in callbacks.

### 5. Baseline-bound test inventory and assertion-level classification

The complete baseline `test/` tree contains these 9 Dart test files:

| Evidence ID | Test path | Blob SHA | G0 classification |
|---|---|---|---|
| CH-G0-T01 | `test/bilingual_exam_test.dart` | `fef234fb64dcd890e14f75e02ddf5c1880782a22` | Language/model round-trip; no Command & History acceptance established |
| CH-G0-T02 | `test/exam_document_test.dart` | `6f87656449f154dee4cc7c12bb12fcad7d62a3fb` | Document serialization, embedded content restoration and PDF-related assertions; no undo/redo acceptance established |
| CH-G0-T03 | `test/exam_grade_grid_test.dart` | `3739628b584e5202902fece1c0984e91dd626c69` | Grade-grid calculations/settings; no history semantics established |
| CH-G0-T04 | `test/math_symbol_picker_test.dart` | `46f542aede1f2119536d092e699cfdc9594f782e` | Picker selection UI |
| CH-G0-T05 | `test/models/exam_document_test.dart` | `de912cea9bd18df5e72d4fa8e003cd02f5c8e30d` | Model serialization and legacy defaults |
| CH-G0-T06 | `test/question_layout_test.dart` | `4ab67e1484a84154201c0a963b3ee0a33f7e680f` | Layout calculations |
| CH-G0-T07 | `test/question_side_panels_test.dart` | `30d64c1ee4d366acf7c7a722844b97d2e1415b1a` | Side-panel layout/painting behavior |
| CH-G0-T08 | `test/question_template_picker_test.dart` | `95434b707320104d6dfa8f7aab5da1df07578600` | Template picker selection UI |
| CH-G0-T09 | `test/widget_test.dart` | `709dc44773050e68b86d0b1a4d9029918e50ab55` | Editor/template rendering and semantics assertions; no undo/redo/history scenario identified |

Assertion-level screening found no test asserting command creation, history entry identity/order, undo, redo, inverse/replay, failed-command integrity, grouping, history lifetime, or resource limits. There is no dedicated database test file or legacy-import fixture test file in this baseline tree. These are **test-coverage gaps / Unverified**, not proof that production behavior is absent. Tests were inspected, not executed in this audit round.

### 6. Evidence ledger — Round 2

| Evidence ID | Evidence and revision binding | What it supports | Grade / limitation |
|---|---|---|---|
| CH-G0-E06 | Complete recursive Git tree at `ca6cf736925e4960113492889c98c0a2c6743a3f`; 84 entries, 63 blobs, `truncated=false` | Complete baseline path inventory and exact source/test file set | A for repository path inventory only; no behavior proof |
| CH-G0-E07 | `REQUIREMENTS_SPEC_v1.2.md`, blob `f2111fc2f8999d3a4c9b521140ccbfb56772cc9e`, REQ-PDF-005 and acceptance/open-issue rows | Approved centralized Undo/Redo requirement and retained open history-limit issue | A for documented requirement; not an implementation contract |
| CH-G0-E08 | Shared Systems register §6.1, blob `53cf84ef80cde6e868af924447c2978130bb75c1`, plus complete architecture path inventory | Eight required CS-01 contract families and absence of a separately named contract artifact in this tree | A for register/path inventory; embedded contract content remains Unverified |
| CH-G0-E09 | Nine candidate source files and blob SHAs listed in §4, plus symbol-level screen of remaining `lib/` Dart files | Baseline-bound candidate source inventory | B for candidate relevance only; not a complete call graph or G1 route map |
| CH-G0-E10 | Nine test files and blob SHAs listed in §5, with assertion-level screening | Existing adjacent test scope and absence of identified Command & History acceptance assertions | B for inspected test assertions; tests not executed |

### 7. G0 decision, blocker, and unknown register update

- **DEC-G0-02:** remains the authoritative baseline decision; no change.
- **DEC-G0-03 — Requirement authority/path correction:** use root `REQUIREMENTS_SPEC_v1.2.md` (blob above) for product requirement REQ-PDF-005. The former `docs/requirements/REQUIREMENTS_SPEC.md` inventory row is superseded as an incorrect path.
- **BLK-G0-01 — Implementation/contract location:** dedicated Command & History implementation artifact not identified by path; embedded behavior/contract status remains **Unverified**. G1 is the authorized gate for route reconstruction after G0 closes.
- **BLK-G0-02 — Acceptance tests:** no dedicated Command & History acceptance test or relevant assertions identified in the nine baseline test files; actual production behavior remains **Unverified**.
- **BLK-G0-03 — Contract completeness:** the product-level Undo/Redo requirement is confirmed, but the eight CS-01 contract families have no separately versioned contract artifact in the baseline tree; detailed contract definitions remain **Unverified**.
- **BLK-G0-04 — History policy decisions:** history lifetime, mutation authority, non-reversible operations, compound failure, redo-branch behavior, resource limits, document-switch behavior, and stale-state policy remain open for later bounded gates/owner decisions.
- **Requirement statuses:** CS01-L1-001…005, CS01-L2-001…005, CS01-L3-001…002 remain **Unverified**. REQ-PDF-005's approved requirement status is not evidence that CS-01 requirements or implementation are complete.
- **Implementation hold:** unchanged. No code, schema, migration, template, or production behavior changes authorized.

### 8. G0 exit assessment and next action

**G0 remains PARTIAL.** The baseline inventory and requirement/contract/test source reconciliation are now recorded, but G0 is not being closed in this round. The remaining explicit G0 unknown is whether any of the eight contract families are embedded in source or adjacent design records; this must be classified as Unverified without turning G0 into route analysis. The evidence ledger now contains the baseline-bound tree, requirement, contract inventory, source candidates, and tests.

**Next authorized action (G0 only):** perform a final bounded cross-check of the eight CS-01 contract families against the exact baseline-bound candidate source/design records, recording for each family either a concrete source/contract pointer or Unverified. Do not reconstruct mutation routes, evaluate runtime behavior, or start G1 until the G0 exit checklist is explicitly passed.


---

## G0 — Final contract-source cross-check and exit decision (2026-12-01)

### 1. Final bounded cross-check

The eight CS-01 contract families were checked against:
- all 20 baseline-bound Dart source files under `lib/` (candidate sources in §4 above; remaining source files screened and blob-bound below);
- all architecture documents present in the complete baseline tree;
- the baseline README and project audit/handoff records;
- the approved product requirement file and all 9 baseline test files.

No source or design record in this bounded inventory supplies a separately versioned Command & History contract. The cross-document references below are architectural intent/roadmap references, not executable contracts:

| Baseline document | Blob SHA | Finding |
|---|---|---|
| `README.md` | `3c9b64acf3e9953e4d0fa7ec5a02790e48c4e514` | No Command & History contract |
| `docs/architecture/ADR-001-LICENSE-CENTER-AND-MONETIZATION.md` | `4bf3cd112abe0976d59217ce185380944d2da2f3` | “History” reference concerns customer/license redemption history, not document editing history |
| `docs/architecture/ADR-002-PERMANENT-RELEASE-CONTROL-AND-IN-APP-UPDATES.md` | `7343cb346377b30058b7a37e5d52c7c8098efb28` | No Command & History contract |
| `docs/architecture/PHASE-2_5_SCOPE_AND_EXIT_GATE.md` | `7145ade7cd0d7c22c4ce3590bf0f33d756f108f0` | Lists command/history among contracts to consolidate; does not define them |
| `docs/architecture/PHASE-2_ROADMAP_PROGRESS_AUDIT.md` | `97bf95cf1b88a28fbef06c2214145a348a54e0e3` | References command/history and mutation contracts as unfinished cross-engine architecture work |
| `docs/architecture/PHASE-3_EXECUTION_ROADMAP.md` | `53bedbf6406302a4fa174cde322acffeb730f389` | Lists command-based mutation, undo/redo, grouping and recovery as required future work; not a versioned contract |
| `docs/project/PROJECT_AUDIT_REGISTER.md` | `99a4e017a9b2815d9b02fb504287358cc532b834` | Records shared Command & History as an architecture area; no CS-01 executable contract |
| `docs/project/PROJECT_HANDOFF_AND_AUDIT_REGISTER.md` | `c8dac7b8f02bc9d721c1b43681588ab43c2e0d4e` | Carries architectural context/roadmap references; no versioned command/history contract |

The 11 non-candidate Dart files screened at the same baseline are also revision-bound:

| Path | Blob SHA |
|---|---|
| `lib/app/app_locale.dart` | `f2b059614708b52cf50fcf48a8f5677333b8bf68` |
| `lib/app/app_theme.dart` | `cec19345213ff42148d4dedaee0baf657a37e263` |
| `lib/app/exam_editor_app.dart` | `2d487d83ded880e8f77ffb92d171885e5f0ad48e` |
| `lib/features/editor/math_symbol_picker.dart` | `8c497d6ada084b97a12c49231e0fa29396b2f8e0` |
| `lib/features/editor/question_layout.dart` | `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` |
| `lib/features/editor/question_side_panels.dart` | `4e93b0e38e7b2c4551908800b5927d9cf81ab7f7` |
| `lib/features/editor/question_template_picker.dart` | `891b4b20fbca5de8e74844335e2255e0bed7a8d2` |
| `lib/features/editor/yemen_emblem.dart` | `7a4919c684447c1df0b518d7d4fd98668ffa752a` |
| `lib/main.dart` | `48243ff4b135e60e246602047866d19de860614a` |
| `lib/widgets/exam_grade_grid.dart` | `057fe8c511554326fb44ad7885405099eacad052` |
| `lib/widgets/exam_paper_template.dart` | `9c011945b39ed1af07630b5381fbae467386dd35` |

The 9 candidate files in §4 plus these 11 non-candidate files account for all **20** Dart files under `lib/` exactly once.

### 2. Evidence ledger completion

- **CH-G0-E11:** cross-document and full-source symbol cross-check, revision-bound to the baseline commit and the document/source blob SHAs above. Supports that roadmap references exist but no separate versioned CS-01 contract was found in the bounded tree. It does not prove runtime behavior or that a future contract cannot be embedded in implementation details.
- Evidence CH-G0-E06…E11 now covers the complete repository tree, product requirement, controlling contract-family register, candidate and screened source files, all tests, and adjacent design records.
- All nine test files were assertion-screened; none supplies Command & History acceptance coverage. No tests were executed.

### 3. G0 exit checklist

| G0 exit condition | Result | Evidence |
|---|---|---|
| Exact code baseline and complete repository inventory established | PASS | CH-G0-E06; authoritative commit and complete tree |
| Relevant source, contract, requirement, and test references tied to the exact baseline | PASS | CH-G0-E07…E11; all listed blob SHAs |
| Source/test gaps and unknowns explicitly classified Unverified (not silently Missing) | PASS | BLK-G0-01…04; requirement statuses unchanged |
| Evidence ledger, decision log, and blocker/unknown board complete for G0 scope | PASS | CH-G0-E06…E11; DEC-G0-02/03; BLK-G0-01…04 |
| No runtime/implementation behavior or acceptance pass claimed without execution evidence | PASS | Evidence limitations recorded; no tests executed |

**G0 disposition: CLOSED — BASELINE AND AUDIT CONTROL COMPLETE.** This closure means the bounded baseline/source/requirement/contract/test inventory and evidence controls are complete. It does not mean Command & History is specified, implemented, verified, or functionally audit-closed.

### 4. Status and authorization after G0

- G0: **CLOSED**.
- G1: **NOT STARTED**. No mutation-route reconstruction was performed in this round.
- CS01-L1-001…005, CS01-L2-001…005, CS01-L3-001…002: **Unverified** (unchanged).
- DEC-G0-02 baseline adoption and DEC-G0-03 requirement-path correction: recorded.
- BLK-G0-01…04 remain open/Unverified and are carried into later gates.
- Document Core technical status remains OPEN; Command & History implementation remains PHASE HOLD.
- No production implementation, refactoring, schema-v1 change, migration, template change, or API freeze is authorized.

**Next gate defined by the plan:** G1 mutation-route discovery may be scheduled as a separate audit round. This G0 closure record does not start G1 or authorize implementation.


---

## Authoritative session-control correction after G0 closure (2026-12-01)

This section is the **current controlling session board** and supersedes earlier in-document session snapshots that still say G0 is PARTIAL or name G0 reconciliation as the next action. Those earlier entries are retained as historical round records, not current status.

| Field | Current authoritative value |
|---|---|
| Current gate | **G0 CLOSED** |
| Current question | Is the next authorized audit gate G1, and under what limits? |
| Baseline | `ca6cf736925e4960113492889c98c0a2c6743a3f` |
| G0 exit | All five conditions PASS; evidence CH-G0-E06…E11 |
| G1 status | **NOT STARTED** |
| Next sequential gate | **G1 — Runtime and mutation-route discovery** |
| Next bounded action | Inventory and trace actual mutation routes from identified entry points, recording source path/symbol, caller, target, and evidenced hand-offs |
| Requirements | All CS01-L1/L2/L3 remain Unverified; no upgrade |
| Open blockers/unknowns | BLK-G0-01…04 carried forward; do not relabel or silently resolve |
| Implementation authority | PHASE HOLD; no production implementation/refactoring, schema-v1 change, migration, template change, or API freeze |

### G1 entry conditions and limits

G1 is the next gate in the plan's sequential gate table. G0 is closed, and no additional G0 prerequisite is stated before beginning G1 source discovery. G1 may therefore be opened as a **bounded audit-only round**.

G1 is limited to discovering and documenting current-state routes. It does not:
- approve or define the target Command & History architecture;
- resolve Core-dependent ownership or admission contracts while Document Core remains technically OPEN;
- infer that commands are the exclusive mutation path from incomplete route sampling;
- authorize production changes, prototypes that alter production behavior, schema changes, migrations, template changes, or API freezing;
- upgrade requirement statuses or claim tests passed.

For each route, record the plan-required fields: route ID/intent, entry point/caller, command type if present, mutation target/state owner, evidenced validation/admission hand-off, persistence call, history record, undo/redo behavior, error/rollback behavior, exact file/symbol, and inspected commit. Classify each route using the plan's five controlled labels. Mark uninspected or Core-dependent facts Unverified/Blocked rather than assuming them.

If a route cannot be interpreted without a missing Document Core technical decision, record the precise dependency and stop that interpretation; continue only with independent source discovery. Do not let G1 become G2 ownership design.

### Gate-transition rule

**Decision:** G1 is the next sequential gate, but it remains NOT STARTED until a distinct audit round is initiated. The previous G0 round is complete. At the start of G1, re-read this plan and the controlling register §6.1 and record the exact scope and baseline before inspecting routes.


---

## G1 — Runtime and mutation-route discovery, Round 1 (2026-12-01)

### 1. Session control

| Field | Round 1 result |
|---|---|
| Current gate | **G1 — PARTIAL / IN PROGRESS** |
| Bounded question | Which document mutation and lifecycle routes are directly visible in the baseline Dart source, and where do they hand off to persistence? |
| Inspected code baseline | `ca6cf736925e4960113492889c98c0a2c6743a3f` |
| Scope | All 20 `lib/**/*.dart` files in the complete baseline tree; focused line-level inspection of editor, management, tools, home, database, backup, and legacy-import sources |
| Evidence | CH-G1-E01…E11 |
| Requirements | CS01-L1-001…005, L2-001…005, L3-001…002 remain **Unverified** |
| Decisions | No target architecture or owner policy approved |
| Carried blockers | BLK-G0-01…04 remain open/Unverified |
| Implementation authority | PHASE HOLD unchanged |

### 2. Route inventory

All rows below are source-inspection findings, not executed runtime observations. The common inspected baseline is the commit above; blob SHAs are recorded in §3.

| Route ID | Intent / entry point | Current source path and hand-off | Classification | What remains unproven |
|---|---|---|---|---|
| CH-G1-R01 | Create a document: `ExamHomePage._create` | Constructs `ExamDocument`, calls `ExamDatabase.instance.save`, then opens `ExamEditorPage` | DIRECT_MUTATION_PATH_EVIDENCED | No command object or history record observed; runtime behavior not executed |
| CH-G1-R02 | Edit title/subject metadata: `TextEditingController` listeners and Save action | `_changed` marks dirty; focus loss invokes `_save`; manual Save also invokes `_save`; `_save` writes the complete `_document()` through `ExamDatabase.save` | DIRECT_MUTATION_PATH_EVIDENCED | Exact timing/race behavior and persistence failure recovery not executed |
| CH-G1-R03 | Add/edit a question: `ExamQuestionsPage.onAdd/onEdit` | Callback reaches `_add('question')` or `_edit`; editor returns `_QuestionEditResult`; logical questions are rebuilt/reflowed across pages; state is replaced and saved | DIRECT_MUTATION_PATH_EVIDENCED | No command/history entry observed; atomicity under runtime failure unverified |
| CH-G1-R04 | Delete a question: `ExamQuestionsPage.onDelete` | Callback filters the matching logical question group from every page, updates local state, then calls `_save` | DIRECT_MUTATION_PATH_EVIDENCED | No inverse/recovery/history path observed |
| CH-G1-R05 | Add a page: editor toolbar | `_addPage` appends an `ExamPage`, changes selected page, marks dirty, and saves | DIRECT_MUTATION_PATH_EVIDENCED | No command/history record observed |
| CH-G1-R06 | Delete current page: editor toolbar and confirmation dialog | `_deleteCurrentPage` removes the selected page, clamps selection, marks dirty, and saves | DIRECT_MUTATION_PATH_EVIDENCED | No command/history record or rollback path observed |
| CH-G1-R07 | Edit sheet settings / logo | Settings page returns an `ExamSheetSettings` value; editor replaces `_sheetSettings` and saves. Logo pick/remove callbacks also replace settings and save | DIRECT_MUTATION_PATH_EVIDENCED | Field-level preservation and failure recovery are not validated here; no history record observed |
| CH-G1-R08 | Import PDF: upload entry or editor menu | Embedded-project branch replaces document fields/pages; generic branch creates imported pages/background assets and inserts or replaces pages; both branches call `_save` | DIRECT_MUTATION_PATH_EVIDENCED | Import/save atomicity, asset cleanup on failure, and history semantics unverified |
| CH-G1-R09 | Restore backup: Settings → import | `BackupService.importBackup` decodes each document, restores assets, then calls `ExamDatabase.save` per document | DIRECT_MUTATION_PATH_EVIDENCED | No batch transaction or command/history hand-off is visible in inspected source; partial-import behavior not executed |
| CH-G1-R10 | Import legacy records: Home → legacy import | `LegacyImportService.pickAndImport` constructs converted documents and calls `ExamDatabase.save` per document | DIRECT_MUTATION_PATH_EVIDENCED | No batch transaction or command/history hand-off is visible in inspected source; partial-import behavior not executed |
| CH-G1-R11 | Delete a saved document | `ExamDatabase.delete(id)` exists, but no caller was found in the 20 baseline Dart files | NOT_FOUND_IN_INSPECTED_SCOPE | This is not proof that no other non-Dart/external caller exists; deletion route remains unverified |
| CH-G1-R12 | Insert tool output (math/chemistry/matrix/geometry/image capture) | `ExamToolsPage` maintains local tool state and returns `ExamToolResult`; no caller/reference to `ExamToolsPage` or `ExamToolResult` was found in the 20 baseline Dart files | NOT_FOUND_IN_INSPECTED_SCOPE | Document insertion integration and reachability remain unverified; do not treat local tool state as a document mutation route |

### 3. Source anchors and evidence ledger

| Evidence ID | Baseline source / symbol | Finding supported | Grade and limitation |
|---|---|---|---|
| CH-G1-E01 | Complete recursive tree at baseline commit; 20 Dart files under `lib/`, `truncated=false` | Bounded source universe used for the cross-file call-site screen | A for path inventory only |
| CH-G1-E02 | `exam_editor_page.dart` — `_changed`, `_saveMetadataOnBlur`, `_save`, `_document`; blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | Metadata dirty/save route and common database sink; save error is surfaced, with no source-level document rollback shown | B; static source inspection only |
| CH-G1-E03 | `exam_editor_page.dart` — `_add`, `_edit`, `_logicalQuestions`, `_manageQuestions`; `exam_management_pages.dart` — `ExamQuestionsPage`; blobs `f55f7d1c619ff615b962e69986304c176eeda1c8`, `fcd670e093640db457153a303d9e596bfcc621f0` | Question add/edit/delete callbacks, logical-group reconstruction, reflow, local-state replacement, save hand-off | B; no runtime/history proof |
| CH-G1-E04 | `exam_editor_page.dart` — `_addPage`, `_deleteCurrentPage`, `_editSheetSettings`, `_pickExamLogo`, `_restoreDefaultLogo`; blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | Page and sheet-setting mutation entry points | B; no runtime/history proof |
| CH-G1-E05 | `exam_editor_page.dart` — `_importPdf`, `_restoreEmbeddedProject`; blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | Embedded-project restore and generic PDF import routes, followed by document save | B; no failure-injection or runtime proof |
| CH-G1-E06 | `exam_home_page.dart` — `_create`, `_uploadFile`, `_open`, `_importLegacy`; blob `dd30d18e0a90a5b2e44562cde7631f0349cf51f6` | Document creation/opening and import entry points; creation writes directly to database before editor navigation | B; no runtime proof |
| CH-G1-E07 | `exam_database.dart` — `save`, `all`, `delete`; blob `e9eb91619ab7817757e94d1aa5e3c9672ec3082a` | Persistence API: `save` uses SQLite insert with `ConflictAlgorithm.replace`; delete API exists | B; transaction/behavioral properties not executed |
| CH-G1-E08 | `backup_service.dart` — `importBackup`; `settings_page.dart` — `_import`; blobs `304d595c89871e8f42ba301863e8a103be9b3a55`, `e7b9c8ad07aca7045b009dd5b84506fa5c0da209` | Backup restore entry and per-document database writes | B; no batch atomicity proof |
| CH-G1-E09 | `legacy_import_service.dart` — `pickAndImport`; blob `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9` | Legacy conversion and per-document database writes | B; no batch atomicity proof |
| CH-G1-E10 | `exam_tools_page.dart` — `ExamToolsPage`, `ExamToolResult`, `finishMath`, `finishChemistry`, `finishMatrix`, `finishGeometry`; blob `3e56fffaa25c04dedee59df732564ee8d45ac073` | Tool page produces results through Navigator; no caller found in the complete 20-file Dart screen | B for inspected source scope only |
| CH-G1-E11 | Cross-file keyword/reference screen of all 20 baseline Dart files | No `undo`, `redo`, command/history API, transaction/rollback symbol, `ExamToolsPage` caller, or `ExamDatabase.delete` caller identified in the inspected `lib/` Dart source | B for source text searched; cannot prove absence outside inspected scope or runtime |

### 4. Current-state findings (not target design)

1. In the inspected baseline Dart source, document mutations are performed through direct editor state updates and/or direct calls to `ExamDatabase.save`. No command object, command dispatcher, history stack, undo/redo operation, or history-entry creation was identified.
2. The observed common persistence sink is `ExamDatabase.save`; it performs an SQLite insert with conflict replacement. Creation, editor save, backup restore, and legacy import reach that sink through different callers.
3. The database exposes `delete(id)`, but the complete 20-file Dart screen found no caller.
4. `ExamToolsPage` is a local-state tool producer returning `ExamToolResult`; no document-editor integration call site was found in the inspected Dart source.
5. The source shows no explicit transaction spanning the per-document loops in backup or legacy import. This records the visible call structure only; it is not an executed partial-failure result.
6. `_save` reports a persistence exception to the UI; the inspected method does not restore the prior in-memory document snapshot. Runtime state after failure remains unverified.
7. These findings do not establish whether other generated/native/non-Dart paths exist, nor do they resolve the authoritative owner/admission contract of Document Core.

### 5. G1 status and next bounded action

**G1 remains PARTIAL / IN PROGRESS.** The first source-route pass has identified the primary editor, lifecycle, import, restore, and persistence call paths. It has not yet met the G1 exit condition: the remaining mutation-producing surfaces and their call sites must be reconciled against the full baseline source and relevant system boundaries, and each route must have a final disposition.

**Next bounded action:** inspect the remaining candidate mutation surfaces and call-site boundaries for any routes not covered above, then consolidate route coverage and explicitly list any uninspected or blocked families. Do not start G2 ownership design, infer command exclusivity, upgrade CS01 requirement statuses, or change production code.

**G1 exit condition remains:** all material route families are accounted for, or remaining route families are named blockers with a defined search boundary.


### 6. G1 Round 1 reachability clarification

A focused call-site count in the baseline `exam_editor_page.dart` found:
- `_add(` has one UI callback invocation: `_manageQuestions` supplies `onAdd: () => _add('question')`.
- `_setElements(` has one invocation, inside the non-question branch of `_add`.
- Therefore the non-question `_add(type)` / `_setElements` branch has no caller identified in the inspected editor call graph; it is **NOT_FOUND_IN_INSPECTED_SCOPE** as a reachable user route, not a confirmed working document insertion path.
- This is a static call-site finding only. It does not prove that the helper can never be invoked through reflection, tests, or code outside the inspected scope.

**Evidence CH-G1-E12:** baseline `exam_editor_page.dart` call-site screen at blob `f55f7d1c619ff615b962e69986304c176eeda1c8`, symbols `_add`, `_setElements`, and `_manageQuestions`. Grade B for the inspected call graph only.

This reachability item is carried into the next G1 reconciliation round; it does not change the G1 PARTIAL status or any CS01 requirement status.


---

## G1 — Round 2 route-surface reconciliation and gate exit (2026-12-01)

**Gate disposition: CLOSED — SOURCE-ROUTE INVENTORY COMPLETE WITHIN THE DECLARED BASELINE `lib/**/*.dart` SCOPE.** This supersedes the Round 1 PARTIAL status and the earlier “next action” wording. It closes route discovery only; it does not establish runtime correctness, command/history behavior, requirement compliance, or implementation approval.

### Baseline and inspected source

All findings below are tied to authoritative code baseline `ca6cf736925e4960113492889c98c0a2c6743a3f`. Round 2 re-opened the relevant source at that exact commit and checked supporting UI, model, layout, painter, settings, and lifecycle files:

- `lib/features/editor/exam_editor_page.dart` — blob `f55f7d1c619ff615b962e69986304c176eeda1c8`
- `lib/features/editor/exam_management_pages.dart` — blob `fcd670e093640db457153a303d9e596bfcc621f0`
- `lib/features/editor/question_layout.dart` — blob `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29`
- `lib/features/editor/question_side_panels.dart` — blob `4e93b0e38e7b2c4551908800b5927d9cf81ab7f7`
- `lib/features/editor/question_template_picker.dart` — blob `891b4b20fbca5de8e74844335e2255e0bed7a8d2`
- `lib/widgets/exam_paper_template.dart` — blob `9c011945b39ed1af07630b5381fbae467386dd35`
- `lib/models/exam_document.dart` — blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be`
- `lib/features/exams/exam_home_page.dart` — blob `dd30d18e0a90a5b2e44562cde7631f0349cf51f6`
- `lib/features/settings/settings_page.dart` — blob `e7b9c8ad07aca7045b009dd5b84506fa5c0da209`
- `lib/data/exam_database.dart` — blob `e9eb91619ab7817757e94d1aa5e3c9672ec3082a`
- `lib/data/backup_service.dart` — blob `304d595c89871e8f42ba301863e8a103be9b3a55`
- `lib/data/legacy_import_service.dart` — blob `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`

### Additional route-surface findings

| Evidence ID | Source / symbols | Finding | Limitation |
|---|---|---|---|
| CH-G1-E13 | `question_layout.dart`; `question_side_panels.dart` | Layout measurement, logical-question grouping/label derivation, and side-panel painting are helper/presentation paths; they do not commit document mutations | Static source inspection |
| CH-G1-E14 | `question_template_picker.dart`; `math_symbol_picker.dart`; `_QuestionEditorPage._insertQuestionTemplate/_insertMathSymbol` | Pickers return text/symbol values. They alter the question editor's local text controller only; document state changes only if the user saves and the parent `_edit` route applies the returned result | Subflows of CH-G1-R03, not independent document routes |
| CH-G1-E15 | `_QuestionEditorPage._save`; `ExamEditorPage._edit` | Question editor keeps draft text/style/side-label state locally and returns `_QuestionEditResult`; parent reconstructs logical questions, reflows pages, replaces editor state, and calls `_save`. Cancel returns no result and does not apply the draft | No runtime or failure-injection test |
| CH-G1-E16 | `ExamSheetSettingsPage.save`; `ExamEditorPage._editSheetSettings`; logo callbacks | Settings screen builds a returned `ExamSheetSettings` value; parent applies it and saves. Logo selection/removal is a separate callback that updates sheet settings and saves; selecting a logo also writes an app-owned file | Asset cleanup and persistence-failure behavior unverified |
| CH-G1-E17 | Editor canvas `GestureDetector`; page-tab `onTap` | The rendered element wrapper has no tap/drag mutation callbacks in the inspected source. Page-tab taps only change the selected page index. No direct canvas manipulation route is evidenced | Applies to the inspected baseline widget tree only |
| CH-G1-E18 | `ExamDocument`, `ExamPage`, `ExamElement`; `toMap/fromMap` | Document/page/element data are represented through final fields and serialization constructors; inspected model types expose no command, history, undo/redo, or document mutation API. Editor state changes construct replacement values/lists | Does not establish immutability of every nested runtime object or Core admission semantics |
| CH-G1-E19 | `ExamPaperTemplate`; `QuestionSidePanelsPainter`; `QuestionLayout` | Template rendering, canvas painting, and text measurement are output/presentation paths, not independent document mutation producers | Static source inspection |
| CH-G1-E20 | `_exportPdf`; `BackupService.exportBackup`; `SettingsPage` | PDF/print and backup export read current document/editor data to produce output; app locale/theme settings change application preferences, not the exam document. These are not document mutation routes | Output snapshot consistency and runtime behavior remain outside this gate |

### Route inventory reconciliation

- CH-G1-R01…R10 remain the evidenced direct document-write routes recorded in Round 1: create; metadata edit/save; question add/edit/delete; page add/delete; sheet settings/logo; PDF import; backup restore; and legacy import.
- CH-G1-R03 is now explicitly decomposed: template and math pickers are draft-only subflows; the document mutation occurs only after `_QuestionEditResult` is returned to `_edit` and the parent replaces/reflows `_pages`.
- CH-G1-R07 is now explicitly decomposed: sheet-settings fields are draft state returned to the editor; logo selection/removal callbacks update the editor's settings and persist independently.
- CH-G1-R08 includes file-system side effects: the generic PDF path stores the original PDF and rendered page-image assets before saving the imported page model; embedded-project restore writes restored assets and then saves the reconstructed document. Cleanup/compensation on failure is not established.
- CH-G1-R11 remains `NOT_FOUND_IN_INSPECTED_SCOPE`: `ExamDatabase.delete(id)` exists but no caller was found in the complete 20-file baseline `lib/` Dart source.
- CH-G1-R12 remains `NOT_FOUND_IN_INSPECTED_SCOPE`: `ExamToolsPage/ExamToolResult` has no caller/reference in that same source universe.
- The non-question branch of `_add(type)` and `_setElements` remain unreachable from an identified UI call site; the only observed `_add` UI invocation is `_add('question')`.
- No additional direct database write sink was identified. The observed document persistence callers remain editor `_save`, home-page `_create`, backup import, and legacy import; the shared sink remains `ExamDatabase.save`.
- The canvas element wrapper has no event callbacks that mutate its element. There is no evidenced drag/drop, resize, direct text-tap, or image-edit route in this baseline widget tree.

### G1 exit decision

The G1 exit conditions are met **within the declared baseline source boundary**:

1. The complete baseline tree established the 20-file `lib/` Dart source universe; Round 1 screened all files and Round 2 reconciled the remaining material editor/UI/model/presentation surfaces.
2. Every observed document mutation route has an entry point, caller, mutation target, and visible save/restore hand-off recorded in CH-G1-R01…R10.
3. Non-mutating and draft-only surfaces are explicitly classified rather than counted as document mutations.
4. Unconnected candidates are named and bounded: CH-G1-R11 (`ExamDatabase.delete` without a caller) and CH-G1-R12 (`ExamToolsPage` without a caller); helper reachability is separately recorded in CH-G1-E12.
5. Runtime behavior, error recovery, atomicity, command/history semantics, and non-Dart/native/plugin paths are not claimed or silently inferred.

**G1 status: CLOSED — ROUTE DISCOVERY ONLY.** The closure is limited to static source discovery at the authoritative baseline. It is not proof that all possible runtime/native/plugin entry points are absent.

### Requirements and authority status

- CS01-L1-001…005, CS01-L2-001…005, and CS01-L3-001…002 remain **Unverified**.
- No command object/dispatcher, history entry/stack, undo/redo implementation, or history-recording hand-off was identified in the inspected baseline `lib/` Dart source. This remains a scoped source finding, not a global absence claim.
- Document Core remains **OPEN**; Command & History implementation remains **PHASE HOLD** pending separate Core technical closure and owner acceptance.
- No production code, schema, migration, template, API, test, CI, device, PDF, or print change/validation was performed in this round.

**Next sequential gate:** G2 — L1 ownership and architecture. Its work must distinguish the current-state ownership evidenced by G1 from any proposed target ownership. Core-dependent admission/state-authority decisions remain provisional or blocked; G2 must not freeze a Core contract or authorize implementation.


---

## G2 — L1 ownership and architecture, Round 1 current-state map (2026-12-01)

**Gate status: G2 PARTIAL / IN PROGRESS.** This round records only ownership and state custody evidenced in the current baseline implementation. It does not approve a target architecture, decide mutation authority, freeze a contract, or resolve any Document Core-dependent boundary.

**Inspected revision:** authoritative baseline `ca6cf736925e4960113492889c98c0a2c6743a3f`; source paths and blob SHAs are listed in G1 Round 2. The current branch documentation head is not used as a substitute for the code baseline.

### 1. Current-state ownership map (observed, not target design)

| Responsibility / state | Current holder evidenced in source | Observed hand-off | What this does not establish |
|---|---|---|---|
| Live document working copy while editing | `_ExamEditorPageState`: title/subject controllers, `_pages`, `_sheetSettings`, `_examLanguage` | `_document()` assembles a new `ExamDocument`; `_save()` passes it to `ExamDatabase.save` | Whether this is the approved long-term authoritative state owner or whether Core admission is required |
| Question-edit draft | `_QuestionEditorPage` local controllers and style fields | Save returns `_QuestionEditResult`; parent `_edit` rebuilds/reflows and applies to editor state | No command lifecycle or history record is present in this hand-off |
| Sheet-settings draft | `ExamSheetSettingsPage` local form state | Save returns `ExamSheetSettings`; parent applies it and saves | No owner contract for settings mutation or history is defined |
| Document data representation | `ExamDocument`, `ExamPage`, `ExamElement`, `ExamSheetSettings` model/value types | `toMap/fromMap` serialization; editor/import producers construct replacement values | No Core admission, validation receipt, command API, or history behavior is exposed by these model types |
| Durable document storage | `ExamDatabase` singleton / SQLite database | `save` inserts with `ConflictAlgorithm.replace`; `all` reads; `delete` exists | No revision/CAS, command commit protocol, cross-operation transaction, or history persistence contract is evidenced |
| Home/list lifecycle state | `_ExamHomePageState` owns a loaded `_documents` list and loading/UI state | Create saves a new document before opening editor; open passes a loaded document to editor; reload reads DB | The list cache is not shown as the live edit-state owner |
| Backup restore producer | `BackupService.importBackup` | Decodes documents, restores file assets, calls `ExamDatabase.save` per document | No shared admission or command/history hand-off is evidenced |
| Legacy import producer | `LegacyImportService.pickAndImport` | Converts legacy records to `ExamDocument`, calls `ExamDatabase.save` per document | No shared admission or command/history hand-off is evidenced |
| PDF import / embedded restore | `ExamEditorPage` import methods | Writes original/rendered/restored files, builds page/document state, then saves through editor | No asset registry, transaction, or compensation contract is evidenced |
| Page placement / question reflow | Editor methods `_edit`, `_buildQuestionSegments`, page list state; `QuestionLayout` measures text | Rebuilt page lists replace `_pages`, then editor saves | No independent Page Flow owner/API is identified in this baseline source |
| Template and side-panel rendering | `ExamPaperTemplate`, `QuestionSidePanelsPainter` | Reads document/page/settings values to render the page | Presentation code is not the mutation owner |
| PDF/print output | `ExamEditorPage._exportPdf` and printing/share APIs | Captures the current editor page render and emits PDF/print output | Does not establish the approved output snapshot contract or persistence consistency |
| Application preferences | `AppLocale`, `AppTheme`, `SettingsPage` | Updates app-level language/theme state | Separate from the exam document's `examLanguage` and document content |

### 2. Current-state architecture observations

1. The editor is the only observed live editing working-copy holder for interactive question/page/sheet-setting changes. The input `widget.document` supplies initial identity/metadata and is used by `_document()` to preserve ID, creation time, and schema version.
2. Persistence is a distinct storage sink, not the interactive editing coordinator: editor save, document creation, backup restore, and legacy import reach `ExamDatabase.save` through different producers.
3. Direct writes from home creation and import/restore producers bypass the editor's `_save` method. Therefore, a command-only mutation policy is not evidenced in the current implementation; this is a current-state observation, not a decision about the required target policy.
4. No separate command coordinator, history owner, history entry, undo/redo transition, or command-to-Core hand-off was identified in the inspected baseline `lib/` Dart source.
5. No Core admission API or accepted-candidate receipt is visible in the inspected mutation routes. Document Core remains an unresolved external dependency for any target command lifecycle that requires admission.
6. Question reflow/page placement currently resides in editor code. The layout helper measures text and painter code renders side panels; no separate Page Flow service contract is evidenced in this baseline.
7. Asset file creation/restoration is distributed across editor/PDF import and backup services. No central asset registry or lifecycle API was identified in this source scope.
8. The database's `save` method exposes a single-document SQLite insert/replace call. The inspected API does not expose a revision token, compare-and-swap contract, accepted-candidate receipt, or command transaction boundary.

### 3. Architecture blockers and unresolved decisions

| ID | Blocker / decision | Impact on G2 | Required resolution |
|---|---|---|---|
| BLK-G2-01 | Document Core technical closure and admission/accepted-state contract remain OPEN | Cannot finalize the boundary between command coordination, candidate admission, and authoritative accepted state | Separate Core technical closure and owner acceptance; until then mark Core-dependent ownership provisional/blocked |
| BLK-G2-02 | Persistence revision/commit/failure contract not identified beyond the observed SQLite save/read/delete API | Cannot decide command commit point, stale-state protection, or history behavior across save/reopen | Persistence owner contract and explicit history-lifetime decision |
| BLK-G2-03 | No independent Page Flow owner/API is evidenced in the inspected baseline; reflow is currently embedded in editor code | Cannot assign target ownership of page reflow or define reversible page operations | Page Flow boundary/contract review; do not transfer ownership by assumption |
| BLK-G2-04 | Asset registry/staging/lifecycle contract is not evidenced in the inspected baseline | Cannot define asset-reference undo/redo, cleanup, or compensation responsibility | E6/asset-owner contract and integration review |
| BLK-G2-05 | Mutation authority, history lifetime, non-reversible operation policy, grouping, and redo-branch policy remain owner decisions | Prevents target command/history architecture closure | Record explicit owner decisions at their planned gates; do not infer from current direct-write paths |

**No decision is adopted in this round.** In particular, `DEC-CS-CH-002` (mutation authority) and `DEC-CS-001` (history lifetime) remain unresolved.

### 4. G2 status and next bounded action

**G2 remains PARTIAL / IN PROGRESS.** A current-state custody map is now evidenced, but target responsibility boundaries and authoritative-state policy cannot be closed while Core admission and Persistence commit semantics remain unresolved. The map intentionally distinguishes current implementation custody from target ownership.

**Next bounded action:** reconcile this current-state map against the existing Document Core, Persistence, Page Flow, E1–E7, and asset-owner audit records/contracts. Record each dependency as confirmed, provisional, or blocked with exact document/source references. Do not author a final command lifecycle, mutation-authority decision, Core API, or production implementation in this round.

**Requirements:** all CS01-L1/L2/L3 requirement statuses remain **Unverified**. G1 is closed for route discovery only; G2 is partial. Document Core remains OPEN and Command & History remains PHASE HOLD. No production, schema, migration, template, API-freeze, runtime, device, PDF, or print change/validation is authorized.


---

## G2 — L1 ownership and architecture, Round 2 cross-system contract reconciliation (2026-12-01)

**Gate status: G2 PARTIAL / IN PROGRESS.** This round reconciles the Round 1 current-state custody map against the existing owner decisions, Document Core design baselines, the four shared-system planning matrix, and E1–E7 ownership records. It does not create or freeze any contract, change owner-approved scope, or authorize implementation.

**Evidence boundary:** code custody remains tied to baseline `ca6cf736925e4960113492889c98c0a2c6743a3f` and the source evidence already recorded in G1 Round 2 / G2 Round 1. This round is a document/contract authority crosswalk; it is not a new runtime or source-execution pass.

### 1. Classification rules used in this round

- **CONFIRMED:** the responsibility split is explicitly owner-approved or established by an approved controlling decision. This confirms only the stated boundary, not implementation or an unapproved API.
- **PROVISIONAL:** the responsibility appears in a research/audit/planning definition or a draft contract, but the exact authority, interface, or owner approval is not complete.
- **BLOCKED:** a dependent decision cannot be finalized until a named prerequisite/owner contract or technical gate is resolved.

A single system may have a confirmed domain boundary while its integration contract remains provisional or blocked. The labels do not upgrade any CS-01 requirement status.

### 2. Cross-system ownership and dependency crosswalk

| Boundary / responsibility | Controlling evidence | Classification | G2 consequence |
|---|---|---|---|
| Document Core is the sole final ACCEPT/REJECT authority for a document candidate; producers cannot self-certify acceptance | `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md`, DC-ADM-001 §§1–5 | **CONFIRMED — principle only** | Command & History may coordinate an operation but cannot admit a candidate. Detailed admission API/receipt remains provisional; Core technical closure remains a blocker. |
| Core-owned Document identity, Page identity/membership/order, and document-wide graph integrity | `DOCUMENT_IDENTITY_AND_RELATIONSHIP_CONTRACT_PROPOSAL.md`, DIR-DC-001 §§1–4; `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, DC-PLAN-04 | **CONFIRMED — design baseline** | Do not make Command & History or Page Flow the owner/issuer of Document or Page identity. Physical schema and exact ID representation remain unapproved. |
| E7 owns Question/Part/Content Block identity, hierarchy, semantic membership/order and grade meaning | DIR-DC-001 §§2–5; Seven-Engine Register §15 and E7 approved product-decision records | **CONFIRMED — domain ownership** | History may record/replay E7-owned changes but must not invent question identity, grade semantics, or semantic order. Exact typed payload contract remains provisional. |
| E6 owns AssetId, asset metadata/bytes, registry, lifecycle, and normalized owner-to-asset references | DIR-DC-001 §§1–5; Seven-Engine Register §9; approved image lifecycle decision referenced by §9.0 | **CONFIRMED — target ownership** | Core validates references; it must not create a second asset registry. Command & History cannot own asset bytes or lifecycle. Production implementation remains path-based and is not evidence of the target lifecycle. |
| E1 owns page-space geometry, viewport transforms, camera, interaction routing, selection and generic visual transforms | Seven-Engine Register §4.1 | **PROVISIONAL** | Domain boundary is defined in the audit record, but E1 decomposition is not recorded as a final approved engine closure definition. Exact transform/placement payload and command hooks are not frozen. |
| E2 owns editable text source, text blocks/runs, direction, shaping, editing, typography, measurement and text output projection | Seven-Engine Register §5.1 and §5.8.6 | **PROVISIONAL — conceptual model partly approved** | TextBlock/TextRun concept and PoC acceptance requirements have scoped approval; exact schema, direction persistence, edit-command and measurement interfaces remain open. |
| E3 owns mathematical/matrix source, operations, validation, mathematical layout/measurement and renderer-facing semantics | Seven-Engine Register §6.1 and approved E3 scope | **CONFIRMED — domain scope** | Command & History consumes E3-defined operation semantics; it must not parse or own mathematical meaning. Exact node/payload/command contracts remain provisional. |
| E4 owns educational geometry semantics, construction/constraint/measurement/transformation and geometry-specific validation/rendering | Seven-Engine Register §7.1–7.2 | **CONFIRMED — functional ownership** | E1 owns generic canvas interaction; E4 owns geometry meaning/rules. Geometry command inverses must be supplied/defined by E4, not inferred by the coordinator. Cross-engine API remains provisional. |
| E5 owns chemistry authoring semantics and scientific validation within approved C1–C4/F1–F4 scope | Seven-Engine Register §8.0 and current E5 redesign/closure record | **CONFIRMED — current approved scope** | Chemistry validation stays domain-owned; advisory scientific warnings must not be reinterpreted as Core structural rejection. Exact payload/command adapter remains provisional. |
| E6 asset intake/validation/storage/resolution/deletion safeguards and reference lifecycle | Seven-Engine Register §9.0–9.1 and owner-approved lifecycle decision | **CONFIRMED — target lifecycle** | Any command involving media must coordinate with E6 and define compensation/reference integrity; no path-based shortcut may be elevated to AssetId semantics. |
| Command & History owns operation orchestration, command lifecycle, grouping/coalescing, undo/redo and replay semantics | `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, §2.1 and CH-PLAN-01/02 | **PROVISIONAL — planning definition** | REQ-PDF-005 establishes centralized Undo/Redo need, but mutation authority, exact command boundary, reversibility and history lifetime are not yet owner-decided. |
| Persistence owns durable document storage, database transaction/commit, revision, DB migration, backup/restore durability, recovery and storage integrity | Four-Systems Matrix §§2.1, 4; Core Matrix DC-PLAN-03/05 | **CONFIRMED — responsibility split; interface provisional** | Persistence cannot decide semantic admission. Revision/CAS, receipt verification and failure/reconciliation details must be jointly completed with Core; current `ExamDatabase.save` is raw replace semantics. |
| Page Flow owns page capacity, placement orchestration, pagination, overflow, semantic fragmentation and page-bound fragment mapping | Four-Systems Matrix §§2.1, 5; DIR-DC-001 §§2–4 | **PROVISIONAL** | Core owns Page identity/order; E7 owns semantic question order; E1 owns page-space interaction; Page Flow owns flow/pagination. Exact fragmentation and reflow contract remain open. |
| PDF & Print owns canonical output projection, preview/export/print rendering, page boxes and output fidelity | Four-Systems Matrix §§2.1, 6 | **PROVISIONAL — planning definition** | It consumes accepted state, Page Flow output and engine projections; it cannot become an alternate document authority or derive canonical output from viewport capture. Exact output contract remains open. |
| Core admission → Persistence commit of the exact admitted candidate | DC-ADM-001 §§2–6; Core Matrix DC-PLAN-03 | **BLOCKED — detailed integration contract** | Principle is confirmed, but receipt/API binding, revision handshake, transaction/CAS and failure reconciliation are not implementation-ready; Core remains OPEN, L1/L2 NOT MET. |
| Command & History → Core admission → Persistence durable commit | DC-ADM-001; Four-Systems Matrix §2.2; CH-PLAN-01 | **BLOCKED — dependent lifecycle** | Target direction is documented, not current behavior. Do not define a final command lifecycle or authorize code until Core/Persistence contract gates are resolved. |
| Command & History ↔ E1–E7 domain commands/inverses | Seven-Engine Register §§4–9, 15; CH-PLAN-02 | **PROVISIONAL** | Each engine retains semantic authority. Mutation-to-command coverage and inverse/compensation declarations are not yet complete. |
| Command & History ↔ E6 asset staging/retention/compensation | E6 §9; DIR-DC-001 §4; Four-Systems Matrix PERS-PLAN-03 | **BLOCKED — lifecycle protocol** | Asset identity ownership is confirmed, but cross-resource transaction, staging, promotion, rollback/compensation, orphan cleanup and retry protocol remain open. |
| Command & History ↔ Page Flow reflow/fragment mapping | Four-Systems Matrix PF-PLAN-03/04; DIR-DC-001 §§2–4 | **PROVISIONAL** | A logical command must not make Page Flow a semantic owner; preview/commit/cancel and fragment identity preservation need a stable contract. |
| PDF & Print snapshot consistency with Core/Persistence/Page Flow | Four-Systems Matrix OUT-PLAN-01/04 | **BLOCKED — upstream snapshots/layout** | Output must consume a known accepted revision and deterministic layout; those integrated contracts are not yet closed. |

### 3. Confirmed current-state versus target-state differences

The source evidence in G1/G2 Round 1 remains the current-state record:

1. The editor currently owns the live mutable working copy; it is not an approved target-state authority.
2. `ExamDatabase.save` is the observed persistence sink and uses SQLite replacement semantics; it does not currently expose the Core receipt/revision handshake described in the target design.
3. Backup restore and legacy import write directly to Persistence; no Core/Command & History hand-off is evidenced in the inspected baseline.
4. Page reflow is currently embedded in editor code; no independent Page Flow service/API is evidenced.
5. Asset file creation/restoration is distributed across editor/PDF import and backup code; the current representation is path-based, not the approved E6 AssetId lifecycle.
6. The generic `ExamDocument/ExamPage/ExamElement` model is not evidence that the approved Core/E7 semantic graph, typed owner payloads, or normalized asset references are implemented.
7. PDF output currently uses captured page images and fixed A4 pages; this does not satisfy or prove the target canonical output projection.

These are bounded static-source findings already tied to the G1 baseline. They must not be promoted into runtime claims.

### 4. G2 blocker/dependency board — reconciled

| ID | Dependency / unresolved matter | Classification | Required gate / evidence |
|---|---|---|---|
| BLK-G2-01 | Core detailed candidate/admission/accepted-state contract and technical closure | **BLOCKED** | Core L1/L2 technical gates; exact candidate binding, immutability, rejection/blocked outcomes and owner-validator coverage |
| BLK-G2-02 | Persistence revision, commit, receipt verification and failure/recovery contract | **BLOCKED** | Joint Core–Persistence contract; expected-revision/CAS, atomicity, indeterminate commit and recovery cases |
| BLK-G2-03 | Page Flow owner API, fragmentation/reflow and preview/commit boundary | **PROVISIONAL** | Page Flow L1 contract and E1/E7/Core identity/placement crosswalk |
| BLK-G2-04 | E6 asset stage/promote/reference/rollback/compensation protocol | **BLOCKED** | E6 lifecycle contract jointly reconciled with Persistence and Command & History |
| BLK-G2-05 | Mutation authority, command-only vs approved exceptions, history lifetime, grouping, redo branch and non-reversible operations | **PROVISIONAL / OWNER DECISION REQUIRED** | CS-01 G2/G3 owner decisions; no inference from current direct-write routes |
| BLK-G2-06 | E1/E2/E3/E4/E5/E7 command payload, validation and inverse declarations | **PROVISIONAL** | Owner-specific contract declarations; retain domain semantics and validation within each engine |
| BLK-G2-07 | PDF output snapshot/revision and Page Flow projection hand-off | **BLOCKED** | Stable Core accepted snapshot, Persistence revision and Page Flow layout/output projection contracts |

### 5. G2 requirement traceability and disposition

- CS01-L1-001 (responsibilities/non-responsibilities): **PARTIALLY DEFINED** by the ownership crosswalk; final command boundary remains provisional.
- CS01-L1-002 (command input/result/error/state transition): **BLOCKED / UNVERIFIED**; no approved command envelope or Core/Persistence hand-off contract exists.
- CS01-L1-003 (history-entry identity/order/grouping/document association): **UNVERIFIED**; no approved history model or lifetime policy.
- CS01-L1-004 (undo/redo semantics): requirement exists (REQ-PDF-005), but transition/inverse/replay behavior remains **UNVERIFIED**.
- CS01-L1-005 (atomicity/partial failure): **BLOCKED / UNVERIFIED** by Core admission, Persistence transaction, and E6 cross-resource lifecycle gaps.

**No CS-01 requirement status is upgraded.** The controlling Shared Systems Register remains authoritative for requirement status. This crosswalk is an architecture-gate assessment, not acceptance evidence.

### 6. G2 Round 2 exit assessment

**G2 remains PARTIAL / IN PROGRESS — NOT CLOSED.** The owner map is now reconciled across the available controlling records, and confirmed/provisional/blocked boundaries are explicit. The exit condition is not met because:
- the final command mutation boundary depends on Core's exact admission hand-off;
- command commit semantics depend on Persistence revision/transaction/recovery;
- asset-affecting operations lack the E6 cross-resource lifecycle protocol;
- history model, mutation-authority policy and engine inverse declarations remain unresolved.

**Next bounded action:** resolve only the remaining L1 ownership decisions that can change the command architecture: (a) mutation-authority policy, (b) history-entry ownership/lifetime and undo/redo responsibility, and (c) the command-to-Core-to-Persistence lifecycle boundary. Where Core/Persistence/E6 prerequisites are not ready, keep the relevant item blocked and prepare the owner decision questions without inventing interface fields.

**Hard constraints unchanged:** no production implementation/refactoring; no schema-v1 or persisted-format change; no template/coordinate change; no API freeze; no test/CI/device/PDF/print claims; Command & History remains PHASE HOLD pending separate Core technical closure and owner acceptance.


---

## G2 — L1 ownership and architecture, Round 3: mutation authority, history ownership/lifetime, and commit boundary (2026-12-01)

**Gate status: G2 PARTIAL / IN PROGRESS — NOT CLOSED.** This round turns the three remaining G2 questions into a bounded architecture model and decision log. It uses the approved ownership boundaries and the shared-system implementation-definition matrix. It does not silently convert proposed policy into owner approval, define API fields, freeze a contract, or authorize implementation.

**Evidence baseline:** repository `phase-2-engine-map`; current code-custody evidence remains tied to `ca6cf736925e4960113492889c98c0a2c6743a3f`. Controlling documents inspected: `PHASE-2_SHARED_SYSTEMS_FUNCTIONAL_AUDIT_REGISTER.md` (CS-01 requirements and G1 source findings), `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` (CH-PLAN-01…03, PERS-PLAN-01), and `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001 §§1–7).

### 1. What is already settled by controlling evidence

1. Command & History owns shared mutation orchestration, command lifecycle, grouping/coalescing, undo/redo and replay semantics. It does not own Core admission, database commit/revision, engine semantics, E6 asset lifecycle, Page Flow policy or output rendering. (Four-Systems Matrix §2.1; Command & History execution-plan §2.1.)
2. The intended high-level direction is producer/operation → Command & History coordination → Document Core admission → Persistence commit of the exact accepted candidate. (DC-ADM-001 §§1–4; Four-Systems Matrix §2.2.)
3. Core alone issues the final accept/reject decision. E1–E7 retain domain validation. Persistence owns durable transaction, concurrency, recovery and storage integrity. Command & History is separate from admission and persistence. (DC-ADM-001 §§1–5.)
4. CH-PLAN-01 requires canonical mutations to be represented as explicit operations/commands and disallows editor/import/restore routes silently mutating persisted canonical state outside the shared lifecycle. The exact command envelope, operation-ID issuer, candidate binding, idempotency and conflict response remain open. (Four-Systems Matrix §3, CH-PLAN-01.)
5. CH-PLAN-02 assigns history semantics/grouping to Command & History and domain-aware inverse transformations to E1–E7. In-memory versus durable history, retention, coalescing windows, merge rules, restart behavior and partial-failure policy are explicitly unresolved. (Four-Systems Matrix §3, CH-PLAN-02.)
6. Current-source evidence is not the target architecture: editor-held mutable state and direct database writes by editor/import/restore are documented source findings, not approved target authority.

### 2. Proposed G2 architecture model — recommendations, not owner decisions

The following model is the narrowest coherent interpretation of the approved boundaries. Items explicitly marked **PROPOSED / OWNER DECISION REQUIRED** must not be represented as approved contracts.

#### 2.1 Mutation authority

**Proposed recommendation DEC-CH-G2-01:** require Command & History coordination for every mutation that changes canonical persisted document state, regardless of producer (editor, new-document creation, import, restore, or engine operation). Import/restore may use system-originated commands; they do not gain a direct-write bypass. E1–E7 continue to own domain semantics and inverse transformations. Core admission and Persistence commit remain separate mandatory stages.

**Non-canonical exclusions:** transient UI/presentation state that does not alter the canonical document (viewport/camera, active tool, selection, and uncommitted preview) is not a document command/history entry. Read-only inspection and output projection are not mutations. Database/schema migration is not classified as a user command here; its owner path remains governed by the separate Core/Persistence migration contracts and is not resolved by this audit.

**Status:** PROPOSED / OWNER DECISION REQUIRED. The target matrix strongly supports a unified canonical-mutation lifecycle, but a formal command-only policy and the complete list of system-level exceptions have not been separately owner-approved. Do not infer the policy from current direct-write code.

#### 2.2 History-entry ownership and lifetime

**Settled responsibility split:** Command & History owns logical history-entry identity, per-document ordering, grouping, undo/redo cursor/branch semantics and history lifecycle. Each domain engine supplies the semantics needed to reverse/replay its own operation; Command & History must not synthesize domain inverses by diffing arbitrary state. Core admits the candidate produced by undo/redo; Persistence commits it.

**Proposed recommendation DEC-CH-G2-02:** use an in-memory history per open-document session as the initial L1 policy. Record only successfully committed canonical mutations. Saving does not clear the current session's undo/redo history. Closing a document or ending the process discards that session history; reopening starts a new history. If multiple documents remain open in one process, each retains a separate history while open. A new committed operation after undo invalidates the abandoned redo branch. Durable/persisted history and crash replay are not assumed; they require a separate approved scope decision and must not be inferred from L3 aspirations.

**Status:** RESPONSIBILITY OWNER CONFIRMED; retention/lifetime policy PROPOSED / OWNER DECISION REQUIRED. This recommendation is a minimum-scope proposal, not a frozen history contract.

#### 2.3 Command → Core → Persistence boundary

**Proposed architecture sequence (conceptual, no API fields):**

1. A producer expresses an operation intent. A transient preview may update non-canonical presentation state only.
2. Command & History establishes the logical operation boundary and coordinates the relevant engine-owned transformation. It does not take over engine validation.
3. E1–E7 perform their applicable domain validation and supply domain-owned inverse/replay semantics where supported.
4. The resulting exact candidate is submitted to Document Core. Core coordinates applicable owner validators and issues the only final accept/reject decision.
5. Persistence verifies that the exact admitted candidate/decision binding is the candidate being committed, then owns the durable transaction and revision result.
6. Only after durable commit is confirmed does the system publish the new accepted state and make the corresponding history entry available. The history entry must refer to the committed logical operation, not an uncommitted preview.
7. Undo/redo creates a new candidate through domain-owned inverse/replay semantics and repeats the same Core admission and Persistence commit boundary. History position changes only when the corresponding transition is confirmed.

**Failure invariants proposed for G3:** Core rejection produces no durable commit and no committed history entry; a definite Persistence failure produces no published accepted-state transition and no history movement; an indeterminate commit outcome must be reconciled against Persistence's durable revision/receipt before retry or history movement. E6 asset-affecting operations remain blocked until staging/promotion/compensation is defined. These are required outcomes to specify, not proof that current implementation provides them.

**Status:** high-level owner direction CONFIRMED; exact lifecycle contract PROVISIONAL; commit/history publication and indeterminate-outcome behavior BLOCKED by Core/Persistence contracts and, for media, E6 lifecycle.

### 3. G2 L1 requirement traceability after Round 3

| Requirement | Architecture-level result | Classification / status | Remaining dependency |
|---|---|---|---|
| CS01-L1-001 — responsibilities and mutation ownership | Owner/non-owner boundaries are mapped. Canonical command-only policy and system exceptions are stated as a decision proposal. | PARTIALLY DEFINED; policy PROVISIONAL | Owner disposition DEC-CH-G2-01 |
| CS01-L1-002 — command input/result/error/state transition | Conceptual lifecycle and actor boundaries are defined; no field-level command/result/error contract is authored. | PROVISIONAL / BLOCKED for detailed contract | Core admission receipt; Persistence revision/commit and conflict semantics; G3 |
| CS01-L1-003 — history identity/order/grouping/document association | Command & History ownership and conceptual per-document history model are defined; retention is proposed, not approved. | PARTIALLY DEFINED; lifetime PROVISIONAL | Owner disposition DEC-CH-G2-02; operation identity linkage remains jointly dependent on CH/Core |
| CS01-L1-004 — undo/redo and unavailable-operation semantics | Responsibility split is defined: CH owns transitions; engines own inverse/replay semantics; Core/Persistence gate resulting candidate. | RESPONSIBILITY CONFIRMED; transition rules deferred to G3 | Engine inverse declarations; stale/missing asset behavior; G3 transition/failure model |
| CS01-L1-005 — atomicity and partial failure | Required boundary and failure invariants are identified, but no cross-system atomicity is established. | BLOCKED | Core/Persistence commit protocol; E6 compensation for asset operations; G3 failure contract |

**No CS-01 requirement status is upgraded in the controlling register.** The table is a G2 traceability assessment only.

### 4. Decision and blocker log

| ID | Question | Current disposition | Impact if unresolved | Owner / next gate |
|---|---|---|---|---|
| DEC-CH-G2-01 | Must every canonical persisted mutation pass through Command & History? Which system-level exceptions exist? | Proposed command-required policy; owner decision pending | Changes route coverage, import/restore treatment and L1/L2 command scope | Project owner; G2 |
| DEC-CH-G2-02 | What is history lifetime and durability? | Proposed in-memory per-open-document-session policy; owner decision pending | Changes L1 scope, Persistence coupling, restart/recovery and resource requirements | Project owner; G2 |
| DEC-CH-G2-03 | When does a command become history-visible relative to Core admission and Persistence commit? | Proposed after confirmed durable commit; detailed reconciliation blocked | Changes atomicity, failure handling, undo correctness and retry semantics | Command & History + Core + Persistence owners; G3, blocked by Core/Persistence |
| BLK-CH-G2-01 | Exact candidate/admission binding and immutable accepted-state result | Blocked | Cannot finalize command result or commit lifecycle | Document Core; Core technical gate |
| BLK-CH-G2-02 | Persistence commit/revision/receipt and indeterminate failure recovery | Blocked | Cannot prove exact candidate durability or safely move history state | Persistence with Core; contract gate |
| BLK-CH-G2-03 | E6 asset stage/promote/compensate across document commit and undo/redo | Blocked for asset-affecting commands | Cannot promise atomic media/document undo or restore | E6 + Persistence + Command & History |
| BLK-CH-G2-04 | Engine-owned inverse/replay declarations for E1–E7 | Provisional; engine-by-engine | Cannot claim full reversible mutation coverage | E1–E7 owners; G3/G4 |

### 5. G2 Round 3 exit assessment

**G2 remains PARTIAL / IN PROGRESS — NOT CLOSED.** The architecture-level owner split and target sequence are traceable. The mutation-authority and history-lifetime recommendations are now explicit decision records rather than silent assumptions. They are not owner-approved. CS01-L1-002 and CS01-L1-005 remain architecture-blocked by Core/Persistence; asset operations add the E6 blocker. The G2 exit rule requires all five L1 items to have traceable definitions or explicit blockers and no duplicate/ownerless responsibility. This round narrows the remaining issues but does not claim that owner policy decisions or the technical dependencies have been resolved.

**Next bounded action:** complete the G2 owner-decision disposition for DEC-CH-G2-01 and DEC-CH-G2-02 using the project's existing approved requirements/decision records; do not invent exceptions or durable-history scope. In parallel, retain the conceptual command→Core→Persistence sequence as a provisional boundary and prepare G3 questions only where they do not require Core/Persistence API assumptions. Do not enter G3 until G2 exit conditions are evidenced.

**Hard constraints unchanged:** no production implementation/refactoring; no schema-v1 or persisted-format change; no template/coordinate change; no API freeze; no runtime/CI/device/PDF/print validation claims; Document Core remains OPEN (L1/L2 NOT MET); Command & History remains PHASE HOLD.


---

## G2 — Round 4: owner-decision reconciliation and gate disposition (2026-12-01)

**Gate result: G2 PARTIAL / IN PROGRESS — NOT CLOSED. G3 has not started.**

### 1. Evidence reconciliation

This round checked the unresolved G2 owner decisions against the controlling architecture records rather than treating the proposed Round 3 recommendations as approved.

| Evidence ID | Controlling evidence | What it establishes | What it does not establish |
|---|---|---|---|
| EV-CS01-002 | `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, §3, CH-PLAN-01 | Target behavior requires canonical mutations to be explicit operations/commands and prohibits editor/import/restore bypasses from the shared lifecycle. | It does not close the separate owner decision register's choice between command-only and command-preferred with approved exceptions; it leaves envelope/identity/binding details open. |
| EV-CS01-003 | Same matrix, §3, CH-PLAN-02; execution plan §7, DEC-CS-001 | Command & History owns history semantics; E1–E7 own domain inverses/replay. | In-memory versus durable history, retention, restart behavior, coalescing and resource limits are explicitly unresolved. |
| EV-CS01-004 | `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md`, DC-ADM-001 §§1–7 | Producers (including create, editor, import and restore) submit candidates; Core alone admits/rejects; Persistence commits only the exact admitted candidate; Command & History remains a separate owner. | It does not itself require every producer to dispatch through Command & History, nor define history lifetime. |
| EV-CS01-005 | `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md`, §7, DEC-CS-001 and DEC-CS-CH-002 | The project decision register explicitly assigns history lifetime to the project owner and mutation authority to the project owner with architecture owners; candidate options are not pre-approved. | No recorded approval selecting either option was found in the controlling records inspected. |
| EV-CS01-006 | `PHASE-2_DOCUMENT_CORE_OWNER_DECISION_BRIEF.md`, §§3–5 | The Core/CH/Persistence responsibility split is explicit; command dispatch/history are outside Core. | It does not approve a command-only policy or a particular history retention model. |

**Reconciliation finding:** CH-PLAN-01 is a strong normative target requirement for a unified command lifecycle, but the explicit decision register still marks the command-only versus command-preferred policy as owner-decision-required. These statements are not silently collapsed: the target must prevent untracked canonical mutation bypasses, while the precise policy and any system-level exceptions remain awaiting owner disposition. Similarly, CH-PLAN-02 confirms history responsibility but not the lifetime/durability choice.

### 2. DEC-CH-G2-01 — Mutation authority

**Disposition: UNRESOLVED — OWNER DECISION REQUIRED.**

- Evidence-backed minimum: no producer may self-certify Core acceptance; every candidate-producing route must reach Core; Command & History owns its distinct orchestration/history responsibilities.
- Strong target direction: canonical changes must be represented in an explicit shared operation lifecycle; editor/import/restore must not silently bypass it.
- Still unresolved: whether Command & History is the exclusive route for every canonical mutation, or whether narrowly defined system workflows may use a separately governed command-preferred route; the exact exceptions and their owners.
- Do not treat schema/database migration, read-only output, or transient presentation state as approved bypasses for document mutation. Their ownership and classification must remain with the relevant Core/Persistence or presentation contracts.
- **No policy approval is inferred from the word “required” in CH-PLAN-01**, because the plan's decision register expressly leaves DEC-CS-CH-002 open.

### 3. DEC-CH-G2-02 — History lifetime and durability

**Disposition: UNRESOLVED — OWNER DECISION REQUIRED.**

- Confirmed: Command & History owns logical history-entry identity/order/grouping and undo/redo lifecycle; E1–E7 own domain-specific inverse/replay semantics; Core admits the resulting candidate; Persistence commits accepted state.
- Unresolved: session-only versus persisted history; behavior after save, close/reopen, process termination and document switching; retention/resource limits; whether crash replay is in scope.
- The Round 3 in-memory per-open-document-session model remains a proposal only. It is not a selected L1 policy.
- No durable journal, crash replay or history schema is authorized or implied.

### 4. DEC-CH-G2-03 — Commit/history publication boundary

**Disposition: PROVISIONAL CONCEPTUAL DIRECTION; DETAILED CONTRACT BLOCKED.**

DC-ADM-001 requires Persistence to commit only the exact Core-admitted candidate and separates admission from durable commit. This supports a safe conceptual ordering in which history must not report an accepted committed mutation before Persistence confirms durable success. However, commit receipts/revisions, indeterminate outcomes, history cursor movement and cross-resource compensation remain unresolved. No API fields or receipt types are defined here.

### 5. G2 L1 exit cross-check

| Requirement | Round 4 disposition | G2 exit evidence |
|---|---|---|
| CS01-L1-001 | Responsibility boundaries traceable; mutation exclusivity/exceptions await owner decision | PARTIAL + explicit decision blocker DEC-CH-G2-01 |
| CS01-L1-002 | Conceptual command → Core admission → Persistence commit route traceable; command/result/error/revision contract not defined | BLOCKED by Core/Persistence detailed contracts |
| CS01-L1-003 | History owner and responsibility traceable; lifetime/durability unresolved | PARTIAL + explicit decision blocker DEC-CH-G2-02 |
| CS01-L1-004 | Responsibility split traceable; state transitions, inverse availability and failure outcomes deferred | PARTIAL / dependent on engine inverse declarations and G3 |
| CS01-L1-005 | Atomicity boundary and failure domains identified; no cross-system atomicity contract | BLOCKED by Core/Persistence and E6 compensation |

**Gate judgment:** The responsibility map has no known duplicate or ownerless owner boundary in the reviewed scope. Nevertheless, the two owner decisions affect mutation-route coverage, L1 history behavior and the implementation plan. Therefore G2 cannot be declared complete and G3 cannot begin until DEC-CH-G2-01 and DEC-CH-G2-02 receive explicit owner disposition. The remaining technical contract gaps stay as named blockers and must not be filled with invented interfaces.

### 6. Exact owner disposition required

To resolve the two decisions, the project owner must explicitly choose or revise:

- **DEC-CH-G2-01:** command-only for every canonical persisted document mutation (with only explicitly named non-document/presentation and separately governed Core/Persistence migration work outside that route), OR command-preferred with a written, bounded list of approved system exceptions. No unnamed exception is permitted.
- **DEC-CH-G2-02:** session-only history, persisted history, or another explicitly scoped model; additionally specify the minimum required behavior across save, document close/reopen, process termination and document switching. Resource limits can remain a later bounded decision if they do not alter L1 scope.

Until those dispositions are recorded, the Round 3 recommendations remain proposals and the gate remains PARTIAL.

### 7. Round 4 conclusion and next action

Round 4 has completed the evidence reconciliation and established that the two policy decisions are genuinely absent from the approved record set inspected. The next action is the project owner's explicit disposition of DEC-CH-G2-01 and DEC-CH-G2-02. Once recorded, update the decision log and reassess G2 exit; do not automatically enter G3 merely because the responsibility map is complete.

**Unchanged controls:** no production changes; no schema-v1 or persisted-format changes; no migration; no template/coordinate changes; no API freeze; no test/CI/build/APK/device/PDF/print validation claims. Document Core remains OPEN (L1/L2 NOT MET); Command & History remains PHASE HOLD.


---

## G2 — Round 5: explicit owner approval of DEC-CH-G2-01 and DEC-CH-G2-02 (2026-12-01)

**Owner disposition: BOTH DECISIONS APPROVED, with the exact qualifications below.** The project owner explicitly approved DEC-CH-G2-02 as proposed and DEC-CH-G2-01 after adopting the clarified wording recorded here. This approval supersedes the Round 4 status “OWNER DECISION REQUIRED” for these two policy choices; it does not close G2 or authorize G3.

### DEC-CH-G2-01 — Canonical mutation route

**Status: OWNER-APPROVED POLICY.** Every change to the document's canonical persisted state must pass through the governed mutation path coordinated by Command & History. No editor, creation, import, restore, or engine producer may silently mutate canonical document state outside that path.

This route requirement is distinct from Undo eligibility: not every governed internal operation must become a user-visible Undo step. Whether an operation is represented in Undo/Redo is controlled by an explicit, bounded policy in the relevant contract. Internal/corrective operations may be excluded from Undo only when their classification, rationale, scope and ownership are explicitly specified; this is not permission for unnamed bypasses of the governed mutation path. Transient presentation/UI state, read-only work and output projections are not canonical document mutations. Schema/database migration remains subject to separate Core/Persistence migration governance and is not an informal producer exception.

### DEC-CH-G2-02 — History lifetime and durability

**Status: OWNER-APPROVED L1 POLICY.** Maintain an independent in-memory Undo/Redo history for each open document/session. Saving the document does not clear that session's history. Closing the document ends and discards that history. Reopening the document starts a new history; prior-session Undo/Redo is not required. L1 does not require persisted history or restoration of the Undo/Redo stack after application/process restart.

This policy does not weaken document durability: saved document data must remain available after close/reopen, and unsaved-data protection/recovery remains governed by Document Core and Persistence contracts. History resource limits and detailed grouping/coalescing rules remain separate bounded contract work unless already settled elsewhere.

### Consequences and gate status

- Round 3 proposals are now resolved only to the extent specified above; no broader exception or durable-history scope is approved.
- DEC-CH-G2-03 remains provisional; commit receipts/revisions, indeterminate outcomes, history cursor movement and E6 cross-resource compensation remain technically blocked.
- G2 remains **PARTIAL / IN PROGRESS — NOT CLOSED**. Reassess all G2 exit criteria; do not infer closure from owner approval alone. CS01-L1-002 and CS01-L1-005 remain blocked by Core/Persistence detailed contracts and E6 compensation; CS01-L1-004 still requires transition/inverse/failure evidence. No automatic G3 entry.
- No production implementation/refactoring, schema-v1 or persisted-format change, migration, template/coordinate change, API freeze, CI/build/APK/device/PDF/print validation is authorized by these policy approvals.

**Next bounded action:** update the L1 traceability and decision dependencies to reflect the two approved policies, then continue only the remaining G2 technical evidence and exit checks. Keep Command & History implementation on PHASE HOLD until its stated prerequisites and separate owner acceptance are met.


---

## G2 — Round 6: history model reconciliation and formal G2 exit review (2026-12-01)

**Question:** After owner approval of DEC-CH-G2-01/02, are the G2 L1 ownership/architecture outputs sufficiently defined or explicitly blocked to satisfy the G2 exit rule?

### 1. Controlling decisions synchronized

- **DEC-CH-G2-01 — OWNER-APPROVED:** every canonical persisted document-state mutation must pass through the governed Command & History mutation path. Undo eligibility is separate; internal/corrective operations may be excluded from user-visible Undo only under an explicit bounded classification, rationale, scope and owner. No unnamed mutation bypass is approved.
- **DEC-CH-G2-02 — OWNER-APPROVED:** in-memory Undo/Redo history is independent per open document/session; save does not clear it; close discards it; reopen starts a new history. L1 does not require persisted history or stack restoration after process restart. Saved-document durability and unsaved-data recovery remain separate Core/Persistence obligations.
- The approved choices resolve the owner-policy blockers formerly recorded under DEC-CS-001 and DEC-CS-CH-002. They do not approve a command envelope, Core API, Persistence receipt, schema, migration, implementation or runtime behavior.

### 2. Minimum L1 history model — architecture definition, not API/schema

The approved lifetime policy is now translated into the minimum conceptual model needed for CS01-L1-003. These are logical invariants, not field names or a frozen data structure:

1. **History scope:** one independent history scope for each open document session. Its association must distinguish the stable document identity from that particular open-session lifetime.
2. **Entry identity:** each accepted history entry has a unique logical identity within its history scope; identity is not inferred from array position or displayed text.
3. **Ordering:** entries have a deterministic total order within their scope. Undo/Redo operates against that order, not against editor widget order or page/layout order.
4. **Document association:** an entry belongs to exactly one document/session history scope. Switching between still-open documents must not merge their histories.
5. **Logical grouping:** entries that represent one logical user operation belong to one identifiable group/boundary. The exact grouping/coalescing rules, merge windows and compound-command policy remain deferred to G4; this definition does not decide them.
6. **Applied/undone boundary:** the history model must distinguish the applied portion from the undone portion. Exact cursor representation and redo-branch behavior remain open under DEC-CS-CH-005 and the G3/G4 contract work.
7. **Domain reversibility:** Command & History owns orchestration and history ordering; E1–E7 provide domain-aware inverse/replay semantics. The coordinator must not synthesize domain inverses from presentation state or generic snapshots without owner contract.
8. **Commit safety:** history must not report a mutation as successfully committed before the Core-admitted candidate's durable commit is confirmed. Exact receipt/revision binding, indeterminate-commit reconciliation and cursor transition remain blocked under DEC-CH-G2-03 / BLK-CH-G2-01/02.

### 3. G2 L1 exit cross-check

| Requirement | G2 disposition after Round 6 | Remaining work / gate |
|---|---|---|
| CS01-L1-001 — responsibility and mutation ownership | **DEFINED AT G2 ARCHITECTURE LEVEL.** Owner boundaries and the mandatory governed canonical-mutation route are traceable; DEC-CH-G2-01 approved. | Technical route conformance is not yet proven; later contract/acceptance evidence. |
| CS01-L1-002 — command input/result/error/state transition | **EXPLICITLY BLOCKED.** The conceptual producer → Command & History → Core admission → Persistence commit route is defined, but exact input/result/error/state references cannot be finalized without Core exact-candidate admission and Persistence receipt/revision/recovery contracts. | G3; Core/Persistence joint contract owners. |
| CS01-L1-003 — history identity/order/grouping/document association | **DEFINED AT MINIMUM G2 ARCHITECTURE LEVEL.** Per-open-document-session scope, entry identity, deterministic order, document/session association and logical group boundary are defined above; DEC-CH-G2-02 approved. | Detailed grouping/coalescing, cursor/redo-branch and resource policy in G4; exact representation remains unfrozen. |
| CS01-L1-004 — undo/redo and unavailable-operation semantics | **EXPLICITLY BLOCKED FOR DETAILED SEMANTICS.** Command & History owns orchestration; E1–E7 own domain inverse/replay. Exact transitions, unavailable-operation behavior and failure/cursor outcomes are not invented. | G3/G4 with engine inverse declarations and Core/Persistence outcome contracts. |
| CS01-L1-005 — atomicity and partial-failure behavior | **EXPLICITLY BLOCKED.** Core admission, Persistence durable commit/indeterminate recovery and E6 cross-resource asset compensation are named, with accountable owners and required evidence. | G3/G5 joint Core–Persistence–E6–Command & History contracts. |

**Requirement-status discipline:** these are G2 architecture dispositions, not runtime acceptance. The CS01 requirement statuses remain Unverified/Partial/Blocked as recorded in the controlling audit register; none is upgraded to Verified by owner approval or this conceptual model.

### 4. Formal G2 gate judgment

The G2 gate definition requires: (a) responsibility/state-authority/command-lifecycle/history-model outputs, and (b) all five L1 requirements to have traceable definitions or explicit blockers. Round 6 now supplies the minimum history model and records explicit owner/gate/resolution evidence for the remaining contract-dependent L1 items. The owner-policy blockers that prevented the Round 4 exit review are resolved.

**G2 disposition: CLOSED — L1 OWNERSHIP AND ARCHITECTURE GATE ONLY.** This is not Command & History functional audit closure, not verification of the five requirements, not Core technical closure, and not implementation authorization. The nine-condition overall audit closure remains a later G6 decision.

**Next gate:** G3 — L1 contract and failure semantics. G3 may begin with technology-neutral contract definition, but must remain explicitly blocked wherever exact Core admission, Persistence commit/revision/recovery or E6 compensation semantics are prerequisites. Do not invent interface fields, freeze APIs or claim a complete G3 exit while those contracts remain open.

**Hard constraints:** Command & History implementation remains PHASE HOLD pending separate Core technical closure and owner acceptance. No production changes, schema-v1/persisted-format changes, migration, template/coordinate changes, API freeze, test/CI/build/APK/device/PDF/print validation are authorized.


---

## G3 — Round 1: technology-neutral command/result/error contract skeleton (2026-12-01)

**Gate:** G3 PARTIAL / IN PROGRESS. **Question:** What minimum command lifecycle and result semantics can be defined from approved boundaries without inventing Core/Persistence API fields?

**Controlling evidence inspected:**
- `PHASE-2_COMMAND_HISTORY_AUDIT_EXECUTION_PLAN.md` §5 G3 procedure and §6 requirement-to-gate matrix.
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §§2.1–2.2 and CH-PLAN-01/02/03.
- `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md`, DC-ADM-001 §§1–3.
- `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` §§4–10, DAC-DC-001 v0.1, approved as an engineering baseline for continued design only.
- `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, DC-PLAN-02/03.

### 1. Contract boundary

The command contract must describe coordination and history, not absorb the responsibilities of other owners:

- **Command & History:** receives the operation intent, coordinates preconditions/preview/commit/cancel, maintains command lifecycle and logical history, and reports the outcome without claiming admission or durable storage authority.
- **Producer / domain owner (E1–E7):** supplies operation intent, domain-specific candidate transformation, validation and safe inverse/replay semantics. It does not directly persist canonical state.
- **Document Core:** alone issues the final ACCEPTED or REJECTED admission decision for the exact immutable/safely isolated candidate. An operational BLOCKED evaluation is not an admission decision and has no commit-eligible receipt, per the DAC-DC-001 design baseline.
- **Persistence:** verifies the exact admitted candidate and owns durable commit, revision, concurrency and recovery. Admission and commit are distinct outcomes.
- **E6:** retains asset identity/lifecycle and staging/compensation authority. A document command cannot claim cross-resource atomicity without E6/Persistence evidence.

### 2. Technology-neutral command lifecycle

The following stages are conceptual and do not define enum names, method signatures, serialized fields or API shape:

1. **Intent received:** identify the logical operation, its producer/domain owner and target document context. A request is not yet a document mutation.
2. **Preconditions evaluated:** the responsible owner checks operation-specific preconditions. A failed precondition terminates before candidate admission; no canonical document mutation or successful history entry is produced.
3. **Candidate prepared:** the owner constructs a stable candidate snapshot or deterministic transformation. Preview remains transient; cancel produces no canonical mutation.
4. **Core admission requested:** Command & History coordinates submission of the exact candidate. Core returns its authoritative ACCEPTED/REJECTED decision, or an operational BLOCKED result when a final decision cannot be made. Only ACCEPTED is eligible for Persistence.
5. **Persistence commit requested:** the exact admitted candidate and expected base revision are submitted to Persistence. Persistence's commit result is distinct from Core admission.
6. **Outcome reconciled:** only a confirmed durable commit may be reported as successfully committed. Rejection, blocked evaluation, conflict or confirmed storage failure must not be represented as success. An indeterminate commit must be reconciled before retry or history movement.
7. **History publication / cursor update:** the history model is updated consistently with the reconciled operation outcome. The safety direction that history must not claim successful commit before durable confirmation is retained; exact receipt/revision binding, publication atomicity and cursor behavior remain provisional under DEC-CH-G2-03 until Core/Persistence owners complete the contract.

### 3. Conceptual input and result obligations (no field freeze)

| Contract area | Minimum semantic obligation | Owner / status |
|---|---|---|
| Operation identity and type | Distinguish one logical operation and its operation family; stable identity/issuer details remain open | Command & History; open design |
| Target context | Identify target document and relevant open-session/history scope; expected persisted base revision is required for updates under the Core/Persistence design baseline | Command & History coordinates; Core/Persistence contract dependency |
| Intent and provenance | Explain what is requested, who produced it and why; import/restore/system-originated operations remain distinguishable | Producer + Command & History; conceptual |
| Candidate | Stable isolated candidate or deterministic owner transformation; mutable editor state cannot be treated as an admitted candidate | Producer/Core boundary; DC-ADM-001 |
| Preconditions | Owner-defined checks before admission; domain meaning stays with E1–E7 | Domain owner; details per operation |
| Admission outcome | ACCEPTED / REJECTED / operational BLOCKED; only ACCEPTED is commit-eligible | Core; DAC-DC-001 design baseline |
| Commit outcome | COMMITTED, or a defined non-commit/conflict/failure/indeterminate outcome; exact result contract remains joint Core/Persistence work | Persistence; DAC-DC-001 proposal |
| Command result | Must distinguish prepared, rejected/blocked, committed, failed and unresolved/indeterminate situations without conflating admission and commit | Command & History; conceptual only |
| History effect | No successful history publication before confirmed commit; exact cursor and recovery semantics remain open | Command & History + Core/Persistence |

### 4. Deterministic failure disposition matrix — first-pass contract obligations

| Failure point | Document/candidate expectation | History expectation | User/system result and recovery | Authority / limitation |
|---|---|---|---|---|
| Preconditions fail before candidate | No canonical mutation submitted | No successful entry | Return operation/precondition failure; correct input and submit a new attempt | Producer/domain owner; straightforward boundary |
| Candidate preparation fails | No admitted candidate; no persistence call | No successful entry | Report preparation failure; preserve current canonical state | Producer/domain owner; partial external side effects not yet covered |
| Core returns REJECTED | Candidate is not commit-eligible; no persistence commit | No successful entry | Return structured rejection; caller must revise candidate and obtain a new admission | Core; DC-ADM-001 |
| Core returns BLOCKED | No admission receipt and no commit | No successful entry | Report operationally blocked; retry only after missing/errored validation context is resolved | Core; DAC-DC-001 design baseline |
| Persistence rejects receipt/candidate or reports revision conflict | Candidate is not committed as accepted | No successful entry/cursor advance | Reconcile mismatch; for stale revision, reload/rebase and create a new candidate requiring new admission | Persistence/Core; detailed contract remains open |
| Persistence confirms storage failure/rollback | No durable accepted mutation | No successful entry/cursor advance | Report commit failure; retry only under Persistence's safe retry/idempotency rules | Persistence; rollback guarantee must be evidenced |
| Persistence reports COMMIT_INDETERMINATE | Durable outcome is unknown; do not assume commit or rollback | Do not advance history or issue a blind retry | Reconcile the same operation against durable state before deciding outcome | Persistence; critical blocker BLK-CH-G2-02 |
| Undo/Redo candidate is rejected, blocked or not committed | Retain the pre-operation canonical state, subject to proof that no side effect escaped | Do not move the applied/undone boundary on an uncommitted operation | Return the failure reason; re-evaluate against current state before retry | Command & History + Core/Persistence + domain owner; inverse semantics remain open |
| History publication fails after document commit | Document may already be durably changed; do not pretend both sides rolled back | History/document consistency is unresolved | Must enter a recoverable/reconcilable state; no safe recovery design is approved yet | Command & History + Persistence; blocker retained, no invented compensation |
| Compound operation fails part-way | No blanket atomicity claim | Group/cursor outcome cannot be assumed | Requires explicit atomic/compensating/partial policy and per-owner outcomes | Project owner + Core/Persistence/E6/engine owners; DEC-CS-CH-004 open |
| Referenced asset unavailable during undo/redo | No silent dangling-reference mutation | No successful history movement until outcome is reconciled | Resolve/relink/compensate or report unavailable according to E6 policy | E6 + Command & History; cross-resource protocol blocked |

### 5. Decisions and blockers retained

- **DEC-CH-G2-03 remains PROVISIONAL:** the high-level safe ordering is supported, but the precise publication boundary, commit receipt/revision binding, indeterminate outcomes and history cursor semantics are not approved as a detailed contract.
- **DEC-CS-CH-003:** non-reversible operation policy (exclude/compensate/barrier) remains OPEN.
- **DEC-CS-CH-004:** compound-command failure policy remains OPEN; no atomicity claim across document and assets.
- **DEC-CS-CH-005:** new command after undo / redo-branch disposition remains OPEN.
- **DEC-CS-CH-006:** history depth/memory limits remain OPEN for G4.
- **DEC-CS-CH-008:** stale-state/concurrency policy remains with Command & History + Core/Persistence; the Core/Persistence design baseline requires conflict rather than silent overwrite, but the command-level retry/rebase workflow is not frozen.
- **BLK-CH-G2-01:** exact Core candidate/admission receipt binding and immutable accepted-state result.
- **BLK-CH-G2-02:** Persistence revision/commit/receipt and indeterminate failure reconciliation.
- **BLK-CH-G2-03:** E6 asset stage/promote/compensate across document commit and undo/redo.
- **BLK-CH-G2-04:** engine-owned inverse/replay declarations for E1–E7.

### 6. G3 Round 1 disposition

**G3 remains PARTIAL / IN PROGRESS.** A technology-neutral lifecycle, minimum semantic input/result obligations and first-pass failure matrix are now traceable. This is not a versioned/frozen contract and does not complete CS01-L1-002 or CS01-L1-005. The most critical unknown is the history/document consistency outcome if durable commit succeeds but history publication fails, which cannot be resolved without a safe Core/Persistence receipt/reconciliation boundary and a Command & History recovery design.

**Next bounded action:** reconcile the command lifecycle's exact success/failure transitions with the Core admission result model and Persistence commit outcome model, marking every element as binding, proposal or blocked. Do not invent a new Core/Persistence interface; do not close G3 until every failure case has an unambiguous document/history/recovery disposition or an accountable blocker accepted by the relevant owners.

**Hard constraints unchanged:** no production implementation/refactoring, schema-v1/persisted-format change, migration, template/coordinate change, API freeze, tests/CI/build/APK/device/PDF/print validation or claims.


---

## G3 — Round 2: Core admission × Persistence outcome reconciliation (2026-12-01)

**Round question:** for each admission/commit outcome pair, what can Command & History safely claim about the canonical document, history entry/cursor, user result and retry/recovery?

**Evidence baseline:** branch `phase-2-engine-map`; DAC-DC-001 v0.1 at blob `8962271faa5eb7332de4594c0f71b22a98dba146`; this is an owner-approved engineering design baseline, not a frozen API or implementation proof. Core admission decision DC-ADM-001 remains the authority boundary. No production route or runtime behavior was re-verified in this round.

### 1. Governing interpretation

- Core outcomes `ACCEPTED / REJECTED / BLOCKED` and Persistence outcomes `COMMITTED / ADMISSION_RECEIPT_INVALID / CANDIDATE_MISMATCH / REVISION_CONFLICT / STORAGE_FAILURE / COMMIT_INDETERMINATE` are proposal-level semantic categories from DAC-DC-001 v0.1. They are used here to reason about the contract, not asserted as implemented enum values or final APIs.
- Core admission is not persistence. An ACCEPTED candidate is not yet a saved document.
- Only Persistence's confirmed `COMMITTED` result establishes durable commit of the exact admitted candidate. History must not advance merely because Core returned ACCEPTED or a commit was requested.
- `REJECTED` and `BLOCKED` prohibit persistence. Calling Persistence after either is a protocol violation, not an alternate recovery path.
- The approved session-history policy remains: one in-memory history per open document session; save does not clear it; close discards it; reopen starts a new history. No persisted history is required by L1.
- All rows below describe required/target semantics. Where DAC-DC-001 does not define a safe mechanism, the row is explicitly BLOCKED rather than completed by assumption.

### 2. Outcome reconciliation matrix

| Core admission | Persistence outcome / condition | Canonical document state | Command result | History entry / cursor | Retry, recovery and user-visible disposition | Accountable owner / evidence state |
|---|---|---|---|---|---|---|
| ACCEPTED | COMMITTED | Exact admitted candidate is durably committed at the resulting revision | Success only after commit confirmation | Publish exactly one logical operation entry and advance the applicable cursor only after confirmed commit | Report saved. Retain session history. A later edit is a new candidate/admission. | Persistence proves commit/revision; Command & History publishes history. DAC design binding; implementation unverified. |
| ACCEPTED | ADMISSION_RECEIPT_INVALID | No accepted write; canonical state unchanged under the proposal's fail-closed rule | Failed, not successful | No entry; cursor unchanged | Do not retry the same receipt blindly. Re-establish a valid Core admission for the exact candidate; if receipt/context is suspect, obtain a new candidate attempt. Surface integrity/protocol error, not a domain rejection. | Core owns receipt issuance; Persistence owns verification; CH owns result. Proposed category; exact diagnostics/retry protocol open. |
| ACCEPTED | CANDIDATE_MISMATCH | No candidate may be committed under the old admission; canonical state unchanged for this attempted write | Failed / stale candidate | No entry; cursor unchanged | Discard the mutated candidate snapshot; create a new candidate identity/snapshot and re-admit. Never reuse the old receipt after content changes. | Producer/CH must preserve snapshot; Core receipt binds it; Persistence verifies. Principle binding; concrete fingerprint mechanism open. |
| ACCEPTED | REVISION_CONFLICT | A newer persisted revision exists; attempted candidate is not committed and must not overwrite it | Conflict, not generic storage failure | No entry; cursor unchanged; existing history cannot be silently rebased | Reload current canonical revision, reconcile the user's intended operation against it, create a new candidate and obtain new Core admission. No automatic replay/rebase is authorized by this matrix. | Persistence owns CAS/revision; CH coordinates conflict result; Core re-admits. Proposed rule; revision model/rebase policy open. |
| ACCEPTED | STORAGE_FAILURE with rollback confirmed | Attempted write is not durable; prior canonical revision remains authoritative | Failed | No entry; cursor unchanged | Retry is permitted only after Persistence establishes rollback and the candidate/base revision/receipt are still valid; otherwise refresh/re-admit. Do not convert an unconfirmed failure into this row. | Persistence owns transaction/rollback proof; CH owns history gating. DAC proposed category; retry idempotency and receipts open. |
| ACCEPTED | COMMIT_INDETERMINATE | Unknown: commit may or may not have become durable | Pending/indeterminate; never report success or definite failure yet | Do not publish entry or advance cursor while unresolved; preserve enough session context to reconcile | Block further conflicting mutations/retries for this operation until Persistence reconciles by exact candidate identity/fingerprint and durable revision. If committed, complete the corresponding history publication; if not committed, resume a safe retry/re-admission path. The exact reconciliation protocol is NOT DEFINED, so this remains a critical blocker. | Persistence owns durable outcome reconciliation; CH owns command/history consistency; Core supplies candidate binding. Explicitly blocked; no mechanism approved. |
| REJECTED | Persistence must not be called | Canonical state unchanged by this command | Rejected with Core's definitive validation issues | No entry; cursor unchanged | Show actionable validation result; correct candidate and submit a new admission attempt. No persistence retry. | Core owns rejection; producer/CH reports it. DAC proposed semantics; no implementation proof. |
| BLOCKED | Persistence must not be called | Canonical state unchanged by this command | Blocked / unable to decide, distinct from rejection | No entry; cursor unchanged | Resolve missing validator, policy, context or operational dependency; then re-evaluate. Do not tell the user the document is invalid and do not bypass the blocker. | Core coordinates admission; validator owners resolve their failures. DAC proposed semantics; exact operational retry policy open. |
| Any non-ACCEPTED outcome | Persistence nevertheless reports a write/commit | State is inconsistent with the admission authority contract; treat as a critical integrity incident | Protocol failure; normal command success is forbidden | Do not publish a normal history entry or cursor transition | Stop subsequent writes for the affected document/session; preserve evidence and reconcile canonical storage with Core/Persistence owners. No automatic repair or compensating write is authorized. | Persistence write boundary and Core admission enforcement; contract violation, not a supported flow. |
| ACCEPTED + COMMITTED | History publication/cursor update subsequently fails | Canonical document is already durably changed; history is stale/incomplete | Commit succeeded but command lifecycle is not fully reconciled; must not report a clean all-round success | Entry/cursor publication failed or is unknown; do not invent rollback or fabricate an entry | Critical split-brain condition. Preserve operation/candidate/commit evidence and block conflicting history-sensitive actions pending an owner-defined recovery protocol. Whether replaying publication is safe, and how to avoid duplicate entries, is unresolved. | CH owns history publication; Persistence owns commit evidence; Core owns admission. No atomic outbox/journal/replay/compensation contract found; BLOCKED. |
| ACCEPTED | Candidate changes after admission but before persistence | The admitted snapshot remains the only eligible candidate; changed content is not eligible | Stale/invalidated candidate | No entry; cursor unchanged | New candidate identity and new admission are required. Persistence must compare exact snapshot, not trust an earlier validation. | Producer/CH snapshot isolation; Core receipt; Persistence commit-time verification. Principle binding; concrete enforcement unverified. |

### 3. Undo/Redo overlay

Undo and Redo are commands, not local cursor-only operations. Their inverse/replay payload semantics remain owned by the relevant E1–E7 domain owner; Command & History coordinates the operation.

| Undo/Redo condition | Canonical state | History cursor | Required disposition |
|---|---|---|---|
| Inverse/replay candidate rejected or blocked by Core | Unchanged | Unchanged | Preserve the original history position; report rejection or blocker. |
| Core accepts inverse/replay; Persistence confirms COMMITTED | New inverse/replay state is durable | Move cursor only after commit confirmation | Report success; record the resulting operation/revision linkage under the eventual G4 history model. |
| Persistence reports receipt/candidate mismatch, revision conflict, or confirmed rollback | Unchanged by this attempt | Unchanged | Do not move cursor; require corrected/re-admitted candidate or conflict reconciliation. |
| Persistence returns COMMIT_INDETERMINATE | Unknown until reconciled | Frozen pending reconciliation | Do not retry or move cursor blindly. Persistence protocol is a blocker. |
| Inverse/replay needs unavailable assets or domain state | Depends on owner-preflight/commit boundary; not safely inferable | Unchanged unless a complete committed operation is proven | E6/engine owners must define availability and compensation; no partial-success semantics approved. |
| A compound inverse/replay partially changes durable state | Potentially partial/unknown | No safe cursor transition defined | DEC-CS-CH-004 remains OPEN; require cross-owner atomicity/compensation contract. |

### 4. Critical findings and blockers

1. **BLK-CH-G3-01 — Indeterminate commit reconciliation:** DAC-DC-001 says reconcile before retry but does not define the authoritative lookup key, proof of committed/non-committed state, retry idempotency, timeout boundary, or recovery after process interruption. Owner: Persistence with Core and CH.
2. **BLK-CH-G3-02 — Commit/history publication split:** no approved atomic publication, durable outbox, replay journal, or deduplication/recovery protocol was found for a durable commit followed by history-publication failure. Owner: CH + Persistence; project-owner policy may be required.
3. **BLK-CH-G3-03 — Candidate/receipt exact binding:** design principles require exact snapshot binding, but concrete immutable snapshot/fingerprint/revision representation and commit-time enforcement are not frozen or verified. Owner: Core + Persistence + producer/CH.
4. **BLK-CH-G3-04 — E6 and compound-operation side effects:** asset stage/promote/compensation and partial compound Undo/Redo outcomes are not resolved by the Core×Persistence table. Owner: E6 + Persistence + affected engines + CH.
5. **BLK-CH-G3-05 — Retry/rebase/idempotency policy:** safe retry after confirmed rollback, revision conflict rebase, and duplicate suppression are not fully specified. Owner: Persistence + CH + Core.

### 5. Requirement and gate impact

- CS01-L1-002: PARTIAL design semantics only; command result and state outcomes are more explicit, but the versioned executable contract and exact identity/receipt/revision fields remain open.
- CS01-L1-004: PARTIAL design semantics only; Core/commit gating for Undo/Redo is defined at a high level, while inverse/replay and unavailable-resource outcomes remain blocked.
- CS01-L1-005: BLOCKED; confirmed rollback, indeterminate commit and post-commit history-publication failure do not yet have a complete safe protocol.
- CS01-L2-003: BLOCKED pending Core/Persistence/E6 integration contracts.
- No requirement is promoted to Present/Verified. No implementation, test, CI, device, PDF or print evidence is added.

**G3 disposition:** PARTIAL / IN PROGRESS. Round 2 reconciles the outcome semantics that can be derived from DAC-DC-001 v0.1 and identifies the unresolved integrity protocols. G3 is NOT CLOSED.

**Next bounded action:** inspect the existing Core/Persistence evidence and ownership records for any already-approved mechanism addressing BLK-CH-G3-01 and BLK-CH-G3-02; if none exists, preserve both as explicit upstream blockers and proceed only with contract questions that do not depend on inventing a recovery protocol.

**Change boundary:** documentation-only analysis. No source code, schema, API, migration, template, test, CI/build/APK, database, runtime/device, PDF or print action was performed or authorized.


### G3 Round 2 — evidence follow-up: upstream mechanism check (2026-12-01)

The bounded follow-up requested above is complete. Existing Core/Persistence records were inspected; no already-approved resolution for BLK-CH-G3-01 or BLK-CH-G3-02 was found.

**Evidence inspected (revision-bound):**
- `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md`, DAC-DC-001 v0.1, blob `8962271faa5eb7332de4594c0f71b22a98dba146`, §§9.1–9.4 and DAC-22…DAC-24: defines `COMMIT_INDETERMINATE` and requires reconciliation before retry, but does not define a reconciliation protocol; it separates Core admission from Persistence commit.
- `PHASE-2_DOCUMENT_CORE_ROUND_3_CLOSURE_EVIDENCE_MATRIX.md`, reviewed baseline `bae56a0b785018246c1f8cf7398288bfe63d3f42`, blob `7e6b943775db592a9b1ba61f1599e97fa93b520f`, §§4–5 and 8: source inventory finds direct raw-save producer routes, no visible Core receipt/revision gate, and no integrated E6/Persistence compensation/recovery evidence. It explicitly records no test/runtime execution.
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, blob `8a07cae281b5f74b1951717bd7ba3d11400a37e0`, §4 PERS-PLAN-01…04: receipt/API shape, revision/CAS strategy, idempotent retry, revision journal, cross-resource transaction, restore retry and recovery remain OPEN.
- `lib/data/exam_database.dart`, blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`, `save(ExamDocument)`: generic SQLite insert uses `ConflictAlgorithm.replace`; the inspected method exposes no Core receipt or expected-revision comparison.
- `lib/data/backup_service.dart`, blob `304d595c89871e8f42ba301863e8a103be9b3a55`: restore saves the decoded document after asset-file handling; the source does not establish a joint transaction/recovery protocol.

**Adjudication:**
1. BLK-CH-G3-01 is CONFIRMED AS AN UNRESOLVED DESIGN/EVIDENCE BLOCKER. The proposal states the need to reconcile but provides no authoritative outcome query, commit identity/read-back proof, idempotency key, retry boundary or interrupted-process recovery semantics.
2. BLK-CH-G3-02 is CONFIRMED AS AN UNRESOLVED INTEGRATION BLOCKER. The inspected records do not define an atomic link between durable Persistence commit and in-memory session-history publication, nor a durable outbox/journal, replay/deduplication, or approved compensation protocol.
3. Existing source findings reinforce that these are target-contract gaps, not merely untested implementation details. The current raw-save path cannot be cited as evidence that the target receipt-gated flow exists.
4. The source inspection is bounded to the cited artifacts and reviewed baseline. It is not a repository-wide current-source re-audit, and it does not establish runtime behavior.

**No gate/status upgrade:** G3 remains PARTIAL / IN PROGRESS. CS01-L1-005 and CS01-L2-003 remain BLOCKED; Document Core remains OPEN (L1/L2 NOT MET); Persistence remains OPEN; Command & History implementation remains PHASE HOLD. No new owner decision is inferred.

**Next bounded action:** define the minimum owner questions/evidence response needed to unblock BLK-CH-G3-01 and BLK-CH-G3-02, without choosing a protocol on behalf of Persistence, Core, or the project owner. Keep G3 open until those owners supply a contract or explicitly accept a bounded alternative.

**Change boundary:** documentation/evidence review only; no code, schema, API, migration, test execution, CI/build/APK, database, runtime/device, PDF or print work.


### G3 — Round 3 preparation: minimum owner questions and evidence package (2026-12-01)

This section records the owner-facing questions and evidence package prepared for BLK-CH-G3-01 and BLK-CH-G3-02. The requests were subsequently tracked as four separate GitHub Issues (#17–#20; see the G3 Round 3 follow-up below). Issue creation does not establish owner notification, response, assignment, approval or commitment.

#### A. BLK-CH-G3-01 — COMMIT_INDETERMINATE reconciliation

**Persistence owner must answer:**
1. What is the authoritative durable lookup key after a timeout/crash: operation identity, candidate identity, fingerprint, document identity, expected base revision, or a defined combination?
2. What exact event is the commit linearization/durability point, and which outcomes can Persistence prove as COMMITTED, NOT COMMITTED, or still INDETERMINATE?
3. How does a caller query/reconcile the outcome after process interruption without issuing a second write?
4. Is retrying the same operation idempotent? Define behavior for same operation/same candidate, same operation/different candidate, new operation/same candidate, and a later revision already committed.
5. What happens if the first commit succeeded but a later writer advanced the document before reconciliation?
6. What durable evidence/read-back proves that the exact Core-admitted snapshot—not merely the same document ID—was committed?

**Document Core owner must answer:**
1. Which immutable candidate identity/fingerprint/revision claims are guaranteed by the admission receipt?
2. Does a receipt remain usable for reconciliation/retry of the same exact operation, and what invalidates it?
3. How does Core distinguish a repeated delivery of the same candidate from a new admission attempt?

**Command & History owner must answer:**
1. Which operation/correlation identity remains stable across transport retry and process-level reconciliation?
2. What command lifecycle state is exposed while commit outcome is unresolved?
3. What is the permitted behavior for further mutations and history cursor movement while the outcome is indeterminate?
4. Given the approved session-only history policy, what is the user-visible result if process restart destroys the old session history before reconciliation completes?

**Required evidence package:** versioned Persistence/Core/CH contract; exact state-transition table; idempotency and duplicate-delivery cases; injected timeout/crash cases before write, during write, after durable commit but before acknowledgement, and during read-back; exact candidate/revision evidence; no duplicate commit; no false success; no blind retry. No test execution is authorized by this request-preparation step.

#### B. BLK-CH-G3-02 — durable commit followed by History publication failure

**Command & History owner must answer:**
1. What operations constitute history publication, and which can fail after Persistence has confirmed COMMITTED?
2. Can a history entry be fully prepared before commit without making it visible or advancing the cursor? If yes, define preparation, invalidation and publication semantics; if not, explain the required alternative.
3. How is duplicate publication prevented if the caller retries publication after an ambiguous result?
4. What is the explicit session state after commit succeeds but publication fails: usable, blocked, invalidated, or requiring controlled close/reopen?
5. Which subsequent operations are prohibited until reconciliation, and how are already-pending/unsaved operations protected?

**Persistence owner must answer:**
1. What durable commit receipt/result is available to CH for linking the history entry to the exact committed candidate and resulting revision?
2. Can the exact committed revision be read back unambiguously after CH publication failure?
3. Does Persistence provide any event/outbox/journal facility relevant to this boundary, or is that explicitly outside its contract?

**Project owner must decide (after technical options are evidenced):**
1. Is invalidating/ending the current in-memory history session an acceptable recovery outcome after a confirmed commit but unrecoverable history-publication failure?
2. If session invalidation is proposed, how must the application protect/report any other uncommitted work in that session?
3. What user-visible distinction is required between “document committed” and “undo history unavailable/reinitialized”?

**Required evidence package:** failure taxonomy and transition table; proof of exact committed revision; deterministic publication/deduplication or explicit session-recovery rule; failure-injection cases for allocation/publication failure, interruption after commit, repeated recovery attempt and subsequent Undo/Redo; proof that no false undo/redo target or duplicate history entry is produced. No mechanism is selected here.

#### C. Gate control

- These are architecture/owner questions, not proposals to implement an outbox, transaction, journal, session reset or compensation.
- Persistence owns durable commit/reconciliation; Core owns admission receipt semantics; CH owns command/history lifecycle; project owner decides product/session policy where required.
- Answers must be revision-bound, identify the accountable owner, distinguish binding contract from recommendation, and state what evidence remains unexecuted.
- The request content is prepared and tracked in Issues #17–#20; no external message was sent and no owner response is recorded. G3 cannot close until both critical blockers have a technically coherent, owner-accepted disposition and the remaining L1 contract outcomes are resolved or explicitly blocked.

---

### G3 Round 3 follow-up — owner clarification Issues created (2026-12-01)

The four owner-facing clarification requests prepared above have now been created as separate OPEN GitHub Issues, following explicit project-owner authorization in the conversation. They are review-ready records; this does not mean that owners have been contacted, have responded, or have accepted any proposal.

| Issue | Responsibility boundary | Status |
|---|---|---|
| [#17 — Persistence: COMMIT_INDETERMINATE reconciliation](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/17) | Durable lookup/reconciliation, commit durability point, idempotency, exact committed revision proof | OPEN; unassigned |
| [#18 — Document Core: admission receipt and exact-candidate binding](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/18) | Immutable candidate identity/fingerprint/revision claims and receipt validity/duplicate semantics | OPEN; unassigned |
| [#19 — Command & History: unresolved-command lifecycle and post-commit History publication](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/19) | Stable operation identity, indeterminate lifecycle, History publication/deduplication, session behavior | OPEN; unassigned |
| [#20 — Project Owner: session/product policy after committed document but unavailable History](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/20) | User-visible/session policy, to be decided only after technical options and evidence are available | OPEN; unassigned |

**Administrative boundary:** no individual or team was assigned; no deadline, milestone, or labels were added; no external email, chat, or other message was sent. Issue creation is not equivalent to notifying or obtaining a response from an accountable owner. The issues preserve the prepared questions and evidence criteria and may be answered during the full implementation/verification work when the relevant evidence exists.

**Gate/status:** G3 remains PARTIAL / IN PROGRESS. BLK-CH-G3-01 and BLK-CH-G3-02 remain OPEN and critical. No requirement is upgraded to Present/Verified. No owner decision, technical contract, implementation authorization, or test result is inferred. Command & History remains PHASE HOLD; Document Core and Persistence remain OPEN.

### G3 next bounded action — independent dependency triage (2026-12-01)

With the four G3 Round 3 clarification Issues now created, continue only with evidence work that does not require inventing the blocked Persistence/Core recovery protocol:

1. Reconcile BLK-CH-G3-03 against the existing Document Core and Persistence contracts: identify which exact-candidate identity/receipt guarantees are already binding, which are merely conceptual, and which are absent. Do not define concrete API fields or claim commit-time enforcement without evidence.
2. Reconcile BLK-CH-G3-04 against the existing E6 lifecycle and E1–E7 owner declarations: inventory asset stage/promote/reference/rollback/compensation boundaries and engine-owned inverse/replay declarations; explicitly mark missing declarations and compound partial-failure cases.
3. Reconcile BLK-CH-G3-05 against the existing Core/Persistence/Command & History contracts: separate retry after confirmed non-commit/rollback, duplicate delivery, COMMIT_INDETERMINATE, and revision-conflict reload/rebase. Do not infer a safe retry or rebase policy where owner contracts are silent.
4. Produce a dependency/evidence matrix with exact source references, owner boundary, status (binding / proposal / absent / blocked), and next gate for each finding.

**Stop conditions:** no implementation, schema/API change, migration, test execution, CI/build/APK, device, PDF or print work. Do not create additional owner requests unless the evidence review establishes a specific unanswered decision and the project owner authorizes that action.

**Gate:** G3 remains PARTIAL / IN PROGRESS. BLK-CH-G3-01 and 02 remain OPEN and critical; this triage does not close them or upgrade any requirement to Verified.

---

## G3 Round 4 — independent dependency triage for BLK-CH-G3-03…05 (2026-12-01)

**Scope:** evidence-only reconciliation against the existing Document Core admission proposal, four-system implementation-definition matrix, and Seven-Engine functional audit register. This round does not answer the owner questions in Issues #17–#20, invent API fields, or authorize implementation/tests.

### 1. BLK-CH-G3-03 — exact candidate / admission-receipt binding

| Finding | Evidence status | Source and interpretation |
|---|---|---|
| Core owns the sole final admission decision and the admission receipt must bind to the exact candidate/context | **Binding design principle** | Document Admission Contract Proposal (DAC-DC-001) and Seven-Engine Register DAC-04. This is a governing target principle, not proof of runtime enforcement. |
| Opaque Core-issued receipt, exact candidate/context binding and single successful consumption | **Specified concept; representation open** | Seven-Engine Register DAC-04 records the principle and explicitly leaves concrete capability/API representation and Persistence verifier/commit-boundary enforcement outstanding. |
| Persistence commit must bind candidate identity/fingerprint and expected prior revision, reject stale/replayed commits and return durable revision/result | **Required target behavior; implementation contract open** | Four-Systems Matrix PERS-PLAN-01. Receipt/API shape, revision granularity, CAS strategy and idempotent retry remain OPEN. |
| Command operation identity and candidate binding | **OPEN** | Four-Systems Matrix CH-PLAN-01 leaves operation ID issuer, candidate binding, idempotency key and conflict response OPEN. |

**Disposition:** BLK-CH-G3-03 remains OPEN. The architecture principle is not missing; the enforceable cross-system contract and commit-time proof are missing. Issue #18 tracks Core's receipt guarantees; Issue #17 tracks Persistence's exact commit proof; Issue #19 tracks stable command correlation.

### 2. BLK-CH-G3-04 — E6 and compound-operation side effects

| Finding | Evidence status | Source and interpretation |
|---|---|---|
| E6 owns stable Asset IDs, managed bytes, metadata, references, lifecycle and asset-side compensation | **Owner-approved responsibility boundary** | Seven-Engine Register §§9.1, 9.3–9.5 and §9.11.9. E6 L1/L2/L3 maturity allocation is approved at specification level. |
| Required lifecycle order: validate → stage/copy → verify → register identity/metadata → request Core mutation → Persistence commit → E6 finalization/compensation and conservative cleanup | **Specified target sequence** | Seven-Engine Register §9.5 and DAC-05. It is not evidence that production code implements this sequence. |
| Asset catalog persistence schema, cross-store transaction, concrete staging location, collision and retry/restore details | **OPEN / DEFERRED** | Seven-Engine Register §9.11.6; Four-Systems Matrix PERS-PLAN-03. The owner-approved lifecycle decision does not settle these implementation parameters. |
| Asset reference retention across live documents and Undo/Redo history | **Binding safety invariant; accounting mechanics open** | Seven-Engine Register §§9.3 and 9.11.6; E6-L1-T08/T18/T20 and related evidence requirements. No purge while references/history/in-flight operations protect the bytes. |
| Domain inverse/replay and compound command partial-failure behavior | **Responsibility assigned; complete declarations not evidenced by the shared-system matrix** | Four-Systems Matrix CH-PLAN-02 assigns domain-aware inverses to E1–E7 and requires atomic logical commands or explicit partial/compensated outcomes. CH-PLAN-03 and PERS-PLAN-03 retain cross-system failure/compensation gates. |

**Disposition:** BLK-CH-G3-04 remains OPEN. E6's ownership, scope safeguards and high-level sequence are already specified and owner-approved; the concrete E6↔Persistence↔Core↔Command & History recovery protocol, engine inverse/replay declarations and compound partial-failure semantics are not closed. No new asset transaction mechanism is selected.

### 3. BLK-CH-G3-05 — retry, rebase and idempotency

| Scenario | Current evidence-based disposition |
|---|---|
| Core rejection / blocked admission | Must not reach Persistence; no commit or history movement. |
| Persistence confirms non-commit / rollback | No accepted state transition may be reported. A safe retry policy is not fully specified; operation identity/idempotency and cause-specific retry rules remain OPEN. |
| Duplicate delivery of same operation/candidate | Idempotency is a required design concern, but the authoritative key and exact same/different operation/candidate behavior remain OPEN in CH-PLAN-01 and PERS-PLAN-01. |
| COMMIT_INDETERMINATE | Must be reconciled by Persistence before retry; blind retry is prohibited. Detailed protocol remains BLK-CH-G3-01 / Issue #17. |
| Revision conflict / stale candidate | Must not silently overwrite. Reload/rebase and new-admission workflow is not frozen; owner contract remains required. |
| Later revision committed before reconciliation | Exact historical commit proof and relationship to current revision remain part of the Persistence reconciliation blocker. |

**Disposition:** BLK-CH-G3-05 remains OPEN. The safety direction (no blind retry, no silent overwrite, reconcile indeterminate outcomes) is established; operation identity, idempotency semantics, confirmed-noncommit retry and revision-conflict rebase are not contractually complete.

### 4. Round 4 result and next action

- G3-03: **OPEN — design principle present; receipt/commit enforcement and evidence absent.**
- G3-04: **OPEN — E6 responsibility/lifecycle principles approved; integrated compensation and engine inverse/replay declarations incomplete.**
- G3-05: **OPEN — safety constraints present; retry/idempotency/rebase contract incomplete.**
- G3-01 and G3-02 remain OPEN and critical; no answer is inferred from this independent review.
- No CS-01 requirement is upgraded to Present/Verified. Document Core and Persistence remain OPEN. Command & History remains PHASE HOLD.
- Next: use the owner responses/evidence in Issues #17–#20 when available, while separately identifying any engine-specific inverse/replay declarations that can be specified by their domain owners without freezing the shared command API. Do not proceed to implementation or test execution until the relevant gates authorize it.



## G3 Round 5 — E1–E7 domain inverse/replay evidence inventory (2026-12-01)

**Scope:** evidence-only inventory of engine-owned inverse/replay semantics. This round does not define a shared inverse API, alter engine ownership, execute tests, or authorize implementation.

### Governing distinction

- Command & History owns history ordering, grouping/coalescing, cursor/session lifecycle and coordination.
- E1–E7 own domain-aware transformations and the semantic payload needed to reverse/reapply their own accepted changes (Four-Systems Matrix CH-PLAN-02, §§3 and CH-PLAN-02 items 2–7).
- Undo/Redo is a new governed canonical mutation: Core must admit the resulting exact candidate; Persistence must confirm durable commit before the history cursor moves. A rejected/blocked candidate or confirmed non-commit leaves the cursor unchanged; COMMIT_INDETERMINATE freezes cursor movement pending reconciliation. See G3 Round 2, §3 Undo/Redo overlay, rows 1442–1453.
- Database rollback/reconciliation is not user-visible Undo. E6 asset compensation/cleanup is not a substitute for an engine's semantic inverse. These may be prerequisites to safely complete a compound inverse, but do not themselves define its document meaning.

### Engine evidence matrix

| Engine | Evidence-backed reversible domain operations | Replay / Redo evidence | Classification and material gaps |
|---|---|---|---|
| E1 — Page & Canvas | Move/resize are specified as transient preview followed by one accepted change; cancel must leave no partial mutation (Seven-Engine Register §§4.2 and 4.3). E1 owns generic interaction orchestration, not hosted content semantics (§4.5). | No explicit E1-owned redo payload, deterministic transform replay rule, or inverse snapshot/identity declaration found. | **PARTIAL requirement only.** Camera/coordinate forward-inverse round-trip is geometric transform math, not document Undo. Need domain declaration for move/resize and any z-order/alignment/selection-affecting canonical edits; transient camera/selection/preview are not canonical history entries under the CH execution-plan exclusions. |
| E2 — Text | Basic insert/delete/replace are in L1; structured editing commands and selection-aware formatting are in L2. Tests require undo/redo across insert, delete, replace and supported formatting (Seven-Engine Register §§5.2–5.4; especially L2 acceptance tests). | Undo/Redo coverage is explicitly required, but no operation-specific inverse representation, text-range anchor stability, conflict behavior after intervening edits, or replay determinism is declared. | **PARTIAL requirement/test specification.** Need text-source/range semantics for restoring deleted/replaced content, style-range restoration, stable block/run identity and caret/selection restoration policy. No authored/executed evidence. |
| E3 — Mathematics & Matrix | Structured expression editing includes insert/remove/replace/restructure while preserving tree validity; matrix operations have mathematical inverse as a domain operation where defined (Seven-Engine Register §6.3). The matrix inverse function is not Undo. | Command & History coordinates undo/redo; E3 must not create a competing history system (§6.5 cross-system boundary). No concrete redo payload or semantic inverse declarations for AST/matrix edits found. | **RESPONSIBILITY / CAPABILITY SPECIFIED; inverse/replay mechanics ABSENT.** Need AST node identity, parent/order restoration, matrix shape/value restoration, and explicit treatment of non-mutating computations versus accepted source mutations. |
| E4 — Geometry | Owner-approved L2 includes dynamic 2D constructions, constraints, dependency recomputation, measurements, transformations, layers/groups and save/reopen/undo/redo (Seven-Engine Register §§7.1–7.5). | Undo/Redo is a required integration and acceptance evidence, but no operation-specific inverse/replay contract found for constrained geometry, dependency graph changes, construction deletion, branch continuity or group/layer operations. | **REQUIREMENT / ACCEPTANCE TARGET ONLY.** Need graph/constraint-aware inverse semantics, stable construction identities, dependency ordering/recomputation and deterministic redo; simple coordinate restoration cannot be assumed sufficient. |
| E5 — Chemistry | Strongest domain declaration: committed compound operation should be one logical undo/redo unit where the shared command contract defines it; previews/cancellations stay out of history (§8.1). Accepted specialist edits/corrections and balancing acceptance are specified as reversible logical edits; Undo/Redo must restore chemical source, object relationships and relevant teacher-intent decisions (§8.1 and §8.4). Tests C1-T10/T14, C3-T12, C4-T12, E5-I09/I10/I12 and T69 require these outcomes. | Repeated undo/redo of insert/edit/correction and compound linked-object edits is explicitly in acceptance specifications; source, identity, anchors and teacher decisions must be restored consistently. | **DOMAIN OUTCOME SPECIFIED; executable inverse/replay algorithm still OPEN.** Need typed before/after state or equivalent semantic inverse, stable IDs/relationship policy, compound grouping boundaries, and behavior when linked object/resource is unavailable. No tests authored/executed. |
| E6 — Assets | Asset ownership includes stable identity, managed bytes, metadata, references and lifecycle. Undo must not lose bytes needed to restore a reference; physical deletion is blocked while document/reusable/in-flight/history references can restore it (Seven-Engine Register §§9.3–9.5, §9.11.6; E6-L1-T18). | E6 must retain/resolvably restore asset payloads for history-driven reference replay; the concrete asset-side undo/redo payload and reference accounting mechanism are not defined. | **BINDING SAFETY INVARIANT; MECHANICS OPEN.** E6 stage/promote/finalize/compensate sequence is a lifecycle/recovery protocol, not the semantic inverse of the owning engine's document edit. Need reference accounting, replacement/delete restoration, byte-retention and cross-store failure/recovery contract with Core/CH/Persistence. |
| E7 — Exam & Question | Logical question operations include add/edit/delete/duplicate/copy/move/reorder and image-relation changes. L2 test E7-L2-T12 requires undo/redo to restore question content, order, marks and image relations atomically (Seven-Engine Register §15.6–15.8). Stable question identity and mark ownership are explicit Core-facing invariants (§8.1 and §15.8). | A paired redo outcome is implied by the undo/redo acceptance requirement, but no concrete before/after payload, order-key restoration, ID remapping policy for copy/duplicate, or compound question+asset replay declaration is specified. | **DOMAIN SCOPE AND ACCEPTANCE OUTCOME SPECIFIED; INVERSE/REPLAY CONTRACT INCOMPLETE.** Need identity-preserving reorder/delete restoration, grade/part relationship restoration, copy/duplicate ID semantics, image-reference restoration and Page Flow fragment interaction. |

### Cross-cutting conclusions

1. The only strong engine-level semantic declaration in the reviewed evidence is E5's requirement to restore chemical source, relationships and teacher-intent decisions through shared history. E6 has binding resource-retention safeguards, but these are not a substitute for semantic inverses. E7 specifies an atomic expected restoration result, not the inverse algorithm.
2. E1–E4 have reversible-operation requirements or acceptance targets, but no sufficiently explicit domain inverse/replay declarations in the reviewed controlling register. No engine provides evidence of runtime-verified Undo/Redo.
3. A reversible operation must be distinguished from a mathematically invertible function. For example, E3's matrix inverse operation is a math capability, and E1's coordinate inverse transform is a coordinate conversion; neither proves document Undo.
4. Compound operations must either be atomic at the logical command boundary or expose an explicit partial/compensated outcome. No approved partial-success semantics or safe history-cursor transition exists for partial durable inverse/replay (Four-Systems Matrix CH-PLAN-02; CH execution plan §3 overlay; DEC-CS-CH-004 remains OPEN).
5. Replaying an accepted semantic change is not the same as blindly reapplying an old candidate. Each Undo/Redo result still requires fresh Core admission and Persistence commit against the applicable revision; cursor movement follows confirmed commit only.

### Open owner declarations / bounded next work

- E1: enumerate canonical versus transient interactions and define inverse/replay for each canonical transform/order mutation.
- E2: define text operation families and restoration of source ranges, styles, block/run identities and relevant editing context.
- E3: define AST and matrix source-edit inverse/replay; distinguish pure calculations from canonical mutations.
- E4: define dependency-graph/constraint-aware inverse/replay for construction and transformation changes.
- E5: convert the approved semantic restoration outcomes into a domain operation matrix and declare compound grouping/identity rules; do not reopen approved product scope.
- E6: specify reference retention/restoration and compensation protocol with Persistence/Core; do not label compensation as Undo.
- E7: define identity-safe inverses for question/part/order/marks/image relations and copy/duplicate behavior.
- CH: retain ownership of coordination/history ordering only; do not invent engine payload formats before the respective owners declare them.

**Disposition:** This inventory is sufficient to identify the present audit gap and allocate the next owner-level contract work. It does not close BLK-CH-G3-04, CS01-L1-004, G3, or the overall functional audit. No requirement is promoted to Present/Verified. No implementation, schema/API change, migration, test execution, CI/build/APK, device, PDF or print work was performed or authorized.

**Evidence anchors:** Seven-Engine Register §§4–9 and §15; Four-Systems Matrix CH-PLAN-02 and CH-PLAN-03; Command & History Execution Plan G3 Round 2 §3 and G3 Round 4 §§2–4. Source declarations are specification/acceptance evidence only, not runtime proof.


## G3 Round 6 — required owner declarations for E1–E7 inverse/replay (2026-12-01)

**Purpose:** Convert the Round 5 evidence gaps into a bounded, reviewable declaration checklist for each domain owner. This is a request specification for audit closure, not an approved engine contract, shared API, schema, implementation design, or authorization to code.

### A. Common minimum declaration required from every engine

For each canonical operation family in the engine's approved scope, the engine owner must provide a declaration that answers all applicable items below. An answer may explicitly say "not applicable", "not reversible", or "deferred", but must state the reason and consequence; silence is not evidence of support.

1. **Operation inventory and boundary**
   - Name the user-visible operation and distinguish preview, composition, validation, acceptance, cancellation and canonical mutation.
   - State whether it changes canonical document/domain state, only derived state, or transient UI/session state.
   - Identify the engine-owned semantic scope and any peer-owned state it references but does not mutate.
2. **Inverse meaning**
   - State exactly what Undo restores, including source values, stable identities, relationships, order, metadata, and user decisions where applicable.
   - State whether restoration is exact, semantic/recomputed, compensating, partial, or prohibited.
   - Identify preconditions and any state that cannot safely be restored.
3. **Replay meaning**
   - State exactly what Redo reapplies and whether it replays the accepted semantic intent or reconstructs a new candidate from recorded domain information.
   - Explain deterministic behavior, version/dependency assumptions, and what happens if the target object, anchor, dependency or external resource no longer exists.
4. **Identity and references**
   - Identify which domain identities must remain stable across Undo/Redo and which operations intentionally create new identities (for example copy/duplicate).
   - Define relationship restoration requirements without prescribing identifier formats or storage layout.
5. **Derived state**
   - Identify what must be recomputed after inverse/replay (layout, pagination, measurements, constraints, numbering, totals, render caches, etc.) and what must never be treated as canonical source.
6. **Compound-operation boundary**
   - Identify which sub-operations form one logical user action, which are separate actions, and which cross-engine dependencies are involved.
   - State whether the semantic inverse is all-or-nothing; if not, enumerate allowed partial/compensated outcomes and the safe externally observable result.
7. **Unavailable / stale / failed cases**
   - Specify behavior when the target or required resource is missing, changed, stale, corrupt, revoked, or no longer valid.
   - Identify conditions under which the operation is not undoable or redoable and how the caller can distinguish that outcome.
8. **Evidence**
   - Supply representative before/after domain fixtures and expected inverse/replay results, including boundary and failure cases.
   - Identify acceptance-test IDs that cover each operation family. Test definitions are not execution evidence; execution evidence must be separately recorded with source commit, environment, logs and result.

**Shared-system boundary (not delegated to engine owners):** Command & History owns history-entry identity/order, grouping/coalescing, applied/undone boundary and transition orchestration. Document Core admits/rejects the exact resulting candidate. Persistence confirms durable commit/revision. The engine supplies domain meaning and transformations; it does not directly persist canonical state or move the shared history cursor. Core/Persistence/CH contracts and the G3 outcome matrix continue to govern commit, stale, rejected and indeterminate outcomes.

### B. Engine-specific declaration checklist

| Owner | Operation families that must be enumerated | Required inverse/replay declaration content | Explicit exclusions / boundary |
|---|---|---|---|
| **E1 — Page & Canvas** | Move; resize; multi-element/group transforms; alignment; z-order; lock/unlock where canonical; any other accepted page-element placement/order mutation. | Restore exact page-space geometry and relevant transform parameters; preserve element identities and group membership; define deterministic multi-selection/group replay; explain how peer-engine sizing constraints are honored; identify whether bounds/anchors are recomputed. | Camera pan/zoom, viewport, selection, handles, guides, snapping preview and cancelled gestures are transient unless an owner-approved canonical effect is explicitly identified. Coordinate forward/inverse math alone is not document Undo. E1 must not define peer content semantics. |
| **E2 — Text** | Insert; delete; replace; block/run split/merge; supported inline/paragraph formatting; paste normalization; committed IME composition; supported text-object edits. | Restore exact logical text source and affected block/run/paragraph attributes; declare range/anchor stability across adjacent edits; preserve intended direction, style and semantic boundaries; specify caret/selection restoration policy; define deterministic Redo when neighboring content or anchors have changed. | Active IME composition, caret motion, selection movement and render/layout caches are not automatically history entries. Screen pixels or shaped glyph output are not canonical text source. |
| **E3 — Mathematics & Matrix** | AST/node insert/remove/replace/restructure; matrix dimension/row/column/cell edits; accepted source transformations; any operation that mutates canonical math source. | Restore valid tree topology, node/value semantics, matrix dimensions and cell ordering; declare identity/parent/child handling; define how dependent expressions, measurements and rendered forms are recalculated; distinguish reversible source edits from pure evaluation/computation. | The mathematical operation "matrix inverse" is not Undo. Pure calculations that do not mutate canonical source do not become history entries merely because they produce a result. |
| **E4 — Geometry** | Construction create/edit/delete; constraint add/remove/change; dependency changes; transformations; branch/continuity changes; layer/group operations; accepted measurement-driven edits. | Restore the authored construction inputs and constraint/dependency graph consistently; declare stable point/vertex/construction identities; specify recomputation order and deterministic branch/intersection resolution; handle deletion/restoration of dependent constructions and invalid/degenerate states. | Restoring old screen coordinates alone is insufficient where constraints or dependencies determine geometry. Viewport/selection/preview state is not canonical construction state. |
| **E5 — Chemistry** | Formula/equation insertion and editing; structured correction acceptance; balancing acceptance; linked-object/relationship edits; committed compound specialist operations. | Restore chemical source, typed object relationships, stable identities/anchors and relevant user/teacher-intent decisions; declare one logical history unit for each approved compound action; specify how Redo revalidates or reapplies accepted chemistry semantics and handles changed linked objects. | Preview, rejected correction, cancelled specialist edit and unaccepted balancing proposal must remain non-mutating and outside history. Do not delegate chemistry meaning to E3 or Command & History. Existing acceptance requirements do not prove implementation. |
| **E6 — Assets** | Import/stage/attach; detach/remove relation; replace; copy/reference; delete request; retention/purge and cleanup actions that can affect history-restorable resources. | Declare how an undone relation is restored and how the exact asset bytes/identity remain resolvable for Redo; specify shared-reference behavior, replacement restoration, deletion eligibility and retention while any history entry can restore a reference; distinguish asset compensation/finalization from semantic document Undo. | E6 owns bytes, AssetId and asset lifecycle; the referencing engine owns the meaning of its relation. Physical purge must not invalidate a live or history-restorable reference. Compensation is not a substitute for an engine inverse. |
| **E7 — Exam & Question** | Question/part create, edit, delete, duplicate, copy, move, reorder; marks/numbering-affecting structural edits; mixed content-block edits; image-relation add/remove/reorder. | Restore question/part content, stable identity, parent-child relationships, canonical order, marks and image relations together; distinguish identity-preserving move from copy/duplicate identity creation; preserve block and relation order; declare page-fragment/numbering/total recomputation and asset-reference restoration behavior. | Page fragments, visible numbering and coordinates are not question identity. E7 owns semantic question order/marks/relations, not asset bytes (E6), text shaping (E2), or page-space transforms (E1). |

### C. Cross-engine compound declaration

For each cross-engine user action, the participating owners must jointly identify:
- the initiating logical action and its exact completion/cancellation boundary;
- each engine's canonical contribution and the semantic inverse/replay responsibility for that contribution;
- stable identities and references that must survive the full inverse/replay;
- resources that must be retained before an inverse can be safely offered;
- whether the whole action is atomic at the logical boundary;
- the permitted result if one participant cannot apply its inverse/replay, including whether compensation is possible and who owns it;
- the expected Core admission and Persistence commit outcome, without allowing an engine or CH to bypass those gates.

Minimum cross-engine scenarios to cover:
1. E1 placement of an E2/E3/E4/E5/E7-hosted object: restore page placement without changing hosted semantics.
2. E7 question/block/image relation edit involving E2 content and E6 AssetIds: restore question identity/order/content/marks/relations and ensure asset bytes remain available.
3. E5 compound chemistry insertion/correction with E2 text anchors and E7 question membership: restore all approved semantic relationships as one logical action.
4. E4 constrained construction or E3 structured expression embedded in a question: restore domain graph/tree and E7 membership without using page fragments as canonical state.
5. Any operation involving E6 replacement/removal while a prior or later history entry can restore the old/new asset relation.

### D. Acceptance gate for an owner declaration

A declaration is reviewable only when it:
- names operation families and classifies canonical versus transient effects;
- specifies both inverse and replay outcomes, or explicitly marks a side unavailable with reason;
- covers identity, references and derived-state regeneration;
- defines compound grouping and partial-failure disposition where relevant;
- traces to the existing engine acceptance tests or identifies missing test definitions;
- separates specification evidence from source implementation and executed test evidence.

A declaration does **not** close the gate merely because it says "supports Undo/Redo" or adds a test title. Missing details remain OPEN. No owner responses, approvals or runtime results are presumed by this checklist.

### E. Round 6 disposition and next sequence

- The seven checklists above are the bounded declaration requests to be resolved with the respective engine owners. They are not newly approved contracts and do not authorize implementation.
- No shared API, payload schema, persistence model, or history cursor behavior is selected here.
- Next review order: (1) E1/E2 canonical operation boundaries and inverse payload semantics; (2) E3/E4 structured graph/tree semantics; (3) E5 compound chemistry outcomes; (4) E7 stable identity/order/marks/image relations; (5) E6 retention/restoration and cross-store compensation; then cross-engine compound reconciliation with CH/Core/Persistence.
- Parallel review is allowed; closure is not allowed until each declaration is evidenced and cross-system failure behavior is reconciled.
- BLK-CH-G3-04 remains OPEN; CS01-L1-004 remains PARTIAL; G3 remains IN PROGRESS. No requirement is promoted to Present/Verified.
- No implementation, schema/API change, migration, test execution, CI/build/APK, device, PDF or print work was performed or authorized.


---

## G3 Round 7 — traceable E1–E7 inverse/replay response and evidence worksheet (2026-12-01)

**Worksheet:** [PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md](PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md).

Round 7 converts the Round 6 declaration checklist into a traceable response/evidence matrix. It records each engine's operation-family/canonical boundary, inverse, replay, identity/reference, derived-state, compound-boundary, unavailable/failure, and test-traceability status. It also records the owner-response ledger and five cross-engine compound scenarios.

**Current dispositions (specification evidence only):**
- E1: move/resize and transient preview/cancel boundary specified; semantic inverse/replay absent.
- E2: source/edit/format capabilities and undo/redo acceptance target specified; operation-specific inverse/range-anchor and deterministic replay absent.
- E3: AST/matrix capabilities and structural validation specified; semantic inverse/replay and stable node identity absent.
- E4: dynamic geometry/constraint/dependency scope and test families specified; graph-aware inverse/replay mechanics absent.
- E5: source/relationship/teacher-intent restoration and compound logical-action outcome specified; executable inverse/replay mechanics and exact grouping remain partial.
- E6: stable AssetId/byte-retention and lifecycle safety specified; E6 is not the owner of the document edit's semantic inverse; reference accounting and cross-store compensation remain partial.
- E7: atomic Undo/Redo expected outcome for question content/order/marks/image relations specified by E7-L2-T12; identity-safe inverse/replay and cross-engine mechanics remain partial.

**Test mapping:** E1/E2 acceptance bullets are unnumbered; E3 has no Undo/Redo-specific case in the reviewed lists; E4 uses E4-L1-01…15 and E4-L2-01…24 broad coverage; E5 maps C1-T10/T14, C3-T12, C4-T12, E5-I09/I10/I12 and T69; E6 maps E6-L1-T08/T12/T14 and E6-L2-T03/T05/T06 plus the history-retention invariant; E7 maps E7-L2-T12 and adjacent T07/T08/T09/T11/T13/T20/T21/T23. Definitions are not execution evidence.

**Owner responses:** E1–E7 declarations remain NOT RECEIVED. No owner was contacted, notified, assigned, or asked to approve by this round. Issues #17–#20 remain separate shared-system clarification requests and are not engine-owner responses.

**Shared-system invariant retained:** owning engines declare semantic inverse/replay; Command & History owns history identity/order/grouping/cursor orchestration; Document Core admits the exact resulting candidate; Persistence confirms durable commit/reconciliation; E6 owns asset bytes/identity/retention/compensation. Rejected/blocked or confirmed non-commit leaves the cursor unchanged; COMMIT_INDETERMINATE freezes cursor movement pending reconciliation.

**Disposition:** BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; G3 IN PROGRESS; no requirement Present/Verified; no cross-engine scenario closed. G2 remains closed for L1 ownership/architecture only. Command & History implementation remains PHASE HOLD.

No API/schema/payload format, persistence model, cursor behavior, implementation, migration, test execution, CI/build/APK, device, PDF or print work was selected or performed.

**Next bounded action:** obtain actual engine-owner declarations, then adjudicate them against the worksheet's evidence/test mapping and cross-engine scenarios. Do not treat a blank response as approval or create new tests before the relevant contracts/gate authorize them.


---

## G3 Round 8 — dispatch inverse/replay supplements through existing owner requests (2026-12-01)

**Action:** Added focused inverse/replay declaration supplements to existing OER-E1…E7 GitHub issues #5–#11. The supplements point to PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md, request the common eight declaration dimensions plus engine-specific semantics, and explicitly distinguish test definitions from executed evidence. No duplicate Issues were created.

| Engine | Existing issue | Comment ID | State at verification |
|---|---:|---:|---|
| E1 | #5 | 7303802585 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E2 | #6 | 7303803489 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E3 | #7 | 7303804297 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E4 | #8 | 7303805045 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E5 | #9 | 7303806039 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E6 | #10 | 7303806782 | OPEN / UNASSIGNED / AWAITING RESPONSE |
| E7 | #11 | 7303807527 | OPEN / UNASSIGNED / AWAITING RESPONSE |

A separate routing comment was posted to existing Project Owner issue #16 (comment 7303825168) asking for one named accountable delegate per engine. The repository review found no standard CODEOWNERS file in the reviewed locations. No individual owner or due date is inferred.

**Five-system route validation:** This is still the CS-01 Command & History audit's G3 evidence/dependency work, after G2 was closed for L1 ownership/architecture only. The five-system register identifies Document Core, Command & History, Persistence, Page Flow and PDF & Print as the shared systems; E1–E7 remain separate domain engines supplying upstream inverse/replay declarations. The current activity does not replace the four active shared-system audit tracks with a seven-engine workstream.

The OER-CH-01 issue #14 and §16 hold remain controlling for implementation: Command & History production implementation and Undo/Redo acceptance remain on PHASE HOLD until formal Document Core technical closure and the required owner acceptance. G3 work here is documentation/evidence collection only and does not start that implementation workstream. Document Core and Persistence remain OPEN; exact Core receipt, Persistence commit/reconciliation and E6 compensation contracts remain blocked. No G4 transition is claimed.

**Response status:** supplements POSTED; E1–E7 declarations NOT RECEIVED. Issues are unassigned and no owner-response comments were present at verification; the single comment on each is the supplemental request posted in this round. Do not treat dispatch as receipt or owner approval.

**Next bounded action:** obtain the project owner's named delegate decisions, then receive and adjudicate owner declarations. Do not invent payload formats, shared APIs, cursor transitions, tests or implementation.


---

## G3 Round 9 — live owner-response intake check (2026-12-01 10:19 +03:00)

**Purpose:** Verify whether the seven Round 8 requests have produced actual E1–E7 declarations before any Undo/Redo design work.

**Live GitHub check:** Re-fetched Issues #5–#11 and #16 and their comment collections.
- E1 #5, E2 #6, E3 #7, E4 #8, E5 #9, E6 #10, E7 #11: all **OPEN / UNASSIGNED**; each has exactly one comment, which is the Round 8 supplemental request authored by the project integration account. No owner/delegate response is present.
- Project Owner #16: **OPEN / UNASSIGNED**; exactly one comment, the routing request asking the project owner to identify one accountable delegate per engine. No delegate decision is present.
- No named delegates, response window, due date, or owner approval can be established from the live records. Do not characterize any engine owner as late or non-responsive because no accountable delegate/response window has been established.

**Actual declaration intake:** E1–E7 = **0 of 7 received**. Round 8 dispatch is confirmed, but no acknowledgement or declaration has been obtained. The owner-response ledger remains NOT RECEIVED for all seven engines. No declaration may be synthesized from the project-authored specification, test definitions, or the supplemental request itself.

**Five-system route revalidated:** This work remains within **CS-01 Command & History / G3**, as evidence and dependency collection only. The five shared systems remain Document Core, Command & History, Persistence, Page Flow, and PDF & Print. E1–E7 are separate domain engines providing owner declarations to the CS-01 audit; the seven-engine functional audit remains the source of their functional scope and acceptance-test definitions. This does not reopen or replace that audit.

**Gate and exclusions unchanged:** G2 is closed only for L1 ownership/architecture. G3 remains IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD. No G4 transition. No Undo/Redo design, shared API/payload design, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF, or print work is authorized or claimed.

**Next required input:** the project owner must identify/confirm the accountable responding delegate for each E1–E7 (or explicitly state that one named delegate is authorized to answer for multiple engines). Only after routing is established can actual declarations be collected and adjudicated against the worksheet's eight declaration dimensions, mapped acceptance tests, and five compound scenarios.


---

## G3 Round 10 — repository-wide authority and engineering-delegation reconciliation (2026-12-01)

**Trigger:** Repository-wide review requested after Round 9. Reviewed the complete recursive branch tree (139 entries), the controlling handoff, seven-engine register, five-system register, Command & History execution plan, Document Core owner-decision records, owner evidence-request register, README and the branch's recent commit history.

**Verified authority findings:**
1. The named project decision authority is **Muhammad Abdulhakim Al-Awlaki (محمد عبدالحكيم العولقي)**, explicitly identified in the Document Core Owner Decision Brief §§13–14 and the Seven-Engine Register §20. The project owner retains final authority over scope, waivers, consolidated priorities and implementation authorization.
2. The project handoff §3 explicitly assigns the assistant responsibility for **technical discovery and recommendations**. This is the recorded engineering delegation: the assistant should resolve research/source-inspection questions and produce technical recommendations rather than returning routine engineering analysis to the project owner.
3. The repository's approved ownership model assigns responsibilities to domain systems/engines E1–E7 and shared systems; it does not provide a verified roster of seven named human engine owners. The Round 5 Owner Evidence Request Register §2.1 explicitly says a responding owner must be a named responsible person or formally authorized delegate and must **not** be inferred from a GitHub account. The reviewed tree contains no CODEOWNERS file. The recent 100-commit sample shows the same GitHub author account, but this is not evidence of seven domain-owner identities or authority to attest for them.
4. The project owner's role is decision/acceptance authority; the assistant's role is technical discovery/recommendation; each engine retains domain-semantic authority. These roles must not be collapsed into one another.

**Correction to Round 9 next-action wording:** It is not justified to make identification of seven separate people a prerequisite for the assistant to continue technical work. The handoff already delegates technical discovery and recommendations to the assistant. The project owner need not supply a human roster merely for the assistant to prepare evidence-based technical declarations/recommendations.

**Declaration integrity boundary:** This finding does not create seven actual owner attestations. E1–E7 remain **OWNER-ATTESTED DECLARATIONS NOT RECEIVED (0/7)**. The assistant may prepare seven clearly attributed, evidence-backed technical declaration drafts from approved contracts, source inspection and acceptance definitions; it must not label them as owner-submitted/owner-approved or sign on behalf of an engine owner. Any domain-owner attestation or project-owner ratification must be recorded under its actual author and authority.

**Correct next action:** continue within CS-01 / G3 by preparing and reconciling the seven technical declaration drafts against the existing worksheet, engine audit, acceptance definitions and five compound scenarios. Keep the owner-attestation column separate. Do not ask the project owner to repeat technical research; request a named domain attestation only if a material fact cannot be established from repository evidence or the project owner must explicitly ratify a proposed boundary.

**Five-system route and hold:** unchanged. This remains CS-01 G3 evidence/dependency work; E1–E7 remain domain inputs, not additional shared systems. Document Core and Persistence remain OPEN; Command & History production implementation and Undo/Redo acceptance remain PHASE HOLD. No API/schema, migration, production implementation, test execution, CI/APK, device, PDF or print work is authorized or claimed.


---

## G3 Round 11 — Document Core / Command & History authority and mutation-route architecture reconciliation (2026-12-01)

**Trigger:** Project owner requested an expanded external architecture review and a repository-source comparison before accepting any interpretation that could create future rework.

**Inspected repository baseline:** branch `phase-2-engine-map`, head `29311e28fbbdd30e290f4af238e7c57d1f2fc191`; recursive tree contains 139 entries. Read the current Core admission decision, Core implementation-precedence decision, Core implementation-definition matrix, admission-contract proposal, Command & History execution plan, shared-system register, and the production source paths listed below. This is static source inspection; no code or tests were changed or executed.

### A. Source-level mutation and persistence routes

| Route | Source evidence | Finding |
|---|---|---|
| New document creation | `lib/features/exams/exam_home_page.dart:32-45` | `_create()` constructs an `ExamDocument` and calls `ExamDatabase.instance.save(doc)` directly. |
| Editor mutation/save | `lib/features/editor/exam_editor_page.dart:69-123` | Editor constructs a fresh document snapshot in `_document()`; `_save()` calls the database directly. Several editor actions mutate local page/settings state and then invoke this save path. |
| Embedded editable-project PDF restore | `lib/features/editor/exam_editor_page.dart:196-280, 378-425` | Embedded document/assets are reconstructed, then replace editor state and are saved through the editor path. |
| Generic PDF import | `lib/features/editor/exam_editor_page.dart:378-425, 560-585` | Imported pages are assembled into editor state and saved through the editor path. |
| Legacy import | `lib/data/legacy_import_service.dart:177-190` | Importer constructs an `ExamDocument` and calls database save directly. |
| Backup restore | `lib/data/backup_service.dart:58-108` | Restore writes extracted asset files, reconstructs an `ExamDocument`, and calls database save directly. |
| Database write boundary | `lib/data/exam_database.dart:47-50` | `save(ExamDocument)` accepts a raw model and performs `insert` with `ConflictAlgorithm.replace`; no Core admission receipt or expected document revision is checked in this method. |
| Database deletion primitive | `lib/data/exam_database.dart:59-61` | A direct delete primitive exists. This scan did not establish a production caller for it. |

The recursive source scan covered all 19 `lib/**/*.dart` files in the branch tree. It found the above document-save call sites and no production `Command`, `Undo`, `Redo`, or history subsystem in those scanned source files. This is a bounded static finding, not proof about generated code, external packages, or unscanned runtime behavior.

**Current-state conclusion:** the existing production application does not yet demonstrate the target architecture's single Core admission boundary or a shared Command & History lifecycle. Current direct-save routes are evidence of a production gap; they are not a reason to weaken the approved target boundary.

### B. Architecture interpretation — separate three kinds of authority

1. **Document authority / canonical truth:** Document Core owns the canonical document envelope, Core-owned identity and graph integrity, document-wide invariants, final candidate admission, canonical serialization/version interpretation, and accepted-state hand-off.
2. **Operation orchestration / history authority:** Command & History owns command lifecycle coordination, operation ordering/grouping, reversible command semantics, undo/redo orchestration, history identity and mutation history. It does not own final document admission or engine-domain semantics.
3. **Domain-semantic authority:** E1–E7 own the meaning, validation, and semantic inverse/replay rules of their respective payloads and operations.

**Important precision:** Core is not a passive post-hoc validator. Its owner-approved role is the sole final admission authority for every candidate that can become canonical/accepted document state. However, Core is explicitly not the command dispatcher, operation orchestrator, transaction coordinator, asset manager, or history owner. A producer or Command & History may construct/propose an isolated candidate; it cannot self-certify that candidate as accepted. Core decides admission; Persistence commits only the exact admitted candidate.

### C. External architecture research — corroboration and limits

The following primary references were reviewed as architectural comparisons, not as authority to override the project's owner-approved decisions:

- Microsoft .NET DDD guidance, Aggregate Root: the aggregate root is the only update entry point for its aggregate and guards its consistency invariants. This supports a single authoritative document boundary, but does not mean a separate command-history subsystem must be merged into that root. https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-domain-model
- Microsoft .NET application-layer guidance: commands are requests, may be refused, and are handled by application-layer handlers; handlers coordinate domain objects and persistence while domain logic remains in the domain model. This supports separating command orchestration from Core's document invariants/admission. https://learn.microsoft.com/en-us/dotnet/architecture/microservices/microservice-ddd-cqrs-patterns/microservice-application-layer-implementation-web-api
- ProseMirror Guide: document model, editor state/transactions, transforms, commands, and history are distinct modules. Transactions produce new state; transforms can be inverted/replayed; history observes transactions and stores inverses. This is a useful editor-specific precedent for separation, not a library/design mandate for this Flutter application. https://prosemirror.net/docs/guide/
- Slate History: history stores batches of operations and the selection-before context; undo/redo is provided as a history extension over the editor. https://docs.slatejs.org/libraries/slate-history/history
- Apple UndoManager: an operation recorder accepts registered inverse operations and turns undone operations into redo operations. It illustrates history orchestration as a separate responsibility from the data model. https://developer.apple.com/documentation/Foundation/UndoManager
- Martin Fowler, CQRS: separates update and display models where justified and warns that CQRS adds complexity; it does not require event sourcing or mandate that the document model own the command handler. https://martinfowler.com/bliki/CQRS.html
- Microsoft Azure Event Sourcing: an event store can be the system of record in an event-sourced architecture, but the pattern adds substantial complexity in concurrency, schema evolution, projections and migration. The project should not infer that Command History must become an event store. https://learn.microsoft.com/en-us/azure/architecture/patterns/event-sourcing
- Redux Undo History: a simple past/present/future model is possible when state is immutable and changes are discrete; this is a technique example, not sufficient for the project's multi-engine semantic inverse, asset retention, and Core admission constraints. https://redux.js.org/usage/implementing-undo-history

### D. Comparison of the two candidate interpretations

| Question | Model A — CH orchestrates, Core admits | Model B — Core owns all command dispatch and history |
|---|---|---|
| Consistency with DC-ADM-001 | Directly consistent: Core admission is sole final decision; CH is separate | Conflicts with the explicit statement that admission is not command dispatch/history |
| Engine semantic ownership | Preserved: engines produce/validate their domain changes | High risk of moving engine behavior into Core or making Core a god-object |
| History and inverse/replay | CH owns history orchestration; engines own semantic inverse/replay; Core re-admits result | Core would duplicate CH responsibilities or require a merged system boundary |
| Persistence | Persistence verifies/commits exact Core-admitted candidate | Risk of confusing Core admission with durable transaction ownership |
| Product-specific compound actions | CH coordinates; engine owners define domain semantics; Core checks whole-document invariants | Risk of centralizing unrelated operation semantics and cross-resource effects |
| Compatibility with current approved matrices | Consistent with DC-PLAN-02/03/07/08 and the current shared-system boundary | Requires a new owner-approved architectural change; cannot be inferred from "source of truth" |

**Finding:** Model A is the only model supported by the current owner-approved repository decisions. Model B must not be adopted by interpreting "Document Core is the source of truth" as "Document Core owns every command and history operation."

A more precise formulation is: **Document Core is the sole authority for canonical document truth and final admission; Command & History is the sole shared coordinator for command lifecycle and history; no producer or engine may independently promote a candidate into accepted canonical state or bypass Core admission.**

### E. Boundaries that remain to be proven, not assumed

- Every candidate-producing route (new document, editor mutation/save, embedded-project replacement, generic PDF import, legacy import, backup restore, and any further route found) must converge on the same Core admission authority before accepted persistence.
- The command lifecycle must define when an operation is considered executed, admitted, committed, and history-recorded. These are distinct milestones.
- Persistence owns durable commit, revision/CAS, transaction and reconciliation; a Core ACCEPTED result is not proof of a successful commit.
- Undo/redo creates a new candidate and must pass Core admission; the history cursor must not advance on rejection, confirmed non-commit, or indeterminate commit before reconciliation.
- E6 asset staging/retention/compensation and E7 identity/semantic behavior remain with their respective owners; Core does not absorb these responsibilities.
- The current source does not establish a single atomic transaction across SQLite and asset files. Do not claim such atomicity.
- The direct database delete primitive has no caller established by this bounded scan; complete delete lifecycle and user-facing behavior remain to be traced in the wider lifecycle audit.

### F. Disposition and next action

This round is an evidence-backed architecture reconciliation, not a new owner decision or an amendment to DC-ADM-001. It does not close Document Core, Persistence, or Command & History; it does not resolve all DEC-CS-CH decisions; it does not supply E1–E7 owner attestations.

**Gate status unchanged:** G2 remains closed only for L1 ownership/architecture; G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD. No G4 transition.

**Next bounded action:** continue the already-authorized G3 technical discovery by preparing the assistant-attributed E1–E7 inverse/replay declaration drafts and reconciling the complete mutation-route inventory against the Core admission and Persistence hand-off. Do not redesign the approved authority split, freeze APIs/payloads, change schema, implement commands, author/execute tests, or lift the hold without the required gates and owner authorization.


---

## G3 Round 12 — E1–E7 technical declaration drafts and cross-system implications (2026-12-01)

The G3 worksheet now contains seven assistant-prepared, non-owner-attested inverse/replay drafts across the eight required dimensions. They are recommendations, not new contracts or approvals.

E1 owns page-space geometry; E2 logical text source/structure; E3 AST/matrix topology; E4 construction graph/constraints/dependencies; E5 accepted chemistry source/decisions; E6 AssetId/byte retention but not the consumer's semantic inverse; E7 logical question hierarchy/order/marks/content/media. Derived views, fragments and rendering remain derived.

The compound scenarios require coordinated outcomes without collapsing ownership: CH groups/orchestrates; engines own domain semantics; Core makes final admission; E6 owns byte retention; Persistence owns durable commit/reconciliation.

These drafts do not upgrade evidence statuses or satisfy owner-attestation intake. Actual declarations remain 0/7. No tests were authored/executed; no API/schema, migration, code, CI/APK, device, PDF/print or G4 work is authorized.

**Next bounded action:** complete the mutation-route inventory and reconcile creation, editor mutations, imports, restore, deletion and asset operations with Core admission, Persistence commit and E6 retention.


---

## G3 Round 13 — complete bounded production mutation-route inventory (2026-12-01)

**Scope/method:** Re-fetched the live branch head after Round 12 and enumerated all 19 production Dart files under lib/ from the recursive repository tree. Inspected all 19 files for document mutations, database writes/deletes, asset/file operations, import/restore paths, and editor-state transitions; then expanded the relevant source ranges. Static source inspection only. No test source was executed and no runtime behavior is inferred beyond the inspected code.

### A. Candidate document-state mutation routes

| Route | Source evidence | Current behavior / architecture finding |
|---|---|---|
| New document creation | exam_home_page.dart:32–45 | Constructs an ExamDocument and calls ExamDatabase.save directly before opening the editor. Candidate creation bypasses any evidenced Core admission boundary. |
| Editor element edits/additions | exam_editor_page.dart:351–375, 787–896 | _setElements mutates the in-memory page and invokes _save; question editing rebuilds logical question groups/pages then saves. |
| Question deletion | exam_editor_page.dart:899–917 | onDelete removes all fragments for a logical questionGroupId from in-memory pages, marks dirty and saves. This is a real document mutation route; no shared command/history boundary is evidenced. |
| Page addition/deletion | exam_editor_page.dart:924–975 | _addPage appends a page and saves; _deleteCurrentPage removes the selected page after confirmation and saves. |
| Sheet metadata / logo | exam_editor_page.dart:70–74, 97–123, 130–193, 1094–1128 | Metadata blur can save; sheet settings are replaced and saved; logo pick copies a file into app storage, changes logo_path and saves; restore-default-logo changes settings and saves. |
| Embedded editable-project PDF restore | exam_editor_page.dart:196–280, 378–425 | Reads embedded project payload and assets, reconstructs pages/settings, replaces editor state and saves through _save. |
| Generic PDF import | exam_editor_page.dart:378–585 | Copies original PDF, renders page images, extracts text elements, constructs pages, replaces or inserts pages, then saves. This is a compound document-plus-filesystem mutation route. |
| Legacy import | legacy_import_service.dart:85–190 | Converts legacy rows/questions to new models and calls ExamDatabase.save for each imported document. Legacy IDs are reused as document IDs; conflict replacement is explicit in comments. |
| Backup restore | backup_service.dart:58–110 | Extracts image/PDF/logo bytes into app directories, rewrites document JSON paths, then saves each restored document individually. No batch atomicity across all documents/assets is evidenced. |

**Editor save boundary:** exam_editor_page.dart:97–123 constructs the current document snapshot and calls ExamDatabase.instance.save(_document()). A queued save prevents overlapping editor save calls within this widget, but it is not a shared command lifecycle, Core admission receipt, document revision check, or cross-store transaction.

### B. Asset/file mutation and non-document operations

- Logo import copies a picked file into the Branding directory and stores its filesystem path in sheet settings (exam_editor_page.dart:130–162). Default-logo restoration changes the stored setting; this bounded scan did not establish deletion/garbage collection of the prior copied file.
- Generic PDF import writes an app-owned original PDF and page-background PNGs before the final document save (exam_editor_page.dart:378–585). A complete rollback/orphan-cleanup protocol is not evidenced in the inspected route.
- Embedded-project restore writes restored asset files and logo files, then stores their paths in the reconstructed document (exam_editor_page.dart:196–280).
- Backup creation reads referenced image/PDF/logo files and embeds their bytes into a backup package (backup_service.dart:20–55); this is export/read behavior, not a canonical document mutation.
- Backup restore writes extracted asset files before each document save (backup_service.dart:58–110); interruption can therefore leave files or partially restored documents unless a later recovery/cleanup path exists. No such atomic cross-store protocol was evidenced in this scan.
- Legacy import writes a temporary database file and deletes that temporary file in finally (legacy_import_service.dart:31–74, 200); the imported document itself is separately saved through the raw database method.
- PDF export reads referenced files and writes an output PDF/portable payload (exam_pdf_export_service.dart:40–104); it is an output operation, not a canonical document mutation.
- App language/theme preference writes are settings state, not ExamDocument state; they do not establish the shared document command/history boundary.

### C. Persistence primitives and delete gap

- ExamDatabase.save accepts a raw ExamDocument and performs insert with ConflictAlgorithm.replace (exam_database.dart:47–50). No Core admission receipt, expected revision/CAS, or admitted-candidate verification is present in this method.
- ExamDatabase.delete(id) issues a direct row delete (exam_database.dart:59–61). Across the bounded scan of all 19 production Dart files, no production caller of this document-delete primitive was found. The temporary legacy import database deletion is a separate file cleanup operation.
- The scanned production source still does not evidence a shared Command, Undo, Redo, or history subsystem.
- Asset references remain filesystem-path based in the inspected production flows; no production AssetId registry/retention/reference-accounting mechanism was found in these 19 files. This is a bounded source observation, not proof about generated code, external packages or unscanned runtime behavior.

### D. Route-to-authority disposition

1. All candidate document mutations must converge on Document Core's sole final admission decision before becoming accepted canonical state. Current create/editor/import/restore/legacy routes do not demonstrate that convergence.
2. Command & History must coordinate accepted command lifecycle and logical grouping, but must not absorb engine semantics or Core admission.
3. Persistence must durably commit/reconcile the exact admitted candidate; current raw replace-style save does not evidence the target receipt/revision boundary.
4. E6 must own future stable asset identity, byte retention and compensation; current path-based copies and restore writes do not establish that lifecycle.
5. Export-only PDF/backup creation should remain distinguished from mutations; importing/restoring from those artifacts is a candidate mutation route.
6. Document deletion is a known primitive but its production user-facing route/lifecycle is not established in this scan.

**Limits:** This is a complete bounded scan of the 19 production Dart files in lib/ at the verified branch head, not a claim about generated code, dependency internals, all test fixtures, runtime behavior, or unreferenced entry points. No tests were run.

**Disposition:** This expands the evidence inventory only. It does not close Core/Persistence/G3, change any owner decision, or authorize API/schema, migration, code, tests, CI/APK, device, PDF/print validation or G4. G3 remains IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Command & History implementation PHASE HOLD.


---

## G3 Round 14 — route-to-five-system dependency reconciliation (2026-12-01)

**Purpose:** Convert the Round 13 mutation-route inventory into a bounded dependency map across the five shared systems and the relevant domain owners. This is a source-backed planning map, not a frozen command matrix, API contract, or approval of implementation sequencing.

### 14.1 Route dependency matrix

| Route | Mutation/domain responsibility | Document Core | Command & History | Persistence | E6 Assets | Page Flow / PDF & Print | Current evidence / unresolved boundary |
|---|---|---|---|---|---|---|---|
| R01 New document | Document creation; page/document identity | Final admission required | Creation lifecycle/grouping required | Durable create required | None evidenced | No output route | Current home page saves raw document directly; Core receipt and revision hand-off absent in inspected method. |
| R02 Question add/edit/reflow | E7 logical question; current content is stored as question text | Admit whole candidate and enforce document invariants | One logical accepted operation; grouping/inverse supplied by E7 | Commit exact admitted candidate | None evidenced in this path | Page Flow recomputes logical fragments/order | Current editor rebuilds question segments/pages and saves directly; semantic E7 undo contract remains incomplete. Do not infer current E2 engine integration from a string field. |
| R03 Question delete | E7 logical question deletion | Admit candidate after relationship/identity checks | Coordinate one delete operation and its inverse | Commit accepted candidate | Must retain any referenced assets if question relationships include them; current route has no visible E6 handling | Recompute affected question flow | Current onDelete filters fragments by questionGroupId then saves; no shared history path evidenced. |
| R04 Page add/delete | Page/document structure; E1 and CS-03 boundary | Admit page graph/identity and document invariants | Coordinate page operation and history boundary | Commit page structure | Preserve assets referenced by deleted page if any | CS-03 owns page order/flow policy; E1 owns page workspace interaction | Current editor appends/removes ExamPage and saves. Exact E1 vs Page Flow vs Core ownership and asset cleanup are not fully evidenced. |
| R05 Sheet metadata / logo | Document settings fields plus logo relation | Admit only fields owned by canonical document contract | Coordinate metadata/logo replacement as accepted operation | Commit settings and references | Logo bytes/identity/retention and prior-file cleanup | PDF & Print consumes accepted header/logo settings | Current path copies logo file and stores filesystem path; field allowlist, stable AssetId and cleanup are not established here. |
| R06 Embedded editable-project PDF restore | Import/restore candidate and embedded assets | Sole final admission of reconstructed document | Coordinate restore as a compound operation | Commit exact accepted document; recovery boundary needed | Restore and retain embedded bytes/IDs | PDF & Print import format; Page Flow validates pages/fragments | Current code writes restored files, replaces editor state and saves; no shared admission or cross-store transaction evidenced. |
| R07 Generic PDF import | Imported page/content candidate | Admit complete imported document candidate | One logical import operation; failure/cancel boundary | Commit accepted candidate and reconcile partial storage | Own imported page-background bytes and retention | PDF & Print extraction/import; Page Flow page order/overflow; E1 placement if relevant | Current code copies original PDF and writes page PNGs before editor save; rollback/orphan cleanup and atomicity unresolved. |
| R08 Legacy import | Legacy adapter and mapped document/question content | Validate/admit each constructed candidate | Coordinate import operation(s), duplicate/re-import semantics and history policy | Own legacy DB access, durable saves and compatibility/recovery | Only if legacy assets are in scope; not established by this route | Page Flow validates mapped page structure; PDF output not part of import | Current importer directly saves each mapped document; stable legacy ID replacement is present; admission and batch failure semantics unresolved. |
| R09 Backup restore | Restore documents and embedded asset bytes | Admit each reconstructed document candidate | Coordinate restore lifecycle and decide history lifetime; do not assume one global undo | Durable document restore and recovery across multi-document sequence | Own byte extraction, stable identity, retention and compensation | Imported page structure/flow validation; PDF output separate | Current restore writes assets and saves documents one by one; no batch atomicity or cross-store rollback evidenced. |
| R10 PDF/backup export | Read-only snapshot/export | Must supply accepted canonical snapshot if snapshot consistency is required | Not a document mutation; no history entry | Read stable saved/current snapshot as defined by output contract | Resolve/read referenced bytes without changing identity | PDF & Print / backup export owns output fidelity/package | Current export reads document/files and writes output artifact; snapshot consistency contract remains to be verified. |
| R11 Document delete | Document lifecycle delete | Core policy for identity/reference closure must be known | If exposed, coordinate delete/history policy and whether recoverable | Persistence delete/recovery/retention owner | E6 must retain/release referenced bytes safely | Page Flow/output consequences only if needed | Database delete primitive exists; no production caller found in the bounded lib/ scan. User-facing route is NOT FOUND IN INSPECTED SCOPE. |
| R12 Temporary legacy-file cleanup | Temporary import DB file, not ExamDocument | Not a document candidate | Not a document command | Temporary-file cleanup | None evidenced | None | Legacy importer deletes temporary DB file in finally; distinguish from deleting imported documents. |
| R13 Editor-local transient changes | Caret/selection/dialog/preview and unfinished interactions | Not admitted unless promoted to canonical candidate | Not history by default | No persistence unless committed | Staged assets may require cleanup | Render/layout preview only | Current source has transient UI state and editor-local dirty/save behavior; exact promotion boundary remains to be specified per engine. |

### 14.2 Dependency rules and unresolved contracts

1. **Core admission is universal for canonical document candidates.** It applies to create, editor mutation, import and restore; it does not apply to output-only export artifacts as if they were document mutations.
2. **CH orchestration is universal for accepted command lifecycle, not for every UI state change.** Transient selection/caret/preview is excluded unless an approved product contract promotes it.
3. **Persistence owns durability, not admission.** Save success, revision/CAS, multi-document restore, rollback/reconciliation and document deletion remain Persistence questions.
4. **E6 owns bytes and AssetId lifecycle, not the meaning of question/text/geometry relationships.** Any history-reachable asset must remain available; current filesystem-path routes do not demonstrate this target.
5. **CS-03 Page Flow owns logical page flow/fragments/overflow.** E1 owns workspace interaction and placement semantics. Page add/delete and imported page structure require explicit boundary reconciliation; do not collapse these responsibilities.
6. **CS-04 PDF & Print owns import/export format behavior and output fidelity where specified.** Import is a document candidate mutation; export is a read/output path. They must not be conflated.
7. **E7 owns question/part semantics and logical question deletion/order.** Current page fragments are derived; deleting fragments by group ID is implementation evidence, not proof of complete semantic question ownership.
8. **Current editor _save is a local persistence call, not a Command & History service.** Its save queue prevents overlapping calls within one widget only; it does not prove cross-route serialization, admission, or transactionality.

### 14.3 Dependency blockers requiring later owner/design gates

| Dependency | Current state | Why it matters | Resolution gate |
|---|---|---|---|
| Core admission receipt and exact accepted-candidate hand-off | BLOCKED / not evidenced in production source | Every candidate route must use one final admission decision | Document Core L1/L2 technical design and owner acceptance |
| Persistence revision/CAS, commit result and reconciliation | BLOCKED / not evidenced by current save primitive | CH must know whether candidate became durable before history advances | CS-02 Persistence contract/design gate |
| E6 AssetId, byte integrity, retention and compensation | BLOCKED / current production paths are filesystem-path based | Restore/undo must resolve exact prior bytes without premature purge | E6 contract and CS-02 cross-store design gate |
| E7 question/part inverse and identity semantics | PARTIAL | Question add/edit/delete/reorder cannot be safely history-planned from fragments alone | E7 declaration/owner review and E7 contract gate |
| CS-03 page identity/order/fragment contract | OPEN / boundary not fully traced | Page add/delete/import and question reflow cross page structure and derived fragments | CS-03 audit/design gate |
| CS-04 PDF import/export snapshot contract | OPEN / source routes observed, full contract not adjudicated | Embedded restore and generic import mutate documents; export must read a consistent snapshot | CS-04 audit/design gate |
| User-facing document deletion lifecycle | NOT FOUND IN INSPECTED SCOPE | Database primitive alone does not define deletion, recovery or asset release | Persistence/owner scope decision |
| Multi-document backup restore atomicity | NOT EVIDENCED | Current code saves sequentially after writing files | Persistence + E6 recovery/compensation gate |

**Disposition:** This is the current route-to-system dependency map, not a closure of G1/G3 or any shared-system audit. It does not create confirmed runtime behavior beyond source evidence, freeze the future mutation-to-command matrix, or authorize API/schema, transaction, migration, production code, tests, CI/APK, device, PDF/print validation or G4. Gate status remains unchanged.


---

## G3 Round 15 — live owner-request and blocker intake verification (2026-12-01)

**Live GitHub records re-fetched after Round 14:**
- E1–E7 evidence requests #5–#11: all remain OPEN; each has one comment only, the G3 inverse/replay supplemental request authored by the project integration account. No owner/delegate response comment is present.
- Project Owner routing request #16: remains OPEN with one comment only, the routing request authored by the project integration account. No owner/delegate decision or named responding delegate is recorded.
- Command & History request #14: remains OPEN with zero comments at this verification.
- No accountable delegate, response window or due date can be established from these records. Do not label any owner late/non-responsive.

**Intake result:** actual E1–E7 owner declarations remain 0/7 NOT RECEIVED. Assistant-prepared drafts in Round 12 do not count as owner responses. OER-CH-01 remains open; the implementation hold is unchanged.

**Disposition:** live-record confirmation only. No new owner decision, approval, API/payload, implementation, test, or gate closure. G3 remains IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core/Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

 
---

## G3 Round 16 — live technical-blocker issue verification (2026-12-01)

**Live GitHub records re-fetched:** Issues #17–#20 all remain OPEN with zero comments:
- #17 Persistence — COMMIT_INDETERMINATE reconciliation and durable commit proof.
- #18 Document Core — admission-receipt identity and exact-candidate binding.
- #19 Command & History — unresolved-command lifecycle and post-commit history-publication recovery.
- #20 Project Owner — policy when document commit succeeds but History is unavailable.

No owner response, assignee, due date or accepted resolution is recorded in these four issues. Their creation is not evidence of a solution. The earlier OER checks also remain unchanged: E1–E7 #5–#11 have no owner response; Project Owner #16 has no delegate-routing decision; OER-CH-01 #14 remains open.

**Blocker reconciliation:** the route map and technical drafts do not resolve BLK-CH-G3-01 (indeterminate commit), -02 (post-commit history publication), -03 (exact candidate/receipt binding), -04 (E6/compound side effects), or -05 (retry/rebase/idempotency). The live issue set confirms #17–#20 remain unanswered; BLK-CH-G3-04 additionally remains dependent on E6 and engine inverse/replay declarations.

**Disposition:** G3 remains PARTIAL / IN PROGRESS. BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD; no G4. No interface, retry policy, transaction protocol, or owner decision is inferred.


---

## G3 Round 17 — BLK-CH-G3-03 exact-candidate / admission-receipt reconciliation (2026-12-01)

**Question:** Which parts of exact-candidate admission and Core receipt binding are already owner-approved, which are design-only, and which remain unresolved or absent in production?

### A. Binding owner-approved architectural principles

DC-ADM-001 §§1–4 establishes:
- Document Core alone issues the final admission decision.
- Producers cannot self-certify acceptance.
- Persistence may store a document as accepted only when the exact candidate being committed is bound to a valid Core admission decision.
- The accepted snapshot must be immutable or safely isolated; any change invalidates prior admission.
- Persistence must verify the committed bytes/revision are the same candidate covered by the decision, with concurrency/transaction semantics preventing a check-then-write race.
- New creation, editor mutation, legacy import, backup restore and any additional candidate-producing route are within the admission boundary.

These are binding architectural obligations, not optional implementation suggestions.

### B. Owner-approved design baseline, not a frozen implementation contract

DAC-DC-001 v0.1 is explicitly OWNER-APPROVED ENGINEERING BASELINE — DESIGN ONLY; IMPLEMENTATION NOT AUTHORIZED. It elaborates:
- Candidate snapshot, document/candidate identity, conditional base revision, schema identity/version, source kind and validation context.
- Core-derived content fingerprint; producer-supplied digest is not trusted.
- Admission Receipt concept binding decision, document/candidate identity, schema, candidate revision/snapshot identity, fingerprint, policy/validator versions, validator attestations and provenance.
- Persistence commit-time checks for receipt issuer/outcome, identity, schema, fingerprint, unchanged candidate, validation context and expected base revision.
- Conceptual outcomes ACCEPTED/REJECTED/BLOCKED and COMMITTED / receipt-invalid / candidate-mismatch / revision-conflict / storage-failure / commit-indeterminate.

This is approved for continued design work only. It is not a concrete Dart API, cryptographic token, digest algorithm, schema, revision storage model or transaction implementation.

### C. Explicitly unresolved by the approved design baseline

1. Canonical snapshot serialization rules and content fingerprint algorithm.
2. Concrete immutable snapshot representation and how mutation-after-admission is prevented/enforced.
3. Concrete receipt/capability representation and issuer-verification mechanism.
4. Persistence revision storage model, compare-and-swap/transaction strategy and exact commit-time enforcement.
5. Authoritative proof/lookup key and idempotent reconciliation for COMMIT_INDETERMINATE (BLK-CH-G3-01).
6. Atomic publication/recovery if durable commit succeeds but history publication fails (BLK-CH-G3-02).
7. Operation identity/correlation is recommended for traceability, but its issuer, uniqueness and idempotency semantics are not frozen (related BLK-CH-G3-05 / Issue #19).
8. No production implementation evidence proves the conceptual receipt or exact-candidate checks.

### D. Current production comparison

The Round 13 scan found ExamDatabase.save accepts raw ExamDocument and uses ConflictAlgorithm.replace (exam_database.dart:47–50). The observed create, editor, legacy-import and backup-restore routes call that raw save path. No receipt verifier, candidate fingerprint check, expected-base-revision check or Core admission hand-off is evidenced in the inspected production sources. This is a source-level gap, not a runtime test result.

### E. BLK-CH-G3-03 disposition

**PARTIALLY RESOLVED AT PRINCIPLE/DESIGN LEVEL; OPEN AT ENFORCEABLE CONTRACT AND PRODUCTION EVIDENCE LEVEL.**

The architectural obligation and conceptual receipt/candidate-binding design are not missing. The exact technical representation, concurrency-safe enforcement and production no-bypass proof remain open. Do not re-open the approved ownership split, and do not invent the missing API fields, hash algorithm, token or database revision schema.

**Required evidence before closure:** owner-approved detailed contract for canonical snapshot/fingerprint and receipt capability; Persistence commit-time verification and revision/concurrency semantics; source-level all-route enforcement; later authored/executed tests for mutation-after-admission, wrong candidate/document, stale receipt, bypass, and concurrent commit. The latter are later implementation/verification evidence, not available now.

**Status:** BLK-CH-G3-03 remains OPEN; G3 PARTIAL / IN PROGRESS; CS01-L1-002 PARTIAL/BLOCKED at exact contract level; CS01-L1-005 BLOCKED; no G4. No code/schema/API/migration/tests/CI/device/PDF/print work.

---

## G3 Round 18 — BLK-CH-G3-01 / -02 / -05 contract-boundary adjudication (2026-12-01)

**Question:** Which recovery, publication, retry, rebase and idempotency rules are already binding or approved, which are only design recommendations, and which remain genuinely unspecified?

**Evidence boundary:** Static review of the current branch documents and live owner-facing Issues #17–#20. Reconciled against:
- `DOCUMENT_ADMISSION_CONTRACT_PROPOSAL.md` (DAC-DC-001 v0.1), §§4–7 and §§9.1–9.4, 10–13.
- `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md`, CH-PLAN-01…03, PERS-PLAN-01…04, and its owner-approved history-policy addendum.
- `PHASE-2_DOCUMENT_CORE_ADMISSION_AUTHORITY_DECISION.md` (DC-ADM-001).
- Shared Systems Functional Audit Register, G3 Rounds 14–17.
- Live issue bodies #17 (Persistence), #18 (Document Core), #19 (Command & History), and #20 (Project Owner). All four remain OPEN; no owner response or assignee was found. Issue creation is not a resolution.

### 18.1 Binding rules already established

1. **Admission and durability are separate outcomes.** Core's ACCEPTED decision is not proof of commit. Persistence must commit the exact admitted candidate and independently report its durable outcome.
2. **Exact-candidate binding is mandatory.** The accepted snapshot must be immutable or safely isolated. Persistence's commit-time checks must bind the receipt to document/candidate/schema identity, exact fingerprint/content, validation context and expected base revision, within the transaction or concurrency-safe commit protocol.
3. **No blind retry after uncertainty.** DAC-DC-001 §9.3 classifies COMMIT_INDETERMINATE separately and requires reconciliation before retry. A timeout/process interruption cannot be treated as COMMITTED or NOT COMMITTED by assumption.
4. **No silent stale overwrite.** A revision conflict requires reload/rebase and a new Core admission attempt for the resulting candidate. The exact semantic rebase/merge algorithm is not established.
5. **History cursor follows confirmed durable commit.** Undo/Redo candidates must pass fresh Core admission and Persistence commit; rejection, blocked admission or confirmed non-commit leaves the cursor unchanged. An indeterminate outcome freezes cursor movement pending reconciliation.
6. **History lifetime policy is already owner-approved at product level.** The Four-Systems Matrix addendum records per-open-document-session in-memory history: save preserves the current session history; close discards it; reopen starts a new session; L1 does not require persisted history or process-restart restoration. This policy does not specify how to recover an in-process publication failure after a successful commit.

### 18.2 BLK-CH-G3-01 — COMMIT_INDETERMINATE reconciliation

| Item | Adjudication |
|---|---|
| Required outcome classes | COMMITTED / NOT COMMITTED (including proven rollback) / COMMIT_INDETERMINATE are conceptually distinguished by the Persistence design; exact proof rules are not frozen. |
| Retry rule | Binding safety rule: do not retry while indeterminate. If reconciliation proves COMMITTED, do not issue a second write for that same completed operation. If it proves NOT COMMITTED, any retry still depends on the operation identity, candidate/receipt validity and current base revision. |
| Exact commit proof | Must identify the exact Core-admitted candidate and durable revision, not merely a matching document ID or a later current document. |
| Still missing | Authoritative durable lookup key; commit linearization/durability point; read-back/receipt proof after crash; historical commit proof if a later revision has already superseded it; idempotent reconciliation semantics; failure-injection evidence. |
| Ownership | Persistence owns durable status and reconciliation; Core supplies candidate/receipt guarantees; Command & History supplies operation/correlation identity and unresolved lifecycle. |

**Disposition:** OPEN / CRITICAL. The design establishes that reconciliation is mandatory before retry, but does not specify how to prove the outcome. No outbox, journal, event store, transaction protocol, lookup key or receipt shape is selected.

### 18.3 BLK-CH-G3-02 — durable commit followed by History-publication failure

**Binding boundary:** Once Persistence has confirmed COMMITTED, the document is durably committed. Command & History cannot relabel that result as an uncommitted operation or assume that a database rollback can reverse it. The history cursor must not advance unless the corresponding history transition is safely published. The session-only history policy means history is not required to survive close/reopen, but it does not make an in-session publication failure harmless.

**Safety recommendation — NOT AN APPROVED CONTRACT:** If publication fails after confirmed commit, place the affected history session in a non-mutating/reconciliation-required condition until its relationship to the committed revision is resolved. Do not permit further commands to build on an uncertain history cursor. This is a fail-safe recommendation only; exact session state, recovery action and user-visible policy require the CH technical contract and Project Owner decision.

**Still missing:** definition of History preparation versus publication; atomicity/visibility boundary; duplicate-publication prevention; exact commit-revision link; recovery after process interruption; treatment of pending/unsaved work; whether session invalidation or controlled close/reopen is acceptable; and owner-approved user-visible distinction between “document committed” and “history unavailable/reinitialized”.

**Decision order:** CH and Persistence must first evidence viable technical recovery options. Only then can Issue #20 ask the Project Owner to choose or defer the product/session policy. The Project Owner is not being asked to invent a transaction or history mechanism.

**Disposition:** OPEN / CRITICAL. No outbox, pre-publication staging, session reset, rollback, compensation or automatic recovery behavior is approved by this round.

### 18.4 BLK-CH-G3-05 — retry, rebase and idempotency

| Scenario | Established rule | Unresolved contract |
|---|---|---|
| Core REJECTED/BLOCKED | No Persistence commit; no accepted-state/history transition | Error/result propagation and command terminal state |
| Persistence proves rollback / NOT COMMITTED | Do not report success; source accepted state remains unchanged | Whether the same operation/receipt may be retried; retry classification and attempt identity |
| Duplicate delivery, same operation + same candidate | Must not create duplicate durable effects or duplicate history publication | Authoritative idempotency key, deduplication store/lifetime and exact replayed result |
| Same operation identity + different candidate | Must not be silently treated as the same successful operation | Conflict/rejection behavior and identity issuer/uniqueness guarantees |
| COMMIT_INDETERMINATE | Reconcile before any retry; no blind second write | Durable lookup and reconciliation contract (BLK-CH-G3-01) |
| REVISION_CONFLICT | No silent overwrite; reload/rebase and re-admit resulting candidate | Domain-aware merge/conflict policy, operation identity after rebase, and whether this is a new operation |
| A later revision exists before reconciliation | Current document ID/state alone cannot prove which earlier candidate committed | Durable historical commit proof and relation to current revision |

**Important distinction:** a confirmed non-commit, an indeterminate commit, and a stale-revision conflict are three different conditions. They must not share a generic “retry save” path. Rebase creates a changed candidate and therefore requires a new admission attempt; whether the user intent is retained as the same logical operation or a new operation is not yet defined.

**Disposition:** OPEN / CRITICAL. The no-blind-retry/no-silent-overwrite direction is established; operation identity, idempotency, retry eligibility, receipt reuse and rebase semantics remain unresolved.

### 18.5 Live issue and evidence status

- #17 Persistence: OPEN; no owner answer. Required: commit proof and indeterminate reconciliation.
- #18 Document Core: OPEN; no owner answer. Required: receipt identity and exact-candidate guarantees.
- #19 Command & History: OPEN; no owner answer. Required: stable operation identity, unresolved lifecycle and history publication recovery.
- #20 Project Owner: OPEN; no owner answer. Product decision is sequenced after technical recovery options, not before them.
- E1–E7 owner declarations remain 0/7; this round does not alter engine attestations.

### 18.6 Round 18 disposition and next bounded action

- BLK-CH-G3-01: **OPEN / CRITICAL — reconciliation obligation established; proof mechanism absent.**
- BLK-CH-G3-02: **OPEN / CRITICAL — commit/history separation established; publication recovery and product policy absent.**
- BLK-CH-G3-05: **OPEN / CRITICAL — safety distinctions established; operation identity/idempotency/retry/rebase contract absent.**
- BLK-CH-G3-03 remains OPEN at concrete receipt/enforcement level; Round 18 does not reopen or weaken its binding principles.
- BLK-CH-G3-04 remains OPEN for E6/compound side effects and owner inverse/replay inputs.
- G3 remains PARTIAL / IN PROGRESS; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core and Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

**Next bounded action:** perform a focused source-evidence pass on the Persistence contract and current database/backup/restore write paths to determine whether any existing durable revision, transaction, commit receipt, journal or recovery primitive can satisfy even part of BLK-CH-G3-01/-02. Record absent evidence as absent only within the inspected scope. Do not select a new mechanism or ask the Project Owner to choose among technical designs before that pass.

**Prohibitions unchanged:** no API/payload freeze, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF or print work.

---

## G3 Round 19 — bounded production Persistence capability audit (2026-12-01)

**Scope/method:** Re-fetched the current branch after Round 18; inspected all 19 production Dart files under `lib/**/*.dart` for explicit database transactions, batches, revision/generation fields, commit results, idempotency/operation IDs, journals/outboxes, compare-and-swap, rollback/recovery primitives, and direct document writes. Expanded the relevant database, editor, creation, legacy-import and backup-restore sources. Also inspected `test/exam_database_test.dart` as authored specification evidence only. Static source review; no tests executed and no runtime behavior inferred.

### 19.1 Persistence primitives actually present

| Capability | Source evidence | Finding |
|---|---|---|
| Database engine/schema | `lib/data/exam_database.dart:10–36` | SQLite opened at schema version 2. The table stores document ID, title, subject, grade, created_at, schema_version and document_json. |
| Migration | `exam_database.dart:30–34` | Only observed migration is v1→v2 adding the grade column. |
| Save | `exam_database.dart:47–51` | `save(ExamDocument)` accepts a raw model and executes `insert` with `ConflictAlgorithm.replace`; it returns `Future<void>` and exposes no commit receipt, revision, candidate fingerprint or operation identity. |
| Read/reopen | `exam_database.dart:53–56`; `39–45` | `all()` reads rows; `close()` closes the cached connection. Neither is a historical commit-reconciliation API. |
| Delete | `exam_database.dart:59–62` | A direct row-delete primitive exists. No production caller was found in the inspected `lib/` scope. |
| Explicit transaction/batch | All 19 production Dart files | No explicit `db.transaction`, batch, savepoint or multi-step database transaction call was found in the bounded scan. This does not negate SQLite's internal atomicity for an individual statement; it means no application-level transaction protocol is evidenced. |
| Revision/CAS/journal/outbox/idempotency | All 19 production Dart files | No persisted document revision/generation, expected-base-revision comparison, CAS, commit journal/outbox, durable operation key, idempotency ledger or commit-status lookup was found. |
| Recovery/rollback | All 19 production Dart files | No application-level commit reconciliation, rollback/recovery coordinator or durable proof of a prior commit was found in the inspected production scope. |

### 19.2 Direct route evidence

- **New document:** `lib/features/exams/exam_home_page.dart:36–49` constructs a document and calls `ExamDatabase.instance.save(doc)` directly.
- **Editor save:** `lib/features/editor/exam_editor_page.dart:87–124` constructs a fresh model and calls raw save. Its `_saving/_saveQueued` flags serialize/coalesce calls only within that editor widget; they do not establish a cross-route revision or idempotency contract.
- **Legacy import:** `lib/data/legacy_import_service.dart:93–190` iterates legacy rows and saves each constructed document individually. The observed loop has no enclosing application transaction or batch commit.
- **Backup restore:** `lib/data/backup_service.dart:75–108` writes extracted image/PDF/logo files before saving each reconstructed document, then increments the imported count. No rollback/cleanup path for already-written assets or already-saved earlier documents is evidenced in this method. The current paths are filesystem paths, not stable E6 AssetIds.
- **Document deletion:** `ExamDatabase.delete` exists, but no user-facing production caller was found in the bounded `lib/` scan. The delete lifecycle and asset retention/release remain unestablished.

### 19.3 Test-source evidence (not execution)

`test/exam_database_test.dart:30–82` defines a SQLite create/save/reopen/update/replace/delete integration test. It proves the intended scope of that authored test only; it does not cover receipt verification, revisions/CAS, commit-indeterminate fault injection, duplicate delivery, idempotency, multi-document atomicity, asset compensation, history publication or crash recovery. No test command was run in this round.

### 19.4 Consequences for the three blockers

- **BLK-CH-G3-01:** current inspected production Persistence has no evidenced durable lookup key, commit receipt, revision history or read-back proof for an earlier exact commit after timeout/crash. The current `save` API cannot distinguish COMMITTED / NOT COMMITTED / COMMIT_INDETERMINATE as required by DAC-DC-001. OPEN / CRITICAL.
- **BLK-CH-G3-02:** no shared History service, durable commit-to-history correlation, publication record, deduplication or recovery mechanism is evidenced in the inspected production source. The session-only policy remains product-level only and does not provide in-session recovery. OPEN / CRITICAL.
- **BLK-CH-G3-05:** no operation identity, idempotency key/ledger, expected revision or conflict/rebase mechanism is evidenced. `ConflictAlgorithm.replace` is not a substitute for idempotency or stale-write protection. OPEN / CRITICAL.

### 19.5 Source-vs-target reconciliation

The PERS-PLAN-01…04 requirements remain valid target obligations. The current implementation provides limited SQLite CRUD and basic save/reopen only. PERS-PLAN-01 exact accepted-candidate commit/revision/concurrency, PERS-PLAN-03 coordinated document/asset restore, and PERS-PLAN-04 crash/recovery remain absent in the inspected production paths. The current source gap does not justify weakening those requirements or selecting an implementation mechanism in this audit.

**Limitations:** this is a bounded static inspection of all 19 production Dart files in the current `lib/` tree, not a proof about SQLite internals, platform filesystem guarantees, uninspected external/plugin code, or runtime failure behavior. The test tree was inspected only for the one relevant database test; no full test-source audit was performed.

**Round 19 disposition:** the requested source-evidence pass found no existing production primitive that materially resolves BLK-CH-G3-01/-02/-05. No new architecture mechanism is selected; no status is upgraded.

**Gate/status:** G3 PARTIAL / IN PROGRESS; BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; BLK-CH-G3-03/-04 OPEN; CS01-L1-004 PARTIAL; CS01-L1-005 BLOCKED; Document Core/Persistence OPEN; Command & History implementation PHASE HOLD; no G4.

**Next bounded action:** complete the evidence adjudication by comparing the five unresolved G3 blockers against the explicit G3 exit conditions and owner-request status, then identify whether any remaining audit work can be completed without owner responses. Do not create another technical mechanism proposal or move to G4 while critical contract owners remain unresolved.

---

## G3 Round 20 — formal gate-exit and owner-evidence reconciliation (2026-12-01)

**Question:** After Rounds 11–19, can G3 exit, can any L1 requirement be treated as closed, and what work remains independently executable without owner responses?

### 20.1 Controlling gate rules

The execution plan's G3 exit condition has two parts:
1. Critical dependencies are confirmed or recorded as blockers with accountable owners and resolution gates; independent work is identified.
2. No unresolved ambiguity may remain if it changes ownership, state integrity or the implementation plan.

The second condition is not satisfied. Rounds 18–19 establish that exact commit reconciliation, post-commit History publication recovery, and retry/idempotency/rebase still lack enforceable contracts and production primitives. These are state-integrity and sequencing questions, not low-impact details. Role-level accountability and issue records do not substitute for the missing technical decisions or named owner evidence.

### 20.2 Requirement disposition cross-check

| Requirement | Current disposition | What is established | What still prevents technical closure |
|---|---|---|---|
| CS01-L1-001 | Defined at G2 architecture level | DEC-CH-G2-01; owner boundaries and governed canonical-mutation route | Production route conformance and later acceptance remain unproven |
| CS01-L1-002 | PARTIAL / BLOCKED | Conceptual producer → CH → Core admission → Persistence commit route | Exact command/result/error and candidate/receipt/revision binding are not frozen or enforced |
| CS01-L1-003 | Defined at minimum G2 architecture level | DEC-CH-G2-02; per-open-document-session history, identity/order/document association and logical grouping boundary | Detailed entry representation, grouping/coalescing, cursor/redo-branch and resource behavior remain for G4; no implementation evidence |
| CS01-L1-004 | PARTIAL / BLOCKED | Engine inverse/replay drafts, Core re-admission rule, Persistence commit-before-cursor rule | Actual E1–E7 owner declarations 0/7; failure/unavailable semantics and commit/history recovery remain open |
| CS01-L1-005 | BLOCKED | Ownership split and distinct failure classes are mapped | No complete atomicity/partial-failure contract across Core, Persistence, CH and E6; no commit-indeterminate or post-commit publication recovery proof |

This table preserves the G2 distinction already recorded after Round 6: G2 is CLOSED for L1 ownership/architecture only. It does not promote any CS01 requirement to Verified or close G3.

### 20.3 Five-blocker closure matrix

| Blocker | Required accountable boundary | Evidence now available | Exit gap |
|---|---|---|---|
| BLK-CH-G3-01 — indeterminate commit | Persistence, with Core candidate binding and CH operation identity | DAC requires reconciliation before retry; Round 19 found no production lookup/receipt/revision/recovery primitive | No authoritative lookup key, linearization point, exact historical commit proof or reconciliation state machine |
| BLK-CH-G3-02 — post-commit History publication | CH + Persistence; Project Owner for resulting product/session policy | Session-only History policy approved; commit and history are separate responsibilities | No publication/deduplication/recovery contract; no safe in-session state; owner policy #20 must follow technical options |
| BLK-CH-G3-03 — exact candidate/receipt | Document Core + Persistence | DC-ADM-001 binding principle; DAC v0.1 design-only concept | Concrete receipt/capability, canonical fingerprint, revision/CAS and production enforcement absent |
| BLK-CH-G3-04 — E6/compound side effects | E6 + consuming engines + CH/Core/Persistence | E6 ownership/lifecycle principles and seven assistant-prepared engine drafts | Owner declarations 0/7; reference accounting, compensation and compound partial-failure semantics open |
| BLK-CH-G3-05 — retry/rebase/idempotency | CH + Persistence + Core; domain owners for semantic rebase | No blind retry, no silent overwrite, and fresh admission after changed candidate are established | Operation ID issuer/uniqueness, idempotency semantics, receipt reuse, retry eligibility and merge/rebase rules absent |

### 20.4 Live owner-evidence intake — current GitHub state

Re-fetched the relevant issues and their comments:
- E1–E7 #5–#11: OPEN, unassigned, one comment each; the only comment is the integration account's supplemental inverse/replay request. No owner declaration.
- OER-CH-01 #14: OPEN, unassigned, zero comments.
- Project Owner #16: OPEN, unassigned, one comment from the integration account requesting delegate routing; no owner decision.
- Technical blockers #17–#20: all OPEN, unassigned, zero comments.
- No named responding delegate, due date, owner attestation or accepted blocker resolution is recorded.

**Administrative traceability note:** the frozen Document Core owner-request register's Round 8 text says its 13 requests remained PREPARED — NOT ISSUED, while live GitHub issue artifacts #5–#11, #14 and #16 now exist. This is a historical register/live-issue status mismatch. It does not create owner evidence or authority. Do not reopen the completed Core audit-definition work merely to reinterpret the frozen request-preparation record; use the live issue/comment state for current intake and retain the mismatch as a traceability limitation.

### 20.5 Preliminary nine-condition closure screen (not G6)

The formal overall audit closure still requires all nine conditions in §11 to PASS. This round is a readiness screen only:
- Scope/exclusions, ownership boundaries, and documented/source/verified evidence distinctions are sufficiently recorded.
- Cross-system dependencies and acceptance methods are mapped, but critical contracts are not confirmed.
- Contract/state-transition/failure semantics remain BLOCKED by BLK-CH-G3-01…05.
- Material blockers are identified with accountable system roles and resolution gates, but named responders and owner evidence remain absent.
- Project-owner policy after successful commit but unavailable History remains undecided and is intentionally sequenced after technical option evidence.

Therefore G6 is NOT READY and is not started. No overall audit-closure condition is declared passed by this preliminary screen.

### 20.6 What can close independently / what cannot

- **Already closed:** G2 L1 ownership/architecture gate only.
- **Already approved at policy level:** per-open-document-session in-memory History lifetime (save preserves current session; close discards; reopen starts new history).
- **Already completed as bounded discovery:** the 19-file production route/capability scans and the current mutation/dependency map, subject to their stated scope limitations.
- **Cannot close now:** G3; CS01-L1-002/-004/-005 technical semantics; Persistence exact-commit/recovery dependencies; owner-attested E1–E7 inverse/replay declarations; overall G6 closure.
- **No G4:** do not transition to mutation-to-command coverage and detailed history workflow design while G3's critical integrity contracts remain unresolved. Preparatory crosswalk work is allowed only if it does not assume those contracts.

### 20.7 Round 20 disposition and next action

**G3 remains PARTIAL / IN PROGRESS.** BLK-CH-G3-01/-02/-05 remain OPEN / CRITICAL; BLK-CH-G3-03/-04 remain OPEN. CS01-L1-004 remains PARTIAL; CS01-L1-005 remains BLOCKED. Document Core and Persistence remain OPEN. Command & History implementation remains PHASE HOLD. No G4 or G6 transition.

**Next bounded action:** continue only with independent, source-backed engine inverse/replay acceptance crosswalk work that does not invent shared command payloads or assume commit recovery. Recheck live owner evidence when new responses or approved contracts appear. Do not create further owner requests, design a substitute persistence/history mechanism, or promote any requirement without the required evidence and authority.

**Prohibitions unchanged:** no API/payload freeze, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF or print work.

---

## G3 Round 21 — authored test-source audit for inverse/replay (2026-12-01)

**Question:** Do the existing repository test sources implement any of the E1–E7 semantic inverse/replay or shared Undo/Redo acceptance requirements already defined in the functional audit?

**Scope/method:** Scanned all 20 Dart files under `test/**/*.dart` plus the separate `poc/e5_renderer/test/renderer_poc_test.dart` (21 test-source files total) at the current branch revision. Searched for undo, redo, history, inverse, replay, commit-indeterminate, idempotency, transaction, rollback, revision and admission references. No test was run.

### 21.1 Findings

- No test source in the 21-file bounded inventory contains an Undo, Redo, History or replay test/reference.
- The only `inverse` matches are E1 coordinate/viewport transform tests, not document-state Undo:
  - `test/engine_poc/canvas_transform_poc_test.dart` — page-to-viewport and inverse mapping, lines 23 and 52; blob `74c547c3fa53413393ac92af230c088fa5e2ada9`.
  - `test/engine_poc/canvas_viewport_poc_test.dart` — page/viewport inverse mapping after pan/zoom, line 86; blob `5f317d89feee885ba14d17deed2ac7caae420b86`.
  - `test/engine_poc/canvas_gesture_poc_test.dart` — tap selection after viewport inverse transform, line 150; blob `5c6e7fb52cffa7572cd4f12b15d0970c300c8753`.
- The relevant database test remains limited to CRUD/save/reopen/replace/delete. It contains no commit receipt, revision, idempotency, transaction, rollback or reconciliation assertion.
- The separate E5 renderer PoC test contains no inverse/replay/history or commit/recovery coverage.

### 21.2 Specification-to-authored-test disposition

| Engine | Existing specification-level inverse/replay anchor | Authored test-source finding |
|---|---|---|
| E1 | Move/resize preview→commit/cancel and group/z-order requirements; no explicit semantic Undo/Redo ID | No document Undo/Redo test found. Coordinate inverse tests are not semantic inverse evidence. |
| E2 | Unnumbered acceptance bullet for undo/redo across insert/delete/replace/format | No corresponding text Undo/Redo test source found. |
| E3 | AST/matrix source-edit and save/restore coverage; no explicit Undo/Redo test identified | No corresponding AST/matrix Undo/Redo test source found. |
| E4 | E4-L1-01…15 and E4-L2-01…24 include broad Undo/Redo acceptance expectations | No corresponding geometry inverse/replay test source found. |
| E5 | C1-T10/T14, C3-T12, C4-T12, E5-I09/I10/I12 and T69 specify relevant reversible outcomes | No corresponding chemistry Undo/Redo test source found. |
| E6 | E6-L1-T08/T12/T14, E6-L2-T03/T05/T06 and retention invariants cover asset lifecycle safety | No history-driven asset-retention/replay test source found. |
| E7 | E7-L2-T12 explicitly specifies atomic restoration of question content/order/marks/image relations | No corresponding question Undo/Redo test source found. |

### 21.3 Evidence classification and limitation

The functional register and worksheet contain specification/acceptance definitions; they are not authored executable tests. The 21-file search is a bounded lexical/source inventory, not a proof that no differently named assertion could incidentally exercise a related behavior. However, combined with the production-source scan showing no shared command/history implementation, no production Undo/Redo test coverage is evidenced in the inspected repository.

No test was authored, executed, passed or promoted by this round. No CI/device/PDF/print evidence is added.

**Round 21 disposition:** the acceptance-definition gap is now separated from the authored-test gap. E1–E7 semantic inverse/replay tests are not evidenced as authored in the inspected test tree; CS01-L1-004 remains PARTIAL; BLK-CH-G3-04 remains OPEN; G3 remains PARTIAL / IN PROGRESS; no G4.

**Next bounded action:** perform the final G3 evidence ledger reconciliation for CS01-L1-001…005, explicitly separating (a) approved architecture/policy, (b) specified acceptance, (c) authored test source, (d) executed evidence, and (e) owner attestation. If the ledger confirms no remaining source-only work can resolve critical blockers, preserve G3 as blocked pending the required owner contracts rather than expanding the audit indefinitely.

---

## G3 Round 22 — final L1 evidence-ledger reconciliation and bounded-stop decision (2026-12-01)

**Question:** What is the exact evidence state of CS01-L1-001…005, and is any further source-only discovery capable of resolving the remaining critical G3 blockers?

### 22.1 L1 evidence ledger

| Requirement | Approved architecture / policy | Specification / acceptance | Authored test source | Executed evidence | Owner attestation | Final audit disposition |
|---|---|---|---|---|---|---|
| CS01-L1-001 — responsibility and mutation ownership | **DEFINED:** CH orchestrates; Core admits; Persistence commits; E1–E7 own domain semantics; E6 owns asset lifecycle. DEC-CH-G2-01 approved. | Route ownership and no-bypass target mapped. | No shared command gateway test identified. | None. | System-role map exists; no named human owner roster/attestation for each domain. | **DEFINED AT G2 ARCHITECTURE LEVEL; NOT IMPLEMENTATION-VERIFIED.** |
| CS01-L1-002 — command input/result/error/state transitions | Conceptual lifecycle and Core/Persistence separation defined. | ACCEPTED/REJECTED/BLOCKED and commit outcomes specified at proposal level; exact operation identity, receipt/revision binding and full command lifecycle remain open. | No command lifecycle/result test source found. | None. | Core/Persistence/CH owner contracts not received for exact bindings. | **PARTIAL / BLOCKED.** |
| CS01-L1-003 — history identity/order/grouping/document association | Minimum session-scoped history policy approved by DEC-CH-G2-02; save preserves session, close discards, reopen starts new session. | Minimum identity/order/document association and logical grouping boundary defined; detailed coalescing, cursor/redo branch and resource behavior deferred to G4. | No History test source found. | None. | Project-level session policy approved; no CH implementation-owner attestation. | **DEFINED AT MINIMUM G2 ARCHITECTURE LEVEL; DETAILED CONTRACT OPEN.** |
| CS01-L1-004 — Undo/Redo and unavailable-operation semantics | CH orchestration and engine semantic ownership defined. | Assistant-prepared E1–E7 inverse/replay drafts; engine acceptance definitions exist with uneven detail; cross-engine scenarios remain partial. | No Undo/Redo/History/replay test source found in the 21-file inventory. | None. | E1–E7 actual declarations 0/7. | **PARTIAL / BLOCKED.** |
| CS01-L1-005 — atomicity and partial-failure behavior | Core admission, Persistence commit and E6 asset boundaries defined. | Failure classes and safety directions mapped; exact protocols for indeterminate commit, post-commit History publication and compound partial failure remain open. | No failure-injection/commit-recovery/History-publication test source found. | None. | Issues #17–#20 remain unanswered; no owner-approved recovery contract. | **BLOCKED.** |

### 22.2 Evidence distinctions — no promotion

- **Approved:** responsibility boundaries, Core sole admission authority, exact-candidate binding as a required principle, Persistence ownership of durable commit/revision/recovery, and session-only History lifetime.
- **Specified/design-only:** DAC-DC-001 v0.1 receipt and candidate concept; conceptual command lifecycle; failure outcome categories; engine inverse/replay acceptance definitions.
- **Assistant-prepared only:** seven engine inverse/replay drafts and the Round 18/20 technical recommendations. They are not owner attestations or frozen contracts.
- **Authored:** existing adjacent PoC, model, SQLite CRUD, layout and PDF test sources. No authored Undo/Redo/History/replay test was found in the 21-file scan.
- **Executed:** no relevant test or fault-injection run was performed in this audit.
- **Production source:** no common command/history implementation, no Core admission gate across the inspected routes, and no Persistence revision/receipt/idempotency/reconciliation primitive were evidenced in the bounded production scan.

### 22.3 G3 blocker and exit judgment

All five blockers remain:
- BLK-CH-G3-01 — Persistence commit-indeterminate reconciliation: OPEN / CRITICAL.
- BLK-CH-G3-02 — post-commit History publication recovery: OPEN / CRITICAL.
- BLK-CH-G3-03 — Core exact-candidate/admission-receipt enforcement: OPEN.
- BLK-CH-G3-04 — E6 asset/compound side effects and engine inverse/replay owner declarations: OPEN.
- BLK-CH-G3-05 — retry/rebase/idempotency: OPEN / CRITICAL.

The G3 exit condition is not met because unresolved ambiguity still affects canonical document/history integrity and the implementation sequence. Recording a blocker and an accountable system role is necessary, but it does not resolve the underlying state-transition contract. CS01-L1-002/-004/-005 remain partial or blocked. G3 stays PARTIAL / IN PROGRESS.

### 22.4 Bounded-stop determination

The authorized source-only work has now:
1. Reconciled the G2 authority split and owner-approved session policy.
2. Mapped the current mutation routes and five-system dependencies.
3. Prepared the seven assistant-attributed engine inverse/replay drafts.
4. Reconciled Core exact-candidate design principles and Persistence commit requirements.
5. Inspected all 19 production Dart files for persistence/recovery primitives.
6. Checked live owner issues and response state.
7. Scanned all 21 repository Dart test-source files for inverse/replay and recovery coverage.
8. Reconciled the L1 evidence ledger and formal G3 exit rule.

**Finding:** no remaining bounded source-only inspection can supply the missing owner contract decisions, exact durable commit proof, History publication recovery protocol or E1–E7 attestations. Repeating broad repository searches would not create that evidence and would risk unbounded audit expansion.

**Stop rule:** stop further general source-discovery rounds at this boundary. Resume G3 only when a new authoritative contract/decision, owner-attested declaration, or materially new source artifact arrives; then perform a focused delta review against the affected blocker. This is a controlled pause at an explicit blocker, **not G3 closure** and not authorization to begin G4.

### 22.5 Final status and next action

- G2: CLOSED for L1 ownership/architecture only.
- G3: PARTIAL / IN PROGRESS — BLOCKED at critical cross-system contracts.
- CS01-L1-001/-003: defined at minimum architecture level, not implementation-verified.
- CS01-L1-002: PARTIAL / BLOCKED.
- CS01-L1-004: PARTIAL / BLOCKED.
- CS01-L1-005: BLOCKED.
- E1–E7 owner attestations: 0/7.
- Document Core and Persistence: OPEN.
- Command & History implementation: PHASE HOLD.
- G4/G6: NOT STARTED.

**Next action:** wait for new authoritative evidence on Issues #17–#20 and the E1–E7 declarations in #5–#11; when it appears, reconcile only the changed contract/blocker. No further owner request is created by this round.

**Prohibitions unchanged:** no API/payload freeze, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF or print work.


## G3 Round 23 — independent revalidation of transferred audit claims and cross-system evidence boundary (2026-12-01)

**Purpose:** independently re-check the transferred G3 conclusions against the current branch head, controlling records, live owner-request issues, repository tree and selected production/test sources. This round corrects premature interpretations from the receiving review; it does not reopen completed gates or upgrade requirement status.

### 23.1 Exact baseline

- Branch: `phase-2-engine-map`
- Branch HEAD at inspection: `c260564bf678a67dc4ae50603f79ebbd32a1016b` — “Record G3 Round 22 L1 evidence ledger and bounded stop”.
- HEAD commit changes the continuity handoff only. The current plan blob is `b3679223ab00ede324ca6bbe229216c3b2891a26`; the current shared-systems register blob is `3fa241e8473e479515fbd76bbe06c60a6001af6b`; the current handoff blob is `5211897dad6f9157852b8ad036f045d1bc952366`.
- The recursive tree contains 139 entries: 19 production Dart files under `lib/`, 20 Dart test files under `test/`, and one additional E5 renderer PoC test. This corroborates the Round 19 production-source count and Round 21 21-test-source inventory count; it does not independently re-execute those earlier searches or tests.

### 23.2 Correction of two premature discrepancy claims

The receiving review initially described two items as confirmed document inconsistencies. After reading the controlling history in full, those classifications are withdrawn:

1. **CS01 requirement status versus G3 dispositions:** the register's initial requirement table intentionally keeps requirements Unverified until the required acceptance evidence exists. The execution plan and later rounds separately record architecture-level dispositions such as “defined at G2 architecture level”, “partial” or “blocked”. Round 6 explicitly says those architecture dispositions do not upgrade formal requirement verification. These are distinct status axes, not a demonstrated contradiction. Do not change the register's Unverified values on this basis.
2. **DEC-CS-001 history-lifetime row:** the initial decision queue records the question as Open, but the later Round 5 owner-approved policy record and Round 6 synchronization explicitly supersede that initial state with DEC-CH-G2-02 approval. The earlier row is historical baseline, not by itself evidence that the decision remains open. Do not report this as an active contradiction.

These corrections are audit-quality corrections only. They do not add an owner decision or alter any gate.

### 23.3 Live owner evidence and G3 blockers

- E1–E7 requests #5–#11 remain open. Their available comments are integration-account supplemental requests, not owner/delegate declarations. Actual owner declarations remain 0/7.
- Technical clarification issues #17–#20 remain open with zero comments at inspection.
- The five G3 blockers remain open: -01/-02/-05 critical; -03/-04 open. No new owner contract, technical proof or response was found.
- G2 remains closed for L1 ownership/architecture only. G3 exit remains NOT MET / PARTIAL / IN PROGRESS. G4 and G6 remain not started. Command & History implementation remains PHASE HOLD. No API/payload freeze, schema change, migration, production implementation or test execution is authorized.

### 23.4 Independent source spot-check — bounded findings

The current branch source was checked at the exact paths below:

- `lib/data/exam_database.dart`: `save(ExamDocument)` inserts with `ConflictAlgorithm.replace`; the public save result does not expose a revision/receipt in this method. This confirms the direct method behavior only.
- `lib/data/backup_service.dart`: restore writes extracted image/PDF/logo files before calling `ExamDatabase.instance.save`. The inspected path does not show a cross-file/database transaction or compensation. This is not a claim about every backup failure mode or every other storage path.
- `lib/models/exam_document.dart`: the persisted model contains an ordered `pages` list; `ExamPage` exposes dimensions, imported-PDF state and elements, but no page identity field is visible in this model. This is a model-scope finding, not proof that no identity is maintained elsewhere.
- `lib/features/editor/exam_editor_page.dart`: editor state holds a mutable `_pages` list and `_pageIndex`, and its save route calls the database directly. This is source evidence of the inspected editor path, not a runtime completeness claim.
- `lib/data/exam_pdf_export_service.dart` and `lib/features/editor/exam_editor_page.dart`: export receives page images captured from a `RepaintBoundary` at approximately 300 DPI, creates PDF pages from those images, and attaches editable project data. The output is therefore raster page imagery plus an embedded project payload in this path; the source does not establish semantically selectable PDF text or print fidelity.
- `test/exam_database_test.dart`, `test/exam_pdf_export_integration_test.dart`, and `test/question_layout_test.dart` are authored test sources. Their existence is not evidence that they were executed in this audit.

This spot-check corroborates selected Round 19/21 claims but does not replace the earlier bounded full-file inventories, runtime testing, device validation, PDF artifact inspection or physical printing.

### 23.5 Five-system map completeness boundary

The register continues to classify its dependency rows as hypotheses pending contracts, data-flow/call-path evidence or reproducible integration cases. That is correct and must remain explicit. The spot-check identifies cross-system matters that must remain visible in the open map: page identity/ordering; file-asset versus SQLite commit/recovery; accepted-state/snapshot selection for output; and the distinction between raster PDF imagery, embedded editable payload and semantic PDF content. These observations do not prove the five-system map complete or authorize new dependencies by assumption.

### 23.6 Disposition

- No gate, blocker, owner-attestation or formal requirement status changes.
- The two preliminary “confirmed inconsistency” labels from the receiving review are withdrawn as unsupported after full-history reconciliation.
- No source-only search is repeated merely to increase volume. Resume Command & History only on new authoritative owner/contract/source evidence and perform a focused delta review against the affected blocker.
- The broader five-system completeness assessment remains open; this round records bounded cross-system source observations, not audit closure.

**No production code, schema, migration, tests, CI/build/APK, device, PDF/print execution or API freeze was performed or authorized.**

---

## G3 Round 24 — focused Core / Persistence / History / E6 contract reconciliation (2026-12-01)
**Baseline:** branch HEAD `b52b4eb88012fcf678079ff248e6c862fa402450`. Scope was limited to the controlling DAC-DC-001 design baseline, the consolidated edge ledger, the E6 owner-approved specification and the existing G3 blocker/owner-intake records. No broad source rediscovery was repeated.

### 24.1 Reconciled baseline

DAC-DC-001 already has owner-approved design decisions for canonical snapshot fingerprinting (versioned RFC 8785 JSON + SHA-256), Persistence-owned generation/sequence revisions with atomic compare-and-swap intent, validator applicability policy, opaque/single-use receipt policy and E6 stage/verify/promote compensation direction. These are design-only. Concrete API/object representation, transaction boundary, commit proof and recovery evidence remain open.

### 24.2 Contract recommendation — not an owner decision

Keep Operation/Request ID, Candidate ID, content fingerprint and DocumentRevision as separate identities. The operation identity follows the logical user action across retries; Candidate ID identifies one immutable snapshot; the fingerprint identifies its exact canonical content; DocumentRevision identifies the durable state. Core requests carry operation/document/candidate identity, snapshot, schema version, expected base revision and source/operation context. Core derives the validator manifest and fingerprint.

Core returns ACCEPTED with an exact-candidate receipt, REJECTED with final owner-attributed reasons, or BLOCKED for an operationally incomplete evaluation with no receipt. Persistence accepts only the admitted candidate, checks receipt/fingerprint/revision at the commit boundary, and returns a durable revision or a distinct conflict/failure/indeterminate result. A changed or rebased candidate requires fresh admission. COMMIT_INDETERMINATE must be reconciled before retry; blind retry is prohibited.

CH publishes History only after confirmed durable commit. Publication retry is idempotent and must not re-run the document mutation. The approved session-only History policy means a new process/session begins with empty History; it does not decide the user-visible behavior when publication fails while the current session is still active. That policy remains owner-gated.

Engine notifications are post-commit only and carry the committed revision and operation identity. Delivery/acknowledgement is separate from document durability; exact recipients and delivery persistence remain open.

For E6, retain the approved stage/verify/promote and compensation direction. Bytes must remain available while commit outcome is unresolved. Cleanup is prohibited until document references, History retention and in-flight operations have been reconciled. No filesystem/SQLite atomicity is assumed and no journal/outbox/saga implementation is selected.

### 24.3 Updated blocker screen

All five G3 blockers remain OPEN: -01/-02/-05 CRITICAL; -03/-04 OPEN. No new owner response or executable proof was identified in the reviewed controlling records. G3 exit remains NOT MET; G4/G6 not started; engine inverse/replay owner declarations remain 0/7 in the latest recorded intake. CS01-L1-002 remains PARTIAL/BLOCKED; CS01-L1-004 PARTIAL/BLOCKED; CS01-L1-005 BLOCKED. No formal requirement status is upgraded.

### 24.4 Next action — minimal owner disposition

Obtain only the decisions that change the contract boundary: (1) Operation ID/Candidate ID distinction and retry identity rule; (2) user-visible/session behavior after durable commit but unavailable History; (3) E6/Persistence transaction boundary after technical alternatives are documented. Continue to use existing issues and records; do not create duplicate owner requests. Reopen this review only on a new owner response, approved contract revision or material source evidence.

**Prohibitions:** no API/payload freeze, schema/migration, code, test authoring/execution, CI/APK, device, PDF or print work. Command & History implementation remains PHASE HOLD.

---

### 24.5 Owner decision — identity separation APPROVED (2026-12-01)
The project owner explicitly approved the four-way identity separation: Operation/Request ID for the logical operation; Candidate ID for one immutable candidate snapshot/admission attempt; content fingerprint for exact canonical content; DocumentRevision for durable persisted state owned by Persistence. This closes the identity-separation decision only. Concrete ID formats, generation/uniqueness implementation, retry matrix, API/payload freeze and schema remain open. No implementation is authorized.

---

## Owner decision — post-commit History publication failure (2026-12-01)

**APPROVED POLICY:** If Persistence has durably committed a document revision and Command & History publication then fails, the commit remains successful. Do not roll it back and do not re-execute the document mutation. Persist the History-publication obligation atomically with the revision (intended same SQLite transaction); retain it as pending and retry publication idempotently. Recover pending publication after restart. Until reconciliation, allow document reads but suspend new mutations and Undo/Redo. The UI must distinguish “document saved” from “History/Undo-Redo completion pending.”

**Disposition:** the owner-policy ambiguity for BLK-CH-G3-02 is resolved. The technical blocker remains OPEN until the durable publication-intent mechanism, atomic commit boundary, deduplication/idempotency, restart recovery and executable acceptance evidence are defined and verified. This is a policy approval, not API/schema freeze or implementation authorization. G3 and Command & History gate states remain unchanged.


## G3 Round 25 — owner approval of the consolidated five-blocker contract design (2026-12-01)

**Trigger:** The Project Owner explicitly approved all five consolidated G3 design packages with no reservations. This records design/policy approval only; it does not constitute technical proof, implementation, API/payload freeze, schema approval, or blocker closure.

### 25.1 Approved owner decisions

1. **Operation identity and retry:** retain Operation ID and Candidate ID only for an exact retry of the same immutable candidate and fingerprint. A changed Candidate requires a new Candidate ID and a new Operation ID; a final rejection remains final for that operation identity.
2. **Commit-indeterminate reconciliation:** never blindly repeat Commit when its result is unknown. Query and reconcile by Operation ID before any retry or new write.
3. **Atomic persistence boundary:** persist the committed document state, DocumentRevision, final operation result, exact-candidate admission receipt, and durable result-delivery and History-publication intents in one atomic Persistence transaction. A failed transaction leaves none of these effects committed.
4. **E6 compound effects:** stage and verify resources before Commit; atomically persist document references with the accepted revision; perform post-commit external effects through durable, idempotent obligations; compensate or clean up only under an explicit E6-owned lifecycle policy. No filesystem/SQLite atomicity is assumed.
5. **History delivery and recovery:** use durable, ordered, idempotent publication with a receiver-side durable acknowledgement. Recover pending publication after restart without re-running Commit. While the current session's History publication is unresolved, permit document reads but suspend new mutations and Undo/Redo; distinguish saved-document status from pending History completion. A new process/session starts with empty History and does not restore prior Undo/Redo entries.

### 25.2 Relationship to existing approved records

- This decision set supplements DAC-DC-001 and the owner-approved History Publication Recovery policy recorded in Round 24; it does not replace them.
- The distinction between Request Result Delivery Outbox and History Publication Outbox remains mandatory.
- The previously approved single-owner boundaries remain unchanged: Document Core admits the exact candidate; Persistence owns durable commit/revision and reconciliation; Command & History coordinates command/history lifecycle; E1–E7 retain domain semantics; E6 owns asset lifecycle and external side effects.
- Existing approved schema-v1 preservation and implementation-hold constraints remain unchanged.

### 25.3 Blocker disposition — no closure promotion

All five blockers remain OPEN pending their respective technical and owner evidence:
- BLK-CH-G3-01 — Persistence commit-indeterminate reconciliation: OPEN / CRITICAL.
- BLK-CH-G3-02 — post-commit History publication recovery: OPEN / CRITICAL.
- BLK-CH-G3-03 — Core exact-candidate/admission-receipt enforcement: OPEN.
- BLK-CH-G3-04 — E6 asset/compound side effects and E1–E7 inverse/replay owner declarations: OPEN.
- BLK-CH-G3-05 — retry/rebase/idempotency: OPEN / CRITICAL.

The approval resolves the owner-design decision portion of these blockers, not proof of enforceable contracts or implementation. Required evidence remains: exact Core receipt/fingerprint binding; Persistence atomicity, CAS and post-crash lookup/reconciliation; durable History intent, deduplication and acknowledgement; E6 resource lifecycle/compensation proof; and explicit E1–E7 owner declarations. Existing owner-request issues are to be reused; do not create duplicate requests.

### 25.4 Gate and authority status

- G3 remains PARTIAL / IN PROGRESS and its exit condition remains NOT MET until all critical contract ambiguity and evidence requirements are satisfied.
- Command & History implementation remains PHASE HOLD. G4/G6 remain NOT STARTED.
- No API/payload freeze, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF or print work is authorized by this approval.
- Next action: focused evidence adjudication against BLK-CH-G3-01…05 and existing owner issues #17–#20 and #5–#11; no broad source rediscovery and no duplicate owner requests.


## G3 Round 26 — post-Round-25 evidence adjudication and single-operator accountability correction (2026-12-01)

**Question:** After the five design packages were approved, what is actually evidenced, which blockers remain technical, and does the absence of seven human engine-owner replies prevent continued G3 work?

**Revision-bound review:** controlling branch `phase-2-engine-map`; Command & History plan blob `f09fb686af7b74a1bbb321a9cd8076deddf3845c`; Shared Systems register re-fetched on the same branch. Reviewed DAC-DC-001 v0.1, the Four Shared Systems implementation-definition matrix, the Seven-Engine register's E6 specification/source reconciliation, the G3 inverse/replay worksheet, and live Issues #5–#11 and #17–#20.

### 26.1 Live request status and the one-person project model

- Issues #5–#11 are OPEN. Each currently has one comment authored by the project integration account; these are supplemental evidence requests, not engine-owner replies.
- Issues #17–#20 are OPEN with zero comments.
- The G3 worksheet Round 10 already establishes that the project handoff delegates technical discovery and recommendations to the assistant; it is not justified to require seven separately named people before technical work can continue. The project owner remains the final decision authority, and the engine/domain boundaries remain technical responsibilities.
- The worksheet §§12.1–12.7 already contain seven assistant-prepared inverse/replay technical drafts. They are not human attestations or approved engine contracts. Keep the distinction explicit: **technical drafts 7/7 exist; human engine attestations 0/7**. The latter is an intake fact, not a reason to pause the assistant's delegated technical analysis or to create a fictitious human roster.
- Continue by reconciling each draft against the approved domain specifications, source evidence and acceptance definitions. Ask the project owner only for a product/architecture decision that cannot be established from those sources. Never label an assistant-prepared draft as owner-submitted or owner-approved without the corresponding actual approval.

### 26.2 Evidence adjudication against the five blockers

**BLK-CH-G3-01 — COMMIT_INDETERMINATE reconciliation: OPEN / CRITICAL.** DAC-DC-001 provides the approved design direction for Operation ID, exact candidate identity/fingerprint, Persistence-owned DocumentRevision and reconciliation before retry. The Four Systems matrix still leaves the authoritative post-crash outcome query, commit linearization proof, durable operation-result lookup and interrupted-process reconciliation contract unresolved. The inspected production `ExamDatabase.save` path is raw replace-style persistence and does not evidence the target receipt/revision/reconciliation lifecycle.

**BLK-CH-G3-02 — post-commit History publication recovery: OPEN / CRITICAL.** The owner policy is now settled: durable commit is not rolled back or repeated; History publication intent is persisted atomically with the document revision; publication is ordered/idempotent and requires durable receiver acknowledgement; pending publication is recovered after restart; current-session mutations and Undo/Redo remain suspended while unresolved. The technical mechanism, durable intent records, separation of Request Result Delivery Outbox from History Publication Outbox, deduplication and acknowledgement/recovery proof are not present in the inspected production path.

**BLK-CH-G3-03 — exact candidate/admission receipt: OPEN.** DAC-DC-001 defines the design-level receipt obligations: Core-issued opaque receipt, exact candidate and canonical fingerprint, schema/canonicalization context, expected base revision and operation correlation; Persistence must verify and consume it at the commit boundary. Concrete representation and enforceable Core-to-Persistence verification are not evidenced. The current raw-save path does not enforce this contract.

**BLK-CH-G3-04 — E6 lifecycle and E1–E7 inverse/replay: OPEN.** E6's functional/specification audit is CLOSED at specification level, with AssetId, managed storage/reference lifecycle and safety boundaries approved. The current production source remains path-based and lacks the production AssetId registry/resolver and full lifecycle; the in-memory registry PoC is not production or cross-store recovery evidence. The seven inverse/replay drafts exist, but still need a source/specification-to-acceptance crosswalk and resolution of their explicitly open semantic points. Do not treat 0/7 human attestations as a requirement to wait for seven people.

**BLK-CH-G3-05 — retry/rebase/idempotency: OPEN / CRITICAL.** Round 25 approved the identity rules: exact retry keeps the same Operation ID and Candidate ID; a changed candidate receives new identities; a final rejection remains final for that operation identity; unknown commit outcome is reconciled by Operation ID before retry. The concrete Operation ID issuer/uniqueness scope, duplicate-delivery matrix, confirmed-noncommit retry rules, revision-conflict reload/rebase behavior and later-writer reconciliation remain unresolved.

### 26.3 Gate disposition

No blocker is closed by this review. The approved design decisions are binding inputs, not implementation or executable proof. G3 remains **PARTIAL / IN PROGRESS — NOT MET**; CS01-L1-002 remains PARTIAL/BLOCKED, CS01-L1-004 PARTIAL/BLOCKED, and CS01-L1-005 BLOCKED. Document Core and Persistence remain OPEN; Command & History implementation remains PHASE HOLD; G4/G6 are not started.

No API/payload freeze, schema change, migration, production code, test authoring/execution, CI/APK, device, PDF or print work is authorized or claimed.

### 26.4 Next bounded action

Proceed with a focused, technology-neutral state-transition and reconciliation matrix for **BLK-CH-G3-01 together with BLK-CH-G3-05**, using the already approved Operation ID/Candidate ID/fingerprint/DocumentRevision rules. Specify only observable states, authoritative lookup outcomes, safe retry conditions, revision conflicts and history-cursor consequences. Keep implementation field names, API/payload freeze and schema choices out of scope. Update this plan and the controlling shared-system register after that round.


## G3 Round 27 — Operation identity, indeterminate commit and retry transition model (2026-12-01)

**Status: TECHNICAL RECOMMENDATION FOR PROJECT-OWNER REVIEW — NOT APPROVED / NOT FROZEN.** This is a technology-neutral state model derived from DAC-DC-001 v0.1, the Round 25 decisions and PERS-PLAN-01. It does not define API fields, a payload, schema, database tables, or implementation.

### 27.1 Identity/context rule

An exact retry must preserve the same logical Operation ID, immutable Candidate ID, Core-derived canonical fingerprint, document identity, schema/canonicalization context and expected base revision. Operation ID identifies the logical operation; Candidate ID identifies the immutable candidate/admission attempt; fingerprint identifies exact canonical content; DocumentRevision identifies durable persisted lineage. None substitutes for another.

A changed candidate or changed admission context is not an exact retry. It requires a fresh candidate/admission attempt and a new Operation ID under the Round 25 rule for changed candidates. In particular, a revision rebase invalidates the old receipt because the expected base revision is bound into the admission context. The recommended safe path is reload/rebase → new Candidate ID and Operation ID → fresh Core admission → new Persistence attempt.

### 27.2 Proposed observable transition matrix

| Current condition | Authoritative result/action | Persistence write allowed? | Operation/History consequence |
|---|---|---:|---|
| Candidate being evaluated by Core | Wait for Core's final ACCEPTED or REJECTED result; BLOCKED has no receipt | No | No committed history entry or cursor movement |
| Core REJECTED | Record final rejection for that Operation ID | No | Same Operation ID cannot be retried as a new candidate; a changed user intent is a new operation |
| Core BLOCKED | Record operationally incomplete evaluation; no receipt exists | No | Not a final domain rejection; resume/retry identity policy remains an explicit open detail |
| Core ACCEPTED | Carry the exact opaque receipt and unchanged candidate context to Persistence | Yes, only after commit-time verification | No history entry is considered committed before Persistence confirms the commit |
| Persistence COMMITTED | Return/reconcile the original durable operation result and DocumentRevision | No second write | Mark document commit successful; result delivery and History publication obligations proceed independently |
| Persistence definitive NOT_COMMITTED | Accept this only when transaction/operation evidence proves that none of the atomic commit effects persisted | Retry only the exact same operation/candidate/context, subject to the approved retry rule | No revision or history cursor advance; changed context requires fresh admission and identities |
| Persistence REVISION_CONFLICT | Do not use the stale receipt; reload current state and rebase | No | New candidate/admission context and new Operation ID; old attempt remains non-committed |
| Persistence COMMIT_INDETERMINATE | Query/reconcile by Operation ID before any retry or new write | No while unresolved | Freeze mutation/Undo/Redo progression; do not infer commit or non-commit from timeout alone |
| Reconciliation confirms COMMITTED | Return the stored result and original committed revision for that Operation ID, even if a later writer has since advanced the document | No second write | Continue the already-created result-delivery and History-publication obligations; never repeat the document mutation |
| Reconciliation proves NOT_COMMITTED | Retry may be considered only for the exact same operation, candidate, fingerprint and expected revision | Exact retry only | No duplicate history entry; if context changed, create a new candidate/operation and re-admit |
| Reconciliation remains indeterminate or evidence is incomplete | Keep the operation unresolved; continue safe lookup/recovery | No | Keep mutations and Undo/Redo suspended; do not treat a missing lookup row as proof unless the authoritative record/retention contract guarantees completeness |
| Operation ID is found with mismatched document/candidate/fingerprint/context | Treat as identity/idempotency integrity conflict | No | Stop; do not auto-repair by generating a replacement ID or committing again |

### 27.3 Atomic commit record and separate post-commit obligations

The Round 25 atomic boundary remains controlling: one Persistence transaction must commit the accepted document state, its new DocumentRevision, the final operation result, consumption of the exact admission receipt, and two distinct durable obligations: Request Result Delivery and History Publication. A failed transaction leaves none of those effects committed.

The two obligations must not be conflated:
- **Request Result Delivery** communicates the operation result to the requesting producer/session.
- **History Publication** delivers the committed history transition to Command & History and requires ordered, idempotent delivery plus receiver-side durable acknowledgement.

A successful document commit is never repeated merely because either post-commit delivery is pending. If History publication is unresolved in the current session, the approved policy permits reads but suspends new mutations and Undo/Redo; the UI distinguishes saved document from pending History completion. After process restart, reconcile pending durable History publication before allowing new mutations; a new session does not restore the previous in-memory Undo/Redo stack.

### 27.4 Unresolved details — do not silently decide

1. Operation ID issuer and uniqueness scope (global, installation, document or another approved scope).
2. Durable operation-result lookup/index and minimum retention/completeness guarantee needed to prove NOT_COMMITTED after restart and after later revisions.
3. Whether a Core BLOCKED attempt resumes with the same Operation ID/Candidate ID or requires a fresh attempt after the missing validator/context becomes available.
4. Exact treatment of same-content candidate re-admission after a changed expected base revision; this proposal recommends new Candidate ID and Operation ID because the admission context changed.
5. Exact retry eligibility after each definitive no-write failure class, including receipt invalidation and storage failure.
6. Whether any user-visible recovery action is required after a prolonged but still-indeterminate outcome.

These details are the remaining G3-01/G3-05 contract questions. They must be resolved before declaring those blockers closed; no field names or concrete storage/API representation are selected here.

### 27.5 Gate effect and next action

This round provides a proposed transition model only. It does not close BLK-CH-G3-01 or BLK-CH-G3-05 and does not upgrade any CS01 requirement. Next: project-owner review of the bounded unresolved details in §27.4, then reconcile the accepted state model with the Core receipt and History publication contracts. No implementation, API/payload freeze, schema/migration, tests, CI/APK, device, PDF or print work is authorized.


## G3 Round 28 — E1 inverse/replay declaration approved (2026-12-01)

The project owner approved the E1 Page & Canvas inverse/replay declaration and all four owner decisions together. The approved decisions are: (1) lock/unlock is persisted canonical document state and participates in Undo/Redo; (2) multi-selection is temporary by default, with no persistent group entity introduced; (3) multi-element/group inverse and replay are atomic and reject the whole operation if any target/precondition is invalid, with no partial application or silent substitution; and (4) alignment stores the accepted final geometry only, without a persistent constraint/anchor relationship.

The approved declaration continues to distinguish accepted canonical move/resize/alignment/z-order/multi-element transforms from transient camera, selection, preview and gesture state; preserves E1-owned geometry and stable element identities; keeps peer-engine semantic ownership intact; and preserves the separate Core admission, Persistence commit/reconciliation and Command & History publication checkpoints. Existing page-coordinate unit/origin decisions remain open and are not changed. A future persistent-group feature, if desired, requires its own explicit model and contract.

**Evidence classification:** project-owner approval of the technical design declaration only. It is not an engine-owner attestation, API/payload freeze, implementation proof, or test result. E1 inverse/replay evidence remains PARTIAL; BLK-CH-G3-04 remains OPEN; G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. See `PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md`, G3 Round 28.


## G3 Round 29 — E2 inverse/replay declaration approved (2026-12-01)

The project owner approved the E2 text engine inverse/replay declaration and all five owner decisions together:

1. Paragraph/TextRun identities provide stable logical edit references. If a reference becomes stale or ambiguous, reject the complete operation; do not guess or silently relocate it.
2. Paragraph split preserves the original paragraph identity and creates one new identity. Merge preserves the first paragraph identity and records the second paragraph's identity/content so Undo restores both identities and Redo reuses the same outcome without replacement IDs.
3. Each edit records logical caret/selection context before and after. Undo/Redo restore the corresponding logical context, not screen coordinates; if exact selection restoration is impossible, place the caret at the nearest valid logical boundary without modifying text.
4. Paste, one committed IME composition, one range-format action, and paragraph split/merge are each one logical history operation. Typing coalescing follows compatible semantic boundaries (paragraph, selection, formatting and direction), not time alone. Cancelled, uncommitted IME composition is not recorded. Exact typing coalescing thresholds remain open.
5. Missing fonts/glyphs never alter canonical text or diacritics. Rendering uses a deterministic fallback policy and warns where appropriate; metric/wrapping/appearance differences must be recorded and cannot count as successful preview/PDF fidelity. Exact fallback catalog and numeric tolerances remain open.

**Evidence classification:** project-owner approval of the E2 technical design declaration only. It does not select a production editor package, freeze schema/API/payload details, prove any of the 11 required PoC capabilities, or constitute implementation/test evidence. E2 inverse/replay evidence remains PARTIAL and G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. The exact typing coalescing thresholds, font fallback catalog and numeric fidelity tolerances remain unresolved. See `PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md`, E2 Round 29.


## G3 Round 30 — E3 inverse/replay declaration approved (2026-12-01)

The project owner approved the six E3 Mathematics & Matrix inverse/replay decisions recorded in the G3 evidence worksheet:

1. Semantic expression edits are undoable/redoable as accepted typed/AST structure, not as glyph/DOM/rendering changes; replay restores the same accepted mathematical structure and meaning.
2. Unchanged mathematical nodes retain identity; deleted/replaced nodes and prior relationships are retained for exact Undo restoration and identity-preserving Redo.
3. Matrix cells have stable identities independent of coordinates. Dimension/row/column edits preserve and restore dimensions, ordering, values and cell identities without silent reassignment or replacement IDs.
4. Symbolic and matrix computations remain derived until explicitly accepted into canonical source. Preview results do not enter document history; applying a result is one logical history operation.
5. Compound expression/matrix operations are atomic history units and reject completely when any required reference or precondition is invalid.
6. Undo/Redo validates restored structure and recomputes affected derived results/layout/measurements without mutating canonical mathematical source; invalid or conflicting restoration is rejected wholly, with no partial mutation.

**Evidence classification:** project-owner approval of the E3 design declaration only. It is not CAS/package/renderer/technology selection, API or payload freeze, PoC success, implementation, or test evidence. E3 inverse/replay evidence remains PARTIAL and G3 remains PARTIAL / IN PROGRESS. Numeric precision/tolerance, AST identity granularity, solver determinism/version pinning, and draft-composition history boundaries remain open for later technical evaluation/decision. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. See PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md, E3 Round 30.


## G3 Round 31 — E4 Geometry inverse/replay declaration approved (2026-12-01)

The project owner approved the seven E4 Geometry inverse/replay decisions recorded in the G3 evidence worksheet:

1. Geometric construction creation is one logical history operation; Undo restores the prior state and Redo restores the same construction identity and relationships.
2. Constraint and dependency additions, deletions and changes are semantic operations; Undo restores the prior relationships, not only visible positions.
3. Replay recomputes dependent constructions from the restored dependency graph while preserving entity identity and intended solution branch; no silent branch substitution is allowed.
4. Transformations and measurement/property changes are logical history operations. Undo restores prior values/relationships, Redo restores the accepted outcome, and derived measurements remain derived.
5. Group/layer changes and multi-element compound operations follow logical action boundaries and are atomic; invalid targets/references reject the whole operation.
6. Invalid constructions, conflicting constraints or missing references reject the complete replay without partial mutation.
7. E4 owns geometric semantics/dependencies/constraints; E1 owns page-space placement, visual transforms and canvas interaction. E4 replay does not directly rewrite E1 page coordinates; cross-engine changes use the shared mutation/history boundary.

**Evidence classification:** project-owner approval of the E4 design declaration only. It is not solver/technology selection, branch-continuity proof, API/payload freeze, PoC success, implementation or test evidence. E4 inverse/replay evidence remains PARTIAL and G3 remains PARTIAL / IN PROGRESS. Numerical tolerances, deterministic solver/recomputation policy and detailed identity rules remain open for technical evaluation. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. See PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md, E4 Round 31.



## G3 Round 32 — E5 Chemistry inverse/replay declaration approved (2026-12-01)

The project owner approved all seven E5 inverse/replay decisions: stable identities for formula components and identity-preserving Undo/Redo; semantic equation edits with teacher-approved balancing captured as one operation and deterministic replay of accepted coefficients; previews/suggestions excluded from history until accepted; preservation of teacher intent around warnings and intentionally incorrect content; atomic compound chemical edits; post-Undo/Redo revalidation that refreshes diagnostics/derived results without rewriting accepted source or intent; and explicit E5/E2/E7/shared-system ownership boundaries.

This is project-owner approval of design semantics only. It does not select a chemistry package, representation technology, API/payload/schema, or implementation; it is not evidence of curriculum coverage, offline/device/PDF/print behavior, or test execution. E5's specification audit remains CLOSED at specification level only; E5 inverse/replay evidence remains PARTIAL. BLK-CH-G3-04 remains OPEN and G3 remains PARTIAL / IN PROGRESS — NOT MET. Document Core and Persistence remain OPEN; Command & History implementation remains PHASE HOLD. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized.

No inverse/replay test was executed by this approval. Existing test IDs remain acceptance definitions, not execution evidence. No API/payload freeze, schema change, or technology selection is implied.
---

## Project Owner decision log — E6 and E7 inverse/replay (2026-12-01)

### E6 — Assets (G3 Round 33)

**Project Owner decision: APPROVED — all seven decisions.**

- Stable AssetId and asset metadata/bytes are preserved across movement, reuse and restoration.
- Attach/detach/replace are reversible relationship changes; Undo/Redo reuse the same asset identity without re-import.
- Document removal is logical, not physical deletion. Purge is blocked while any document, reachable history or in-flight operation can require the asset.
- Replacement retains both prior and replacement assets so Undo/Redo restore the exact corresponding asset and relationship.
- Asset identity is independent of question movement/copy/reordering; E7 owns question semantics and E6 owns asset identity/availability.
- Failure to save/restore required bytes, metadata or references rejects the compound operation without partial document mutation or broken references.
- Asset retention needed by history is required, but history survival across app restart is not assumed; its lifetime remains governed by Core/Persistence/Command & History.

**Boundary:** E6 owns file data, AssetIds, derived variants, cache, reference integrity, retention and cleanup. E1 owns page placement; E2–E5 own specialist content; E7 owns question structure/order/relationships; shared systems own admission, commit and history coordination.

### E7 — Exam & Question (G3 Round 34)

**Project Owner decision: APPROVED — all seven decisions.**

- Stable QuestionId survives editing, moving, reordering and Undo/Redo restoration.
- Move preserves identity; copy/duplicate create independent identities and Undo/Redo preserve the exact operation semantics.
- Restoration includes content, parts, order, marks/ownership, asset relations, hierarchy and internal identities—not visible text alone.
- Undo restores exact prior logical order; Redo restores the accepted order without silently moving unrelated questions.
- Automatic numbering, mark totals, hierarchy and page flow/layout are recomputed as derived state, without mutating canonical source.
- A single user action spanning question/parts/content/marks/assets/peer-engine relations is one logical operation, restored atomically with separate engine ownership.
- Missing/stale question, part, asset or relationship, or failed restoration, rejects the whole operation; no partial tree/dangling reference. History cursor movement follows Core admission and confirmed Persistence commit.

**Boundary:** E7 owns question identity, structure, parts, order, marks and question relationships. E1 owns page placement; E2–E5 own specialist content semantics; E6 owns asset identity/bytes/availability; Core owns admission; Persistence owns durable commit; Command & History owns history orchestration.

**Shared status and exclusions:** These are project-owner-approved domain decisions, not runtime verification or implementation evidence. G3 remains IN PROGRESS / NOT MET. No API/schema/payload, storage choice, code, test, CI/APK, migration or G4 transition is authorized by this record.

---

## G3 Round 35 — Project Owner approval of operation identity and reconciliation rules (2026-12-01)

**Status: APPROVED BY PROJECT OWNER — all six decisions.** This approval resolves the six bounded design choices presented in Round 35 for BLK-CH-G3-01 and BLK-CH-G3-05. It does not close either blocker or authorize API/payload freeze, schema/migration, implementation, test authoring/execution, CI/APK, or a gate transition.

1. **Operation ID issuer and uniqueness:** The shared mutation entry boundary issues the Operation ID when a logical operation begins. It remains stable across eligible retries of that same logical operation. Issuance must provide practical collision resistance and operate offline; the concrete identifier format and uniqueness/storage mechanism remain technical contract work.
2. **Durable outcome lookup:** Persistence is authoritative for operation outcomes and must retain a durable, queryable result record keyed by Operation ID across application restarts and later document revisions. Absence of a record is not proof of non-commit unless completeness and retention guarantees make that conclusion safe.
3. **Core BLOCKED retry:** BLOCKED is non-final, not REJECTED. The same Operation ID and Candidate ID may be reused only to resume the exact unchanged logical operation and immutable candidate while its admission context remains valid. A changed candidate or changed admission context requires a new attempt and fresh admission identities.
4. **Unchanged content against a changed base revision:** A changed base revision changes the admission context. Even if the canonical content fingerprint is identical, create a new Operation ID and Candidate ID and obtain fresh Core admission; do not treat the new attempt as the old one.
5. **Retry after Persistence outcomes:** A definitive result proving that no commit occurred may be retried only when the exact operation/candidate, valid Core receipt and retry conditions remain eligible. REVISION_CONFLICT requires reload/rebase, a new candidate and fresh Core admission. A final Core rejection is not retried as the same operation. COMMIT_INDETERMINATE requires reconciliation first and forbids blind Commit retry.
6. **User-visible prolonged indeterminate state:** While the durable outcome remains unresolved, report that the save result is being verified; keep reads available and suspend new mutations and Undo/Redo. Do not report success or failure until Persistence reconciliation establishes the authoritative outcome.

**Cross-boundary invariants:** Operation ID identifies the logical operation; Candidate ID identifies one immutable candidate/admission attempt; content fingerprint identifies canonical content; DocumentRevision identifies durable document state. Request Result Delivery and History Publication remain distinct obligations. A durable commit is never re-executed merely because delivery/publication is pending.

**Evidence and gate effect:** This is owner approval of design rules only. It is not evidence of durable lookup completeness, issuer uniqueness, receipt binding, CAS/atomic commit, post-crash reconciliation, delivery idempotency or runtime behavior. BLK-CH-G3-01 and BLK-CH-G3-05 remain OPEN / CRITICAL pending enforceable contracts and evidence; all other G3 blockers remain as previously recorded. G3 remains PARTIAL / IN PROGRESS — NOT MET; Command & History remains PHASE HOLD. No implementation or tests are authorized by this approval.

## G3 Round 36 — Project Owner approval of independent Request Result Delivery and History Publication obligations (2026-12-01)

**Status: APPROVED BY PROJECT OWNER — all six decisions.** This approval clarifies the distinct post-commit obligations; it does not close any G3 blocker or authorize API/payload freeze, schema/migration, implementation, tests, CI/APK, or a gate transition.

1. **Independent obligations:** Request Result Delivery and History Publication are separate durable obligations, each with its own delivery state, acknowledgement, retry and recovery. Completion of one does not imply completion of the other.
2. **Atomic creation:** Persistence records the final operation outcome, the Request Result Delivery intent and the History Publication intent atomically with the committed document revision. The transaction either commits all required records/effects or none.
3. **Distinct delivery identities:** Each obligation has its own stable delivery identity for deduplication and acknowledgement, linked to the common Operation ID. Delivery identity is not a replacement for Operation ID and does not create a new logical operation.
4. **Durable receiver acknowledgement:** Sending is not completion. Each obligation is complete only after its receiver has accepted the effect and the acknowledgement is durably recorded. Duplicate delivery must not duplicate the receiver-side effect.
5. **Independent recovery:** After interruption or restart, each pending obligation resumes independently from its durable state. Recovery must not repeat document Commit, create a duplicate History entry, or lose the authoritative operation result.
6. **User-visible status:** A confirmed durable Commit permits reporting that the document is saved even if either obligation remains pending. The overall lifecycle must not be reported complete until required obligations are reconciled. Existing restrictions during unresolved History publication remain in force: reads remain available; new mutations and Undo/Redo are suspended.

**Cross-boundary invariant:** Request Result Delivery communicates the authoritative result of the logical operation to its requester; History Publication transfers the committed inverse/replay entry to Command & History. They share Operation ID and atomic origin but are not interchangeable, sequential substitutes, or a single acknowledgement.

**Evidence and gate effect:** This is owner-approved policy semantics only. It does not prove atomic outbox persistence, delivery-ID generation/uniqueness, receiver-side deduplication, durable acknowledgements, independent retry/recovery, or runtime behavior. BLK-CH-G3-01, BLK-CH-G3-02 and BLK-CH-G3-05 remain OPEN / CRITICAL; BLK-CH-G3-03 and BLK-CH-G3-04 remain OPEN. G3 remains PARTIAL / IN PROGRESS — NOT MET; Command & History remains PHASE HOLD. No implementation or tests are authorized by this approval.


## G3 Round 37 — Project Owner approval of the consolidated identity, commit, delivery, History and asset-recovery contract (2026-12-01)

**Status: APPROVED BY PROJECT OWNER — all eight decisions.** This section is the controlling, consolidated owner decision for the eight items below. It supersedes earlier proposal/open-question wording on these same subjects in this plan and its linked integration records. It does not authorize implementation, API/payload freeze, schema/migration, tests, CI/APK, device, PDF/print work, or gate closure.

### A. Identity, exact admission and durable commit

1. **Stable identities and issuance.** The shared change gateway issues an opaque Operation ID when a logical operation begins. Each immutable candidate/admission attempt has its own opaque Candidate ID. IDs use at least 128 bits of random entropy, are generated offline-capably, and are not derived from content fingerprints. Persistence enforces Operation ID uniqueness and rejects reuse of an identity for a different candidate. Each durable obligation has its own stable delivery ID linked to the Operation ID and obligation type; retries resend using that same delivery ID.
2. **Core admission receipt.** Only Document Core issues the opaque, integrity-protected, non-modifiable admission receipt. It is bound to the exact Operation ID, Candidate ID, document, canonical content fingerprint, expected base DocumentRevision, admission context and applicable validator/policy versions. It is valid only for that context and is consumed once at Commit. Persistence validates the receipt against the exact immutable candidate and rechecks fingerprint/context at the commit boundary; any mismatch rejects the commit with no durable effect. Core owns the admission decision; Persistence owns durable commit.
3. **Single atomic Persistence commit.** One Persistence transaction includes the accepted document state, new DocumentRevision, final operation outcome, consumption/recording of the exact Core receipt, and creation of both Request Result Delivery and History Publication obligations. The transaction is all-or-nothing. Revision comparison against the expected base and the write are atomic; a stale base cannot overwrite a newer revision.
4. **Authoritative state and retry matrix.** Core ACCEPTED permits commit only with the matching receipt; Core REJECTED is final and its identities cannot be reused; Core BLOCKED is non-final and may resume the same unchanged candidate and identities only while its admission context remains valid. COMMITTED returns the original operation result and revision and never repeats the mutation. Definitive NOT_COMMITTED may be retried with the same identities/candidate only while receipt and context remain valid. REVISION_CONFLICT requires reload/rebase, a new candidate, new attempt identities and fresh Core admission. COMMIT_INDETERMINATE requires authoritative reconciliation by Operation ID before any retry; blind Commit retry is forbidden. Absence of an operation record alone is not proof of NOT_COMMITTED unless Persistence can prove the operation ledger is complete and the transaction did not commit. If the original Commit is later proven after newer writes, return its original result and revision; later writes do not negate it.

### B. Independent delivery and History lifecycle

5. **Two independent durable obligations.** Request Result Delivery returns the authoritative operation outcome to its requester. History Publication transfers the committed inverse/replay transition to Command & History. They have separate stable delivery IDs, states, receivers, acknowledgements, retries and recovery, while sharing the originating Operation ID and atomic Persistence commit. Acknowledgement is complete only when receiver acceptance is durably recorded; duplicate delivery must not duplicate receiver effects.
6. **Ordered History publication and session lifetime.** After confirmed Commit, the durable History obligation is published in DocumentRevision order; Command & History durably acknowledges acceptance before the corresponding History transition/cursor is advanced. Undo/Redo cannot advance before the correct committed transition is accepted. If History publication is pending, the document remains saved, reads remain available, and new mutations plus Undo/Redo remain suspended; the user is told History completion is pending. After process restart, reconcile outstanding durable delivery obligations, but do not restore the prior session's Undo/Redo stack: History is session-scoped and the new session begins with an empty stack once reconciliation is settled. The operation outcome remains queryable by Operation ID. This restart rule supersedes any earlier wording that implied restoring the prior session's History stack.

### C. Assets and engine inverse/replay

7. **E6 staged asset lifecycle.** E6 assigns stable AssetIds and stages bytes durably before a candidate may rely on them; it verifies bytes, metadata, integrity and references. Persistence commits the accepted document and durable asset-reference/catalog state at the Commit boundary. E6 finalizes/promotes lifecycle state only after confirmed Commit, resumes recovery by Operation ID, and compensates staged assets only after definitive proof of no Commit. During COMMIT_INDETERMINATE, staged assets are retained and cleanup is prohibited. Cleanup is permitted only when no document, History entry, pending operation or delivery obligation can reference the asset. No assumption is made that a SQLite transaction atomically includes filesystem bytes; the cross-store recovery protocol must be implemented and evidenced.
8. **E1–E7 inverse/replay conformance.** The already approved owner decisions for E1–E7 are the semantic authority; this decision does not reopen them or require seven separate human delegates. Each engine supplies inverse/replay behavior consistent with its approved ownership and semantics. One compound user action remains one History unit. Missing references/assets, invalid structure, or conflicting operation semantics reject the complete restoration; no partial restoration, dangling references or silent identity replacement is allowed. An engine must not report Undo/Redo success until Core admission, durable Persistence Commit and correct History Publication are confirmed.

### Evidence and gate effect

This approval closes the owner-decision/design questions covered by these eight items. It is not implementation, executable contract, source integration, test, crash-recovery or runtime evidence. All five blockers remain OPEN pending their required evidence: BLK-CH-G3-01/-02/-05 OPEN / CRITICAL; BLK-CH-G3-03/-04 OPEN. G3 remains PARTIAL / IN PROGRESS — NOT MET; Document Core and Persistence remain OPEN; Command & History remains PHASE HOLD. No G4/G6 transition is implied. Existing implementation prohibitions remain in force.

**Next action:** perform one bounded evidence reconciliation against the current source and existing DAC/OER records, map each acceptance obligation to an existing owner issue (#17–#20 and #5–#11), and identify the smallest executable evidence package that can resolve the five blockers without duplicating discovery.


## G3 Round 38 — source-level evidence adjudication after Round 37 (2026-12-01)

**Inspected baseline:** repository `mmnmmn3232-stack/exam-editor-pro-build`, branch `phase-2-engine-map`, HEAD `5155e976336a1abd603818fc06864851c58878ce` (Round 37 documentation commit). This was a read-only inspection; no source, tests, CI, database, APK or runtime state was changed or executed.

### 38.1 Direct source findings

| Evidence | Exact source | Finding | G3 impact |
|---|---|---|---|
| EV-G3-38-01 | `lib/data/exam_database.dart`, blob `5f30513263c4ba2f590436e06f084b65e43f0e5c`, lines 12–36, 48–52 | SQLite database version 2; `exams` row has no Persistence-owned DocumentRevision, operation-result ledger, receipt-consumption record or delivery/outbox records. `save` performs `insert(... conflictAlgorithm: replace)`; no revision compare-and-swap or receipt gate is present in this method. | G3-01/-03/-05 remain unimplemented in the inspected path. |
| EV-G3-38-02 | `lib/features/editor/exam_editor_page.dart`, blob `fa121a1df84291e5c92ce5b176aa2c25bf3540f5`, line 105; `lib/features/exams/exam_home_page.dart`, blob `e175fc5f509b62f0be48d6c944d03f4b05e84544`, line 44; `lib/data/legacy_import_service.dart`, blob `aff4d54e89d826a980d6fb562aacc8a5ca6cdde9`, line 189; `lib/data/backup_service.dart`, blob `304d595c89871e8f42ba301863e8a103be9b3a55`, line 107 | Four production producer paths call raw `ExamDatabase.instance.save` directly: editor save, new-document creation, legacy import and backup restore. No Core admission hand-off is present at these call sites. | Exact-candidate admission and no-bypass requirement remain open (G3-03; contributes to G3-01/-05). |
| EV-G3-38-03 | `lib/models/exam_document.dart`, blob `3c66573780d71ad7ac8b9b61fceddb81a7534cd1`, lines 1–35 and 190–240 | ExamDocument schemaVersion is 1; image/background/branding references are stored as string paths/content values. No stable AssetId or normalized asset-reference model appears in the inspected document model. | Production E6 identity/registry/reference lifecycle is not evidenced (G3-04). |
| EV-G3-38-04 | `lib/data/backup_service.dart`, blob `304d595c89871e8f42ba301863e8a103be9b3a55`, lines 54–107 | Backup restore writes decoded asset files into final folders before calling raw document save. No staged-operation journal, post-Commit finalization, definitive-noncommit compensation or indeterminate-outcome retention is present in this path. | E6/Persistence cross-store recovery remains open (G3-04). |
| EV-G3-38-05 | `test/exam_database_test.dart`, blob `ba6d2cb891d960a97018935f355ebd8c39875ae8`, lines 30–80 | The SQLite integration test proves create/save/reopen/update/delete and explicitly asserts that saving the same ID replaces its row. It does not test CAS, concurrent writers, receipt checks, durable operation lookup, commit-indeterminate recovery or outbox delivery. | Existing test is not proof for G3-01/-02/-03/-05. |
| EV-G3-38-06 | `test/engine_poc/assets_registry_poc_test.dart`, blob `5b8e223c536ba8b33e686df10e4e817eb674525f`, lines 1–92 | Asset registry is a research-only in-memory PoC with export/import of ID/bytes, duplicate-ID rejection and missing-reference behavior. It is explicitly not the production asset schema and does not test filesystem staging or Persistence integration. | Useful feasibility evidence only; not E6 production lifecycle proof (G3-04). |
| EV-G3-38-07 | Recursive source inventory at inspected HEAD | All 19 `lib/**/*.dart` files were scanned for Operation ID, Candidate ID, DocumentRevision, AdmissionReceipt, AssetId, Undo/Redo and transaction markers. No production Command & History/receipt/revision/asset-registry implementation was identified; the only database writes are the four direct producer calls above. | Confirms the bounded source gap; does not claim absence beyond the inspected branch/source universe. |

### 38.2 Existing request and decision reconciliation

- Issues #17–#20 remain OPEN with zero comments at this inspection. Their original questions are now substantially answered at the **Project Owner design-decision** level by Rounds 35–37, but the technical contract and evidence obligations remain unfulfilled. Reuse these issues; do not create replacements.
- Issues #5–#11 remain OPEN with one comment each at this inspection. The Project Owner has already approved the E1–E7 inverse/replay semantic declarations in Rounds 28–34. No seven-person human-delegate roster is a prerequisite for continued technical discovery. These issues remain evidence-request records; approval of semantics is not implementation or executed-test evidence.
- DAC-DC-001 remains an owner-approved design baseline only. Its own evidence matrix DAC-01…DAC-26 and later DAC-27…DAC-32 are proof obligations, not evidence that tests exist or have run.

### 38.3 Consolidated G3 closure package — three vertical evidence bundles

To minimize repeated rounds, the remaining work is consolidated into three cross-system bundles rather than five isolated owner conversations:

**Bundle A — Admission, commit and reconciliation (BLK-CH-G3-01/-03/-05).** Produce the versioned Core/Persistence hand-off contract and a bounded feasibility proof for: opaque Operation/Candidate IDs and uniqueness; immutable candidate plus exact single-use Core receipt; commit-time fingerprint/context verification; atomic expected-revision CAS; durable Operation ID outcome lookup; all COMMITTED/NOT_COMMITTED/REVISION_CONFLICT/COMMIT_INDETERMINATE transitions including a later writer; and proof that all four production producer routes cannot bypass Core. Reconcile #17 and #18; include #19 where command lifecycle is affected.

**Bundle B — Durable result delivery and History (BLK-CH-G3-02, with shared identity/reconciliation cases).** Specify and prove the single atomic creation of the two independent delivery intents, stable per-obligation IDs, receiver deduplication, durable acknowledgements, DocumentRevision ordering, retry/recovery after each interruption window, and no repeated Commit. Apply the approved restart rule: reconcile pending obligations, then start a fresh empty session History stack; operation results remain queryable. Reconcile #19 and record the now-approved policy response to #20.

**Bundle C — E6 cross-store lifecycle and engine inverse/replay (BLK-CH-G3-04).** Replace path-only identity in the target model with stable AssetId/managed references; specify stage/verify, durable availability before admission, post-Commit finalization, definitive-noncommit compensation, indeterminate retention and reference-aware cleanup. Crosswalk the already approved E1–E7 semantic declarations to concrete inverse/replay payload obligations and one compound-action boundary; define whole-operation rejection for missing references/assets and invalid restoration. Reconcile #10 and the existing #5–#11 evidence requests without waiting for seven new human approvals.

**Phase 2 / Phase 3 boundary:** Phase 2 G3 closure requires complete, internally consistent technology-neutral contracts, resolved ownership/failure semantics, bounded feasibility evidence where a material uncertainty changes the implementation plan, and acceptance/evidence mapping. Production integration, full fault-injection suite, device/runtime validation and complete regression execution remain Phase 3 unless separately authorized. A PoC is not production proof; a written test definition is not an executed test.

### 38.4 Current disposition and next action

The source inspection confirms the implementation gaps; it does not close any blocker. BLK-CH-G3-01/-02/-05 remain OPEN / CRITICAL; BLK-CH-G3-03/-04 remain OPEN. G3 remains PARTIAL / IN PROGRESS — NOT MET. Document Core and Persistence remain OPEN; Command & History remains PHASE HOLD; G4/G6 remain NOT STARTED. No formal requirement is upgraded to Present/Verified.

**Next action:** execute Bundle A as one consolidated technical-contract/feasibility round, because its exact-candidate admission and durable commit boundary is the prerequisite for safe History and E6 coordination. Keep Bundle B and C mapped and do not reopen their approved owner decisions. No production implementation, schema/migration, API freeze, test execution, CI/APK or device/output work is authorized by this source review.


## G3 Round 39 — Bundle A draft: admission / commit / reconciliation contract (2026-12-01)

**Status: TECHNICAL CONTRACT DRAFT — derived from approved Rounds 35 and 37 and DAC-DC-001; not yet frozen as an API, payload or schema.** This round consolidates BLK-CH-G3-01/-03/-05 into one transition contract. It does not authorize implementation or test execution.

### 39.1 Authority and identity tuple

For every logical mutation, the shared change gateway creates one Operation ID. The candidate submitted for that attempt has one immutable Candidate ID. Both identifiers are opaque, use at least 128 bits of random entropy, work offline and are independent of content. Core derives the canonical fingerprint using the already approved `exam-document-c14n-v1` / RFC 8785 / SHA-256 baseline. Persistence owns `DocumentRevision = (generationId, sequence)` and its atomic compare-and-swap.

The admission receipt is issued only by Core and binds: Operation ID; Candidate ID; document identity; schema identity/version; canonicalization identifier and fingerprint; expected base DocumentRevision (or expected absence for create); validator/applicability manifest and policy versions; and the admission decision context. The candidate is immutable after admission. Persistence must verify the same candidate and context at the commit boundary. Receipt consumption and the document write must share the same atomic transaction: rollback means the receipt was not consumed; successful Commit means it was consumed exactly once.

### 39.2 Logical Persistence operation record

**Proposed logical record, not a physical schema:** Persistence maintains an authoritative durable record keyed by Operation ID. It binds the document, Candidate ID, canonical fingerprint, expected base revision, receipt identity/context, current operation/attempt state, final result when terminal, committed revision when successful, and the two obligation identities/states when applicable. The record must remain queryable across process restarts and later document revisions. Physical table layout, indexes, serialization and retention/compaction implementation are not selected here.

Persistence rejects reuse of an existing Operation ID with a different Candidate ID or different immutable candidate context. A repeated request for the same Operation ID and same Candidate ID returns/reconciles the existing operation; it never creates a second logical mutation.

### 39.3 Commit algorithm — required ordering

1. Receive the immutable candidate and Core-issued receipt; verify operation/candidate association and receipt issuer/context.
2. Resolve an existing Operation ID before attempting a new write. If it is already COMMITTED, return the original result and original DocumentRevision. If unresolved/indeterminate, reconcile it; do not start another Commit. If the same Operation ID is paired with a different candidate, reject without write.
3. Begin one Persistence transaction. Revalidate receipt scope, exact candidate fingerprint and expected base revision inside the concurrency-safe boundary.
4. For an update, compare the stored `(generationId, sequence)` to the expected base revision and advance sequence exactly once. For create, prove the document identity is absent and assign a fresh generation. Delete/recreate must use a new generation to prevent an ABA reuse.
5. In the same transaction, write the accepted document, resulting DocumentRevision, durable operation result, receipt consumption, Request Result Delivery intent and History Publication intent. All are committed together or none are.
6. Return the recorded result only after the transaction outcome is authoritative. Dispatching either delivery is a later action and cannot repeat Commit.

### 39.4 State and retry matrix

| Observed state | Meaning | Permitted next action | Identity rule |
|---|---|---|---|
| Core BLOCKED | No final admission decision; no receipt | Resume/retry only the same unchanged candidate while admission context remains valid | Reuse Operation ID + Candidate ID |
| Core REJECTED | Final admission rejection | Return terminal rejection; do not commit | Do not reuse either identity for a corrected attempt |
| Core ACCEPTED | Exact candidate admitted | Commit only with its matching, still-valid receipt | Same identities and exact candidate |
| COMMITTED | Durable write and operation result proven | Return the original result and original committed revision; never write again | Same Operation ID resolves to same result |
| Definitive NOT_COMMITTED, still eligible | This Commit attempt did not write; receipt/context remain valid | Retry the same logical operation | Reuse Operation ID + Candidate ID + still-unconsumed receipt |
| REVISION_CONFLICT | Expected base revision is stale | Reload/rebase, create a new candidate and obtain fresh admission | New Operation ID + Candidate ID + receipt |
| COMMIT_INDETERMINATE | Durable outcome cannot yet be proven | Query/reconcile by Operation ID; suspend mutations/Undo/Redo; no blind retry | Preserve original identities until resolved |
| Original COMMIT proven after later writes | The operation committed at an earlier revision and a later writer advanced the document | Return the original operation result and original revision; do not infer failure from the current revision | Original Operation ID remains authoritative |

**Important distinction:** retryable NOT_COMMITTED is an outcome of a commit attempt, not necessarily the terminal result of the logical operation, because Round 37 permits retry with the same identities while the exact receipt/context remain valid. The technical record must preserve that distinction. A revision conflict or Core rejection is terminal for that attempt and requires a new logical attempt as stated above.

### 39.5 Reconciliation proof rule

Persistence exposes a durable lookup by Operation ID that does not depend solely on the document's current row/revision. A COMMITTED result must return the recorded candidate identity, fingerprint and original committed revision even if a later writer has advanced the document. Persistence may report definitive NOT_COMMITTED only after recovery/inspection proves that the operation ledger is complete for the relevant transaction boundary and that no commit for the operation exists. A missing record without a completeness/recovery guarantee remains COMMIT_INDETERMINATE. No current-document comparison alone can disprove an earlier commit.

### 39.6 Proposed terminal-result delivery rule — technical recommendation awaiting contract reconciliation

The two delivery intents are created together with a successful Commit as approved in Round 37. For a terminal non-commit result (for example Core REJECTED or REVISION_CONFLICT), the draft recommendation is to durably record the terminal outcome and a Request Result Delivery intent without creating a History Publication intent. BLOCKED, COMMIT_INDETERMINATE and retryable NOT_COMMITTED remain queryable non-final states and do not emit a final result acknowledgement. This distinction follows the approved meaning of the two obligations but still needs reconciliation with the detailed receiver contract in Bundle B; it is not a newly approved product policy.

### 39.7 Required feasibility cases (definitions only; not authored or run)

- A-01: same Operation ID + same Candidate ID repeated before/after restart returns one result and never duplicates a write.
- A-02: same Operation ID + different Candidate ID is rejected without changing the document.
- A-03: altered candidate, fingerprint, base revision, schema or validator context invalidates the old receipt.
- A-04: receipt is consumed exactly once with Commit; transaction rollback leaves no consumed receipt or partial document/result/outbox state.
- A-05: two writers using the same base revision produce at most one successful Commit; the other receives REVISION_CONFLICT and must rebase with fresh identities.
- A-06: interruption before transaction, during transaction, after durable Commit but before caller acknowledgement, and during reconciliation produces no false success or duplicate Commit.
- A-07: operation ledger proves the original committed revision after a later writer has advanced the current document.
- A-08: missing operation record with incomplete recovery evidence remains INDETERMINATE; it is never guessed as NOT_COMMITTED.
- A-09: all four production producer routes (new document, editor save, legacy import, backup restore) pass through the shared admission/commit boundary; no raw-save bypass remains.
- A-10: create, update, delete/recreate and stale-receipt cases verify generation/sequence and ABA protection.

### 39.8 Remaining technical contract items — no owner decision requested yet

1. Define the durable operation-ledger completeness/recovery guarantee and safe retention/compaction rule. At minimum, records cannot be removed while an operation is unresolved or either delivery is pending; the required queryability across later revisions must survive compaction.
2. Reconcile how terminal non-commit outcomes create Request Result Delivery records and how retryable NOT_COMMITTED remains distinct from a final operation result.
3. Specify the transaction/recovery linearization evidence for the actual Persistence technology without assuming SQLite behavior before the implementation design is reviewed.

**Disposition:** Bundle A now has one consolidated transition draft and ten bounded feasibility cases. BLK-CH-G3-01/-03/-05 remain OPEN / CRITICAL until the technical contract is reconciled and the required feasibility evidence is accepted. No source implementation, schema, API or tests were changed or executed. Bundle B and C remain queued behind this boundary.

## G3 Round 40 — Bundle A terminal-result and retry semantics approved (2026-12-01)

**Project Owner decision: APPROVED — both rules together.** This decision completes the owner-policy portion of the remaining Bundle A terminal-result ambiguity; it does not close the technical feasibility or evidence requirements.

1. **Retryable `NOT_COMMITTED` is non-final.** While the outcome remains eligible for retry, the same Operation ID and Candidate ID are retained. The operation remains queryable and retryable under the already approved candidate/receipt/context validity rules. No terminal result acknowledgement is sent while the outcome remains retryable. A retry must not create a new logical operation or candidate.
2. **Final outcomes that did not save a document change** (including final Core rejection and revision conflict) are recorded and delivered only through Request Result Delivery. They do not create History Publication because no accepted document mutation was committed. Revision conflict still requires reload/rebase and a new candidate/attempt identity for a subsequent attempt.

This does not change the separate treatment of `BLOCKED` and `COMMIT_INDETERMINATE`: both remain non-final/queryable; `COMMIT_INDETERMINATE` requires authoritative reconciliation and forbids blind retry. A confirmed Commit continues to create both independent delivery obligations atomically with the committed revision.

**Bundle A disposition:** the owner decision gap concerning retryable versus terminal non-commit delivery is RESOLVED. The remaining Bundle A technical proof items remain open: operation-ledger completeness/recovery/retention, concrete Persistence transaction and linearization proof, exact Core receipt enforcement/consumption, and feasibility evidence for all producer routes and failure cases. BLK-CH-G3-01/-03/-05 remain OPEN pending those proofs; G3 remains NOT MET. No implementation, schema/API freeze, or test execution is authorized by this decision.

**Next action:** proceed to Bundle B using this settled delivery distinction; do not reopen Round 37, E1–E7, or the two Round 40 rules.

## G3 Round 41 — Bundle B delivery/recovery contract draft (2026-12-01)

**Status: CONSOLIDATED TECHNICAL DRAFT FOR PROJECT OWNER REVIEW — not an API/payload/schema freeze or implementation authorization.** This round converts the already approved Round 36/37 and Round 40 policies into a single deterministic delivery/recovery model for BLK-CH-G3-02. It does not reopen those decisions.

### Proposed contract

1. **Two durable obligation records, never one shared queue item.** A successful Commit atomically creates one Request Result Delivery obligation and one History Publication obligation, each with its own immutable Delivery ID, obligation type, Operation ID, delivery state and receiver acknowledgement state. A terminal no-save result creates Request Result Delivery only. A retryable `NOT_COMMITTED`, `BLOCKED` or `COMMIT_INDETERMINATE` creates no terminal result acknowledgement; `COMMIT_INDETERMINATE` is reconciled before any retry.
2. **Delivery identity and idempotency.** Each Delivery ID is allocated once when its obligation is durably created and is reused unchanged for every attempt. The receiver durably deduplicates by Delivery ID and obligation type; repeating an already accepted delivery returns the original acceptance without repeating its effect. Operation ID remains the logical-operation correlation key and is not used as a substitute for the per-obligation Delivery ID.
3. **Acknowledgement means durable receiver acceptance.** Sender dispatch or network send is not completion. The receiver first durably records acceptance (and the idempotency key) with its effect, then returns acknowledgement. The sender marks the obligation acknowledged only after that acknowledgement is durably recorded. Lost acknowledgements cause safe redelivery with the same Delivery ID.
4. **History ordering and cursor.** History Publication is ordered per document by committed DocumentRevision. A later revision must not be applied or acknowledged as the next transition while an earlier committed History transition remains unresolved. Command & History accepts a transition idempotently, durably records the accepted transition, then acknowledges it; only after the sender durably records that acknowledgement may the publication cursor advance. A revision gap or conflicting duplicate blocks advancement and triggers authoritative reconciliation; it must never be silently skipped or reordered.
5. **Independent dispatch and recovery.** Request Result Delivery and History Publication may progress independently; failure or delay of one does not change the other's state and never repeats document Commit. Recovery resumes each outstanding obligation from its own durable state. If the receiver accepted but the sender did not persist the acknowledgement, resend the same Delivery ID and obtain the original acceptance. If the sender persisted the acknowledgement, do not resend that obligation.
6. **History-pending barrier and restart.** In the originating live session, a committed document is reported saved while History Publication is pending; reads remain available and new mutations plus Undo/Redo remain suspended until the required ordered History acceptance is durably acknowledged. On process restart, reconcile outstanding obligations before enabling mutations. Once reconciliation settles, start a new session with an empty Undo/Redo stack; do not restore the previous session's stack. Operation outcomes remain queryable by Operation ID.
7. **No false completion.** The overall operation may report document-saved after confirmed Commit, but delivery completion is reported only when each applicable obligation is acknowledged. A terminal no-save result is complete only after its Request Result Delivery acknowledgement; it has no History Publication to await.

### Minimum interruption/acceptance matrix

| Interruption point | Required recovery result |
|---|---|
| Before atomic Commit | No committed document/revision or delivery obligations; reconcile operation outcome through Bundle A |
| After Commit, before either dispatch | Both obligations remain durable and independently pending |
| Request Result receiver accepts, acknowledgement is lost | Redeliver same ID; receiver returns original acceptance; no duplicate result effect |
| History receiver accepts, acknowledgement is lost | Redeliver same ID; receiver returns original acceptance; no duplicate History transition |
| One obligation acknowledged, the other pending | Preserve the acknowledged state; recover only the pending obligation |
| Earlier History revision unresolved while later revision exists | Do not skip/reorder; reconcile the gap and hold the History cursor |
| Sender records History acknowledgement, then crashes before cursor update | Reconstruct/advance cursor from durable acknowledgement without replaying the transition effect |
| Restart with pending History | Reconcile pending obligations; then begin a fresh empty session History stack |
| Terminal no-save result | Deliver result only; never create a History entry/publication |

### Evidence still required

The draft requires bounded feasibility evidence for atomic creation of both obligations with Commit; independent durable state transitions; Delivery ID uniqueness/stability; receiver-side durable inbox/deduplication; acknowledgement persistence; ordered History acceptance/cursor recovery; every interruption row above; and proof that no delivery retry repeats Commit or duplicates an effect. These are not evidenced by the current inspected production source. BLK-CH-G3-02 remains OPEN / CRITICAL until contracts and evidence are accepted. No implementation, schema/migration, API freeze, test execution or gate transition is authorized.

**Project Owner review requested:** approve the seven contract rules and interruption matrix as one Bundle B package, or identify a specific numbered rule to adjust. After approval, reconcile the package against existing issues #19/#20 and record the smallest evidence plan; do not create duplicate issues.

## G3 Round 42 — Bundle B owner approval (2026-12-01)

**Project Owner decision: APPROVED — all seven contract rules and the complete interruption matrix.** The Round 41 Bundle B draft is now owner-approved as the controlling technology-neutral policy/contract direction. No Round 36/37/40 decision is reopened.

The approved rules are: (1) separate durable Request Result Delivery and History Publication obligations, with result-only delivery for terminal no-save outcomes; (2) immutable per-obligation Delivery IDs reused across retries; (3) receiver-side durable deduplication and acceptance recorded with the effect before acknowledgement; (4) per-document DocumentRevision-ordered History acceptance, with acknowledgement durably recorded before cursor advancement and no skipping gaps; (5) independent dispatch/recovery without repeating Commit; (6) the live-session History-pending barrier and restart reconciliation followed by a fresh empty session History stack; and (7) no false completion—document-saved status is distinct from delivery completion, and no-save terminal results complete through Request Result Delivery only.

The full Round 41 interruption matrix is approved, including pre-Commit interruption, post-Commit/pre-dispatch, receiver acceptance with lost acknowledgement for either channel, one obligation acknowledged while the other remains pending, History revision gaps, crash after acknowledgement persistence but before cursor advancement, restart with pending History, and terminal no-save outcomes.

**Evidence boundary:** owner approval does not prove atomic outbox creation, stable ID uniqueness, receiver inbox/deduplication, durable acknowledgement, ordered History cursor recovery, or crash safety. BLK-CH-G3-02 remains OPEN / CRITICAL until enforceable contracts and bounded feasibility evidence are produced and reviewed. G3 remains NOT MET. No implementation, schema/migration, API freeze, test execution, or gate transition is authorized.

**Next action:** reconcile existing issues #19 and #20 against the approved package; map each acceptance obligation to existing work/evidence without creating duplicate issues; then define the smallest bounded feasibility/evidence package. Continue to Bundle C only after this reconciliation is recorded.

## G3 Round 43 — Bundle B existing-issue reconciliation completed (2026-12-01)

The approved Round 42 Bundle B package has been reconciled against existing issues; no duplicate issues were created.

- **Issue #19 — Command & History lifecycle / publication recovery:** added the Round 42 binding policy decisions and clarified the remaining Command & History/Persistence technical evidence: enforceable lifecycle/edge contracts, receiver-side durable History acceptance/idempotency, acknowledgement and cursor persistence/reconstruction, revision-gap reconciliation, and bounded crash/recovery feasibility. Issue remains OPEN for technical evidence; owner-policy ambiguity is resolved.
- **Issue #20 — Project Owner session/product policy:** recorded the explicit approval: confirmed Commit remains saved; live-session reads remain available while mutations and Undo/Redo are suspended during pending History; after restart reconcile obligations and begin a fresh empty History session; distinguish saved document from pending History/delivery; terminal no-save results have no History Publication. Issue remains OPEN only for technical reconciliation/evidence, not another owner decision.

GitHub comments: #19 comment `7312367024`; #20 comment `7312368110`. No implementation, API/schema freeze or tests were authorized. BLK-CH-G3-02 remains OPEN / CRITICAL pending enforceable contracts and feasibility evidence.

**Next action:** proceed to Bundle C (E6 asset lifecycle and E1–E7 inverse/replay crosswalk) using the already approved E6 and E1–E7 semantics; do not reopen Bundle B or create duplicate owner requests.

## G3 Round 44 — Bundle C consolidated contract proposal (2026-12-01)

**Status: CONSOLIDATED PROPOSAL FOR PROJECT OWNER REVIEW.** This package translates the already approved Round 37 E6/engine decisions into a technology-neutral, testable boundary contract for BLK-CH-G3-04. It does not reopen E1–E7 or E6 decisions, does not request seven new human approvals, and does not freeze APIs, payloads, schemas or storage mechanisms.

### C1. E6 asset identity and reference invariants

1. **Stable identity:** E6 issues opaque, stable AssetIds. AssetId identifies a managed asset record and is independent of path, filename, array position, page position, question numbering and content hash. An AssetId is never silently reassigned to different bytes. Byte deduplication, if later implemented, must not merge or change logical identities without an explicit owner-approved equivalence rule.
2. **Integrity-bound record:** a managed asset record binds its AssetId to the exact managed bytes and verified metadata needed to resolve them (including media/type information, byte length and integrity checksum; dimensions/decodability where applicable), plus its lifecycle state and provenance. A consumer relation points to AssetId, not a filesystem path or embedded mutable byte string.
3. **Normalized references:** the referencing engine owns the semantic relation; E6 owns the normalized resource-reference record and its accounting. A reference must identify its owner namespace/entity and relation role/order where relevant. Core checks reference closure and candidate consistency; it does not issue AssetIds or reinterpret the relation.
4. **Share versus clone:** attaching another consumer to the same managed resource adds a reference to the same AssetId. An explicit independent asset clone creates a new AssetId and independently managed bytes. E7 copy/duplicate and other engines' semantic copy rules decide whether a relation is shared or cloned; E6 executes the resource operation and never guesses.
5. **No premature purge:** detach/delete removes or changes the relevant relation, not the bytes by default. Physical cleanup is permitted only when no accepted document, active History entry, pending operation, unresolved commit, Request Result/History delivery or other declared managed relation can still reach the AssetId. Reference accounting must be authoritative and recoverable; a cache or path scan is not proof of zero references.

### C2. Staging, admission, commit, finalization and compensation

The binding logical order is:

**validate source → stage durable bytes → verify bytes/metadata/integrity → create stable AssetId and candidate-bound reference report → request Core admission → Persistence Commit of accepted document plus durable asset catalog/reference state → E6 finalization/promotion → conservative cleanup.**

- Before Core acceptance, staged bytes are provisional and cannot become a permanent accepted-document reference. Cancel/reject releases only resources proven unreferenced and safe to discard.
- Core's admission report is bound to the exact candidate and all AssetIds/references it uses. Persistence commits only that exact candidate and the corresponding durable asset catalog/reference delta at the same logical Commit boundary.
- SQLite transaction atomicity is **not** assumed to include filesystem/object bytes. The implementation must provide an explicit recoverable cross-store protocol; this proposal does not select a journal, outbox, staging directory, rename scheme or transaction technology.
- E6 finalizes/promotes only after confirmed Commit. Recovery is keyed by the same Operation ID and must be idempotent.
- E6 compensates staged/uncommitted resources only after authoritative, definitive NOT_COMMITTED. COMMIT_INDETERMINATE retains staged and old/new resources and forbids destructive cleanup until reconciliation proves the outcome.
- A post-Commit finalization failure does not roll back or repeat the committed document mutation. The document remains committed; the resource obligation remains recoverable and mutations that could invalidate the unresolved resource/history relationship remain blocked according to the approved shared-system barriers.
- A missing, corrupt, checksum-mismatched, undecodable or metadata-inconsistent required asset rejects the whole candidate or restoration before Commit. No partial document relation update, dangling AssetId or silent substitution is permitted.

### C3. Asset behavior across Undo/Redo

- The engine that owns a document relation supplies the semantic inverse/replay: E6 does not invent the meaning of attach/detach/replace in the document.
- Undo of attach restores the prior relation state; Undo of detach/delete restores the prior AssetId relation; Undo of replace restores the old AssetId and exact old bytes. Redo reapplies the originally accepted new relation/AssetId and exact bytes.
- Both old and new assets remain resolvable while any live document, history entry, pending operation or delivery can restore or reference either side. History retention is a reachability protection, not a reason to persist History across app restart; Round 37/B's session-only History policy remains unchanged.
- Undo/Redo changes the normalized reference set through a new admitted candidate and confirmed Commit. It does not directly mutate asset reference counts outside the shared candidate/commit lifecycle.
- If a required AssetId or its verified bytes are unavailable/corrupt, the entire Undo/Redo candidate is rejected; cursor and document remain unchanged. No best-effort partial restore, replacement with a visually similar asset, or silent new identity is allowed.
- After the session History entry expires/discards, an asset can be collected only if no accepted document or other pending/managed reference remains. Cleanup itself is idempotent and must tolerate interruption.

### C4. E1–E7 semantic inverse/replay crosswalk

| Engine | Canonical inverse must restore | Redo must reapply | Recompute / non-history boundary |
|---|---|---|---|
| **E1 Page & Canvas** | Exact page-space placement/size/transform, group membership and z-order for the same element identities; preserve hosted E2–E7 semantics. | Reapply the accepted transform to the same targets and stable parameters; stale/deleted targets reject the whole candidate. | Recompute bounds/render caches as derived. Camera, viewport, selection, guides, snapping and cancelled preview are not canonical history. |
| **E2 Text** | Exact logical source ranges, block/run/paragraph structure, formatting and direction; restore stable block/run identities and anchors needed by the operation. | Reapply the accepted source edit/format deterministically; if anchors or neighboring content no longer match the recorded preconditions, reject rather than guess a range. | Recompute shaping, measurement, line wrapping and caret/selection policy. Active IME composition, caret motion and selection movement are not entries. |
| **E3 Mathematics & Matrix** | AST topology, node values/relationships/identities, matrix dimensions, row/column/cell order and source-level transformations. | Reapply the same accepted source transformation against the expected structure/version; invalid topology or changed dependencies reject. | Recompute validation, evaluation and rendered math. Pure calculations and mathematical matrix inversion are not document Undo. |
| **E4 Geometry** | Construction inputs, constraints, dependency graph, stable point/vertex/construction identities, transformations and branch/continuity intent. | Reapply deterministic construction/constraint changes; unresolved branch/intersection ambiguity, missing dependencies or degenerate constraints reject the whole candidate. | Recompute dependent geometry/measurements in declared dependency order. Old screen coordinates alone are not a semantic inverse; viewport/selection/preview are excluded. |
| **E5 Chemistry** | Accepted chemical source, typed relationships, stable identities/anchors and relevant teacher-intent decisions for the accepted specialist action. | Reapply the accepted specialist action and revalidate its semantic constraints; changed/missing linked objects reject. | Recompute balancing/validation/rendered representations as required. Preview, rejected correction, cancelled edit and unaccepted proposal are not history. One accepted compound specialist action is one History unit. |
| **E6 Assets** | E6 does not own the semantic inverse of a document edit; it guarantees old/new AssetId and exact bytes remain resolvable and performs the corresponding managed-resource lifecycle transitions. | Resolve the exact same AssetIds/bytes and apply the consumer's requested reference delta; no identity substitution. | Verify integrity and recompute authoritative reference reachability. Cache/thumbnail regeneration is derived. |
| **E7 Exam & Question** | Question/Part/Content Block identity, hierarchy, semantic order, content relations, marks and image AssetId relations as one logical state. | Reapply the accepted structure/order/marks/relations; preserve identities for move/reorder, while copy/duplicate retains the IDs allocated by the original accepted copy operation on redo. | Recompute displayed numbering, totals, page fragments/reflow and derived labels. Page coordinates/fragments/display numbering are not semantic identity. |

### C5. Identity, compound action and all-or-nothing rule

- Undo restores the prior semantic entities and identities for an identity-preserving operation. Copy/duplicate intentionally creates new identities on the original accepted operation; Redo reuses those recorded identities rather than minting new ones on every replay.
- A compound user action spanning engines is exactly one logical History unit. All participants prepare their inverse/replay contributions before candidate admission. The combined result is one candidate, one Core admission, one Persistence Commit and one History transition.
- If any participant cannot prepare or validate its contribution, the complete Undo/Redo is rejected before Commit; no participant applies a visible partial semantic result. The cursor remains unchanged.
- If Core rejects or the operation is definitively not committed, the cursor remains unchanged and no partial semantic state is exposed. If Commit is indeterminate, freeze cursor movement and reconcile by Operation ID; do not compensate or retry blindly.
- After confirmed Commit, History Publication follows the separately approved Bundle B rules. A pending History publication does not undo the committed document; it suspends subsequent mutations and Undo/Redo in the live session while reads remain available.
- A stale target, missing reference, invalid graph/tree/constraint, conflicting semantic state or unavailable required asset is a whole-operation failure. Recovery is a new user operation/candidate after reloading/rebasing; no silent identity replacement or automatic best-effort merge is permitted.

### C6. Minimum bounded feasibility/evidence package

The minimum evidence set for BLK-CH-G3-04 is:
1. AssetId issuance/uniqueness and no-reassignment proof; normalized reference add/remove/share/clone accounting.
2. Exact-byte integrity and candidate-bound E6 validation report, including missing/corrupt/metadata mismatch rejection.
3. Crash/interruption matrix at stage, verify, Core acceptance, Persistence Commit, finalization, compensation and cleanup; include COMMIT_INDETERMINATE retention and Operation ID recovery.
4. Replace/delete/restore cases proving old/new bytes remain reachable while a live History entry can restore either relation, and cleanup only after all reachability protections end.
5. One positive and one negative inverse/replay fixture for each E1–E7 semantic family, including stable identity and derived-state expectations.
6. Cross-engine compound fixtures: E1 placement of hosted content; E7+E2+E6 question/text/image relation; E5+E2+E7 chemistry insertion; E3/E4 structure embedded in E7; asset replacement with both old/new resources history-reachable.
7. Atomic failure cases proving a failed participant causes no partial document mutation, no cursor movement and no asset purge; successful Undo/Redo proves Core admission, confirmed Commit and History Publication in order.

**Evidence classification:** these are proposed acceptance obligations, not tests authored or executed. Existing E6-L1-T08/T12/T14, E6-L2-T03/T05/T06 and E6-L1-T18, plus the E1–E7 acceptance IDs listed in the inverse/replay worksheet, remain specification anchors only. The existing in-memory asset-registry PoC is not production lifecycle evidence. Current production source has no evidenced production AssetId registry, normalized reference lifecycle, cross-store recovery, or shared Undo/Redo implementation.

**Project Owner review requested:** approve C1–C6 as one consolidated Bundle C package, or identify the specific numbered rule/table row to adjust. Approval would settle the policy/contract direction only; BLK-CH-G3-04 would remain OPEN until enforceable contracts and bounded feasibility evidence are accepted. No implementation, schema/API freeze, migration, test authoring/execution, CI/APK, device, PDF or print work is authorized by this proposal.

## G3 Round 45 — Bundle C owner approval recorded (2026-12-01)

**Decision: APPROVED by Project Owner.** The Project Owner explicitly approved the complete Round 44 Bundle C package C1–C6 without requested amendments.

Approval confirms the policy/contract direction for E6 asset identity, integrity, normalized references, staging and validation, Core/Persistence commit boundary, finalization/compensation/recovery, History-aware retention, E1–E7 semantic inverse/replay, compound-action atomicity and bounded evidence obligations. The approved proposal is now the owner-approved baseline for subsequent contract/evidence work. It does not reopen or alter the earlier approved E1–E7/E6 decisions.

**Important limits:** approval is not proof of implementation, test execution, cross-store atomicity, crash recovery, production AssetId/reference accounting or working Undo/Redo. No API/payload/schema/storage design is frozen. No implementation, migration, test authoring/execution, CI/APK, device, PDF or print work is authorized.

**Disposition:** Bundle C owner decision = APPROVED. BLK-CH-G3-04 remains OPEN pending engine-specific declarations, enforceable shared contracts and the bounded feasibility/evidence package in C6. G3 remains NOT MET. Continue with the consolidated remaining-blocker audit; do not create another owner-decision request for C1–C6.

## G3 Round 46 — consolidated five-blocker audit after A/B/C approval (2026-12-01)

**Audit basis:** controlling branch `phase-2-engine-map`; Rounds 35, 37, 40, 42–45; current issues #17–#20 and engine evidence requests #5–#11. This round supersedes earlier next-action text that still requested owner decisions for A/B/C. Those owner decisions are now settled. No new owner-policy question is being raised.

### 46.1 Five-blocker disposition

| Blocker | Owner-policy / design decision status | Remaining technical proof required | Gate |
|---|---|---|---|
| **BLK-CH-G3-01 — Persistence indeterminate commit** | Settled by approved operation identity/reconciliation rules and Bundle A (Rounds 35/40): Operation ID vs Candidate ID, immutable candidate retry identity, Persistence authority, no blind retry, authoritative reconciliation first. | Prove commit linearization and durable outcome record; authoritative post-restart lookup completeness/retention; distinguish committed, definitive non-commit and still-indeterminate outcomes including later revisions; show crash-window reconciliation by Operation ID without duplicate mutation. | OPEN / CRITICAL |
| **BLK-CH-G3-02 — History publication recovery** | Settled by Bundle B (Rounds 42/43) and #20 policy response: separate Request Result Delivery and History Publication; independent stable IDs/retries; atomic obligation creation with Commit; receiver durable dedup before ack; ordered revision acceptance; sender persists ack before cursor advance; live-session mutation/Undo/Redo barrier; restart creates new empty History session after reconciliation. | Prove durable outbox/inbox semantics and atomic Commit boundary; receiver-side dedup and durable acceptance; durable acknowledgements and ordered History cursor recovery; independent retries and full interruption/crash matrix; prove no delivery retry re-executes Commit. | OPEN / CRITICAL |
| **BLK-CH-G3-03 — Core exact-candidate admission receipt** | Design direction in DAC-DC-001 is established: Core alone admits the exact immutable candidate; receipt is correlated to operation, candidate/fingerprint and expected base revision; Persistence verifies at commit. | Define and enforce canonical fingerprint/canonicalization context, receipt authenticity and exact-candidate binding; prevent candidate mutation/TOCTOU or receipt reuse; verify base revision at commit; demonstrate no bypass path and rejection of stale/mismatched receipt. | OPEN |
| **BLK-CH-G3-04 — E6 lifecycle and E1–E7 inverse/replay** | Owner decisions E1–E7/E6 and Bundle C C1–C6 approved (Rounds 28–45). Engine semantics are not waiting on seven human signatures; the approved declarations are the project baseline. | Prove AssetId issuance/no reassignment, exact-byte integrity, normalized reference accounting, cross-store stage/commit/finalize/recovery/GC, History-aware retention; complete source/specification-to-acceptance crosswalk; bounded positive/negative inverse/replay and compound atomicity evidence across E1–E7. | OPEN |
| **BLK-CH-G3-05 — retry/rebase/idempotency** | Settled by Rounds 35/40 and Bundle A: same Operation ID + Candidate ID only for exact unchanged retry; changed candidate/base/admission context gets new identities; BLOCKED is non-final; NOT_COMMITTED retry is conditional; COMMIT_INDETERMINATE requires reconciliation; revision conflict requires reload/rebase. | Prove offline Operation ID issuer uniqueness/collision handling; immutable candidate identity/fingerprint; duplicate-request and duplicate-delivery matrix; definitive non-commit eligibility; revision-conflict rebase and later-writer behavior; no duplicate side effects under replay. | OPEN / CRITICAL |

### 46.2 Cross-check against current evidence sources

- Issues #17 (Persistence) and #18 (Document Core) remain OPEN with no new technical response in the reviewed issue state.
- Issue #19 remains OPEN for technical evidence only. Its Round 42 comment records Bundle B owner decisions; no new outbox/inbox or recovery proof is present in the reviewed comments.
- Issue #20 remains OPEN for technical reconciliation only. Its comment records that the owner-policy question is resolved; do not reopen it as a policy request.
- Engine evidence requests #5–#11 remain OPEN and unassigned; each reviewed issue contains the supplemental inverse/replay evidence request, not a new engine-owner declaration or runtime proof. This is an evidence intake status, not a requirement to wait for seven people. Use the approved E1–E7 owner-decision baseline and collect source-backed acceptance evidence.
- No new test execution, production conformance evidence, CI/APK result, or verified source change was supplied by this audit. Previously recorded source findings remain bounded to the scans and commits documented in their original rounds; this round does not claim a fresh whole-repository scan.

### 46.3 What is actually settled vs what blocks G3

**Settled:** all A/B/C Project Owner decisions; operation/candidate identity policy; retry/rebase policy; independent post-commit delivery obligations; live-session and restart History behavior; E6 asset lifecycle direction; E1–E7 semantic inverse/replay design baseline.

**Still blocking:** enforceable Core/Persistence/Command & History/E6 contracts and evidence of durability, identity binding, recovery, idempotency, reference integrity and atomic inverse/replay. No blocker is closed merely because its policy is approved.

### 46.4 Shortest defensible closure path

1. **One combined contract/evidence matrix for -01/-03/-05:** operation state × Core receipt state × Persistence authoritative outcome × base revision; state every allowed/forbidden retry and cursor effect. This avoids separate overlapping rounds.
2. **One combined recovery matrix for -02:** atomic creation of the two obligations, receiver dedup/ack, ordered History cursor, restart and all interruption points.
3. **One bounded Bundle C conformance package for -04:** asset lifecycle + E1–E7 inverse/replay crosswalk + representative cross-engine compound cases, with positive/negative and fault-injection evidence.
4. Reconcile each package against existing issues #17–#20 and #5–#11, record evidence references, then perform a single G3 exit audit. Do not create duplicate issues or repeat owner approvals.

**Gate:** all five blockers remain OPEN; G3 remains PARTIAL / IN PROGRESS — NOT MET. CS01-L1-002 and CS01-L1-004 remain PARTIAL/BLOCKED; CS01-L1-005 remains BLOCKED until their mapped evidence is accepted. Document Core and Persistence remain OPEN; Command & History implementation remains PHASE HOLD; G4/G6 not started.

**Authority boundary:** this is an audit and sequencing decision only. No API/payload/schema/storage freeze, implementation, migration, test authoring/execution, CI/APK, device, PDF or print work is authorized.

## G3 Round 47 — combined Operation/Core/Persistence transition matrix (-01/-03/-05)

**Status: technology-neutral contract proposal for review; not API, payload, schema or implementation design.** This round combines the three tightly coupled blockers to avoid separate, duplicative reviews. It applies the approved Rounds 35/40 identity and retry rules, Bundle A, and the settled Core/Persistence ownership boundary.

### 47.1 Identity invariants

- **Operation ID** identifies one logical user operation and is issued at the shared mutation entry boundary. It remains stable across retries that are explicitly eligible for that same unchanged operation.
- **Candidate ID** identifies one immutable candidate/admission attempt. A candidate cannot be edited in place after its identity/fingerprint is established.
- **Canonical content fingerprint** identifies the candidate's canonical content under an explicitly identified canonicalization context; it is not a substitute for Operation ID, Candidate ID or DocumentRevision.
- **DocumentRevision** identifies the durable document state and is owned by Persistence.
- Any changed candidate, changed base revision/admission context, or rebase creates a new Candidate ID and a new Operation ID, followed by fresh Core admission. An identical fingerprint against a different base revision is not the same admission attempt.
- Persistence is the sole authority for the durable operation outcome. Core is the sole authority for candidate admission. Neither may impersonate the other's decision.

### 47.2 Observable transition matrix

| Current condition / event | Required authoritative result | Allowed next action | Forbidden action / history consequence |
|---|---|---|---|
| New logical mutation begins | Shared entry boundary issues Operation ID; candidate is assembled immutably and receives Candidate ID before admission. | Submit that exact candidate for Core admission. | Do not reuse an identity from a different logical operation or mutate the candidate after fingerprinting. |
| Core returns **BLOCKED** | Admission is non-final; no Persistence Commit is authorized by this result. | Resume/retry the same unchanged operation and candidate only while the admission context remains valid. | Do not report final rejection or commit. If base/context changes, create new identities and re-admit. |
| Core returns **REJECTED** | Final no-save outcome for this operation/candidate. | Record and deliver the terminal Request Result. A later user correction is a new operation/candidate. | No Persistence Commit; no History Publication; do not retry the rejected candidate under the same operation identity. |
| Core admits candidate and issues a receipt | Receipt is bound to exact immutable Candidate ID/content fingerprint/canonicalization context, Operation ID correlation and expected base DocumentRevision. | Pass the exact candidate and receipt to Persistence for commit-time verification. | No edits, substitutions, receipt/candidate mismatch, stale-base commit or bypass around Core admission. |
| Persistence confirms **COMMITTED** | Durable operation result and new DocumentRevision are authoritative; both independent delivery obligations are created atomically with Commit under Bundle B. | Return/recover the committed result; independently deliver Request Result and ordered History Publication. | Never repeat the document mutation because either delivery is pending or its acknowledgement was lost. |
| Persistence confirms definitive **NOT_COMMITTED**, with retry eligibility | Durable lookup proves no commit occurred and the same exact candidate/admission context remains eligible. | Retry only under the approved identity rule for the unchanged operation/candidate; otherwise rebuild/re-admit with new identities. | No blind retry where the result is not authoritative; no mutation of the old candidate. |
| Persistence reports **REVISION_CONFLICT** | Expected base revision is stale; the attempted candidate did not commit. | Reload authoritative document state, rebase user intent into a new candidate, issue new Operation ID and Candidate ID, obtain fresh Core admission. | Do not retry old receipt/candidate against the new base; do not preserve old admission identity across changed context. |
| Persistence reports **COMMIT_INDETERMINATE** or transport/process fails before outcome is known | Outcome remains unresolved; Persistence must reconcile by Operation ID using durable authoritative records. | Keep the operation in a verifying state; query/reconcile until committed, definitive non-commit, or still unresolved. | No blind Commit retry, no destructive compensation, no final success/failure claim, no new mutations or Undo/Redo while unresolved. |
| Lookup finds a committed operation, possibly followed by later revisions | Durable operation record links the Operation ID to its committed result/revision; current document may have advanced. | Recover the original result and current authoritative document separately; do not replay the mutation. | Do not infer “not committed” because the current revision is newer or the original candidate is no longer current. |
| Lookup finds no operation record | Absence is meaningful only if Persistence can prove lookup completeness, retention and coverage of every commit linearization point. | If completeness is proven, classify definitive non-commit and apply retry eligibility; otherwise remain indeterminate and continue reconciliation. | No inference from a missing row/record alone; no blind retry. |
| Receipt missing, forged, expired by contract, mismatched, wrong base or wrong candidate | Persistence rejects before commit; no document mutation. | Rebuild/re-admit only as a new valid attempt if the user operation remains eligible. | No fallback to raw save or bypass path; no cursor movement. |

### 47.3 History/result consequences

- A final no-save result (Core rejection or other terminal no-save result) creates Request Result Delivery only; it creates no History Publication.
- A confirmed Commit creates both delivery obligations atomically, with independent stable delivery identities and independent recovery.
- A committed document remains saved even if History Publication is pending. In the live session, reads remain available while mutations and Undo/Redo are suspended until ordered History acceptance is durably acknowledged.
- History cursor advances only after receiver acceptance and sender acknowledgement are durably recorded in the approved order. Request Result Delivery completion does not imply History completion, and vice versa.
- On restart, reconcile durable obligations, then start a new session with an empty Undo/Redo stack; do not restore the previous in-memory stack.

### 47.4 Minimum proof obligations to close the combined cluster

1. **Identity:** offline issuer collision/uniqueness evidence; immutable candidate/fingerprint evidence; same-operation exact retry and changed-context new-identity cases.
2. **Core receipt:** receipt is Core-issued and bound to exact candidate, canonical fingerprint/context, Operation ID and expected base revision; commit-time verification is enforced with no bypass/TOCTOU path.
3. **Persistence outcome:** commit linearization and durable operation-result lookup; completeness/retention across restart and later revisions; crash injection around commit and response loss.
4. **Outcome matrix:** executable evidence for BLOCKED, REJECTED, COMMITTED, definitive NOT_COMMITTED, REVISION_CONFLICT, COMMIT_INDETERMINATE, missing lookup record with/without completeness proof, and mismatched receipt.
5. **No duplicate effects:** replay the same request after lost responses and process restarts; prove a committed mutation is not applied twice and delivery retry never invokes Commit.
6. **History interaction:** prove cursor and mutation barriers for each unresolved/committed/pending state, including later DocumentRevision and restart.

**Review focus:** approve or amend this transition model as one combined -01/-03/-05 contract proposal. Approval would settle the state-machine design direction only. All three blockers remain OPEN until the listed enforceable contracts and evidence are accepted. No API field names, wire payloads, database schema, storage mechanism, code or tests are defined or authorized.

## G3 Round 48 — Project Owner approval of combined -01/-03/-05 transition model (2026-12-01)

**Decision: APPROVED.** The Project Owner approves the complete technology-neutral transition model in Round 47 as the controlling combined contract direction for BLK-CH-G3-01, BLK-CH-G3-03 and BLK-CH-G3-05, without amendment.

The approved model includes:
- Distinct Operation ID, immutable Candidate ID, canonical content fingerprint/context and Persistence-owned DocumentRevision.
- Core as the sole candidate-admission authority and Persistence as the sole durable operation-outcome authority.
- Exact-candidate admission receipt binding to operation correlation, fingerprint/canonicalization context and expected base revision, with commit-time verification and no bypass/substitution.
- Explicit handling of BLOCKED, REJECTED, COMMITTED, definitive NOT_COMMITTED, REVISION_CONFLICT and COMMIT_INDETERMINATE.
- Authoritative reconciliation by Operation ID; no blind retry, compensation or final claim while outcome is indeterminate.
- New Operation ID/Candidate ID and fresh Core admission after candidate/base/rebase context changes.
- Bundle B delivery and History consequences, including no re-Commit on delivery retry and live-session mutation/Undo/Redo barriers.

**Disposition:** owner approval closes the policy/design-review question for the combined transition model only. BLK-CH-G3-01/-03/-05 remain OPEN pending enforceable Core/Persistence contracts and the proof obligations in Round 47. This approval does not establish ID issuer uniqueness, receipt authenticity/binding enforcement, commit linearization, lookup completeness, crash recovery, no-duplicate effects or History cursor correctness.

No API/payload/schema/storage freeze, implementation, migration, test authoring/execution, CI/APK, device, PDF or print work is authorized.

## G3 Round 49 — consolidated dual-delivery recovery matrix for BLK-CH-G3-02 (2026-12-01)

**Status: technology-neutral contract elaboration for review.** It applies approved Bundle B and does not select an outbox/inbox technology, define API fields, freeze schema, or authorize implementation/tests.

### 49.1 Durable invariants
1. Confirmed document Commit, durable operation result, Request Result Delivery obligation and History Publication obligation form one atomic durable outcome: all exist or none exist.
2. Each obligation has its own immutable Delivery ID, type, source Operation ID and committed DocumentRevision where applicable. Retries reuse the same ID.
3. A terminal no-save outcome creates Request Result Delivery only; no History Publication and no wait for a History receiver.
4. Receiver deduplication key is obligation type + Delivery ID. Receiver acceptance and its effect/History transition are durable before acknowledgement.
5. Sender persists acknowledgement before marking completion or advancing History cursor.
6. History cursor represents the highest contiguous acknowledged DocumentRevision per document; N+1 cannot pass unresolved N.
7. Delivery retry never invokes document Commit again.

### 49.2 Interruption and recovery matrix

| Interruption / condition | Required durable truth | Recovery | Forbidden |
|---|---|---|---|
| Failure before Commit linearizes | No committed change and no post-commit obligations. | Reconcile by Operation ID; retry only if definitively not committed and eligible. | Dispatching a false committed result. |
| Commit succeeds | Document revision, operation result and both obligations exist atomically. | Dispatch each obligation independently with its stored ID. | Committed document with missing obligation. |
| Crash during Commit/outbox creation | Atomic boundary yields complete committed set or no committed set. | Reconcile by Operation ID; dispatch only if complete set exists. | Partial obligation creation or recommit to repair. |
| Crash after Commit, before dispatch | Both obligations are durably pending. | Restart scans/reconciles and dispatches same IDs. | Assuming delivery completed because Commit succeeded. |
| Receiver has not accepted | No durable acceptance/effect exists. | Retry same identity. | Minting a new Delivery ID. |
| Receiver accepted and applied effect; acknowledgement lost | Receiver retains durable dedup record and effect. | Same-ID retry returns original acceptance without repeating effect. | Duplicate receiver effect. |
| Ack sent; sender crashes before persisting it | Receiver acceptance is durable; sender still sees pending. | Retry same ID; receiver returns prior acceptance; sender persists ack. | Assuming an unpersisted response is completion. |
| Sender persists ack | Ack is durably correlated to that obligation. | Mark obligation complete; for History, advance cursor only over contiguous acknowledged revisions. | Cursor advance before durable ack. |
| Request Result complete; History pending | First obligation complete, second pending. | Continue History independently; preserve live-session mutation/Undo/Redo barrier. | Unblocking mutations or claiming all delivery complete. |
| History complete; Request Result pending | History complete, first obligation pending. | Continue Request Result independently. | Treating History ack as Request Result ack. |
| N+1 arrives while N unresolved | Ordering gap is recorded; N+1 is not published out of order. | Hold N+1; recover N, then resume. | Skip, reorder or cursor jump. |
| Crash after History ack persisted but before cursor update | Receiver acceptance and sender ack durable; cursor may lag. | Reconstruct/advance cursor idempotently from acknowledged revision records. | Losing the transition or creating a new delivery. |
| Restart with pending History | Pending obligations and acknowledgements remain recoverable. | Reconcile obligations; begin a new session with empty Undo/Redo; reads remain available. | Discarding pending publication or restoring old in-memory History. |
| Terminal no-save | Request Result obligation only; no Commit or History obligation. | Deliver/retry same Request Result ID. | Inventing a revision or waiting for History. |
| Duplicate dispatch/restart replay | Same type + Delivery ID identify the same obligation. | Return original acceptance and persist ack if needed. | Duplicate effect, new ID or repeated Commit. |

### 49.3 Minimum evidence package
- Atomicity proof for Commit + operation result + both obligations, with crash injection at the durable boundary.
- Receiver durable dedup proof for both types: effect/acceptance before ack; lost-ack replay has no duplicate effect.
- Sender acknowledgement persistence proof, including crash between receiver response and local persistence.
- History ordering proof for N/N+1, gaps, duplicates and restart; cursor equals highest contiguous durably acknowledged revision.
- Independent-progress fixtures for Request Result complete/History pending and the inverse.
- No-recommit proof across repeated delivery, timeout and restart.
- Session-barrier proof: pending History blocks live mutations and Undo/Redo while allowing reads; restart reconciles and starts with empty Undo/Redo.
- Terminal no-save proof: Request Result only.

**Review focus:** approve or amend this complete dual-delivery recovery matrix as one Bundle B elaboration. Approval would not prove production durability. BLK-CH-G3-02 remains OPEN / CRITICAL until enforceable contracts and evidence are accepted. No API/payload/schema/storage freeze, implementation or tests are authorized.


## G3 Round 50 — Project Owner approval of Bundle B dual-delivery recovery matrix (2026-12-01)

**Decision: APPROVED without amendment.** The Project Owner approves the complete Round 49 interruption/recovery matrix as the controlling technology-neutral elaboration of Bundle B for BLK-CH-G3-02.

The approved matrix requires atomic durable creation of the committed document outcome and both independent delivery obligations; stable per-obligation Delivery IDs; receiver durable deduplication and effect-before-ack; sender acknowledgement persistence before completion/cursor advancement; contiguous per-document History ordering; independent recovery; restart/session barriers; no document recommit on delivery retry; and Request Result Delivery only for terminal no-save outcomes.

**Evidence status unchanged:** BLK-CH-G3-02 remains OPEN / CRITICAL pending enforceable contracts and technical proof of the atomic Commit/outbox boundary, receiver deduplication, acknowledgement persistence, cursor recovery, interruption safety and no-recommit. Approval does not select an implementation technology, freeze API/schema/storage, or authorize implementation or tests. G3 remains NOT MET.


## G3 Round 51 — consolidated Bundle C evidence package for BLK-CH-G3-04 (2026-12-01)

**Status: review package; applies approved C1–C6 and E1–E7 owner decisions without reopening them.** This is an evidence/verification plan, not an implementation design, API/schema freeze, or authorization to modify production or run tests.

### 51.1 Evidence lanes and acceptance gates

| Lane | Required claim | Minimum admissible evidence | Failure/negative cases | Exit condition |
|---|---|---|---|---|
| A. Asset identity & byte integrity | AssetId is stable, opaque, unique and never reassigned; catalog resolves the exact original bytes and metadata. | Source-backed issuer/catalog implementation; uniqueness and no-reassignment proof across restart/import/restore; byte digest/length/type verification tied to the exact staged bytes and candidate. | Collision, reused ID, changed bytes, missing bytes, metadata mismatch, corrupt/truncated payload. | Every fixture proves exact identity and byte resolution; all negative cases reject before Core admission/Commit. |
| B. Reference lifecycle & reachability | Shared references, independent clones, and all live document/History/operation/delivery reachability are accounted for; purge occurs only after reachability ends. | Source-backed reference owner and durable accounting transitions; before/after catalog snapshots for attach/detach/share/clone/replace/delete/restore; reachability proof across live History and pending operations/deliveries. | Double decrement, orphan reference, premature purge, clone reusing identity, shared attach duplicating bytes/identity incorrectly. | No reachable asset can be purged; no unreachable asset is retained indefinitely after safe cleanup; counters/catalog reconcile to canonical references. |
| C. Cross-store stage/commit/finalize/recovery | Staged bytes, candidate-bound reference report, Core admission, Persistence Commit and E6 finalization recover safely across distinct stores. | Actual implementation path and durable state snapshots at each boundary; crash/fault injection; same Operation ID idempotent recovery; authoritative Persistence outcomes. | Crash during stage/verify/admission/Commit/finalize/compensation/cleanup; definitive NOT_COMMITTED; COMMIT_INDETERMINATE; finalize failure after confirmed Commit. | No dangling document reference, lost committed asset, premature cleanup, duplicate Commit or unsafe compensation in any interruption window. |
| D. Engine semantic inverse/replay | Each E1–E7 restores its own canonical semantic state and stable identities; derived state is recomputed. | Per-engine source-backed inverse/replay payload/handler and paired before→after→Undo→Redo fixtures; compare canonical state and identity graph, not screenshots alone. | Missing/stale target, invalid graph/tree/constraint, unavailable asset, altered dependency/branch, failed participant preparation. | Every engine has positive and negative fixtures; Undo restores exact prior semantic state and Redo restores the same accepted outcome/identities. |
| E. Compound all-or-nothing | One cross-engine user action is one candidate, Core admission, Persistence Commit and History transition. | Cross-engine orchestration trace and durable snapshots proving all participants prepare before admission and no participant mutates partially; confirm Bundle B publication after Commit. | Inject failure at each participant preparation/admission/Commit/History boundary; one participant unavailable; stale cross-reference; indeterminate Commit. | Failure leaves all canonical participants and cursor unchanged; success commits one coherent compound state; indeterminate freezes cursor pending reconciliation. |
| F. History retention & cleanup | Undo/Redo can restore every asset relation while History is live; purge follows the approved reachability rule. | Integrated asset replace/delete/restore sequences across multiple History entries, session discard/restart boundaries and pending deliveries; catalog/byte checks before and after cleanup. | Old/new asset purged while reachable; cleanup while History/operation/delivery pending; stale reference after restart. | Both old/new bytes remain resolvable for all reachable history; cleanup only after every protecting reference is gone. |

### 51.2 Required cross-engine fixture set

1. **E1 + hosted engine:** move/resize/group/z-order of an E2/E3/E4/E5/E7-hosted object; Undo/Redo restores E1 page-space placement and transforms while hosted semantic state and identities remain unchanged.
2. **E7 + E2 + E6:** question/part text edit with image attach/replace/remove and reorder; restore Question/Part/Block/Run identities, source ranges, marks, order and exact AssetIds/bytes.
3. **E5 + E2 + E7:** accepted compound chemistry edit with text anchors and question membership; one Undo/Redo unit restores chemical source/relationships, anchors and membership.
4. **E3/E4 + E7:** embedded AST/matrix or constrained geometry edit; restore source/tree/graph identities and question membership, then recompute validation/solver/layout-derived state without mutating canonical source.
5. **E6 replace/delete + History:** old and new assets remain available through every reachable inverse/replay state; purge only after history and all other reachability end.
6. **Atomic fault sweep:** for each compound fixture, inject failure before/after participant preparation, Core admission, Persistence Commit, History publication and E6 finalization; assert no partial mutation/cursor movement and correct indeterminate recovery.

### 51.3 Evidence quality and traceability rules

- Evidence must identify repository commit, exact source/test paths, environment, fixture/input, expected and actual state, logs/artifacts, and result. A test ID or requirement statement alone is not execution evidence.
- Distinguish source inspection, executable test existence, test execution, passing result, and production/device/PDF evidence; never promote one class to another.
- The worksheet's E6-L1-T08/T12/T14, E6-L2-T03/T05/T06 and E6-L1-T18 plus E1–E7 acceptance IDs are traceability anchors only until actual implementation and execution artifacts are attached.
- The in-memory asset-registry PoC is not proof of durable catalog/reference accounting or cross-store recovery.
- Owner-approved semantics are settled; do not wait for duplicate owner declarations or reopen C1–C6. Record any genuine source conflict as a bounded exception with exact evidence.

**Review focus:** approve or amend this consolidated evidence package as the G3-04 verification plan. Approval will not close BLK-CH-G3-04. It remains OPEN until all applicable lanes and cross-engine fixtures are supported by admissible technical evidence. G3 remains NOT MET. No production implementation, API/schema/storage freeze, test authoring/execution, CI/APK, device, PDF or print work is authorized.


## G3 Round 52 — Project Owner approval of Bundle C evidence package (2026-12-01)

**Decision: APPROVED without amendment.** The Project Owner approves the complete Round 51 consolidated verification/evidence package for BLK-CH-G3-04, covering stable AssetId and byte integrity; reference lifecycle and reachability; cross-store stage/Commit/finalize/recovery; E1–E7 semantic inverse/replay; cross-engine compound atomicity; and History-aware asset retention/cleanup, including the required integrated fixtures and evidence-quality rules.

This approval confirms the verification plan only. It does not establish implementation conformance, test execution, or production/device/PDF evidence; does not promote any requirement to Present/Verified; and does not authorize production changes, API/schema/storage freeze, test authoring/execution, CI/APK or device/print work.

**Gate unchanged:** BLK-CH-G3-04 remains OPEN pending admissible technical evidence for every applicable lane and integrated fixture. BLK-CH-G3-01/-02/-03/-05 remain OPEN pending their own technical proof. G3 remains PARTIAL / IN PROGRESS — NOT MET.


## G3 Round 53 — Bounded repository source and CI evidence audit (2026-12-01)

**Audit baseline:** branch `phase-2-engine-map`, commit `712d511f180816c805bf0c11fc559ba7e23b22ea`; recursive Git tree reports 140 entries and is not truncated. This is a read-only source inspection; no tests were launched by this audit and no production files were changed.

### Source-backed findings

| Proof lane / blocker | Status in reviewed production source | Evidence and interpretation |
|---|---|---|
| Command lifecycle, Operation/Candidate identity, command dispatch, History journal/cursor, Undo/Redo (BLK-CH-G3-01) | **ABSENT** | No production command/history/undo/redo module appears in the complete branch tree. `lib/features/editor/exam_editor_page.dart` keeps edits in local widget state and calls `ExamDatabase.instance.save(_document())` directly. |
| Durable dual delivery, outbox/inbox, Delivery IDs, deduplication, acknowledgements and History publication cursor (BLK-CH-G3-02) | **ABSENT** | `lib/data/exam_database.dart` defines only the `exams` table and CRUD methods; no delivery/outbox/inbox tables or durable acknowledgement/cursor mechanics are present in the reviewed source. |
| Core admission, immutable Candidate binding, receipt verification, DocumentRevision/CAS and authoritative commit reconciliation (BLK-CH-G3-03/-05) | **ABSENT / PARTIAL** | No production Document Core admission boundary, Candidate/receipt model, revision/CAS or indeterminate-commit reconciliation was found. SQLite document persistence itself is **PRESENT** as basic CRUD, but `save()` uses `ConflictAlgorithm.replace` and does not implement the approved admission/commit protocol. |
| Stable AssetId catalog, normalized reference accounting and cross-store stage/finalize/recovery (BLK-CH-G3-04) | **PARTIAL — PoC only** | `test/engine_poc/assets_registry_poc_test.dart` defines an in-memory `PoCAssetRegistry` with duplicate-ID rejection and JSON byte round-trip. Its own comments identify it as research-only, not production schema. Production `ExamElement` in `lib/models/exam_document.dart` stores asset paths in `content`; `ExamDatabase` has no asset catalog/reference tables. Backup/PDF restore code copies bytes to filesystem paths, but does not supply stable AssetIds, reference graph accounting, or cross-store recovery. |
| E1–E7 semantic inverse/replay and compound all-or-nothing behavior (BLK-CH-G3-04) | **ABSENT in production; limited isolated PoCs** | The production tree has a single editor/model path rather than implemented E1–E7 command participants. Existing canvas, text, math, geometry and question PoC tests are isolated experiments; no production inverse/replay participant, shared History transition, compound admission/commit, or cursor-atomicity implementation was found. |
| Producer bypasses | **PRESENT** | `lib/data/backup_service.dart` and `lib/data/legacy_import_service.dart` both call `ExamDatabase.instance.save(...)` directly. This confirms import/restore do not currently pass through a shared command/Core admission boundary. |

### CI evidence checked

- Workflow definition: `.github/workflows/flutter-ci.yml` runs `flutter analyze`, then `flutter test`, then release APK build.
- Run **#921**, ID `46659097612`, head SHA `712d511f180816c805bf0c11fc559ba7e23b22ea`: **FAILURE**. Job step `Analyze` failed; `Test`, `Build APK`, and upload were skipped. [Run #921](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/actions/runs/46659097612)
- Run **#920**, ID `46659085204`, was **CANCELLED**. It is not a passing run.
- Therefore this audit has no passing CI/test-execution evidence for the audited commit. The failure's diagnostic log was not available through the read endpoint used in this pass; its cause is not inferred.

### G3 disposition

This pass supplies direct source evidence of major implementation gaps and producer bypasses. It does **not** close any blocker. BLK-CH-G3-01/-02/-03/-04/-05 remain **OPEN**; G3 remains **PARTIAL / IN PROGRESS — NOT MET**. Approved owner decisions and Rounds 45–52 are unchanged. No API/schema/storage freeze, implementation, test authoring/execution, CI rerun, or APK work was performed or authorized by this audit.

**Next shortest evidence step:** obtain the failed Analyze diagnostics for run #921, then map the existing source-level bypasses and missing production components to the smallest implementation/verification slices. Do not create another design round or reopen approved owner decisions.


## G3 Round 54 — Exact CI Analyze diagnostics extracted (2026-12-01)

Read-only extraction of workflow job logs for run #921 (run ID `46659097612`), job ID `142684795095`, commit `712d511f180816c805bf0c11fc559ba7e23b22ea`.

**Blocking analyzer errors (2):**
1. `poc/e5_renderer/lib/main.dart:3:8` — unresolved import `package:val_latex_flutter/val_latex_flutter.dart`.
2. `poc/e5_renderer/test/renderer_poc_test.dart:3:8` — same unresolved package import.

**Non-blocking analyzer infos:** 14 total, consisting of deprecated `package:flutter/material.dart` imports (new deprecation since Flutter 3.47), deprecated `withOpacity` uses, and two `prefer_initializing_formals` suggestions. These infos were emitted under `--no-fatal-infos`; the two unresolved imports caused exit code 1.

**Workflow consequence:** `Analyze` failed; `Test`, `Build APK`, and `Upload APK` were skipped. No test outcome can be inferred from this run. The workflow first runs `flutter create --platforms=android .` and then `flutter pub get`; dependency resolution succeeded, but the package import remained unresolved in the nested PoC project.

**Scope boundary:** This is a diagnosis only. No dependency/configuration change, test execution, CI rerun, APK build, or production modification was performed. Before any rerun, decide whether `poc/e5_renderer` is an intentionally isolated PoC requiring its own package configuration/dependency, or whether it should be excluded/structured differently for root-project analysis. Do not mask the errors or downgrade analyzer strictness without identifying the intended project boundary.

**Testing clarification:** The next CI run, once explicitly authorized and the analyzer issue is correctly resolved, should first establish a clean baseline: Analyze → existing Flutter test suite → APK build. That baseline does not prove G3. G3 verification requires dedicated tests for (a) Operation/Candidate identity and Core receipt binding; (b) commit linearization and indeterminate-commit reconciliation; (c) atomic creation and independent recovery of both delivery obligations with durable dedup/ack/cursor ordering; (d) AssetId/byte integrity, reference reachability, cross-store crash recovery; and (e) E1–E7 inverse/replay plus compound all-or-nothing and cursor stability. These are required future tests, not tests currently present or executed.

G3 blockers remain OPEN; G3 remains PARTIAL / IN PROGRESS — NOT MET.

---

## G3 audit closure — owner-approved classification

**Decision:** G3 is **CLOSED for Phase 2 audit**. This closure is limited to audit completeness and does not assert implementation, test, CI, or production readiness. The five former blockers remain traceable as implementation contracts; their absence from production code or technical evidence is not an audit blocker under the approved audit rule.

| Original ID | Required contract / deliverable | Contract owner(s) | Required by | Future acceptance evidence |
|---|---|---|---|---|
| BLK-CH-G3-01 | Deterministic commit-outcome lookup and reconciliation; authoritative Operation ID lookup, committed/not-committed proof, timeout/interruption recovery, and safe retry boundary. | Persistence, with Document Core and Command & History | Before the production save/commit path is enabled (L1 contract; implementation in its assigned execution level). | Tests prove recovery for committed, not-committed, and indeterminate outcomes without duplicate effects. |
| BLK-CH-G3-02 | Durable coordination of document commit and History publication, including outbox/journal, deduplication, restart recovery, and publication failure handling. | Command & History + Persistence | Before production Undo/Redo and History publication are enabled. | Tests cover commit-success/publication-failure, replay, deduplication, and restart recovery. |
| BLK-CH-G3-03 | Exact immutable candidate-to-receipt binding, including snapshot/fingerprint/revision representation and commit-time validation by Core. | Document Core + Persistence, with Command & History/producer integration | Before Command & History is connected to document admission and commit. | Tests reject stale or mismatched candidates and prove receipt identity matches the admitted candidate and base revision. |
| BLK-CH-G3-04 | E6 asset lifecycle and compound-operation side-effect contract: stage/promote/compensate, plus defined partial outcomes for compound Undo/Redo. | E6 + Persistence + affected engines + Command & History | Before enabling the affected asset or compound operations in each engine. | Tests cover success, failure, compensation, partial completion, Undo, and Redo outcomes. |
| BLK-CH-G3-05 | Identity and idempotency policy for retry, rebase, revision conflict, and duplicate suppression; preserve the approved identity rules. | Command & History + Document Core + Persistence | Before enabling retry/rebase/concurrency paths. | Tests prove no blind retry, duplicate suppression, fresh identities when candidate/base changes, and correct conflict handling. |

**Dependency bundles retained:** Bundle A = G3-01/G3-03/G3-05; Bundle B = G3-02; Bundle C = G3-04. These are coordination groupings, not new scope or new design decisions.

**Audit closure criteria recorded:** (1) required contract stated, (2) owner assigned, (3) dependencies identified, (4) latest required implementation point stated, and (5) future acceptance evidence defined. The technical evidence is deferred to implementation/verification; it is not required to close this audit.

**Explicit non-claims:** No production implementation, code change, test run, CI pass, APK, or technical proof is claimed by this closure. Prior approved decisions and original blocker IDs remain intact.

**Status:** `G3 — AUDIT CLOSED / IMPLEMENTATION CONTRACTS DEFERRED`.

---

## Authoritative gate-state synchronization and G4 entry — 2026-12-02

This section is the current controlling status and supersedes any earlier session snapshot or historical round conclusion that conflicts with it. Historical records remain unchanged as evidence of what was believed at the time.

### A. Current gate board

| Gate | Current status | Closure boundary |
|---|---|---|
| G0 — Baseline and audit control | **CLOSED** | Baseline, bounded source/requirements/test inventory and evidence controls established. |
| G1 — Runtime and mutation-route discovery | **CLOSED** | Static route discovery closed within the declared inspected source boundary; no runtime behavior inferred. |
| G2 — L1 ownership and architecture | **CLOSED** | Owner boundaries and the approved mutation-authority/history-lifetime policies are defined at architecture level. |
| G3 — L1 contracts and failure semantics | **CLOSED — PHASE 2 AUDIT ONLY** | Five former blockers are retained as implementation contracts with owners, dependencies, due points and future acceptance evidence. No technical conformance is claimed. |
| G4 — L2 command coverage and history workflows | **CLOSED — 2026-12-02** | All 22 operation/workflow rows reconciled; audit/specification closure only. |
| G5 — Cross-system integration and feasibility | **CLOSED — PHASE 2 AUDIT ONLY (2026-12-02)** | Eight integration edges reconciled, assigned and cross-mapped to controlling criteria and future acceptance obligations; no technical conformance claimed. |
| G6 — Closure review | **IN PROGRESS — 2026-12-02** | Apply the nine formal closure conditions to the completed G4/G5 audit records and verify carry-forward traceability. |

### B. Interpretation and status discipline

1. Gate closure is an audit-planning disposition, not a requirement implementation/verification status.
2. G0–G3 closure does not promote source/runtime requirements to Present or Verified. Existing requirement statuses remain as recorded until the relevant evidence and acceptance conditions justify a change.
3. The five original IDs BLK-CH-G3-01…05 are no longer Phase 2 audit blockers. They remain traceable implementation contracts and future acceptance obligations, grouped as Bundle A (-01/-03/-05), Bundle B (-02), and Bundle C (-04).
4. The source/CI findings in G3 Rounds 53–54 remain valid historical evidence of the inspected revision. Their technical findings do not reverse the owner's approved audit classification and do not reopen G3.
5. No code, schema, API, migration, tests, CI, APK, device, PDF or print work is authorized by this status update.

### C. G4 Round 1 — coverage matrix construction opened

**Bounded question:** What complete set of mutation/operation families must receive an explicit Command & History disposition, and what policy columns must be filled before G4 can close?

**Authoritative inputs:** G1 route inventory CH-G1-R01…R12; G2 owner-approved decisions DEC-CH-G2-01 and DEC-CH-G2-02; G3 approved contract bundles A/B/C; engine scope E1–E7; five-system boundaries in the controlling shared-system register.

**Coverage domains to reconcile (inventory prompts, not claims that all routes are currently implemented):**

| Domain | Required operation families to account for | Required G4 disposition |
|---|---|---|
| Document lifecycle | Create, open association, metadata/title/subject changes, delete/archive if in scope, duplicate if in scope | Canonical mutation route, command identity, undo policy and lifecycle boundary |
| Questions and exam content | Add, edit, delete, reorder, move, renumber, grade/mark changes, question grouping | Command mapping, logical unit, inverse/replay and compound boundaries |
| Pages and layout flow | Add, delete, reorder, move content across pages, overflow/reflow, page settings | Page Flow ownership, history unit, deterministic inverse/replay |
| Sheet settings and assets | Header/settings, logo add/replace/remove, image add/replace/remove, asset references | E6 asset contract, compensation, retention while History can restore |
| Engine-produced content | E1 Arabic/text, E2 math/matrix, E3 geometry, E4 SVG/graphics, E5 chemistry, E6 assets, E7 exam/question structures | Engine-owned domain operation declaration; Command & History orchestration only |
| Import and restore | PDF import, embedded-project restore, backup restore, legacy import | Batch boundaries, partial failure disposition, governed canonical mutation path |
| Output-related state | Export/print snapshot selection where unsaved edits exist | Read-only vs state mutation classification; hand-off to PDF & Print |
| History controls | Undo, redo, new command after undo, grouping/coalescing, non-reversible operation, unavailable/stale target | Explicit stack/cursor/branch/resource/failure policy |

**Mandatory matrix fields:** operation ID; feature/engine owner; producer/entry point; current source route/evidence or Unverified; required command contract; affected canonical state; Core admission obligation; Persistence hand-off; undo classification (reversible / compensated / non-reversible / excluded / undecided); redo classification; grouping/compound rule; failure and cursor outcome; acceptance scenario ID; owner approval needed; implementation level/due point; evidence status.

**G4 workflow questions to resolve:** logical command unit; compound all-or-nothing versus explicitly supported partial outcome; repeated-action coalescing; deterministic ordering; redo-branch disposal after a new command; behavior when an inverse participant or referenced asset is unavailable; history resource limits; behavior across save, close, reopen and document switch consistent with DEC-CH-G2-02.

**G4 exit condition:** every in-scope canonical mutation family is mapped or explicitly excluded with rationale and owner; every supported operation has an undo/redo disposition; compound/grouping/coalescing/ordering/branch/resource/lifecycle/failure policies are specified; each material behavior maps to an acceptance scenario and evidence method; unresolved cross-system details are assigned to G5 or a named later implementation/verification gate. No implementation or technical pass is implied.

**Next bounded action:** populate and reconcile the mutation-to-command/history matrix against the G1 route inventory and E1–E7 operation declarations. Do not repeat baseline discovery, reopen G2 decisions, or re-litigate G3 Bundles A/B/C.



## G4 Round 1A — first-pass mutation coverage matrix (2026-12-02)

Created the dedicated working matrix at `docs/architecture/PHASE-2_COMMAND_HISTORY_G4_MUTATION_COVERAGE_MATRIX.md` (commit `302c1d561bbd136d83960bd13307a29836b4b5d7`).

The matrix accounts for all CH-G1-R01…R12 and separates observed source routes from unverified scope prompts. It currently contains 22 operation/workflow rows covering document lifecycle, metadata, question content, pages, sheet settings/assets, PDF/embedded import, backup/legacy batches, engine-owned content E1–E7, page-flow operations, output snapshot selection, Undo/Redo and history policy.

**Important boundaries:** CH-G1-R11 document deletion remains unverified because no caller was found in the inspected Dart scope; CH-G1-R12 tool-output insertion remains unverified because no caller was found. Reordering/grading/general image/page-move families are recorded as coverage obligations, not asserted current routes. Backup/legacy batch semantics and restore scope remain owner decisions. Engine inverse/replay remains engine-owned and deferred for conformance evidence.

**Proposed workflow policy** is recorded, not yet owner-approved, except DEC-CH-G2-02 lifecycle behavior, which remains binding: save preserves in-memory history; close discards it; reopen starts a fresh history; histories are independent per open document/session. No numeric history limit is invented; measurement is deferred to Phase 3. No requirement is promoted to Present/Verified.

**G4 status:** IN PROGRESS. Round 1A is a first-pass coverage baseline, not gate closure. Next: reconcile owner decisions and operation scope, then complete policy disposition and map cross-system details to G5. No code/schema/tests/CI/APK/device/PDF/print work performed.


## G4 Round 1B — policy adjudication package (2026-12-02)

Added a consolidated recommended policy disposition to `PHASE-2_COMMAND_HISTORY_G4_MUTATION_COVERAGE_MATRIX.md`. It resolves the policy discussion into a coherent proposed baseline for CH-POL-01/02/03/05/06/08/11/12, preserves binding/derived CH-POL-04/07/09/10, and isolates remaining scope decisions for CH-L2-14/15/17/18/19 and restore workflows. This is a decision package, not assumed owner approval. G4 remains OPEN until the owner disposition and remaining coverage reconciliation are recorded. No implementation or tests.


## G4 Round 1C — owner approval and scope adjudication (2026-12-02)

**Project Owner decision: APPROVED without amendment.** The full CH-POL-01…CH-POL-12 policy baseline recorded in the G4 mutation coverage matrix is approved for the Phase 2 audit. DEC-CH-G2-02 remains binding and unchanged. This approval does not establish implementation or technical conformance.

**Scope decisions:** CH-L2-14 document deletion and CH-L2-15 tool-output insertion are out of current evidenced scope unless a supported requirement and reachable workflow are established. CH-L2-12/13 backup and legacy restore remain batch workflow candidates, with all-or-nothing as the default expected outcome and any allowed partial outcome explicitly reported; detailed UX and technical atomicity/recovery belong to G5. CH-L2-17 question ordering/grading/grouping, CH-L2-18 page movement/reflow, and CH-L2-19 general image operations remain conditional coverage obligations, not claims of implemented routes. CH-L2-20 export/print reads the latest in-memory canonical candidate including unsaved edits, without implicit save or History mutation; integration mechanics belong to G5.

**G4 status remains OPEN.** Policy adjudication is complete; only row-by-row exit reconciliation for CH-L2-01…CH-L2-22 remains. Each supported operation must map to acceptance scenarios and evidence methods; each excluded/deferred item must have a rationale and later-gate assignment. G5 and G6 remain NOT STARTED. Audit/specification only: no implementation, tests, CI, APK, device, PDF or print work is authorized.


## G4 Round 1D — row-by-row reconciliation and gate exit (2026-12-02)

The 22-row matrix now records every CH-L2-01…CH-L2-22 row with scope disposition, owner/route basis, acceptance scenario or explicit non-activation reason, evidence method, and G5/later-stage assignment. Source-backed canonical routes are CH-L2-01 and -03…-13; CH-L2-12/-13 remain batch candidates. CH-L2-02 is session/navigation; CH-L2-20 is read-only output; CH-L2-14/-15 are excluded under Round 1C; CH-L2-16…-19 remain conditional obligations; CH-L2-21/-22 are required History workflows without production implementation evidence.

**G4 exit decision: CLOSED — L2 COVERAGE AND HISTORY WORKFLOW SPECIFICATION COMPLETE (2026-12-02).** Audit/specification closure only; no implementation, runtime behavior, tests, or technical conformance is established. G5/G6 remain NOT STARTED. The separate implementation PHASE HOLD remains binding. No code, schema, API, migration, tests, CI, APK, device, PDF or print work was performed or authorized.


## G5 Round 1 — cross-system integration and feasibility audit opened (2026-12-02)

**Gate status: G5 IN PROGRESS.** G4 is CLOSED at the audit/specification level. This round opens the bounded integration review; it does not reopen G3 owner decisions, freeze APIs, or claim technical feasibility.

### Bounded objective

For each material Command & History integration edge, identify: (1) authoritative owner, (2) controlling approved principle or current proposal, (3) source/evidence baseline, (4) unresolved contract boundary, (5) impact if unresolved, (6) accountable resolution gate, and (7) future acceptance evidence. Distinguish approved architecture from proposed detail and from source/runtime evidence.

### Initial dependency register

| ID | Integration edge | Controlling evidence / current finding | Unresolved boundary and feasibility question | Owner(s) | G5 treatment / later evidence |
|---|---|---|---|---|---|
| G5-CH-01 | Command & History ↔ Document Core | DC-ADM-001 establishes Core as sole ACCEPT/REJECT authority; exact-candidate binding is required. Detailed receipt/fingerprint/revision representation and Persistence verification remain open. | Can every canonical producer submit an immutable candidate and receive a decision bound to that exact candidate/base revision, with stale/replayed/mutated candidates rejected? | Core; Command & History; producers | Map producer coverage, decision lifecycle, stale/race/failure cases; keep concrete receipt/API unresolved pending joint contract. Future evidence: positive/negative exact-candidate fixtures and commit-time mismatch rejection. |
| G5-CH-02 | Command & History ↔ Persistence | Persistence owns durable commit, revision/concurrency, recovery and storage integrity. Current source baseline includes replace-style SQLite save; no approved exact-receipt/CAS/indeterminate-recovery mechanism is evidenced in controlling records. | What is the authoritative commit point, revision/CAS rule, Operation ID lookup, and committed/not-committed/indeterminate reconciliation path? Can a retry be proven not to duplicate effects? | Persistence; Core; Command & History | Reconcile BLK-CH-G3-01/-03/-05 without reopening approved policy. Future evidence: commit/revision matrix, interruption/recovery cases, idempotency and no-blind-retry proof. |
| G5-CH-03 | Command & History ↔ durable History publication | Bundle B owner policy is approved: independent delivery obligations, stable Delivery IDs, receiver deduplication, ordered per-document revision acceptance, acknowledgement before cursor advancement, restart reconciliation and fresh empty session History after restart. Technical mechanisms remain unproven. | Is durable publication/recovery feasible without coupling a retry to a second document Commit? How are gaps, duplicate delivery, lost acknowledgement and live-session pending barriers represented? | Command & History; Persistence; History receiver | Preserve approved rules; map producer/receiver and interruption states. Future evidence: durable outbox/inbox, deduplication, cursor recovery and crash matrix. |
| G5-CH-04 | Command & History ↔ E1–E7 inverse/replay | Engines own domain semantics and inverse/replay; Command & History coordinates. G4 rows 16–17 are conditional; no generic engine command participant is proven by route inventory. | For each approved engine operation, what stable semantic delta and inverse/replay declaration is available, and which derived state must be recomputed rather than stored as semantic truth? | Each engine E1–E7; Command & History; Core | Build per-engine contract crosswalk; do not invent unsupported routes. Future evidence: one positive and one negative inverse/replay fixture per activated semantic family, plus compound cross-engine cases. |
| G5-CH-05 | Command & History ↔ Page Flow | Page Flow owns measurement, pagination, fragmentation, overflow and reflow; source baseline only establishes basic question reflow and page add/delete. | How is one user-visible move/edit represented as one logical command while derived reflow remains deterministic and does not become a second mutation or bypass? | Page Flow; E1/E7 and relevant content engines; Core; Command & History | Separate explicit user intent from derived layout. Future evidence: cross-page identity continuity, deterministic reflow, cancel/failure preservation and undo/redo. |
| G5-CH-06 | Command & History ↔ E6 asset lifecycle | Bundle C C1–C6 is owner-approved direction: AssetId identity, integrity, normalized references, staging/validation, commit boundary, compensation/recovery and History-aware retention. Production lifecycle is not evidenced. | Can asset bytes and canonical references be staged, validated, committed, retained for live History inverses, compensated and cleaned without orphaning or premature deletion? | E6; Persistence; Core; Command & History; affected engines | Map asset state transitions and cross-resource interruption points. Future evidence: AssetId uniqueness, byte integrity, reachability, replacement/delete/restore and crash compensation. |
| G5-CH-07 | Command & History ↔ PDF & Print | G4 CH-L2-20 and shared-system matrix require output to consume latest in-memory canonical candidate including unsaved edits, without implicit save or History mutation. | How is a stable read snapshot/version obtained while edits may continue, and how do output consumers avoid mutating, committing, or changing History? | PDF & Print; Core; Persistence; Page Flow; Command & History | Map snapshot source and lifetime; no output renderer decision assumed. Future evidence: unsaved-edit export, consistency under concurrent edit, no-save/no-history side effects. |
| G5-CH-08 | Import / backup / legacy restore across Core, Persistence, E6 and engines | G4 CH-L2-11…13 classifies PDF/embedded import as compound mutation and backup/legacy as batch candidates; all-or-nothing is default expected outcome, any partial result must be explicit. | What is the transaction boundary across document candidates and asset bytes; how are duplicates, conflicts, version incompatibility and partial outcomes surfaced without bypassing Core/Command? | Import producer; Core; Persistence; E6; affected engines; Command & History | Map each producer and side effect separately. Future evidence: batch preflight, failure injection at each stage, exact prior-state preservation or explicit per-item outcome. |

### Initial feasibility disposition

1. **Architecture principles available:** Core is sole admission authority; Persistence owns durable commit; Command & History owns orchestration/history; engines own semantic validation/inverse/replay; Page Flow owns layout/reflow; E6 owns asset identity/lifecycle; PDF & Print owns output composition.
2. **Critical integrity path remains unresolved:** exact candidate → Core decision/receipt → Persistence commit/revision → recoverable Command & History result/publication. The existing approved principles do not yet establish a concrete enforceable end-to-end mechanism.
3. **Cross-resource path remains unresolved:** document commit and E6 asset staging/finalization/compensation need a joint interruption/recovery model.
4. **Derived-state boundary remains important:** Page Flow reflow and output projection must not become hidden canonical mutations or alternate persistence paths.
5. **Feasibility is not yet demonstrated:** the existing four-system definition matrix is an implementation-definition baseline, not evidence that these integrations are currently present or technically proven.

### G5 Round 1 limits and next bounded action

- Do not reopen G3 owner-approved Bundles A/B/C; only map their remaining technical proof into the integration graph.
- Do not mark any CS-01 requirement Present or Verified from architecture approval, authored acceptance cases, or a source description.
- Do not select concrete APIs, payloads, schema, transaction technology, renderer, or numeric budgets in this round.
- No implementation, tests, CI, build, APK, device, PDF generation, or print validation is authorized.

**Next bounded action:** reconcile G5-CH-01…08 against the controlling Core admission decision, Core implementation-definition matrix, four-system implementation-definition matrix, and relevant engine/E6/Page Flow ownership declarations. Record edge-specific dependencies, conflicts, missing owner declarations, and whether each is design-feasible, blocked by an upstream contract, or not assessable from current evidence.


## G5 Round 2 — controlling-contract reconciliation and edge feasibility disposition (2026-12-02)

**Scope:** Read-only reconciliation of G5-CH-01…08 against DC-ADM-001; DAC-DC-001 proposal with owner-approved DAC-03…07 policy addendum; Document Core matrix DC-PLAN-01…08; four-shared-system matrix CH/PERS/PF/OUT plans; shared-system↔engine edge ledger; G3 E1–E7 inverse/replay worksheet; and the seven-engine functional audit register. No missing contract, API shape, schema or evidence is invented.

### 1. Edge-by-edge reconciliation

| Edge | Controlling contract / source finding | Feasibility disposition | Unresolved or blocking boundary | Required audit output / future proof |
|---|---|---|---|---|
| G5-CH-01 Core admission | DC-ADM-001: Core alone ACCEPTS/REJECTS; engines own domain validators; producers cannot self-certify. DAC-01/02 and DAC-03…07 have design/policy decisions recorded. DC-PLAN-01…03 still require canonical envelope/owner fields, validator declarations, exact receipt representation and commit-time enforcement. | **DESIGN-FEASIBLE; CONTRACT INCOMPLETE.** Ownership is coherent. | Owner validator payload/version/applicability declarations are not established; concrete candidate/receipt contract and Core↔Persistence verifier are not frozen. Admission is not commit. | Preserve Core as sole admission authority. Future joint contract binds immutable candidate, schema/ruleset/manifest context, fingerprint and expected base revision; prove changed/stale/replayed candidate rejection and no-bypass for all producer routes. |
| G5-CH-02 Persistence commit | DAC-01 canonical representation/fingerprint and DAC-02 Persistence-owned generation+sequence/CAS are resolved at design level; Bundle A fixes operation/candidate identity and no-blind-retry semantics. Source audit reports raw ExamDocument replacement save without receipt/CAS and no proven commit lookup/reconciliation. | **DESIGN-FEASIBLE; CRITICAL GAP.** Direction is consistent; production does not demonstrate it. | Atomic receipt verification + expected revision comparison/write; authoritative Operation ID outcome lookup; retention/completeness semantics; COMMIT_INDETERMINATE reconciliation; durable commit linearization point remain unproven. | Future proof: exact-candidate hash/receipt binding, stale revision rejection, one-use/idempotent commit, interruption matrix, committed/not-committed/indeterminate lookup completeness, no duplicate side effects. |
| G5-CH-03 History publication | Bundle B owner-approved policy separates durable Request Result Delivery and History Publication; stable Delivery IDs, deduplication, ordered per-document revision acceptance, ack before cursor advance, restart reconciliation, session History starts empty after app restart. | **POLICY-DEFINED; MECHANISM UNPROVEN.** No policy contradiction found. | Durable outbox/inbox or equivalent, atomic creation of both delivery obligations with document commit, receiver dedup/ack ordering, pending-publication behavior in a live session and crash recovery are not evidenced. | Preserve Bundle B. Future proof covers commit success/publication failure, duplicate/lost ack, gaps/out-of-order delivery, restart recovery, and cursor unchanged until confirmed commit plus publication barrier. |
| G5-CH-04 E1–E7 inverse/replay | G3 worksheet contains project-level semantic decisions for E1–E7, including E6 resource duties; actual engine delegate declarations remain 0/7 in recorded intake. Seven-engine register defines functional scope, not runtime inverse/replay proof. | **PARTIALLY SPECIFIED; OWNER ATTESTATION / EXECUTION EVIDENCE MISSING.** | Project-owner approval is not a delegate implementation declaration. Per-engine delta representation, failure behavior and cross-engine atomicity are not proven. | Keep semantic ownership per engine. Later collect delegate declaration per activated operation family; prove identity, inverse/replay, derived-state recomputation and compound outcomes. Do not synthesize declarations from specs. |
| G5-CH-05 Page Flow | PF-PLAN-01…04: Page Flow owns measurement/pagination/reflow; E1 coordinates; Core Page identity/order; E7 semantic identity/order; engines own content measurement. Source shows question-only measurement/reflow, one-segment builder and no general typed-content fragmentation protocol. | **ARCHITECTURALLY FEASIBLE; L2 CONTRACT INCOMPLETE.** | Common units/coordinate/version binding, measurement/cancellation/invalidation, fragment/legal-break semantics, explicit move vs derived reflow, revision-bound layout and deterministic recovery remain open. | No direct Page Flow persistence or hidden canonical mutation. Future proof: deterministic mixed-content pagination, stable IDs through reflow, no loss/duplication, cancel/no-op, stale async rejection and undo/redo. |
| G5-CH-06 E6 assets | Owner-approved DAC-05 and E6 Round 33 direction establish stable AssetId, same-byte restore, logical vs physical deletion, retention for reachable accepted/history states, staging/verification/promotion and reference-aware compensation. Source shows path-keyed assets written before document save, without proven cross-store atomicity/AssetId/reference accounting. | **POLICY-DEFINED; TECHNICAL PROTOCOL INCOMPLETE; CRITICAL GAP.** | No E6 delegate attestation (E6 is in 0/7); reference accounting, retention horizon vs History reachability, staging state machine, DB/filesystem interruption recovery, purge authority and byte integrity protocol remain unproven. | E6 owns bytes/AssetId; consumer owns semantic relation; Core admits; Persistence commits. Future proof: stage/verify/promote, same AssetId+bytes, shared-reference detach, restore/replace/delete compensation, crash points and no premature purge. |
| G5-CH-07 PDF & Print | OUT-PLAN-01…05 require output from accepted canonical revision/layout and read-only behavior; G4 requires latest in-memory candidate including unsaved edits without implicit save/History mutation. Source shows raster capture, fixed A4 output and print hand-off; stored page dimensions and semantic/vector fidelity are not demonstrated end-to-end. | **READ-ONLY ARCHITECTURE FEASIBLE; OUTPUT CONTRACT/QUALITY NOT MET.** | Snapshot acquisition during edits, revision identity, layout parity, page-box policy, semantic/vector text, fonts/Arabic shaping, asset resolution and physical print tolerance remain open. | Output must not save or move History. Future proof: unsaved-edit snapshot, concurrent-edit consistency, preview/export parity, searchable text where required, page boxes, fonts/assets, visual corpus and separately authorized physical print. |
| G5-CH-08 import/restore | DC-ADM-001 requires new/editor/legacy/backup candidates through Core. DAC-05 sets E6 stage/verify/promote/compensate. DAC-07 sets independent per-candidate batch commits with explicit partial-success reporting; single-document restore is atomic. G4 keeps PDF/embedded import compound and backup/legacy as batch candidates. | **POLICY-DEFINED; PRODUCER/RECOVERY CONTRACT INCOMPLETE.** | Producer no-bypass, per-candidate result, duplicate/conflict/version rules, E6 staging/compensation, retry/resume idempotency, and batch partial success vs per-document atomicity remain open. | Future proof: authentic legacy corpus, preflight, candidate outcomes/count reconciliation, failure injection around asset promotion/DB commit, exact prior-state preservation for one document, explicit batch outcomes and safe resume. |

### 2. Cross-edge dependency and critical path

The controlling dependency chain is:

**Producer + engine semantic delta → immutable candidate → Core applicability/admission → Persistence receipt verification + expected-revision commit → authoritative durable outcome → separate durable Request Result / History delivery → receiver dedup/ack → History cursor transition.**

Parallel/derived consumers:
- E6 stages and verifies required bytes before accepted document references become durable; compensation/recovery must coordinate with Persistence without assuming SQLite and filesystem share one transaction.
- Page Flow computes a revision/configuration-bound layout projection from canonical semantic state; it is not a second canonical mutation or persistence path.
- PDF & Print consumes a stable accepted/in-memory candidate and Page Flow/engine projections as read-only inputs; it must not save or alter History.
- E1–E7 provide owner-specific validation and semantic inverse/replay; Core and Persistence retain their own authorities.

**Critical-path blockers:** exact Core receipt ↔ Persistence commit verifier; durable Operation ID result reconciliation; atomic creation/recovery of separate delivery obligations; E6 cross-store compensation and reference reachability. These block end-to-end feasibility claims for command commit, Undo/Redo and compound import/restore. Page Flow and PDF & Print can continue design-level contracts in parallel but cannot claim integrated acceptance until accepted-state identity and owner projections are stable.

### 3. Contradictions and authority reconciliation

- No conflict was found between DC-ADM-001 and the four-system owner boundaries: Core admits, Persistence commits, Command & History orchestrates, engines own semantics, E6 owns bytes, Page Flow owns derived layout, PDF & Print owns output.
- DAC-01/02 and DAC-03…07 are design/policy resolutions only; they do not establish production validators, a frozen API/schema, or technical proof.
- E6 asset availability/compensation does not transfer semantic inverse to E6. The consuming engine restores its own AssetId relationship.
- Page reflow and PDF rendering are derived/read-only operations; neither may bypass canonical mutation.
- Project-owner approval of E1–E7 semantic policy is not an engine delegate declaration. Recorded actual declaration intake remains 0/7; no delegate response is inferred from authored specs.
- Existing acceptance specifications are not executed test results. No requirement is promoted to Present or Verified by this reconciliation.

### 4. G5 Round 2 disposition

**Overall: G5 remains IN PROGRESS — NOT READY TO CLOSE.** All eight edges are reconciled to controlling owner contracts and source findings. Ownership is coherent, but end-to-end feasibility remains blocked by missing enforceable contracts and evidence. This is an audit result, not a reason to reopen G3 or invent implementation detail.

**Next bounded audit action:** produce the G5 acceptance/dependency closure crosswalk: map every G5-CH-01…08 to exact DC/CH/PERS/PF/OUT criteria, Bundle A/B/C obligations, engine declaration state and evidence IDs; classify each as design settled, contract incomplete, source gap evidenced, owner response missing, or later verification only. Then decide whether G5 can close as execution-planning-sufficient with explicit carry-forward blockers, or whether an unresolved owner decision still prevents audit closure.

No code, schema, API, migration, tests, CI, build, APK, device, PDF or print work was performed or authorized.


## G5 Round 3 — acceptance/dependency closure crosswalk and audit disposition (2026-12-02)

**Purpose:** Complete the G5 audit trail by mapping each integration edge to its controlling implementation-definition criteria, approved Bundle A/B/C obligations, accountable owners, known source/evidence status, and later acceptance proof. This is a planning/audit closure decision only.

### 1. G5 acceptance/dependency crosswalk

| Edge | Exact controlling criteria | Bundle / approved decision linkage | Accountable owners | Audit finding / carry-forward classification | Required later acceptance evidence |
|---|---|---|---|---|---|
| G5-CH-01 Core admission | DC-ADM-001; DAC-01 canonical snapshot/fingerprint; DAC-03 applicability manifest; DC-PLAN-01…03; CH-PLAN-01 | Bundle A; approved exact-candidate identity/receipt principles; DAC-03 policy | Document Core; E1–E7 validator owners; Command & History/producer integration | **DESIGN SETTLED; CONTRACT INCOMPLETE.** Sole Core authority is settled. Validator declarations, exact candidate/receipt contract, manifest/version governance and commit-time enforcement remain implementation contracts. No additional project-owner policy decision is required by this audit. | Candidate fingerprint and receipt binding; owner-validator applicability/version conformance; reject producer-forged N/A, changed/stale candidate and replay; prove every canonical producer route passes admission. |
| G5-CH-02 Persistence commit | PERS-PLAN-01, PERS-PLAN-02, PERS-PLAN-04; DAC-02 revision/CAS; CH-PLAN-01; DC-PLAN-04…08 | Bundle A; approved Operation/Candidate identity, retry, conflict and indeterminate-result rules | Persistence; Document Core; Command & History | **DESIGN/POLICY SETTLED; TECHNICAL CONTRACT AND SOURCE GAP EVIDENCED.** Raw replacement save does not prove receipt verification, CAS, authoritative operation outcome or recovery. Schema/API choices remain later implementation decisions, not unresolved G5 owner policy. | Atomic receipt/CAS/write; durable Operation ID lookup; restart/process-interruption recovery; no blind retry; definitive committed/not-committed/indeterminate outcomes; duplicate-side-effect prevention. |
| G5-CH-03 History publication | CH-PLAN-02; CH-PLAN-03; PERS-PLAN-01/04; approved Bundle B Round 42 and Round 50 interruption matrix | Bundle B; approved dual durable delivery, stable IDs, dedup, ack, ordering and recovery rules | Command & History; Persistence; History receiver/session owner | **OWNER POLICY SETTLED; MECHANISM/FEASIBILITY EVIDENCE DEFERRED.** Existing source audit found no durable outbox/inbox or cursor/ack mechanism. This is a known implementation gap, not a missing policy decision. | Atomic creation of separate result/history obligations with commit; dedup; durable ack; ordered revision acceptance; crash/restart recovery; no cursor advance before confirmed commit and required publication barrier. |
| G5-CH-04 E1–E7 inverse/replay | CH-PLAN-02/03; seven-engine register §§4–9/15; G3 inverse/replay worksheet; approved engine semantic rounds | Bundle C; project-owner-approved E1–E7 semantic rules, including E6 Round 33 and E7 Round 34 | Each semantic engine owner E1–E7; Command & History; Core; Persistence; E6 for bytes only | **SEMANTIC POLICY SETTLED; ENGINE-SPECIFIC CONTRACT/OWNER ATTESTATION AND RUNTIME EVIDENCE DEFERRED.** Recorded actual delegate declaration intake is 0/7; do not confuse owner-approved project policy with delegate attestation. | Per-engine operation-family declaration; stable identity; semantic inverse/replay; derived-state recomputation; compound cross-engine atomicity and cursor stability; unavailable/stale participant rejection. |
| G5-CH-05 Page Flow | PF-PLAN-01…04; CH-PLAN-01/02; Core page identity/order; E1 geometry; E7 semantic order | Bundle A admission/commit dependency; Bundle C where compound engine state participates | Page Flow; E1; Document Core; E2–E7 measurement/semantic owners; Command & History | **OWNERSHIP SETTLED; L2 CONTRACT INCOMPLETE.** No unresolved project-owner policy question identified. General typed measurement, fragmentation, invalidation, revision binding and recovery remain future contracts. Existing source evidence is question-only/partial. | Deterministic mixed-content measurement/pagination; legal break/continuation; stable semantic identity; no loss/duplication; cancel/no mutation; stale result rejection; reflow/undo/redo consistency. |
| G5-CH-06 E6 assets | PERS-PLAN-03/04; CH-PLAN-03; DC-PLAN-06/07; E6 functional register; approved E6 Round 33; DAC-05 | Bundle C C1–C6 and approved proof matrix; DAC-05 stage/verify/promote/compensate | E6; Persistence; Command & History; consuming E1–E7 engine; Core | **OWNER POLICY SETTLED; CROSS-STORE TECHNICAL PROTOCOL AND SOURCE GAP EVIDENCED.** Stable AssetId, same-byte restoration and history reachability rules are approved. Reference accounting, staging state machine, compensation/recovery, purge authority and byte-integrity proof remain future technical contracts. | AssetId/byte integrity; shared-reference accounting; stage/promote/finalize/compensate interruption matrix; same-ID restore; no premature purge; DB/filesystem recovery; semantic relation restored by consumer engine. |
| G5-CH-07 PDF & Print | OUT-PLAN-01…05; PF-PLAN-01…04; G4 CH-L2-20/21/22 read-only/output snapshot obligations | Bundle A stable accepted candidate/revision; no Bundle B publication or document mutation by output | PDF & Print; Page Flow; Core; engine render-projection owners | **READ-ONLY BOUNDARY SETTLED; OUTPUT CONTRACT/QUALITY EVIDENCE DEFERRED.** No unresolved mutation-authority decision. Snapshot consistency, mixed page boxes, semantic/vector fidelity, Arabic/font/asset output and physical acceptance remain later acceptance obligations. | Latest in-memory snapshot including unsaved edits; consistent revision/layout; no implicit save/history change; preview/export parity; text/vector/font/asset fidelity; visual corpus and separately authorized physical print. |
| G5-CH-08 Import/restore | CH-PLAN-03; PERS-PLAN-02/03/04; DC-PLAN-01…08; DAC-05/07; G4 CH-L2-12/13 and CH-L2-16…19 | Bundle A Core/Persistence commit; Bundle C E6 asset lifecycle; DAC-07 independent per-candidate batch outcome policy | Import producer; Document Core; Persistence; E6; Command & History; legacy mapping owner | **BATCH/RESTORE POLICY SETTLED; PRODUCER/RECOVERY CONTRACT AND SOURCE GAP EVIDENCED.** Single-document restore is atomic; multi-document batch is independently committed with explicit partial outcomes. No further owner-policy choice is required to close this audit. | No-bypass producer inventory; preflight and authentic legacy fixtures; per-candidate result/count reconciliation; duplicate/conflict/version handling; idempotent resume; failure injection around asset and document commit; single-document prior-state preservation. |

### 2. Bundle and dependency closure

- **Bundle A (G3-01/-03/-05):** owner policy settled. G5-CH-01 and G5-CH-02 carry forward exact receipt/admission, CAS/commit, Operation ID outcome lookup and indeterminate reconciliation as implementation/verification obligations.
- **Bundle B (G3-02):** owner policy and interruption matrix settled. G5-CH-03 carries forward durable dual-delivery mechanism, receiver dedup/ack and cursor recovery proof.
- **Bundle C (G3-04):** owner policy and evidence package settled. G5-CH-04 and G5-CH-06 carry forward engine inverse/replay, AssetId/reference integrity, cross-store compensation and compound atomicity proof.
- **Page Flow and PDF & Print:** PF-PLAN-01…04 and OUT-PLAN-01…05 are fully assigned planning criteria. Their remaining detail is implementation-contract/acceptance work, not a newly discovered owner-policy blocker.
- **Import/restore:** CH-PLAN-03, PERS-PLAN-02/03/04 and DAC-05/07 assign the remaining producer, asset and recovery obligations.

### 3. G5 exit-condition adjudication

G5's purpose is cross-system integration/dependency and bounded feasibility audit, not proof that the target architecture is already implemented. The exit test is therefore whether every integration edge has: (1) a controlling authority/owner boundary; (2) an explicit dependency and upstream prerequisite; (3) a source/evidence status that does not overclaim; (4) every unresolved policy decision either settled or explicitly identified as a genuine owner decision; (5) a named accountable owner; and (6) a later acceptance/evidence obligation with a clear trigger.

**Adjudication: all eight edges satisfy the audit-planning exit test.** No unresolved project-owner policy decision remains that prevents G5 audit closure. The remaining gaps are explicitly classified as technical contract completion, implementation, delegate attestation where applicable, or later verification. They are retained as carry-forward obligations under their existing controlling plans and Bundles A/B/C; they are not silently marked complete.

### 4. Formal G5 audit disposition

**G5 — CLOSED FOR PHASE 2 AUDIT / CROSS-SYSTEM INTEGRATION MAP COMPLETE (2026-12-02).**

This closure means:
- all eight integration edges are reconciled and assigned;
- owner authority and dependency boundaries are consistent;
- settled owner policies are preserved without reopening them;
- source gaps and missing technical proof are explicitly carried forward;
- future acceptance evidence and activation triggers are mapped.

This closure does **not** mean:
- technical feasibility has been demonstrated end-to-end;
- Core/Persistence/Command & History/Page Flow/PDF & Print/E6 integrations are implemented;
- E1–E7 delegate declarations have been received;
- any requirement is Present/Verified;
- tests, CI, builds, APK, device, PDF or print acceptance have passed.

**Next gate:** G6 — closure review, not implementation. G6 must apply the formal closure conditions against the completed G4 and G5 audit records and confirm that all carry-forward obligations remain visible, owned and correctly classified. No Phase 2.5 or Phase 3 work is initiated by this transition.

**Execution hold:** unchanged. No code, schema, API, migration, tests, CI, build, APK, device, PDF or print work was performed or authorized.


## G6 — formal Phase 2 closure review opened (2026-12-02)

G4 and G5 are now closed at audit/specification level. G6 is opened solely to apply the nine formal closure conditions in the controlling Shared Systems Functional Audit Register, verify the final audit disposition and confirm that all technical gaps remain visible as owned carry-forward obligations. G6 is not implementation authorization and does not initiate Phase 2.5 or Phase 3.

**Review boundaries:** reconcile the five-system register and individual system records; preserve each requirement's Present/Partial/Unverified/Verified evidence status without promotion by gate closure; verify owner/dependency/acceptance traceability; confirm unresolved technical work has an assigned later gate/trigger; distinguish audit readiness from product/implementation readiness.

**No technical activity:** no code, API/schema, migration, tests, CI, build, APK, device, PDF or print work is performed or authorized.


---

## G6 — Round 1: nine-condition closure review (2026-12-02)

**Gate status: PARTIAL / NOT READY TO CLOSE.** This round applies the nine conditions in the controlling Shared Systems Register §11 to the Command & History audit record. It is an audit-readiness judgment only; it does not change requirement implementation status or authorize technical work.

### 1. Nine-condition review

| # | Closure condition | Result | Evidence and bounded finding |
|---|---|---|---|
| 1 | Functional scope | **PASS** | G1 Round 2 route-surface reconciliation and G4 Round 1D disposition CH-L2-01…22 identify evidenced, conditional, excluded and read-only operation families. |
| 2 | Ownership | **PASS** | G2 Round 2 cross-system ownership reconciliation and G5 Round 3 eight-edge crosswalk preserve Core, Persistence, engines, E6, Page Flow, PDF & Print and Command & History authority boundaries. |
| 3 | Maturity levels | **PASS** | CS01 L1/L2 requirements and L3 acceptance domains are mapped in §§5–6; G6 planning is separated from Phase 3 execution/device/output evidence. |
| 4 | Contracts and invariants | **BLOCKED** | The conceptual command lifecycle, history invariants, failure matrix and G5 dependency edges are traceable, but exact Core admission/receipt ↔ Persistence commit/revision/reconciliation contracts, durable history-publication mechanism, E6 compensation protocol and engine inverse/replay declarations remain incomplete. Actual engine delegate declarations remain 0/7. These are material interfaces/invariants, not cosmetic details. |
| 5 | Acceptance specification | **PASS** | CS01 L1/L2 requirements map to G1/G3/G4/G5 outputs and AC-CH-01…22; L3 has explicit later execution evidence requirements. These are specifications, not executed tests. |
| 6 | Dependencies | **PASS** | G5 Round 3 maps all eight integration edges, controlling criteria, Bundles A/B/C, owners, critical dependencies and later acceptance evidence. |
| 7 | Gaps and decisions | **PASS** | Remaining technical gaps are explicitly classified and assigned to Core/Persistence, Command & History, engine owners, E6, Page Flow and PDF & Print, with later contract/implementation/verification triggers. No unresolved project-owner policy decision was identified as preventing G5 closure. |
| 8 | Evidence quality | **PASS** | Source inspection, approved design/policy, authored acceptance scenarios and unexecuted runtime/device/output verification remain distinct. No requirement is promoted to Present/Verified by G4/G5 closure. |
| 9 | Owner approval | **PASS** | DEC-CH-G2-01/02 and CH-POL-01…12 have explicit owner approval; G5 Round 3 records settled owner policies and preserves technical obligations without inventing approval for interfaces or implementation. |

### 2. Requirement-level closure implications

- **CS01-L1-001:** architecture boundary is defined; source conformance remains unverified.
- **CS01-L1-002 and CS01-L1-005:** remain technically blocked at the exact contract/failure-semantics boundary by Core/Persistence and E6 dependencies.
- **CS01-L1-003:** minimum history identity, order, grouping boundary and per-session association are defined; detailed runtime behavior remains unverified.
- **CS01-L1-004:** G4 defines approved undo/redo policy and acceptance scenarios, but engine inverse/replay and commit-safe cursor behavior remain unproven.
- **CS01-L2-001…005:** coverage and workflow policies are specified; cross-system mechanisms and execution evidence remain assigned to their owners and later gates.
- **CS01-L3-001…002:** Phase 3 execution/measurement requirements only; not a Phase 2 execution obligation.

All CS01 requirement statuses in the controlling register remain **Unverified** unless separately classified there; this review does not upgrade them.

### 3. G6 disposition

**G6 remains PARTIAL / OPEN.** Conditions 1, 2, 3, 5, 6, 7, 8 and 9 pass at the audit-planning level. Condition 4 is BLOCKED because material authoritative integration contracts and engine/E6 declarations are not yet complete or traceable as enforceable owner contracts. The plan's closure rule requires all nine conditions to pass; therefore Command & History functional-audit closure is not declared.

This is not a request to implement the missing mechanisms during Phase 2 audit. The next bounded review is to verify whether the controlling Core, Persistence, E6 and engine-owner records now contain the exact contract references needed to discharge condition 4. If they do not, preserve the blocker and its owner/gate; do not fabricate interface details or relax the closure rule.

### 4. Authorization and next action

- G4: CLOSED — L2 coverage/history workflow specification.
- G5: CLOSED — cross-system integration map.
- G6: PARTIAL / OPEN — nine-condition review.
- Document Core technical status: OPEN; L1/L2 NOT MET.
- Command & History implementation: PHASE HOLD.
- No code, schema, API, migration, tests, CI, build, APK, device, PDF or print activity was performed or authorized.
- No Phase 2.5 or Phase 3 work is initiated.

**Next action:** conduct one bounded contract-reference reconciliation for condition 4 against the current controlling Core/Persistence/E6/engine records, then update this checklist with exact paths/sections and a pass/block decision.


## G6 — Round 2: controlling-contract reference reconciliation (2026-12-02)

**Scope:** Re-inspect the exact controlling Core, four-shared-system, E6, and E1–E7 inverse/replay records for the sole blocked closure condition (condition 4: contracts and invariants). Read-only document reconciliation on `phase-2-engine-map`; no code, tests, CI, build, APK, schema, API, migration, device, PDF, or print activity.

### 1. Exact controlling references inspected

| Boundary | Controlling source and exact reference | What is established | What remains open |
|---|---|---|---|
| Core admission | `PHASE-2_DOCUMENT_CORE_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §§2–3, especially DC-PLAN-02 and DC-PLAN-03 | Core alone admits/rejects; E1–E7 provide declarations; the receipt is conceptually bound to immutable candidate fingerprint, schema/ruleset/manifest/policy context and expected base revision. | The matrix explicitly defers concrete receipt/API representation, Persistence verifier/consumption and exact reconciliation mechanics to a joint Core–Persistence contract. This is not yet an enforceable frozen hand-off. |
| Persistence commit/revision | `PHASE-2_FOUR_SHARED_SYSTEMS_FINAL_IMPLEMENTATION_DEFINITION_MATRIX.md` §4, PERS-PLAN-01…04 | Persistence owns exact accepted-candidate durability, revision, concurrency, restore and recovery; the source gap is explicitly recorded. | PERS-PLAN-01 leaves receipt/API shape, revision granularity, CAS strategy, idempotent retry and revision journal OPEN. PERS-PLAN-03 leaves the cross-resource DB/asset recovery protocol OPEN. |
| History publication | Four-Systems Matrix §§3–4, CH-PLAN-01…03 and owner-approved History Publication Recovery / independent-delivery policy recorded in this execution plan (G3 Rounds 24–36) | Product-level policy now requires atomic creation of separate Request Result Delivery and History Publication obligations with the committed revision; ordered/idempotent delivery, durable acknowledgement and restart recovery; no repeated document commit. | The technical contract/mechanism remains unclosed: exact durable obligation representation, receiver deduplication/acknowledgement, ordering/cursor barrier, crash recovery and implementation evidence are not established. The approved policy is not a concrete persistence contract or proof. |
| E6 asset lifecycle | `PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md` on `main`, §§3, 5–8, 10–11; Seven-Engine Register §9.11 | Owner-approved E6 contract establishes immutable AssetId, normalized references, shared-reference deletion protection, staged byte verification, managed storage, restore staging, integrity and recoverable journal/state principles. E6 specification closure is not implementation closure. | The joint Persistence/Command & History protocol remains open: coordinated DB+filesystem interruption states, exact stage/promote/finalize/compensate transitions, history reachability, reference reconciliation and purge authority are not jointly frozen or evidenced. PERS-PLAN-03 retains this as OPEN. |
| Engine inverse/replay | `PHASE-2_G3_ENGINE_INVERSE_REPLAY_EVIDENCE_WORKSHEET.md` §§1–3 and Seven-Engine Register §9 / relevant engine sections | Domain ownership is assigned to E1–E7; the worksheet distinguishes specified requirements from missing mechanics and test definitions. | Actual engine-owner declarations remain NOT RECEIVED (0/7). Assistant-prepared drafts/specifications are not owner attestations. Per-engine inverse/replay, identity, derived-state recomputation, compound failure and unavailable/stale outcomes are not established as owner contracts. |

### 2. Reconciliation result

The second pass found authoritative **design and policy references** for each boundary, but it did not find a complete set of enforceable, mutually reconciled integration contracts sufficient to pass condition 4:

1. Core's candidate/receipt binding is a logical contract; its concrete Persistence verifier and receipt-consumption/reconciliation contract are expressly deferred.
2. Persistence's own planning record expressly leaves commit receipt, CAS/revision, idempotency and journal details open.
3. History publication has a stronger owner-approved policy than a mere conceptual ordering rule, including two distinct durable obligations; the durable record, receiver acknowledgement/deduplication and recovery mechanism remain technically unspecified/unproven.
4. E6's accepted standalone lifecycle contract materially strengthens the asset boundary, but it does not close the joint document-commit/asset-lifecycle/History-compensation protocol. The four-system PERS-PLAN-03 and CH-PLAN-03 dependencies remain open.
5. E1–E7 delegate declaration intake remains 0/7. No declaration is inferred from the functional register, approved capability allocation, worksheet draft or acceptance-test definition.

**No ownership contradiction was found.** The gap is not absence of all architecture documentation; it is the absence of complete, enforceable cross-owner contracts and required engine attestations. This is material to command atomicity, commit reconciliation, History consistency and asset-reference integrity.

### 3. Condition 4 adjudication

**CONDITION 4 — BLOCKED / NOT PASSED.** The references are now located and reconciled, but they do not satisfy the condition's requirement for complete traceable contracts and invariants. A reference to an explicitly OPEN or deferred contract cannot be counted as closure evidence.

**G6 remains PARTIAL / OPEN.** The nine-condition result remains eight PASS / one BLOCKED. No CS01 requirement is promoted to Present or Verified. No technical mechanism, API, schema, transaction technology, outbox, journal or delegate response is invented.

### 4. Carry-forward ownership and trigger

- Core + Persistence: close DC-PLAN-03 / PERS-PLAN-01 joint exact-candidate receipt, revision/CAS and authoritative indeterminate-outcome contract before integrated command commit design is frozen.
- Persistence + Command & History: complete the durable result/history obligation, acknowledgement, deduplication, ordering and restart-reconciliation contract under the approved owner policy.
- Persistence + E6 + Command & History: complete PERS-PLAN-03 / CH-PLAN-03 cross-resource staging, commit, compensation and recovery contract before restore/asset-bearing compound operations are treated as technically ready.
- E1–E7 domain owners: provide actual inverse/replay declarations against the G3 worksheet before their respective engine operation families can be accepted as reversible.
- Later implementation/verification gates must prove these contracts; this audit entry does not authorize that work.

**Disposition:** G6 Round 2 contract-reference reconciliation completed; condition 4 remains blocked; G6 remains open. G4/G5 remain closed at audit/specification level. Document Core remains OPEN (L1/L2 NOT MET); Command & History implementation remains PHASE HOLD. No Phase 2.5 or Phase 3 work is initiated.


## G6 — Round 3: condition 4 evidence-standard correction (2026-12-02)

**Disposition: CONDITION 4 REMAINS BLOCKED / NOT PASSED.** This round corrects the preliminary reassessment that treated the approved G3 Bundles A/B/C and G3 audit closure as sufficient to pass condition 4. That interpretation was too broad and is superseded by this entry.

### 1. Correct distinction applied

- G3 Rounds 39–52 establish owner-approved policy and technology-neutral design direction for candidate/commit identity, dual History delivery, E6 asset lifecycle, and E1–E7 semantic inverse/replay. These approvals are valid and are not reopened.
- G3 audit closure and G5 Round 3 establish that remaining obligations have named owners, dependencies, implementation triggers and future acceptance evidence. This is sufficient to close those audit-planning activities; it does not mean every cross-owner technical contract/invariant required by G6 condition 4 is already complete.
- The G5 crosswalk explicitly classifies G5-CH-01/-02 as contract incomplete or technical contract/source gap; G5-CH-03 as mechanism/feasibility deferred; G5-CH-04 as engine-specific contract/attestation deferred; and G5-CH-06 as cross-store technical protocol deferred.
- The engine worksheet's 0/7 delegate declaration intake is not evidence that project-owner semantic decisions are absent. It remains a separate missing engine-specific declaration/evidence item and must not be conflated with owner approval.

### 2. Condition 4 boundary-by-boundary result

| Boundary | Owner-approved policy/design | Remaining condition-4 gap |
|---|---|---|
| Document Core ↔ Persistence | Exact-candidate identity and receipt principles approved; Core/Persistence authority split assigned. | Joint enforceable receipt-consumption, verifier, revision/CAS and authoritative reconciliation contract remains deferred (DC-PLAN-03 / PERS-PLAN-01). |
| Persistence ↔ Command & History | Operation identity, retry/rebase policy and dual-delivery recovery policy approved. | Durable obligation representation, acknowledgement/deduplication, cursor/order barrier and restart-recovery contract remain to be completed and reconciled (PERS-PLAN-01/04; CH-PLAN-01/02). |
| Persistence ↔ E6 ↔ Command & History | Asset identity, reference, staging, integrity and History-aware retention principles approved. | Joint cross-store stage/commit/finalize/compensate/recovery and purge-authority protocol remains open (PERS-PLAN-03; CH-PLAN-03). |
| E1–E7 inverse/replay | Project-owner semantic baseline approved for all seven engines. | Engine-specific declarations and traceable inverse/replay invariants remain outstanding; delegate declaration intake is recorded as 0/7. |

### 3. Corrected G6 adjudication

**CONDITION 4 — BLOCKED / NOT PASSED.** Approved policy/design, audit assignment of future work, and acceptance-test definitions do not substitute for the complete traceable cross-owner contracts and invariants required by this condition. Conversely, the remaining gaps do not invalidate the approved owner decisions or the G3/G5 audit closures within their stated scope.

**G6 remains PARTIAL / OPEN — eight conditions PASS, condition 4 BLOCKED.** No implementation status is inferred, and no requirement is promoted to Present or Verified. The unresolved items remain explicit future execution/verification gates; no implementation, test authoring/execution, CI, build, APK, device, PDF or print work is authorized by this audit entry. Phase 2.5 and Phase 3 remain unauthorized.

**Supersession:** This Round 3 adjudication supersedes any preliminary conversational statement that condition 4 had passed. It does not alter the approved G3 Bundles A/B/C, G3 audit closure, G4/G5 audit closures, or any engine-owner policy decision.


## G6 — Round 4: condition 4 decomposition and sub-gate audit ledger (2026-12-02)

**Purpose:** preserve the actual bounded decomposition and completed reviews of G6 condition 4 (Contracts & Invariants). This entry supersedes any conversational progress summary that omits the six completed sub-gate reviews. It does not change the Round 3 condition-4 blocker adjudication.

### 1. Condition 4 decomposition

Condition 4 is decomposed into four cross-owner boundaries, each with four auditable sub-gates (16 total):

| Group | Boundary | Sub-gates |
|---|---|---|
| A | Document Core ↔ Persistence | C4-A1 Core Admission Contract; C4-A2 Admission Receipt Binding; C4-A3 Commit & Revision; C4-A4 Retry & Reconciliation |
| B | Persistence ↔ Command & History | C4-B1 Command Commit Identity; C4-B2 Request Result Delivery; C4-B3 History Publication; C4-B4 Restart Recovery |
| C | E6 ↔ Persistence ↔ Command & History | C4-C1 Asset Staging & Integrity; C4-C2 Commit & Finalization; C4-C3 Compensation & Recovery; C4-C4 Reference & History Retention |
| D | E1–E7 ↔ Undo/Redo | C4-D1 Semantic Inverse; C4-D2 Semantic Replay; C4-D3 Derived State & Dependencies; C4-D4 Compound Atomicity & Cursor |

The eight cross-cutting checks—authority, identity, atomicity, idempotency, ordering, failure semantics, recovery, and evidence traceability—are evaluation criteria applied across the 16 sub-gates; they are not an additional fifth group or eight extra gates.

**Counting rule:** “reviewed” means the bounded audit has examined the gate and issued a disposition. It does not mean PASS. “PARTIAL” is not a closed gate. The 16-gate dashboard is an audit-progress ledger, not evidence of implementation or test execution.

### 2. Completed sub-gate reviews

**Audit progress: 6/16 reviewed. Passed/closed sub-gates: 0/16.**

| Sub-gate | Review result | Settled policy/design | Remaining gap preventing PASS |
|---|---|---|---|
| C4-A1 — Core Admission Contract | **PARTIAL** | Document Core is the sole ACCEPT/REJECT authority; engines retain specialist domain validation; producers cannot admit their own candidates; admission is distinct from persistence. Candidate outcome categories and canonical candidate/fingerprint/revision concepts are defined in the approved design baseline. | The concrete enforceable Core interface and validator contracts, receipt-to-candidate enforcement at the save boundary, and complete producer-route/no-bypass evidence are not established. |
| C4-A2 — Admission Receipt Binding | **PARTIAL** | Receipt policy binds the decision to the issuing Core, document, candidate, schema/canonicalization identity, SHA-256 fingerprint, expected base revision, policy/manifest and validator context, operation/correlation identity, and single-use/nonce controls. Reuse against another candidate/document/fingerprint is disallowed. | Concrete receipt representation/API, commit-boundary verification and consumption, durable consumption record, and post-interruption reconciliation are not established. |
| C4-A3 — Commit & Revision | **PARTIAL** | Persistence owns durable save and DocumentRevision; revision is (generationId, sequence); updates require atomic expected-revision/CAS; create requires absence proof; recreation uses a new generation to avoid ABA; successful commit must bind the accepted candidate and receipt. | The enforceable transaction and commit linearization point, commit-time receipt/CAS checks, atomic durable operation/result/history obligations, concurrency/failure proof, and implementation evidence are absent. The inspected save baseline in `lib/data/exam_database.dart` uses SQLite `ConflictAlgorithm.replace` and does not evidence the approved revision/receipt contract. |
| C4-A4 — Retry & Reconciliation | **PARTIAL** | Operation identity remains stable for a valid retry; committed operations return their original outcome/revision; definitive non-commit, blocked, revision conflict and `COMMIT_INDETERMINATE` have distinct handling; blind retry is prohibited; conflict requires a newly based candidate and fresh Core admission. | Authoritative durable Operation ID lookup, ledger-completeness proof, committed/not-committed/indeterminate reconciliation, interruption recovery, idempotency evidence, and correct recovery after later writers are not established. |
| C4-B1 — Command Commit Identity | **PARTIAL** | Operation ID, Candidate ID, content fingerprint, DocumentRevision and Delivery ID are distinct identities with separate meanings/owners. One logical operation retains its identity across safe retries; reuse of an Operation ID with a different candidate is rejected; Command & History coordinates but does not admit or durably commit. | A concrete Command Envelope and identity-generation/uniqueness contract, production linkage to the Core receipt and Persistence result, authoritative result recovery, and complete evidence against direct producer bypass are not established. |
| C4-B2 — Request Result Delivery | **PARTIAL** | Request Result Delivery is distinct from History Publication. Each has an independent stable Delivery ID, receiver, acknowledgement, retry and recovery state, while both originate from the same Operation ID and successful Persistence commit. Duplicate delivery must not repeat effects; final non-commit outcomes have result delivery but no History publication. | Durable outbox/obligation creation with Commit, receiver-side inbox/deduplication, durable acknowledgement, independent retry/recovery, and interruption/duplicate-delivery evidence are not established. |

#### C4-A1 — review detail

The approved authority split and design baseline are present, including the Core-only admission decision and the distinction between specialist engine validation and document-wide admission. The design uses canonical candidate identity/fingerprint and expected revision concepts. The gate remains PARTIAL because the concrete enforceable interface, validator declaration/version contracts, save-boundary receipt enforcement and complete producer-path coverage have not been established. A design decision is not treated as a frozen API or implementation proof.

#### C4-A2 — review detail

The receipt's intended binding fields and single-use/replay restrictions are defined at policy/design level. The gate remains PARTIAL because a policy describing what must be bound does not establish a concrete representation, an authoritative verifier at the Persistence commit boundary, atomic consumption with successful commit, or durable reconciliation after interruption.

#### C4-A3 — review detail

Persistence ownership, revision semantics, CAS, generation change and the requirement to commit only the exact Core-accepted candidate are settled design constraints. The inspected `lib/data/exam_database.dart` baseline has SQLite schema version 2 and a `save(ExamDocument)` path using `ConflictAlgorithm.replace`; that source observation does not implement or prove the approved CAS/receipt/atomic-obligation contract. The gate remains PARTIAL; no source was changed and no test was run.

#### C4-A4 — review detail

The approved state distinctions include `COMMITTED`, retryable and terminal `NOT_COMMITTED`, `BLOCKED`, `REVISION_CONFLICT`, and `COMMIT_INDETERMINATE`. Absence of an operation record alone is not proof of non-commit; reconciliation must establish ledger completeness. A successful old operation must retain its original result/revision even if a later writer has committed. These rules remain future technical obligations because the authoritative lookup, ledger, crash-recovery and idempotency evidence is not established.

#### C4-B1 — review detail

The identity model deliberately does not collapse Operation ID, Candidate ID, fingerprint, DocumentRevision and Delivery ID. The unresolved items are the concrete command envelope, identity creation/uniqueness, end-to-end linkage to the accepted candidate and durable commit result, and evidence that supported mutation routes cannot bypass the governed path.

#### C4-B2 — review detail

The requester-facing result and History transition are separate durable obligations, not one delivery or one acknowledgement. A delivery retry must reuse the same Delivery ID and must not cause another document Commit. A History-publication failure after successful commit does not undo the saved document; the pending History obligation is reconciled independently under the approved Bundle B policy. The outbox/inbox, receiver acknowledgement and recovery mechanisms remain unproven.

### 3. Remaining sub-gates and current disposition

| Sub-gate | Status | Next audit question |
|---|---|---|
| C4-B3 — History Publication | **NOT YET REVIEWED** | Is committed History publication durable, ordered by DocumentRevision, idempotently accepted and acknowledged before the History cursor advances? |
| C4-B4 — Restart Recovery | NOT YET REVIEWED | Can pending result/History obligations be reconciled after restart without duplicate Commit, skipped revisions or restoration of a prior session stack contrary to DEC-CH-G2-02? |
| C4-C1…C4-C4 | NOT YET REVIEWED | Are asset staging/integrity, commit/finalization, compensation/recovery and reference/retention/purge authority jointly specified across E6, Persistence and Command & History? |
| C4-D1…C4-D4 | NOT YET REVIEWED | Are engine-specific inverse/replay declarations, derived-state recomputation/dependencies, and compound atomicity/cursor rules traceable across E1–E7? |

The current engine evidence remains distinct from project-owner approval: the project-level semantic baseline is approved, while the engine-specific delegate declaration intake remains 0/7 in the referenced evidence record. This is not a request for seven human signatures and does not reopen the approved owner decisions.

### 4. Current G6 condition-4 and gate status

- Condition 4 remains **BLOCKED / NOT PASSED**.
- G6 remains **PARTIAL / OPEN — eight of nine closure conditions PASS; condition 4 BLOCKED**.
- The 16-gate sub-ledger has **12/16 reviewed, 0/16 passed**.
- Group A is fully reviewed: A1–A4 are PARTIAL. Group B is fully reviewed: B1–B4 are PARTIAL. Group C is fully reviewed: C1–C4 are PARTIAL. Group D remains unreviewed at 0/4.
- The decomposition and audit findings do not promote any requirement to Present/Verified and do not close Command & History.
- Approved Bundles A/B/C, G3 closure, and G4/G5 audit closures remain unchanged.

### 5. Next bounded action

Proceed with **C4-D1 — Semantic Inverse** only. Audit each E1–E7 domain's canonical before/after representation, inverse ownership, identity preservation and exact restoration requirements for Undo. Keep replay, derived-state recomputation, compound atomicity/cursor and implementation as separate later gates. Do not reopen Group C policy or begin implementation.

### 6. Execution boundary

This round records audit decomposition and review results only. No repository source, schema, API, contract implementation, test, CI, build, APK, device, PDF or print work was performed or authorized. No contracts are frozen or installed. Command & History remains under PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** G6 Rounds 1–3 above; G3 Bundles A/B/C; G5-CH-01…08; DC-ADM-001 / DAC-DC-001; Four Shared Systems implementation-definition matrix (CH-PLAN-01…03; PERS-PLAN-01…04); G3 inverse/replay evidence worksheet; Seven-Engine Functional Audit Register §9.11; and source baseline `lib/data/exam_database.dart`.


## G6 — Round 5: C4-B3 History Publication audit (2026-12-02)

**Gate:** C4-B3 — History Publication  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 7/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling approved policy

The controlling Bundle B policy is the Project Owner-approved Round 49/50 dual-delivery recovery matrix. This review applies that policy and does not reopen it.

The required History Publication behavior is:

1. A confirmed Persistence Commit atomically creates the durable document outcome, operation result, Request Result Delivery obligation and independent History Publication obligation; all exist or none exist.
2. History Publication has its own immutable Delivery ID, obligation type, source Operation ID and committed DocumentRevision. Retries reuse the same identity.
3. The History receiver deduplicates by obligation type + Delivery ID and durably records acceptance and the History effect before acknowledging.
4. The sender durably persists the receiver acknowledgement before marking the obligation complete or advancing the History cursor.
5. The per-document History cursor represents the highest contiguous acknowledged DocumentRevision. Revision N+1 must not pass unresolved N; gaps are held and reconciled, never skipped.
6. If the receiver accepted the transition but the acknowledgement was lost, same-ID replay returns the original acceptance without repeating the History effect.
7. If acknowledgement is durable but the cursor update was interrupted, the cursor is reconstructed/advanced idempotently from durable acknowledged revision records.
8. A committed document remains committed while History Publication is pending. During the live session, reads remain available but further mutations and Undo/Redo are suspended until ordered History acceptance is durably acknowledged.
9. On restart, pending publication obligations and acknowledgements are reconciled before a new session begins. The new session starts with empty in-memory Undo/Redo; the old in-memory stack is not restored.
10. A terminal no-save outcome creates Request Result Delivery only, with no History Publication. Request Result Delivery and History Publication progress independently. Delivery retry must never invoke document Commit.

### 2. Gate-specific review

| Requirement | Audit finding | Disposition |
|---|---|---|
| Commit-to-History obligation atomicity | Approved as a required invariant; no production atomic Commit/outbox implementation is evidenced. | GAP |
| Stable History Delivery ID and source correlation | Policy is approved; no production obligation record/issuer evidence is established. | GAP |
| Receiver durable deduplication | Required key and effect-before-ack behavior are defined; no production inbox/dedup evidence is established. | GAP |
| Durable receiver acceptance before acknowledgement | Approved requirement; no receiver persistence or failure evidence is established. | GAP |
| Sender acknowledgement persistence | Approved requirement; no production durable acknowledgement evidence is established. | GAP |
| Per-document revision ordering | Highest-contiguous-acknowledged-revision rule is approved; no implementation evidence for N/N+1 ordering or gap blocking is established. | GAP |
| Cursor advancement/reconstruction | Cursor must not advance before durable ack; recovery after ack-before-cursor interruption is specified, but no production cursor persistence/reconstruction proof is present. | GAP |
| Duplicate/lost-ack handling | Same-ID retry and original-acceptance replay are specified; no receiver/sender runtime evidence is present. | GAP |
| Live-session mutation barrier | Policy is approved; no production enforcement evidence is present. | GAP |
| Restart/session boundary | Reconcile pending obligations, then start a new empty Undo/Redo session; no restart reconciliation evidence is present. | GAP |
| Independent dual-delivery behavior | Request Result and History are separate obligations; no production evidence proves independent progress and no cross-triggered Commit. | GAP |
| Terminal no-save behavior | Request Result only, no History Publication; policy is approved but production route evidence is absent. | GAP |

### 3. Source/evidence assessment

The reviewed evidence establishes an approved technology-neutral policy, not a production implementation:

- Command & History execution plan, G3 Round 49: approved dual-delivery invariants, interruption/recovery matrix and minimum evidence package.
- Command & History execution plan, G3 Round 50: Project Owner approval without amendment; explicitly keeps BLK-CH-G3-02 OPEN pending technical proof.
- Shared System Engine Integration Edge Ledger, G3 Rounds 49–50: same approved edge policy and explicit statement that approval does not prove production durability or authorize implementation.
- Four Shared Systems Final Implementation-Definition Matrix, CH-PLAN-01/02 and authoritative decision synchronization: Command & History owns orchestration/history semantics; Persistence owns durable accepted-state commit; Core owns admission; engine owners own domain semantics. Per-open-session in-memory History is approved; close discards it and reopen starts empty. This does not remove the separate requirement to reconcile durable publication obligations and acknowledgements.
- The bounded G3 source audit recorded no production Command & History/history/undo/redo module in the inspected branch and no durable dual-delivery outbox/inbox, Delivery ID, deduplication, acknowledgement or History publication cursor mechanism in the inspected production path. The editor mutation path used local widget state and direct database save. This is a static source observation, not a runtime test result.

### 4. Explicit distinctions and non-findings

- Do not interpret “History Publication” as requiring persistence/restoration of the old in-memory Undo/Redo stack across app restart; the approved session policy explicitly says otherwise.
- Do require durable publication obligations, receiver acceptance/deduplication records and sender acknowledgements sufficient to reconcile delivery after restart.
- Do not treat Request Result acknowledgement as History acknowledgement, or vice versa.
- Do not roll back a confirmed document Commit merely because History publication is pending.
- Do not advance the History cursor over a gap, unresolved earlier revision, or acknowledgement that is not durably recorded.
- No new owner approval is required for the already approved Bundle B policy. The remaining work is enforceable contract definition and technical evidence at the implementation stage.

### 5. Minimum future evidence required for PASS

1. Atomicity evidence for Persistence Commit + operation result + both independent obligations.
2. Stable History Delivery ID and durable sender/outbox record evidence.
3. Receiver inbox/dedup evidence proving durable History effect before acknowledgement.
4. Lost-ack and duplicate-dispatch evidence proving same-ID replay does not duplicate the effect.
5. Sender acknowledgement durability evidence, including crash after receiver response but before local acknowledgement persistence.
6. N/N+1 ordering, gap, duplicate, conflict and contiguous cursor proof.
7. Crash after durable acknowledgement but before cursor update, followed by idempotent cursor reconstruction.
8. Live-session pending-History mutation/Undo/Redo barrier evidence with reads remaining available.
9. Restart reconciliation evidence followed by a new empty Undo/Redo session.
10. Independent Request Result/History progress and terminal no-save fixtures.
11. No-recommit proof: History delivery retry, timeout or restart never invokes document Commit.

These are future implementation/acceptance obligations, not work performed in this audit round.

### 6. Gate verdict and next action

**C4-B3 = PARTIAL / NOT PASSED.** The policy is approved and sufficiently explicit for audit; enforceable sender/receiver/cursor contracts and production evidence are absent. This gate does not pass on the strength of owner approval alone.

Group B now has three reviewed gates: B1 PARTIAL, B2 PARTIAL, B3 PARTIAL. C4-B4 — Restart Recovery is the next bounded review. It must focus on the full restart lifecycle and its relationship to (but must not duplicate) B3's publication ordering/acknowledgement rules.

**G6 remains unchanged:** eight of nine closure conditions PASS; condition 4 BLOCKED; G6 PARTIAL / OPEN. The 16-gate ledger now records 7/16 reviewed and 0/16 passed/closed. No prior gate is reopened.

### 7. Execution boundary

Audit and documentation only. No code, schema, API, contract freeze, test authoring/execution, CI, build, APK or device work was performed or authorized. No implementation is started. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** G3 Rounds 49–50 in this execution plan; Bundle B approval; Shared System Engine Integration Edge Ledger G3 Rounds 49–50; Four Shared Systems Matrix CH-PLAN-01/02 and 2026-12-01 authoritative decision synchronization; G3 bounded source audit; G6 Round 4.


## G6 — Round 6: C4-B4 Restart Recovery audit (2026-12-02)

**Gate:** C4-B4 — Restart Recovery  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 8/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling decisions and recovery boundary

The review reconciles Project Owner-approved Bundle B / G3 Rounds 49–50, the Four Shared Systems Matrix CH-PLAN-02 and PERS-PLAN-04, and the Shared System Engine Integration Edge Ledger.

1. **History session lifetime:** CH-PLAN-02 approves in-memory History per open-document session. Saving preserves the current live session's History; closing discards it; reopening starts a new empty History session. L1 does not require persisted History or restoration of the old Undo/Redo stack after process restart.
2. **Durable recovery state:** this does not discard Persistence-owned durable document revisions, operation outcomes, Request Result Delivery obligations, History Publication obligations, receiver acceptance/deduplication records, sender acknowledgements or information needed to reconstruct the contiguous History cursor.
3. **Restart ordering:** recover and reconcile pending durable obligations/acknowledgements before starting the new empty Undo/Redo session. Delivery retry uses the original Delivery ID and must never invoke document Commit.
4. **Pending History:** while a live session has an unresolved History Publication obligation, the committed document remains committed; reads remain available, but mutations and Undo/Redo remain suspended until ordered History acceptance is durably acknowledged.
5. **Ownership:** Persistence owns durable state, operation outcome lookup and recovery; the receiver owns durable deduplication/acceptance; the sender persists acknowledgements; Command & History consumes the reconciled result and starts a fresh session. Command & History does not own database recovery or restore the old in-memory stack.

### 2. Restart recovery state-transition review

| Crash/interruption point | Required restart behavior | Current evidence disposition |
|---|---|---|
| Before Persistence Commit is known to have completed | Reconcile by the same Operation ID. Recover the original result if COMMITTED; permit retry only after authoritative definitive NOT_COMMITTED and only under approved exact-identity rules; if COMMIT_INDETERMINATE, remain blocked without blind retry or compensation. REVISION_CONFLICT requires reload/rebase, new Operation/Candidate identities and fresh Core admission. | State policy is approved in Bundle A / G3 transition rules; durable operation lookup, commit linearization and completeness proof are not evidenced. |
| After confirmed Commit but before either delivery is dispatched | The committed revision, operation result and both independent durable delivery obligations must already exist atomically. Resume dispatch from durable obligations; do not repeat Commit. | Bundle B defines required atomicity; production outbox and crash-recovery mechanism are not evidenced. |
| Receiver durably accepted History but acknowledgement was lost before sender persistence | Retry the same History Delivery ID. Receiver returns the original durable acceptance without applying a duplicate History effect. | Same-ID deduplication policy is approved; receiver inbox and durable acceptance are not evidenced in production. |
| Sender received acknowledgement but crashed before persisting it | Treat sender acknowledgement as unresolved; safely replay the same Delivery ID and rely on receiver deduplication. Do not infer durable sender acknowledgement from an in-memory response. | Required by durable-ack boundary; no sender ledger/ack persistence evidence. |
| Sender acknowledgement is durable but History cursor update was interrupted | Reconstruct/advance the cursor idempotently from durable acknowledged revision records. Cursor remains the highest contiguous acknowledged revision; never skip a missing or unresolved N to advance N+1. | Policy is explicit in Bundle B; durable cursor and reconstruction mechanism are not evidenced. |
| Crash occurs during reconciliation itself | Re-run reconciliation idempotently from durable operation, obligation, receiver-acceptance and sender-ack records. Repeated recovery must converge without duplicate Commit, duplicate History effect, lost obligation or cursor regression. | Idempotent recovery is a necessary invariant, but no implementation or crash-injection evidence exists. |
| Request Result delivery succeeds/fails independently of History delivery | Reconcile each obligation by its own type and Delivery ID. One channel's acknowledgement must not stand in for the other; neither delivery retry may recommit the document. | Independent delivery is approved; production separation and recovery are not evidenced. |
| Terminal no-save result or definitive NOT_COMMITTED | Recover/deliver Request Result only; do not create or publish a History entry. Preserve the authoritative final/non-final distinction and retry policy. | Policy is recorded; production no-save and restart route evidence is absent. |

### 3. Session and availability consequences

- The old in-memory Undo/Redo stack is intentionally discarded on process restart. Its restoration is not a missing requirement and must not be added as a condition for B4.
- A new empty Undo/Redo session may begin only after required durable operation and delivery reconciliation is complete. A partially recovered obligation must not be hidden by starting an apparently healthy editable session.
- During an unresolved History obligation in an already-open session, the approved rule is explicit: reads remain available; mutations and Undo/Redo are blocked until ordered History acknowledgement is durable.
- The sources do not fully define the precise startup-time read-only presentation while reconciliation is running. This review does not assume the UI may expose an editable session before reconciliation, nor invent a stricter prohibition on reading an independently verified committed document. Startup read-availability remains a contract clarification; it does not alter the settled no-edit/no-Undo-Redo safety barrier.
- After reconciliation, open the document from its durable committed revision and start a fresh empty session. Do not reconstruct the old session stack from delivery records.

### 4. Source and evidence assessment

**Authoritative policy evidence:**
- Four Shared Systems Final Implementation-Definition Matrix, CH-PLAN-02: per-open-session in-memory History; save preserves live session History; close discards it; reopen starts empty; L1 does not require persisted History or process-restart restoration.
- Shared System Engine Integration Edge Ledger, G3 Rounds 49–50: restart recovers pending obligations and acknowledgements, reconciles before a new empty Undo/Redo session, preserves the live-session pending-History mutation barrier, and prohibits Commit through delivery retry.
- Command & History execution plan, G3 Bundle A and Bundle B / G6 Round 5: authoritative Operation ID outcome reconciliation; independent Request Result and History obligations; stable Delivery IDs; durable receiver acceptance and sender acknowledgement; contiguous cursor recovery.

**Static source evidence inspected for this gate:**
- lib/data/exam_database.dart: SQLite v2 with an exams table and basic save/read/delete operations. save() uses ConflictAlgorithm.replace; close() closes the cached database connection but does not implement operation-outcome reconciliation, durable delivery obligations, receiver deduplication, acknowledgements or History cursor recovery.
- lib/data/backup_service.dart: backup export reads current documents; import restores assets and saves documents sequentially. This is a backup/import workflow, not a restart recovery coordinator or atomic operation/delivery journal.
- The bounded production source paths reviewed for this audit do not evidence a production Command & History module, durable operation ledger, dual-delivery outbox/inbox, sender/receiver acknowledgement store, or History cursor/reconciliation service. This is a static source finding only, not a runtime test or a claim about uninspected code.

**Finding:** owner-approved recovery policy and session-lifetime decisions are sufficiently clear to assess intended behavior. The enforceable cross-owner recovery protocol, durable records and technical proof are absent. PERS-PLAN-04 independently records that basic CRUD/backup evidence does not establish process-death, crash, revision-integrity or interruption recovery.

### 5. Minimum future acceptance evidence required for PASS

1. Kill/restart before Commit, during Commit and after Commit; prove authoritative COMMITTED / definitive NOT_COMMITTED / COMMIT_INDETERMINATE classification by Operation ID.
2. Prove atomic persistence of committed revision, operation result and both delivery obligations, followed by restart dispatch without a second Commit.
3. Crash after receiver History acceptance but before sender acknowledgement persistence; replay same Delivery ID and prove no duplicate History effect.
4. Crash after sender receives acknowledgement but before it becomes durable; prove replay and reconciliation are safe.
5. Crash after durable sender acknowledgement but before cursor advancement; rebuild the highest contiguous acknowledged cursor idempotently.
6. Exercise N/N+1 gaps and out-of-order delivery; prove unresolved N blocks N+1 and cursor never skips a gap.
7. Interrupt reconciliation repeatedly; prove convergence, no lost obligation, no duplicate Commit/effect, no cursor regression and no false success.
8. Prove Request Result and History recover independently, with distinct Delivery IDs and no cross-acknowledgement.
9. Prove terminal no-save/definitive non-commit creates Request Result only and no History publication.
10. Prove the prior in-memory Undo/Redo stack is not restored after restart; after reconciliation the new session is empty.
11. Prove unresolved History prevents mutation and Undo/Redo; preserve approved read availability during a live pending-History session, and explicitly define startup read behavior.
12. Prove delivery retries and recovery never call the document Commit path.

These are future implementation/acceptance obligations. No tests were authored or executed in this audit round.

### 6. Gate verdict and progress

**C4-B4 = PARTIAL / NOT PASSED.** The session-lifetime policy and required durable recovery outcomes are defined, but durable operation/obligation/acknowledgement/cursor mechanisms, startup recovery contract details and crash/restart evidence are not present. Owner approval of Bundle B is not implementation proof.

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; B1–B4 all PARTIAL.
- Group C: 0/4 reviewed.
- Group D: 0/4 reviewed.
- Overall: **8/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**: eight of nine closure conditions PASS; condition 4 remains BLOCKED.
- No earlier gate is reopened. No requirement is promoted to Present/Verified.

**Next bounded gate:** C4-C1 — Asset Staging & Integrity. It must inspect E6/Persistence/Command & History ownership of staged asset identity, exact-byte integrity and staging durability without reopening Bundle B.

### 7. Execution boundary

Audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** Four Shared Systems Matrix CH-PLAN-02 and PERS-PLAN-04; Shared System Engine Integration Edge Ledger G3 Rounds 47–50; Command & History execution plan G3 Bundles A/B and G6 Round 5; lib/data/exam_database.dart; lib/data/backup_service.dart.


## G6 — Round 7: C4-C1 Asset Staging & Integrity audit (2026-12-02)

**Gate:** C4-C1 — Asset Staging & Integrity  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 9/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling ownership and accepted asset policy

The controlling owner-approved source is PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md on main (2026-11-30), reconciled with PERS-PLAN-03, the CORE-E6 / CH-E6 / PERS-E6 edges in the Shared System Engine Integration Edge Ledger, and the Four Shared Systems definition matrix.

- E6 is the sole owner of logical AssetId, asset metadata, managed bytes, variants, storage location/lifecycle, integrity and reference lifecycle. Consumers persist stable AssetIds; filesystem paths and transient picker URIs are not durable identity.
- Each logical asset has an immutable collision-resistant AssetId. Filename, path, URI, database row position and content hash are not identity. Equal SHA-256 values do not silently merge logical assets or their references.
- E6 managed originals live in app-owned persistent storage outside cache, addressed by opaque relative storage keys. The filesystem is authoritative for byte existence; the database is authoritative for logical identity and references.
- References are normalized owner-to-asset relations. A manually maintained reference count is not the sole deletion guard; active relations must protect shared assets from deletion.
- Import-by-copy is the default. External links, if offered, are a distinct storage class and must retain explicit missing/revoked states rather than pretending to be managed copies.

### 2. Required staging and integrity sequence

The accepted E6 contract specifies the following sequence for a managed import:

1. Validate the user's selection and access rights.
2. Stream bytes into a unique temporary staging file; do not buffer large files wholly in memory.
3. Enforce resource/size limits and validate actual MIME/content signature, not filename extension alone.
4. Compute byte length and SHA-256 while streaming.
5. Flush and close the staged file, then verify the staged content.
6. Promote it to its final managed location using same-volume atomic rename where available; otherwise use an explicitly recoverable staged protocol.
7. Create the asset record and required reference relations transactionally only after final content has been verified.
8. On failure, preserve previously valid data, roll back metadata and safely clean temporary staging data.

AtomicFile or an equivalent primitive may protect a suitable single-file replacement, but it does not make a multi-file operation and database transaction atomic. The cross-resource journal/recovery protocol remains a separate requirement.

### 3. C1 boundary and cross-owner hand-off

| Concern | Required invariant | Owner / boundary | Audit disposition |
|---|---|---|---|
| Logical identity | AssetId is immutable and independent of name/path/hash; duplicate IDs are rejected. | E6 | Policy accepted; production catalog/issuer not evidenced. |
| Byte staging | Temporary, unique, app-controlled staging; source URI is not retained as managed identity. | E6 | Policy accepted; production staging protocol not evidenced. |
| Content integrity | Actual type/signature, size and SHA-256 are checked against the staged/final bytes. | E6 | Policy accepted; production verification and persisted integrity metadata not evidenced. |
| Promotion readiness | No document reference may become durable before required bytes are verified and resolvable in managed storage. | E6, consumed by Core/Persistence | Principle accepted; concrete cross-owner hand-off/receipt remains open. |
| Metadata/reference integrity | Asset metadata and owner relations are persisted consistently; references are not inferred from a path string or counter alone. | E6 owns asset catalog/relations; Persistence owns DB transaction | Ownership split accepted; production catalog/normalized relation schema not evidenced. |
| Failure containment | Failed/cancelled staging cannot damage existing valid assets or leave accepted references to absent/unregistered bytes. | E6 with Persistence and Command & History coordination | Required behavior accepted; cross-store recovery/compensation mechanism is not evidenced and is further adjudicated in C2/C3. |

Scope guard: C1 assesses identity, staging and byte-integrity readiness. The exact accepted-document commit/finalization boundary belongs to C2; compensation and crash recovery belong to C3; long-term reference/history retention belongs to C4. C1 does not decide or implement those later gates.

### 4. Source and evidence assessment

**Accepted architecture evidence:**
- E6 accepted contract §§1–5 defines ownership, immutable AssetId, import-by-copy, normalized references, app-specific persistent storage, staged streaming, size/type/signature checks, byte length/SHA-256, flush/verify, promotion and record/reference creation only after verification.
- E6 accepted contract §§6–8 defines reference-protected deletion, retention, database/filesystem authority split, bidirectional reconciliation, conservative orphan quarantine and explicit missing/corrupt/dangling integrity states.
- Four Shared Systems Matrix PERS-PLAN-03 assigns Persistence database durability and E6 asset identity/bytes/catalog/reference lifecycle; Command & History coordinates; Core admits the candidate. It explicitly classifies current sequential restore writes as not proving a cross-resource transaction or compensation protocol.
- Shared System Engine Integration Edge Ledger CORE-E6 requires stable AssetId references and E6 resolution/integrity before Core admits the candidate; CH-E6 requires staged-byte coordination and no permanent reference on preview/cancel; PERS-E6 records split ownership but marks the concrete cross-store transaction/recovery BLOCKED / UNVERIFIED.

**Static production source findings:**
- lib/models/exam_document.dart and the reviewed production model path retain asset references as path strings in element content; the reviewed ExamDatabase schema contains the exams table but no production asset catalog or normalized asset-reference relation table.
- lib/data/backup_service.dart exports embedded path-keyed Base64 content. Restore decodes and writes asset files directly into final directories before saving each document to SQLite; it does not evidence a unique temporary staging protocol, content-signature validation, persisted byte length/SHA-256 verification, AssetId issuance, normalized reference commit, or a cross-store journal.
- lib/data/legacy_import_service.dart is a legacy producer path and was previously source-audited as calling ExamDatabase.save directly. This remains a bypass/producer integration gap, not evidence of the E6-managed asset boundary.
- test/engine_poc/assets_registry_poc_test.dart contains a research-only in-memory PoC registry with duplicate-ID rejection, byte round-trip and missing-ID lookup. Its own comments state it is not the production asset schema; it does not prove durable catalog, filesystem staging, hash verification, reference accounting or crash safety. No tests were run in this audit.

These are bounded static source observations, not runtime/device test results and not claims about uninspected code. No production E6 asset catalog, managed staging pipeline or enforceable E6↔Persistence hand-off was evidenced in the inspected paths.

### 5. Material gaps and future PASS evidence

1. Production AssetId issuer/catalog with immutable identity, collision handling and durable metadata.
2. Production app-private persistent managed-original storage with opaque relative keys and separate staging/trash/derivative namespaces.
3. Streaming stage implementation with unique temporary names, bounded size/resource use, safe filename handling and interruption cleanup.
4. Actual content type/signature validation, byte-length calculation and SHA-256 verification against staged/final bytes; integrity metadata durably associated with the asset.
5. Promotion protocol with atomic rename where supported and explicit recoverable behavior where not supported.
6. Production normalized asset-reference relations and foreign-key/integrity enforcement; proof that references are not committed before verified bytes are resolvable.
7. E6-to-Core/Persistence hand-off evidence proving the candidate's AssetIds resolve to registered, verified assets and that no direct path/URI identity bypass exists.
8. Failure evidence for interrupted import, low storage, corrupt/truncated bytes, MIME/signature mismatch, hash mismatch, duplicate IDs/names, missing managed files, dangling records and unexplained orphan files.
9. Proof that failed/cancelled staging preserves previous valid data, creates no durable document reference, and cleans/quarantines temporary or orphaned content without deleting referenced/in-flight assets.
10. Cross-store atomicity, commit/finalization and compensation evidence is required in C2/C3, not silently treated as part of a C1 pass.

### 6. Gate verdict and progress

**C4-C1 = PARTIAL / NOT PASSED.** The E6 identity, staging and integrity policy is accepted and detailed enough to define the intended behavior. However, the inspected production source does not establish a durable AssetId catalog, managed staging/verification pipeline, normalized reference graph, or enforceable E6↔Core/Persistence hand-off. The in-memory PoC and accepted architecture contract are not production implementation evidence.

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 1/4 reviewed; C1 PARTIAL, C2–C4 pending.
- Group D: 0/4 reviewed.
- Overall: **9/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**: eight of nine closure conditions PASS; condition 4 remains BLOCKED.
- No previous gate is reopened. No requirement is promoted to Present/Verified.

**Next bounded gate:** C4-C2 — Commit & Finalization. Examine when verified E6 assets and references become durable with the Core-admitted document revision, the Persistence/E6 atomicity boundary, and the finalization receipt/state. Do not redo C1 identity/hash/staging policy or begin implementation.

### 7. Execution boundary

Audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** PHASE-2_E6_ASSETS_ENGINE_ACCEPTED_CONTRACT.md §§1–5, 7–10 (main); Four Shared Systems Matrix PERS-PLAN-03; Shared System Engine Integration Edge Ledger CORE-E6, CH-E6 and PERS-E6; lib/models/exam_document.dart; lib/data/backup_service.dart; lib/data/exam_database.dart; lib/data/legacy_import_service.dart; test/engine_poc/assets_registry_poc_test.dart.


## G6 — Round 8: C4-C2 Commit & Finalization audit (2026-12-02)

**Gate:** C4-C2 — Commit & Finalization  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 10/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling approved boundary

The controlling decisions are G3 Round 37 (Project Owner approval of the consolidated identity/commit/asset lifecycle contract), Bundle C C2 in the Command & History execution plan, the Round 51 verification package approved in Round 52, Four Shared Systems Matrix PERS-PLAN-03, and the PERS-E6 / CORE-E6 / CH-E6 integration edges. These sources settle policy; they do not establish production implementation.

The approved logical sequence is:

**validate source → stage durable bytes → verify bytes/metadata/integrity → issue stable AssetId and candidate-bound reference report → Core admission → Persistence Commit of the accepted document plus durable asset catalog/reference state → E6 finalization/promotion → conservative cleanup.**

Required boundaries:
- Before Core acceptance, staged bytes are provisional; they cannot become a permanent accepted-document reference.
- Core admission is bound to the exact immutable candidate and all AssetIds/reference relations it uses. Persistence may commit only that exact candidate and its corresponding asset catalog/reference delta.
- The logical Commit boundary includes the accepted document revision and the durable asset catalog/reference state. The cross-store protocol must make the combined outcome recoverable; SQLite transaction atomicity is not assumed to include filesystem bytes.
- E6 finalizes/promotes only after Persistence confirms COMMITTED. Finalization is keyed to the original Operation ID and is idempotent.
- A post-Commit finalization failure does not undo or repeat the document mutation. The document remains committed and the finalization obligation remains recoverable; conflicting mutations remain blocked according to the shared-system barrier until the resource/history relationship is safe.
- COMMIT_INDETERMINATE is not a commit and not a non-commit decision: retain staged and old/new resources, reconcile by Operation ID, and prohibit destructive cleanup or blind retry until authoritative outcome is known.
- Compensation of staged/uncommitted resources after definitive NOT_COMMITTED, and broader crash/recovery/cleanup behavior, are adjudicated in C3. This C2 audit records the hand-off conditions but does not pre-empt C3.

### 2. Commit and finalization state-transition review

| State / interruption | Required authoritative behavior | Current evidence disposition |
|---|---|---|
| Candidate not yet admitted | Staged bytes remain provisional; no permanent document reference. Cancel/reject cannot leave accepted reference relations. | Approved policy; no production candidate-bound AssetId/reference report or enforced admission barrier evidenced. |
| Core ACCEPTED, before Persistence Commit | Persistence verifies exact candidate, receipt, expected base revision and matching asset/reference delta; then performs the logical all-or-nothing Commit. | Approved exact-candidate/receipt policy; production verifier, revision/CAS and asset catalog/reference transaction absent in inspected paths. |
| Persistence Commit confirmed | Accepted document/revision, operation result, exact receipt consumption and asset catalog/reference delta are durably committed at the same logical boundary; no dangling reference. | Required policy is explicit; current save path is a raw SQLite replace with no revision/receipt or asset relation commit. |
| Commit succeeded, E6 finalization not yet started | Document remains committed. Finalization obligation is durable/queryable and E6 resumes by the same Operation ID. | Approved lifecycle policy; no production finalization obligation/worker or operation-keyed resume path evidenced. |
| Finalization partially completes or fails | Do not roll back/repeat document Commit. Keep the obligation pending, preserve required resources and retry finalization idempotently; block conflicting mutations while the unresolved resource/history relationship requires it. | Policy approved; no durable finalization state, idempotency evidence or mutation barrier found in inspected production paths. |
| Process stops after Commit but before finalization acknowledgement | On restart, query the authoritative Operation ID outcome, resume the same finalization, and verify the exact AssetId/bytes/reference state; never issue a second document Commit. | Policy defined; no operation lookup/finalization journal/restart recovery evidence. |
| Commit outcome is COMMIT_INDETERMINATE | Retain staged and old/new resources. Reconcile by Operation ID. Do not finalize as committed, compensate as non-committed, purge, retry Commit blindly or report final success/failure. | G3 transition policy approved; current persistence source has no authoritative operation ledger/outcome reconciliation. |
| Definitive NOT_COMMITTED | Only after authoritative proof may the flow proceed to C3 compensation; no accepted document reference or partial commit may remain. | Boundary approved; definitive proof and compensation mechanism are not evidenced. |
| Required asset missing/corrupt/mismatched before Commit | Reject the whole candidate/restore before Commit; no partial reference delta, dangling AssetId or silent substitute. | Policy and negative evidence plan approved; production resolver/validator/commit gate not evidenced. |

### 3. Owner responsibilities and no-bypass rules

- **E6:** issues and owns AssetId, managed bytes, metadata, integrity, reference lifecycle and finalization/promotion. It must not declare an asset final merely because bytes were staged.
- **Document Core:** admits/rejects the exact candidate and validates reference closure. It does not issue AssetIds, manage bytes or commit the database.
- **Persistence:** owns the durable document revision, commit linearization, operation outcome and durable asset catalog/reference delta at the logical Commit boundary. Core ACCEPTED alone is not proof of persistence.
- **Command & History:** coordinates the compound operation and consumes authoritative outcomes; it does not independently commit files/database or bypass Core.
- **Consumers E1–E7:** own semantic relations/inverse intent. They use stable AssetIds, not filesystem paths as canonical identity.
- A raw save, filesystem copy, successful rename, UI callback or Core ACCEPTED receipt alone cannot be presented as proof that the compound document-plus-asset Commit/finalization completed.

### 4. Source and evidence assessment

**Authoritative policy/evidence-plan sources:**
- Command & History plan G3 Round 37, decision 3: one atomic Persistence Commit includes accepted document state, new DocumentRevision, final operation outcome, exact Core receipt consumption and both independent delivery obligations.
- G3 Round 37, decision 7 and Bundle C C2: Persistence commits the accepted document and durable asset catalog/reference state at the Commit boundary; E6 finalizes only after confirmed Commit; recovery is keyed by Operation ID; no assumption that SQLite transaction includes filesystem bytes.
- Bundle C C2 explicitly states that post-Commit finalization failure leaves the document committed and does not repeat Commit; COMMIT_INDETERMINATE retains staged and old/new resources; definitive non-commit compensation is separate.
- Round 51/52 evidence package requires actual durable state snapshots and fault injection across stage, verify, admission, Commit, finalization, compensation and cleanup; approval of that evidence plan is not proof of passing it.
- Four Shared Systems Matrix PERS-PLAN-03 identifies current sequential restore as not atomic DB+file commit and requires rollback/compensation evidence while preserving pre-existing usable documents.
- Integration edges CORE-E6, CH-E6 and PERS-E6 define stable AssetId/reference admission, no permanent reference on preview/cancel, and split E6/Persistence ownership; PERS-E6 remains BLOCKED / UNVERIFIED for concrete cross-store transaction/recovery.

**Static production source findings:**
- lib/data/exam_database.dart: SQLite schema v2 with the exams table; save(ExamDocument) calls db.insert with ConflictAlgorithm.replace. The inspected class has no Core receipt verifier, expected-revision/CAS check, operation ledger, asset catalog/reference transaction, commit result lookup or finalization state.
- lib/data/backup_service.dart: importBackup decodes Base64 assets and writes them directly into final image/PDF/branding directories, rewrites document JSON to filesystem paths, and then calls ExamDatabase.save for each document. This is sequential file-write-then-document-save behavior, not the approved staged→admitted→atomic logical Commit→post-Commit finalization protocol. The inspected flow has no durable operation ID, candidate-bound reference report, post-Commit finalization record, or recovery/compensation journal.
- The current production document model/path references remain path-oriented in the bounded source audit; no production AssetId catalog or normalized asset-reference schema was evidenced. The in-memory asset registry PoC is explicitly research-only and cannot prove durable Commit/finalization.
- The source inspection is bounded static evidence only. No tests, builds, device operations or runtime failure injection were performed in this audit.

### 5. Minimum future acceptance evidence required for PASS

1. Trace a real compound operation from E6 stage/verify through AssetId/reference report, exact Core admission, Persistence Commit, and E6 finalization, with stable Operation/Candidate/Asset identities.
2. Prove Persistence commits the exact admitted document revision and durable asset catalog/reference delta at one logical Commit boundary; stale/mismatched receipt, candidate, base revision or asset delta must produce no durable effect.
3. Capture durable before/after state for document revision, operation result, receipt consumption, asset metadata/bytes and reference relations; prove no accepted reference can point to absent/unregistered bytes.
4. Inject failures immediately before and after Persistence Commit and prove COMMITTED / definitive NOT_COMMITTED / COMMIT_INDETERMINATE are classified authoritatively by Operation ID.
5. Crash after confirmed Commit but before E6 finalization; prove restart resumes finalization by the same Operation ID without a second document Commit.
6. Interrupt finalization at every sub-step; prove idempotent convergence, no duplicate promotion/identity reassignment, no lost obligation and no rollback of the committed document.
7. Prove COMMIT_INDETERMINATE retains all potentially reachable staged/old/new resources and blocks destructive cleanup until reconciliation.
8. Prove missing, corrupt, checksum-mismatched, undecodable or metadata-inconsistent assets reject the whole candidate before Commit, with no partial reference delta.
9. Prove preview/cancel/rejection creates no permanent document reference and leaves no untracked durable final asset.
10. Prove all direct producer/save routes are either migrated to the shared admission/commit/finalization lifecycle or explicitly classified and prevented from bypassing it.
11. Preserve the distinction between C2 and C3: C2 proves commit/finalization ordering and post-Commit resume; C3 separately proves definitive-noncommit compensation, broader crash recovery and cleanup.

These are future implementation/acceptance obligations. No tests were authored or executed in this audit round.

### 6. Gate verdict and progress

**C4-C2 = PARTIAL / NOT PASSED.** The owner-approved logical Commit and post-Commit finalization sequence is explicit, including the exact-candidate Core boundary, Persistence's document-plus-asset-reference Commit, E6 finalization only after confirmed Commit, and retention during COMMIT_INDETERMINATE. However, the inspected production implementation is still raw SQLite replace plus sequential filesystem restore; it does not evidence the required receipt-bound commit, asset catalog/reference transaction, durable finalization obligation, Operation ID recovery or no-bypass integration.

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 2/4 reviewed; C1 and C2 PARTIAL, C3–C4 pending.
- Group D: 0/4 reviewed.
- Overall: **10/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**: eight of nine closure conditions PASS; condition 4 remains BLOCKED.
- No previous gate is reopened. No requirement is promoted to Present/Verified.

**Next bounded gate:** C4-C3 — Compensation & Recovery. Audit definitive non-commit compensation, COMMIT_INDETERMINATE retention/reconciliation, interrupted finalization recovery, idempotency by Operation ID and safe rollback/cleanup boundaries. Do not reopen C1/C2 policy or begin implementation.

### 7. Execution boundary

Audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** Command & History execution plan G3 Round 37, Bundle C C2, G3 Rounds 51–52; Four Shared Systems Matrix PERS-PLAN-03; Shared System Engine Integration Edge Ledger CORE-E6, CH-E6 and PERS-E6; lib/data/exam_database.dart; lib/data/backup_service.dart; lib/models/exam_document.dart; test/engine_poc/assets_registry_poc_test.dart.


## G6 — Round 9: C4-C3 Compensation & Recovery audit (2026-12-02)

**Gate:** C4-C3 — Compensation & Recovery  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 11/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling recovery and compensation policy

The controlling sources are Project Owner-approved G3 Round 37 decision 7 and Bundle C C1–C6 (approved in G3 Round 45), the Bundle C evidence matrix in Rounds 51–52, the E6 accepted contract §§5–8 on `main`, PERS-PLAN-03, and the CORE-E6 / CH-E6 / PERS-E6 integration edges. They establish required behavior, not implementation evidence.

**Non-commit compensation:** E6 may compensate/delete staged or uncommitted resources only after Persistence authoritatively proves definitive NOT_COMMITTED for the same Operation ID and establishes that no accepted document reference or other protected relation exists. A timeout, process death, missing operation row without proven lookup completeness, or failed response is not proof of non-commit. COMMIT_INDETERMINATE forbids compensation and destructive cleanup.

**Committed outcome:** if Commit is confirmed, the document remains committed. Recovery resumes incomplete E6 finalization by the same Operation ID; it must not reverse the document mutation, create a second Commit, or compensate resources required by the accepted document.

**Storage reconciliation:** the database is authoritative for logical AssetId identity and references; the filesystem is authoritative for byte existence. Recovery compares both directions. Missing managed bytes, dangling database records, checksum mismatch and invalid references are explicit integrity states. Unexplained orphan files are quarantined/reported, not automatically deleted. Cleanup must re-check that no active reference, in-progress operation, unresolved recovery journal or protected History/delivery reachability exists.

### 2. Recovery state and failure matrix

| Failure / observed state | Required safe behavior | Current evidence disposition |
|---|---|---|
| Failure during source read, decode, validation or staging before Commit | Preserve existing valid data; discard only isolated temporary staging known to belong to the failed attempt; no permanent document reference may remain. | E6 contract requires safe staging cleanup and preservation; current restore writes directly to final directories, so no isolated staging boundary is evidenced. |
| Low storage or interrupted write | Stop the attempt without replacing/deleting the prior valid asset; retain enough durable state to identify partial temporary content and clean/quarantine it safely on recovery. | Contract requires low-storage handling and interrupted-import recovery; no production staging journal or interruption cleanup was found in inspected paths. |
| Definitive NOT_COMMITTED, authoritatively proven by Operation ID | Apply compensation only to resources owned by that exact attempt; remove provisional metadata/relations transactionally, then clean staged bytes safely. Preserve shared, pre-existing and otherwise reachable assets. Retry only under the approved exact identity/context policy or start a new attempt after rebase. | Policy approved; no authoritative operation ledger, compensation coordinator, resource-to-operation ownership record or proof of safe compensation is evidenced. |
| COMMIT_INDETERMINATE / process or transport failure before outcome is known | Preserve staged and old/new bytes and all possibly reachable metadata. Reconcile by Operation ID. No blind Commit retry, rollback, compensation, purge or final success/failure claim. | Policy approved in G3 Rounds 27/37/48; inspected Persistence implementation has no durable operation lookup/reconciliation mechanism. |
| Confirmed COMMITTED, but E6 finalization/promotion is incomplete | Keep document committed; resume the same finalization idempotently by Operation ID. Do not rerun document Commit or delete required bytes. | Required behavior is explicit; no durable finalization/recovery obligation or restart worker is evidenced. |
| Crash during finalization or cleanup | Re-run reconciliation idempotently from durable operation, asset catalog, reference and file state. Repeated recovery must converge without duplicate promotion, loss of committed bytes or deletion of reachable assets. | E6 contract requires crash-safe/idempotent recovery; no implementation or fault-injection evidence is present. |
| Database record exists but managed file is missing/corrupt | Mark an explicit integrity failure; preserve metadata/diagnostics and prevent silent use/substitution. Restore exact bytes from a verified backup or require relink/repair under owner policy; do not fabricate a replacement identity. | E6 contract requires explicit missing/corrupt states; no production AssetId resolver/catalog or repair workflow is evidenced. |
| File exists but no corresponding database asset record/reference | Treat as unexplained orphan; quarantine and record diagnostics. Do not auto-delete based only on a path scan or presumed zero references. | E6 contract explicitly requires conservative orphan quarantine; no production reconciliation/quarantine mechanism is evidenced. |
| Database reference points to invalid/missing AssetId or violates foreign-key/reference closure | Surface explicit dangling-reference integrity state; reject affected candidate/restore before Commit and avoid partial repair. | Contract requires normalized relations and integrity checks; production asset relation schema and FK enforcement are not evidenced. |
| Repeated recovery/cleanup invocation | Same Operation ID and cleanup intent must converge idempotently; no double compensation, reference underflow, duplicate purge or removal of another operation's resources. | Idempotency is an accepted requirement; no durable operation-scoped cleanup identity or repeated-recovery evidence exists. |

### 3. Authority, scope and destructive-action barriers

- **Persistence** is the authority for COMMITTED, definitive NOT_COMMITTED, REVISION_CONFLICT and COMMIT_INDETERMINATE. E6 cannot infer document commit status from file presence, absence, rename success or local metadata.
- **E6** owns the identity and lifecycle of assets and executes resource-level compensation only after the authoritative outcome and reachability checks permit it.
- **Command & History** coordinates the operation and preserves the approved mutation/Undo/Redo barriers while the outcome or History relationship is unresolved; it does not invent a compensating document mutation.
- **Document Core** owns admission/reference-closure validation. A rejected or unadmitted candidate must not leave permanent accepted-document references.
- A destructive action requires both authoritative non-commit/eligibility and proof that the target resource is not reachable from accepted documents, live History, pending operations, unresolved commits or delivery obligations. A reference counter or filesystem scan alone is insufficient.
- The approved E6 contract's cleanup/Deleted lifecycle does not authorize force deletion of active/in-flight assets. Expiry and cleanup must re-check eligibility at execution time; crash during delete/restore must be recoverable and idempotent.
- No numeric grace period, retry schedule, retention interval, journal technology or recovery UX is invented in this audit. Those remain governed by the accepted contract and any explicit later owner decision.

### 4. Source and evidence assessment

**Accepted architecture/evidence-plan sources:**
- G3 Round 37 decision 7: E6 finalizes only after confirmed Commit; compensation is allowed only after definitive proof of no Commit; staged assets remain retained during COMMIT_INDETERMINATE; cleanup is forbidden while any document, History entry, pending operation or delivery obligation may reference the asset.
- G3 Round 45 approves Bundle C C1–C6, including recoverable stage/finalize/compensate/GC boundaries. G3 Rounds 51–52 require fault injection at each transition and proof of same-Operation-ID recovery, preservation of old/new resources during indeterminate outcomes and conservative cleanup.
- E6 accepted contract §5 requires promotion through atomic rename where available or a recoverable staged protocol, transactional metadata/reference creation, preservation of prior valid data, metadata rollback and safe temporary cleanup. It explicitly says AtomicFile alone does not make a multi-file operation plus database transaction atomic.
- E6 accepted contract §§6–8 require reference-protected deletion, no purge during active references or in-progress/unresolved recovery, idempotent startup/foreground cleanup checks, crash-safe delete/restore, database/filesystem bidirectional reconciliation, explicit missing/corrupt/dangling states, and quarantine/reporting rather than automatic deletion of unexplained orphan files.
- PERS-PLAN-03 requires restore to validate and stage first, leave the pre-existing document usable on failure, and inject failures across read/decode/validation/staging/promotion/DB commit/finalization. The cross-resource recovery mechanism and compensation remain OPEN.

**Bounded production source findings:**
- `lib/data/exam_database.dart` exposes basic SQLite CRUD; `save()` performs `db.insert('exams', ..., ConflictAlgorithm.replace)`. The inspected class has no durable operation ledger, authoritative outcome lookup, asset catalog/reference tables, compensation journal, or database/filesystem reconciliation.
- `lib/data/backup_service.dart` writes decoded backup assets directly into final image/PDF/branding directories using `writeAsBytes(..., flush: true)` and then saves documents sequentially. There is no per-operation staging namespace, journal, rollback of already-written assets, or compensation after a later document save failure in the inspected path. The sequence can therefore leave files written without the corresponding saved document; this is a static control-flow risk, not a reproduced runtime failure.
- `lib/data/legacy_import_service.dart` writes a temporary legacy database file and deletes that temporary DB in `finally`, but the imported documents are saved one by one through `ExamDatabase.save()`. The inspected route has no shared Operation ID, Core admission, asset ownership journal or cross-store compensation. This is a producer bypass gap, not proof that all legacy data operations fail.
- The E6 accepted contract and source audit of C1/C2 establish that production AssetId catalog, normalized references and managed staging/finalization are not evidenced. Consequently, no production recovery mechanism can currently be shown to identify and safely compensate only the resources belonging to a failed operation.
- No tests were authored or executed, no CI/build/device work was performed, and no runtime crash or low-storage behavior was simulated.

### 5. Minimum future acceptance evidence required for PASS

1. Demonstrate authoritative operation outcome lookup and completeness by Operation ID across process restart, including COMMITTED, definitive NOT_COMMITTED, REVISION_CONFLICT and COMMIT_INDETERMINATE; prove absence of a row is not misclassified without completeness evidence.
2. For definitive NOT_COMMITTED, prove compensation is scoped to the exact operation's staged assets and provisional metadata/reference delta; preserve all pre-existing, shared and otherwise reachable assets.
3. For COMMIT_INDETERMINATE, inject process death/timeouts around the commit boundary and prove no compensation, purge or blind retry occurs until authoritative reconciliation resolves the outcome.
4. For confirmed COMMITTED with interrupted finalization, restart and resume the same Operation ID idempotently without repeating document Commit or losing accepted bytes.
5. Inject interruption/low storage at every staging, promotion, metadata, commit, finalization, compensation and cleanup boundary; prove the previous valid dataset remains usable and recovery converges.
6. Prove database/filesystem reconciliation in both directions: referenced asset with missing/corrupt bytes, valid bytes with no catalog record, dangling AssetId/reference, hash mismatch and inconsistent metadata.
7. Prove unexplained orphan files are quarantined and diagnosed, not automatically deleted; prove referenced, in-flight and unresolved-operation resources cannot be purged.
8. Prove cleanup re-checks reachability/eligibility immediately before destructive action and remains idempotent under repeated invocation and concurrent restore/reference changes.
9. Prove metadata/reference rollback and file cleanup cannot remove an asset shared by another document or an asset needed by live History, pending operation or delivery.
10. Trace all producers/import/restore/delete routes through the same governed lifecycle; prove no direct save or filesystem path bypass can evade operation ownership and compensation.
11. Preserve separate evidence for C2 finalization and C4 retention: C3 proves failure recovery/compensation; it does not redefine commit order or long-term History retention.

These are future implementation and acceptance obligations. No tests were authored or executed in this audit round.

### 6. Gate verdict and progress

**C4-C3 = PARTIAL / NOT PASSED.** Recovery and compensation policy is sufficiently explicit: definitive non-commit is the only basis for compensation; COMMIT_INDETERMINATE retains all potentially reachable resources; confirmed Commit resumes finalization without repeating document mutation; database/filesystem inconsistencies are explicit integrity states; unexplained orphans are quarantined rather than automatically deleted. However, inspected production paths lack an authoritative operation ledger/reconciliation, AssetId catalog/reference graph, operation-scoped compensation journal, staging/recovery protocol and bidirectional filesystem/database repair/quarantine mechanism. The current backup restore writes files directly to final directories and then saves documents sequentially, while legacy import saves documents directly through basic CRUD.

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 3/4 reviewed; C1, C2 and C3 PARTIAL; C4 pending.
- Group D: 0/4 reviewed.
- Overall: **11/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**: eight of nine closure conditions PASS; condition 4 remains BLOCKED.
- No previous gate is reopened. No requirement is promoted to Present/Verified.

**Next bounded gate:** C4-C4 — Reference & History Retention. Audit reachability protection for assets referenced by accepted documents, live session History, pending operations and delivery obligations; verify safe release/expiry boundaries and ensure cleanup cannot purge any still-reachable asset. Do not reopen C1–C3 policy or begin implementation.

### 7. Execution boundary

Audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** G3 Rounds 27, 37, 45, 51–52; E6 accepted contract §§5–8 (main); Four Shared Systems Matrix PERS-PLAN-03; Shared System Engine Integration Edge Ledger CORE-E6, CH-E6 and PERS-E6; `lib/data/exam_database.dart`; `lib/data/backup_service.dart`; `lib/data/legacy_import_service.dart`; `lib/models/exam_document.dart`.


## G6 — Round 10: C4-C4 Reference & History Retention audit (2026-12-02)

**Gate:** C4-C4 — Reference & History Retention  
**Disposition:** **PARTIAL — NOT PASSED**  
**Progress:** 12/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Controlling retention policy

The controlling sources are Project Owner-approved G3 Round 37 decision 7, Bundle C C1–C6 approved in G3 Round 45, G3 Rounds 49–52 delivery/History and evidence decisions, the Four Shared Systems Matrix CH-PLAN-02 / PERS-PLAN-03, the Shared System Engine Integration Edge Ledger CORE-E6 / CH-E6 / PERS-E6 and its G3 Round 51 reachability fixtures, and E6 accepted contract §§6–8 on `main`. These define policy and required proof, not production conformance.

An asset is protected from purge while it is reachable from any of the following:
- Any accepted document or semantic consumer relation, including multiple documents/questions sharing one AssetId.
- Any live per-open-document-session Undo/Redo entry that may restore the old or new asset bytes after replace/delete.
- Any pending operation, staged/finalization/compensation state, unresolved commit or recovery journal.
- Any pending Request Result / History delivery obligation or other delivery state that can still require the asset or its canonical reference.
- Any backup/export/restore operation using a consistent snapshot or still reading the asset.

**History lifetime distinction:** the approved CH-PLAN-02 policy is in-memory History per open document session. Save preserves the current session stack; closing the document discards it; reopening starts with an empty stack; process restart does not restore the prior Undo/Redo stack. This does not erase independent durable delivery obligations: pending History Publication and its acknowledgements/cursor must still reconcile after restart, and protected asset reachability cannot be released merely because the UI session closed if an outstanding operation/delivery still depends on it.

**E6 deletion/retention policy:** in-app deletion is logical deletion to E6 Deleted/trash with `deletedAt` and `purgeAfter`; retention is 30 calendar days from deletion timestamp, with expiry stored as an explicit UTC instant. During retention, restore revalidates byte existence/integrity. Manual permanent deletion requires destructive confirmation, but cannot override active references or unresolved/in-flight protection. After expiry, purge occurs on the first successful cleanup opportunity, not at a promised exact background time. Cleanup re-checks expiry and eligibility immediately before deletion. Never purge active-referenced assets, assets involved in import/export/backup/restore, or assets covered by unresolved recovery journals. Unexplained filesystem orphans are quarantined/reported rather than automatically deleted.

### 2. Reachability and release matrix

| Reachability source / transition | Required retention and release rule | Current evidence disposition |
|---|---|---|
| Accepted document or another consumer relation | Keep exact AssetId and bytes while any canonical relation exists. Removing one relation must not release a shared asset while another relation remains. | Accepted policy and integration edge; production AssetId catalog, normalized relation graph and FK enforcement are absent in inspected schema/model. |
| Replace/delete while live Undo/Redo can restore old/new state | Preserve both old and new exact bytes for the full reachable History lifetime. Cleanup is allowed only after all relevant History reachability is ended and all other protections are clear. | Edge ledger explicitly defines this fixture; production Command & History/Undo/Redo and E6 retention integration are absent. |
| Save within an open session | Saving does not discard the live session History stack or its asset reachability. | Session-lifetime policy approved; no production session History or asset pin/reference mechanism found. |
| Close document session | Discard that session's in-memory Undo/Redo stack; this releases only the protection contributed by that stack, not document references, pending operations, unresolved commits or delivery obligations. | Owner policy approved; no production close/release coordinator or durable reachability accounting found. |
| Reopen or process restart | Start a new empty Undo/Redo session; independently reconcile pending operations, History Publication, acknowledgements and cursor before enabling a new editable session. Preserve any asset dependencies of unresolved work. | Restart policy approved in G3 Rounds 41–50; no production delivery/reconciliation or session recovery module evidenced. |
| Pending History Publication / delivery | Retain referenced resources until the durable delivery/acceptance state proves that the obligation no longer needs them; do not infer release from UI session closure or a local cursor alone. | Delivery semantics and reachability requirement accepted; durable outbox/inbox/ack/cursor and asset-obligation linkage absent in inspected production paths. |
| Pending operation, COMMIT_INDETERMINATE or recovery journal | Retain all potentially reachable old/new/staged resources until authoritative Operation ID reconciliation and safe release. | Policy explicit in G3 and C3; no operation ledger or recovery journal in inspected production persistence. |
| User moves an eligible asset to Deleted | Logical deletion only after active canonical references are removed; record deletion timestamp and expiry. Keep restorable bytes through retention and any independent reachability protection. | E6 contract defines Deleted lifecycle and 30-day retention; production lifecycle metadata/catalog/trash mechanism absent. |
| Expiry/manual permanent deletion | Purge only after expiry or confirmed manual action AND a fresh check that no document, History, pending operation, delivery, recovery, or in-flight transfer can reach the asset. A protected item is deferred/quarantined, never force-deleted. | Contract specifies expiry/recheck and no-purge conditions; no production cleanup worker or reachability query is evidenced. |
| Backup/export/restore snapshot | Pin or otherwise protect all bytes required by the consistent snapshot until the operation completes or safely aborts; cleanup cannot invalidate an active snapshot. | Contract requires consistent snapshot/coordinated quiescent point; production backup code reads path-based files but no pinning/coordination protocol is evidenced. |

### 3. Authority and release proof

- **E6** owns canonical AssetId identity, bytes, normalized reference accounting, Deleted lifecycle, retention metadata and cleanup execution.
- **Each consuming engine E1–E7** owns the semantic relation and inverse/replay meaning; it must report relation deltas so E6 can preserve exact resource reachability.
- **Command & History** owns live-session History reachability and must coordinate retain/release with E6. It cannot discard old bytes while an Undo/Redo entry can still restore them. Closing a session releases only that session's stack.
- **Persistence** owns durable document relations, Operation ID outcomes and delivery obligations. E6 must not infer release from UI state or a filesystem scan; pending delivery/operation/recovery state is part of the protection decision.
- **Document Core** ensures candidate reference closure at admission; it does not own byte retention or purge.
- A reference counter alone is insufficient if it omits History, pending operations, delivery obligations or backup/restore snapshots. A filesystem scan alone is also insufficient.
- The release decision must be revalidated immediately before destructive deletion, including concurrent reference additions, restore, Undo/Redo, backup and delivery state changes. Repeated cleanup must be idempotent.
- The 30-calendar-day trash retention clock does not override a live reference or unresolved-operation hold. Once expiry has passed, a protected asset remains retained until it becomes eligible; purge then occurs at the first successful cleanup opportunity. No exact WorkManager execution time is promised.
- No additional numeric grace period, permanent retention duration, or post-delivery history archive policy is invented here. The approved session History lifetime and durable delivery rules control; any broader archive semantics require an explicit owner decision.

### 4. Source and evidence assessment

**Accepted architecture/evidence-plan sources:**
- E6 accepted contract §6: in-app delete is logical; `deletedAt` / `purgeAfter`; 30 calendar days; restore revalidates bytes/integrity; manual permanent delete requires confirmation; expiry purge occurs at the first successful cleanup opportunity; WorkManager plus foreground/startup checks re-evaluate expiry; never purge active references, in-progress import/export/backup/restore or unresolved recovery journal entries.
- E6 accepted contract §8: database is authoritative for logical identity/references; filesystem is authoritative for byte existence; reconcile both directions; unexplained orphan files are quarantined and diagnosed, not automatically deleted; missing/corrupt/dangling states are explicit.
- E6 accepted contract acceptance cases 4–6 and 13–14 require multi-document shared references, blocking deletion while references remain, 30-day expiry/restore behavior, concurrency between reference removal/trash/backup/restore, and repeated idempotent cleanup that never deletes referenced or in-flight assets.
- CH-PLAN-02 and the owner-approved G3 decision synchronize per-open-session History: save preserves stack, close discards it, reopen starts empty, and restart does not restore prior Undo/Redo. G3 Rounds 41–50 independently require durable History Publication obligations, acknowledgements and cursor reconciliation across restart.
- Integration Edge Ledger G3 Round 44 defines E6 ownership of stable AssetId/bytes/reference records/retention/cleanup; consumers own semantic relation/inverse; Command & History coordinates; Core validates graph closure. It explicitly forbids purge while any accepted document, History entry, pending operation, unresolved commit or delivery can reference the AssetId.
- Integration Edge Ledger G3 Round 51's `History reachability → E6 cleanup` fixture requires old/new bytes to remain available throughout reachable History and pending work; no premature purge and no permanent orphan after all protecting references end. Integrated fixtures require E6 replacement/deletion while old and new assets remain reachable from Undo/Redo, then cleanup only after reachability ends.
- The evidence package is an approved proof plan, not executed evidence; it requires exact commit/source/test/environment, reproducible fixtures, canonical expected/actual state and logs/artifacts.

**Bounded production source findings:**
- `lib/data/exam_database.dart` contains the `exams` table and basic CRUD, with no production AssetId catalog, normalized reference graph, reference-count/reachability query, Deleted lifecycle metadata, purge expiry index, History relation, pending-delivery relation or cleanup coordination.
- `lib/models/exam_document.dart` stores asset paths in element `content` and a path-like `logoPath`; no stable AssetId semantic reference is evidenced in the inspected model.
- `lib/features/editor/exam_editor_page.dart` is identified by the integration ledger as local widget-state editing with direct `ExamDatabase.save()` calls; the production tree has no Command & History/Undo/Redo module or session-stack lifecycle to pin/release old/new asset bytes.
- `lib/data/backup_service.dart` reads asset files by path into Base64 during backup and restores them directly into final directories before sequential document saves. No snapshot pin, coordinated quiescent point, durable reference snapshot or cleanup barrier is evidenced.
- `lib/data/legacy_import_service.dart` imports documents one by one through direct `ExamDatabase.save()` and has no shared operation/history/reference lifecycle integration.
- The shared edge ledger explicitly records History reachability and E6 cleanup as a required edge/fixture, while its source baseline records stable AssetId/reference accounting and production Command & History as absent/PoC-only. Thus policy and fixtures exist, but production enforcement does not.
- This is bounded static source review only. No tests were authored or executed; no runtime delete/undo/restart/expiry/concurrency behavior was simulated.

### 5. Minimum future acceptance evidence required for PASS

1. Demonstrate canonical normalized reference accounting for shared assets across documents/questions and prove removing one relation never releases bytes still referenced elsewhere.
2. Execute replace/delete with old and new assets referenced by live Undo/Redo; prove both exact byte sequences remain available for inverse/replay and no cleanup can purge either prematurely.
3. Prove save preserves live-session History reachability; close discards only that session's stack; reopen/restart creates an empty stack without releasing assets still protected by durable documents, pending operations or deliveries.
4. Prove pending History Publication and Request Result/other delivery obligations retain any required assets until durable acceptance/acknowledgement and authoritative release; crash/restart and lost ACK must not cause early release.
5. Prove Operation ID, COMMIT_INDETERMINATE and recovery-journal holds protect all potentially reachable old/new/staged resources until reconciliation.
6. Prove trash semantics: block logical deletion while canonical references remain; record `deletedAt`/UTC `purgeAfter`; restore validates exact bytes/hash; manual permanent delete cannot bypass reference/in-flight/recovery protections.
7. Prove exact 30-calendar-day expiry calculation, UTC persistence, timezone/clock changes and delayed WorkManager behavior; after expiry, purge only on a successful cleanup opportunity and only after a fresh eligibility check.
8. Race reference add/remove, Undo/Redo, session close, pending delivery, backup/export/restore and cleanup; prove no TOCTOU early purge, reference underflow or loss of snapshot bytes.
9. Prove unexplained orphans are quarantined/reported; prove repeated cleanup is idempotent and does not delete active, shared, in-flight or unresolved resources.
10. Trace every producer, importer, restore, delete, replace and cleanup path through the same AssetId/reference/History lifecycle; prove no raw path or direct-save bypass.
11. Preserve exact provenance for each test: commit SHA, source/test path, environment, fixture, canonical expected/actual state, logs/artifacts and explicit pass/fail.

These are future implementation and acceptance obligations. No tests were authored or executed in this audit round.

### 6. Gate verdict and progress

**C4-C4 = PARTIAL / NOT PASSED.** The retention policy is substantially specified: per-document-session History reachability, close/reopen/restart lifetime, durable pending delivery protection, E6 logical Deleted/trash lifecycle, 30-calendar-day retention, reference/in-flight/recovery holds, fresh expiry checks, and conservative orphan quarantine are all defined. However, the inspected production implementation has no AssetId catalog or normalized reference graph, no production Command & History session stack/Undo/Redo, no link between History/delivery obligations and E6 asset reachability, no Deleted lifecycle metadata, and no cleanup/purge coordinator. The current path-based model and direct save/import/backup flows cannot demonstrate safe retention or release.

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 4/4 reviewed; C1–C4 PARTIAL.
- Group D: 0/4 reviewed.
- Overall: **12/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**: eight of nine closure conditions PASS; condition 4 remains BLOCKED.
- No previous gate is reopened. No requirement is promoted to Present/Verified.

**Next bounded gate:** C4-D1 — Semantic Inverse. Audit E1–E7 canonical before/after representations, inverse ownership, stable identity restoration and exact Undo restoration requirements. Keep replay, derived-state recomputation, compound atomicity/cursor and implementation in their separate later gates. Do not reopen Group C policy or begin implementation.

### 7. Execution boundary

Audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.

**Traceability:** G3 Rounds 37, 41–52; CH-PLAN-02; E6 accepted contract §§6–8 and acceptance cases 4–6, 13–14 (main); Four Shared Systems Matrix PERS-PLAN-03; Shared System Engine Integration Edge Ledger G3 Rounds 44 and 51, CORE-E6/CH-E6/PERS-E6; `lib/data/exam_database.dart`; `lib/models/exam_document.dart`; `lib/features/editor/exam_editor_page.dart`; `lib/data/backup_service.dart`; `lib/data/legacy_import_service.dart`.


## G6 Round 11 — C4-D1 Semantic Inverse audit (2026-12-02)

**C4-D1 — Semantic Inverse: PARTIAL / NOT PASSED.** This round reviewed the canonical before/after meaning and inverse ownership for E1–E7 against the project-owner-approved inverse/replay declarations in the G3 evidence worksheet, then compared those requirements with the authoritative production-code baseline `ca6cf736925e4960113492889c98c0a2c6743a3f`. The declarations establish a sufficiently clear semantic target for planning, but the inspected production model/editor does not implement or preserve the required domain-aware inverse data.

### 1. Accepted semantic inverse ownership and required restoration

- **E1 Page & Canvas:** restore accepted page-space geometry and persisted lock state while retaining each element identity. Group/multi-element transforms are all-or-nothing; alignment restores final geometry, not a persistent constraint. E1 does not rewrite hosted E2–E7 semantic payloads.
- **E2 Text:** restore exact canonical text/source ranges, formatting, paragraph/run identities and split/merge relationships. Restore logical caret/selection context; never use screen coordinates or guessed offsets as identity. Paste, committed IME, range formatting and split/merge follow approved user-intent grouping.
- **E3 Mathematics & Matrix:** restore accepted AST/typed-expression structure and matrix dimensions, cell values, ordering and stable cell/node identities. Computation/preview is not a source mutation; accepted application is the reversible operation.
- **E4 Geometry:** restore constructions, constraints, dependencies, transformations, measurements and group/layer relationships. Preserve construction identities and intended solution branch; do not replace semantic graph restoration with visible-position restoration.
- **E5 Chemistry:** restore formula/equation source, component identities and relationships, plus teacher-intent decisions about warnings/intentional errors. Accepted balance/correction is restored as accepted; Undo/Redo must not rerun balancing or silently rewrite teacher content.
- **E6 Assets:** **not the semantic inverse owner.** E6 preserves stable AssetIds, exact bytes and reference availability so the owning content engine can restore its relation. Attach/detach/replace history must retain old and new resources while reachable; physical cleanup is not semantic Undo.
- **E7 Exam & Question:** restore stable QuestionId, hierarchy/parts, exact logical order, content, marks and image/asset relationships. Move preserves identity; copy/duplicate creates independent identity; derived numbering/totals are recalculated by their owners.

**Shared-system boundary:** engine-owned semantic inverse is supplied by E1–E5/E7; E6 supplies asset identity/availability and retention safeguards; Command & History records and coordinates the inverse without inventing domain meaning; Document Core admits the complete inverse candidate; Persistence commits the exact admitted candidate. A database rollback, filesystem compensation or History cursor change is not a substitute for semantic inverse.

### 2. Production-source evidence at the pinned baseline

| Evidence ID | Source and inspected range | Finding | Limitation |
|---|---|---|---|
| CH-D1-E01 | `lib/models/exam_document.dart` lines 1–45, blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be` | Document stores pages/settings and serializes the current envelope; no inverse/history representation is present in the model. | Model inspection does not prove every possible runtime path. |
| CH-D1-E02 | `lib/models/exam_document.dart` lines 200–278, same blob | `ExamPage` has dimensions/import flag/elements but no page identity; `ExamElement` has a generic ID/type/geometry/content and basic formatting/group-segment fields, but no engine-specific typed inverse payload or before/after record. | Existing IDs are not proof of identity-safe restoration. |
| CH-D1-E03 | `lib/features/editor/exam_editor_page.dart` lines 421–445, blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | `_setElements` replaces the current page's element list through widget state and queues direct save; new elements receive IDs, but no prior state is captured for inverse. | Bounded to this editor path. |
| CH-D1-E04 | `lib/features/editor/exam_editor_page.dart` lines 832–950, same blob | Question edit rebuilds logical question groups and page segments, then replaces `_pages` and saves. The inspected path has no semantic inverse record preserving the prior full question/segment graph. | Reflow behavior is observed; no runtime execution was performed. |
| CH-D1-E05 | `lib/features/editor/exam_editor_page.dart` lines 995–1030, same blob | Page deletion removes the page by list index and saves; the inspected model exposes no page ID or page-level inverse snapshot. | Does not establish behavior of uninspected routes. |
| CH-D1-E06 | `lib/features/editor/exam_tools_page.dart` lines 200–230, blob `3e56fffaa25c04dedee59df732564ee8d45ac073` | Geometry-tool shapes are mutated in local widget state; the inspected shape operations do not provide a stable semantic construction/constraint graph inverse. | This tool surface is not evidence of the full future E4 engine. |
| CH-D1-E07 | Bounded scan of `lib/features/editor/exam_editor_page.dart` and `lib/features/editor/exam_tools_page.dart` | The inspected mutation paths use local `setState`, list replacement/removal and direct save; no Command/History/Undo/Redo or domain inverse mechanism is evidenced in these paths. | Absence is bounded to the inspected files/ranges and pinned baseline, not a claim about uninspected code. |

### 3. D1 adjudication

1. The project-owner-approved E1–E7 inverse declarations define the required semantic outcomes and ownership boundaries. They are design decisions, not engine-owner attestations or implementation proof.
2. The production model has some element/group identifiers, but no page identity in the inspected `ExamPage`, no first-class typed payloads for E2–E5/E7, and no before-state/inverse representation. A generic element snapshot alone would not express graph, AST, text-anchor, chemical-intent or question/asset semantics.
3. Existing editor flows demonstrate mutation and save, not semantic restoration. Rebuilding a question's visual segments or deleting a page does not provide a recoverable inverse unless the exact prior canonical state and relationships are retained.
4. E6's duty is resource retention and resolvability; E6 must not be assigned the semantic meaning of restoring the consumer's content relation.
5. Cross-engine operations require each participating engine's inverse contribution to be composed into one logical operation, but the composition/atomicity mechanics belong to later D gates and the shared-system integration gates. They are not frozen here.

**D1 verdict: PARTIAL / NOT PASSED.** Semantic requirements and ownership are sufficiently explicit for planning, but no production semantic inverse mechanism is evidenced. The remaining gap is not a missing product decision to invent in this round; it is the absence of engine-owned inverse payload/behavior and the shared integration needed to apply it safely.

### 4. Minimum future evidence required for D1 PASS

- For each in-scope E1–E5/E7 operation family, show that the engine can describe the exact accepted before-state and restore it without losing canonical source, relationships or owner-issued identities.
- Demonstrate inverse of edit, insert, delete, replace, reorder and structural operations using representative domain fixtures; include text ranges/anchors, AST topology, matrix cells, geometry constraints/branches, chemistry intent, and question hierarchy/order/marks.
- Demonstrate E6 byte/AssetId availability for any inverse that restores an asset relation; prove the consumer engine, not E6, owns the semantic relation change.
- Prove that inverse construction does not mutate the accepted source before Core admission, and that a rejected/blocked inverse candidate leaves the accepted document unchanged.
- Record exact source revision, operation, fixture, expected canonical before-state, restored state, identity/reference assertions and evidence method. Executed tests are later verification evidence; none were run in this audit.

### 5. Progress and next gate

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 4/4 reviewed; all PARTIAL.
- Group D: 1/4 reviewed; D1 PARTIAL.
- Overall: **13/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**; condition 4 remains BLOCKED. No CS01 requirement is promoted to Present/Verified.
- **Next:** C4-D2 — Replay Determinism. Review deterministic reapplication of the same accepted operation, distinct from semantic restoration. Do not broaden D1 into recomputation, cross-engine atomicity or cursor/publication behavior.

**Execution boundary:** audit/documentation only. No code, schema, API, contract freeze, tests, CI, build, APK, device, PDF or print work. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.


## G6 Round 12 — C4-D2 Replay Determinism audit (2026-12-02)

**C4-D2 — Replay Determinism: PARTIAL / NOT PASSED.** This round reviewed the requirement that Redo reapply the same accepted logical operation to the same canonical targets and reproduce its accepted semantic outcome, then compared the approved E1–E7 project-owner declarations and shared operation-identity rules with the pinned production baseline `ca6cf736925e4960113492889c98c0a2c6743a3f`.

### 1. D2 scope and separation

D2 evaluates deterministic reapplication of an already accepted operation. It does not re-audit D1's inverse construction, define derived-state recomputation algorithms, settle compound-operation atomicity, or authorize History cursor/publication movement. Those concerns remain in their respective gates.

A deterministic replay must not:
- regenerate IDs for entities that the accepted operation already created or restored;
- recalculate a new semantic result where the original accepted result must be replayed;
- reinterpret the operation against a different target, ordering or base state;
- depend on current pointer deltas, wall-clock timing, incidental collection order, random generation, mutable external solver behavior or unavailable resources;
- report success or advance shared History before Core admission and confirmed Persistence outcome.

The accepted shared identity rules distinguish Operation ID (logical operation), Candidate ID (immutable admission attempt), canonical content fingerprint and DocumentRevision. Eligible retries of the same unchanged operation retain their Operation ID/Candidate ID only under the approved rules; a changed candidate/base revision requires fresh identities and admission. COMMIT_INDETERMINATE must be reconciled before retry; blind replay/Commit is prohibited.

### 2. Approved engine-specific deterministic replay requirements

| Engine | Deterministic replay target | Known unresolved detail / boundary |
|---|---|---|
| **E1 — Page & Canvas** | Reapply the recorded accepted target geometry, ordering and canonical lock attributes to the same element IDs. Prefer accepted target state over reapplying pointer deltas. Group transforms validate and apply to the same full member set; no partial transform or target substitution. | Page-coordinate unit/origin decisions remain open; hosted-engine sizing constraints and page-flow consequences must be honored without rewriting peer semantics. |
| **E2 — Text** | Reapply the same accepted text/source operation using stable paragraph/run references. Split retains the original paragraph ID and reuses the same new ID on Redo; merge restores/replays the same two identities. Caret/selection context follows logical references, not screen coordinates. | Exact typing coalescing interval/boundaries remain a detailed-design item. Stale anchors reject the whole operation; no guessed re-anchoring. Font fallback must not mutate canonical text; exact fallback catalog and metric tolerances remain open. |
| **E3 — Mathematics & Matrix** | Reapply the accepted AST/typed-expression structure and same node/cell identities. Matrix dimensions, values, cell ordering and identities must reproduce the accepted target; unaccepted computation/preview is not replayed. | Numeric precision/tolerance, exact AST identity granularity, solver determinism/version pinning and draft-composition history boundaries remain open. Matrix inversion as a mathematical function is not document Redo. |
| **E4 — Geometry** | Reapply the same constructions, constraints, dependencies, transformations, measurements, groups/layers and intended solution branch. Preserve construction identities; reject rather than silently select a different valid branch or partially apply stale dependencies. | Numerical tolerances and deterministic solver/recomputation policy remain open. Recomputed dependent geometry is derived state and is not a license to alter the accepted source graph. |
| **E5 — Chemistry** | Reapply accepted formula/equation components, identities, reactant/product membership, coefficients, direction and teacher-intent decisions exactly. Redo of teacher-approved balancing restores accepted coefficients; it must not run the balancer again to generate a potentially different answer. Preview/suggestion remains outside history until accepted. | The deterministic implementation/revalidation mechanics and exact compound grouping boundaries remain open. Post-replay diagnostics may refresh but cannot rewrite accepted source or teacher intent. |
| **E6 — Assets** | Reapply the same stable AssetId/reference relation and resolve the same retained bytes/derived resource. Redo must not re-import bytes or mint a replacement identity. | E6 is not the semantic owner of the consumer operation. Reference accounting, derived-variant invalidation and cross-store failure/recovery remain open; asset byte availability is governed by C4-C4. |
| **E7 — Exam & Question** | Reapply the same QuestionId, hierarchy/parts, accepted logical order, marks and image relations. Move preserves identity; copy/duplicate reuses the same identities created by the original accepted copy operation on Redo, not newly minted substitutes. | Stable order-key/identity mechanics and exact interaction with Page Flow fragments remain open. Numbering, totals and pagination are derived recomputations (not D2's semantic replay payload). |

### 3. Production-source evidence at the pinned baseline

| Evidence ID | Source and inspected range | Finding | Limitation |
|---|---|---|---|
| CH-D2-E01 | `lib/models/exam_document.dart` lines 1–45 and 200–278; blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be` | Serialization persists ordered page/element arrays and generic fields; no canonical operation record, replay payload, page identity or deterministic replay metadata is represented in this model. | Model inspection is bounded; it is not a runtime replay test. |
| CH-D2-E02 | `lib/features/editor/exam_editor_page.dart` lines 793–831; blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | `_buildQuestionSegments` generates `_uuid.v4()` for a segment ID each time it builds a segment. A fresh layout rebuild therefore does not itself preserve the identity from a previously accepted result. | This is layout/editor code, not an implemented Redo path; it demonstrates why recomputation cannot stand in for recorded replay. |
| CH-D2-E03 | `lib/features/editor/exam_editor_page.dart` lines 832–950, same blob | Question editing sorts logical questions by current page/vertical position, rebuilds question segments and assigns newly generated segment IDs. No accepted operation payload or deterministic Redo target is captured in the inspected path. | No runtime nondeterminism was measured; finding is about absent replay evidence and identity reuse. |
| CH-D2-E04 | `lib/features/editor/exam_editor_page.dart` lines 421–445 and 995–1030, same blob | Element replacement and page deletion use local state/list operations followed by direct save; no shared replay dispatcher or operation identity is present in these paths. | Bounded to inspected mutation paths. |
| CH-D2-E05 | `lib/features/editor/exam_tools_page.dart` lines 130–225; blob `3e56fffaa25c04dedee59df732564ee8d45ac073` | Matrix output serializes row/column counts and ordered cell text; chemistry output is assembled from current component fields; geometry shapes mutate local state. No stable AST/cell/construction identity or replay record is evidenced in the inspected tool path. | These are editor/tool surfaces, not proof of the full future E3/E4/E5 engines. |
| CH-D2-E06 | G3 inverse/replay worksheet §G3 Round 21 | Bounded scan of 21 Dart test sources found no source referring to Undo, Redo, History or replay; the only `inverse` references are E1 page/viewport coordinate-transform tests, not document-state replay. | Test sources were inspected in that earlier audit, not executed; scope is limited to the recorded 21-file inventory. |
| CH-D2-E07 | `lib/features/editor/exam_editor_page.dart`, `lib/features/editor/exam_tools_page.dart`, `lib/models/exam_document.dart` bounded inspection | The inspected production surfaces contain local editor state, generated IDs, serialization and direct saves, but no Command & History replay engine or deterministic replay mechanism. | Bounded static source review at the pinned baseline; no runtime behavior is claimed. |

### 4. D2 adjudication

1. Project-owner-approved declarations provide meaningful replay targets for all seven engines. E1 explicitly prefers recorded accepted target geometry/order/attributes over accumulating pointer deltas; E2 preserves stable split/merge identities and logical caret context; E3 preserves AST/matrix identity; E4 preserves intended geometric branch; E5 restores accepted coefficients rather than rerunning balancing; E6 reuses AssetId and retained bytes; E7 reuses the original question/part/asset relations and logical order.
2. These are design approvals, not executable engine-owner attestations or production evidence. The worksheet itself leaves important determinism parameters open, including E2 typing coalescing boundaries, E3 precision/solver version pinning, E4 numerical tolerances/solver policy, and some E5/E6/E7 identity and cross-boundary mechanics.
3. The inspected production model and editor do not contain a canonical operation/replay representation or shared replay dispatcher. In particular, rebuilding question segments generates fresh UUIDs; sorting by current y-position and recomputing a layout is not equivalent to replaying the same accepted operation.
4. Ordered JSON arrays preserve their current serialization order, but do not by themselves establish a stable semantic order key, deterministic target resolution, or replay identity contract.
5. No runtime replay was available to compare canonical fingerprints across repeated Undo/Redo cycles. The earlier bounded test-source audit found no Undo/Redo/History/replay test source in its 21-file inventory; no tests were executed in this round.

**D2 verdict: PARTIAL / NOT PASSED.** Deterministic replay outcomes are directionally specified, but production replay is absent and several engine-specific determinism parameters remain unresolved. D2 does not pass on the strength of project-owner design approval alone.

### 5. Minimum future evidence required for D2 PASS

- For each E1–E5/E7 operation family, record the accepted canonical target and prove Redo reapplies it to the same identities, relationships and logical order without regenerating IDs or deriving a new semantic outcome.
- Prove E3 solver/version/precision inputs and E4 solver/tolerance/branch behavior are deterministic or that the accepted canonical result is replayed without re-solving semantic choices.
- Prove E2 stable anchors and split/merge IDs, and settle typing coalescing boundaries; prove font/render fallback never mutates canonical source.
- Prove E5 Redo restores teacher-approved coefficients and intent without rerunning balancing; diagnostics refresh must not mutate source.
- Prove E6 resolves the same AssetId and exact retained bytes/variant; prove E7 restores the same question/part identities and order after move/copy/duplicate.
- Repeat Undo/Redo cycles on the same fixtures and compare canonical content fingerprints, identities, relationship graphs, operation outcome and expected derived-state boundaries. Include stale target, missing reference, changed base revision, rejected candidate and COMMIT_INDETERMINATE cases; prove no partial mutation and no blind retry.
- Capture exact commit SHA, source/test paths, fixture, accepted operation/candidate IDs, expected/actual canonical state, identity/reference assertions and logs. These are future acceptance obligations; no tests were authored or executed in this audit.

### 6. Progress and next gate

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 4/4 reviewed; all PARTIAL.
- Group D: 2/4 reviewed; D1 and D2 PARTIAL.
- Overall: **14/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**; condition 4 remains BLOCKED. No requirement is promoted to Present/Verified.
- **Next:** C4-D3 — Derived-State Recompute. Audit how accepted Undo/Redo outcomes refresh derived layout, numbering, totals, measurements, diagnostics and dependency results without mutating canonical source. Keep compound atomicity/cursor/publication in their later gate.

**Execution boundary:** audit/documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.


## G6 Round 13 — C4-D3 Derived-State Recompute audit (2026-12-02)

**C4-D3 — Derived-State Recompute: PARTIAL / NOT PASSED.** This round audited what must be recalculated after an accepted Undo/Redo outcome, which source remains canonical, and whether the pinned production baseline evidences a coherent post-replay recomputation pipeline. No runtime or test execution was performed.

### 1. Canonical-source boundary and derived-state taxonomy

Derived state is a deterministic consequence of the accepted canonical source plus declared inputs. It may be cached for performance, but a cache is never an authority and must be safely invalidatable/rebuildable. Undo/Redo restores or reapplies canonical semantic state first; recomputation follows from that state. It must not silently rewrite source, accepted teacher intent, stable identities, or relationships.

The project-owner-approved E1–E7 inverse/replay decisions recorded in the G3 worksheet provide the following derived-state direction. They are design approvals, not proof of implementation or engine-delegate runtime attestation:

| Engine / owner | Derived state to refresh after accepted inverse/replay | Canonical data that must remain unchanged by recomputation |
|---|---|---|
| **E1 — Page & Canvas** | Selected-set bounds as transient interaction state; affected hit-test/spatial-index entries, render invalidation and page-scene output; relevant Page Flow consequences are delegated to Page Flow. | Element identities, page-space geometry/order/lock state and hosted E2–E7 semantic content. Camera, zoom, guides and previews are transient, not document source. |
| **E2 — Text** | Bidi resolution, shaping, line metrics, wrapping, pagination inputs, selection geometry and render/layout caches from source and approved font/layout inputs. Preview/editor/PDF/print must use the same canonical text source; output checks remain separate. | Unicode text, diacritics, logical block/run/paragraph identities, formatting and logical anchors. Font fallback may affect rendering but cannot replace or normalize source. |
| **E3 — Mathematics & Matrix** | Validate grammar/AST and matrix shape, then recompute evaluation, measurements, layout and rendering in deterministic dependency order. | Accepted expression/AST topology, node identities, matrix dimensions, cell identities/order/values and accepted source transformations. Computed values are not written back unless a separate user-accepted source mutation occurs. |
| **E4 — Geometry** | Recompute dependency order, constraints/solver results, intersections, measurements, labels, bounds and vector rendering. Preserve branch/continuity identity. | Construction inputs, constraint/dependency graph, entity identities, parameters and intended solution branch. Derived measurements/results are not promoted to independent source values by replay. |
| **E5 — Chemistry** | Revalidate formulas/equations; refresh balancing/stoichiometric results, diagnostics, notation layout and dependent labels. | Accepted formula/equation source, component identities/relationships, coefficients already accepted by the teacher and teacher-intent decisions. Revalidation cannot silently balance or correct the source. |
| **E6 — Assets** | Regenerate or invalidate thumbnails/variants from verified originals; verify integrity and recompute authoritative reference reachability. | Original bytes, stable AssetId, original/derived relationships and reference obligations. A thumbnail/variant never silently replaces the original. |
| **E7 — Exam & Question** | Recompute visible numbering, question/part mark totals, hierarchy-derived presentation, text/image layout, logical page flow, pagination and overflow from canonical question structure and linked content. | QuestionId/PartId, logical order, question tree, content/marks and asset relations. Displayed ordinal, page fragment, coordinates and pagination are never canonical question identity/order. |

**Shared dependency rule:** recomputation follows the accepted canonical dependency graph and declared input versions. It must be deterministic for the same canonical source and same declared inputs. If a required dependency/input is missing, stale, invalid or unavailable, the derived result is marked unavailable/failed and surfaced; it must not be fabricated, silently substituted or used to partially mutate canonical source. Core admission and Persistence commit remain separate from derived refresh; derived rendering success cannot certify durable commit or move the History cursor.

### 2. Production-source evidence at the pinned baseline

Baseline: `ca6cf736925e4960113492889c98c0a2c6743a3f`. Findings below are bounded static inspection of the named files; they do not claim runtime replay behavior.

| Evidence ID | Source and inspected range | Finding | Limitation |
|---|---|---|---|
| CH-D3-E01 | `lib/features/editor/question_layout.dart` lines 1–63; blob `e99aa2f3d90f2556bcd69f4720fd48674fbdbf29` | Uses Flutter `TextPainter` to derive question text height and vertical-label height from source, font/style, width and text direction. This is a concrete derived measurement calculation. | No post-Undo/Redo invalidation/version contract or cross-output parity evidence. |
| CH-D3-E02 | `lib/features/editor/exam_editor_page.dart` lines 762–788 and 887–945; blob `f55f7d1c619ff615b962e69986304c176eeda1c8` | Question edit remeasures content, derives ordinal labels, calculates page placement/cursorY and rebuilds page element layout; rejected over-capacity layout returns before state replacement. | This is an edit/reflow route, not a post-replay derived-state pipeline. Segment IDs are regenerated by the builder (D2 finding); layout recomputation cannot serve as canonical replay. |
| CH-D3-E03 | `lib/features/editor/question_side_panels.dart` lines 65–215; blob `4e93b0e38e7b2c4551908800b5927d9cf81ab7f7` | Coalesces visual fragments into logical questions, derives cross-page question labels from logical group identity/order, and sorts groups by vertical position. | Logical ordering is inferred from current page/y position in this legacy model; this does not prove a stable canonical order/dependency graph or recomputation after Undo/Redo. |
| CH-D3-E04 | `lib/widgets/exam_grade_grid.dart` lines 1–240; blob `057fe8c511554326fb44ad7885405099eacad052` | Derives score-grid labels, numeric grade extraction, page subtotals and whole-exam totals from logical question labels/grades. | A deterministic helper exists for this template path, but there is no evidence it is wired to a canonical E7 history/replay pipeline or all question/part mark ownership cases. |
| CH-D3-E05 | `lib/widgets/exam_paper_template.dart` lines 340–376 and 470–510; blob `9c011945b39ed1af07630b5381fbae467386dd35` | Template derives visible grade labels and values from all pages/logical questions and renders those derived values into the score grid. | Rendering-time recomputation is not proof of invalidation, accepted replay ordering, PDF/print parity or durable state correctness. |
| CH-D3-E06 | `lib/models/exam_document.dart` lines 80–170 and 209–278; blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be` | Persists sheet settings, question grade values, page/element geometry and content. It does not represent a shared derived-state dependency graph, input/version stamps, cache invalidation metadata or per-engine derived result lifecycle. | The generic model may support some current render-time derivation; absence is limited to this inspected model. |
| CH-D3-E07 | `lib/features/editor/exam_tools_page.dart` lines 130–225 and 239–323; blob `3e56fffaa25c04dedee59df732564ee8d45ac073` | Math preview is rendered from current LaTeX; chemistry equation preview is assembled from current component fields; matrix payload stores row/column counts and cell text; geometry tool mutates and paints local shapes. | These are local preview/tool surfaces, not evidence of accepted E3/E4/E5 canonical engines, deterministic dependency recomputation or Undo/Redo refresh. |
| CH-D3-E08 | Bounded inspection of `lib/models/exam_document.dart`, `lib/features/editor/exam_editor_page.dart`, `lib/features/editor/exam_tools_page.dart`, `lib/features/editor/question_side_panels.dart` and `lib/widgets/exam_grade_grid.dart` | Some derived presentation calculations exist (question height/labels, page reflow, score subtotals/totals, formula previews); no shared post-replay recomputation coordinator or E1–E7 dependency/cache invalidation lifecycle is evidenced. | Static inspection only; no runtime replay, cache invalidation or output comparison was performed. |

### 3. D3 adjudication

1. The project-owner-approved design decisions give clear source/derived boundaries for E1–E7, particularly E3 (evaluation/layout without source mutation), E4 (dependent geometry while preserving branch), E5 (revalidation/diagnostics without changing teacher intent), E6 (derived variants from originals), and E7 (numbering/totals/page flow from logical structure).
2. The current legacy application has real derived calculations for text height, logical question labels, question reflow, score labels/subtotals/totals and specialist previews. These are useful existing behaviors and must not be discarded or misclassified as canonical source.
3. Those calculations are not shown to be orchestrated after accepted Undo/Redo. There is no evidenced shared dependency graph, deterministic recompute ordering, input/version invalidation, cache rebuild protocol, or post-replay failure policy across the seven engines.
4. Several current layout decisions use page/y position and rebuild visual question segments. That can derive the current presentation, but it is not a canonical logical-order authority and must not be used to mutate accepted question identity/order during future recomputation.
5. The current score-grid helper extracts numeric marks from labels and derives page/whole-exam totals. This is a concrete partial capability, not proof of complete question/part mark ownership, history consistency or cross-page total correctness after inverse/replay.
6. E1 spatial indexes/hit testing, E2 shaping parity, E3 AST evaluation dependencies, E4 constraint solver branch continuity, E5 diagnostic/balance refresh, E6 variant/reference reachability and full E7 pagination/overflow are not evidenced as a unified post-replay mechanism in the inspected production baseline.
7. The G3 worksheet records actual project-owner approval for the engine-specific design decisions, but the approval is explicitly not implementation proof, test execution, API/schema freeze or engine-delegate runtime attestation.

**D3 verdict: PARTIAL / NOT PASSED.** A subset of presentation-derived calculations exists in the legacy application, but the required deterministic, dependency-aware recomputation after accepted Undo/Redo is not evidenced across E1–E7. No basis exists to mark D3 Present/Verified.

### 4. Minimum future evidence required for D3 PASS

- For each engine E1–E7, provide a source-backed inventory of canonical inputs, derived outputs, dependency edges, invalidation triggers, declared external inputs/version stamps, and deterministic recompute order.
- For each accepted inverse/replay fixture, prove canonical source/identity/relationship fingerprint remains exactly as admitted while derived outputs are rebuilt from that source.
- E1: verify bounds, hit-test/spatial indexes, scene/render invalidation and Page Flow handoff; confirm transient camera/selection/preview are not persisted as canonical source.
- E2: compare bidi/shaping/metrics/wrapping and pagination inputs from the same canonical text and font/layout inputs; prove font fallback does not mutate source and output discrepancies are surfaced.
- E3: verify AST/shape validation and evaluation/layout order; prove computed values do not overwrite source absent explicit acceptance.
- E4: verify dependency-order recomputation, constraints/intersections/measurements and intended branch continuity; missing or non-convergent dependencies produce an explicit unavailable/failure result without partial canonical mutation.
- E5: verify formula/equation diagnostics and balancing/stoichiometric results refresh from accepted source; teacher-approved coefficients and intentional-error decisions remain unchanged.
- E6: verify regenerated variants are derived only from integrity-checked originals and reference reachability includes accepted state, reachable history and in-flight operations before cleanup.
- E7: verify question/part numbering, mark totals, hierarchy, layout, page flow and overflow from stable logical structure and links; displayed ordinals/page fragments never become source identity/order.
- Repeat the same fixtures after Undo/Redo and document reopen where the relevant history lifetime permits; compare canonical and derived fingerprints separately. Include missing/stale dependencies, unavailable fonts/renderers/assets, invalid AST/constraints, overflow and recompute failure. Demonstrate safe stale-cache invalidation and no fabricated fallback values.
- Record exact commit SHA, source/test paths, fixture, canonical input fingerprint, declared dependency versions, expected/actual derived outputs and failure behavior. These are future acceptance obligations; no tests were authored or executed in this audit.

### 5. Progress and next gate

- Group A: 4/4 reviewed; all PARTIAL.
- Group B: 4/4 reviewed; all PARTIAL.
- Group C: 4/4 reviewed; all PARTIAL.
- Group D: 3/4 reviewed; D1, D2 and D3 PARTIAL.
- Overall: **15/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**; condition 4 remains BLOCKED. No requirement is promoted to Present/Verified.
- **Next:** C4-D4 — Compound Atomicity & Cursor. Audit the complete multi-engine Undo/Redo outcome boundary and the conditions under which the shared History cursor may move. Do not implement, freeze contracts, or execute tests.

**Execution boundary:** audit/documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.


## G6 Round 14 — C4-D4 Compound Atomicity & Cursor audit (2026-12-02)

**Gate:** C4-D4 — Compound Atomicity & Cursor  
**Disposition:** **PARTIAL / NOT PASSED**  
**Progress:** 16/16 sub-gates reviewed; 0/16 passed/closed.

### 1. Scope and controlling boundaries

D4 is the final gate in Group D. It evaluates whether a single accepted user intent that spans multiple semantic engines and/or shared resources is treated as one complete outcome, and whether the History cursor changes only after the required authoritative checkpoints. It does not redo D1 semantic inverse, D2 deterministic replay, or D3 derived recomputation.

The audit separates four events that must never be conflated:

1. **Engine semantic preparation:** each participating engine supplies its own domain-correct inverse/replay contribution and validates its own preconditions. This stage does not itself make a document change accepted.
2. **Compound candidate composition and Core admission:** all participating changes and reference relationships are composed into one immutable candidate. Document Core is the sole authority that admits or rejects the complete candidate. A rejected/invalid candidate must not leave a subset accepted.
3. **Persistence Commit:** Persistence commits the exact Core-admitted candidate and returns an authoritative outcome/revision. Core admission is not durable commit; a UI save response or successful local computation is not a commit receipt.
4. **History publication and cursor:** the accepted operation/history effect is published under the approved delivery protocol. Cursor movement is downstream of durable acknowledgement and per-document ordering; it is not an engine-side side effect and cannot be inferred from a successful inverse/replay calculation.

A confirmed document Commit is not rolled back merely because History publication is pending. Conversely, a pending/failed/indeterminate Commit or unresolved History obligation cannot be represented as a completed Undo/Redo with the cursor advanced.

### 2. Controlling project-owner-approved invariants

The following decisions are already recorded in the G3 worksheet and approved policy bundles; D4 applies them without reopening their product-level direction:

- **E1:** multi-element transforms and group/multi-selection inverse/replay are all-or-nothing. A missing, stale, changed, locked or constraint-incompatible target rejects the whole compound transform. Alignment records final geometry, not a persistent constraint.
- **E2:** a logical edit spanning its text structures is one operation; stale logical references reject the whole operation. Split/merge identity and logical caret/selection restoration remain stable.
- **E3:** a compound mathematical edit spanning multiple nodes/cells is one history unit; any invalid required node/cell/reference rejects the whole operation. Computation remains derived unless explicitly accepted into source.
- **E4:** construction, constraint/dependency, transformation and group/layer compound changes preserve relationships and branch identity; invalid geometry, conflicting constraints or missing references reject the complete operation.
- **E5:** formula/equation edits that form one teacher-intended action are one logical operation; linked chemical content cannot be left partially changed. Accepted coefficients and teacher intent are restored as accepted, not regenerated.
- **E6:** asset/reference changes must not leave broken references or partially applied document changes. Asset bytes and references remain protected while reachable from accepted state, live History, pending operations or delivery obligations.
- **E7:** question changes involving question/parts/content/marks/assets/cross-engine relationships are one logical operation. No partial question tree, dangling reference or split accepted state is allowed.
- **Core/Persistence/CH:** Core admits the complete immutable candidate; Persistence owns durable Commit and authoritative outcome/reconciliation; Command & History owns orchestration/cursor; engines own semantic meaning. A History cursor is not advanced on Core admission alone, an unconfirmed save, or an in-memory receiver response.

The approved Bundle B publication rules further require atomic creation at confirmed Commit of the document outcome, operation result, Request Result obligation and independent History Publication obligation; stable Delivery IDs; durable receiver acceptance before acknowledgement; sender-side durable acknowledgement before completion/cursor movement; and a highest-contiguous-acknowledged-revision cursor that cannot skip gaps. Request Result and History obligations progress independently. Delivery retry never recommits the document.

### 3. Production evidence at the pinned baseline

Baseline: `ca6cf736925e4960113492889c98c0a2c6743a3f`. This is static source inspection and previously documented bounded source review; no runtime failure injection or tests were run.

| Evidence ID | Source | Finding | D4 implication / limit |
|---|---|---|---|
| CH-D4-E01 | `lib/data/exam_database.dart` blob `e9eb91619ab7817757e94d1aa5e3c9672ec3082a`, lines 1–64 | SQLite v2 stores exam rows; `save(ExamDocument)` inserts with `ConflictAlgorithm.replace` and returns `Future<void>`. No Operation ID, Candidate ID, expected revision, receipt, commit outcome lookup, multi-step transaction coordinator or reconciliation is represented in this API. | A basic row write is not evidence of Core-admitted exact-candidate commit, multi-engine compound atomicity or an authoritative commit result. |
| CH-D4-E02 | `lib/features/editor/exam_editor_page.dart` blob `f55f7d1c619ff615b962e69986304c176eeda1c8`, lines 35–124 | Editor state is held in widget-local `_pages`, settings and controllers. `_save` serializes calls only through local `_saving/_saveQueued` flags and then calls the raw database save. | Local save queuing is not a shared operation coordinator, cross-engine compound transaction, Core admission barrier or History cursor protocol. |
| CH-D4-E03 | `lib/models/exam_document.dart` blob `3f187ada91b1eeca2d02df80b0d4cf0d174358be`, lines 1–45 and 209–278 | Document serialization stores page/element arrays and generic content/geometry; it contains no operation envelope, candidate/receipt binding, revision, inverse composition, History entry or cursor state. | The inspected canonical model does not evidence a compound CH representation or cursor authority. |
| CH-D4-E04 | Command & History execution plan G3 Round 19, bounded 19-file production scan | No explicit application-level database transaction/batch, savepoint, durable operation ledger, revision/CAS, outbox, idempotency store or commit reconciliation was found in the inspected production Dart scope. | No production persistence mechanism is evidenced for all-or-none cross-boundary candidate commit or indeterminate-outcome recovery. |
| CH-D4-E05 | Command & History execution plan G6 Rounds 5–6 / G3 Rounds 49–50 | The bounded source audit found no production Command & History/Undo/Redo module, durable dual-delivery outbox/inbox, receiver deduplication, sender acknowledgement store or History cursor/reconciliation service. | Approved cursor and publication policy has no corresponding production enforcement in the inspected paths. |
| CH-D4-E06 | `lib/data/backup_service.dart`, bounded source review recorded in G3 Round 19 and C4-C2/C3 | Backup restore writes extracted files and saves reconstructed documents sequentially; the inspected route has no enclosing batch transaction or complete rollback/compensation protocol. | A real compound restore route is not all-or-nothing across document and file state in the evidence reviewed. This is route-specific evidence, not a claim about every possible storage operation. |
| CH-D4-E07 | `lib/data/legacy_import_service.dart`, bounded source review recorded in G3 Round 19 | Legacy documents are saved one by one through direct `ExamDatabase.save()`, without an enclosing application transaction or shared Core/CH admission route in the inspected method. | A multi-document import batch does not evidence the approved compound boundary; scope and partial-result policy remain separately governed by the route requirements. |

### 4. Compound transition and failure adjudication

| Condition | Required D4 behavior | Current evidence |
|---|---|---|
| One participating engine cannot build/validate its inverse or replay contribution | Reject the complete compound candidate; do not apply the valid subset. | Per-engine all-or-nothing design decisions are approved; no shared production composition mechanism evidenced. |
| A target/reference is missing, stale, locked, or incompatible | Reject the whole logical operation; preserve accepted canonical state and cursor. | Design direction exists across E1–E7; no cross-engine runtime evidence. |
| Core rejects the composed candidate | No accepted document mutation, no History success publication and no cursor movement. | Core authority is approved; enforceable production receipt/admission path is not evidenced. |
| Core admits, but Persistence returns definitive NOT_COMMITTED | No durable document success; preserve prior accepted state/cursor; compensation only under authoritative non-commit rules where resources are involved. | Policy exists; current raw save path does not expose authoritative outcome classification. |
| Persistence returns COMMIT_INDETERMINATE | Preserve potentially reachable old/new resources; reconcile by the same Operation ID. No blind retry, rollback, compensation, cursor movement or final success/failure claim. | Policy is explicit; no production operation lookup/reconciliation ledger evidenced. |
| Persistence confirms Commit, History publication has not been durably acknowledged | Document remains committed; keep History obligation pending. During a live session, reads remain available but further mutations and Undo/Redo are suspended until ordered acknowledgement. Do not move the cursor early. | Bundle B policy is approved; no production durable outbox/inbox/ack/cursor barrier evidenced. |
| Receiver accepted but acknowledgement was lost | Retry the same Delivery ID; receiver returns the original durable acceptance without duplicating the History effect. | Same-ID policy approved; receiver deduplication not evidenced in production. |
| Sender acknowledgement is durable but cursor update was interrupted | Reconstruct cursor idempotently from durable acknowledgements; advance only to the highest contiguous acknowledged revision. | Required rule approved; cursor persistence/reconstruction mechanism absent in inspected production. |
| Revision N is unresolved and N+1 is ready | Hold N+1; never skip a gap. | Ordering rule approved; no production ordered publication mechanism evidenced. |
| Request Result delivery succeeds while History delivery fails, or vice versa | Track each obligation independently; neither acknowledgement substitutes for the other and neither delivery retry invokes Commit. | Independent delivery policy approved; production implementation absent. |
| Process restarts with pending durable obligations | Reconcile operations, obligations, receiver acceptance and acknowledgements first; then start a new empty in-memory History session. Do not restore the previous session stack. | Restart policy approved; no production recovery coordinator evidenced. |

### 5. D4 verdict

**C4-D4 = PARTIAL / NOT PASSED.**

The design/policy side is materially defined: each engine owns its semantic contribution; compound operations are all-or-nothing; Core alone admits the complete candidate; Persistence alone confirms durable outcome; and the History cursor is downstream of durable acknowledgement and contiguous revision ordering. The approved restart policy also clearly distinguishes the in-memory Undo/Redo stack from durable publication obligations.

However, the pinned production baseline does not evidence the shared compound operation coordinator, exact-candidate Core receipt path, authoritative Persistence commit/reconciliation, durable dual-delivery outbox/inbox, receiver deduplication, sender acknowledgement persistence, ordered cursor or crash recovery. The editor uses local widget state and raw SQLite replace; inspected import/restore paths include sequential writes without an evidenced all-or-nothing application protocol. Therefore the final D gate cannot pass.

### 6. Minimum future evidence required for D4 PASS

1. A source-backed operation trace for a compound action spanning at least two semantic engines and, where applicable, E6 assets: one Operation ID, immutable Candidate ID, exact participating engine contributions, canonical fingerprint and target DocumentRevision.
2. Prove every engine validates its contribution before the complete candidate is admitted; inject one invalid/missing/stale participant and show the whole operation is rejected with no canonical subset mutation.
3. Prove Core admits/rejects the exact immutable candidate once, and the receipt is bound to that candidate and its identity.
4. Prove Persistence commits exactly that candidate/revision and can authoritatively reconcile COMMITTED, definitive NOT_COMMITTED, REVISION_CONFLICT and COMMIT_INDETERMINATE by Operation ID.
5. Inject failures before and after Commit and prove no false success, blind retry, rollback after confirmed Commit, or cursor movement on indeterminate/non-commit.
6. Prove the confirmed Commit atomically creates the operation result plus independent Request Result and History Publication obligations, or creates none.
7. Prove receiver durable deduplication by obligation type + Delivery ID, durable History effect before acknowledgement, same-ID replay after lost acknowledgement and no duplicate effect.
8. Prove sender acknowledgement is durable before completion/cursor advancement; inject crash after acknowledgement and before cursor update and reconstruct the cursor idempotently.
9. Exercise N/N+1 ordering, duplicate, gap, out-of-order, conflict and repeated reconciliation; prove cursor equals highest contiguous durably acknowledged revision and never regresses/skips.
10. Prove pending History blocks subsequent mutations and Undo/Redo in the live session while preserving the approved read behavior; prove restart reconciliation precedes a new empty session.
11. Prove Request Result and History Publication progress independently, terminal no-save produces no History entry, and delivery retries never invoke document Commit.
12. Include E6 cross-store cases: staged/old/new assets remain available through inverse/replay and unresolved operations; definitive non-commit compensation and confirmed-commit finalization obey C4-C3/C2 rules.
13. Trace all mutation/import/restore producers through the same admission/commit/history boundary; classify and block any direct-save bypass.
14. Provide reproducible crash/fault-injection fixtures and durable state snapshots at each boundary, with exact source/test commit, identities, expected/actual canonical state, cursor and obligation records. No tests were authored or executed in this audit.

### 7. Group D closure and overall progress

- D1 Semantic Inverse: PARTIAL.
- D2 Replay Determinism: PARTIAL.
- D3 Derived-State Recompute: PARTIAL.
- D4 Compound Atomicity & Cursor: PARTIAL.
- **Group D: 4/4 reviewed; 0/4 passed.**
- Groups A, B and C: each 4/4 reviewed; all remain PARTIAL.
- **Overall: 16/16 reviewed; 0/16 passed/closed.**
- G6 remains **PARTIAL / OPEN**; condition 4 (Contracts & Invariants) remains **BLOCKED**. Review completion is not gate closure.
- Group D is now fully reviewed at audit level. This does not close Command & History or authorize G6 closure.

**Next bounded action:** perform a final cross-gate reconciliation of G6 condition 4 / Contracts & Invariants, mapping all nine closure conditions to their evidence and unresolved blockers. Do not reopen completed gate analysis unless the reconciliation finds a concrete contradiction or missing traceability item. Do not start implementation.

**Execution boundary:** audit and documentation only. No source code, schema, API, contract freeze, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Command & History remains PHASE HOLD. Phase 2.5 and Phase 3 remain unauthorized.


## G6 Round 15 — final condition-4 cross-gate reconciliation (2026-12-02)

**Scope:** Final read-only reconciliation after completion of C4-D1…D4. Compare all nine G6 closure conditions with the controlling register and current G6/G3/G4/G5 evidence. Confirm whether the completed 16-sub-gate review changes any condition result. No implementation or test activity.

### 1. Nine-condition disposition

| # | Formal closure condition | Reconciled result | Evidence / current conclusion |
|---|---|---|---|
| 1 | Functional scope | **PASS** | G1 route inventory and G4 Round 1D row-by-row disposition cover CH-L2-01…22. Scope/exclusions remain explicit. |
| 2 | Ownership | **PASS** | G2 ownership crosswalk and G5 eight-edge map preserve Core, Command & History, Persistence, Page Flow, PDF & Print, E1–E7 and E6 responsibilities without duplicate final authority. |
| 3 | Maturity levels | **PASS** | G6 procedure and requirement mapping distinguish L1/L2 audit readiness from L3 implementation/runtime/device/PDF/print verification. No phase promotion is inferred. |
| 4 | Contracts and invariants | **BLOCKED / NOT PASSED** | G6 Rounds 2–4 and C4-A1…D4 show approved policy and explicit requirements but incomplete enforceable cross-owner contracts: Core receipt ↔ Persistence verifier/commit/revision/CAS/reconciliation; durable History obligation/dedup/ack/order/cursor/restart mechanism; joint Persistence/E6/CH cross-store protocol; and engine-specific inverse/replay declarations. D4 adds direct confirmation that compound atomicity and cursor enforcement are absent from the pinned production paths. Engine delegate declaration intake remains 0/7. |
| 5 | Acceptance specification | **PASS** | AC-CH-01…22, the requirement-to-gate map and C4 future-PASS evidence define acceptance scenarios and proof expectations. These remain authored specifications, not executed tests. |
| 6 | Dependencies | **PASS** | G5 Round 3 reconciles G5-CH-01…08, owner boundaries, sequence, blockers and later acceptance triggers. No dependency is hidden by the completion of D1–D4. |
| 7 | Gaps and decisions | **PASS** | Open technical work is classified with responsible system boundaries, dependencies and later gates. No unresolved project-owner policy decision blocks the audit disposition; unresolved technical contracts remain explicitly blocked under condition 4. |
| 8 | Evidence quality | **PASS** | Static source inspection, owner-approved policies, assistant-prepared engine drafts, authored acceptance specifications and unexecuted runtime/test evidence remain distinct. D1–D4 findings are static bounded evidence; no requirement is promoted to Present/Verified. |
| 9 | Owner approval | **PASS** | DEC-CH-G2-01/02, CH-POL-01…12 and G3 Bundles A/B/C retain their recorded owner approvals. Such approval is not misrepresented as implementation proof, frozen cross-owner interface contracts or engine-delegate attestation. |

### 2. Condition 4 — final unresolved contract map

| Boundary | Settled policy/design | Exact remaining blocker and future resolution |
|---|---|---|
| Document Core ↔ Persistence | Core is sole candidate admission authority; Persistence commits only the exact admitted candidate. Candidate/fingerprint/receipt binding principles are approved. | Concrete receipt representation, verifier/consumption, revision granularity/CAS, commit linearization and authoritative COMMIT_INDETERMINATE reconciliation remain open. Owners: Core + Persistence. References: DC-PLAN-03 / PERS-PLAN-01. |
| Persistence ↔ Command & History | Operation identity/retry policy and independent Request Result / History Publication obligations are approved. History cursor must be contiguous and acknowledgement-backed. | Durable obligation records, receiver deduplication and effect-before-ack, sender acknowledgement persistence, ordered cursor storage/reconstruction, live-session barrier and restart reconciliation remain unimplemented/unproven. Owners: Persistence + Command & History. References: PERS-PLAN-01/04; CH-PLAN-01/02. |
| Persistence ↔ E6 ↔ Command & History | E6 AssetId, integrity, staging, retention, logical deletion and History reachability policy are approved. | Joint DB/filesystem stage/commit/finalize/compensate/recovery protocol, operation journal, cross-store atomicity and purge authority remain open. Owners: Persistence + E6 + Command & History. References: PERS-PLAN-03; CH-PLAN-03; accepted E6 contract §§3, 5–8, 10–11. |
| E1–E7 ↔ Undo/Redo | Project-owner-approved semantic inverse/replay baseline exists for E1–E7; D1–D4 audit requirements and acceptance evidence are now fully mapped. | Actual engine-delegate declarations remain 0/7; production semantic inverse, deterministic replay, derived recomputation and compound failure behavior remain unproven. Owners: E1–E7 accountable delegates, coordinated by Command & History. Reference: G3 inverse/replay worksheet §§1–3 and Seven-Engine Register. |

No ownership contradiction was found. The outstanding problem is not absence of architectural direction; it is the lack of complete, mutually reconciled, enforceable cross-owner contracts and the required engine-specific declarations/evidence. D4 does not introduce a new owner-policy dispute; it confirms the already recorded implementation-contract gap.

### 3. Final ledger status

- C4-A1…A4: 4/4 reviewed; all PARTIAL.
- C4-B1…B4: 4/4 reviewed; all PARTIAL.
- C4-C1…C4: 4/4 reviewed; all PARTIAL.
- C4-D1…D4: 4/4 reviewed; all PARTIAL.
- **All 16/16 sub-gates reviewed; 0/16 passed/closed.**
- G6 conditions 1, 2, 3, 5, 6, 7, 8 and 9: PASS at audit-planning level.
- G6 condition 4: BLOCKED / NOT PASSED.
- **G6: PARTIAL / OPEN. Command & History functional-audit closure is NOT declared.**
- CS01-L1-002 and CS01-L1-005 remain blocked by exact Core/Persistence/E6 contracts; CS01-L1-004 remains unverified for engine inverse/replay and commit-safe cursor behavior. Existing requirement statuses are not promoted.
- G4 and G5 remain CLOSED for Phase 2 audit/specification only. Document Core remains OPEN (L1/L2 NOT MET). No implementation status is inferred.

### 4. Final disposition and carry-forward

The final cross-gate reconciliation is complete. There is no basis to reopen A/B/C/D gate analysis absent a concrete contradiction or new authoritative evidence. Condition 4 remains the sole G6 closure blocker. Its future work remains assigned to the owners and controlling records listed above; acceptance must occur through later authorized contract and implementation/verification gates.

**No transition to implementation is authorized by this result.** Command & History remains PHASE HOLD. No code, schema, API, contract freeze, migration, test authoring/execution, CI, build, APK, device, PDF or print work was performed or authorized. Phase 2.5 and Phase 3 remain unauthorized.

**Next action:** hold at the completed Phase 2 audit boundary pending explicit authorization for the next stage. Do not start implementation or Phase 2.5/Phase 3 autonomously.


## G6 — Round 16: corrected audit-closure adjudication for condition 4 and the 16 sub-gates (2026-12-02)

**Disposition: CONDITION 4 PASSES AT THE PHASE 2 FUNCTIONAL-AUDIT / EXECUTION-PLANNING LEVEL. Command & History functional audit is CLOSED. This is not implementation, runtime, test, or production closure.** This round supersedes the Round 3–15 conclusion that condition 4 must remain blocked solely because implementation mechanisms and runtime evidence are absent. It preserves all source findings and all implementation gaps.

### 1. Correction to the previous assessment

The previous adjudication applied a production-conformance standard to a Phase 2 functional audit. That was too strict for the authorized stage and inconsistent with this plan's stated target: an audit sufficient to produce a reliable engineering implementation plan, without freezing physical APIs/schemas or implementing the system.

The 16 sub-gates were created to decompose and resolve condition 4 across four ownership boundaries. They were not intended to require the production mechanisms to be built during the audit. Their audit-level exit test is whether the normative behavior, authority, identities, invariants, transition/failure/recovery rules, owners, dependencies, and future acceptance evidence are sufficiently defined to prevent material ambiguity in the implementation plan.

A gate may therefore be **audit-closed with implementation evidence deferred**. This must not be represented as implementation PASS, source conformance, or runtime verification.

### 2. Re-adjudication of all 16 sub-gates

| Group | Sub-gates | Audit-level result | Implementation/verification carry-forward |
|---|---|---|---|
| A — Core ↔ Persistence | A1 Admission authority; A2 receipt binding; A3 commit/revision; A4 retry/reconciliation | **4/4 AUDIT-CLOSED** — Core-only admission, immutable candidate/receipt binding principles, Persistence revision/CAS authority, commit ordering, operation identity and indeterminate reconciliation rules are defined in the approved Bundle A and related Core/Persistence decisions. | Concrete receipt/API representation, commit-boundary verifier/consumption, physical transaction/CAS implementation, durable operation ledger, and fault/restart proof remain mandatory. |
| B — Persistence ↔ Command & History | B1 operation/commit identity; B2 Request Result; B3 History publication; B4 restart recovery | **4/4 AUDIT-CLOSED** — distinct Operation/Candidate/Revision/Delivery identities, independent result and History obligations, stable delivery identity, receiver dedup/effect-before-ack, sender acknowledgement before contiguous cursor, no-skip ordering, no-recommit retry, live-session barrier and new empty session after restart are defined in approved Bundles A/B and owner decisions. | Concrete command envelope, durable outbox/inbox and acknowledgements, receiver/sender implementations, cursor persistence/reconstruction, startup reconciliation and crash-injection proof remain mandatory. |
| C — E6 ↔ Persistence ↔ Command & History | C1 staging/integrity; C2 commit/finalization; C3 compensation/recovery; C4 references/History retention | **4/4 AUDIT-CLOSED** — E6 asset identity/ownership, verified staging, exact-candidate commit boundary, post-confirmed-commit finalization, compensation only after definitive non-commit, retention during indeterminate outcomes, reference reachability, History/in-flight holds, trash/expiry and conservative orphan handling are defined by the accepted E6 contract, Bundle C and cross-system decisions. | Production AssetId catalog/reference graph, staging and integrity pipeline, joint DB/filesystem commit/finalize journal, compensation/recovery/quarantine, History reachability integration and purge enforcement remain mandatory. |
| D — E1–E7 ↔ Undo/Redo | D1 semantic inverse; D2 semantic replay; D3 derived-state recompute; D4 compound atomicity/cursor | **4/4 AUDIT-CLOSED** — owner-approved semantic restoration/replay baselines for E1–E7, identity/relationship preservation, deterministic accepted-result replay, source-vs-derived-state separation, all-or-nothing compound operations and commit-safe contiguous cursor rules are specified. | Engine adapter/delegate implementation, stable domain payloads, deterministic recomputation, compound fixtures, identity/fingerprint checks and failure-injection evidence remain mandatory. |

**Final count:** 16/16 reviewed and audit-disposition complete; 16/16 have explicit implementation carry-forward criteria; 0/16 have been claimed as implemented or runtime-verified. The historical PARTIAL labels correctly describe the absence of production conformance at the time of inspection; they must no longer be used to imply that the Phase 2 audit specification itself is unfinished.

### 3. Condition 4 — revised closure standard and result

For this Phase 2 audit, condition 4 is satisfied when each cross-owner boundary has:
1. a named authority/owner and no contradictory ownership;
2. normative, technology-neutral contracts for identity, admission, commit, delivery, ordering, atomicity, failure and recovery;
3. explicit invariants and prohibited transitions (including no blind retry, no partial compound acceptance, no cursor gap-skipping, no premature asset purge);
4. a reconciled owner-approved policy/design baseline;
5. traceable dependencies, unresolved implementation details, and non-bypassable acceptance evidence for the later implementation stage.

All five criteria are met by the approved G3 Bundles A/B/C, the Core/Persistence decisions, the accepted E6 contract, the E1–E7 semantic baseline and the C4-A…D gate reviews. The physical representation of receipts, transaction/journal/outbox structures, concrete APIs, engine adapters and runtime proof are implementation deliverables—not reasons to leave the functional audit open—provided they remain explicit mandatory gates and are not silently assumed complete.

**Condition 4: PASS — Phase 2 audit/planning scope.**  
**G6: 9/9 closure conditions PASS at audit/planning scope.**  
**Command & History functional audit: CLOSED.**

This disposition does not promote any production requirement to Present/Verified and does not claim that the current repository implements the approved design.

### 4. Mandatory implementation gates — cannot be bypassed

Before Command & History can be implemented or accepted, the implementation plan must require, at minimum:

- **IG-01 Core/Persistence:** exact-candidate receipt verification and single-use consumption at the commit boundary; authoritative revision/CAS and linearization; durable Operation ID outcome lookup; complete COMMIT_INDETERMINATE reconciliation.
- **IG-02 History delivery:** atomic durable creation of the operation result and two independent delivery obligations; stable Delivery IDs; receiver durable deduplication/effect-before-ack; sender durable acknowledgement; per-document contiguous cursor and gap blocking.
- **IG-03 Restart/recovery:** idempotent reconciliation at every interruption point; no duplicate Commit/effect; no blind retry; live-session mutation/Undo/Redo barrier; new empty History session only after durable obligations are reconciled.
- **IG-04 E6 cross-store lifecycle:** verified staging and immutable AssetId; joint document/reference commit boundary; post-commit finalization; operation-scoped compensation only after definitive non-commit; indeterminate retention; reference/History/in-flight reachability; safe purge and orphan quarantine.
- **IG-05 E1–E7 semantic participation:** each engine must provide its approved inverse/replay/recompute contribution, stable identity/reference behavior, and compound-operation failure semantics; E6 owns bytes/lifecycle while consumers own semantic relations.
- **IG-06 Compound operation/cursor:** one logical Operation ID and immutable candidate across participants; no subset mutation; Core admission before canonical acceptance; Persistence authoritative result before History publication; cursor advances only after durable acknowledgement and only contiguously.
- **IG-07 Evidence:** automated deterministic acceptance tests, fault injection at commit/delivery/recovery/resource boundaries, restart tests, source-revision-bound reports, and proof that every supported producer route uses the governed boundary without bypass.
- **IG-08 Cross-owner reconciliation:** the concrete Core, Persistence, E6 and engine contracts must be reconciled before any API/schema/storage freeze or implementation merge. Any unresolved interface conflict blocks that implementation slice.

These are mandatory execution entry/exit criteria, not work authorized by this audit. They must not be weakened because the Phase 2 audit is now closed.

### 5. Preserved status and authorization boundary

- The inspected production baseline remains unchanged and does not demonstrate the approved Command & History, Core/Persistence receipt/commit, durable delivery, E6 lifecycle or engine Undo/Redo mechanisms.
- No test was authored or executed by this re-adjudication; no implementation PASS is claimed.
- Document Core remains independently OPEN (L1/L2 NOT MET). The separate Core technical-closure and owner-acceptance hold remains in force.
- Command & History implementation remains PHASE HOLD until the required separate authorization and prerequisite Core closure.
- No schema/API/contract freeze, migration, implementation, test execution, CI, build, APK, device, PDF or print work is authorized here.
- Phase 2.5 and Phase 3 remain unauthorized.

**Final disposition:** Phase 2 Command & History functional audit is closed for planning. All 16 sub-gates are closed at the audit-specification level. The eight implementation gates above remain mandatory and open for their future authorized stage.


## G6 Round 17 — formal closure record (2026-12-02)

Following the Round 16 corrected adjudication, the project records the formal announcement that the **Phase 2 Command & History functional audit is CLOSED**. This is an audit/planning closure only: G6 condition 4 is PASS at that level, all 16 sub-gates have completed audit disposition, and all eight implementation gates IG-01…IG-08 remain mandatory, OPEN and non-bypassable for the later authorized execution stage.

This declaration does not assert implementation, test, runtime, or production conformance. Document Core remains independently OPEN (L1/L2 NOT MET); Command & History implementation remains on PHASE HOLD pending prerequisite Core technical closure and separate explicit authorization. No API/schema/contract freeze, migration, implementation, tests, CI, build, APK, device, PDF or print work is authorized. Phase 2.5 and Phase 3 remain unauthorized.

**Controlling disposition:** Round 17 formally records the closure announcement; Round 16 remains the substantive evidence and adjudication. Historical Round 3–15 findings remain preserved as historical production-conformance assessments and are superseded only for the Phase 2 audit/planning closure question.
