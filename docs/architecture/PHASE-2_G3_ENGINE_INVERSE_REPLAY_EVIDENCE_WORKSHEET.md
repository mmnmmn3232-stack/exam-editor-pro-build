# G3 Round 7 — E1–E7 Inverse/Replay Response & Evidence Worksheet

**Date:** 2026-12-01  
**Branch:** `phase-2-engine-map`  
**Baseline:** Round 6 documentation checkpoint `37869e3b1f057f6f29530d330a609dda841291f1`  
**Purpose:** Trace every Round 6 owner-declaration requirement to the reviewed specification/test evidence and record the present response state.  
**Classification:** Audit worksheet only — not an owner declaration, approved contract, implementation design, API/schema, or test-execution report.

## 1. Status vocabulary and evidence rules

| Status | Meaning |
|---|---|
| `SPECIFIED` | A binding or owner-approved specification states the relevant outcome or boundary. It does not prove implementation. |
| `PARTIAL` | Some requirement, acceptance target, or invariant exists, but the declaration/mechanics are incomplete. |
| `MISSING` | No adequate declaration/evidence was found in the reviewed sources. |
| `CONFLICT` | Reviewed sources materially contradict each other. No conflict identified in this bounded pass. |
| `NOT APPLICABLE` | Use only where an explicit source says the item does not apply. |
| `NOT OWNER` | The engine is explicitly outside the ownership of that semantic concern; retain any adjacent safety duty. |

**Owner-response state:** E1–E7 declarations are all **NOT RECEIVED** in this review. A specification authored by the project, an acceptance-test title, or an owner-approved capability allocation is not treated as the engine owner's response to the Round 6 inverse/replay checklist unless it explicitly supplies the requested semantics.

**Evidence class:** All cited test IDs below are test definitions/acceptance targets unless explicitly stated otherwise. None is represented here as newly authored, executed, passed, device-verified, or PDF/print-verified. Source inspection and specification evidence remain distinct from runtime proof.

## 2. Common declaration response matrix

Each engine must answer all eight declaration dimensions. The evidence references are exact sections/line ranges in the reviewed Seven-Engine Register (revision `071e9ccfb3ad2b81114afe9800732b6b77568074`) and Command & History execution plan (revision `ec05a82801fcdf093f99c1b7d39ce2aec4898127`).

| Engine | Operation families / canonical boundary | Inverse meaning | Replay meaning | Identity / references | Derived-state recomputation | Compound boundary | Unavailable / stale / failure | Test traceability |
|---|---|---|---|---|---|---|---|---|
| **E1 Page & Canvas** | **PARTIAL** — move/resize preview→single accepted change and cancel are explicit; alignment, z-order, lock and group operations are capabilities, but no complete canonical-operation inventory. Register §§4.2–4.5, lines 100–117, 127–145, 185–200. | **MISSING** — no E1-owned semantic inverse or before-state restoration declaration. | **MISSING** — no deterministic E1 replay payload/rule. | **PARTIAL** — group movement must preserve element identities/relative offsets; no history-entry identity or per-operation identity-restoration declaration. Lines 148–154. | **PARTIAL** — cache invalidation/rendering requirements exist; no explicit recomputation contract after inverse/replay. Lines 143–145. | **MISSING** — no declared all-or-nothing boundary for grouped transforms or hosted peer-engine objects. | **PARTIAL** — cancel must leave no partial mutation; stale/deleted target and failed undo/redo behavior absent. Lines 104, 113–116. | **PARTIAL** — move preview/one commit, cancel, resize constraints, group identity and z-order tests exist as generic acceptance bullets; no explicit Undo/Redo acceptance case. Lines 107–119, 146–159. |
| **E2 Text** | **SPECIFIED** — source, basic insert/delete/replace, structured blocks/runs, formatting, paste and committed composition capabilities are enumerated; source is distinct from rendered pixels. Register §§5.2–5.3, lines 254–269, 291–307. | **MISSING** — Undo/Redo is required, but exact deleted/replaced range restoration and formatting inverse are not declared. | **MISSING** — deterministic redo, conflict handling after intervening edits and replay semantics are absent. | **PARTIAL** — stable block/run identity and anchors are required, but restoration/caret/selection identity rules are not supplied. Lines 291–303. | **PARTIAL** — deterministic measurement and layout inputs are specified; exact invalidation/recompute obligations after undo/redo are not. Lines 263–267, 297–299. | **MISSING** — no complete grouping rule for paste, block/run split/merge, formatting or committed IME composition. | **PARTIAL** — composition safety and paste normalization are requirements; unavailable/stale anchors and undo failure outcomes are not specified. Lines 262, 302–303. | **PARTIAL** — explicit acceptance bullet requires undo/redo across insert, delete, replace and formatting; no test ID, operation-specific fixtures or execution evidence is attached. Lines 309–321, especially line 314. |
| **E3 Mathematics & Matrix** | **PARTIAL** — AST/node and matrix structural/source edits are in scope, but the canonical source-mutation versus pure-computation boundary is not fully enumerated per operation. Register §§6.2–6.5, lines 575–588, 632–647, 678–688. | **MISSING** — no semantic inverse for AST topology or matrix source edits. Mathematical matrix inversion is not document Undo. | **MISSING** — no deterministic redo payload or revalidation/replay rule. | **MISSING** — stable node/parent/child identity restoration and matrix-cell identity rules are not declared. | **PARTIAL** — AST validity, matrix shape, rendering and save/restore checks exist; recomputation order after inverse/replay is not specified. Lines 577–588, 634–645. | **MISSING** — no declared atomic grouping for compound AST/matrix edits or embedded question content. | **PARTIAL** — malformed/unsupported input and invalid matrix cases have acceptance coverage; stale references and failed inverse/replay outcomes are absent. Lines 578–581, 638–641. | **PARTIAL** — source/AST/matrix acceptance fixtures are specified; no Undo/Redo-specific test appears in the reviewed E3 acceptance lists. Lines 575–588, 632–647. |
| **E4 Geometry** | **SPECIFIED** — dynamic constructions, constraints, dependency edits, transformations, layers/groups and question embedding are in the approved scope; detailed L1/L2 test families are identified. Register §§7.2–7.5, lines 832–870. | **MISSING** — no graph/constraint-aware inverse for construction creation/deletion, dependency changes, branch continuity or transformations. | **MISSING** — no deterministic replay or branch/intersection re-resolution declaration. | **PARTIAL** — stable geometry IDs and identity boundaries are required by the integration matrix; per-operation identity restoration is not specified. Lines 897–903. | **PARTIAL** — live dependency recomputation and branch continuity are required; recomputation order/solver outcome after undo/redo is not declared. Lines 832, 870. | **PARTIAL** — atomicity/recovery is required for geometry plus related external assets; no complete multi-engine logical grouping or partial-outcome rule. Lines 907–912. | **PARTIAL** — numerical, constraint, dependency and recovery tests are required; specific unavailable/dependent/degenerate inverse outcomes are not declared. Lines 864–880. | **PARTIAL** — E4-L1-01…15 and E4-L2-01…24 include save/reopen and undo/redo as broad acceptance coverage; no operation-specific inverse/replay cases or execution evidence. Lines 861–880. |
| **E5 Chemistry** | **SPECIFIED** — accepted specialist edits/corrections, balancing acceptance and committed compound operations are distinguished from preview/cancel. Register §8.1, lines 1060–1091. | **PARTIAL** — required outcome is to restore chemical source, object relationships and teacher-intent decisions; executable inverse representation/algorithm remains open. Plan G3 Round 5, lines 1659–1660. | **PARTIAL** — repeated undo/redo and compound replay are acceptance targets; exact deterministic replay/revalidation mechanics remain open. Register lines 1104–1110 and plan lines 1659–1660. | **PARTIAL** — stable chemical-object identity and anchors are expected; full relationship/ID policy across replace/copy/replay is incomplete. Register lines 1060–1061, 1108–1110. | **PARTIAL** — chemical source and linked object relationships must be restored; dependent validation/recalculation after replay is not fully specified. Register §8.1 and §8.4; plan line 1659. | **PARTIAL** — one committed compound action should be one logical Undo/Redo unit; exact boundaries and cross-engine grouping are not defined. Register lines 1083–1091. | **PARTIAL** — cancel/failure must preserve accepted source/history and tests cover specialist failure; stale linked objects and partial cross-engine commit outcomes remain open. Register lines 1101–1110. | **SPECIFIED** — C1-T10/T14, C3-T12, C4-T12, E5-I09/I10/I12 and T69 specify relevant outcomes; these are acceptance definitions, not execution proof. Plan line 1659; Register lines 1091–1111. |
| **E6 Assets** | **SPECIFIED** — asset import/stage/attach, replace, reference, delete, retention and cleanup lifecycle are defined; permanent document reference is gated on Core acceptance. Register §§9.3–9.7, lines 2967–3013, 3079–3109. | **NOT OWNER** — E6 does not define the owning engine's semantic inverse of a document edit. It must preserve bytes/AssetIds so that the owning engine can restore a relation. | **PARTIAL** — asset bytes and references must remain resolvable for history replay; no concrete asset-side replay payload/reference-accounting protocol is defined. Lines 2967, 2988, 3013. | **SPECIFIED** — stable AssetId and managed-byte identity are explicit; shared-reference accounting mechanics remain open. Lines 2967, 3083–3093. | **PARTIAL** — original/derived asset relationships are specified; history-triggered variant restoration and invalidation details are incomplete. Lines 3102–3105. | **PARTIAL** — asset retention, staging and compensation are required across compound operations; cross-store transaction/compensation protocol remains open. Lines 3010–3013, 3033–3036. | **PARTIAL** — missing/corrupt IDs, interrupted restore and cancel-before-Core-acceptance have explicit outcomes; post-commit compensation/reconciliation remains open. Lines 3091–3096, 3033–3036. | **SPECIFIED** — E6-L1-T08/T12/T14 and E6-L2-T03/T05/T06 cover reference-safe delete/replace, interruption/cancel and question relationships. They do not by themselves prove history-driven Undo/Redo execution. Lines 3090–3096, 3102–3107. |
| **E7 Exam & Question** | **SPECIFIED** — logical question add/edit/delete/duplicate/copy/move/reorder and image relations are in scope; question identity/order/marks and mixed content are semantic responsibilities. Register §§15.4–15.7, lines 4844–4857, 4970–4979, 5008–5056. | **PARTIAL** — E7-L2-T12 explicitly requires atomic restoration of content, order, marks and image relations; exact inverse representation and partial-failure semantics are absent. Line 5045; plan line 1661. | **PARTIAL** — paired redo is included in E7-L2-T12, but exact deterministic replay, ordering and validation behavior are incomplete. Lines 5040–5047. | **PARTIAL** — stable question identity is required; move-versus-copy/duplicate ID remapping and child/part identity restoration remain open. Lines 5021, 5040, 5166. | **PARTIAL** — numbering, marks/totals, hierarchy and reflow requirements exist; exact recomputation order after undo/redo is not specified. Lines 4976–4983, 5041–5056. | **PARTIAL** — question/text/image and typed content composition are required, but joint E7+E2+E6 atomic grouping and partial outcome are not declared. Lines 4970–4973, 5141–5149. | **PARTIAL** — Core rejection and failed image import have acceptance targets; stale question/part/asset and failed undo/redo behavior is incomplete. Lines 5027, 5039, 5045. | **SPECIFIED** — E7-L2-T12 is the explicit Undo/Redo acceptance case; T07/T08/T09/T11/T13 and T20/T21/T23 provide adjacent copy/order/marks/reflow/restore coverage. Definitions only, not execution. Lines 5040–5056. |

## 3. Test traceability and limits

| Engine | Relevant acceptance IDs / definitions | What they cover | What remains uncovered |
|---|---|---|---|
| E1 | Unnumbered L1/L2 acceptance bullets | Move preview/commit, cancel, resize constraints, group identity, z-order | No explicit Undo/Redo inverse/replay test or failure/stale-target case |
| E2 | Unnumbered L2 acceptance bullet at Register §5.3 | Undo/redo across insert/delete/replace/format | No operation-specific IDs/fixtures, anchors, selection/caret restoration or failed replay tests |
| E3 | Register §§6.2–6.3 acceptance bullets | AST validity, matrix shape/operations, edit/serialize/restore | No Undo/Redo-specific test definition for AST/matrix mutation |
| E4 | E4-L1-01…15; E4-L2-01…24 | Geometry foundation and operational dynamic 2D, including broad undo/redo requirement | No individual graph inverse/replay, branch continuity or partial-failure case identified in the reviewed register |
| E5 | C1-T10/T14; C3-T12; C4-T12; E5-I09/I10/I12; T69 | Accepted logical edits, compound edits, repeated undo/redo and identity/anchor outcomes | Concrete inverse/replay mechanics and executable test results are not supplied by the specification |
| E6 | E6-L1-T08/T12/T14; E6-L2-T03/T05/T06; E6-L1-T18 invariant reference in Round 5 | Retention, safe delete/replace, interruption/cancel, question/asset relations | Asset-side history payload, full reference accounting, and integrated compensation/reconciliation |
| E7 | E7-L2-T12; adjacent T07/T08/T09/T11/T13/T20/T21/T23 | Atomic restoration outcome plus copy/order/marks/reflow/restore invariants | Concrete identity-safe inverse/replay payload, failure-injection and cross-engine execution |

**Test evidence rule:** The existence of a test definition does not establish an executable test file. The existence of an executable test does not establish that it ran on this revision. A passing isolated PoC or unrelated historical CI suite does not establish production Undo/Redo. No inverse/replay test was executed in this round.

## 4. Cross-engine compound declaration matrix

| Scenario | Declaration needed | Evidence currently available | Status |
|---|---|---|---|
| E1 places an E2/E3/E4/E5/E7-hosted object | Restore page-space placement and E1-owned transforms while preserving hosted-engine semantic state and identity | E1 ownership boundaries and peer-engine ownership are specified; no joint inverse/replay payload or atomic grouping declaration | **PARTIAL** |
| E7 question + E2 text + E6 AssetIds | Restore question/part identity, sequence, text source, marks and asset relations; retain bytes until history cannot restore them | E7-L2-T12 and E6 retention invariants specify target outcomes; no joint transaction/replay or ID mapping protocol | **PARTIAL** |
| E5 compound chemistry + E2 anchors + E7 membership | Restore chemical source/typed links, E2 anchors and E7 membership as one accepted logical operation | E5 compound intent and C1-T14/T10 outcomes specified; no complete E2 anchor/E7 membership joint declaration | **PARTIAL** |
| E4 constrained geometry or E3 AST embedded in E7 question | Restore graph/tree and question membership without making page fragments canonical | E4/E3/E7 ownership boundaries exist; no cross-engine inverse/replay and solver/AST revalidation protocol | **PARTIAL** |
| E6 replacement/removal while history can restore old/new relation | Retain both required byte payloads; prevent purge while history references them; define compensation and finalization after durable outcomes | E6 retention and stage/finalize/cleanup safety requirements exist; reference accounting and cross-store recovery remain open | **PARTIAL** |

No cross-engine scenario is closed. A specification-level expected result is not evidence of an agreed executable contract.

## 5. Mandatory shared-system hand-off boundaries

| Concern | Accountable authority | Worksheet rule |
|---|---|---|
| Domain meaning of inverse/replay | Owning engine E1–E7 | Engine declares semantic before/after meaning, identity, references, recomputation and failure cases. |
| History-entry identity/order/grouping, coalescing, cursor/session lifecycle | Command & History | CH coordinates; it does not invent engine payload semantics. |
| Candidate validity and final admission | Document Core | Undo/Redo result is a new candidate and must pass Core admission. |
| Durable commit, revision/CAS and indeterminate reconciliation | Persistence | Only confirmed durable commit permits History publication/cursor movement. |
| Asset bytes, AssetId, staging, retention, cleanup and compensation | E6 | E6 preserves/restores resource availability; compensation is not semantic Undo. |

**Required transition invariant:** rejected/blocked candidate or confirmed non-commit leaves the history cursor unchanged. `COMMIT_INDETERMINATE` freezes cursor movement pending reconciliation. Confirmed commit must apply to the exact Core-admitted candidate before history publication/cursor movement. A committed document with unavailable History has no approved recovery/cursor protocol; this remains a critical shared-system blocker.

## 6. Owner response ledger

| Engine | Requested declaration | Response received | Reviewer disposition | Follow-up |
|---|---|---|---|---|
| E1 | Round 6 checklist | **NO** | Open — inverse/replay and grouped-transform semantics missing | Obtain explicit E1 declaration |
| E2 | Round 6 checklist | **NO** | Open — text range/anchor inverse and deterministic replay missing | Obtain explicit E2 declaration |
| E3 | Round 6 checklist | **NO** | Open — AST/matrix identity and inverse/replay missing | Obtain explicit E3 declaration |
| E4 | Round 6 checklist | **NO** | Open — graph/constraint inverse/replay missing | Obtain explicit E4 declaration |
| E5 | Round 6 checklist | **NO** | Open — desired semantic restoration specified; mechanics/grouping incomplete | Obtain explicit E5 declaration |
| E6 | Round 6 checklist | **NO** | Open — asset retention/reference accounting and compensation incomplete | Obtain explicit E6 declaration |
| E7 | Round 6 checklist | **NO** | Open — identity-safe inverse/replay and cross-engine atomicity incomplete | Obtain explicit E7 declaration |

No owner notification, assignment, response, approval, or commitment is inferred by this worksheet. Issues #17–#20 concern separate shared-system owner clarifications and do not constitute E1–E7 responses.

## 7. Round 7 disposition and next gate

- BLK-CH-G3-04 remains **OPEN**.
- CS01-L1-004 remains **PARTIAL** (design semantics only).
- G3 remains **PARTIAL / IN PROGRESS**; G2 remains closed only for L1 ownership/architecture.
- G3-01 and G3-02 remain critical OPEN; G3-03 and G3-05 remain OPEN.
- Document Core and Persistence remain OPEN; Command & History implementation remains **PHASE HOLD**.
- No requirement is promoted to Present/Verified. No cross-engine scenario is closed.
- Issues #17–#20 were checked on 2026-12-01: all **OPEN / UNASSIGNED**.
- No API/schema/payload format, persistence model, cursor behavior, implementation, migration, test execution, CI/build/APK, device, PDF or print work was selected or performed.

**Next bounded action:** obtain actual engine-owner declarations against the blank response ledger; then adjudicate each declaration against the mapped test definitions and cross-engine scenarios. Do not author or execute new tests until the relevant contracts and gate authorize that work.


---

## G3 Round 8 — supplemental requests issued through existing owner issues (2026-12-01)

**Dispatch action:** The Round 6 inverse/replay declaration requirements were added as focused supplemental comments to the seven already-issued OER engine issues. No duplicate issues were created.

| Engine | Existing OER issue | Supplemental comment ID | Dispatch state |
|---|---:|---:|---|
| E1 | [#5](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/5) | 7303802585 | POSTED — AWAITING OWNER RESPONSE |
| E2 | [#6](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/6) | 7303803489 | POSTED — AWAITING OWNER RESPONSE |
| E3 | [#7](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/7) | 7303804297 | POSTED — AWAITING OWNER RESPONSE |
| E4 | [#8](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/8) | 7303805045 | POSTED — AWAITING OWNER RESPONSE |
| E5 | [#9](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/9) | 7303806039 | POSTED — AWAITING OWNER RESPONSE |
| E6 | [#10](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/10) | 7303806782 | POSTED — AWAITING OWNER RESPONSE |
| E7 | [#11](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/11) | 7303807527 | POSTED — AWAITING OWNER RESPONSE |

The supplements are explicitly limited to CS01-L1-004 inverse/replay semantics and do not replace or broaden the original OER requests for Document Core closure. Each includes the common eight-part declaration checklist and an engine-specific scope/boundary. E6 is asked for asset retention/reference/compensation guarantees only; the referencing engine remains responsible for semantic document inverse/replay.

**Routing prerequisite:** all seven issues were re-fetched after posting. They remain OPEN, UNASSIGNED, and have no owner response; each has one supplemental comment. No named engine delegate is recorded, and no standard CODEOWNERS file was found in the reviewed repository paths. A routing request was posted to the existing Project Owner issue [#16](https://github.com/mmnmmn3232-stack/exam-editor-pro-build/issues/16), comment ID 7303825168, asking the project owner to identify/confirm one accountable delegate per E1–E7. No delegate or due date is invented.

**Important status distinction:** requests have been posted; declarations have NOT been received. A comment or open issue is not an owner response, approval, contract, or evidence of implementation. Do not label owners non-responsive until a named delegate and response window exist.

**Route check against the five-system register:** this remains CS-01 / Command & History G3 evidence-only work, following G2 closure for L1 ownership/architecture only. The seven engines are upstream domain owners, not additional shared systems. This action does not start the Command & History implementation workstream, does not close Document Core, and does not lift the Command & History PHASE HOLD. It is consistent with the G3 entry boundary in the five-system register: technology-neutral audit/design and dependency evidence only; Core/Persistence/E6 integration details remain blocked pending their owner contracts. No G4 transition is claimed.

**Next bounded action:** secure named delegates/response window through the Project Owner routing decision, then receive and adjudicate the seven declarations against Sections 2–5 of this worksheet. Until replies arrive, keep every owner-response field NOT RECEIVED and all relevant blockers open.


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

## G3 Round 11 — Document Core / Command & History authority research and source-route reconciliation (2026-12-01)

**Purpose:** Resolve whether "Document Core is the source of truth / main document" means it should own command dispatch and history, or whether its authority is canonical state and final admission while Command & History remains a separate coordinator.

**Repository baseline:** `phase-2-engine-map` at `29311e28fbbdd30e290f4af238e7c57d1f2fc191`; 139 tree entries. Static production-source inspection covered all 19 `lib/**/*.dart` files. Detailed route evidence and external reference comparison are recorded in the Command & History Execution Plan, G3 Round 11.

**Verified distinction:**
- Document Core is the sole authority for canonical document truth, document-wide invariants, and final candidate ACCEPTED/REJECTED admission.
- Command & History owns command lifecycle orchestration, history identity/order/grouping, and undo/redo coordination.
- E1–E7 retain domain semantics, validation, and their semantic inverse/replay declarations.
- Persistence owns durable commit/revision/concurrency/recovery and must verify the exact Core-admitted candidate.
- Therefore Core is not a passive validator, but neither is it the command dispatcher/history manager.

**Source-route findings:** new document creation, editor save, legacy import and backup restore currently reach `ExamDatabase.save` through separate routes; `ExamDatabase.save` accepts a raw `ExamDocument` and uses replace-style insertion without a Core admission receipt/revision check. Embedded-project PDF restoration and generic PDF import use the editor save path. The current production source does not demonstrate the target single Core admission boundary or a shared command/history lifecycle.

**External research reviewed:** Microsoft DDD Aggregate Root; Microsoft command/application-layer guidance; ProseMirror Guide; Slate History; Apple UndoManager; Martin Fowler CQRS; Microsoft Azure Event Sourcing; Redux Undo History. Primary URLs and the applicability/limits of each reference are recorded in the execution plan's Round 11. These sources corroborate separation of domain consistency, command handling, document transactions and history; none overrides the project's approved decision.

**Adjudication:** The only interpretation consistent with the owner-approved DC-ADM-001 and the Core implementation-definition matrix is: Core owns canonical document authority and final admission; Command & History owns command lifecycle/history orchestration; producers cannot self-certify or persist accepted state without Core admission. Do not reinterpret Core as the owner of all commands/history.

**Engine declaration status:** unchanged — actual E1–E7 owner declarations NOT RECEIVED (0/7). This round does not manufacture engine-owner attestations or close any inverse/replay dimension. The worksheet remains an evidence collection instrument.

**Gate status:** G3 IN PROGRESS; BLK-CH-G3-04 OPEN; CS01-L1-004 PARTIAL; Document Core and Persistence OPEN; Command & History PHASE HOLD; no G4 transition. No API/schema/payload design, implementation, migration, test authoring/execution, CI/APK, device, PDF or print work was performed or authorized.


---

## G3 Round 12 — assistant-prepared E1–E7 inverse/replay technical declaration drafts (2026-12-01)

**Classification:** Technical discovery and recommendation under the project handoff. These are assistant-prepared drafts only: NOT engine-owner declarations, NOT owner approvals, NOT frozen contracts, and NOT implementation/API/payload designs. Actual owner attestations remain 0/7. No human owner or delegate is impersonated.

**Method:** Reconciled the eight declaration dimensions against the Seven-Engine Functional Audit Register, its acceptance definitions, Rounds 7–11 evidence, and the five shared-system authority boundaries. Existing test IDs below are definitions only; no tests were authored or executed. Where evidence does not establish a safe rule, the draft records an open decision rather than inventing one.

### 12.1 E1 — Page & Canvas

1. **Operation families / canonical boundary:** Accepted move, resize, group transform, alignment, z-order and lock changes are candidate mutations. Camera, viewport, selection overlays, guides, snap previews and unfinished gestures are transient. Canonical geometry is page-space state, never viewport pixels.
2. **Before/after state:** Capture affected element IDs, page-space geometry and only changed semantic attributes. Group operations preserve membership and each member's relative geometry; no flattening.
3. **Semantic inverse:** Restore exact prior canonical values for every affected identity. Do not calculate an approximate reverse transform from the current camera. Hosted-engine constraints remain an explicit boundary question.
4. **Replay:** Reapply accepted target geometry/attributes to the same identities, independent of zoom/pan/pointer. Missing or semantically replaced targets cause conflict, not retargeting.
5. **Identity/references:** Move/resize/align/z-order preserve element IDs and group membership. Copy/duplicate is distinct and must not replay as move.
6. **Derived state:** Recompute selection bounds, spatial indexes, hit-test caches, guides, snapping candidates and scene invalidation. Camera/selection remain transient.
7. **Compound boundary:** One completed multi-element gesture is one logical operation; preview frames are not entries. E1 owns placement, while the hosted E2–E7 engine retains object meaning. Cross-engine atomic grouping remains open.
8. **Unavailable/stale/failure:** Cancel creates no accepted mutation. Missing targets, stale geometry, constraint/Core rejection must leave no partial group transform. Persistence uncertainty requires reconciliation before history advances.
9. **Acceptance trace:** Existing E1 bullets cover preview→single commit, cancel, resize, group identity, z-order, coordinate invariance and save/reopen. No operation-specific executed Undo/Redo evidence is established.

**Open E1 decisions:** transform payload ownership for hosted constraints; separate operation semantics for z-order/lock; stale-target policy; explicit inverse/replay acceptance cases.

### 12.2 E2 — Text

1. **Operation families / canonical boundary:** Committed insert/delete/replace, split/merge, formatting, paste and committed IME composition are mutations. Uncommitted composition, caret/selection movement, scrolling and transient handles are not.
2. **Before/after state:** Preserve logical text source, affected block/run structure, stable block/run IDs, style/direction/language and logical anchors. Glyphs, line breaks, page fragments and screen coordinates are derived.
3. **Semantic inverse:** Remove exactly the inserted range; restore exact deleted/replaced source and structural context; restore prior block/run topology and identities for split/merge; restore only changed formatting attributes. User-entered tatweel remains source, not layout-generated content.
4. **Replay:** Reapply to intended stable anchors and source context. Invalid/ambiguous anchors after intervening edits cause conflict, not guessed range relocation. Never replay rendered fragments.
5. **Identity/references:** Preserve block/run IDs through edit undo, split and merge restoration. New/pasted identity rules and caret/selection restoration are separate policies.
6. **Derived state:** Recompute bidi, shaping, line metrics, wrapping, pagination inputs, selection geometry and caches from canonical source and approved font/layout inputs. Preview/editor/PDF/print use the same source; output checks remain independent.
7. **Compound boundary:** Paste and committed IME composition normally form one logical operation. Split/merge and formatting grouping follows user intent; coalescing windows remain unapproved.
8. **Unavailable/stale/failure:** Cancelled composition is not recorded. Missing fonts may affect rendering but not source. Stale anchors, invalid structure or Core rejection leave accepted text unchanged; persistence uncertainty is reconciled first.
9. **Acceptance trace:** Existing E2 definitions cover structured source, RTL/bidi, formatting, paste/IME and broad undo/redo for insert/delete/replace/format. Operation-specific inverse/replay IDs and execution evidence remain absent.

**Open E2 decisions:** anchor remapping; split/merge identity; caret/selection policy; grouping/coalescing; font-unavailable output parity.

### 12.3 E3 — Mathematics & Matrix

1. **Operation families / canonical boundary:** AST/node insertion/deletion/replacement/reparent/reorder, operator/attribute edits, matrix dimension/row/column changes and cell-source edits are mutations. Evaluation, simplification preview, cursor movement and rendered formula pixels are not.
2. **Before/after state:** Preserve canonical math source/AST topology, node IDs and parent-child order; preserve matrix dimensions, row/column order, cell IDs and cell source. TeX/raster is derived.
3. **Semantic inverse:** Restore exact AST subtree/topology or matrix shape and cell contents. Matrix mathematical inversion is unrelated to document Undo. Removed rows/columns must return with original contents and identities.
4. **Replay:** Reapply against expected node/cell identities and preconditions. Missing or incompatibly changed references cause conflict, not attachment to a nearby node.
5. **Identity/references:** Stable node/cell identity survives inverse/replay; newly created identities follow a future owner-approved identity contract. Parent/child and matrix references remain consistent.
6. **Derived state:** Revalidate grammar/shape, then recompute evaluation, layout and rendering in deterministic order. Derived values never overwrite canonical source.
7. **Compound boundary:** One semantic editor action spanning multiple nodes/cells is one logical operation where it represents one user intent. Auto-normalization grouping remains open.
8. **Unavailable/stale/failure:** Invalid AST/shape is rejected before admission. Missing renderer/evaluator cannot corrupt source. Stale references or failed replay cannot leave partial topology.
9. **Acceptance trace:** Existing E3 definitions cover source/AST/matrix validity, rendering and save/restore; explicit semantic Undo/Redo per operation family is not established.

**Open E3 decisions:** node/cell identity; stored versus derived normalization; grouping boundaries; recomputation order and stale-reference outcomes.

### 12.4 E4 — Geometry

1. **Operation families / canonical boundary:** Construction create/delete, typed-object edits, constraint/dependency changes, parameter edits, branch selection, transforms, group/layer changes and accepted measurement edits are mutations. Pointer previews and uncommitted solver states are transient.
2. **Before/after state:** Preserve construction graph, stable geometry IDs, parameters, constraints, dependency edges, branch/solution identity and semantic group/layer membership. Rendered paths/screen coordinates are insufficient.
3. **Semantic inverse:** Restore prior graph and constraint/dependency topology. Deletion restores dependent relationships or safely rejects. Transform inverse restores source parameters/constraints, not merely a similar visual path.
4. **Replay:** Reapply against expected identities and dependency preconditions. Recompute deterministically; preserve semantic branch identity where defined, not nearest-screen-point heuristics.
5. **Identity/references:** Preserve geometry IDs, dependency edges and question embedding. New construction and branch identity rules require an explicit contract; coordinates are not identity.
6. **Derived state:** Recompute dependency order, constraints/solver, intersections, measurements, labels, bounds and vector rendering.
7. **Compound boundary:** One constrained construction/dependency-chain edit is one semantic unit when intermediate states are invalid or meaningless. E7 embedding requires joint outcome without merging ownership.
8. **Unavailable/stale/failure:** Degenerate geometry, unsatisfied constraints, missing dependencies, stale references or non-convergence cannot leave partial graph mutation. Never silently drop dependents.
9. **Acceptance trace:** E4-L1-01…15 and E4-L2-01…24 include broad undo/redo, numerical, constraint, dependency and save/reopen targets; operation-specific inverse/replay execution is not proven.

**Open E4 decisions:** branch identity and solver determinism/tolerance; inverse after dependent edits; atomic graph boundaries; failure/recovery outcomes.

### 12.5 E5 — Chemistry

1. **Operation families / canonical boundary:** Accepted formula/equation edits, accepted specialist corrections, accepted balancing results and committed linked-object insertion/replacement are mutations. Preview, rejected suggestions and cancelled balancing are not.
2. **Before/after state:** Preserve exact accepted source, typed object structure, stable IDs, linked relationships/anchors and accepted user-intent decisions. Preview strings/rendering are not canonical.
3. **Semantic inverse:** Restore prior source, object graph/relationships and accepted-decision state coherently; restoring visible text alone is insufficient if hidden accepted metadata or links changed.
4. **Replay:** Replay the same accepted source/decision transition and revalidate against its semantic context. Changed linked targets/context cause conflict, not silent retargeting.
5. **Identity/references:** Preserve chemical-object identity and links during edit/undo/redo. Replace differs from copy/duplicate; copied identity remapping belongs to the object/document contract.
6. **Derived state:** Recompute chemical validation, balancing/stoichiometric results, notation layout and dependent labels. Derived balancing output does not replace authored source unless accepted.
7. **Compound boundary:** One accepted specialist action plus its linked objects is one logical unit where it is one user intent. E2 anchors and E7 membership join the same outcome when changed by that action; preview/reject/cancel are excluded.
8. **Unavailable/stale/failure:** Cancel/reject leaves accepted source/history unchanged. Missing/stale links, validation/Core rejection cannot leave partial source/relations. E6 owns byte availability; Persistence owns durable outcome.
9. **Acceptance trace:** C1-T10/T14, C3-T12, C4-T12, E5-I09/I10/I12 and T69 are specified targets, not execution proof and do not settle inverse representation.

**Open E5 decisions:** accepted-decision metadata; identity under replace/copy; E2/E7 grouping; deterministic revalidation.

### 12.6 E6 — Assets

1. **Operation families / canonical boundary:** Import/stage, attach/detach, replace, copy/reference, delete, retain/release, restore and purge/cleanup. E6 owns byte lifecycle and AssetId resolution, not the consuming engine's semantic inverse.
2. **Before/after state:** Preserve stable AssetId, byte integrity, managed storage identity, original/derived relationships and retention/reference facts needed by accepted states and reachable history. Staging is not yet a permanent document reference.
3. **Semantic inverse:** E6 preserves availability of the same bytes and AssetId so the owning engine can restore/remove its relation. E6 does not invent the document-level inverse.
4. **Replay:** Resolve the same AssetId to the same verified bytes. Equivalent re-import under a new ID is not equivalent unless an approved identity policy permits remapping.
5. **Identity/references:** AssetId and byte identity remain stable. Shared references cannot be deleted when one consumer detaches. Reference accounting protocol remains open.
6. **Derived state:** Regenerate/invalidate thumbnails and variants from verified originals; derived assets never silently replace originals.
7. **Compound boundary:** Staging, Core admission, relation update and durable commit are coordinated. E6 owns byte staging/retention/compensation; consumer owns relationship semantics; Core admits; Persistence commits/reconciles. SQLite/filesystem atomicity is not assumed.
8. **Unavailable/stale/failure:** Missing/corrupt bytes, interrupted restore, cancelled staging, failed attachment or uncertain commit require safe retention/compensation/reconciliation. Never purge bytes still reachable from accepted state/history.
9. **Acceptance trace:** E6-L1-T08/T12/T14 and E6-L2-T03/T05/T06 cover lifecycle/interruption/cancel targets, not proven history retention/replay execution.

**Open E6 decisions:** retention horizon vs history reachability; shared-reference accounting; integrity contract; cross-store compensation; purge authority.

### 12.7 E7 — Exam & Question

1. **Operation families / canonical boundary:** Logical question/part create/edit/delete/duplicate/copy/move/reorder, marks, numbering/structure, block membership and image/media relations are mutations. Page fragments, visible numbering and coordinates are derived.
2. **Before/after state:** Preserve stable question/part IDs, hierarchy, logical order, marks, semantic content relationships and asset references. A page fragment or displayed question number is not identity.
3. **Semantic inverse:** Restore prior question tree/order/marks/content/media relationships coherently. E7-L2-T12 is the closest explicit acceptance anchor; exact representation/partial-failure semantics remain open.
4. **Replay:** Reapply logical operation against stable question/part IDs. Recompute visible numbering/layout from logical order; never replay page fragments or coordinates as canonical state.
5. **Identity/references:** Move preserves identity; copy/duplicate creates new IDs with deterministic remapping of children/media links. Undo removes the created identity; redo restores that same identity if retained by history.
6. **Derived state:** Recompute numbering, marks totals, hierarchy, text/image layout, page flow and overflow from canonical structure and linked content.
7. **Compound boundary:** Question/part mutation plus E2 text and E6 AssetId relations form one logical operation when initiated as one user action. E7 owns question semantics; E2 text semantics; E6 bytes.
8. **Unavailable/stale/failure:** Missing question/part/asset, stale relation, Core rejection or failed restoration cannot leave a partial tree/dangling reference. Reconcile Persistence uncertainty before history advances.
9. **Acceptance trace:** E7-L2-T12 is the explicit Undo/Redo target; T07/T08/T09/T11/T13 and T20/T21/T23 are adjacent copy/order/marks/reflow/restore definitions, not execution evidence.

**Open E7 decisions:** copy/duplicate ID remapping; child/part identity; E2/E6 atomicity; numbering/marks recomputation; stale relation failure.

### 12.8 Cross-engine compound scenarios — recommendations, not contracts

1. **E1 placement of E2/E3/E4/E5/E7 object:** E1 inverse restores placement/transform only; hosted semantic content is unchanged unless the same user intent changes both domains.
2. **E7 question with E2 content and E6 assets:** restore question tree, E2 source/anchors, marks/order, AssetIds and byte availability coherently. E7, E2, E6, Core and Persistence retain separate responsibilities.
3. **E5 acceptance with E2 anchors and E7 membership:** accepted correction/insertion is one logical operation when all linked changes share one intent; inverse restores source, decision metadata, anchors and membership. Preview/reject/cancel are excluded.
4. **E4 construction or E3 expression embedded in E7:** restore semantic graph/tree and question membership; page fragments, visible numbering and rendered coordinates are not canonical.
5. **E6 asset shared by multiple consumers:** retain exact prior AssetId/bytes while any reachable accepted state/history entry can restore it; detaching one consumer cannot purge a still-referenced asset. Retention/compensation protocol remains unresolved.

### 12.9 Disposition

The drafts clarify recommendations but do not upgrade evidence statuses. Owner attestations remain 0/7. E1–E4 inverse/replay remain substantially missing; E5/E7 remain partial; E6 remains NOT OWNER for document semantic inverse while retaining byte-availability duties. No test, execution, CI/APK, device, PDF/print evidence, API/payload design, schema, migration, production code or G4 transition is claimed or authorized.

**Next bounded work:** complete mutation-route inventory (creation, editor mutations, imports, restore, deletion and asset lifecycle) against Core admission and Persistence commit/reconciliation, then update cross-system dependencies. Implementation hold remains.


---

## G3 Round 13 — production mutation-route evidence reconciliation (2026-12-01)

**Evidence basis:** bounded static scan of all 19 production Dart files under lib/ at branch head following Round 12, with focused line-range inspection of editor, creation, backup restore, legacy import and database paths. This is not runtime/test evidence.

**Newly consolidated routes:** new-document creation; editor element/question edits; logical-question deletion; page addition/deletion; sheet metadata and logo replacement; embedded editable-project PDF restore; generic PDF import; legacy import; and backup restore. The worksheet/plan now distinguishes these document mutations from PDF/backup export, which reads document/assets and writes an output artifact rather than changing canonical document state.

**Important asset interaction:** generic PDF import and backup restore write asset files before the document save; embedded restore writes assets before replacing/saving editor state; logo import copies files and persists a path. The inspected production code does not establish a cross-store atomicity, compensation, orphan cleanup, stable AssetId or history-retention protocol.

**Delete finding:** ExamDatabase.delete exists as a primitive, but no production caller was found in the bounded 19-file scan. Do not infer a user-facing document-delete lifecycle from the primitive alone.

**Persistence finding:** ExamDatabase.save remains a raw ExamDocument insert with ConflictAlgorithm.replace; no Core admission receipt or expected revision/CAS check is evidenced in that method. Editor-local queued saves are not a shared Command & History lifecycle.

**Disposition:** source-level gap inventory only. No tests were executed and no target responsibility is weakened. Core/Persistence/G3 statuses and implementation hold remain unchanged.


---

## G3 Round 14 — route-to-five-system dependency map

The route-to-system matrix in Round 14 now reconciles all 13 bounded route classes from Round 13 against Document Core, Command & History, Persistence, E6, Page Flow, PDF & Print and the relevant E7 boundary. It explicitly distinguishes canonical candidate mutations, output-only exports, and transient editor state.

The map records universal Core admission for canonical candidates; CH orchestration for accepted command lifecycle; Persistence durability/reconciliation; E6 byte identity/retention; CS-03 page-flow ownership; CS-04 import/export ownership; and E7 logical question semantics. It identifies unresolved Core receipt, Persistence revision/commit, E6 retention/compensation, E7 identity/inverse, page-flow, PDF snapshot, document-delete and multi-document restore dependencies.

**No gate closure is claimed.** The matrix is a planning/dependency reconciliation only; owner declarations remain 0/7 and all implementation exclusions remain in force.


---

## G3 Round 15 — owner-attestation intake remains open

Live recheck of GitHub Issues #5–#11 and #16 confirms no actual owner/delegate response: each E1–E7 issue contains only the integration account's supplemental request, and #16 contains only the routing request. Issue #14 (OER-CH-01) remains OPEN with no comments. No delegate, response window or due date is recorded.

**Actual owner declarations: 0/7 NOT RECEIVED.** The assistant-prepared technical drafts are not owner attestations. Existing evidence statuses and all gate/implementation holds remain unchanged.

 
---

## G3 Round 16 — blocker intake verified; no resolutions received

Issues #17–#20 were re-fetched and remain OPEN with zero comments and no recorded owner response/assignee/due date. They cover Persistence commit-indeterminate proof, Core receipt/exact-candidate binding, CH post-commit history-publication recovery, and Project Owner policy for unavailable History after document commit.

These issue states do not resolve BLK-CH-G3-01…05. E1–E7 owner declarations remain 0/7. No gate or evidence status is upgraded.


---

## G3 Round 17 — exact-candidate evidence adjudication

BLK-CH-G3-03 is now adjudicated at three evidence levels:
- **Binding:** DC-ADM-001 mandates sole Core admission, exact-candidate binding, immutability/isolation, and commit-time protection against TOCTOU.
- **Approved design only:** DAC-DC-001 v0.1 supplies conceptual candidate snapshot/identity, base revision, Core-derived fingerprint, Admission Receipt, and Persistence verification obligations. It is approved for continued design, not implementation.
- **Open/unimplemented:** canonicalization/fingerprint algorithm, concrete receipt/capability, revision/CAS transaction mechanism, indeterminate-commit proof, history-publication recovery, and production no-bypass enforcement.

Current source still exposes raw ExamDocument save with replace semantics; no receipt/revision verifier is evidenced. BLK-CH-G3-03 therefore remains OPEN at enforceable contract and implementation-evidence level. No gate or requirement is upgraded.

---

## G3 Round 18 — engine boundary overlay for commit/recovery failures (2026-12-01)

This overlay clarifies the boundary between engine-owned semantic inverse/replay and shared-system commit/recovery. It does not amend the seven assistant-prepared drafts, create owner attestations, or define a shared inverse API.

1. An engine's inverse/replay result is a **candidate semantic transformation**, not proof that the document was admitted or durably committed.
2. Document Core alone decides whether the resulting candidate is ACCEPTED/REJECTED/BLOCKED. Persistence alone establishes COMMITTED / proven NOT COMMITTED / COMMIT_INDETERMINATE and the durable revision.
3. Command & History owns the operation identity/lifecycle and history ordering/publication. Engine owners must not move the shared history cursor or resolve an indeterminate database outcome.
4. A confirmed revision conflict means the old candidate cannot be silently written over the newer state. Any rebase must produce a resulting candidate for fresh Core admission; the domain meaning of merge/rebase remains with the relevant engine and operation owners.
5. A missing or unavailable asset remains an E6 resource/retention issue; it must not be disguised as a successful semantic inverse or repaired by inventing a replacement AssetId.
6. The approved session-only history policy does not make an in-session publication failure equivalent to a clean close/reopen. The session's safe state and recovery are still governed by CH/Persistence and Project Owner decisions.
7. For each engine declaration, distinguish: (a) semantic inverse/replay can be computed; (b) Core admitted the resulting candidate; (c) Persistence committed that exact candidate; and (d) CH safely published the corresponding history transition. These are separate evidence checkpoints.

**Evidence status:** boundary clarification only. No engine-owner attestation (0/7), runtime Undo/Redo evidence, commit-recovery proof or test result is added. BLK-CH-G3-01/-02/-04/-05 remain OPEN; G3 remains IN PROGRESS; implementation remains PHASE HOLD.

---

## G3 Round 19 — production persistence boundary evidence for engine replay

The bounded `lib/` scan found no production revision, receipt, operation identity, idempotency, transaction coordinator or commit-reconciliation primitive. Therefore engine inverse/replay drafts remain semantic candidate descriptions only; they cannot assume that a successful local `save` provides a durable revision receipt or that a failed/timeout save can be safely retried.

For engine-owned replay acceptance, retain the four separate checkpoints from Round 18: semantic transformation computed; Core admission granted for the exact candidate; Persistence confirms exact durable commit/revision; Command & History publishes the matching history transition. Current production source does not evidence checkpoints 2–4 as a shared lifecycle.

**Evidence class:** bounded static source inspection only. No engine-owner attestation (0/7), no runtime inverse/replay evidence and no executed test result is added. BLK-CH-G3-01/-02/-04/-05 remain OPEN; G3 remains IN PROGRESS; implementation remains PHASE HOLD.

---

## G3 Round 20 — owner-evidence and gate boundary

The Round 20 gate review confirms that the seven inverse/replay drafts remain assistant-prepared technical recommendations only. Live Issues #5–#11 are open and unassigned; each contains only the integration account's supplemental request, not an engine-owner declaration. Actual owner attestations remain 0/7.

The drafts can support a source-backed acceptance crosswalk, but they cannot be promoted to owner contracts. Any later inverse/replay candidate must still pass the separate Core admission, Persistence durable commit and Command & History publication checkpoints. G3 remains blocked by shared commit/recovery contracts even where an engine's semantic inverse is independently describable.

**Disposition:** no engine status or evidence class is upgraded; no owner authority is inferred; BLK-CH-G3-04 remains OPEN; CS01-L1-004 remains PARTIAL; no G4.

---

## G3 Round 21 — inverse/replay authored-test source audit

A bounded scan of all 20 `test/**/*.dart` files plus `poc/e5_renderer/test/renderer_poc_test.dart` found no test source referring to Undo, Redo, History or replay. The only `inverse` references are E1 page/viewport coordinate-transform tests; they are not semantic document-state inverses.

The specification anchors remain as mapped in §§2–4 above: E2's unnumbered insert/delete/replace/format Undo/Redo bullet; E4's broad E4-L1/L2 acceptance families; E5's C1/C3/C4/E5-I09/I10/I12/T69 outcomes; E6's asset lifecycle/retention cases; and E7-L2-T12. None has a corresponding authored Undo/Redo test source in the inspected test inventory.

**Evidence boundary:** source inventory only; no test authored or executed. The absence claim is bounded to the 21 scanned Dart test files and does not claim runtime failure. Owner declarations remain 0/7; CS01-L1-004 PARTIAL; BLK-CH-G3-04 OPEN; G3 IN PROGRESS; no G4.

---

## G3 Round 22 — L1 evidence ledger disposition

The five L1 requirements have been reconciled across architecture approval, specification, authored test source, execution evidence and owner attestation:
- L1-001 and L1-003 are defined at minimum G2 architecture/policy level, not implementation-verified.
- L1-002 remains PARTIAL/BLOCKED by exact command/result and Core/Persistence receipt/revision bindings.
- L1-004 remains PARTIAL/BLOCKED; seven engine drafts are assistant-prepared, actual declarations are 0/7, and no Undo/Redo test source was found in the 21-file inventory.
- L1-005 remains BLOCKED by commit-indeterminate, post-commit History publication and E6 compound/compensation protocols.

No evidence class is promoted. The G3 exit condition remains unmet; no G4 transition. General source discovery is now bounded-stopped until new authoritative contracts, owner attestations or materially new source artifacts arrive. This is not G3 closure.


## G3 Round 28 — E1 Page & Canvas inverse/replay declaration draft (2026-12-01)

**Status:** PROJECT-OWNER APPROVED TECHNICAL DECLARATION (2026-12-01); NOT AN ENGINE-OWNER ATTESTATION OR IMPLEMENTATION CONTRACT.

**Evidence basis:** Seven-Engine Functional Audit Register §§4.2–4.6; G3 Round 5 inventory; G3 Round 6 E1 checklist; Round 7 evidence matrix; current Core/CH/Persistence boundary overlays. The register specifies page-space geometry, transient camera/viewport behavior, move/resize preview followed by one accepted change, cancel without partial mutation, group identity/relative-offset preservation, alignment, z-order and lock capabilities. It does not yet provide a complete E1 semantic inverse/replay contract.

### Proposed E1 declaration

1. **Canonical operation inventory**
   - Move and resize become canonical only once the gesture is accepted; intermediate pointer positions and previews are transient.
   - Accepted alignment changes and z-order changes are canonical page-element mutations.
   - A multi-element/group transform is one canonical operation when initiated and accepted as one user action.
   - Lock/unlock is canonical only if the lock state is persisted as part of the document and affects later editing; if it is merely an editor-session interaction preference, it is transient. This classification remains an explicit owner decision.
   - Camera pan/zoom, viewport dimensions, focal point, selection/multi-selection, marquee/lasso preview, handles, guides, snapping preview, hover/hit-test feedback and cancelled gestures are transient and must not create document-history entries.
   - E1 owns page-space placement, size, transform and visual order of page elements. It does not own hosted text/math/geometry/chemistry/question semantics or asset bytes.

2. **Before/after state**
   - For every affected element, retain the exact accepted pre-operation and post-operation page-space geometry and any canonical E1-owned transform/order/lock attributes changed by that operation.
   - Preserve each element's stable identity. A move or group transform must not replace element identities or flatten peer-engine content.
   - Preserve group membership only where the document model defines persistent group membership; a temporary multi-selection is not a group identity.
   - Do not select or imply a page unit, coordinate origin or axis direction here; those remain governed by the existing open page-coordinate decisions.

3. **Semantic inverse**
   - Undo restores the exact prior E1-owned page-space geometry and canonical E1 attributes for all elements in the logical operation.
   - Group/multi-element undo restores every member's prior geometry and relative placement as one logical result; it must not leave a subset transformed.
   - Undo of z-order restores the prior relative ordering, not merely an approximate screen appearance.
   - Undo of lock/unlock restores the prior persisted lock state only if lock is classified as canonical.
   - Hosted peer-engine content remains semantically unchanged unless that same user action explicitly changed peer-owned state through its own engine contract.

4. **Replay**
   - Redo reapplies the accepted post-operation E1 state to the same element identities and same logical ordering.
   - Prefer replaying the recorded accepted target geometry/order/attributes rather than accumulating the original pointer delta against a potentially changed state; this avoids drift from repeated inverse/replay.
   - Redo must revalidate that every target still exists and that peer-engine sizing/placement constraints remain satisfiable. A stale or changed target must not be silently substituted.

5. **Identity and references**
   - Move, resize, alignment and z-order preserve element IDs.
   - Group transforms preserve all member IDs and any persistent group identity.
   - E1 must not mint replacement IDs for hosted E2/E3/E4/E5/E7 objects, nor reinterpret their internal identities.
   - Temporary selection membership is interaction state, not a durable identity/reference.

6. **Derived-state recomputation**
   - Recompute selected-set bounds only as interaction/derived state; recompute affected hit-test/spatial-index entries, render invalidation and page-scene output after inverse/replay.
   - Re-evaluate page-flow/fragmentation consequences through the owning Page Flow system where relevant; E1 must not treat page fragments as canonical element geometry.
   - Respect hosted-engine sizing constraints supplied by the owning engine; do not rewrite hosted semantic content to force a page transform.
   - Camera position, zoom and editor overlays are not restored as document state unless a separate approved session-state requirement explicitly says otherwise.

7. **Compound-operation boundary**
   - One accepted move/resize/group-transform/alignment/z-order gesture is one logical E1 operation; pointer previews are coalesced into that single accepted outcome, not separate history entries.
   - A group transform covering multiple elements is all-or-nothing at the E1 semantic boundary.
   - If one member is missing, locked, stale or violates a required hosted-engine constraint, reject the whole group operation rather than applying it to only the remaining members.
   - Cross-engine hosted-content changes must join the same logical action only when that user intent actually mutates peer-owned canonical state; each participating engine supplies its own semantic inverse/replay.

8. **Unavailable, stale and failed cases**
   - Cancel before acceptance leaves canonical document state unchanged.
   - A missing/deleted target, stale element version, changed group membership, newly locked target or unsatisfied peer sizing constraint blocks the complete inverse/replay; no partial transform and no silent target substitution.
   - A failed semantic transformation produces no accepted candidate. Core admission, Persistence commit/revision and CH history publication remain separate checkpoints; E1 cannot report durable Undo/Redo success or move the shared history cursor.
   - A COMMIT_INDETERMINATE result is resolved only by Persistence reconciliation; E1 must not retry the document mutation blindly.

9. **Acceptance evidence mapping**
   - Existing E1 targets cover coordinate transforms, transient camera behavior, move preview/one commit, cancel, resize constraints, group identity/relative offsets, z-order/hit-testing, lock behavior and rendering invalidation (Seven-Engine Register §§4.2–4.4).
   - The reviewed register does not identify an explicit operation-specific semantic Undo/Redo test for E1. Add test definitions only after this declaration is reviewed and the relevant gate authorizes test work.
   - No E1 Undo/Redo test source was found in the bounded test-source audit recorded in G3 Round 21; no runtime execution evidence is claimed.

### E1 project-owner decisions — approved 2026-12-01

The project owner reviewed and approved all four decisions together:

1. **Lock/unlock is persisted canonical document state.** The lock state survives document close/reopen and is included in semantic Undo/Redo; undo restores the prior lock state and redo reapplies the accepted state. Locking does not change element identity or content.
2. **Multi-selection is temporary by default; no persistent group entity is introduced by this declaration.** Multiple selected elements may be transformed together as one logical operation while each element retains its own stable identity. This does not prohibit a separately specified persistent-group feature in the future.
3. **Group/multi-element inverse and replay are atomic.** Validate all affected targets and required preconditions before applying the operation. If any target is missing, stale, changed incompatibly, locked, or otherwise invalid, reject the whole operation; do not partially undo/redo or silently substitute targets.
4. **Alignment stores final geometry only.** The accepted alignment operation records the resulting positions; it does not create a persistent constraint, anchor, or continuously maintained relationship among elements.

These decisions resolve the four E1 owner-review questions in this round. The page-coordinate unit/origin and any separately modeled persistent-group feature remain outside this approval.

### E1 declaration disposition

The E1 technical declaration is **APPROVED BY THE PROJECT OWNER** for use as the reviewed design decision in Phase 2. This approval is not an engine-owner attestation, API/payload freeze, implementation proof, test evidence, or G3 closure. E1 inverse/replay evidence remains PARTIAL; BLK-CH-G3-04 remains OPEN; G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized by this approval.


### E2 project-owner decisions — approved 2026-12-01 (Round 29)

The project owner reviewed and approved all five E2 decisions together:

1. **Stable logical references for edit positions.** Paragraph and text-run identities are stable references for logical edit locations. Operations retain their logical before/after positions rather than relying on screen coordinates or guessed numeric offsets. If a reference becomes stale or cannot be resolved unambiguously after surrounding text changes, the operation is rejected as a whole; no silent relocation or guessed target is permitted. Any future explicitly designed re-anchoring behavior requires a separate rule and evidence.
2. **Deterministic paragraph split/merge identity.** On split, the original paragraph retains its identity and the newly created paragraph receives a new identity. On merge, the first paragraph retains its identity and the second paragraph's identity/content are preserved in the inverse record. Undo restores both original identities; Redo reapplies the same split/merge outcome without minting replacement identities.
3. **Caret and selection context participates in inverse/replay.** Each accepted edit records its logical caret/selection context before and after the operation. Undo restores the prior logical context and Redo restores the subsequent context. Screen coordinates are not persisted as caret identity. If an exact selection can no longer be represented, place the caret at the nearest valid logical boundary without changing document text.
4. **History grouping follows user intent, not time alone.** Paste, one IME composition commit, one formatting-range action, and one paragraph split/merge each form one logical operation. Continuous typing may be coalesced only across defined compatible boundaries, considering paragraph, selection, formatting and text direction; elapsed time alone is insufficient. IME composition cancelled before commit creates no history operation. The exact typing coalescing interval/boundaries remain a detailed-design item.
5. **Text integrity is independent of font availability.** Missing glyphs/fonts must not alter or replace canonical source text, Unicode characters or diacritics. Rendering may use a deterministic fallback according to an explicit font-fallback policy, with a user-visible warning where appropriate. If fallback changes metrics, wrapping or appearance, the preview/PDF difference must be recorded and must not be represented as a successful fidelity match. The exact fallback catalog and numeric comparison tolerances remain open.

These decisions resolve the five E2 owner-review questions in Round 29. They do not select a production editor package, freeze schema fields or APIs, resolve all font/PDF shaping choices, or authorize implementation or test execution.

### E2 declaration disposition

The E2 technical declaration is **APPROVED BY THE PROJECT OWNER** for use as the reviewed Phase 2 design decision. This is project-owner design approval only, not an engine-owner attestation, API/payload freeze, implementation proof, PoC result, or G3 closure. E2 inverse/replay evidence remains PARTIAL; G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized by this approval.


## E3 Round 30 — Mathematics & Matrix inverse/replay declaration approved (2026-12-01)

The project owner approved all six E3 inverse/replay decisions together:

1. **Semantic expression edits:** accepted AST/typed-expression structural edits (insert, delete, replace, or restructure) are recorded as semantic operations with sufficient before/after structure to restore the exact accepted mathematical source. Undo restores the prior structure; Redo restores the same accepted structure and meaning. Displayed glyphs or rendered output are not the canonical history payload.
2. **Mathematical node identity:** nodes that remain unchanged retain their identities. Replaced or deleted nodes and their prior relationships are retained in the inverse data so Undo restores them; Redo reuses the same identities rather than generating substitutes.
3. **Matrix and cell identity:** cells have stable identities independent of row/column coordinates. Row/column insertion, deletion, dimension changes and reshaping preserve the prior dimensions, cell identities, values and ordering in the inverse data. Undo restores them; Redo replays the same outcome without silent value reassignment or replacement identities.
4. **Computation versus accepted source mutation:** symbolic results and matrix computations are derived results until the user explicitly accepts applying a result to the canonical source. Preview/unaccepted results do not create document-history entries. Applying an accepted result to the source is one undoable/redoable logical operation.
5. **Atomic compound mathematical operations:** a logically single operation spanning multiple expression nodes or matrix cells is one history unit. If any required node/cell reference or precondition is invalid, reject the whole operation; do not partially apply it.
6. **Validation and derived recomputation after replay:** after Undo/Redo, E3 validates the restored expression/matrix structure and recomputes affected derived results, layout and measurements without mutating the accepted canonical mathematical source. If restoration encounters missing or conflicting references or invalid structure, reject the whole replay without partial mutation.

**Evidence classification and limits:** this is project-owner approval of E3's inverse/replay design declaration only. It does not select a CAS, mathematics package, renderer, numeric precision policy, or production technology; it does not freeze APIs/payload schemas or prove any PoC, implementation, or test execution. E3 inverse/replay evidence remains PARTIAL; G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. Numeric precision/tolerance, exact AST identity granularity, solver determinism/version pinning, and draft-composition history boundaries remain subject to the Phase 2 technical evaluation and explicit later decisions.



## E4 Round 31 — Geometry inverse/replay declaration approved (2026-12-01)

The project owner approved all seven E4 inverse/replay decisions together:

1. **Construction identity and inverse:** creating a point, line, circle or other supported geometric construction is one logical operation. Undo restores the prior state; Redo restores the same construction identity and relationships, without substituting a new identity.
2. **Constraint and dependency edits:** adding, deleting or changing a constraint or dependency is recorded semantically as one logical operation. Undo restores the prior constraint and dependency relationships, not merely the visible position of an object.
3. **Dependency recomputation and branch continuity:** Undo/Redo recomputes affected dependent constructions from the restored dependency graph while preserving entity identities and the intended solution branch. The engine must not silently switch to a different intersection/solution branch merely because it is also valid.
4. **Transformations and measurements:** geometric transformations and changes to measurements/properties are logical history operations. Undo restores prior values and relationships; Redo restores the same accepted outcome. Derived measurements remain derived rather than being frozen as independent values by replay.
5. **Groups, layers and compound operations:** group membership, layer membership/order and related multi-element operations follow the user's logical action boundaries. A compound operation is atomic: if any target or reference is missing or invalid, reject the complete operation without partial application.
6. **Invalid geometry and conflicts:** if replay would produce invalid construction, conflicting constraints or missing references, reject the complete Undo/Redo operation and preserve the document/history without partial mutation.
7. **E4/E1 ownership boundary:** E4 owns geometric meaning, construction dependencies and constraints; E1 owns page-space placement, visual transforms and canvas interaction. E4 replay does not directly rewrite E1 page coordinates. Cross-engine operations pass through the shared mutation/history boundary.

**Evidence classification and limits:** this is project-owner approval of the E4 inverse/replay design declaration only. It does not prove geometry solver behavior, branch-continuity implementation, technology/solver selection, API/payload freeze, PoC success, implementation or test execution. E4 inverse/replay evidence remains PARTIAL; G3 remains PARTIAL / IN PROGRESS. Numerical tolerances, deterministic solver/recomputation policy and operation-specific identity details remain subject to Phase 2 technical evaluation and explicit later decisions. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized.



## G3 Round 32 — E5 Chemistry inverse/replay declaration approved (2026-12-01)

The project owner approved all seven E5 Chemistry inverse/replay decisions together:

1. Chemical formula components retain stable identities for elements, groups, brackets, subscripts, superscripts and charges. Editing a component allows Undo to restore the prior component and its identities/relationships; Redo reapplies the same edit without replacement identities.
2. Accepted chemical equation edits (including reactant/product membership, coefficients and reaction direction) are semantic history operations. A proposed balance never silently changes the accepted equation; teacher acceptance commits the balanced result as one logical operation. Redo restores the accepted coefficients and does not rerun balancing to produce a potentially different result.
3. Formula corrections, balanced-equation proposals and scientific suggestions remain previews and do not enter document history until the teacher accepts them. Acceptance records the complete accepted change as one operation.
4. Scientific validation never silently rewrites content or prevents intentional authoring of an incorrect example. Undo/Redo restores the teacher's intent decision (including marking an error intentional or proceeding despite a warning) together with the relevant content.
5. Compound chemical edits spanning a formula/equation and related components are one logical operation when that matches the teacher's intent; no partial application may leave linked chemical content inconsistent.
6. After Undo/Redo, E5 revalidates formulas/equations and refreshes diagnostics and derived results without rewriting accepted source or teacher intent. If a required reference/relationship cannot be restored, reject the complete operation without partial mutation.
7. E5 owns chemical meaning, formulas, equations and chemical validation. E2 owns general text, E7 owns question identity/semantics, and shared Core/Command & History/Persistence own document admission, durable storage and history coordination. Cross-boundary changes use the shared mutation/history boundary; E5 does not create a separate history system.

**Evidence classification:** project-owner approval of the E5 technical design declaration only. It does not select a chemistry package, formula/equation representation technology, API/payload/schema, or implementation mechanism; it does not prove curriculum coverage, runtime behavior, offline/device behavior, PDF/print fidelity, or test execution. E5's specification audit remains CLOSED at specification level only; E5 inverse/replay evidence remains PARTIAL, BLK-CH-G3-04 remains OPEN, and G3 remains PARTIAL / IN PROGRESS. No implementation, migration, test authoring/execution, CI/APK, device, PDF/print work, or gate transition is authorized. See the Seven-Engine Register E5 scope and this worksheet's E5 row.
---

## G3 Round 33 — Project Owner approval of E6 asset inverse/replay decisions (2026-12-01)

**Status:** APPROVED BY PROJECT OWNER. The seven E6 decisions below are accepted as the project-level semantic and safety direction. This approval is not an engine-delegate attestation, implementation proof, or closure of G3.

1. **Stable asset identity and metadata:** Every asset has a stable AssetId that does not change when moved, reused, or restored. Asset metadata, original bytes, and derived files needed for restoration remain available.
2. **Restore asset relationships:** Attach, detach, and replace operations are recorded as changes to stable references. Undo restores the prior relationship with the same AssetId; Redo restores the new relationship without re-importing or minting a replacement identity.
3. **Logical versus physical deletion:** Removing an asset from a document does not physically delete its file. Asset data must remain while any document, reachable Undo/Redo history, or in-flight operation may need it. Physical purge is permitted only after all protecting references have ended.
4. **Asset replacement:** Retain both prior and replacement assets and the relationships needed to restore either accepted state. Undo restores the prior asset; Redo restores the same replacement asset.
5. **Identity independent of placement/use:** Moving, copying, or reordering a question does not itself change the identity of its referenced asset or duplicate the file automatically. E7 owns question semantics; the consuming content engine owns content meaning; E6 owns asset identity and availability.
6. **Atomic failure behavior:** If asset metadata, bytes, or a required reference cannot be saved or restored, the compound operation must not leave broken references or a partially applied document change. The operation is rejected as a whole; final document acceptance remains with shared systems.
7. **Persistence and backup boundary:** Define retention for assets needed by history, but do not assume Undo/Redo history survives app close/restart. History lifetime and recovery remain governed by the shared Core, Persistence, and Command & History contract.

**Ownership boundary:** E6 owns file data, AssetIds, derived variants, caching, reference integrity, retention and cleanup. E1 owns page placement/transforms; E2–E5 own specialist content meaning; E7 owns question identity/relationships/order; Core, Persistence and Command & History own admission, durable commit and history orchestration.

**Implementation boundary:** No storage technology, library, schema, API, code, test, CI, APK or migration is selected or authorized by this decision record.

---

## G3 Round 34 — Project Owner approval of E7 question inverse/replay decisions (2026-12-01)

**Status:** APPROVED BY PROJECT OWNER. The seven E7 decisions below are accepted as the project-level semantic direction. This approval is not runtime evidence, does not close G3, and does not imply implementation authorization.

1. **Stable question identity:** Each question has a stable QuestionId. Editing, moving and reordering preserve it. Undo restores the original identity; Redo reuses that identity rather than creating a substitute.
2. **Move versus copy/duplicate:** Move preserves identity. Copy and duplicate create independent question identities. Undo/Redo must reproduce the same operation semantics and identity outcome, not turn a copy into a move.
3. **Complete question restoration:** Restore question content and parts, order, marks and their ownership, image/asset relationships, internal identities and required hierarchy. Restoring visible text alone is insufficient when other state changed.
4. **Exact logical order restoration:** Undo restores the prior logical position and Redo restores the accepted new position. Restoration must not silently reorder unrelated questions or rely solely on a temporary displayed ordinal.
5. **Recompute derived results:** Recompute automatic numbering, question/part mark totals, hierarchy, page flow and pagination-dependent layout from canonical logical structure. Derived results must not mutate the accepted source content.
6. **Atomic compound operations:** When one user action changes a question together with its parts, content, marks, assets or cross-engine relationships, treat it as one logical operation. Undo/Redo restores the complete outcome while each engine retains ownership of its domain.
7. **Unavailable/stale/failure behavior:** Missing questions, parts, assets or invalid relationships, and failed restoration, must not produce partial trees or dangling references. Reject the whole operation; preserve the accepted state. History cursor movement follows Core admission and confirmed Persistence commit under the shared Command & History contract.

**Ownership boundary:** E7 owns question identity, structure, parts, order, marks and question relationships. E1 owns page placement; E2–E5 own specialist content semantics; E6 owns asset identity, bytes and availability; Core owns final admission; Persistence owns durable commit; Command & History owns history orchestration.

**Implementation boundary:** No database/storage technology, identifier format, order-key format, API/payload, schema, code, test, CI, APK or migration is selected or authorized.

**G3 disposition remains unchanged:** G3 remains IN PROGRESS / NOT MET pending its shared-system blockers and required evidence. No test execution or runtime Undo/Redo verification is claimed.

---

## G3 Round 35 — Project Owner approval of operation identity and reconciliation rules (2026-12-01)

**Status: APPROVED BY PROJECT OWNER — all six decisions.** This round approves the shared operation-identity, retry and reconciliation semantics. It is not an engine-owner runtime attestation and does not establish implementation or close G3.

1. The shared mutation entry boundary issues an Operation ID at the start of a logical operation. The identity remains stable across eligible retries of that same operation, with practical collision resistance and offline operation. Concrete format and issuance/storage mechanism remain open.
2. Persistence is the authoritative source for durable operation outcomes. Its queryable result record must survive application restart and later document revisions. A missing record cannot be interpreted as proof of non-commit unless completeness and retention guarantees support that conclusion.
3. Core BLOCKED is non-final. Reuse the same Operation ID and Candidate ID only to resume the exact unchanged logical operation and immutable candidate while admission context remains valid. Changed candidate or context requires a new attempt and fresh admission identities.
4. A changed base DocumentRevision changes admission context. Even when content fingerprint is unchanged, create a new Operation ID and Candidate ID and obtain fresh Core admission.
5. A definitive Persistence result proving no commit may permit retry only if the exact operation/candidate, valid Core receipt and eligibility conditions remain intact. REVISION_CONFLICT requires reload/rebase, a new candidate and fresh Core admission. Final Core rejection is not retried as the same operation. COMMIT_INDETERMINATE requires reconciliation before any retry; blind Commit retry is prohibited.
6. During prolonged COMMIT_INDETERMINATE, tell the user the save result is being verified; reads remain available, while new mutations and Undo/Redo are suspended. Do not report success or failure before authoritative reconciliation.

**Identity and obligation boundaries:** Operation ID identifies the logical operation; Candidate ID identifies one immutable candidate/admission attempt; content fingerprint identifies canonical content; DocumentRevision identifies durable state. Request Result Delivery and History Publication remain distinct durable obligations. Pending delivery/publication never permits re-executing a committed mutation.

**Evidence classification and gate effect:** Owner-approved design semantics only. This does not prove issuer uniqueness, durable lookup completeness/retention, exact receipt binding, atomic commit/CAS, crash reconciliation, delivery idempotency, or runtime behavior. BLK-CH-G3-01 and BLK-CH-G3-05 remain OPEN / CRITICAL; other blocker statuses are unchanged. G3 remains PARTIAL / IN PROGRESS — NOT MET. No API/payload freeze, schema/migration, implementation, test authoring/execution, CI/APK, or gate transition is authorized.
